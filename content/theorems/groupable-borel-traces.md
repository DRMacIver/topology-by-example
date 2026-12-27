---
name: Groupable ω-subcovers on Borel traces
kind: general
concerns:
  properties: [polish, omega-choose-groupable]
status: lean
lean: TopologyByExample.GroupableLuzin.ExtendsCovers.groupable_inter
---
## Statement

Let $Y$ be a subset of a [Polish](../properties/polish.md) space $X$.
Suppose that whenever a sequence of Borel subsets of $X$ contains each
finite subset of $Y$ in one member, it contains each finite subset of
some comeager Borel superset of $Y$ in one member.
Then for every Borel $D\subseteq X$ the space $Y\cap D$ has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Let $\mathcal U$ be an open $\omega$-cover of $Y\cap D$.
The subspace is second countable, so there is a
[countable $\omega$-subcover](second-countable-implies-omega-lindelof.md).
List it as $U_n$, choosing one open $V_n\subseteq X$ with
$V_n\cap Y\cap D=U_n$ for each distinct member.

The Borel sets $V_n\cup(X\setminus D)$ contain every finite subset of $Y$
in one member. Take the comeager Borel superset $T$ given by the hypothesis.
Then $V_n\cap T\cap D$ form an $\omega$-cover of $T\cap D$.
They cover finite sets by the choice of $T$, and each misses a point
of $Y\cap D$.

A Borel subspace of a Polish space is a continuous image of a Polish space.
So $T\cap D$ has groupable $\omega$-subcovers by the results for
[Polish spaces](polish-implies-omega-choose-groupable.md) and
[continuous images](omega-choose-groupable-continuous-images.md).
Choose a grouped subcover and restrict its members to $Y\cap D$.
Distinct members have distinct restrictions because there was only one
lift for each $U_n$. Hence the finite blocks remain disjoint.
Every finite subset of $Y\cap D$ still lies in one member of each
sufficiently late block. $\blacksquare$
