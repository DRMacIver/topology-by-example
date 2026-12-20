---
name: Forcing
aliases: [forcing poset, generic extension, Cohen forcing, proper forcing, countable chain condition forcing]
topics: [set-theory-and-cardinals]
summary: Cohen's method for building models of ZFC by adjoining a generic filter over a partially ordered set of conditions, used to establish consistency and independence results in topology.
---
## Definition

Let $M$ be a countable transitive model of ZFC, and let $(\mathbb{P}, \le)$ be a preordered set in $M$ with a greatest element $\mathbf{1}$ (a **forcing poset**, whose elements are *conditions*, with $q \le p$ read as "$q$ is stronger than $p$").

- A subset $D \subseteq \mathbb{P}$ is *dense* if for every $p \in \mathbb{P}$ there exists $q \in D$ with $q \le p$.
- Two conditions $p, q \in \mathbb{P}$ are *compatible* if there exists $r \in \mathbb{P}$ with $r \le p$ and $r \le q$; an *antichain* is a set of pairwise incompatible conditions.
- A subset $G \subseteq \mathbb{P}$ is a **filter** if $\mathbf{1} \in G$, $G$ is upward-closed, and any two elements of $G$ have a common extension in $G$. It is **$M$-generic** if $G \cap D \ne \emptyset$ for every dense set $D \subseteq \mathbb{P}$ belonging to $M$.

Given an $M$-generic filter $G$, Cohen's construction builds the **generic extension** $M[G]$, the smallest transitive model of ZFC containing $M$ and $G$, and defines the *forcing relation* $p \Vdash \varphi$ inside $M$ capturing truth in $M[G]$.

## Standard forcing classes

To control which cardinals and combinatorial structures are preserved from $M$ to $M[G]$, one imposes chain or preservation conditions on $\mathbb{P}$:

- **Countable chain condition (ccc) forcing:** every antichain in $\mathbb{P}$ is countable (for instance **Cohen forcing**, finite partial functions $\kappa \times \omega \rightharpoonup 2$). Every ccc forcing preserves all cardinals and cofinalities.
- **Countably closed forcing:** every countable decreasing sequence in $\mathbb{P}$ has a lower bound; such forcings add no new countable sequences of ordinals and preserve $\omega_1$.
- **Proper forcing:** preserves stationary subsets of $[\lambda]^{\aleph_0}$ for every uncountable cardinal $\lambda$, in particular preserving $\omega_1$, and is preserved under countable-support iterations.

Forcing establishes the relative consistency of axioms beyond ZFC used across topology, including the [continuum hypothesis](../axioms/ch.md) and its negation, [Martin's axiom](../axioms/martins-axiom-aleph-one.md), [$\diamondsuit$](../axioms/diamond.md), and the [Proper Forcing Axiom](../axioms/pfa.md).
