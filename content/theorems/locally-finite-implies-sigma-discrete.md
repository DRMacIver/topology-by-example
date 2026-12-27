---
name: Locally finite spaces are σ-discrete
kind: implication
hypotheses: [locally-finite]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.of_locallyFinite
---
## Statement

Every [locally finite](../properties/locally-finite.md) space is
[σ-discrete](../properties/sigma-discrete.md).

## Proof

Each point $x$ has a finite [least open neighbourhood](locally-finite-implies-alexandrov.md)
$U_x$. For each finite subset $U$ fix an injection $f_U:U\to\mathbb N$.
Assign $x$ the pair $(|U_x|,f_{U_x}(x))$.

If $y\in U_x$ has the same pair as $x$, then $U_y\subseteq U_x$ and the
two finite sets have equal size. Hence $U_y=U_x$, so equality of the
second entries gives $y=x$. Thus the points with each given pair form
a discrete subspace. There are only countably many pairs. $\blacksquare$
