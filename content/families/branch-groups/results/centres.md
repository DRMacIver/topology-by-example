---
name: 'Locally constant choices of centres'
order: 8
status: lean
lean: TopologyByExample.ThinBranch.centres
---
## Statement

For any open neighbourhood assignment $x\mapsto U(x)$ in $G$
there is a locally constant map $r:G\to G$ with $r\circ r=r$
and $x\in U(r(x))$ for all $x$.

## Proof

Restriction to a prefix-closed set $D\subseteq T$ preserves $G$.
Indeed, a generator restricts either to itself or to a finite set,
and [finite supports](supports.md) belong to $G$. Restriction
commutes with symmetric difference.

For each $y\in G$ choose a countable prefix-closed test $K(y)$
containing $y$ such that agreement with $y$ there suffices for
membership in $U(y)$. This is possible since $y$ is countable
and each node has finitely many prefixes. Put $K(y)=\varnothing$
for $y\notin G$.

Starting with no nodes recorded, at each stage below $\omega_1$
inspect $K(y)$, where $y$ is the set of nodes recorded at all
earlier stages. Record every node of $x$ in the test. Since $x$
is countable, the final record $z$ is attained at a countable
stage. Thus the union $D$ of all tests used is countable and
prefix-closed. Now $z=x\cap D$ belongs to $G$. Since $K(z)$
has been inspected, $x\in U(z)$.

Any point agreeing with $x$ on $D$ gives the same record at
each stage, hence the same final record. This applies to $z$
itself, so setting $r(x)=z$ gives both conclusions. $\blacksquare$
