---
name: Proximal spaces are $W$-spaces
kind: implication
hypotheses:
- proximal
conclusion: w-space
status: lean
lean: TopologyByExample.ProximalSpace.wSpace
cross_ids:
  pi-base:
  - T000475
---
## Statement

Proximal spaces are $W$-spaces.

## Proof

Simulate the proximal game with point sequence $x,x_0,x,x_1,\ldots$ at the target $x$. The entourages $D_{2n}$ and $D_{2n+1}$ are known before $x_n$ is chosen, since the intervening move is $x$. Offer the neighbourhood $D_{2n}[x]\cap D_{2n+1}^{-1}[x]$.

The simulated play is legal and $x$ lies in every ball. Thus the interleaved sequence converges. Its constant subsequence shows that its limit is topologically indistinguishable from $x$, since uniform spaces are R₀. Hence $x_n\to x$. $\blacksquare$
