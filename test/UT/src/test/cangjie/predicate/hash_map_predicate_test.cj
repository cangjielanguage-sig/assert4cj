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
 * HashMapPredicateTest class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/09/05
 */
@Test
public class HashMapPredicateTest {

    // ----------------------------------------------------------------

    @TestCase
    public func testIsEmpty() {
        let x1 = HashMap<String, String>([("hello", "cangjie")])
        let y1 = HashMap<String, String>()

        let y2 = Option<HashMap<String, String>>.None

        Assertions.assertFalse(HashMapPredicate.isEmpty(x1))
        Assertions.assertTrue(HashMapPredicate.isEmpty(y1))

        Assertions.assertTrue(HashMapPredicate.isEmpty(y2))
    }

    @TestCase
    public func testIsNotEmpty() {
        let x1 = HashMap<String, String>([("hello", "cangjie")])
        let y1 = HashMap<String, String>()

        let y2 = Option<HashMap<String, String>>.None

        Assertions.assertTrue(HashMapPredicate.isNotEmpty(x1))
        Assertions.assertFalse(HashMapPredicate.isNotEmpty(y1))

        Assertions.assertFalse(HashMapPredicate.isNotEmpty(y2))
    }
}
