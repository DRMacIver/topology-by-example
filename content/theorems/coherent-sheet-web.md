---
name: The web on the coherent sheet
kind: general
status: lean
lean: TopologyByExample.CoherentSheet.webEdges_properties
---
## Statement

Let $X$ be the [coherent sheet](../spaces/coherent-sheet/index.md) with its set $P=\omega_1\times\mathbb N$ of isolated points. The *web* on $X$ is the set $E$ of the following [edges](../glossary/metric-edge-graph.md), each with the number $0$ as its third entry.

- An edge from $x$ to $y$ for all $x,y\in P$ with $x\ne y$.
- An edge from $e_0$ to $(0,0)$.

It has the following properties.

1. The set $E$ is uncountable, and the ends of its edges are dense in $X$.
2. The space $X$ is [linked](../glossary/metric-edge-graph.md) from $\infty$. Every neighbourhood of a point $x\in X$ contains an open set $V\ni x$ that is linked from $x$.
3. Every point $x\in X$ has a countable neighbourhood base, or the following holds: if $T_0,T_1,\dots$ are subsets of $E$ such that for every $n$ each neighbourhood of $x$ contains both ends of an edge in $T_n$, then there are edges $i_n\in T_n$ such that the sequence of the first ends and the sequence of the second ends of $i_0,i_1,\dots$ both converge to $x$.
4. There are different edges $i_0,i_1,\dots$ in $E$ such that every point of $X$ has a neighbourhood that contains both ends of $i_n$ for no $n$.

## Proof

We use the basic neighbourhoods $N(\beta,\alpha,F)$ and $V(S)$ from the definition of $X$.

*1.* The set $P$ is uncountable, and so is the set of its ordered pairs of different points. The ends of the edges are the points of $P$ and $e_0$. The set $P$ is dense in $X\setminus\{e_0\}$: every set $N(\beta,\alpha,F)$ contains points of $P$, since $A_\alpha\setminus A_\beta$ [is infinite](../spaces/coherent-sheet/results/sets-in-the-sheet.md), and so does every set $V(S)$, since $P\setminus S$ is not empty by [the bound for $S$](../spaces/coherent-sheet/results/sets-in-the-sheet.md).

*Sequences of points of $P$.* Let $x$ be $\infty$ or a point $e_\alpha$ with $\alpha>0$, and let $W$ be an open neighbourhood of $x$. We show that there is a sequence of different points $u_0,u_1,\dots$ in $P\cap W$ that converges to $x$. As shown in the proof of 1, $x$ lies in the closure of $P$, and hence in the closure of $P\cap W$. So there are [points $v_n\in P\cap W$ that converge to $x$](../spaces/coherent-sheet/results/sequences-from-sets.md). No point occurs infinitely often in the sequence $(v_n)$, since $x\notin P$ and $X$ is [totally separated](../spaces/coherent-sheet/totally-separated.md) and hence Hausdorff. So a subsequence has different terms. Any two consecutive terms of it are adjacent.

*2.* Let $V$ be an open set with $e_0\notin V$, let $x\in V$, and let $C$ be a set with the three properties in the definition of a linked set for $V$ and $x$. If $V=\{x\}$, then $V\subseteq C$. Otherwise $V$ contains a point of $P$. If $x\notin P$, then by the last paragraph a sequence in $P\cap V$ of consecutive adjacent points converges to $x$, and its first term belongs to $C$. So $C$ contains a point of $P\cap V$, and then it contains all points of $P\cap V$, since they are adjacent to each other. The other points of $V$ are $\infty$ or points $e_\alpha$ with $\alpha>0$. They are limits of such sequences, and so they lie in $C$. Hence $V$ is linked from $x$.

Every neighbourhood of a point $x\ne e_0$ contains an open set $V\ni x$ with $e_0\notin V$, and $\{e_0\}$ is an open set that is linked from $e_0$. Finally let $C$ be a set with the three properties for $V=X$ and the point $\infty$. Then $C\setminus\{e_0\}$ has these properties for the set $X\setminus\{e_0\}$, which is linked from $\infty$. So $C$ contains $X\setminus\{e_0\}$. It contains $e_0$ as well, which is adjacent to $(0,0)$.

*3.* The points of $P$ and $e_0$ are isolated, and [the points $e_\alpha$ have countable neighbourhood bases](../spaces/coherent-sheet/results/countable-neighbourhood-bases.md). Let $x=\infty$, and let $T_0,T_1,\dots$ be as in the statement. For $n\in\mathbb N$ let $Q_n$ be the set of all pairs $(a,b)\in P\times P$ such that an edge in $T_n$ has the first end $a$ and the second end $b$. Let $Z\subseteq P$ meet every $B_\alpha$ in a finite set. The neighbourhood $V(Z)$ of $\infty$ contains both ends of an edge in $T_n$. It does not contain $e_0$, so both ends are in $P$. They give a pair $(a,b)\in Q_n$ with $a,b\notin Z$. By the theorem on [pairs close to the apex](../spaces/coherent-sheet/results/pairs-near-the-apex.md) there is a countable ordinal $\alpha_n$ such that for every finite $F\subseteq P$ there is a pair $(a,b)\in Q_n$ with $a,b\in B_{\alpha_n}\setminus F$.

Let $\delta$ be a countable ordinal with $\alpha_n\le\delta$ for all $n$. The sets $B_{\alpha_n}\setminus B_\delta$ are [finite](../spaces/coherent-sheet/results/sets-in-the-sheet.md). Let $z_0,z_1,\dots$ be an enumeration of the countable set $B_\delta$. For every $n$ there are a pair $(a_n,b_n)\in Q_n$ with $a_n,b_n\in B_\delta\setminus\{z_0,\dots,z_n\}$ and an edge $i_n\in T_n$ with these ends. If $V(S)$ is a basic neighbourhood of $\infty$, then $S\cap B_\delta$ is finite, and so $a_n,b_n\in V(S)$ for all large $n$. Hence $a_n\to\infty$ and $b_n\to\infty$.

*4.* Let $i_n$ be the edge from $x_n=(0,n)$ to $y_n=(1,h_2(1)+n)$. The points $y_n$ belong to $A_2\setminus A_1$. A point of $P$ and the point $e_0$ have a neighbourhood with only one point. Let $\alpha>0$. If $\alpha=1$, then $N(0,1,\varnothing)\subseteq\{e_1\}\cup A_1$ contains no $y_n$, since every point $(\xi,m)\in A_1$ has $\xi=0$. If $\alpha>1$, then $N(1,\alpha,F)$ with the finite set $F=\{x_n:x_n\notin A_1\}$ contains no $x_n$. Finally, $V(A_2)$ is a neighbourhood of $\infty$, since $A_2$ meets every $B_\alpha$ in a [finite set](../spaces/coherent-sheet/results/sets-in-the-sheet.md), and it contains no $y_n$. $\blacksquare$
