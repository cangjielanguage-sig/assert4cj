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
 * AssertPredicate interface.
 * |- 断言接口
 * |- 基于 [`Option`] 的拆装箱功能, 故意把部分参数类型设计为 `Option`.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/09/04
 */
public interface StringPredicate <: AssertPredicate<String> {

    // ---------------------------------------------------------------- test

    static func test(target: Option<String>): Bool {
        // 注意: isNotEmpty() 来自于: `String` 扩展, @see `lib.cj`
        return target.isSome() && target.getOrThrow().isNotEmpty()
    }

    // ---------------------------------------------------------------- isEmpty

    /**
     * 判断给定字符串是否为空
     *
     * @param target 目标字符串
     * @return `Bool`
     */
    static func isEmpty(target: Option<String>): Bool {
        return target.isNone() || target.getOrThrow().isEmpty()
    }

    /**
     * 判断给定字符串不为空
     *
     * @param target 目标字符串
     * @return `Bool`
     */
    static func isNotEmpty(target: Option<String>): Bool {
        return !isEmpty(target)
    }

    // ---------------------------------------------------------------- startsWith

    /**
     * 判断给定字符串是否以指定的字符串开头
     *
     * @param target 目标字符串
     * @param prefix 指定前缀
     * @return `Bool`
     */
    static func isStartsWith(target: Option<String>, prefix: String): Bool {
        if (target.isNone() || isEmpty(prefix)) {
            return false
        }

        return target.getOrThrow().startsWith(prefix)
    }

    /**
     * 判断给定字符串不以指定的字符串开头
     *
     * @param target 目标字符串
     * @param prefix 指定前缀
     * @return `Bool`
     */
    static func isNotStartsWith(target: Option<String>, prefix: String): Bool {
        return !isStartsWith(target, prefix)
    }

    // ---------------------------------------------------------------- endsWith

    /**
     * 判断给定字符串是否以指定的字符串结尾
     *
     * @param target 目标字符串
     * @param suffix 指定后缀
     * @return `Bool`
     */
    static func isEndsWith(target: Option<String>, suffix: String): Bool {
        if (target.isNone() || isEmpty(suffix)) {
            return false
        }

        return target.getOrThrow().endsWith(suffix)
    }

    /**
     * 判断给定字符串不以指定的字符串结尾
     *
     * @param target 目标字符串
     * @param suffix 指定后缀
     * @return `Bool`
     */
    static func isNotEndsWith(target: Option<String>, suffix: String): Bool {
        return !isEndsWith(target, suffix)
    }

    // ---------------------------------------------------------------- isEquals

    /**
     * 判断给定两字符串是否相等
     *
     * @param expected 期望字符串
     * @param actual 实际字符串
     * @return `Bool`
     */
    static func isEquals(expected: Option<String>, actual: Option<String>): Bool {
        if (expected.isNone() && actual.isNone()) {
            return true
        }

        return expected.isSome() && actual.isSome() && expected.getOrThrow() == actual.getOrThrow()
    }

    /**
     * 判断给定两字符串不相等
     *
     * @param expected 期望字符串
     * @param actual 实际字符串
     * @return `Bool`
     */
    static func isNotEquals(expected: Option<String>, actual: Option<String>): Bool {
        return !isEquals(expected, actual)
    }

    // ---------------------------------------------------------------- isContains

    /**
     * 判断给定符串是否包含指定的字符串
     *
     * @param haystack 目标字符串
     * @param needle 指定字符串
     * @return `Bool`
     */
    static func isContains(haystack: Option<String>, needle: Option<String>): Bool {
        if (needle.isNone() || isEmpty(needle)) {
            return true
        }

        return haystack.isSome() && needle.isSome() && haystack.getOrThrow().contains(needle.getOrThrow())
    }

    /**
     * 判断给定符串不包含指定的字符串
     *
     * @param haystack 目标字符串
     * @param needle 指定字符串
     * @return `Bool`
     */
    static func isNotContains(haystack: Option<String>, needle: Option<String>): Bool {
        return !isContains(haystack, needle)
    }
}
