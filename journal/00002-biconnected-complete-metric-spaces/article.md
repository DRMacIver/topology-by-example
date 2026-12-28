A connected space $X$ with at least two points is *biconnected* if it cannot be partitioned into two disjoint nondegenerate connected subsets. The classic example—Knaster and Kuratowski's 1921 fan—achieves biconnectedness via a single *dispersion point* $p$ whose removal leaves $X \setminus \{p\}$ totally disconnected. In 1937, E. W. Miller used the continuum hypothesis ($\mathsf{CH}$) to construct a planar biconnected space with *no* dispersion point, and M. E. Rudin later gave a similar planar example, but neither construction is completely metrizable.

This raised two closely linked questions of David S. Lipham:
1. Does there exist a *completely metrizable* biconnected space without a dispersion point? (Lipham, 2016 dissertation, §2.2, Question 1; TBE-OP-1186.)
2. Does there exist a *Polish* (separable, completely metrizable) biconnected space without a dispersion point? (Lipham, 2018, *Fund. Math.*, §7, Question 1; TBE-OP-0169.)

The first question now has a positive answer in $\mathsf{ZFC}$, given in [a later article](https://topologybyexample.com/journal/00075/). The second has a positive answer under $V = L$, proved here, and is open in $\mathsf{ZFC}$.

### Three results that fit together

This paper brings together three results that illuminate the exact boundary between complete metrizability and separability for dispersion-free biconnected spaces:

1. **A ZFC structural constraint.** Every Polish biconnected space has a *countable dispersion set*—a countable subset whose complement is totally disconnected. Thus, unlike a general connected space, any Polish biconnected example *must* consist of totally disconnected pieces stitched together through a countable core $D$.
2. **A non-separable completely metrizable space under $\mathsf{CH}$.** Combining a transfinite family of Cantor sets inside the Knaster bucket-handle continuum with a complete metric amalgam of totally disconnected Polish pieces (adapted from Dijkstra–Lipham) glued along the countable core $D$ yields a completely metrizable biconnected space $X_{\mathsf{CH}}$ whose complement after any finite deletion remains connected. Surprisingly, *every separable subspace of $X_{\mathsf{CH}}$ is totally disconnected*—showing sharply why a discrete uncountable gluing destroys separability even though its core $D$ is countable.
3. **A Polish space under $V = L$.** To recover separability, the index family of attached pieces must itself be Polish rather than discrete of size $\omega_1$. Using Vidnyánszky's coanalytic induction principle (which holds in Gödel's constructible universe $V = L$), one replaces the transfinite planar construction with an *analytic* subset $M_0$ of the $2$-adic odometer suspension over the Cantor set. Analyticity allows a jointly continuous Polish parametrisation $\Lambda = \mathbb{N}^{\mathbb{N}} \times \mathbb{N}$ of Cantor embeddings into $M_0$, and applying the same complete-metric identification produces a genuine **Polish** biconnected space $X_L$ without a dispersion point.

### Open questions

The completely metrizable question is settled. In $\mathsf{ZFC}$ there is a [completely metrizable biconnected space](https://topologybyexample.com/journal/00075/) with the properties listed above for $X_{\mathsf{CH}}$, so $\mathsf{CH}$ is not needed for them. Like $X_{\mathsf{CH}}$, that space is not separable, so it does not answer the Polish question.

Lipham's Polish question (TBE-OP-0169) remains open in two forms: whether a Polish biconnected space without a dispersion point exists under $\mathsf{CH}$ alone, and whether one exists in $\mathsf{ZFC}$.
