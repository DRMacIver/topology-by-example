---
name: 'Every Menger ultrafilter is a $P$-point'
order: 3
status: lean
lean: TopologyByExample.Canjar.ppoint_of_menger
---
## Statement

If $p$ is Menger as a subspace of Cantor space then $p$ is a $P$-point.

## Proof

Take $A_n\in p$ and put $B_n=\bigcap_{i\le n}A_i$.
For each $n$ the sets
$$
 U_{n,m}=\{D\in p:D\cap B_n\cap[0,m]\ne\varnothing\}
$$
form an increasing open cover as $m$ varies, since every member
of $p$ meets $B_n$. Menger selection gives $m_n$ with the sets
$U_{n,m_n}$ covering $p$. Then
$$
 A=\bigcup_n(B_n\cap[0,m_n])
$$
meets every member of $p$ and hence belongs to $p$. For each $i$,
only the finitely many terms with $n<i$ can contribute points outside
$A_i$, and each term is finite. $\blacksquare$
