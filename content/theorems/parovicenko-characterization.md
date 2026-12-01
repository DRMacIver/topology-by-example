---
name: Parovičenko's characterization under CH
kind: general
status: lean
lean: TopologyByExample.ClopenPatterns.parovicenko_iff
axioms: [ch]
references:
- source: parovicenko-1963
  locator: Theorem 1, p. 37; the continuum hypothesis is assumed on p. 36
- source: handbook-set-theoretic-topology
  locator: Chapter 11, §1.1–§1.2, especially Corollary 1.2.4, p. 512
concerns:
  spaces:
  - stone-cech-remainder
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). A compact Hausdorff zero-dimensional space $X$ without isolated points is homeomorphic to the [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md) $\mathbb N^*$ if and only if:

- $X$ has weight $\mathfrak c$;
- $X$ is an F-space;
- every nonempty Gδ subset of $X$ has nonempty interior.

The weight is the least cardinality of a base. On a compact Hausdorff space, the F-space condition means that disjoint open Fσ sets have disjoint closures. Since $X$ has no isolated points, every nonempty open set is infinite; the last condition can therefore equivalently require infinite interior.

## Proof

We first establish the countable extension step. Suppose that countably many clopens $A_i\subseteq X$ and $B_i\subseteq Y$ realize exactly the same finite Boolean patterns: each finite intersection of chosen sets and complements is nonempty on one side exactly when the corresponding intersection is nonempty on the other. Compactness implies that every complete membership pattern realized in $X$ is also realized in $Y$.

A fibre of a complete membership pattern in $Y$ is a countable intersection of clopens. Every nonempty fibre therefore has infinite interior. Choose two disjoint nonempty clopen subsets $D_t,E_t$ inside each such fibre $t$. Pieces belonging to different fibres are disjoint, so every left piece $D_t$ misses every right piece $E_u$.

Let $U$ be a new clopen of $X$. For each old finite pattern meeting $U$, choose a point of that intersection and retain the left piece of its complete membership pattern in $Y$. For each finite pattern meeting $X\setminus U$, similarly retain a right piece. Also put an entire finite pattern on the left whenever its corresponding pattern in $X$ is contained in $U$, and on the right whenever it is contained in $X\setminus U$.

The two resulting unions are disjoint. This follows from finite-pattern agreement for the entire patterns, from the selected points' memberships for a pattern and a chosen piece, and from the disjoint fibre choices for two pieces. They are countable unions of clopens, hence open Fσ sets. Their closures are disjoint. Compactness and zero-dimensionality supply a clopen separator $V$ containing the left union and missing the right union. Every old finite pattern meets $V$ precisely when its counterpart meets $U$, and meets $Y\setminus V$ precisely when its counterpart meets $X\setminus U$. Thus adjoining $U,V$ preserves all finite Boolean patterns.

A compact space with a base of size at most $\mathfrak c$ has at most $\mathfrak c$ clopens: every clopen is a finite union of members of the base. Under CH, enumerate the clopens of each space by $\omega_1$. At each stage apply the extension step twice, first to include the next clopen of $X$, then to include the next clopen of $Y$. At a limit stage take the union of the earlier correspondences. The history is countable, and every finite pattern already occurred at an earlier stage, so the construction continues.

The final correspondence includes every clopen on both sides and preserves all finite patterns. For each point $x\in X$, compactness gives a point of $Y$ with the corresponding complete membership pattern. Clopens distinguish points, so this point is unique. The same argument in the reverse direction gives the inverse map. Preimages of corresponding clopens are clopen, proving continuity and yielding a homeomorphism.

Finally, $\mathbb N^*$ satisfies the stated conditions. Its basic clopens $A^*$ are indexed by subsets of $\mathbb N$. Two countable families with finite cross-intersections admit a separator modulo finite sets, giving the F-space condition. A diagonal choice through finite intersections of a free ultrafilter's members gives an infinite common support, so every nonempty Gδ contains a nonempty basic open set. Infinite supports split, showing that there are no isolated points. The basic clopens give weight at most $\mathfrak c$, while the almost-disjoint supports indexed by binary branches give $\mathfrak c$ pairwise disjoint nonempty open sets and force every base to have at least that size. These conditions are preserved by homeomorphisms, completing both directions. $\blacksquare$
