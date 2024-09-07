/*
 * Copyright © 2024 the original author or authors.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package assert4cj_ut.predicate

import std.unittest.testmacro.*

/**
 * ArrayPredicateTest class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/09/07
 */
@Test
public class ArrayPredicateTest {

    // ----------------------------------------------------------------

    @TestCase
    public func testIsEmpty() {
        let x1 = Option<Array<Int64>>.None
        let x2 = Option<Array<String>>.None
        let x3: Array<Int64> = []
        let x4: Array<String> = []

        let y1: Array<Int64> = [1, 2, 3, 10086]
        let y2: Array<String> = ["Hello", "World", "Hello, World"]

        Assertions.assertTrue(ArrayPredicate.isEmpty(x1))
        Assertions.assertTrue(ArrayPredicate.isEmpty(x2))

        Assertions.assertTrue(ArrayPredicate.isEmpty(x3))
        Assertions.assertTrue(ArrayPredicate.isEmpty(x4))

        Assertions.assertFalse(ArrayPredicate.isEmpty(y1))
        Assertions.assertFalse(ArrayPredicate.isEmpty(y2))
    }

    @TestCase
    public func testIsNotEmpty() {
        let x1 = Option<Array<Int64>>.None
        let x2 = Option<Array<String>>.None
        let x3: Array<Int64> = []
        let x4: Array<String> = []

        let y1: Array<Int64> = [1, 2, 3, 10086]
        let y2: Array<String> = ["Hello", "World", "Hello, World"]

        Assertions.assertFalse(ArrayPredicate.isNotEmpty(x1))
        Assertions.assertFalse(ArrayPredicate.isNotEmpty(x2))

        Assertions.assertFalse(ArrayPredicate.isNotEmpty(x3))
        Assertions.assertFalse(ArrayPredicate.isNotEmpty(x4))

        Assertions.assertTrue(ArrayPredicate.isNotEmpty(y1))
        Assertions.assertTrue(ArrayPredicate.isNotEmpty(y2))
    }

    @TestCase
    public func testIsContains() {
        let x1 = Option<Array<Int64>>.None
        let x2 = Option<Array<String>>.None
        let x3: Array<Int64> = []
        let x4: Array<String> = []

        let y1: Array<Int64> = [1, 2, 3, 10086]
        let y2: Array<String> = ["Hello", "World", "Hello, World"]

        let y3 = Option<Int64>.None
        let y4 = Option<String>.None

        // None - x -> false
        Assertions.assertFalse(ArrayPredicate.isContains(x1, 1))
        Assertions.assertFalse(ArrayPredicate.isContains(x2, "Hello"))
        // [](None) - x -> false
        Assertions.assertFalse(ArrayPredicate.isContains(x3, 1))
        Assertions.assertFalse(ArrayPredicate.isContains(x4, "Hello"))

        // Some - None -> false
        Assertions.assertFalse(ArrayPredicate.isContains(y1, y3))
        Assertions.assertFalse(ArrayPredicate.isContains(y2, y4))

        // [](None) - None -> false
        Assertions.assertFalse(ArrayPredicate.isContains(x1, y3))
        Assertions.assertFalse(ArrayPredicate.isContains(x2, y4))

        // Some - x -> true
        Assertions.assertTrue(ArrayPredicate.isContains(y1, 10086))
        Assertions.assertTrue(ArrayPredicate.isContains(y2, "Hello"))

        // Some - x -> false
        Assertions.assertFalse(ArrayPredicate.isContains(y1, 4))
        Assertions.assertFalse(ArrayPredicate.isContains(y2, "Cangjie"))
    }

    @TestCase
    public func testIsNotContains() {
        let x1 = Option<Array<Int64>>.None
        let x2 = Option<Array<String>>.None
        let x3: Array<Int64> = []
        let x4: Array<String> = []

        let y1: Array<Int64> = [1, 2, 3, 10086]
        let y2: Array<String> = ["Hello", "World", "Hello, World"]

        let y3 = Option<Int64>.None
        let y4 = Option<String>.None

        // None - x -> ture
        Assertions.assertTrue(ArrayPredicate.isNotContains(x1, 1))
        Assertions.assertTrue(ArrayPredicate.isNotContains(x2, "Hello"))

        // [](None) - x -> ture
        Assertions.assertTrue(ArrayPredicate.isNotContains(x3, 1))
        Assertions.assertTrue(ArrayPredicate.isNotContains(x4, "Hello"))

        // Some - None -> ture
        Assertions.assertTrue(ArrayPredicate.isNotContains(y1, y3))
        Assertions.assertTrue(ArrayPredicate.isNotContains(y2, y4))

        // [](None) - None -> ture
        Assertions.assertTrue(ArrayPredicate.isNotContains(x1, y3))
        Assertions.assertTrue(ArrayPredicate.isNotContains(x2, y4))

        // None - x -> false
        Assertions.assertFalse(ArrayPredicate.isNotContains(y1, 10086))
        Assertions.assertFalse(ArrayPredicate.isNotContains(y2, "Hello"))

        // None - x -> true
        Assertions.assertTrue(ArrayPredicate.isNotContains(y1, 4))
        Assertions.assertTrue(ArrayPredicate.isNotContains(y2, "Cangjie"))
    }
}
