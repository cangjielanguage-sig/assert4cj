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

    static func isEmpty(elements: Option<Collection<T>>): Bool {
        return elements.isNone() || elements.getOrThrow().isEmpty()
    }

    // ---------------------------------------------------------------- isNotEmpty

    static func isNotEmpty(elements: Option<Collection<T>>): Bool {
        return elements.isSome() && !elements.getOrThrow().isEmpty()
    }
}
