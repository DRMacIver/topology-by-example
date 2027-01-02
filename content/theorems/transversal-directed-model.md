---
name: 'A single model for localisation, a large bounding number and a small non-null set'
kind: general
status: lean
lean: TopologyByExample.Forcing.OldReals.consistent
---
## Statement

There is a closed first-order sentence of set theory expressing, in
the ambient universe of sets, the conjunction of the
[four hypotheses for the construction of the ideals](transversal-directed-family.md).

* There is a family $D\subseteq\mathcal P(\mathbb N)$ satisfying
  [arithmetic closure, domination and localisation](transversal-directed-events.md).
* $\mathfrak c=\aleph_2$.
* $\aleph_1<\mathfrak b$.
* $\operatorname{non}(\mathcal N)=\aleph_1$.

A countable transitive model of ZFC satisfies this sentence.

## Proof

### Expressing the hypotheses

Use $\omega$ for the natural numbers. Pairing, projections and
finite computations on natural numbers have set-theoretic
definitions. To express all the closure requirements in a single
formula, start with the singleton $\{0\}$, complements, binary
intersections and projection. For preimages use programs of Turing
machines. Count an input in the preimage of $S$ if some finite
computation halts with output in $S$. Quantify over natural numbers
coding programs and finite computations.

This gives precisely the preimage requirement in arithmetic closure
when combined with the other clauses. Every primitive recursive
function has a program, since composition runs programs successively
and primitive recursion runs a loop of prescribed length. Conversely,
checking a proposed finite computation of a fixed machine is
primitive recursive by inspection of successive configurations.
Existence of such a computation with output in $S$ uses only
number quantifiers and the predicate for $S$, so the
[arithmetic closure rules](transversal-directed-events.md) already
give its preimage.

Require a function or slalom to have a graph code in $D$ by requiring
the set of paired entries of the corresponding relation on $\omega$
to lie in $D$. A slalom is a relation whose $n$th section injects
into $n+1$. Its sections thus give exactly the permitted finite
sets. Domination and capture use ordinary eventual quantifiers on
$\omega$, and the size bound in localisation is the existence of an
injection into $\omega_1$.

For the remaining clauses use a bijection from $\mathcal P(\omega)$
to $\omega_2$, eventual boundedness of every family of at most
$\aleph_1$ functions $\omega\to\omega$, and the existence of a
non-null set of reals of size at most $\aleph_1$. These are
first-order conditions. In particular nullity can be expressed by
the existence for each $k$ of a countable cover by rational open
intervals with every finite sum of lengths at most $2^{-k}$.
Since countable sets are null, the last clause gives exactly the
stated uniformity number. This constructs the sentence and identifies
its meaning in the ambient universe.

### Witnessing all four clauses

Take $M\subseteq N$ from the
[random real extension](transversal-directed-random.md). In $N$
let $D=\mathcal P(\omega)^M$. This is a set in $M$, hence in $N$.
Complements, intersections, projections and computation preimages
of old sets are old by separation in $M$, since the models agree
on the natural numbers and finite computations. Also $\{0\}\in D$.

A relation on $\omega$ in $N$ has its paired code in $D$ exactly
when the relation belongs to $M$. Both encoding and decoding use
separation in $M$ with the same pairing function. In particular the
functions coded in $D$ are exactly the old functions. They dominate
all functions in $N$, and every family of them in $N$ of size at
most $\aleph_1$ is captured by a slalom in $M$. That slalom is
therefore coded in $D$. The three cardinal clauses hold in this
same $N$ by the extension theorem.
$\blacksquare$

The sentence concerns the four hypotheses together. Their consequences
for [cardinal characteristics](transversal-directed-cardinals.md),
[products of strongly Fréchet–Urysohn spaces](transversal-directed-product.md)
and [powers of one space](transversal-directed-example.md) are separate
implications.
