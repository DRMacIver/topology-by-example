---
name: Regular open set
aliases: [regular open, regular closed set, regular closed, semiregularisation, semiregularization]
topics: [basics, separation]
summary: An open set equal to the interior of its closure, together with the dual notion of a regular closed set and the semiregularisation topology.
---
## Definition

In a topological space $X$:

- A subset $U \subseteq X$ is **regular open** if $U = \operatorname{int}(\overline{U})$.
- A subset $F \subseteq X$ is **regular closed** if $F = \overline{\operatorname{int}(F)}$.

A set is regular open if and only if its complement is regular closed. For any subset $A \subseteq X$, the set $\operatorname{int}(\overline{A})$ is always regular open and $\overline{\operatorname{int}(A)}$ is always regular closed.

## Boolean algebra and semiregularisation

The intersection of two regular open sets is regular open, though the union of two regular open sets need not be regular open (for instance $(0, 1) \cup (1, 2)$ in $\mathbb{R}$ has interior of closure $(0, 2)$). Under the operations
$$U \wedge V = U \cap V, \qquad U \vee V = \operatorname{int}(\overline{U \cup V}), \qquad \neg U = X \setminus \overline{U},$$
the family $\mathrm{RO}(X)$ of regular open subsets of $X$ forms a complete Boolean algebra.

Because $\mathrm{RO}(X)$ is closed under finite intersections and covers $X$, it is a base for a topology $\tau_s$ on $X$ coarser than the original topology $\tau$, called the **semiregularisation** of $(X, \tau)$. A space is [semiregular](../properties/semiregular.md) if $\tau_s = \tau$, that is, if its regular open sets form a base.
