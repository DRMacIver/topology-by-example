---
value: false
status: lean
lean: TopologyByExample.CocountableAttachment.Large.not_homogeneous
---
## Proof

Countable sets of added points are closed, since their complements are open. A compact set contains only finitely many added points: otherwise it would contain an infinite countable set of added points, which is closed and, since all its subsets are closed, discrete.

A point of the unit interval is the limit of an injective sequence. No added point $d \in D$ is. Suppose that $v_n \to d$ is injective. The compact set $\{d\} \cup \{v_n\}$ contains only finitely many added points, so the union of $[0,1]$ and those added points other than $d$ is closed. Its complement is a neighbourhood of $d$ that contains $v_n$ only when $v_n = d$, so $v_n = d$ for all large $n$, contradicting injectivity. A homeomorphism preserves limits of injective sequences, so none takes a point of the interval to an added point. $\blacksquare$
