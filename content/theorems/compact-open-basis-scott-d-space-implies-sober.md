---
name: Dcpos with a compact open basis in their Scott topology are sober
kind: implication
hypotheses: [compact-open-basis, scott, d-space]
conclusion: sober
status: lean
lean: TopologyByExample.SecondScott.soberSpace_of_compactOpenBasis
references:
  - {source: he-zhang-2026-scott, locator: "Lemma 4.1", note: "The subsequence lower bound used to prove finiteness of the minimal points."}
---
## Statement

Every [$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) and a
[basis of compact open sets](../properties/compact-open-basis.md)
is [sober](../properties/sober.md).

## Proof

Write $\le$ for the specialisation order and $\uparrow F$ for the set
of points above some member of $F$. We first show that every compact
open set $U$ equals $\uparrow F$ for a finite $F\subseteq U$.

*Minimal points of a compact open set.* Each $x\in U$ lies above a
minimal point of $U$. Indeed, in the compact subspace $U$ the closure
of $x$ contains a minimal nonempty closed subset by compactness and
Zorn's lemma. Each point of this subset has the whole subset as its
relative closure, so it is a singleton by T₀. Its point is minimal
in $U$.

Suppose there were a sequence $(a_n)$ of distinct minimal points of $U$.
Each $d\in U$ lies below at most one $a_n$, since then $d=a_n$.
Consequently the increasing sets
$$
W_k=\{d\in U:d\not\le a_n\text{ for every }n\ge k\}
$$
cover $U$. Each $W_k$ is an upper set. If a directed set $D$ has
supremum in $W_k$, choose $d\in D\cap U$ and then $l$ with $d\in W_l$.
The supremum also belongs to the open set
$$
\bigcap_{k\le n<l}\bigl(X\setminus\overline{\{a_n\}}\bigr),
$$
so some $e\in D$ belongs to it. A common upper bound of $d,e$ in $D$
belongs to $W_k$. Thus each $W_k$ is Scott-open, hence open. Compactness
gives $U\subseteq W_k$ for some $k$, contradicting $a_k\notin W_k$.
The set $F$ of minimal points of $U$ is therefore finite, and $U=\uparrow F$.

*A dense directed subset.* Let $A$ be a nonempty irreducible closed set.
Consider upper sets $B$ such that $A\setminus B$ is dense in $A$.
The empty set qualifies. So does the union of a nonempty chain of
such sets. Otherwise the union would contain $A\cap U$ for some
compact open $U$ meeting $A$, by the basis hypothesis. Write
$U=\uparrow F$ as above. One member of the chain contains all of
$A\cap F$ by finiteness. Since $A$ is a lower set, every point of
$A\cap U$ lies above some point of $A\cap F$. That chain member
would therefore contain $A\cap U$, a contradiction.

Choose a maximal such $B$ by Zorn's lemma and put $D=A\setminus B$.
For each $x\in D$ the strictly larger upper set $B\cup\uparrow\{x\}$
contains $A\cap V_x$ for some open set $V_x$ meeting $A$. Thus every
member of $D\cap V_x$ lies above $x$. For $x,y\in D$, irreducibility
gives $A\cap V_x\cap V_y\ne\emptyset$. By density some point of $D$
lies in this intersection and is a common upper bound of $x,y$.

The nonempty directed set $D$ has a supremum $s\in\overline D=A$
by the $d$-space property. Since $\overline{\{s\}}$ contains $D$
and is contained in $A$, it equals $A$. The generic point is unique
by T₀. $\blacksquare$

In particular every Noetherian $d$-space with the Scott topology is
sober, since [Noetherian spaces have a basis of compact open sets](noetherian-implies-compact-open-basis.md).
