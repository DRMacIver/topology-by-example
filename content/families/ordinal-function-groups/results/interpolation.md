---
name: 'Finite interpolation'
order: 1
status: lean
lean: TopologyByExample.OrdinalFunction.interpolate
---
## Statement

For each map $v:K\to G$ and finite $D\subseteq K$ some
$f\in H_\alpha(G)$ agrees with $v$ on $D$.

## Proof

For $i<\kappa$ the cut $[0,i]$ is clopen, since it is the open
initial segment $[0,i+1)$ and has open complement. Any two distinct
points are separated by the cut ending at the smaller one. Choose a
cut for each pair from $D$. Their common refinement into a finite
clopen partition of $K$ puts the points of $D$ in distinct parts.
Give each occupied part the prescribed value at its unique point of
$D$ and all remaining parts the value zero. $\blacksquare$
