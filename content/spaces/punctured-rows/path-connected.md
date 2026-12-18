---
value: false
status: lean
lean: TopologyByExample.PuncturedRows.not_pathConnected
lean_proof: TopologyByExample.PuncturedRows.not_pathConnected (del := false)
---
The singleton $\{a_0\}$ is closed, since its complement has open
trace on $X$ and contains $C$. If a path joined $a_0$ to $p$, the
inverse image of $\{a_0\}$ would therefore be closed. It would
also be open. Indeed, each time at which the path visits $a_0$
has a relatively open interval around it mapped into row zero.
The row is totally disconnected, so the path is constant on that
interval. This contradicts connectedness of the unit interval.
$\blacksquare$
