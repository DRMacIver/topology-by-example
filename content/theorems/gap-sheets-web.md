---
name: The web on the sheets over a Hausdorff gap
kind: general
concerns:
  spaces: [gap-sheets-one-apex, gap-sheets-two-apices]
status: lean
lean: TopologyByExample.GapSheets.webEdges_properties
---
## Statement

Let $X$ be the space of two sheets over a Hausdorff gap with [two apices](../spaces/gap-sheets-two-apices/index.md) or with [one apex](../spaces/gap-sheets-one-apex/index.md). The *web* on $X$ is the set $E$ of the following [edges](../glossary/metric-edge-graph.md), one for each pair of points, each with the number $0$ as its third entry.

- An edge from $(m,1)$ to $(n,0)$ for all $m,n\in\mathbb N$.
- An edge from $(n,l)$ to $\infty_l$ for every apex $\infty_l$ of $X$ and every $n\in\mathbb N$.
- An edge from $e_0$ to $(0,1)$.

It has the following properties.

1. The set $E$ is countable, and the ends of its edges are dense in $X$.
2. The space $X$ is [linked](../glossary/metric-edge-graph.md) from $(0,1)$. Every neighbourhood of a point $x\in X$ contains an open set $V\ni x$ that is linked from $x$.
3. Every point $x\in X$ has a countable neighbourhood base, or it has a neighbourhood $U$ such that every edge in $E$ with both ends in $U$ has $x$ as an end.
4. There are different edges $i_0,i_1,\dots$ in $E$ such that every point of $X$ has a neighbourhood that contains both ends of $i_n$ for no $n$.

## Proof

We use the sets $D_\alpha$, the sheets $H_l$ and the basic neighbourhoods $N(\beta,\alpha,F)$ from the definition of $X$ and its [clopen initial segments](../spaces/gap-sheets-two-apices/results/initial-segments-clopen.md).

*1.* The ends of the edges are the isolated points $(n,l)$, the point $e_0$ and the apices. There are countably many of them, and [the isolated points are dense](../spaces/gap-sheets-two-apices/separable.md).

*Alternating sequences.* Let $\alpha>0$, let $W$ be an open neighbourhood of $e_\alpha$, and let $l\in\{0,1\}$. There are only countably many sets $N(\beta,\alpha,F)$. So $e_\alpha$ has a decreasing neighbourhood base $W_0\supseteq W_1\supseteq\cdots$ with $W_0\subseteq W$. Since the sets $A_\alpha\setminus A_\beta$ with $\beta<\alpha$ are infinite, each $W_k$ contains points of both sheets. Choose $u_k\in W_k$ of the form $(n,l)$ if $k$ is even and of the form $(n,1-l)$ if $k$ is odd. The sequence $(u_k)$ lies in $W$ and converges to $e_\alpha$, and $u_k$ and $u_{k+1}$ are adjacent for every $k$.

*2.* Let $C$ be a set with the three properties in the definition of a linked set, for $V=X$ and the point $(0,1)$. All points $(n,0)$ are adjacent to $(0,1)$, and all points $(m,1)$ are adjacent to $(0,0)$. So $C$ contains all points $(n,l)$. It contains $e_0$, which is adjacent to $(0,1)$, and the apices. If $\alpha>0$, then there is an alternating sequence that converges to $e_\alpha$, and so $e_\alpha\in C$. Hence $C=X$.

Let $x\in X$ and let $W$ be an open neighbourhood of $x$. If $x$ is isolated, then $V=\{x\}$ is linked from $x$. If $x=\infty_l$, let $V=W\cap H_l$. All points of $V$ except $x$ are adjacent to $x$, so $V$ is linked from $x$. Let $x=e_\alpha$ with $\alpha>0$. Let $V=(W\cap D_\alpha)\setminus\{e_0\}$, and let $C$ be a set with the three properties for $V$ and $x$. There are alternating sequences in $V$ that converge to $x$ and start in either sheet. So $C$ contains a point of each sheet that lies in $V$. Every point $(n,l)\in V$ is adjacent to every point $(m,1-l)$, and so it belongs to $C$. If $e_\beta\in V$, then $\beta>0$, and an alternating sequence in $V$ converges to $e_\beta$. So $e_\beta\in C$. Hence $V\subseteq C$.

*3.* The isolated points and the points $e_\alpha$ have countable neighbourhood bases. For $x=\infty_l$ let $U=H_l$. An edge with both ends in $H_l$ joins a point $(n,l)$ to $\infty_l$.

*4.* Some set $B_\gamma$ is infinite. Otherwise $\mathbb N$ would meet every $B_\alpha$ in a finite set, and as $\mathbb N$ contains every $A_\alpha$, this contradicts the defining property of the gap. Let $n_0,n_1,\dots$ be different elements of $B_\gamma$, and let $i_k$ be the edge from $(n_k,1)$ to $(n_k,0)$. An isolated point $x$ has the neighbourhood $\{x\}$, and an apex $\infty_l$ has the neighbourhood $H_l$, which contains only one end of each $i_k$. Let $\alpha>0$. The set $A_\alpha\cap B_\gamma$ is finite, since $A_\alpha$ meets every $B_\beta$ in a finite set. So $D_\alpha\setminus\bigl((A_\alpha\cap B_\gamma)\times\{0,1\}\bigr)$ is a neighbourhood of $e_\alpha$, and it contains no end of any $i_k$. $\blacksquare$
