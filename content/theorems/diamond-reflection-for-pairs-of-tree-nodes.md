---
name: 'Diamond gives a tree of integer sequences in which every set of pairs of nodes reflects'
kind: general
axioms: [diamond]
status: lean
lean: TopologyByExample.OpenProblems.Resolved.FreeTree.exists_free
references:
  - source: handbook-set-theoretic-topology
    locator: "Chapter 6 (Todorčević), Theorem 6.6, p. 268"
    note: "a full Souslin tree under diamond"
---
## Statement

Assume [diamond](../axioms/diamond.md). There is a family
of functions
$$
r_{\alpha,n}:\omega_1\longrightarrow\mathbb Z
\qquad (\alpha<\omega_1,\ n<\omega)
$$
with the following properties. Regard $u=(\alpha,n)$ as the
node $r_{\alpha,n}\restriction\alpha$, allowing repeated
names. Its height is $\alpha$. Say that a function extends $u$
if it agrees with that row below $\alpha$.

* Each restriction of a node to an earlier level occurs there.
  Each node has extensions at every later level, and every integer
  can be its next letter.
* For every family $R$ of ordered pairs of node names, there are
  arbitrarily large countable ordinals $\lambda$ with this property.
  Let $x,y:\omega_1\to\mathbb Z$ restrict to nodes at level
  $\lambda$, with distinct restrictions. If they extend a pair
  in $R$, they extend a pair in $R$ whose two heights are both
  below $\lambda$.

## Proof

Code pairs of node names injectively by countable ordinals.
Construct the rows recursively. At successors append all possible
integers to every row. At a nonzero limit $\lambda$, interpret
the diamond guess as a family of pairs from earlier levels.

Start countably many branches, one extending each earlier node.
There are countably many requirements. Extend the branches
cofinally through the earlier levels, and for every two distinct
branch indices try to extend the two current nodes above a pair
in the guess. If possible, perform these extensions. Otherwise
no extensions of the two nodes below $\lambda$ lie above a pair in
the guess. Either outcome persists when nodes are extended further.
The unions of the branches give the rows of level $\lambda$,
with arbitrary values beyond that level.

To verify reflection, fix $R$. Say that two nodes *meet* a family of
pairs if they extend the respective nodes of some pair in it. For any
two nodes with extensions meeting $R$, choose such extensions as witnesses.
There is a club of countable limit ordinals closed under the
codes of pairs from earlier levels and the heights of these
witnesses. Indeed below each countable bound there are only
countably many choices to bound. Take a level $\lambda$ in
this club where diamond guesses the code of $R$ correctly.

Two distinct restrictions at $\lambda$ have distinct branch
indices. Suppose that the two branches were not extended above a
pair in the guess. Then the two nodes at that step had no
extensions below $\lambda$ meeting the guessed family.
Yet if $x,y$ extend some pair in $R$, those two nodes have
extensions meeting it, by taking the longer of the two
prefixes on each coordinate. The chosen witnesses lie below
$\lambda$, where the pair they meet was guessed. This is a
contradiction. Hence the two branches extend a pair in the guess,
which is a pair in $R$ with both heights below $\lambda$. $\blacksquare$
