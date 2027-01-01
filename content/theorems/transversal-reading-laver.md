---
name: 'A single model for the Laver principles and $\mathfrak c=\aleph_2$'
kind: general
status: lean
lean: TopologyByExample.Forcing.consistent_laver_continuum
---
## Statement

There is a closed first-order sentence of set theory expressing in
the ambient universe the conjunction of the
[Laver principles](../axioms/laver-principles.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
A countable transitive model of ZFC satisfies this sentence.

## Proof

The assertion about small $\omega$-hitting subfamilies uses
quantification over families of infinite subsets of $\omega$,
sequences of infinite subsets and injections into $\omega_1$.
The inequality $\aleph_1<\mathfrak b$ says that every family of
functions $\omega\to\omega$ injecting into $\omega_1$ has a
common eventual bound. For the continuum use a bijection between
$\mathcal P(\omega)$ and $\omega_2$. These formulas give the
required sentence by conjunction.

Start with a [countable transitive model of ZFC](four-universes-cichon-separation.md).
Its constructible universe satisfies ZFC and [CH](../axioms/ch.md)
by Gödel’s constructibility theorem and remains countable and
transitive externally. Take the
[countable support iteration of Laver forcing](laver-model.md)
of length $\lambda=\omega_2$ of that model. A
[generic filter](../glossary/forcing.md) exists by meeting the
countably many dense sets of the ground model successively. The
generic extension is a transitive model of ZFC and is countable
externally since every element is the value of a ground model
name. By the iteration theorem the Laver principles hold,
$\omega_1$ and $\omega_2$ are preserved, and CH holds in every
intermediate extension at a stage $\alpha<\lambda$.

Every real of the final extension belongs to one of these earlier
extensions. In the ground model use maximal antichains deciding
each bit of a name for the real. Each has size at most $\aleph_1$
by the $\aleph_2$ chain condition. Each condition has countable
support, so regularity of $\lambda$ bounds all the supports of
all these antichains below a single $\alpha<\lambda$. The generic
filter through that stage already determines the real.

In the final extension the sets of reals of the earlier stages
form a sequence indexed by $\lambda$. Indeed, at stage $\alpha$
one can use all ground model names consisting of pairs
$(\check n,p)$ with $\check n$ the canonical name of a natural
number and $p$ a condition in the iteration up to $\alpha$.
These suffice by the deciding antichain argument. The sets of
these names form a sequence in the ground model, and evaluating
them with the restricted filters gives the required sequence.

Each set has size at most $\aleph_1$ by the intermediate CH.
Thus $\mathfrak c\le\aleph_2\cdot\aleph_1=\aleph_2$.
Conversely [$\mathfrak b\le\mathfrak c$](bounding-dominating-splitting-numbers.md)
and the Laver principles give $\aleph_1<\mathfrak c$. This proves
the assertion about the continuum in the same extension.
$\blacksquare$
