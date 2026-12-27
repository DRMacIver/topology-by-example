---
name: 'An infinite set of pairs of one colour'
kind: general
concerns: {properties: [finite]}
status: lean
lean: TopologyByExample.infinite_pairwise_or_pairwise_not
---
## Statement

Colour every unordered pair from an infinite set $S$ red or blue.
Some infinite subset of $S$ has all its pairs the same colour.

## Proof

Choose $x_0\in S$. Infinitely many of the other points give the same
colour when paired with $x_0$. Retain only these points, choose $x_1$
among them and repeat. At each stage the remaining set is infinite.

For each $n$ every pair of $x_n$ with a later point of the sequence
has the same colour $c_n$. One colour occurs infinitely often among
the $c_n$. The $x_n$ at those indices give the required set. $\blacksquare$
