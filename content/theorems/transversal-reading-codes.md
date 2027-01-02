---
name: 'Coding readings from the even digits of a binary sequence'
kind: general
status: lean
lean: TopologyByExample.Forcing.OldReals.ReadingCode.reads_iff
---
## Statement

Let $\Omega=2^{\mathbb N}$ and let $2^{<\mathbb N}$ be the set of
finite binary words. Write $z\upharpoonright n$ for the first $n$
digits of $z\in\Omega$, $z_{\mathrm e}(i)=z(2i)$ and
$z_{\mathrm o}(i)=z(2i+1)$. Identify a sequence with the set of
positions of its ones. Use the
[primitive recursive codes for pairs and finite lists](transversal-directed-events.md),
regarding a binary word $s$ as a list of zeros and ones with code
$c(s)$. For a set $S$ of words put
$$
 w(S)=\sum_{s\in S}2^{-|s|}.
$$

Let $D,E\subseteq\mathcal P(\mathbb N)$. A set $S$ of words
is *coded in $D$* if $\{c(s)\mid s\in S\}\in D$. Use the same
convention for relations, pairing the codes of the entries.
A sequence $z$ *passes the tests from $D$* if for every set $S$
of words coded in $D$ with $w(S)<\infty$, only finitely many
$n$ satisfy
$z\upharpoonright n\in S$.

Say that *$D$ reads $E$* if for each $X\in E$ there exist
$z\in E$ passing the tests from $D$ and sets $H_i$ of words
satisfying all three conditions below.

* The relation $s\in H_i$ is coded in $D$ jointly in $(i,s)$.
* For each $i$, all words in $H_i$ have a common length. This
  length may depend on $i$, and $H_i$ may be empty.
* For every $i$,
  $$
   i\in X\quad\Longleftrightarrow\quad
   \exists l\quad z_{\mathrm e}\upharpoonright l\in H_i .
  $$

The *reading hypothesis* says that some $D$ has
[arithmetic closure and domination](transversal-directed-events.md)
and reads $\mathcal P(\mathbb N)$. Domination means that each
function $\mathbb N\to\mathbb N$ is eventually dominated by a
function whose graph is coded in $D$.

Suppose $D$ is arithmetically closed. Put
$$
 S_A=\{s\mid c(s)\in A\},\qquad
 H_i^B=\{s\mid\langle i,c(s)\rangle\in B\}.
$$
Then $D$ reads $E$ if and only if for each $X\in E$ there is
a $Z\in E$ with the following two properties, writing $z$ for
the characteristic function of $Z$.

1. For every $A\in D$ of finite $w(S_A)$, eventually
   $z\upharpoonright n\notin S_A$.
2. There is one $B\in D$ such that at each $i$ the words in $H_i^B$
   have a common length and
   $i\in X$ exactly when $z_{\mathrm e}\upharpoonright l\in H_i^B$
   for some $l$.

## Proof

*From a reading to number codes.* Take $Z$ to be the set of ones
of the witnessing sequence. For each $A\in D$ the predicate
$c(s)\in A$ on words is coded in $D$. Indeed validity of a word
code is a primitive recursive test, and arithmetic closure allows
intersecting $A$ with the set of valid codes. Thus the first
property follows from passing the tests. Use the code of the
relation $s\in H_i$ as $B$ for the second property.

*From number codes to a reading.* Every coded set of words is
$S_A$ for its own code $A\in D$. Thus the first property says
that $z$ passes the tests from $D$. The relation $s\in H_i^B$
is coded in $D$, again by restricting to genuine pair and word
codes. The second property says exactly that these sets of words
read $X$ at $z_{\mathrm e}$. $\blacksquare$
