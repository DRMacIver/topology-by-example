---
name: 'Families with analytic restrictions in the pointwise topology'
kind: general
concerns:
  spaces: [mad-psi-space, cp-mad-psi-space]
  operators: [pointwise-function-space]
  properties: [separable]
status: lean
lean: TopologyByExample.ParameterizedHL.cp_nowhere_dense
---
## Statement

Let $\mathcal A$ be an
[infinite maximal almost-disjoint family](infinite-maximal-almost-disjoint-family.md)
on $\mathbb N$ and put $X=\Psi(\mathcal A)$ with its
[usual topology](psi-compact-traces.md).
If $E\subseteq C_p(X,\mathbb R)$ has an
[analytic](../glossary/analytic-and-projective-sets.md) set of restrictions
to $\mathbb N$, then $E$ is
[nowhere dense](../glossary/meagre-and-nowhere-dense.md) for the
[topology of pointwise convergence](../operators/pointwise-function-space.md).

## Proof

The set of isolated points has [no compact bound](psi-compact-traces.md).
Indeed, a finite subfamily of $\mathcal A$ misses all but finitely many
points of each member outside it. By the
[common limits theorem](psi-analytic-common-limits.md), there are distinct
added points $p_M,p_N$ at which every $f\in E$ takes equal values.
The set
$$
H=\{f\in C_p(X,\mathbb R):f(p_M)=f(p_N)\}
$$
is closed by continuity of the evaluations. The set $\{p_M\}\cup M$ is
clopen, since each other member of $\mathcal A$ meets $M$ only finitely.
Adding any nonzero multiple of its characteristic function to $f\in H$
takes $f$ outside $H$, and these perturbations converge pointwise to $f$
as the multiplier tends to zero. Thus $H$ has empty interior, as does its subset $\overline E$. $\blacksquare$
