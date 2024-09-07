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

package assert4cj.unittest

import std.unittest.testmacro.*

/**
 * Assertions class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/08/04
 */
public open class Assertions {

    // ----------------------------------------------------------------

    /**
     * 断言两个 `<T>` 对象相等
     * |- `==`
     *
     * @param expected 期望的 T 对象, T 必须实现 `Equatable`.
     * @param actual 实际的 T 对象, T 必须实现 `Equatable`.
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertEquals<T>(expected: T, actual: T, message: Array<String>) where T <: Equatable<T> {
        if (expected != actual) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: \${expected} != \${actual}")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言布尔表达式为真
     * |- true
     *
     * @param expected 期望的 `<Bool>` 类型值或表达式
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertTrue(expected: Bool, message: Array<String>) {
        if (!expected) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: ${!expected},  Actual: ${expected}")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言布尔表达式为假
     * |- false
     *
     * @param expected 期望的 `<Bool>` 类型值或表达式
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertFalse(expected: Bool, message: Array<String>) {
        if (expected) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: ${!expected},  Actual: ${expected}")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言两 `<T>` 类型, 左值大于右值
     * |- `>`
     *
     * @param left 左值, T 必须实现 `Comparable`
     * @param right 右值, T 必须实现 `Comparable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertGt<T>(left: T, right: T, message: Array<String>) where T <: Comparable<T> {
        if (left <= right) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: left > right,  Actual: left <= right")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言两 `<T>` 类型, 左值大于等于右值
     * |- `>=`
     *
     * @param left 左值, T 必须实现 `Comparable`
     * @param right 右值, T 必须实现 `Comparable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertGte<T>(left: T, right: T, message: Array<String>) where T <: Comparable<T> {
        if (left < right) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: left >= right,  Actual: left < right")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言两 `<T>` 类型, 左值小于右值
     * |- `<`
     *
     * @param left 左值, T 必须实现 `Comparable`
     * @param right 右值, T 必须实现 `Comparable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertLt<T>(left: T, right: T, message: Array<String>) where T <: Comparable<T> {
        if (left >= right) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: left < right,  Actual: left >= right")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言两 `<T>` 类型, 左值小于等于右值
     * |- `<=`
     *
     * @param left 左值, T 必须实现 `Comparable`
     * @param right 右值, T 必须实现 `Comparable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertLte<T>(left: T, right: T, message: Array<String>) where T <: Comparable<T> {
        if (left > right) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: left <= right,  Actual: left > right")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `Option<T>` 类型为 `Option<T>.None`.
     *
     * @param expected 期望的 `Option<T>` 对象
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertNone<T>(expected: Option<T>, message: Array<String>) {
        if (expected.isSome()) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: None,  Actual: Some(x)")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言 `Option<T>` 类型为 `Option<T>.Some(T)`.
     *
     * @param expected 期望的 `Option<T>` 对象
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertSome<T>(expected: Option<T>, message: Array<String>) {
        if (expected.isNone()) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Some(x),  Actual: None")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `<Collection<T>>` 列表为空
     *
     * @param elements `Collection<T>` 类型列表
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertEmpty<T>(elements: Collection<T>, message: Array<String>) {
        if (elements.size > 0) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Empty")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言 `<Collection<T>>` 列表不为空
     *
     * @param elements `Collection<T>` 类型列表
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertNotEmpty<T>(elements: Collection<T>, message: Array<String>) {
        if (elements.isEmpty()) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Not empty")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `<Set<T>>` 列表为空
     *
     * @param elements `Set<T>` 类型列表, T 必须实现 `Equatable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertEmpty<T>(elements: Set<T>, message: Array<String>) where T <: Equatable<T> {
        if (elements.size > 0) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Empty")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言 `<Set<T>>` 列表不为空
     *
     * @param elements `Set<T>` 类型列表, T 必须实现 `Equatable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertNotEmpty<T>(elements: Set<T>, message: Array<String>) where T <: Equatable<T> {
        if (elements.isEmpty()) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Not empty")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `<HashSet<T>>` 列表为空
     *
     * @param elements `HashSet<T>` 类型列表, T 必须实现 `Hashable` 和 `Equatable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertEmpty<T>(elements: HashSet<T>, message: Array<String>) where T <: Hashable & Equatable<T> {
        if (elements.size > 0) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Empty")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言 `<HashSet<T>>` 列表不为空
     *
     * @param elements `HashSet<T>` 类型列表, T 必须实现 `Hashable` 和 `Equatable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertNotEmpty<T>(elements: HashSet<T>, message: Array<String>) where T <: Hashable & Equatable<T> {
        if (elements.isEmpty()) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Not empty")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `<HashMap<K, V>>` 为空
     *
     * @param elements `HashMap<K, V>` 类型元素集, K 类型必须实现 `Hashable` 和 `Equatable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertEmpty<K, V>(elements: HashMap<K, V>, message: Array<String>) where K <: Hashable & Equatable<K> {
        if (elements.size > 0) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Empty")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言 `<HashMap<K, V>>` 不为空
     *
     * @param elements `HashMap<K, V>` 类型元素集, K 类型必须实现 `Hashable` 和 `Equatable`
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertNotEmpty<K, V>(elements: HashMap<K, V>, message: Array<String>) where K <: Hashable & Equatable<K> {
        if (elements.isEmpty()) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Not empty")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言列表 `ArrayList<T>` 包含期望元素 `T`
     *
     * @param elements `ArrayList<T>` 元素列表, T 必须实现 `Equatable`
     * @param expected 期望 `<T>` 类型元素
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertContains<T>(elements: ArrayList<T>, expected: T, message: Array<String>) where T <: Equatable<T> {
        if (!elements.contains(expected)) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Contaions")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言列表 `ArrayList<T>` 不包含期望元素 `T`
     *
     * @param elements `ArrayList<T>` 元素列表, T 必须实现 `Equatable`
     * @param expected 期望 `<T>` 类型元素
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertNotContains<T>(elements: ArrayList<T>, expected: T, message: Array<String>) where T <: Equatable<T> {
        if (elements.contains(expected)) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Not contaions")
            }

            throw AssertException(message[0])
        }
    }

    // ----------------------------------------------------------------

    /**
     * 断言列表 `HashSet<T>` 包含期望元素 `T`
     *
     * @param elements `HashSet<T>` 元素列表, T 必须实现 `Hashable` 和 `Equatable`
     * @param expected 期望 `<T>` 类型元素
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertContains<T>(elements: HashSet<T>, expected: T, message: Array<String>) where T <: Hashable & Equatable<T> {
        if (!elements.contains(expected)) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Contaions")
            }

            throw AssertException(message[0])
        }
    }

    /**
     * 断言列表 `HashSet<T>` 不包含期望元素 `T`
     *
     * @param elements `HashSet<T>` 元素列表, T 必须实现 `Hashable` 和 `Equatable`
     * @param expected 期望 `<T>` 类型元素
     * @param message 当断言失败时的异常信息, 非必须
     * @throws `AssertException` 断言失败将抛出的异常
     */
    public static func assertNotContains<T>(elements: HashSet<T>, expected: T, message: Array<String>) where T <: Hashable & Equatable<T> {
        if (elements.contains(expected)) {
            if (message.isEmpty()) {
                throw AssertException("Assert failed: Expected: Not contaions")
            }

            throw AssertException(message[0])
        }
    }
}
