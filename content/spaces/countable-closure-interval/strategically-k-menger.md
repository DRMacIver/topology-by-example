---
value: true
status: lean
lean: TopologyByExample.CountableClosureInterval.strategically_k_menger
---
Apply the [theorem on strategies for finite sets](../../theorems/countable-errors-strategy.md) to $K=J$ and the identity
maps between $X$ and $J$. Let $W$ be open in $X$ and $y\in W$. There are a neighbourhood $V$ of $y$ that is open in $J$
and a countable set $C$ with $V\setminus C\subseteq W$, and hence $V\setminus(C\setminus\{y\})\subseteq W$. So the
hypothesis of the theorem holds with $V$ and $C\setminus\{y\}$. The
[compact subsets of $X$ are finite](anticompact.md), and part 2 of the theorem applies. $\blacksquare$
