---
property: quasi-sober
value: false
when: [dense]
status: lean
lean: TopologyByExample.InitialRows.not_quasiSober
---
Fix a full row in $D$ and take the set $S$ of all its prefixes.
Whenever two open sets meet $S$, the longer of the witnessing
prefixes lies in both by the [prefix order](../results/specialisation.md).
Thus $S$ and its closure are irreducible. If $\overline S$ were the
closure of $\{p\}$, every member of $S$ would be a prefix of $p$.
The row has prefixes longer than $p$. $\blacksquare$
