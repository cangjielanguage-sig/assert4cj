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
 * ExpectationsTest class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/08/06
 */
@Test
public class ExpectationsTest {

    // ----------------------------------------------------------------

    @TestCase
    public func testExpectEquals() {
        Expectations.expectEquals(true, true)
        Expectations.expectEquals(false, false)
        Expectations.expectEquals(1, 1)
        Expectations.expectEquals("Hello", "Hello")

        // TODO:
        // I don't know how to write it to assert that the internal test fails so that this unit test passes
        // Expectations.expectEquals("Hello", "World")
        // Expectations.expectEquals(true, false)
        // ...
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testExpectTrue() {
        Expectations.expectTrue(true)
        Expectations.expectTrue(1 == 1)
        Expectations.expectTrue("Hello" == "Hello")

        // TODO:
        // Fail cases.
        // Expectations.expectTrue(false)
        // Expectations.expectTrue(1 != 1)
        // Expectations.expectTrue("Hello" != "Hello")
        // ...
    }

    @TestCase
    public func testExpectFalse() {
        Expectations.expectFalse(false)
        Expectations.expectFalse(1 != 1)
        Expectations.expectFalse("Hello" != "Hello")

        // TODO:
        // Fail cases.
        // ...
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testExpectGt() {
        Expectations.expectGt(2, 1)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testExpectGte() {
        Expectations.expectGte(2, 1)
        Expectations.expectGte(2, 2)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testExpectLt() {
        Expectations.expectLt(1, 2)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testExpectLte() {
        Expectations.expectLte(1, 2)
        Expectations.expectLte(2, 2)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testExpectNone() {
        Expectations.expectNone(Option<Int64>.None)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testExpectSome() {
        Expectations.expectSome(Option<Int64>.Some(10086))

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testExpectEmpty() {
        let haystack = ArrayList<Int64>()
        Expectations.expectEmpty(haystack)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testExpectNotEmpty() {
        let haystack = ArrayList<Int64>([1, 2, 3, 10086])
        Expectations.expectNotEmpty(haystack)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testArrayListExpectContains() {
        let haystack = ArrayList<Int64>([1, 2, 3, 10086])
        Expectations.expectContains(haystack, 10086)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testArrayListExpectNotContains() {
        let haystack = ArrayList<Int64>([1, 2, 3, 10086])
        Expectations.expectNotContains(haystack, 4)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testHashSetExpectContains() {
        let haystack = HashSet<Int64>([1, 2, 3, 10086])
        Expectations.expectContains(haystack, 10086)

        // TODO:
        // Fail cases.
        // ...
    }

    @TestCase
    public func testHashSetExpectNotContains() {
        let haystack = HashSet<Int64>([1, 2, 3, 10086])
        Expectations.expectNotContains(haystack, 4)

        // TODO:
        // Fail cases.
        // ...
    }
}
