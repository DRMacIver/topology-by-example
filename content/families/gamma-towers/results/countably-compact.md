---
name: 'Countable compactness and hitting'
order: 4
status: lean
lean: TopologyByExample.GammaTowers.Chain.countably_compact
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Nyikos, On first countable, countably compact spaces III, ch. 8, §2, Observation 2.3, p. 134'
---
## Statement

The space $X(C)$ is countably compact if and only if $C$ is hitting.

## Proof

*Sufficiency.* Each $C_i$ is the trace of $[0,i]$, so
hitting makes the traces of this
[ordinal extension](traces.md) hitting. Its ordinal topology is
ordinary, giving [countable compactness](../../ordinal-trace-extensions/results/countably-compact.md).

*Necessity.* Countable compactness makes the interval traces
hitting by the same criterion. Each trace is contained in
$C_i$ for its upper endpoint $i$. $\blacksquare$
