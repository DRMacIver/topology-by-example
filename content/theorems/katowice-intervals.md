---
name: Order isomorphisms modulo finite sets preserve infinite sizes
kind: general
concerns:
  operators: [discrete-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.mk_eq_of_modFin_iso
---
## Statement

Let $\Phi$ be an order isomorphism from $\mathcal P(X)/\mathrm{Fin}$
onto $\mathcal P(Y)/\mathrm{Fin}$, where $[A]\le [C]$ means
$A\setminus C$ is finite and equality means finite symmetric difference.
If $A\subseteq X$ is infinite and $\Phi([A])=[B]$, then $|A|=|B|$.

## Proof

Since $[A]$ lies strictly above the least element, so does $[B]$,
and $B$ is infinite. [Restricting the isomorphism](katowice-order-restriction.md)
gives isomorphic quotient orders on $A$ and $B$. Apply the
[classification of powersets modulo finite sets](katowice-orders.md). $\blacksquare$
