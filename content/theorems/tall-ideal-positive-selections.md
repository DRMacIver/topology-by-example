---
name: Positive selections from a countable union of hereditary families
kind: general
concerns:
  properties: [k-rothberger, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.Ideals.IdealData.univ
---
## Statement

Let $I$ be a family of subsets of $\mathbb N$ containing the finite
sets and closed under subsets and finite unions. Call its members
*small* and other sets *positive*. Suppose $I=\bigcup_n D_n$, where
each $D_n$ is hereditary and a set belongs to $D_n$ if all its finite
subsets do. Assume that from each sequence of positive sets one can
choose a point of each with positive range.

If every infinite set has an infinite small subset, then
$\mathbb N\in I$.

## Proof

Suppose $\mathbb N$ is positive. First we show that for decreasing
positive sets $P_i$ there is a positive $C\subseteq P_0$ such that
$$
x,y\in C,\quad x<y \quad\Longrightarrow\quad y\in P_{x+1}.
$$
Enumerate all pairs $(c,n)$ of natural numbers. Starting at $b=0$,
at the stage for $(c,n)$ choose $b'>b$ with
$P_b\cap[b,b')\notin D_n$, and use $b'$ as the next starting point.
This is possible because the tail of $P_b$ is positive and failure
of membership in $D_n$ has a finite witness. For each $c$ the union
of its blocks is positive, since it fails membership in every $D_n$.
Select one point per union with positive range $C$. Distinct points
come from different blocks, giving the desired spacing.

For $s$ finite, say a positive set $A$ *accepts* $(n,s)$ if
$s\cup T\notin D_n$ for every infinite $T\subseteq A$. It *rejects*
the pair if no positive subset accepts it. We can thin any positive
set to a positive set making one of these decisions. Both decisions
persist on positive subsets even if finitely many extra points are
allowed. For acceptance, discard those points from $T$ and use
heredity. For rejection, intersect any proposed positive accepting
subset with $A$.

Enumerate the pairs $(n,s)$ and successively thin to a decreasing
sequence of positive sets deciding them. Apply the spacing argument
to obtain a positive $B$ almost contained in every set of the
sequence. Thus $B$ decides every pair.

Fix $n$. If $B$ rejects $(n,s)$, then
$$
E_s=\{x\in B:B\text{ accepts }(n,s\cup\{x\})\}
$$
is small. Indeed for infinite $T\subseteq E_s$, any $x\in T$ gives
$s\cup T\notin D_n$ by acceptance. If positive, $E_s$ would therefore
accept $(n,s)$.

Suppose $B$ rejects $(n,\varnothing)$. For each $i$ remove from $B$
all $E_s$ for rejected pairs $(n,s)$ with $s\subseteq[0,i)$.
The remaining sets decrease and are positive. Apply spacing again.
Every finite subset of the resulting $C$ is rejected at $n$, by
adjoining its points in increasing order. The first avoids
$E_\varnothing$, and after adjoining $x$ the next point avoids
$E_s$ for the set $s$ accumulated so far. Every rejected $s$ belongs
to $D_n$, since otherwise heredity gives acceptance. Hence
$C\in D_n$, a contradiction.

Thus $B$ accepts $(n,\varnothing)$ for every $n$. This infinite set
has no infinite small subset, contrary to hypothesis. $\blacksquare$
