---
name: 'Preserving the Rothberger property of a Hurewicz factor'
order: 13
status: lean
lean: TopologyByExample.MichaelScale.Scale.preserves_one
---
## Statement

Suppose $\mathfrak b=\aleph_1$ and $Y$ is Hurewicz and
[Rothberger](../../../properties/rothberger.md). Then $M_s\times Y$
is Rothberger.

## Proof

Use the even rounds to cover $\mathrm{Fin}\times Y$, assigning
an infinite set of rounds to each finite set. The union of the
selected sets is open. Repeating this single open set in the
[tail theorem](tail.md) shows that it contains a whole tail times
$Y$. The remaining countably many copies of $Y$ can be covered
in the odd rounds. $\blacksquare$
