---
name: 'Almost discrete Alexandrov spaces have a compact-open topological homeomorphism group'
kind: implication
hypotheses: [almost-discrete, alexandrov]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.compactOpenHomeoGroup_of_alexandrov
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) [Alexandrov](../properties/alexandrov.md) space has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Let $X$ be such a space, and let $p$ be its only point that is not isolated. Every homeomorphism of $X$ fixes $p$. A compact set that does not contain $p$ is
finite, because its points are isolated. We verify the condition of the [criterion for almost discrete spaces](almost-discrete-compact-open-criterion.md). Let $K$ be compact, let $U$ be open, and let $g$ be a homeomorphism
with $g(K) \subseteq U$. We need a finite set $F$ such that every homeomorphism $f$ that agrees with $g$ on $F$ satisfies $f(K) \subseteq U$.

If $p \notin K$, then $K$ is finite, and we take $F = K$. Suppose that $p \in K$. Then $p = g(p) \in U$. Let $M$ be the least neighbourhood of $p$, which is open. The set $F = K \setminus M$ is compact and does not contain $p$, so it is finite. Let $f$ agree with $g$ on $F$. Then $f(F) \subseteq U$. Since $f^{-1}(U)$ is a neighbourhood of $p$, it contains $M$, and so $f(M) \subseteq U$. Hence $f(K) \subseteq U$. $\blacksquare$
