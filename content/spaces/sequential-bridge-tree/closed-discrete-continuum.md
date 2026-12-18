---
value: true
status: lean
lean: TopologyByExample.SequentialBridgeTree.exists_closed_discrete_continuum
---
Choose distinct indices $j_0,j_1,\dots$ in $I$. For $T\subseteq\mathbb N$ let $z_T\in P$ take
the value $1$ at $\varnothing$ and at $I$, the value $1$ at $\{j_n\}$ for $n\in T$, and the value $0$
at every other coordinate. Then $z_T(\varnothing)=z_T(I)$, so $z_T\in B$, and $z_T$ determines $T$.
Let $a=a_{j_0}$, let $v_T=r_a(z_T)$, a child of $a$, and let $c_T=r_{v_T}(z_\varnothing)$, a
child of $v_T$. The vertices $v_T$ are distinct for distinct $T$, so the $c_T$ are distinct.

The set $C=\{c_T:T\subseteq\mathbb N\}$ contains at most one child of each vertex: the only
child of $v_T$ in $C$ is $c_T$, and no other vertex has a child in $C$. By the
[result on sets with at most one child of each vertex](results/one-child-sets.md) $C$ is closed and
discrete. It has the cardinality of $\mathcal P(\mathbb N)$, which is $\mathfrak c$. $\blacksquare$
