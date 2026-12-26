# Dimension one with Gδ points

TBE-OP-11339 and TBE-OP-11500 ask for failure of asphericity and
failure of torsion-free integral homology, respectively, in dimension
at most one with $G_\delta$ points. The following argument is intended
to answer both negatively. The main issue is finite covers of a possibly
noncompact, non-Hausdorff target. A compact image in it need not be closed.

## Contacts and the order bound

Let $X$ have covering dimension at most one, so every finite open cover
has an indexed open shrinking of order at most two. Suppose each point
is $G_\delta$, so $X$ is $T_1$. Let $f\colon Y\to X$ be continuous
with totally disconnected fibres and $Y$ compact metrizable.
For a closed set $B\subseteq X$ put
$$
P(B)=\bigcap_{U\supseteq B\text{ open}}\overline{f^{-1}(U)}.
$$
The set $P(B)$ is closed and monotone in $B$. If $P(B)\subseteq W$
with $W$ open in $Y$, compactness of $Y\setminus W$ and finite
intersections give an open $U\supseteq B$ with $f^{-1}(U)\subseteq W$.
Equivalently $B$ misses $\overline{f(Y\setminus W)}$.

Suppose a compact connected subset $C$ of $P(B)$ contains a nonempty
relatively open set missing $f^{-1}(U)$ for an open $U\supseteq B$.
Take a compact neighbourhood $K$ in $C$ inside this open set. For
distinct $a,b\in f(K)$ shrink the three-element cover
$$
U,\qquad X\setminus (B\cup\{a\}),\qquad X\setminus (B\cup\{b\})
$$
to order at most two. The first member still contains $B$. The two
other inverse images cover $K$ and cannot intersect there. Indeed
their intersection is open in $Y$, so if it meets $C$ it meets the
first inverse image. Thus they separate the two labels on $K$.
Every connected subset of $K$ lies in one fibre, hence $K$ is totally
disconnected. A compact totally disconnected Hausdorff space has a clopen
base. A clopen neighbourhood inside the relative interior of $K$ is
therefore clopen in $C$, so $C=K$ is a singleton.

In particular $P(\{x\})$ is totally disconnected. If every neighbourhood
of $x$ pulls back densely in $C$, Baire's theorem for the compact
Hausdorff space $C$ applied to a countable family cutting out $x$
makes the closed fibre over $x$ dense in $C$. Otherwise the preceding
argument applies. It suffices throughout to test compact connected sets
since closure preserves connectedness.

## Escaping closed sets

For decreasing closed sets $B_n$ with empty intersection, put
$D=\bigcap_n P(B_n)$. This is also totally disconnected. Indeed if
$C\subseteq D$ is a nonsingleton compact connected set, the order
argument forces every open neighbourhood of every $B_n$ to pull back
densely in $C$. Consequently for every nonempty relatively open
$O\subseteq C$ and every $n$, $B_n\cap\overline{f(O)}$ is nonempty,
and even infinite since a finite set eventually misses $B_n$.

Enumerate three copies of a countable base of nonempty opens of $C$.
For each entry $(i,O)$ at index $n$ choose a fresh point in
$B_n\cap\overline{f(O)}$. The three sets of points $E_i$ are disjoint
and closed. Each point of $X$ has a neighbourhood missing all but
finitely many choices, and $X$ is $T_1$. Every open neighbourhood of
$E_i$ pulls back densely in $C$. But the cover by complements of pairs
of these sets shrinks to three open sets with empty triple intersection
containing the respective $E_i$. Their inverse images on $C$ are three
dense open sets with empty intersection, impossible.

## A finite cover of the whole target

Fix a finite open cover $U_i$ of $Y$. For each compact totally
disconnected $K\subseteq Y$ there are pairwise disjoint opens
$O_i\subseteq U_i$ covering $K$, by extending a clopen partition
in the normal space $Y$. By taking finite unions from a countable base
one can use a single countable list of such families for all $K$.
Write $W_n$ for the union of the $n$th family and set
$V_n=X\setminus\overline{f(Y\setminus W_n)}$. Every $x\in X$ lies in
some $V_n$ by the result on $P(\{x\})$.

Suppose no initial segment covers. Apply the result on escaping closed
sets to $B_n=X\setminus\bigcup_{j<n} V_j$. Since $D$ is compact totally
disconnected, $D\subseteq W_k$ for some $k$. Compactness and monotonicity
give $P(B_n)\subseteq W_k$ for some $n>k$. This implies $B_n\subseteq V_k$,
a contradiction. Thus a finite initial segment covers the whole target.
Shrink it to order two. Intersect each inverse image with the disjoint
opens of its family, combining those with the same index $i$.
At a point at most two families contribute, and each contributes to
at most one index. This gives the desired order bound on $Y$.

## Consequences

Apply the existing monotone–light factorisation over finite-dimensional
$T_1$ spaces to any map from a compact metrizable space to $X$.
Its compact Hausdorff intermediate space is second countable as the
continuous image of a compact second-countable space. By the preceding
argument it has dimension at most one. For higher homotopy the boundary
of a cube is connected, so the lifted boundary is constant by lightness
and the existing Hausdorff dimension-one theorem contracts the lifted
loop relative to that boundary. The same method applies to the finite
models supporting integral homology and its torsion relations. The
compact test for homology only needs second-countable compact domains,
as the finite support models are second countable. Moore spaces give
the analogous conclusion for torsion in the fundamental group.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
