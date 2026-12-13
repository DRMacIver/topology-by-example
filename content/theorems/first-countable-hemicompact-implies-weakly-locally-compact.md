---
name: 'First countable hemicompact spaces are weakly locally compact'
kind: implication
hypotheses: [first-countable, hemicompact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CompactTests.first_hemi
---
## Statement

First countable hemicompact spaces are weakly locally compact.

## Proof

Let $U_n$ be a decreasing neighbourhood base at $x$, and $K_n$ a
cofinal sequence of compact sets. If $x$ has no compact neighbourhood,
choose $x_n\in U_n\setminus K_n$. The sequence converges to $x$, so its
range together with $x$ is compact. Yet no $K_n$ contains this set. $\blacksquare$
