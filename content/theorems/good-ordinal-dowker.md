---
name: Good’s ordinal Dowker space
kind: general
status: lean
lean: TopologyByExample.GoodDowker.ordinal_properties
references:
- {source: good-1996-dowker-manifolds, locator: "Example 2.1 and Fact 2.2, pp. 3–4"}
---
## Statement

Assume [club guessing with cofinal intersections](../axioms/club-guessing-star.md).
There is a first-countable, locally compact, zero-dimensional Hausdorff space
on $\omega_1$ which is scattered and normal, but neither countably
metacompact nor completely normal.

## Construction

Partition $\omega_1$ into stationary sets $S_n$, $n\in\mathbb N$, and write
$\ell(\alpha)=n$ when $\alpha\in S_n$. Choose an increasing cofinal ladder
$R_\alpha=(r_\alpha(j))_{j\in\mathbb N}$ at every nonzero countable limit
ordinal, as supplied by the hypothesis.

Define decreasing basic neighbourhoods $B_\alpha(k)$ by recursion on $\alpha$.
At a nonlimit ordinal put $B_\alpha(k)=\{\alpha\}$. At a limit ordinal, for
each $j$ choose the first previously defined basic neighbourhood
$$
K_{\alpha,j}=B_{r_\alpha(j+1)}(m)
\subseteq(r_\alpha(j),r_\alpha(j+1)].
$$
Then put
$$
B_\alpha(k)=\{\alpha\}\cup
\bigcup_{\substack{j\ge k\\
\ell(r_\alpha(j+1))+1=\ell(\alpha)}}K_{\alpha,j}.
$$
These sets form neighbourhood bases. Each lies below its centre, and all its
other points have smaller finite level. The topology consists of those sets
which contain a basic neighbourhood of each of their points.

## Proof

Every basic neighbourhood is a convergent union of previously constructed
compact pieces and its centre, so it is compact. Ordinal cuts separate points;
the basic neighbourhoods are therefore closed as well as open. Every ordinal
initial segment is open, so the least point of any nonempty subset is isolated
within that subset.

If a closed set meets $S_n$ uncountably, club guessing forces it to contain
all points of $S_{n+1}$ on a club. Repeating this observation shows that two
uncountable closed sets intersect. One of any two disjoint closed sets is
therefore countable. It lies in a countable clopen initial segment, where
regularity and the Lindelöf property give a separation which extends to the
whole space. Thus the space is normal.

The upper levels $D_n=\bigcup_{j\ge n}S_j$ are closed and decrease to the
empty set. Every open superset of $D_n$ has countable complement, so countably
many such open supersets cannot have empty intersection. This contradicts the
decreasing-closed-set consequence of countable metacompactness.

Finally split $S_1$ into two disjoint stationary subsets $H,K$. They are
separated sets: a basic neighbourhood meets its own level only at its centre.
Every open neighbourhood of $H$ meets $S_0$ uncountably. Club guessing makes
that trace accumulate at a point of $K$, so no disjoint open neighbourhoods
of $H,K$ exist. The space is not completely normal.
$\blacksquare$
