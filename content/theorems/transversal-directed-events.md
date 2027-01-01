---
name: 'A common upper bound for shrinking sequences of interval lists'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.Events.exists_upper
---
## Statement

A *primitive recursive* function is obtained from zero, successor
and the coordinate projections by composition and recursion on a
natural number. Use the primitive recursive codes for pairs and
finite lists specified in the proof.
A relation is *coded in $D\subseteq\mathcal P(\mathbb N)$*
if the set of codes of its tuples belongs to $D$. A function is
coded in $D$ if its graph is.

Assume $D$ satisfies the following conditions.

1. *Arithmetic closure.* It contains $\{0\}$ and is closed under
   complements, binary intersections, preimages under primitive
   recursive functions and the projection
   $S\mapsto\{n\mid \exists m,\ \langle n,m\rangle\in S\}$.
2. *Domination.* Every $g:\mathbb N\to\mathbb N$ is eventually
   dominated by a function coded in $D$.
3. *Localisation.* For every family of at most $\aleph_1$ functions
   $\mathbb N\to\mathbb N$ coded in $D$, there is a sequence of
   finite sets $S_k\subseteq\mathbb N$ with $|S_k|\le k+1$ such
   that the relation $r\in S_k$ is coded in $D$ and each function
   $f$ in the family satisfies $f(k)\in S_k$ eventually.

A pair $(a,j)\in\mathbb N^2$ represents the interval
$$
 [j/d-d,(j+1)/d-d),\qquad d=a+1.
$$
For a finite list $e$ of pairs, let $U(e)$ be the union of its
intervals and let $w(e)$ be the sum of their lengths, counting
repetitions. A sequence $u=(u_n)$ of such lists is *shrinking*
if it is coded in $D$ and $w(u_n)\to 0$.

Suppose $\aleph_1<\mathfrak b$, the
[bounding number](bounding-dominating-splitting-numbers.md).
For any family $(u^i)_{i\in I}$ of shrinking sequences with
$|I|\le\aleph_1$, there is a shrinking sequence $v$ such that
for each $i$ and all sufficiently large $n$, every pair occurring
in $u^i_n$ occurs in $v_n$.

## Proof

*Coding finite calculations.* Arithmetic closure allows formulas
with number quantifiers and predicates coded in $D$. Indeed,
primitive recursive tests use preimages of $\{0\}$, substitution
uses preimages, Boolean operations use complements and intersections,
and existential quantification uses projection. One can code the
empty list by zero and a nonempty list by one plus the pair of
its first entry and the code of its tail. With the pairing
$$
 \langle a,j\rangle=
 \begin{cases}
 j^2+a & a<j,\\
 a^2+a+j & a\ge j,
 \end{cases}
$$
the projections are given by bounded search and the tail code
strictly decreases. Indeed the pairs with maximum $d$ fill the
integers from $d^2$ to $(d+1)^2-1$ once each. Thus reading entries
and testing membership are primitive recursive. Comparisons of
$w(e)$ with rational bounds use integer arithmetic by clearing
denominators.

*A partition coded in $D$.* Given any $g:\mathbb N\to\mathbb N$,
choose a coded function $h$ eventually dominating $g$. Put
$$
 t(0)=0,\qquad
 t(k+1)=\max\{t(k)+1,h(k+1),h(t(k))\}.
$$
The graph of $t$ is coded in $D$ since one can quantify over a
finite list of successive values satisfying this recursion. The
index of the block $[t(k),t(k+1))$ containing $n$ is also coded
as a function of $n$. Eventually $t(k)\ge g(k)$ and
$t(k+1)\ge g(t(k))$ since $t$ increases strictly.

*Localising the lists.* For each $i$ choose $a_i(k)$ so that
$w(u^i_n)\le 1/(k+1)^2$ whenever $n\ge a_i(k)$. Take $g$ eventually
dominating every $a_i$, possible since $|I|<\mathfrak b$.
Use the partition just constructed. For each $i$, let $f_i(k)$
code the finite list of $u^i_n$ for $n<t(k+1)$. Its graph is coded
in $D$ by checking the length and entries. Localise these functions
by a single sequence $(S_k)$ as in condition 3.

For $t(k)\le n<t(k+1)$, read entry $n$ from each candidate
$r\in S_k$, taking a missing entry to be the empty list. Discard
lists of weight above $1/(k+1)^2$ and concatenate the remaining
lists in increasing order of $r$ to obtain $v_n$. This operation
is coded in $D$. In particular the finite list of all candidates
can be specified by requiring strict increase and testing
equivalence of membership with $r\in S_k$ for every $r$.

At most $k+1$ lists contribute, giving $w(v_n)\le 1/(k+1)$.
Thus $v$ is shrinking. For fixed $i$, all sufficiently late blocks
satisfy both $f_i(k)\in S_k$ and $t(k)\ge a_i(k)$. The entry
$u^i_n$ therefore survives at every position in those blocks.
$\blacksquare$
