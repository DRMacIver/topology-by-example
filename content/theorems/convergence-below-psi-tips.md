---
name: 'The double orthogonal as convergence below the tips of a Ψ-space'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.UnderPsi.converges
---
## Statement

Take any family $\mathcal B$ of subsets of $\mathbb N$. Form its
[Ψ-space](../families/psi-spaces/index.md) using the same neighbourhood
rule even if the members are finite or not almost disjoint. Add a
point $p$ whose open neighbourhoods are obtained by adjoining $p$
to an open set containing all tips.

Write $\mathcal B^\perp$ for the sets meeting every member of $\mathcal B$
finitely. A set $S$ in the extension converges to $p$ exactly when
$$
S\cap\mathbb N\in\mathcal B^{\perp\perp}.
$$
Here convergence means that each neighbourhood of $p$ contains all
but finitely many points of $S$.

## Proof

The complement of an open neighbourhood of $p$ consists of natural
numbers. At the tip for $b\in\mathcal B$, openness says exactly that
this complement meets $b$ finitely. Thus the possible complements
are precisely the members of $\mathcal B^\perp$, which gives the
criterion. $\blacksquare$
