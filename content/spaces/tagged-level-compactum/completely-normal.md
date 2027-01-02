---
value: false
status: lean
lean: TopologyByExample.TaggedLevels.Compactum.not_completely_normal
---
Suppose the punctured space $Y$ were normal. By the
[partitioner criterion](../../families/psi-spaces/results/normality.md)
there is a set $Z\subseteq\mathbb N$ containing almost all of each $C_f$
with $e(f)$ eventually zero and meeting every other $C_f$ finitely.

For a binary sequence $x$, let $x|_n$ denote its first $n$ bits and put
$$
U_n=\{x\mid (2,x|_n,0)\in Z\}.
$$
Every eventually zero sequence belongs to all sufficiently late $U_n$.
The characteristic function of $f[\mathbb N]$, for any $f\in S$, belongs
to only finitely many $U_n$. Indeed, this sequence has infinite support
and is $e(g)$ for some $g\in S$, so all the tested triples belong to
$C_g$.

For each $k$ take $n(k)>k$ large enough that every binary word of
length $k$ padded with zeros belongs to $U_{n(k)}$. There are only
finitely many such words. Membership depends just on the first $n(k)$
bits. Thus for each $f\in S$ the set $f[\mathbb N]$ must meet
$[k,n(k))$ for all sufficiently large $k$.

Starting with $a_0=0$, put $a_{j+1}=n(a_j)$. For each $f\in S$ the
range of $f$ meets all but finitely many of the disjoint intervals
$[a_j,a_{j+1})$. For all large $m$ this puts at least $m+1$ values
of $f$ below $a_{2m+1}$. Hence $f(m)<a_{2m+1}$ eventually, contradicting
unboundedness.

Since $Y$ fails normality, its [one-point compactification fails
complete normality](../../theorems/one-point-compactification-not-completely-normal.md).
$\blacksquare$
