---
name: 'Complete coanalytic sets are not analytic'
kind: general
concerns:
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.CompleteCoanalytic.not_analytic
---
## Statement

Write $P=\mathbb N^{\mathbb N}$ for
[Baire space](../spaces/baire-space/index.md). In a Hausdorff
space $Y$, call a set *analytic* if it is empty or a continuous
image of $P$. Its complement is *coanalytic*. These are the
[usual definitions on Polish spaces](../glossary/analytic-and-projective-sets.md).

A set $B\subseteq Y$ is *complete coanalytic* if it is coanalytic
and for every coanalytic $A\subseteq P$ some continuous $g:P\to Y$
satisfies $A=g^{-1}(B)$. Such a $g$ is a *continuous reduction*
of $A$ to $B$.

If $B$ is complete coanalytic, then $B$ is not analytic.

## Proof

*Coding all analytic subsets of $P$.* Give distinct natural numbers
$e(s,t)$ to pairs of finite strings of natural numbers of equal
length. For $a\in P$ put
$$
 U_a=\{x\in P:\exists b\in P\ \forall n\in\mathbb N,\quad
 a(e(b\mathbin{\upharpoonright} n,x\mathbin{\upharpoonright} n))\ne 0\}.
$$
Here $x\mathbin{\upharpoonright}n$ is the string of the first $n$
entries of $x$.

Every analytic subset of $P$ is the projection onto the second
coordinate of a closed set $H\subseteq P\times P$. For a nonempty
analytic set take the graph of a continuous parametrisation, and
for the empty set take $H=\emptyset$. Let $a(e(s,t))=1$ if some
pair in $H$ extends $(s,t)$ and put zero in every other position.
A pair all of whose initial segments pass the test lies in $H$,
since each basic neighbourhood meets $H$ and $H$ is closed.
Consequently $U_a$ is exactly the projection.

*The diagonal.* The set $M=\{a\in P:a\in U_a\}$ is analytic.
Indeed the condition on $(a,b)$ at any fixed $n$ in this formula
is clopen. The initial segments determine which one further
coordinate of $a$ to inspect. Intersecting the conditions gives
a closed set with projection $M$. If $P\setminus M$ were analytic
it would equal $U_c$ for some $c$. Then $c\in M$ would be
equivalent to $c\notin M$, a contradiction.

*Applying completeness.* Take $g$ reducing the coanalytic set
$P\setminus M$ to $B$. If $B$ were empty its preimage would be
analytic. If $B$ were nonempty and analytic, choose continuous
$h:P\to Y$ with range $B$. The set
$$
 \{(a,b)\in P\times P:g(a)=h(b)\}
$$
is closed by Hausdorffness. Its projection $g^{-1}(B)$ would
again be analytic, contradicting the diagonal argument.
$\blacksquare$
