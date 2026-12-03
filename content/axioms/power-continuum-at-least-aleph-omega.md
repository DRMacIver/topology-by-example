---
name: The power set of the continuum is at least $\aleph_\omega$
abbreviation: $\aleph_\omega\leq2^{\mathfrak c}$
negation: $2^{\mathfrak c}<\aleph_\omega$
consistency: 'Both this comparison and its negation are consistent relative to ZFC: Easton forcing gives a continuum of size $\aleph_{\omega+1}$, while GCH gives $\mathfrak c=\aleph_1$ and $2^{\mathfrak c}=\aleph_2$.'
lean: Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum
references:
- source: friedman-honzik-2008
  locator: Definition 3.1 and Theorem 3.8
  note: 'consistency: realize an Easton function with $F(\aleph_0)=\aleph_{\omega+1}$ over a GCH model'
- source: godel-1940
  locator: consistency of GCH
  note: 'consistency of the negation: GCH gives the two relevant powers as the first and second uncountable cardinals'
---
## Statement

Let $\aleph_\omega = \sup_{n \in \mathbb{N}} \aleph_n$ be the least cardinal
strictly greater than $\aleph_n$ for every $n \in \mathbb{N}$, and let
$\mathfrak{c} = 2^{\aleph_0} = |\mathbb{R}|$ be the cardinality of the
continuum. The axiom **$\aleph_\omega \le 2^{\mathfrak{c}}$** states that the
power set of the real line has cardinality at least $\aleph_\omega$:
$\aleph_\omega \le 2^{\mathfrak{c}}$.

Equivalently, $\aleph_n \le 2^{\mathfrak{c}}$ for every $n \in \mathbb{N}$,
since $\aleph_\omega$ is the least upper bound of
$\{\aleph_n : n \in \mathbb{N}\}$. Its negation $2^{\mathfrak{c}} < \aleph_\omega$
states that $2^{\mathfrak{c}} = \aleph_n$ for some $n \ge 2$, because
$\aleph_0 < \mathfrak{c} < 2^{\mathfrak{c}}$ by Cantor's theorem (so
$\aleph_2 \le 2^{\mathfrak{c}}$) and every infinite cardinal strictly below
$\aleph_\omega$ is of the form $\aleph_n$ for some $n \in \mathbb{N}$.

This axiom follows from
[$\aleph_\omega \le \mathfrak{c}$](continuum-at-least-aleph-omega.md), since
[$\aleph_\omega \le \mathfrak{c}$ implies $\aleph_\omega \le 2^{\mathfrak{c}}$](../theorems/large-continuum-implies-large-power-continuum.md).
