---
name: Large intersections with the blocks of a partition
kind: general
concerns:
  properties: [finite, toronto]
status: lean
lean: TopologyByExample.TorontoStudy.many_large_fibres
---
## Statement

Let $|X|=\kappa$ be infinite and let $p:X\to I$ have all fibres of
size less than $\kappa$, where $|I|=\operatorname{cf}(\kappa)<\kappa$.
If $A\subseteq X$ has size $\kappa$, then for every cardinal $\mu<\kappa$
there are $|I|$ indices $i$ with $|A\cap p^{-1}(\{i\})|\ge\mu$.

## Proof

Suppose fewer indices satisfy the inequality. The union of the
corresponding fibres has cardinality less than $\kappa$, since
the sizes of fewer than $\operatorname{cf}(\kappa)$ smaller sets
are bounded below $\kappa$. The remaining intersections with $A$
have union of size at most $|I|\cdot\mu<\kappa$. Together these
sets cover $A$, which is impossible. $\blacksquare$
