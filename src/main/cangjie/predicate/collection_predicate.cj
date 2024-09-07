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

package assert4cj.predicate

/**
 * CollectionPredicate interface.
 * |- `Collection` 断言接口
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/09/05
 */
public interface CollectionPredicate<T> <: AssertPredicate where T <: Comparable<T> {

    // ---------------------------------------------------------------- isEmpty

    /**
     * 断言 `Collection<T>` 是否为空.
     *
     * @param elements `Collection<T>` 元素列表, 支持 `Option<T>` 自动装箱
     * @return `Bool` true: 空, false: 非空
     */
    static func isEmpty(elements: Option<Collection<T>>): Bool {
        return elements.isNone() || elements.getOrThrow().isEmpty()
    }

    // ---------------------------------------------------------------- isNotEmpty

    /**
     * 断言 `Collection<T>` 不为空.
     *
     * @param elements `Collection<T>` 元素列表, 支持 `Option<T>` 自动装箱
     * @return `Bool` true: 空, false: 非空
     */
    static func isNotEmpty(elements: Option<Collection<T>>): Bool {
        return elements.isSome() && !elements.getOrThrow().isEmpty()
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `ArrayList<T>` 是否包含指定元素 `T`.
     *
     * @param haystack `ArrayList<T>` 元素列表, 支持 `Option<T>` 自动装箱
     * @param needle 指定 `T` 元素, 支持 `Option<T>` 自动装箱
     * @return `Bool` true: 包含, false: 不包含
     */
    static func isContains(haystack: Option<ArrayList<T>>, needle: Option<T>): Bool {
        if (needle.isNone() || needle.isNone()) {
            return false
        }

        return haystack.isSome() && needle.isSome() && haystack.getOrThrow().contains(needle.getOrThrow())
    }

    /**
     * 断言 `ArrayList<T>` 是否包含指定元素 `T`.
     *
     * @param haystack `ArrayList<T>` 元素列表, 支持 `Option<T>` 自动装箱
     * @param needle 指定 `T` 元素, 支持 `Option<T>` 自动装箱
     * @return `Bool` true: 不包含, false: 包含
     */
    static func isNotContains(haystack: Option<ArrayList<T>>, needle: Option<T>): Bool {
        return !isContains(haystack, needle)
    }

    // ----------------------------------------------------------------

    /**
     * 断言 `Set<T>` 是否包含指定元素 `T`.
     *
     * @param haystack `Set<T>` 元素列表, 支持 `Option<T>` 自动装箱
     * @param needle 指定 `T` 元素, 支持 `Option<T>` 自动装箱
     * @return `Bool` true: 包含, false: 不包含
     */
    static func isContains(haystack: Option<Set<T>>, needle: Option<T>): Bool {
        if (needle.isNone() || needle.isNone()) {
            return false
        }

        return haystack.isSome() && needle.isSome() && haystack.getOrThrow().contains(needle.getOrThrow())
    }

    /**
     * 断言 `Set<T>` 是否包含指定元素 `T`.
     *
     * @param haystack `Set<T>` 元素列表, 支持 `Option<T>` 自动装箱
     * @param needle 指定 `T` 元素, 支持 `Option<T>` 自动装箱
     * @return `Bool` true: 不包含, false: 包含
     */
    static func isNotContains(haystack: Option<Set<T>>, needle: Option<T>): Bool {
        return !isContains(haystack, needle)
    }
}
