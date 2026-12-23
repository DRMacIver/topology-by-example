---
property: locally-path-connected
when: [ends]
value: true
status: lean
lean: TopologyByExample.EndTree.Space.locallyPathConnectedSpace
lean_proof: "TopologyByExample.EndTree.Space.locallyPathConnectedSpace h_ends"
---
Let $U$ be an open set in the refined topology, and let $p=[x,t]\in U$. There is an open neighbourhood $V$ of $p$ in $K$ with $V\setminus E\subseteq U$. By [the description of the space](../index.md) the set $V$ contains a block $B$ with $p\in B$, given by $x$, an index $k$ and numbers $a<t<b$. The set $B\cap U$ contains $p$ and is open in the refined topology. We show that it is path connected.

There is a number $u\in[0,1)$ with $a<u<b$ and $u\le t_k$. The point $c=[x,u]$ belongs to $B\setminus E\subseteq U$. Let $[z,s]\in B\cap U$, where $z$ agrees with $x$ at all $n<k$ and $a<s<b$. Then $[z,u]=c$, because $t_n<u\le t_k$ implies $n<k$. The points $[z,r]$ with $r$ between $s$ and $u$ form a path from $[z,s]$ to $c$. They belong to $B$. If $r\ne s$, then $r<1$, so $[z,r]\in B\setminus E\subseteq U$. So the path runs in $B\cap U$. $\blacksquare$
