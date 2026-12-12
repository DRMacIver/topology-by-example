---
value: true
status: lean
lean: instance
---
Let $T$ be the set of tips. We first show that $K\cap T$ is compact
for every compact upper set $K$.

The tips above any point form a compact set. Above a tip there is just
that tip. Above $x_{s,n}$ there are $t_s$ and the tips $t_{s\cup\{k\}}$
for $k\ge n$, all but finitely many of which belong to every neighbourhood
of $t_s$.

Given a cover of $K\cap T$ by open sets of the whole space, let $U$
range over the finite unions of cover members. Put
$$
V_U=\{x:\text{every tip above }x\text{ belongs to }U\}.
$$
This upper set is open. Indeed, if $t_s\in V_U$, then $t_s\in U$,
so $U$ contains some $x_{s,n}$ and all tips above it. Thus
$x_{s,n}\in V_U$. Since $K$ is an upper set, the compact set of tips
above each $x\in K$ lies in $K\cap T$, so some $U$ covers it.
The sets $V_U$ therefore form a directed open cover of $K$. One
of them covers $K$, and the corresponding $U$ covers $K\cap T$.

For compact upper sets $K,L$, both $K\cap T$ and $L\cap T$ are
compact in the [Hausdorff subspace](results/separating-tips.md) $T$,
so their intersection is compact. Away from the tips, $K\cap L$
[meets only finitely many chains](compact.md). Its part on each
chain is compact because any nonempty subset has a least element.
This expresses $K\cap L$ as a finite union of compact sets. $\blacksquare$
