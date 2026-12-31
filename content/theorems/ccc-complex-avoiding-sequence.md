---
name: An uncountable ccc complex has a homogeneous sequence avoiding finite lists given at each stage
kind: general
concerns: {properties: [countable-chain-condition, corson-compact, countably-metacompact]}
status: lean
lean: TopologyByExample.Independence.Punctured.avoiding_sequence
---
## Statement

Let $\mathcal C$ be a [ccc complex](punctured-ccc-complex-extent.md) on
an uncountable set $E$. Give each $i\in E$ a finite list $F_n(i)$ at
each stage $n$. There are distinct $i_n\in E$ with every finite subset
of $\{i_n:n<\omega\}$ a face and $i_m\notin F_n(i_n)$ for $m\ne n$.

## Proof

Take the union $S$ of the countable exceptional sets for the
[finite list lemma](ccc-complex-avoidance.md) at all stages. Starting
with the empty face, choose $i_n$ extending the face of earlier
choices so that $F_n(i_n)$ misses that face. Uncountably many vertices
work, so avoid $S$ and every earlier choice and earlier forbidden list.
This gives the required sequence, since each finite subset lies in an
initial segment. $\blacksquare$
