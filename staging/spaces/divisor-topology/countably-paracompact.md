---
value: false
status: lean
lean: TopologyByExample.DivisorTopology.not_countablyParacompactSpace
---
The sets $U_n$, $n \in X$, form a countable open cover of $X$. Suppose that a
[locally finite](../../properties/countably-paracompact.md) open cover $\mathcal{V}$ of $X$
refines it. Every member of $\mathcal{V}$ lies in some $U_n$, which is finite, so every member of
$\mathcal{V}$ is finite. Some neighbourhood $N$ of $2$ meets only finitely many members of
$\mathcal{V}$. Let $n$ be even, and let $V \in \mathcal{V}$ contain $n$. Since $V$ is open and
$2 \mid n$, $V$ contains $2$, so $V$ meets $N$. Hence every even number lies in one of the finitely
many members of $\mathcal{V}$ that meet $N$, each of which is finite. This is impossible, since
there are infinitely many even numbers. $\blacksquare$

So the space is not paracompact, since
[paracompact spaces are countably paracompact](../../theorems/paracompact-implies-countably-paracompact.md),
and not countably compact, since
[countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md).
