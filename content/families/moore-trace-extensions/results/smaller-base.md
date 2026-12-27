---
name: 'Lifting a smaller base'
order: 4
status: lean
lean: TopologyByExample.MooreTraces.Data.liftBasis
---
## Statement

Suppose $\mathcal D\subseteq\mathcal B$ is still a base of $X$.
Then the lifts $D^m$ with $D\in\mathcal D$ and $m\in\mathbb N$,
together with the added singletons, form a base of $Y$.

## Proof

Given $x\in B\in\mathcal B$, take $D\in\mathcal D$ with
$x\in D\subseteq B$. As $A_D\subseteq^*A_B$, for each $k$
some $D^m$ lies in $B^k$. The singletons handle the remaining points. $\blacksquare$
