---
name: 'The double orthogonal test'
order: 4
status: lean
lean: TopologyByExample.IdealPoint.System.frechet_iff
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: 'Section 9, Theorem 9.2, second assertion'
---
## Statement

The space $Z(\mathcal I)$ is [Fréchet–Urysohn](../../../properties/frechet-urysohn.md)
if and only if $\mathcal I=\mathcal I^{\perp\perp}$.

## Proof

*From sequences to the double orthogonal.* Every small set belongs to $\mathcal I^{\perp\perp}$. If the
space is Fréchet–Urysohn, every positive set contains the infinite
[range of a sequence converging to $p$](convergence.md).
This range belongs to $\mathcal I^\perp$, so the positive set
cannot belong to $\mathcal I^{\perp\perp}$.

*From the double orthogonal to sequences.* Under the equality, each positive $A$ meets some
$B\in\mathcal I^\perp$ in an infinite set. Choose distinct points
of $A\cap B$ to obtain a sequence converging to $p$. The other
points of the space are isolated. $\blacksquare$
