---
name: 'Small hitting subfamilies for $\omega$-hitting families suffice for nonmeagre families'
kind: general
status: lean
lean: TopologyByExample.Alpha.HittingBelowBounding.nonmeagre
---
## Statement

A family of subsets of $\mathbb N$ is *hitting* if each infinite
set meets some member infinitely. It is *$\omega$-hitting* if for
each sequence of infinite sets there is a single member meeting
every term infinitely.

Consider the following assertions, where *small* means of size
strictly below the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$.

1. Every $\omega$-hitting family of infinite subsets of $\mathbb N$
   has a small hitting subfamily.
2. Every [nonmeagre](../glossary/meagre-and-nowhere-dense.md)
   family of subsets of $\mathbb N$, viewed in Cantor space, has a
   small hitting subfamily.

The first assertion implies the second.

## Proof

Given a nonmeagre family, [one member splits a prescribed sequence](alpha-hitting-splitting.md)
of infinite sets simultaneously. Such a member meets every term
infinitely and hence is itself infinite. Thus the infinite members
form an $\omega$-hitting family. Applying the first assertion to
them gives the required hitting subfamily. $\blacksquare$

The first assertion [characterises the implication from $\alpha_2$
to $\alpha_1$](alpha-hitting-two.md) when $\mathfrak b=\mathfrak c$.
The second [suffices for the implication from $\alpha_{1.5}$ to
$\alpha_1$](alpha-hitting-half.md) without that restriction. The
[five assertions from the string iteration](alpha-hitting-strings.md)
imply the second assertion and the negation of the first.
