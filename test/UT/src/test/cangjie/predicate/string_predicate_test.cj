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
 * StringPredicateTest class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/09/04
 */
@Test
public class StringPredicateTest {

    // ----------------------------------------------------------------

    @TestCase
    public func testStringExtIsNotEmpty() {
        Assertions.assertFalse("".isNotEmpty())
        Assertions.assertTrue("Hello, World".isNotEmpty())
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testStringIsEmpty() {
        Assertions.assertTrue("".isEmpty())
        Assertions.assertFalse("Hello, World".isEmpty())
    }

    @TestCase
    public func testIsEmpty() {
        Assertions.assertTrue(StringPredicate.isEmpty(""))
        Assertions.assertFalse(StringPredicate.isEmpty("Hello, World"))

        let bad = Option<String>.None
        Assertions.assertTrue(StringPredicate.isEmpty(bad))
    }

    @TestCase
    public func testIsNotEmpty() {
        Assertions.assertFalse(StringPredicate.isNotEmpty(""))
        Assertions.assertTrue(StringPredicate.isNotEmpty("Hello, World"))

        let bad = Option<String>.None
        Assertions.assertFalse(StringPredicate.isNotEmpty(bad))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testIsStartsWith() {
        Assertions.assertFalse(StringPredicate.isStartsWith("", "Hello"))
        Assertions.assertFalse(StringPredicate.isStartsWith("Hello, World", ""))

        Assertions.assertTrue(StringPredicate.isStartsWith("Hello, World", "Hello"))
        Assertions.assertTrue(StringPredicate.isStartsWith("Hello, World", "Hello,"))
        Assertions.assertTrue(StringPredicate.isStartsWith("Hello, World", "Hello, "))
        Assertions.assertTrue(StringPredicate.isStartsWith("Hello, World", "Hello, World"))

        let x = Option<String>.None
        Assertions.assertFalse(StringPredicate.isStartsWith(x, ""))
        Assertions.assertFalse(StringPredicate.isStartsWith(x, "A"))
    }

    @TestCase
    public func testIsNotStartsWith() {
        Assertions.assertTrue(StringPredicate.isNotStartsWith("", "Hello"))
        Assertions.assertTrue(StringPredicate.isNotStartsWith("Hello, World", ""))

        Assertions.assertFalse(StringPredicate.isNotStartsWith("Hello, World", "Hello"))
        Assertions.assertFalse(StringPredicate.isNotStartsWith("Hello, World", "Hello,"))
        Assertions.assertFalse(StringPredicate.isNotStartsWith("Hello, World", "Hello, "))
        Assertions.assertFalse(StringPredicate.isNotStartsWith("Hello, World", "Hello, World"))

        let x = Option<String>.None
        Assertions.assertTrue(StringPredicate.isNotStartsWith(x, ""))
        Assertions.assertTrue(StringPredicate.isNotStartsWith(x, "A"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testIsEndsWith() {
        Assertions.assertFalse(StringPredicate.isEndsWith("", "Hello"))
        Assertions.assertFalse(StringPredicate.isEndsWith("Hello, World", ""))

        Assertions.assertTrue(StringPredicate.isEndsWith("Hello, World", "d"))
        Assertions.assertTrue(StringPredicate.isEndsWith("Hello, World", "ld"))
        Assertions.assertTrue(StringPredicate.isEndsWith("Hello, World", "World"))
        Assertions.assertTrue(StringPredicate.isEndsWith("Hello, World", " World"))
        Assertions.assertTrue(StringPredicate.isEndsWith("Hello, World", ", World"))
        Assertions.assertTrue(StringPredicate.isEndsWith("Hello, World", "Hello, World"))

        let x = Option<String>.None
        Assertions.assertFalse(StringPredicate.isEndsWith(x, ""))
        Assertions.assertFalse(StringPredicate.isEndsWith(x, "A"))
    }

    @TestCase
    public func testIsNotEndsWith() {
        Assertions.assertTrue(StringPredicate.isNotEndsWith("", "Hello"))
        Assertions.assertTrue(StringPredicate.isNotEndsWith("Hello, World", ""))

        Assertions.assertFalse(StringPredicate.isNotEndsWith("Hello, World", "d"))
        Assertions.assertFalse(StringPredicate.isNotEndsWith("Hello, World", "ld"))
        Assertions.assertFalse(StringPredicate.isNotEndsWith("Hello, World", "World"))
        Assertions.assertFalse(StringPredicate.isNotEndsWith("Hello, World", " World"))
        Assertions.assertFalse(StringPredicate.isNotEndsWith("Hello, World", ", World"))
        Assertions.assertFalse(StringPredicate.isNotEndsWith("Hello, World", "Hello, World"))

        let x = Option<String>.None
        Assertions.assertTrue(StringPredicate.isNotEndsWith(x, ""))
        Assertions.assertTrue(StringPredicate.isNotEndsWith(x, "A"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testStringIsEquals() {
        Assertions.assertTrue("" == "")

        Assertions.assertFalse("" == "A")
        Assertions.assertFalse("A" == "")

        Assertions.assertTrue("A" == "A")
        Assertions.assertFalse("A" == "B")

        let x = Option<String>.None
        let y = Option<String>.None

        Assertions.assertTrue(x == y)

        Assertions.assertFalse(x == "A")
        Assertions.assertFalse(x == "")
    }

    @TestCase
    public func testIsEquals() {
        Assertions.assertTrue(StringPredicate.isEquals("", ""))

        Assertions.assertFalse(StringPredicate.isEquals("Hello, World", ""))
        Assertions.assertFalse(StringPredicate.isEquals("", "Hello, World"))

        Assertions.assertTrue(StringPredicate.isEquals("Hello, World", "Hello, World"))
        Assertions.assertFalse(StringPredicate.isEquals("Hello, World", "Hello, Cangjie"))

        let x = Option<String>.None
        let y = Option<String>.None
        Assertions.assertFalse(StringPredicate.isEquals(x, "Hello, Cangjie"))
        Assertions.assertFalse(StringPredicate.isEquals("Hello, World", y))

        Assertions.assertTrue(StringPredicate.isEquals(x, y))
    }

    @TestCase
    public func testIsNotEquals() {
        Assertions.assertFalse(StringPredicate.isNotEquals("", ""))

        Assertions.assertTrue(StringPredicate.isNotEquals("Hello, World", ""))
        Assertions.assertTrue(StringPredicate.isNotEquals("", "Hello, World"))

        Assertions.assertFalse(StringPredicate.isNotEquals("Hello, World", "Hello, World"))
        Assertions.assertTrue(StringPredicate.isNotEquals("Hello, World", "Hello, Cangjie"))

        let x = Option<String>.None
        let y = Option<String>.None
        Assertions.assertTrue(StringPredicate.isNotEquals(x, "Hello, Cangjie"))
        Assertions.assertTrue(StringPredicate.isNotEquals("Hello, World", y))

        Assertions.assertFalse(StringPredicate.isNotEquals(x, y))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testStringContains() {
        Assertions.assertTrue("".contains(""))
        Assertions.assertTrue("A".contains(""))

        Assertions.assertFalse("".contains("A"))

        Assertions.assertTrue("A".contains("A"))

        Assertions.assertFalse("A".contains("B"))
        Assertions.assertFalse("B".contains("A"))
    }

    @TestCase
    public func testIsContains() {
        Assertions.assertTrue(StringPredicate.isContains("", ""))
        Assertions.assertTrue(StringPredicate.isContains("A", ""))

        Assertions.assertFalse(StringPredicate.isContains("", "A"))

        Assertions.assertTrue(StringPredicate.isContains("A", "A"))

        Assertions.assertFalse(StringPredicate.isContains("A", "B"))
        Assertions.assertFalse(StringPredicate.isContains("B", "A"))

        let x = Option<String>.None
        let y = Option<String>.None
        Assertions.assertFalse(StringPredicate.isContains(x, "A"))
        Assertions.assertTrue(StringPredicate.isContains("B", x))

        Assertions.assertTrue(StringPredicate.isContains(x, y))
    }

    @TestCase
    public func testIsNotContains() {
        Assertions.assertFalse(StringPredicate.isNotContains("", ""))
        Assertions.assertFalse(StringPredicate.isNotContains("A", ""))

        Assertions.assertTrue(StringPredicate.isNotContains("", "A"))

        Assertions.assertFalse(StringPredicate.isNotContains("A", "A"))

        Assertions.assertTrue(StringPredicate.isNotContains("A", "B"))
        Assertions.assertTrue(StringPredicate.isNotContains("B", "A"))

        let x = Option<String>.None
        let y = Option<String>.None
        Assertions.assertTrue(StringPredicate.isNotContains(x, "A"))
        Assertions.assertFalse(StringPredicate.isNotContains("B", x))

        Assertions.assertFalse(StringPredicate.isNotContains(x, y))
    }
}
