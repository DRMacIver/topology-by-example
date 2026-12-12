---
value: false
status: lean
lean: TopologyByExample.CountableScottLattice.not_soberSpace
references:
  - {source: miao-xi-li-zhao-2023-countable-lattice, locator: "Preprint, Lemmas 4.3–4.4", note: "Adapted to the recursively indexed rows."}
---
Let $A=X\setminus\{P\}$ be the set of proper cuts. We show that $A$ is
closed and irreducible, with no generic point.

**Closedness.** Clearly $A$ is lower. Suppose $\mathcal D$ is a nonempty
directed family in $A$, and put $S=\bigcup\mathcal D$. Every finite subset
of $S$ lies in one member of $\mathcal D$, so has an upper bound in $P$.
We show that $S$ itself has an upper bound in $P$, making the join of
$\mathcal D$ proper.

If $S$ contains a row top $p_r$, this bounds $S$ by maximality of $p_r$.
Suppose otherwise. The set $S$ meets at most three rows, since the ideal
below any element of $P$ meets at most three rows. If $S$ is finite we
are done. Otherwise some row $r$ contributes infinitely many chain nodes
or infinitely many tree nodes. The latter must have unbounded lengths.
Indeed, for any two tree nodes in that row, a proper cut in $\mathcal D$
containing them omits $p_r$. As an intersection of principal ideals, it
therefore has an upper bound in $P$ other than $p_r$. Such a bound can
dominate only comparable tree nodes from row $r$, so there is at most
one of each length.

Fix $z\in S$. In the chain case $z$ has common upper bounds with
$c_r(k)$ for arbitrarily large $k$. If $z\not\leq p_r$, these bounds
must be tops $p_{G(n,m,wa)}$ with $G(n,m,w)=r$ and $a\geq k$.
For large $k$, the row of $z$ cannot be this new row, since its last
letter $a$ would then be fixed. Nor can $z$ be a chain node feeding
this top from $r$. Thus $z$ must be a tree node in row $n$ with word
a prefix of $wa$. For large $k$ this fixed word cannot equal $wa$,
so it is a prefix of $w$, giving $z\leq p_r$ after all.

In the tree case, if $z\not\leq p_r$, a common upper bound with a long
tree node from $r$ must be a top $p_{G(r,m,wa)}$ with $wa$ at least as
long as the node's word. Outside row $r$, this top dominates points
only from its own row or from $G(r,m,w)$. Neither can be the fixed row
of $z$ for arbitrarily long words. This proves $S\subseteq\downarrow p_r$
in either case.

**Irreducibility.** Let $U,V$ be open sets meeting $A$. Every proper
cut lies below a principal ideal and hence below some row top. Thus
$p_r\in U$ and $p_s\in V$ for some $r,s$.

Starting with the empty word, extend a word $w$ with $p_{G(r,s,w)}\in V$
as follows. The chain of that row has the row top as its supremum, since
it has no other upper bound in $P$. Scott openness gives a letter $a$
with $c_{G(r,s,w)}(a)\in V$. Hence $p_{G(r,s,wa)}\in V$. Repeating this
step produces a branch of the tree of row $r$. Its supremum is $p_r$,
again because no other point of $P$ bounds the whole branch. Thus some
node $t_r(wa)$ on the branch belongs to $U$. The corresponding top
$p_{G(r,s,wa)}$ lies in $A\cap U\cap V$.

**No generic point.** The [closure of a singleton](t0.md) is a principal
ideal in $X$. But $A$ contains distinct row tops, and no proper cut
contains both, since they have no common upper bound in $P$. Thus $A$
has no greatest element. $\blacksquare$
