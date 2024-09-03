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
 * Expectations class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/08/06
 */
public open class Expectations {

    // ----------------------------------------------------------------

    /**
     * 断言两个 `<T>` 对象相等
     * |- `==`
     *
     * @param expected 期望的 T 对象, T 必须实现 `Equatable`.
     * @param actual 实际的 T 对象, T 必须实现 `Equatable`.
     */
    public static func expectEquals<T>(expected: T, actual: T) where T <: Equatable<T> {
        @Expect(expected, actual)
    }

    // ----------------------------------------------------------------

    /**
     * 断言布尔表达式为真
     * |- true
     *
     * @param expected 期望的 `<Bool>` 类型值或表达式
     */
    public static func expectTrue(expected: Bool) {
        @Expect(expected)
    }

    /**
     * 断言布尔表达式为假
     * |- false
     *
     * @param expected 期望的 `<Bool>` 类型值或表达式
     */
    public static func expectFalse(expected: Bool) {
        @Expect(!expected)
    }

    // ----------------------------------------------------------------

    /**
     * 断言两 `<T>` 类型, 左值大于右值
     * |- `>`
     *
     * @param left 左值, T 必须实现 `Comparable`
     * @param right 右值, T 必须实现 `Comparable`
     */
    public static func expectGt<T>(left: T, right: T) where T <: Comparable<T> {
        @Expect(left > right)
    }

    /**
     * 断言两 `<T>` 类型, 左值大于等于右值
     * |- `>=`
     *
     * @param left 左值, T 必须实现 `Comparable`
     * @param right 右值, T 必须实现 `Comparable`
     */
    public static func expectGte<T>(left: T, right: T) where T <: Comparable<T> {
        @Expect(left >= right)
    }

    // ----------------------------------------------------------------

    /**
     * 断言两 `<T>` 类型, 左值小于右值
     * |- `<`
     *
     * @param left 左值, T 必须实现 `Comparable`
     * @param right 右值, T 必须实现 `Comparable`
     */
    public static func expectLt<T>(left: T, right: T) where T <: Comparable<T> {
        @Expect(left < right)
    }

    /**
     * 断言两 `<T>` 类型, 左值小于等于右值
     * |- `<=`
     *
     * @param left 左值, T 必须实现 `Comparable`
     * @param right 右值, T 必须实现 `Comparable`
     */
    public static func expectLte<T>(left: T, right: T) where T <: Comparable<T> {
        @Expect(left <= right)
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `Option<T>` 类型为 `Option<T>.None`.
     *
     * @param expected 期望的 `Option<T>` 对象
     */
    public static func expectNone<T>(expected: Option<T>) {
        @Expect(expected.isNone())
    }

    /**
     * 断言 `Option<T>` 类型为 `Option<T>.Some(T)`.
     *
     * @param expected 期望的 `Option<T>` 对象
     */
    public static func expectSome<T>(expected: Option<T>) {
        @Expect(expected.isSome())
    }

    // ----------------------------------------------------------------

     /**
     * 断言 `<Collection<T>>` 列表为空
     *
     * @param elements `Collection<T>` 类型列表
     */
    public static func expectEmpty<T>(elements: Collection<T>) {
        @Expect(elements.isEmpty())
    }

    /**
     * 断言 `<Collection<T>>` 列表不为空
     *
     * @param elements `Collection<T>` 类型列表
     */
    public static func expectNotEmpty<T>(elements: Collection<T>) {
        @Expect(!elements.isEmpty())
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `<Set<T>>` 列表为空
     *
     * @param elements `Set<T>` 类型列表, T 必须实现 `Equatable`
     */
    public static func expectContains<T>(elements: ArrayList<T>, expected: T) where T <: Equatable<T> {
        @Expect(elements.contains(expected))
    }

    /**
     * 断言 `<Set<T>>` 列表为空
     *
     * @param elements `Set<T>` 类型列表, T 必须实现 `Equatable`
     */
    public static func expectNotContains<T>(elements: ArrayList<T>, expected: T) where T <: Equatable<T> {
        @Expect(!elements.contains(expected))
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `<HashSet<T>>` 列表为空
     *
     * @param elements `HashSet<T>` 类型列表, T 必须实现 `Hashable` 和 `Equatable`
     */
    public static func expectContains<T>(elements: HashSet<T>, expected: T) where T <: Hashable & Equatable<T> {
        @Expect(elements.contains(expected))
    }

    /**
     * 断言 `<HashSet<T>>` 列表不为空
     *
     * @param elements `HashSet<T>` 类型列表, T 必须实现 `Hashable` 和 `Equatable`
     */
    public static func expectNotContains<T>(elements: HashSet<T>, expected: T) where T <: Hashable & Equatable<T> {
        @Expect(!elements.contains(expected))
    }
}
