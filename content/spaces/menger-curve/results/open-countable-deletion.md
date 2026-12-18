---
name: No countable set separates a connected open subset
status: lean
lean: TopologyByExample.MengerCurve.open_countable_deletion
---
## Statement

Every connected open subset of the Menger curve remains connected after
the deletion of any countable set. In particular, the curve has no local
cut points.

## Proof

Call the twenty first-level scaled copies of $M$ its cells. Any two cells
containing a common point $x$ meet in uncountably many points in every
neighbourhood of $x$.

To see this, write $x=f_d(p)=f_e(q)$ in the notation of the
[construction](../index.md). If $d_j\ne e_j$, the closed intervals in
coordinate $j$ meet only at a common endpoint. Hence one of $d_j,e_j$
is $1$ and $p_j,q_j$ are $0$ and $1$ in some order. At most two
coordinates can differ in this way. Choose an index $i$ with $d_i=e_i$,
so $p_i=q_i$.

Choose a representation of $p$ by a sequence of retained digit triples.
Keeping the first $n$ triples fixed, replace the remaining digits in
coordinate $i$ by any sequence of zeros and twos. This gives uncountably
many points $p'$ of $M$ within $3^{-n}$ of $p$ in the maximum metric.
Replace the same coordinate of $q$ by $p'_i$ to obtain $q'$. This still
belongs to $M$, since $q'$ differs from $p'$ only by replacing some
coordinates by endpoints, whose ternary expansions use no ones.
Thus $f_d(p')=f_e(q')$ gives the claimed common points.

For every $x$ and $n$ there is a neighbourhood of $x$ of radius at most
$3^{-n}$ about $x$ which stays connected after countably many deletions.
For $n=0$ use the [whole curve](countable-deletion.md). For the induction
step take the union, over all cells containing $x$, of the images of
the preceding neighbourhoods at the corresponding preimages of $x$.
It is a neighbourhood since the cells form a finite closed cover.
Each piece survives the deletions as a connected set. The surviving
pieces still meet pairwise by the preceding paragraph.

Finally let $U$ be connected and open and $D$ countable. The set
$U\setminus D$ is dense in $U$ by the Baire theorem, since $M$ has
no isolated points. If $U\setminus D$ admitted a separation, the two
closures in $U$ would cover $U$ and meet at some point $x$.
A neighbourhood as above inside $U$ would still meet both sides after
deleting $D$, contradicting its connectedness. $\blacksquare$
