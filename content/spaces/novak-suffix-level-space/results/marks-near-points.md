---
name: Marks near a point
status: lean
lean: TopologyByExample.NovakSuffixLevels.Marks.exists_mark_mem
order: 15
---
## Statement

Let $U\subseteq E$ be open, let $x\in U$ and let $l$ be a finite sequence with $\lambda(x)\preceq l$. Then $U$ contains a mark of level $l$.

## Proof

There is a set $S\in x$ with $N(S,\lambda(x))\subseteq U$. The point $x$ is a free ultrafilter in $K$. By (M) there is a mark $m$ of level $l$ with $S\in m$. Then $m\in N(S,\lambda(x))\subseteq U$. $\blacksquare$
