---
name: "Alternating countable operations on a field of sets"
kind: general
status: lean
lean: TopologyByExample.Miller.alt_iff
---
## Statement

Let $D$ be a *field of sets* on $X$, a family containing the empty
set and closed under finite unions and complements in $X$. Define
the *additive levels* by
$$L_0(D)=D,\qquad
L_{n+1}(D)=\left\{\bigcup_{i<\omega} E_i^c\ \middle|\ E_i\in L_n(D)
\text{ for every }i\right\}.$$
The [alternating level](ordinal-sum-alternating-levels.md) $A_n(D)$
is $L_n(D)$ at odd $n$ and $\{E:E^c\in L_n(D)\}$ at even $n$.

## Proof

The assertion holds at zero since $D$ is closed under complements.
If $n$ is even, the countable unions of complements of members
of $L_n(D)$ form $L_{n+1}(D)$ by definition. If $n$ is odd, a set
is the intersection of a sequence of members of $L_n(D)$ exactly
when its complement is the union of their complements. This proves
the induction step in both cases. $\blacksquare$
