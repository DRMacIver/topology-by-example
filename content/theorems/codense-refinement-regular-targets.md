---
name: Maps from codense refinements to regular spaces
kind: general
concerns: {properties: [regular]}
status: lean
lean: TopologyByExample.LocalRefinement.continuous_of_codense
---
## Statement

Let $\mathcal I$ be a [codense ideal](../glossary/maximal-codense-ideal.md)
on a space $X$. Give $X$ the finer topology with basis all
$U\setminus E$ for $U$ open in $X$ and $E\in\mathcal I$.
Every continuous map from this refinement to a
[regular](../properties/regular.md) space is continuous on $X$
in the original topology.

## Proof

The indicated sets cover $X$ and are closed under finite intersections.
For every such basic set $U\setminus E$, its closure in the refinement
contains $U$. Indeed, if $x\in U$ and $V\setminus F$ is a basic
neighbourhood of $x$, the member $E\cup F$ of the ideal cannot
contain the nonempty open set $U\cap V$.

Now let $f$ be continuous on the refinement and take a neighbourhood
of $f(x)$. By regularity it contains a closed neighbourhood $C$ of
$f(x)$. Then $f^{-1}(C)$ contains a basic neighbourhood $U\setminus E$
of $x$. Since $f^{-1}(C)$ is closed in the refinement, it contains $U$.
Thus $f$ is continuous at $x$ in the original topology. $\blacksquare$
