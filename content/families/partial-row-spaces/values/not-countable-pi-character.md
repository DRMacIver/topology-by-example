---
property: countable-pi-character
value: false
when: [dense, long-levels]
status: lean
lean: TopologyByExample.InitialRows.not_pi_character
---
Choose a prefix $p$ with uncountable domain. Given countably many
nonempty open sets, choose a window inside each. Only countably many
positions are tested, so some position $i$ of $p$ is untested.
The neighbourhood requiring the bit $p(i)$ contains none of the chosen
windows. Each test can be extended by prescribing the opposite bit
at $i$, and the [extended window is nonempty](../results/windows.md). $\blacksquare$
