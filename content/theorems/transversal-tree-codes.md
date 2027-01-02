---
name: 'The open sets of the tree of increasing words form an $F_\sigma$ family'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-3, alpha-2, countable]
  spaces: [increasing-word-tree]
status: lean
lean: TopologyByExample.Alpha.Tree.sigmaCompact_openCodes
---
## Statement

Let $f$ map $\mathbb N$ to the
[tree of increasing words](../spaces/increasing-word-tree/index.md).
Then
$$
 \{f^{-1}(U):U\text{ is open in the tree}\}
$$
is an [$F_\sigma$ set](../glossary/g-delta-and-f-sigma-sets.md) in
[Cantor space](../spaces/cantor-set/index.md), identifying each set
of integers with its characteristic function.

## Proof

*Finitely many branches.* Write $B_x$ for the branch of finite initial
segments of $x\subseteq\mathbb N$. A set containing the root is open
if and only if its complement is covered by finitely many branches.
A finite cover suffices by the definition of the topology. For
necessity, let $U$ be an open neighbourhood of the root. We claim
that for each $x$ there is a length $n$ such that every word outside
$U$ agreeing with $x$ below $n$ lies on $B_x$. Here agreement refers
to membership of integers below $n$.

Otherwise choose words $d_n$ outside $U$ and off $B_x$ with this
agreement. No word can recur infinitely, since it would then equal
$x$ and lie on $B_x$. The range meets every $B_y$ for $y\ne x$
in a finite set. Indeed take $j$ where $x$ and $y$ disagree. If
$n>j$ then $d_n$ contains some integer at least $n$ since otherwise
it would lie on $B_x$. Thus $d_n$ cannot be an initial segment of
$y$. The infinite range would [converge to the root](../spaces/increasing-word-tree/results/convergence.md)
while missing $U$, a contradiction.

The neighbourhoods of the parameters $x$ given by these lengths
cover Cantor space. Take a finite subcover and apply it to the
characteristic functions of words outside $U$. The corresponding
finitely many branches cover the complement.

*Coding.* The tree is [countable](../spaces/increasing-word-tree/countable.md)
and contains every one-letter word. Fix a bijection $e:\mathbb N\to T$.
For this enumeration the codes
omitting the root form a clopen set. For each fixed $n$, the
condition on a code and $n$ branch parameters that every omitted
word lies on one of those branches is closed. For each word it uses
only finitely many bits and we take the intersection over all words.
The projection is compact, hence closed. The union over $n$, together
with the codes omitting the root, is exactly the family of open codes.

For arbitrary $f$, let $r=e^{-1}\circ f$. The codes for $f$ are
exactly the images of the codes for $e$ under $z\mapsto z\circ r$.
This map is continuous since each output bit uses one input bit.
It takes each compact family above to a compact, hence closed, family
in Cantor space. Their countable union is therefore $F_\sigma$. $\blacksquare$
