---
value: true
status: lean
lean: instance
---
The open sets $V\subseteq Q$ that are convex form a base for the topology of $Q$. So it suffices to prove that for each open convex set $V\subseteq Q$ and each $n\in\mathbb N$ the set $V_n$ is connected.

*The set $V\cap L_k$ is connected.* Let $x,y\in V\cap L_k$. All but countably many coordinates of both points are $c_k$. So the segment from $x$ to $y$ lies in $L_k$, and it lies in the convex set $V$. The topologies of $X$ and $Q$ agree on $L_k$, so the segment is a path in $X$.

*The set $V_n$ is connected.* Let $n\le j\le k$ and $x\in V\cap L_j$. Every neighbourhood of $x$ in $X$ contains all points of $V'\cap L_k$ for some open set $V'\ni x$ of $Q$ with $V'\subseteq V$, and by [(D)](index.md) there are such points. Hence $x\in\overline{V\cap L_k}$. So for $k\ge n$ the set
$$
G_k=\bigcup_{n\le j\le k}V\cap L_j
$$
lies between the connected set $V\cap L_k$ and its closure, and it is connected. The sets $G_n\subseteq G_{n+1}\subseteq\cdots$ have the union $V_n$, so $V_n$ is connected. $\blacksquare$
