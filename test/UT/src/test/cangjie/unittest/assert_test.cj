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

package assert4cj_ut.unittest

import std.unittest.testmacro.*

/**
 * AssertionsTest class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/08/04
 */
@Test
public class AssertionsTest {

    // ----------------------------------------------------------------

    @TestCase
    public func testAssertEquals() {
        Assertions.assertEquals(true, true)
        Assertions.assertEquals(false, false)
        Assertions.assertEquals(1, 1)
        Assertions.assertEquals("Hello", "Hello")

        @AssertThrows[AssertException](Assertions.assertEquals("Hello", "World", "Hello != World"))
        @AssertThrows[AssertException](Assertions.assertEquals("Hello", "World"))
        @AssertThrows[AssertException](Assertions.assertEquals(true, false))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testAssertTrue() {
        Assertions.assertTrue(true)
        Assertions.assertTrue(1 == 1)
        Assertions.assertTrue("Hello" == "Hello")

        @AssertThrows[AssertException](Assertions.assertTrue("Hello" == "World", "Hello != World"))
        @AssertThrows[AssertException](Assertions.assertTrue("Hello" == "World"))
        @AssertThrows[AssertException](Assertions.assertTrue(false))
    }

    @TestCase
    public func testAssertFalse() {
        Assertions.assertFalse(false)
        Assertions.assertFalse(1 == 2)
        Assertions.assertFalse("Hello" == "World")

        @AssertThrows[AssertException](Assertions.assertFalse("Hello" == "Hello", "Hello != World"))
        @AssertThrows[AssertException](Assertions.assertFalse("Hello" == "Hello"))
        @AssertThrows[AssertException](Assertions.assertFalse(true))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testAssertGt() {
        Assertions.assertGt(2, 1)

        @AssertThrows[AssertException](Assertions.assertGt(1, 2, "1 < 2"))
        @AssertThrows[AssertException](Assertions.assertGt(2, 2, "2 == 2"))
    }

    @TestCase
    public func testAssertGte() {
        Assertions.assertGte(2, 1)
        Assertions.assertGte(2, 2)

        @AssertThrows[AssertException](Assertions.assertGte(1, 2, "1 < 2"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testAssertLt() {
        Assertions.assertLt(1, 2)

        @AssertThrows[AssertException](Assertions.assertLt(2, 1, "2 > 1"))
        @AssertThrows[AssertException](Assertions.assertLt(2, 2, "2 == 2"))
    }

    @TestCase
    public func testAssertLte() {
        Assertions.assertLte(1, 2)
        Assertions.assertLte(2, 2)

        @AssertThrows[AssertException](Assertions.assertLte(2, 1, "2 > 1"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testAssertNone() {
        let x: Option<Int64> = Option<Int64>.None
        let y: Option<Int64> = Option<Int64>.Some(10086)

        Assertions.assertNone(x)

        @AssertThrows[AssertException](Assertions.assertNone(y, "y: Some(10086)"))
    }

    @TestCase
    public func testAssertSome() {
        let x: Option<Int64> = Option<Int64>.Some(10086)
        let y: Option<Int64> = Option<Int64>.None

        Assertions.assertSome(x)

        @AssertThrows[AssertException](Assertions.assertSome(y, "y: Option<Int64>.None"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testArrayListAssertEmpty() {
        let x = ArrayList<Int64>()
        let y = ArrayList<Int64>([1, 2, 3, 10086])

        Assertions.assertEmpty(x)

        @AssertThrows[AssertException](Assertions.assertEmpty(y, "y: Not empty"))
    }

    @TestCase
    public func testArrayListAssertNotEmpty() {
        let x = ArrayList<Int64>([1, 2, 3, 10086])
        let y = ArrayList<Int64>()

        Assertions.assertNotEmpty(x)

        @AssertThrows[AssertException](Assertions.assertNotEmpty(y, "y: empty"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testLinkedListAssertEmpty() {
        let x = LinkedList<Int64>()
        let y = LinkedList<Int64>([1, 2, 3, 10086])

        Assertions.assertEmpty(x)

        @AssertThrows[AssertException](Assertions.assertEmpty(y, "y: Not empty"))
    }

    @TestCase
    public func testLinkedListAssertNotEmpty() {
        let x = LinkedList<Int64>([1, 2, 3, 10086])
        let y = LinkedList<Int64>()

        Assertions.assertNotEmpty(x)

        @AssertThrows[AssertException](Assertions.assertNotEmpty(y, "y: empty"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testSetAssertEmpty() {
        let x = HashSet<Int64>()
        let y = HashSet<Int64>([1, 2, 3, 10086])

        Assertions.assertEmpty(x)

        @AssertThrows[AssertException](Assertions.assertEmpty(y, "y: Not empty"))
    }

    @TestCase
    public func testSetAssertNotEmpty() {
        let x = HashSet<Int64>([1, 2, 3, 10086])
        let y = HashSet<Int64>()

        Assertions.assertNotEmpty(x)

        @AssertThrows[AssertException](Assertions.assertNotEmpty(y, "y: empty"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testHashMapAssertEmpty() {
        let x1 = HashMap<String, String>()
        let y1 = HashMap<String, String>([("hello", "cangjie")])

        let x2 = HashMap<String, Int64>()
        let y2 = HashMap<String, Int64>([("hello", 10086)])

        Assertions.assertEmpty(x1)
        Assertions.assertEmpty(x2)

        @AssertThrows[AssertException](Assertions.assertEmpty(y1, "y1: Not empty"))
        @AssertThrows[AssertException](Assertions.assertEmpty(y2, "y2: Not empty"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testHashMapAssertNotEmpty() {
        let x1 = HashMap<String, String>([("hello", "cangjie")])
        let y1 = HashMap<String, String>()

        let x2 = HashMap<String, Int64>([("hello", 10086)])
        let y2 = HashMap<String, Int64>()

        Assertions.assertNotEmpty(x1)
        Assertions.assertNotEmpty(x2)

        @AssertThrows[AssertException](Assertions.assertNotEmpty(y1, "y1: empty"))
        @AssertThrows[AssertException](Assertions.assertNotEmpty(y2, "y2: empty"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testArrayListAssertContains() {
        let elements = ArrayList<Int64>([1, 2, 3, 10086])

        Assertions.assertContains(elements, 10086)

        @AssertThrows[AssertException](Assertions.assertContains(elements, 4, "x: Not contains 4"))
    }

    @TestCase
    public func testArrayListAssertNotContains() {
        let elements = ArrayList<Int64>([1, 2, 3, 10086])

        Assertions.assertNotContains(elements, 4)

        @AssertThrows[AssertException](Assertions.assertNotContains(elements, 10086, "x: contains 10086"))
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testHashSetAssertContains() {
        let elements = HashSet<Int64>([1, 2, 3, 3, 10086])

        Assertions.assertContains(elements, 10086)

        @AssertThrows[AssertException](Assertions.assertContains(elements, 4, "x: Not contains 4"))
    }

    @TestCase
    public func testHashSetAssertNotContains() {
        let elements = HashSet<Int64>([1, 2, 3, 3, 10086])

        Assertions.assertNotContains(elements, 4)

        @AssertThrows[AssertException](Assertions.assertNotContains(elements, 10086, "x: contains 10086"))
    }
}
