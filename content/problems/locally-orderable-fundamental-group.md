---
name: Fundamental groups of Hausdorff locally orderable spaces
origin: here
literature_search: A search for classification theorems for locally ordered spaces led to a result on connected spaces that applies to the joint image of two loops.
status: solved-elsewhere
settled_by: The answer follows from the classification of connected regularly locally ordered spaces, applied to a compact subspace.
properties: [locally-orderable, t2, abelian-fundamental-group]
combinations: [[locally-orderable, t2, ~abelian-fundamental-group]]
references:
  - {source: pikul-2020-locally-ordered, locator: "Definitions 2.2 and 3.2, Theorem 3.6, Remark 3.4 and Proposition 4.10"}
---
## Statement

Must every [Hausdorff](../properties/t2.md)
[locally orderable](../properties/locally-orderable.md) space have
[abelian fundamental groups](../properties/abelian-fundamental-group.md)?

## Answer

Yes. Fix two loops at a point $x$ in such a space $X$ and let $K$ be the
union of their images. Their concatenation gives a continuous surjection
$q:[0,1]\to K$, so $K$ is compact and connected.

The space $K$ is metrizable. Indeed $q$ is closed since the interval is
compact and $K$ is Hausdorff. For $B$ ranging over finite unions of
members of a countable base for $[0,1]$, the sets
$K\setminus q([0,1]\setminus B)$ form a countable open base for $K$.
For any open $U\subseteq K$ and $y\in U$, compactness of the fibre lets
us choose $B$ with $q^{-1}(\{y\})\subseteq B\subseteq q^{-1}(U)$.
Since compact Hausdorff spaces are regular, the
[metrization theorem for second-countable regular Hausdorff spaces](../theorems/regular-t2-second-countable-implies-metrizable.md) applies.

Moreover, $K$ is *regularly locally ordered*, meaning that every point has
an open neighbourhood in $K$ whose closure in $K$ is linearly orderable.
Indeed, take a linearly orderable neighbourhood $N$ of the point in $X$.
By regularity of $K$, choose a relatively open neighbourhood $V$ with
$\overline V^{\,K}\subseteq N\cap K$. The order inherited from $N$
on this closure gives a topology coarser than the subspace topology,
since each open ray is the trace of an open ray in $N$. The two coincide
by compactness of the closure and Hausdorffness of the order topology.

The classification of connected regularly locally ordered spaces gives
two possibilities. Either $K$ is linearly orderable, in which case
[its fundamental group is abelian](../theorems/linearly-orderable-implies-abelian-fundamental-group.md),
or it comes from a nondegenerate compact connected linearly ordered space
by identifying its two endpoints. In the latter case metrizability makes
$K$ homeomorphic to the [circle](../spaces/circle/index.md). The circle
[admits a topological group structure](../spaces/circle/admits-topological-group-structure.md),
so it too [has abelian fundamental groups](../theorems/admits-topological-group-structure-implies-abelian-fundamental-group.md).

Thus the two loop classes commute in $\pi_1(K,x)$. Their images under
the homomorphism induced by the inclusion $K\hookrightarrow X$ commute
in $\pi_1(X,x)$, as required. $\blacksquare$
