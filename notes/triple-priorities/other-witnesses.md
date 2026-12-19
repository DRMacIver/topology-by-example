# Further witness arguments

These are research notes on the [ranked triples](triples.csv).
These arguments await formalisation.

## Ranks 66, 158, 336, 370, 384 and 904

Use Cantor space $C=2^{\mathbb N}$. For a nonempty compact $K\subseteq C$
let $w_k(K)$ count the length-$k$ strings occurring as prefixes of points
of $K$. For $n\ge1$ put
$$
P_n=\{K:w_k(K)\le n(k+1)^n\text{ for every }k\},
\qquad P=\bigcup_{n\ge1}P_n.
$$
Give $P$ the [Scott topology](../../content/properties/scott.md) for
reverse inclusion. Every directed family has supremum its intersection,
by compactness and the fact that the bounds pass to subsets. The
specialisation order is reverse inclusion, since principal lower sets
are Scott closed.

**Compact levels.** Give the hyperspace of nonempty compact subsets of
$C$ the Hausdorff metric. It is compact, and $P_n$ is closed for this
metric since the prefixes at any fixed length are locally constant.
The inclusion of this compact metric level into the Scott space is continuous.
Indeed, suppose $K_i\to K$ in $P_n$ and some Scott neighbourhood of $K$
misses infinitely many terms. Pass to those terms, then to a subsequence
indexed from one in which $K_i$ and $K$ have identical prefixes through
length $i$. Put
$$
L_j=K\cup\bigcup_{i\ge j}K_i.
$$
These sets are compact by convergence, and $w_k(L_j)\le (k+1)n(k+1)^n$,
since only the indices $i<k$ can add prefixes. Thus $L_j\in P_{n+1}$.
The $L_j$ increase in the order to $K$. Some $L_j$ belongs to the given
Scott neighbourhood, hence so does $K_j$, a contradiction.

**Cofinality.** Every Scott-compact family is contained in some $P_n$.
Otherwise choose $K_n$ in the family outside $P_n$. For each $j$ the
lower set
$$
D_j=\{L\in P:(\exists n\ge j)\ K_n\subseteq L\}
$$
is Scott closed. To see this, take a directed family in it and restrict
to the cofinal part above one member $L_0\in P_m$. Only the finitely
many indices $j\le n<m$ are possible there, since all sets in that part
are contained in $L_0$. The finite intersection property for these
finite sets of possible indices yields one $K_n$ contained in every
member, hence in the supremum. The decreasing $D_j$ meet our compact
family but have empty intersection, a contradiction.

In particular $P$ is hemicompact. At turn $n$ of a game with $k$-covers,
select a member containing $P_n$, which gives a Markov winning strategy
with a single selection. For the ordinary Menger game cover $P_n$ by
finitely many members on turn $n$. For the $\omega$-Menger selection
use the compactness of $P_n^n$ to choose finitely many members whose
$n$th powers cover $P_n^n$. Every finite subset lies in one of these
selections for a sufficiently large $n$.

**Failure of Rothberger selection.** Each $K$ has fair-coin measure
zero, since $w_k(K)2^{-k}$ tends to zero. At turn $n\ge1$ use the cover
consisting of the sets
$$
\{K\in P:K\subseteq U\}
$$
where $U$ is clopen in $C$ of measure less than $2^{-n-1}$. These sets
are Scott open by compactness of the directed family members. The prefix
bound shows they cover. One selection at each turn misses some singleton
since the sum of the measures is less than one. Thus even the selection
principle fails, ruling out all the stronger Rothberger properties for
ordinary covers. The covers also contain each finite family in a single
member by the same measure argument, ruling out $\omega$-Rothberger.

## Rank 43

Take uncountably many disjoint open copies of the rationals and one
additional point $b$. Fix an enumeration without repetitions in each
copy. A basic neighbourhood of $b$ contains $b$ and all points after the
first $n$ in each copy, with the same $n$ throughout. These sets do
give a neighbourhood base since each trace on a copy is open.

Every neighbourhood of $b$ is dense, so a single member of any open
cover suffices for weak Lindelöfness. The copies violate the countable
chain condition. The singleton network is a countable union of locally
finite families. Put $\{b\}$ in its own family and group all other
singletons by enumeration index. Each copy meets one singleton of a
given index, and $b$ has a neighbourhood missing that index.

## Rank 47

Adjoin a point $p$ to the positive integers. The nonempty open sets are
the complements of sets of integers with finite sum of reciprocals.
These small sets form an ideal. Each nonempty open contains $p$, so
a nowhere dense set cannot contain $p$. Thus the space is of second
category. It is countable and therefore σ-compact.

Every infinite subset contains an infinite set $D$ of integers with
finite sum of reciprocals, obtained by choosing integers at least
$2^n$ at step $n$. Every subset of $D$ is closed, so $D$ is closed
and discrete. No compact subset can contain it. Thus compact subsets
are finite, and have empty interior by divergence of the harmonic series.

## Rank 57

Take the particular point topology on four points, with particular
point $p$. Every nonempty open set is dense. The three pairs formed
by adjoining $p$ to each ordinary point cover the space, and each
pair must retain its ordinary point in any shrinking that covers.
All three shrunken sets must therefore contain $p$. This rules out
dimension at most one. Finite dimensionality follows by selecting one
cover member for each point and replacing unselected members by the
empty set.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
