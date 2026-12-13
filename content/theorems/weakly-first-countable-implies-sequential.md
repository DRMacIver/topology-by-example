---
name: 'Weakly first countable spaces are sequential'
kind: implication
hypotheses: [weakly-first-countable]
conclusion: sequential
status: lean
lean: TopologyByExample.RadialMore.sequential
---
## Statement

Weakly first countable spaces are sequential.

## Proof

Suppose $A$ contains all limits of sequences in $A$ but its complement
is not open. Then some $x\notin A$ has $V_n(x)\cap A\ne\varnothing$
for all $n$. Choose $x_n$ in this intersection. Every open neighbourhood
of $x$ contains some $V_n(x)$, hence every $x_k$ for $k\ge n$. This
gives $x_n\to x$, a contradiction. $\blacksquare$
