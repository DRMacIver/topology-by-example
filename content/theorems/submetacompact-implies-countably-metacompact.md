---
name: 'Submetacompact spaces are countably metacompact'
kind: implication
hypotheses: [submetacompact]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.Refinements.countablyMetacompact_of_submeta
cross_ids:
  pi-base: [T000016]
---
## Statement

Every submetacompact space is countably metacompact.

## Proof

For a decreasing sequence of closed sets $F_n$ with empty intersection,
take a sequence of open refinements $\mathcal V_k$ of the cover by their
complements, with finite order at each point at some stage. Put
$$
G_n=\bigcap_{k\le n}\bigcup\{V\in\mathcal V_k:V\cap F_n\ne\varnothing\}.
$$
These open sets contain $F_n$. For a fixed point $x$ choose $k$ for
which only finitely many members of $\mathcal V_k$ contain $x$. Each
misses some $F_i$ and hence all later ones. Thus $x\notin G_n$ for
all sufficiently large $n$.

For a countable open cover $(U_n)$ take $F_n$ to be the complement of
$\bigcup_{i\le n}U_i$. Keep $U_0$ and replace $U_{n+1}$ by its
intersection with $G_0\cap\cdots\cap G_n$. Every point stays in the
first member containing it, and belongs to only finitely many of the
resulting sets. $\blacksquare$
