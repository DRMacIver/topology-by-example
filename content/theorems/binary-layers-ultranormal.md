---
name: Clopen separation by coding tips and bounding approximations
kind: general
concerns: {properties: [ultranormal, compact, perfectly-normal, zero-dimensional]}
status: lean
lean: TopologyByExample.PrefixLayers.Diagram.ultranormal
---
## Statement

Use the [binary layer construction](binary-layers-compact.md) with
$K$ compact, [perfectly normal](../properties/perfectly-normal.md)
and [zero-dimensional](../properties/zero-dimensional.md). Suppose that

* every family of functions $a_i:\omega\to\omega$ indexed by $I$
  has a common eventual upper bound, that is, a function $g$ such that for
  each $i$ one has $a_i(n)\le g(n)$ for all sufficiently large $n$, and
* for every $A\subseteq I$ there is a set $P$ of finite binary words
  such that for each $i$ and all sufficiently large $n$, $s_i(n)\in P$ if and only if
  $i\in A$.

Then the space is [ultranormal](../properties/ultranormal.md).

## Proof

Let $F,G$ be disjoint closed sets and denote their traces on $K_s$ by
$F_s,G_s$. Exhaust $K_s\setminus F_s$ by increasing clopen sets
$E_s(k)$ containing $G_s$. Indeed, the complement is a countable union of
closed sets. Enlarge each closed set together with $G_s$ to a clopen
set still missing $F_s$ by a finite clopen cover, then take successive
finite unions.

For $p_i\notin F$ the copy of $V_i$ in layer $s_i(n)$ eventually misses
$F$. Whenever this holds, compactness gives a threshold $a_i(n)$ after
which $E_{s_i(n)}(k)$ contains this copy. Put $a_i(n)=0$ otherwise.
Choose an eventual bound $g$ and set $W_s=E_s(g(|s|))$. Thus $W_s$
contains $G_s$, misses $F_s$, and eventually contains the whole region
at each tip outside $F$. Reversing $F$ and $G$ gives $U_s$ containing
$F_s$, missing $G_s$, and eventually containing all regions at tips
outside $G$.

Code $A=\{i:p_i\in F\}$ by $P$. Take exactly the tips of $F$ and on
layer $s$ use $U_s$ if $s\in P$, and $K_s\setminus W_s$ otherwise.
This contains $F$ and misses $G$. At every included tip it contains a
tail, and at every excluded tip its complement contains a tail. Its
layer traces are clopen, so it is clopen. $\blacksquare$
