---
name: Every first-countable dyadic space is metrizable
kind: implication
hypotheses: [dyadic, first-countable]
conclusion: metrizable
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_firstCountable_metrizable
---
## Statement

Every [first-countable](../properties/first-countable.md) [dyadic](../properties/dyadic.md) space
is [metrizable](../properties/metrizable.md).

## Proof

The empty space is metrizable, so assume $f : \{0, 1\}^I \to X$ is a continuous surjection onto a
first-countable compact Hausdorff space $X$. For each $x \in X$, the singleton $\{x\}$ is a
$G_\delta$ set, so its compact fibre $f^{-1}(\{x\})$ is a countable intersection of open sets in
$\{0, 1\}^I$. Covering $f^{-1}(\{x\})$ at each stage by finitely many basic open cylinders shows
that there is a countable coordinate set $C(x) \subseteq I$ such that whenever $f(y) = x$ and $z$
agrees with $y$ on $C(x)$, we also have $f(z) = x$.

Define an increasing sequence of countable coordinate sets $J_0 \subseteq J_1 \subseteq \dots$ by
$J_0 = \emptyset$ and
$$J_{n+1} = J_n \cup \bigcup \{C(f(\mathbf{1}_F)) : F \subseteq J_n \text{ finite}\},$$
where $\mathbf{1}_F \in \{0, 1\}^I$ is the indicator function of $F$. Set
$J = \bigcup_{n=0}^{\infty} J_n$, which is countable, and let $r : \{0, 1\}^I \to \{0, 1\}^I$ be
the continuous retraction zeroing all coordinates outside $J$. On the dense set $E$ of points whose
projection $r(z)$ has finite support, $r(z) = \mathbf{1}_F$ for some finite $F \subseteq J_n$, so
$C(f(r(z))) \subseteq J_{n+1} \subseteq J$. Because $z$ and $r(z)$ agree on $J$, it follows that
$f(z) = f(r(z))$ on $E$, and hence everywhere on $\{0, 1\}^I$ by continuity and the Hausdorff
property. Thus $f$ factors as a continuous surjection from the compact second-countable space
$\{0, 1\}^J$ onto $X$. A continuous Hausdorff image of a compact second-countable space is second
countable (the complements of images of complements of finite unions of basic open sets form a
countable base), so $X$ is compact Hausdorff and second countable, hence metrizable.
$\blacksquare$
