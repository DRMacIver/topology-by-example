---
name: Almost disjoint family and tower
aliases: [almost disjoint family, MAD family, maximal almost disjoint family, tower, pseudo-intersection, splitting family]
topics: [set-theory-and-cardinals, countability]
summary: Combinatorial families of infinite subsets of $\mathbb{N}$ (almost disjoint families, MAD families, pseudo-intersections, towers, and splitting families) underlying $\Psi$-spaces and cardinal characteristics.
---
## Almost disjoint and MAD families

For subsets $A, B \subseteq \mathbb{N}$, write $A \subseteq^* B$ ($A$ is *almost contained* in $B$) if $A \setminus B$ is finite.

- A family $\mathcal{A}$ of infinite subsets of $\mathbb{N}$ is an **almost disjoint family** if $A \cap B$ is finite for all distinct $A, B \in \mathcal{A}$.
- An infinite almost disjoint family $\mathcal{A}$ is a **maximal almost disjoint family** (**MAD family**) if it is not properly contained in any larger almost disjoint family; equivalently, every infinite subset of $\mathbb{N}$ has infinite intersection with at least one member of $\mathcal{A}$.

Every almost disjoint family $\mathcal{A}$ yields a Mrówka–Isbell $\Psi$-space on $\mathbb{N} \cup \mathcal{A}$ (see the [MAD $\Psi$-space](../spaces/mad-psi-space/index.md)), which is [pseudocompact](../properties/pseudocompact.md) if and only if $\mathcal{A}$ is maximal.

## Pseudo-intersections, towers, and splitting families

- A **pseudo-intersection** of a family $\mathcal{F}$ of subsets of $\mathbb{N}$ is an infinite set $P \subseteq \mathbb{N}$ such that $P \subseteq^* F$ for every $F \in \mathcal{F}$. The *pseudo-intersection number* $\mathfrak{p}$ is the least cardinality of a family of subsets of $\mathbb{N}$ with the strong finite intersection property (every finite subfamily has infinite intersection) that has no pseudo-intersection.
- A **tower** is a transfinite sequence $(T_\alpha)_{\alpha < \kappa}$ of infinite subsets of $\mathbb{N}$ that is strictly $\subseteq^*$-decreasing ($T_\beta \subseteq^* T_\alpha$ and $T_\alpha \setminus T_\beta$ infinite for $\alpha < \beta$) and has no pseudo-intersection. The *tower number* $\mathfrak{t}$ is the least length $\kappa$ of a tower. By Malliaris and Shelah's theorem, $\mathfrak{p} = \mathfrak{t}$.
- A **splitting family** is a family $\mathcal{S}$ of subsets of $\mathbb{N}$ such that for every infinite $A \subseteq \mathbb{N}$ there exists $S \in \mathcal{S}$ with both $A \cap S$ and $A \setminus S$ infinite; the *splitting number* $\mathfrak{s}$ is the least cardinality of a splitting family.

These combinatorial notions control spaces such as the [Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-space/index.md) and appear in axioms beyond ZFC including [$\mathfrak{t} = \aleph_1$](../axioms/tower-number-aleph-one.md), [$\mathfrak{p} = \mathfrak{c}$](../axioms/pseudo-intersection-number-continuum.md), and [$\mathfrak{s} = \aleph_1$](../axioms/splitting-number-aleph-one.md).
