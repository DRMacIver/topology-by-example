---
name: 'Compact almost discrete spaces have a compact-open topological homeomorphism group'
kind: implication
hypotheses: [almost-discrete, compact]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.compactOpenHomeoGroup_of_compact
---
## Statement

Every [compact](../properties/compact.md) [almost discrete](../properties/almost-discrete.md) space has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Let $X$ be such a space, and let $p$ be its only point that is not isolated. Every homeomorphism of $X$ fixes $p$. A compact set that does not contain $p$ is
finite, because its points are isolated. We verify the condition of the [criterion for almost discrete spaces](almost-discrete-compact-open-criterion.md). Let $K$ be compact, let $U$ be open, and let $g$ be a homeomorphism
with $g(K) \subseteq U$. We need a finite set $F$ such that every homeomorphism $f$ that agrees with $g$ on $F$ satisfies $f(K) \subseteq U$.

If $p \notin K$, then $K$ is finite, and we take $F = K$. Suppose that $p \in K$. Then $p = g(p) \in U$. The set $X \setminus U$ is closed, hence compact, and does not contain $p$, so it is finite. Let $F = g^{-1}(X \setminus U)$, and let $f$ agree with $g$ on $F$. If $x \in K$ and $f(x) \notin U$, let $z = g^{-1}(f(x))$. Then $z \in F$ and $f(z) = g(z) = f(x)$, so $z = x$ and $g(x) = f(x) \notin U$. This contradicts $g(K) \subseteq U$. $\blacksquare$
