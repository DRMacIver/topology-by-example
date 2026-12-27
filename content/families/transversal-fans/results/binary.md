---
name: 'Finite binary supports cannot be screened'
order: 7
when: [full]
status: lean
lean: TopologyByExample.TransversalFans.Data.Full.diagonal
---
## Statement

There is a countable set $D$ of branches such that for
every cutoff $f$ some $x\in D$ and $y\notin D$ satisfy
$$
 U(x,f(x))\cap U(y,f(y))\ne\varnothing.
$$

## Proof

Choose two symbols and write $x_A$ for the branch using
the first at coordinates in $A\subseteq\mathbb N$ and the
second elsewhere. Take $D=\{x_F:F\subseteq\mathbb N,\ F\text{ finite}\}$.

Given $f$, recursively choose strictly increasing $m_j$ with
$m_j\ge f(x_{F_j})$, where $F_j=\{m_i:i<j\}$. Put
$A=\{m_j:j\in\mathbb N\}$ and take $j$ large enough that
$m_j\ge f(x_A)$. The branches $x_{F_j}$ and $x_A$ split
at $m_j$. By fullness they share a node, necessarily of
that level. Both retain it. $\blacksquare$
