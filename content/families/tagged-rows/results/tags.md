---
name: 'Reading a tag from a row'
order: 2
status: lean
lean: TopologyByExample.TaggedRows.Data.row_values
---
## Statement

Write $T(x)=\{d:t_d\in x\}$ for the tags of $x\in G$.
This set is finite. Along $R_d$, membership in $x$ is eventually
constant with value one precisely when $d\in T(x)$.

## Proof

A bounded generator eventually vanishes along every row.
The generator $R_e\cup\{t_e\}$ eventually vanishes along
$R_d$ if $d\ne e$, since the rows have bounded intersection,
and is one everywhere on $R_e$. This proves the assertion
for each generator. Finite symmetric differences preserve both
finiteness of the tag set and the eventual equality. $\blacksquare$
