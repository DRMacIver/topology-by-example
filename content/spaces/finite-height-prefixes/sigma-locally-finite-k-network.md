---
value: false
status: lean
lean: TopologyByExample.FinitePrefixBounds.not_sigmaLocallyFiniteKNetwork
---
Suppose $\mathcal N=\bigcup_n\mathcal N_n$ is a $k$-network with
each $\mathcal N_n$ locally finite. At a branch $x$, choose
a neighbourhood $V_i$ meeting only finitely many members of
$\mathcal N_i$. Put $U=B(x,1)$. Let $\mathcal F_n$ consist of the
members of $\mathcal N_i$, for $i\le n$, meeting $V_i$ and contained
in $U$. This is a finite family.

If none of the unions $\bigcup\mathcal F_n$ is a neighbourhood of
$x$, take
$$
z_n\in B(x,n+1)\setminus\bigcup\mathcal F_n.
$$
Then $z_n\to x$, so $x$ and the terms of the sequence form a
compact subset of $U$. Cover it by finitely many members of
$\mathcal N$ contained in $U$. One of them, say $N\in\mathcal N_i$,
contains infinitely many terms. Since $N$ meets $V_i$, it belongs
to $\mathcal F_n$ for all $n\ge i$, a contradiction.

Thus at every branch a finite union of network members gives a
neighbourhood inside the depth-one cylinder. Each locally finite
family is point finite, contradicting the
[finite-cover obstruction](results/finite-covers.md). $\blacksquare$
