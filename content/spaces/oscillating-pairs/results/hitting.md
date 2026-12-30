---
name: Hitting a prescribed pattern of entries
order: 1
status: lean
lean: TopologyByExample.OscillatingPairs.hit_row
---
## Statement

For each $i<\omega_1$ take a row $x_i$ of index $\beta_i$, in such
a way that for every $\gamma$ only countably many $i$ have
$\beta_i\le\gamma$. Choose a finite set of coordinates $F_i$ and
a pattern $w_i:\omega_1\to\mathbb N$ agreeing with $x_i$ through $i$.
There exist $i<t$ with
$$
x_t(\alpha)=w_i(\alpha)\quad(\alpha\in F_i).
$$

## Proof

*Keeping track of the order.* Enlarge $F_i$ to $G_i$ by adding
an ordinal $d_i$ at least $i$ and at least every $\beta_j$ with $j\le i$.
There are uncountably many distinct $G_i$ since otherwise their union
would be bounded. Thin to an uncountable family whose pairwise
intersections are a fixed finite root $R$ by the $\Delta$-system lemma.

Discard the indices at or below any member of $R$. Now $d_i$ lies
in the petal $G_i\setminus R$ and $w_i$ agrees with $x_i$ on $R$.
Thin again to make the values of $x_i$ on $R$ constant across the
family and all petals the same size $k$. Write $a_i$ for the
increasing enumeration of the petal.

*Reaching the colours.* In $\mathbb T^k$ put
$$
z^i=(z_{a_i(j)})_{j<k},\qquad
V_i=\prod_{j<k}P_{w_i(a_i(j))}.
$$
By independence, the forward orbit of every point under translation
by $z^i$ is dense by Kronecker's theorem. The inverse translates of
$V_i$ cover the compact torus. Thus from every starting point we can
reach $V_i$ in at most $N_i$ steps for some finite $N_i$. Thin once
more to make $N_i=N$ constant, leaving an uncountable set $B$ of indices.

*Finding a later row.* The pairwise disjoint petals have members
entirely above any given countable ordinal, and the $\beta_t$ for
$t\in B$ are unbounded. Apply
[Moore's oscillation theorem](../../moore-zfc-l-space/hereditarily-lindelof.md)
to these two families. It gives $i\in B$ and
$\beta_{t_0},\ldots,\beta_{t_N}$ above the entire petal of $i$,
with $t_m\in B$ and
$$
\operatorname{osc}(a_i(j),\beta_{t_m})
=\operatorname{osc}(a_i(j),\beta_{t_0})+m
\qquad(j<k,\ 0\le m\le N).
$$
In particular every $\beta_{t_m}>d_i$, so $t_m>i$.
The corresponding tuples of circle points are successive translates
by $z^i$, so one meets $V_i$. That row has the prescribed entries
on the petal, and it already agrees on the root. $\blacksquare$
