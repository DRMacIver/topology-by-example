---
property: compact
when: [compact, patterns]
value: true
status: lean
lean: TopologyByExample.MooreTraces.Data.compact_of_patterns
lean_proof: 'TopologyByExample.MooreTraces.Data.compact_of_patterns M h_patterns'
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: '4.7, p. 154'
    note: 'The finite pattern condition gives the cofinite covering needed for compactness.'
---
Take a finite cover of $X$ from $\mathcal B$.
The pattern of missing every member of this cover never occurs in $X$.
Hence only finitely many integers miss all its traces.
This gives the [compactness criterion](../results/compactness.md). $\blacksquare$
