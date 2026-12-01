---
name: The Riesz homeomorphism
order: 10
status: lean
lean: TopologyByExample.WeakHilbert.riesz
references:
  - {source: kehle-2025, locator: 'Theorem 5.17'}
---
## Statement

The map $J:H\to H^*$ given by $Jx(y)=\langle x,y\rangle$ is a
homeomorphism from the weak topology on $H$ to the weak-star topology
on its continuous dual $H^*$.

## Proof

The Riesz representation theorem makes $J$ a linear isometric bijection.
Evaluating $Jx$ at a fixed $y$ gives the weakly continuous function
$x\mapsto\langle x,y\rangle$, so $J$ is weak-to-weak-star continuous.
Conversely, each continuous linear functional on $H$ has the form $Jy$.
Real inner-product symmetry gives $(Jy)(J^{-1}f)=f(y)$, a weak-star
continuous function of $f$. These functionals generate the weak topology,
which proves continuity of $J^{-1}$. $\blacksquare$
