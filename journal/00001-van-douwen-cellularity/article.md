How large can a family of pairwise disjoint nonempty open sets be inside a compact Hausdorff *homogeneous* space?

For compact topological groups the answer has been known since the 1940s: every compact Hausdorff group carries a finite Haar probability measure, so it satisfies the countable chain condition ($c(X) \le \aleph_0$). Even without a group structure, homogeneity imposes strong cardinal bounds on compacta—most famously Arhangel'skii's theorem that every homogeneous compact Hausdorff space of countable tightness has cardinality at most $\mathfrak{c}$, and van Douwen's observation that every known ZFC example of a homogeneous compactum had cellularity at most $\mathfrak{c}$ (for instance, the double arrow space has cellularity $\aleph_0$, while arbitrary powers of compact spaces of weight at most $\mathfrak{c}$ still satisfy $c(X^\lambda) \le \mathfrak{c}$).

This led Eric van Douwen to ask whether **every** compact Hausdorff homogeneous space satisfies $c(X) \le \mathfrak{c}$ (TBE-OP-0021), with closely related questions by Comfort (TBE-OP-0241: does there exist a homogeneous compactum with $c(X) > \mathfrak{c}$?) and van Mill (TBE-OP-0291: is there *any* cardinal upper bound on the cellularity of homogeneous compacta?).

### The main result

In this paper we answer all three questions in $\mathsf{ZFC}$: for **every** infinite cardinal $\kappa$, there exists a zero-dimensional, compact Hausdorff, strongly $2$-homogeneous space $X_\kappa$ (meaning that any ordered pair of distinct points can be carried to any other by a homeomorphism) with

$$
c(X_\kappa) = \kappa \qquad\text{and}\qquad w(X_\kappa) = 2^\kappa.
$$

In particular, there is no cardinal bound whatsoever on the cellularity of compact Hausdorff homogeneous spaces, and for $\kappa = \mathfrak{c}^+$ we obtain a homogeneous compactum with $c(X) = \mathfrak{c}^+ > \mathfrak{c}$.

### Why the construction works

A naive attempt to build a homogeneous compactum of cellularity $\kappa$ starts with the one-point compactification $D_\kappa = \{\bot\} \cup \kappa$ of a discrete set of size $\kappa$: it is compact, zero-dimensional, and has cellularity $\kappa$, with $\kappa$ isolated points and one limit point $\bot$. Taking a product $D_\kappa^\lambda$ destroys the asymmetry of isolated points, *except* that every coordinate still has a distinguished limit value $\bot$, so the point $\bot^\lambda$ behaves differently from points with non-blank coordinates—unless the space is rich enough to swap isolated and limit coordinates by homeomorphisms.

The key idea of the construction is a **$\kappa^+$-level hierarchy of gated coordinates**:

1. **DNF-gated rows.** At each ordinal level $\alpha < \kappa^+$, we adjoin new coordinates $r \in R_\alpha$, each equipped with a $\kappa$-indexed family of clopen "gate" formulas $(\varphi_{r,i})_{i < \kappa}$ depending only on finitely many coordinates from strictly earlier levels $R_{<\alpha}$. A point $x \in D_\kappa^R$ belongs to $X_\kappa$ precisely when, for every row $r$ and every $i < \kappa$, taking the non-blank value $x(r) = i$ forces $x$ to satisfy the gate $\varphi_{r,i}$. Crucially, every possible $\kappa$-tuple of gate formulas over $R_{<\alpha}$ is repeated $\lambda = 2^\kappa$ times at level $\alpha$.
2. **Cellularity $\kappa$ via $\Delta$-systems.** Setting all coordinates outside a finite set to $\bot$ never violates any gate (since $\bot$ is always permitted). Given any nonempty open set $U \subseteq X_\kappa$, we pick a point $x_U \in U$ and close its basic open support finitely downward along active gates—which terminates because row levels strictly decrease. Given $\kappa^+$ pairwise disjoint open sets, the finite $\Delta$-system lemma at the regular cardinal $\kappa^+$ and a pigeonhole step on $\kappa^{|\Delta|} \le \kappa$ assignments produce two sets whose finite witnesses agree on their intersection and hence amalgamate to a single valid point in $X_\kappa$, contradiction.
3. **Homogeneity via transfinite back-and-forth.** Given any two points $p, q \in X_\kappa$, we construct a homeomorphism $X_\kappa \xrightarrow{\sim} X_\kappa$ carrying $p$ to $q$ as a transfinite chain of length $2^\kappa$ of pointed homeomorphisms $X_A \xrightarrow{\sim} X_B$ between dependency-closed row sets of size $< 2^\kappa$. Whenever a new row $r$ is added on one side, its clopen gate sets pull back across the current partial homeomorphism to clopen sets on $X_B$, which by compactness are given by DNF formulas over $B$. Regularity of $\kappa^+$ supplies a level strictly above the $\kappa$ finite supports of those formulas, and the $2^\kappa$ fresh copies at that level allow us to match the new coordinate while sending $p(r)$ to $q(r')$—using a two-row clopen-oriented realization when $p(r)$ is isolated, and a diagonalized $\kappa$-row extension when $p(r)$ is blank but $q$ takes isolated values on all fresh copies.
