---
value: true
status: lean
lean: TopologyByExample.RelabelledBlocks.strategicallyRothberger
lean_proof: "TopologyByExample.RelabelledBlocks.strategicallyRothberger TopologyByExample.RankedBlocks.labels"
---
Every point of $X$ has a countable open neighbourhood. Start with
the point and repeatedly adjoin the blocks of all labels reached so far.
Each label contributes only one countable block, so the union after
countably many steps is countable. It is open by construction. Every
compact subset of $X$ is covered by finitely many such neighbourhoods
and is therefore countable.

On the first move choose a member containing $\infty$. Its complement
is compact in $X$. Enumerate the points left over and cover them
one at a time on subsequent moves, playing arbitrarily if the list
ends. $\blacksquare$
