---
name: Multiplying by an acyclic space preserves and reflects acyclicity
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.acyclic, ~arg1.acyclic, result.acyclic]
  - [~arg2.acyclic, ~result.acyclic, arg1.acyclic]
  - [~arg1.acyclic, ~result.acyclic, arg2.acyclic]
status: lean
lean: TopologyByExample.AcyclicFactor.prod_acyclic_iff_of_acyclic_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.AcyclicFactor.prod_acyclic_iff_of_acyclic_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.AcyclicFactor.prod_acyclic_iff_of_acyclic_right _ _ _ _ hY).mp hXY, fun hX hXY ↦ (@TopologyByExample.AcyclicFactor.prod_acyclic_iff_of_acyclic_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [acyclic](../properties/acyclic.md), then the
[product](../operators/product.md) $X\times Y$ is acyclic if and only
if $X$ is acyclic. The same holds with the factors interchanged.

## Proof

We show that projection induces isomorphisms on singular homology
over a commutative ring $R$ whenever $Y$ is nonempty and path connected and
$H_n(Y;R)=0$ for $n>0$. Fix $y\in Y$ and write $e(x,z)=(x,y)$.

On singular chains of $X\times Y$ construct operators $P_n$ of degree
one, natural in $X$, satisfying
$$
\partial P_n=1-e_*-P_{n-1}\partial
$$
with $P_{-1}=0$. Suppose the lower degrees have been constructed.
For each singular simplex $\sigma:\Delta^n\to Y$, apply the right
side to $(\mathrm{id},\sigma)$ in $\Delta^n\times Y$.
In degree zero the result bounds a path. In positive degree it is a
cycle by the preceding identity and $\partial^2=0$. It therefore
bounds, since $\Delta^n\times Y$ is homotopy equivalent to $Y$.
Choose a filling for each $\sigma$.

For a simplex $(\tau,\sigma)$ in $X\times Y$, define $P_n(\tau,\sigma)$
by pushing the chosen filling forward along $\tau\times\mathrm{id}$.
Extend linearly. This is natural in $X$, and naturality of the right
side gives the required identity. Thus $e$ induces the identity in
homology. Projection and the section at $y$ induce inverse isomorphisms.

Take $R=\mathbb Z$. Path connectedness passes to the product with $Y$
and projects back to $X$, giving the equivalence. Interchanging the
factors is a homeomorphism. $\blacksquare$
