---
value: true
status: lean
lean: TopologyByExample.LadderTree.omegaChooseGroupable
---
Let $\mathcal U$ be an open ω-cover. An ω-cover remains an ω-cover when finitely many of its members are removed. So for
each finite $G\subseteq X$ there are distinct members $W(G,0),W(G,1),\dots$ of $\mathcal U$ containing $G$. By the
[claim proved for the ω-Rothberger property](omega-rothberger.md) there are finite sets $G_0,G_1,\dots$ such that every
finite $F\subseteq X$ has some $i$ with $F\subseteq W(G_i,k)$ for all $k$.

Construct finite nonempty sets $\mathcal B_0,\mathcal B_1,\dots\subseteq\mathcal U$ recursively. Given
$\mathcal B_0,\dots,\mathcal B_{n-1}$, choose for each $i\le n$ some $k_i$ such that $W(G_i,k_i)$ belongs to none of
them. This is possible because the sets $W(G_i,k)$ for $k\in\mathbb N$ are distinct. Let
$\mathcal B_n=\{W(G_i,k_i):i\le n\}$.

The sets $\mathcal B_n$ are pairwise disjoint. If $F$ is finite and $i$ is chosen for $F$ as above, then each
$\mathcal B_n$ with $n\ge i$ has a member containing $F$. So $\bigcup_n\mathcal B_n$ is a groupable ω-subcover of
$\mathcal U$. $\blacksquare$
