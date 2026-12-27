---
name: Compact connected families through the identity of the pseudo-arc
status: lean
lean: TopologyByExample.PseudoArcConstruction.identity_of_compact_family
---
## Statement

Let $T$ be compact and connected. If a continuous map
$H:T\times P\to P$ satisfies $H(a,x)=x$ at one parameter $a$
for every $x\in P$, then $H(b,x)=x$ for every $b\in T$ and $x\in P$.

## Proof

For each $\eta>0$, the triples $(b,s,t)$ with
$d(H(b,s),H(b,t))\ge\eta$ form a closed subset of the compact
space $T\times P^2$. On this subset $d(s,t)$ is strictly positive,
hence bounded below by some $\delta>0$. Thus the family is
uniformly equicontinuous. Apply
[rigidity of the identity](identity-deformations.md). $\blacksquare$
