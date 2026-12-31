---
name: Countable GO-spaces without isolated points are strongly locally homogeneous
kind: implication
hypotheses:
  - countable
  - go-space
  - ~has-isolated-point
conclusion: strongly-locally-homogeneous
status: lean
lean: TopologyByExample.stronglyLocallyHomogeneous_of_countable_of_goSpace_of_not_hasIsolatedPoint
lean_proof: "@TopologyByExample.stronglyLocallyHomogeneous_of_countable_of_goSpace_of_not_hasIsolatedPoint _ _ h1 h2 h3"
---
## Statement

Every [countable](../properties/countable.md) [generalised ordered space](../properties/go-space.md) with no [isolated points](../properties/has-isolated-point.md) is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

If $X$ is empty, strong local homogeneity holds vacuously. Assume $X$ is nonempty, and fix a linear order witnessing its generalised ordered structure.

We first show that $X$ is second countable. Because $X$ is a generalised ordered space, each point below $b$ has a convex neighbourhood missing $b$,
by $T_1$. This neighbourhood lies below $b$. Thus $(-\infty,b)$
is a neighbourhood of each of its points and is open. Likewise $(a,\infty)$ is open. Let $\mathcal{L}$ consist of all open right rays $(a, \infty)$ together with all closed right rays $[a, \infty)$ that are open in $X$, and let $\mathcal{R}$ consist of all open left rays $(-\infty, b)$ together with all closed left rays $(-\infty, b]$ that are open in $X$. Because $X$ is countable, both $\mathcal{L}$ and $\mathcal{R}$ are countable, so the family $\mathcal{B} = \{A \cap C : A \in \mathcal{L},\ C \in \mathcal{R}\}$ is a countable family of open sets.

To see that $\mathcal{B}$ is a base, take $x \in X$ and an open neighbourhood $U$ of $x$. By definition of a generalised ordered space, there is a convex neighbourhood $V$ of $x$ with $V \subseteq U$. If there exists $a \in V$ with $a < x$, set $A = (a, \infty) \in \mathcal{L}$; otherwise $V \subseteq [x, \infty)$, which implies $[x, \infty)$ is open (because $(x, \infty)$ is also open), and we set $A = [x, \infty) \in \mathcal{L}$. Symmetrically, choose $C \in \mathcal{R}$ equal to $(-\infty, b)$ for some $b \in V$ with $x < b$, or to $(-\infty, x]$ if no such $b$ exists. Then $x \in A \cap C \in \mathcal{B}$, and every $z \in A \cap C$ lies between two points of $V$, hence in $V \subseteq U$ by convexity.

Every [second countable generalised ordered space embeds in the real line](go-space-second-countable-implies-embeddable-in-real-line.md) and is therefore metrizable. By [Sierpiński's characterisation of the rationals](sierpinski-rationals-characterisation.md), every nonempty countable metrizable space without isolated points is homeomorphic to $\mathbb{Q}$. Since [$\mathbb{Q}$ is strongly locally homogeneous](../spaces/rationals/strongly-locally-homogeneous.md), so is $X$. $\blacksquare$
