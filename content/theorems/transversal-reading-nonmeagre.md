---
name: 'Small simultaneous splitting subfamilies of nonmeagre families give $\mathfrak s=\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.Alpha.SmallNonmeagreSplitting.splitting
---
## Statement

Identify subsets of $\mathbb N$ with points of Cantor space
by characteristic functions. Suppose every
[nonmeagre](../glossary/meagre-and-nowhere-dense.md) family
of subsets of $\mathbb N$ has an
[$\omega$-splitting subfamily](alpha-hitting-splitting.md)
of size at most $\aleph_1$. This means that, for each sequence
of infinite sets, one member of the subfamily splits every set
in the sequence.

Then the [splitting number](bounding-dominating-splitting-numbers.md)
satisfies $\mathfrak s=\aleph_1$.

## Proof

Apply the hypothesis to $\mathcal P(\mathbb N)$. Its characteristic
functions fill Cantor space, which is nonmeagre in itself. Indeed,
given countably many nowhere dense sets, extend a finite binary
word at each step so that its cylinder misses the next set. The
lengths may be made strictly increasing, and the union of the
words is a point outside every set on the list.

For each infinite $A$ apply the simultaneous splitting condition
to the constant sequence with value $A$. Thus the subfamily is a
splitting family of size at most $\aleph_1$. The
[lower bound $\aleph_1\le\mathfrak s$](bounding-dominating-splitting-numbers.md)
gives equality. $\blacksquare$
