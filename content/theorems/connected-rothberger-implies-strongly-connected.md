---
name: Connected Rothberger spaces are strongly connected
kind: implication
hypotheses: [connected, rothberger]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.CoverGames.strongly_connected
---
## Statement

Every connected Rothberger space is strongly connected.

## Proof

Suppose a continuous real function takes two distinct values.
An affine change of scale sends those values to $0$ and $5$.
By connectedness the image now contains $[0,5]$.

For $n=0,1,\ldots$ pull back the cover of the line by all open intervals
of radius $2^{-n}$. Choosing one member of each cover cannot cover the
space, since the corresponding intervals would then cover $[0,5]$,
yet their lengths sum to $4$. $\blacksquare$
