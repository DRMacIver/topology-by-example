---
name: 'From full transversals to tails of every row using finite intersection tests'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-1, second-countable, completely-baire, baire]
status: lean
lean: TopologyByExample.Alpha.Transversal.HasFull.of_negative
---
## Statement

Let $x\in X$ and $D\subseteq X$. A set *converges to $x$* if
every neighbourhood of $x$ contains all but finitely many of its
points. Take pairwise disjoint countably infinite sets
$S_i\subseteq D$ converging to $x$, for $i\in\mathbb N$. Suppose
every [thinning of these rows](../properties/full-transversal-dichotomy.md)
admits a full transversal converging to $x$.

Let $P$ be [second countable](../properties/second-countable.md)
and [completely Baire](../properties/completely-baire.md).
Suppose a family $(B_p)_{p\in P}$ of subsets of $X$ has open
membership sets $\{p\in P\mid z\in B_p\}$ for every $z\in D$ and
that for every $A\subseteq D$,
$$
 A\text{ converges to }x\quad\Longleftrightarrow\quad
 A\cap B_p\text{ is finite for every }p\in P.
$$

Then a single set converging to $x$ contains all but finitely many
points of each $S_i$.

## Proof

Call a set *large* if it meets infinitely many rows in infinite
sets. We shall find a sequence of sets $E_j$, each meeting only
finitely many rows infinitely, such that each test $D\cap B_p$
lies in some $E_j$.

*Covering the parameters.* For every $E\subseteq X$ which is not
large, put
$$
 W_E=\{p\in P\mid D\cap B_p\subseteq E\}.
$$
Suppose no countable family of the $W_E$ covers $P$. Apply the
[closed remainder argument](transversal-positive-tests.md) to
obtain a nonempty closed $K\subseteq P$ such that no nonempty
relatively open subset of $K$ lies in any $W_E$.

List a base of nonempty open sets of $K$ as $(V_j)$, with
repetitions if necessary. Each
$$
 T_j=\bigcup_{p\in V_j} B_p
$$
is large, since otherwise $V_j\subseteq W_{T_j}$. By
[simultaneous selection](transversal-simultaneous.md) some
$A\subseteq\bigcup_i S_i$ converges to $x$ and meets each $T_j$
infinitely.

Now $A$ is countable and $A\cap B_p$ is finite for every $p$.
By the [finite intersection argument on a Baire space](transversal-positive-tests.md)
there is a nonempty relatively open $V\subseteq K$ such that
$A\cap\bigcup_{p\in V}B_p$ is finite. Taking $V_j\subseteq V$
contradicts the infinite intersection with $T_j$.

*Trimming the rows.* Thus there is a countable cover by the
$W_E$. List the corresponding sets as $(E_j)$, padding the list
with empty sets if the cover is finite or empty. The
[trimming lemma](transversal-trimming.md) gives a subset $C$ of
the union of the rows containing almost all of each row. It meets
each subset of any $E_j$ finitely provided that subset meets every
row finitely.

For each $p$ choose $j$ with $D\cap B_p\subseteq E_j$.
Since each row converges to $x$, it meets $B_p$ finitely.
Consequently $C\cap B_p=C\cap(D\cap B_p)$ is finite. The given
tests now show that $C$ converges to $x$. $\blacksquare$
