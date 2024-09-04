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
 * Predicate interface.
 * |- 断言根接口
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/09/04
 */
public interface Predicate<T> {
    /**
     * 断言函数
     * |- 默认: 假, 需要子类自行实现具体的断言逻辑判定
     *
     * @param target 目标字符串
     * @param T T 类型
     * @return `Bool`
     */
    static func test(target: Option<T>): Bool
}
