---
name: A right-order tail extension is never ω-bounded
kind: general
status: lean
lean: TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
concerns:
  properties: [omega-bounded]
---
## Statement

Let $Y$ be the disjoint union of a space $X$ and the set $\omega_1$ of
countable ordinals. Take as open sets the open subsets of $X$ together
with the unions of $X$ and initial segments of $\omega_1$. Then $Y$ is
not [ω-bounded](../properties/omega-bounded.md).

## Proof

Every neighbourhood of an ordinal contains the ordinal $0$, so the
closure of $\{0\}$ contains all of $\omega_1$. The sets
$X \cup [0,\alpha]$ for $\alpha<\omega_1$ form an increasing open cover
of $Y$. No finite subfamily covers the closure of $\{0\}$, since every
finite set of countable ordinals has a strict upper bound in $\omega_1$.
Thus even a singleton can have noncompact closure. $\blacksquare$
