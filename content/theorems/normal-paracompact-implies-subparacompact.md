---
name: 'Normal paracompact spaces are subparacompact'
kind: implication
hypotheses: [normal, paracompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.NetworkPairs.subpara_normal
---
## Statement

Normal paracompact spaces are subparacompact.

## Proof

Take a locally finite partition of unity subordinate to a given open
cover, available by paracompactness and normality. The sets
$L_i=\{x:f_i(x)>0\}$ form a locally finite open cover refining it.
They are $F_\sigma$ since each is the countable union of the closed
sets $\{x:f_i(x)\geq 1/n\}$ for positive integers $n$.

Well order the indices. Every union of earlier sets is open, hence a
$G_\delta$. The [order-one refinement lemma](order-one-on-well-ordered-family.md)
therefore gives the required sequence of open covers. $\blacksquare$
