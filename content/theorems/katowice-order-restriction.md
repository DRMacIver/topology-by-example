---
name: Restriction to corresponding classes modulo finite sets
kind: general
concerns:
  operators: [discrete-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.restrictModFinIso
references:
- source: rodrigues-katowice
  locator: Accompanying proof, restriction to principal intervals
---
## Statement

Let $\Phi$ be an order isomorphism from $\mathcal P(X)/\mathrm{Fin}$
onto $\mathcal P(Y)/\mathrm{Fin}$. Here $[D]\le [E]$ means
$D\setminus E$ is finite and equality means finite symmetric difference.
Suppose that $A\subseteq X$ and $B\subseteq Y$ satisfy $\Phi([A])=[B]$.
Then $\mathcal P(A)/\mathrm{Fin}$ and $\mathcal P(B)/\mathrm{Fin}$
are order isomorphic.

## Proof

The interval below $[A]$ is the order of subsets of $A$ modulo
finite sets. Each class in that interval has a representative
contained in $A$, obtained by intersecting with $A$. The comparison
of two subsets of $A$ is independent of the ambient set.
The same holds for $B$. Restricting $\Phi$ to these intervals
gives the required isomorphism. $\blacksquare$
