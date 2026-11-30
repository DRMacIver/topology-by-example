---
name: 'The countably infinite Fort space is a convergent sequence with its limit'
status: lean
lean: TopologyByExample.FortSpaces.exists_homeomorph_harmonicSet
when: [countable, infinite]
order: 3
---
## Statement

Let $X$ be countably infinite. Then the Fort space on $X \cup \{\infty\}$ is
homeomorphic to the subspace $S = \{0\} \cup \{1/(n+1) : n \in \mathbb{N}\}$ of the
real line, by a homeomorphism sending $\infty$ to $0$.

## Proof

Choose a bijection $f : X \to \mathbb{N}$; extended by $f(\infty) = \infty$, it is a
homeomorphism from the Fort space on $X \cup \{\infty\}$ onto that on
$\mathbb{N} \cup \{\infty\}$, since it carries subsets of $X$ to subsets of $\mathbb{N}$
and finite sets to finite sets. So it suffices to treat $X = \mathbb{N}$.

Define $h : \mathbb{N} \cup \{\infty\} \to S$ by $h(n) = 1/(n+1)$ and $h(\infty) = 0$.
It is a bijection, since the numbers $1/(n+1)$ are distinct and nonzero. It is
continuous: every point $n$ is isolated, and if $V$ is an open subset of $S$
containing $0$, it contains every $1/(n+1)$ with $n$ large enough, so $h^{-1}(V)$
contains $\infty$ and has finite complement, and is open. The space $S$ is compact:
an open cover has a member containing $0$, which contains all but finitely many
points of $S$. It is Hausdorff, as a subspace of the real line. The Fort space is
[compact](../values/compact.md). A continuous bijection
from a compact space onto a Hausdorff space is a homeomorphism, so $h$ is one.
$\blacksquare$
