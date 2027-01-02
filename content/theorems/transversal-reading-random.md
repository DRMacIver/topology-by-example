---
name: 'A single model for localisation, readings and a small splitting family'
kind: general
status: lean
lean: TopologyByExample.Forcing.OldReals.consistent_read
---
## Statement

There is a closed first-order sentence of set theory expressing
in the ambient universe the conjunction of the following hypotheses.

* The [four hypotheses on localisation and cardinal numbers](transversal-directed-family.md)
  hold. These assert the existence of an arithmetically closed
  family with domination and localisation, together with
  $\mathfrak c=\aleph_2$, $\aleph_1<\mathfrak b$ and
  $\operatorname{non}(\mathcal N)=\aleph_1$.
* The [reading hypothesis](transversal-reading-codes.md) holds.
* The [splitting number](bounding-dominating-splitting-numbers.md)
  satisfies $\mathfrak s=\aleph_1$.

A countable transitive model of ZFC satisfies this sentence.

## Proof

Use the [sentence for the four hypotheses](transversal-directed-model.md)
and the [sentence for reading](transversal-reading-sentence.md).
To express the splitting clause, require a family of subsets of
$\omega$ injecting into $\omega_1$ such that every infinite
$A\subseteq\omega$ has both $A\cap B$ and $A\setminus B$ infinite
for some member $B$ of the family. This is first-order and gives
equality since [every splitting family is uncountable](bounding-dominating-splitting-numbers.md).
The conjunction therefore has the asserted meaning.

Take $M\subseteq N$ from the
[random extension giving readings and splitting](transversal-reading-extension.md).
The two existence hypotheses allow different witnesses. In this
extension $D=\mathcal P(\omega)^M$ works for both.

Indeed, as in the [proof for the four hypotheses](transversal-directed-model.md),
the family $D$ belongs to $N$, is arithmetically closed and codes
exactly the old functions and slaloms. Thus domination and
localisation follow from the first two properties of the extension.
The same domination and the reading of $\mathcal P(\omega)^N$
by $D$ give the reading sentence in $N$. All the cardinal clauses,
including the splitting clause, hold in this same $N$.
$\blacksquare$

The [implication giving eleven joint profiles](transversal-reading-eleven.md)
uses only the first two hypotheses.
