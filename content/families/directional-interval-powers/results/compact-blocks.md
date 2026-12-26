---
name: 'Compactness of blocks'
status: lean
lean: TopologyByExample.DirectionalInterval.Block.isCompact
order: 3
---
## Statement

Every block is compact.

## Proof

Let $B\subseteq D[a,b]$ be a block. An ultrafilter on $B$ projects
to one converging to some $t\in[a,b]$. If it contains the fibre
over $t$, it contains a singleton since the fibre is finite.

Otherwise its levels eventually differ from $t$. For $a<t<b$ the
ultrafilter therefore converges to $O(t)\in B$. At $t=a$ all other
levels lie above $a$, so the limit $R(a)$ works. At $t=b$ all
other levels lie below $b$, so $L(b)$ works. Thus every ultrafilter
on $B$ has a limit there. $\blacksquare$
