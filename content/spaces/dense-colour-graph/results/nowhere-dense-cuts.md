---
name: Clopen neighbourhoods of nowhere dense sets on the base
status: lean
lean: TopologyByExample.ColourGraph.base_clopen
order: 20
---
## Statement

For every nowhere dense $E\subseteq D$ and every open
$U\supseteq E$ there is a clopen $C$ with $E\subseteq C\subseteq U$.

## Proof

The horizontal space has size $\mathfrak c$ since it consists of
countable sets of markers and there are $\mathfrak c$ markers.
By König's theorem $2^{\mathfrak c}$ has cofinality greater than
$\mathfrak c$. The [cofinal schedule argument](../../../theorems/scheduled-clopen-cuts.md)
therefore applies to the modified tests defining $D$. $\blacksquare$
