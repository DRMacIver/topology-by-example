---
name: 'A $G_\delta$ diagonal from countable paracompactness, countable fan tightness and a σ-locally finite network'
kind: general
concerns:
  properties: [countably-paracompact, countable-fan-tightness, sigma-locally-finite-network, gdelta-diagonal]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.diagonal_cp
---
## Statement

Suppose $X$ is [countably paracompact](../properties/countably-paracompact.md),
has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
If each converging sequence with its limit is closed,
then $X$ has a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md).

## Proof

Taking rectangles layer by layer gives a σ-locally finite network
in $X^2$. Apply the [decreasing set test](shrinking-network-gdelta.md)
to the diagonal. Fix $x\ne y$ and decreasing $D_n$ eventually
contained in every neighbourhood of $(x,y)$. Set
$$
E_n=\{z:(z,z)\in\overline{D_n}\}.
$$
These are decreasing closed subsets of $X$. Each $E_n$ is contained
in the closure of each coordinate projection of $D_n$. The two
sequences of projections shrink to $x$ and $y$ respectively.
By the [closure test](fan-tightness-shrinking-closures.md),
any point in every $E_n$ would equal both $x$ and $y$.

Apply [countable paracompactness](countably-paracompact-shrinking-closed-subsets.md)
in $X$ to $E_n$ and the first projections. Some $E_n$ is empty,
as required. $\blacksquare$
