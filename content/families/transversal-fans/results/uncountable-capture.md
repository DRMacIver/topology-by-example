---
name: 'Uncountable capture prevents countable cutoffs'
order: 15
when: [captures-uncountable]
status: lean
lean: TopologyByExample.TransversalFans.Data.CapturesUncountable.no_cuts
---
## Statement

If $K$ is uncountable and every uncountable partial
transversal is captured in an uncountable set, no cutoff
leaves all the retained sets countable.

## Proof

For any $f$ the [diagonal argument](../../../theorems/transversal-fan-diagonal.md)
gives a partial transversal $B$ at some level $n$ with
$|B|=|K|$ and $f(x)\le n$ throughout $B$. Capture gives
$A\in\mathcal A_n$ with $A\cap B$ uncountable, and
$R_f(n,A)$ contains that intersection. $\blacksquare$
