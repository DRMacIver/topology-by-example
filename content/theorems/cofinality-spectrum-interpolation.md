---
name: 'Interpolation below the treetop cardinal'
kind: general
status: lean
lean: TopologyByExample.CofinalitySpectrum.interpolation
references:
  - source: malliaris-shelah-2015-cofinality
    locator: 'Definitions 2.3, 2.5, 2.8–2.10, Convention 2.6 and Theorem 9.1'
    note: 'The proof here records edge constraints in words of quadruples.'
---
## Statement

Consider a nonempty family of bounded linear orders. Each order $X$ has
a tree of words with letters in $X$ and lengths in $X$, bounded by some
$d_X$ with infinitely many predecessors. A word of length $b$ has a
letter at each position $i<b$. Order the words by extension. There is an
empty word, and any one letter can be appended below the length ceiling,
increasing the length to its immediate successor.

For any two orders in the family, some order in the family is in
bijection with their Cartesian product. Include the two projections,
the order relations, word lengths and evaluation among the symbols of
a first-order language on these orders and word trees. Allow parameters.
Suppose the orders are *pseudofinite*, in the sense that each nonempty
definable subset of any of them has a least and a greatest element.
In particular, the orders are discrete.

Let $\mathfrak t_s$ be the least infinite regular cardinal for which some
tree has a strictly increasing sequence of that length without an upper
word. If $L,U\subseteq X$ each have size less than $\mathfrak t_s$ and
$l\le u$ for all $l\in L$ and $u\in U$, there is an $x\in X$ such that
$$
l\le x\le u\qquad(l\in L,\ u\in U).
$$
Here the lower and upper bounds on $x$ are imposed separately, even
if one side is empty.

## Proof

Fix a cardinal $\lambda$ below which, and at which, all strictly
increasing sequences of regular infinite length in the trees are bounded.
We prove the assertion for sets of size at most $\lambda$ by induction
on $\lambda$, simultaneously for all orders. Any increasing well-ordered
chain of size at most $\lambda$ has an upper word. Indeed, it has a last
member or a cofinal subsequence of infinite regular length, with the empty
chain bounded by the empty word.

### Restrictions and prefix tests

A word has all its shorter prefixes in the tree. For a requested length,
take the greatest attainable prefix length at most that long, a definable
maximum with the word as parameter. If it falls short, append the next
letter.

Given $X$, choose a distinguished order $B$ coding quadruples from $X$,
by pairing twice. Work with the tree for $B$. Its lengths are in $B$,
and we can read the letters as quadruples from $X$. A test on a word
will require every triple of its entries to satisfy a fixed combination
of comparisons among coordinates and parameters. The entries may repeat,
and the test can ignore some of them. Every prefix of a word passing a
test also passes it. For a fixed word, the lengths of the prefixes passing
the test form a definable set containing zero, so there is a longest
such prefix.

Build a chain by appending one prescribed letter at each stage
$\alpha<\lambda$. Require that the remaining interval up to the ceiling
is infinite. Before appending we may impose fewer than $\lambda$ tests
that all earlier words pass. With finitely many predecessors use the
last word or start with the empty word. Otherwise take a common upper
word. For each test, the last good length lies above every earlier length.
Include among the upper bounds the length of this word and every position
$b\le d_B$ with $[b,d_B]$ finite. There are only countably many such
positions, distinguished by the sizes of the intervals. All are above
every earlier length.

There are now fewer than $\lambda$ lengths on each side, since in this
case $\lambda$ is uncountable. Interpolation in $B$ gives a single length
between the two sets. The corresponding prefix extends every earlier
word and passes all the tests. It has infinitely much room left, since
every position with finitely much room has an immediate predecessor with
the same property. Appending one letter preserves infinite room.

At the final stage we need no room for further letters. We may impose
one test that all earlier words pass simply by taking the longest
passing prefix of an upper word.

### Equal cofinalities

If either side is empty or has an endpoint towards the gap, the conclusion
is immediate. Otherwise replace both sides by strictly monotone cofinal
and coinitial sequences, respectively. Their lengths are infinite regular
cardinals. If both lengths are smaller than $\lambda$, use induction.
We may reverse the order on the values, leaving the length order unchanged,
so write the sequences as $(a_\xi)_{\xi<\mu}$ increasing and
$(b_i)_{i<\lambda}$ decreasing, with $\mu\le\lambda$.

Suppose $\mu=\lambda$. At stage $i$ require that every first coordinate
is at most $a_i$ and every second coordinate at least $b_i$. Earlier
words pass this test. Append an entry with first coordinates $a_i,b_i$.
Each resulting word has every first coordinate at most every second
coordinate. Preserve this test at the final stage. The greatest first
coordinate in the resulting word exists by pseudofiniteness and
interpolates the two sides.

### Unequal cofinalities

Suppose $\mu<\lambda$. Choose a colouring $c:\lambda^2\to\mu$ such that
for any labelling $f:\lambda\to\mu$ there are distinct $i,j$ with
$f(i)=f(j)\le c(i,j)$. Indeed, for $i<j<\mu^+$ take $c(i,j)$ from an
injection of $j$ into $\mu$ and use arbitrary colours elsewhere. Some
label occurs $\mu^+$ times among these vertices. Take an occurrence
with at least $\mu$ earlier occurrences. Their colours into this vertex
cannot all be smaller than the common label.

Use $b_i$ as the name of vertex $i$ and put $q_{ij}=a_{c(i,j)}$.
An entry $(x,y,q,d)$ records an edge from $x$ to $y$ with threshold $q$
and an upper bound $d$ at $x$. At stage $m$ process a pair $i,j\le m$
and append
$$
(b_i,b_j,q_{ij},b_m).
$$
To cover all pairs, take a bijection of $\lambda$ with $\lambda^3$
and truncate the first two coordinates at $m$. For each pair, the
third coordinate gives $\lambda$ many occurrences before truncation,
so some occurrence survives.

Maintain the following conditions.

1. For every edge, any two recorded bounds at its respective ends have
   maximum at least its threshold.
2. All names and recorded bounds are at least $b_m$.
3. For each $i\le m$, any edge incident with $b_i$ has threshold at
   most every recorded bound at its other end.
4. For $i,j\le m$, every edge from $b_i$ to $b_j$ has threshold at most
   $q_{ij}$.

These are fewer than $\lambda$ tests, since each fixed choice of
parameters uses at most three entries. Earlier words pass the tests.
In particular, a vertex named for the first time since an earlier stage
was absent from that word by condition 2. Thus we can impose them before
appending the new entry.

The new threshold is below or equal to every bound by condition 2.
For an old edge, one new bound in condition 1 is allowed by condition 3.
If both bounds are new, use condition 4 since both ends are named.
For condition 3 applied to an old edge and the new bound, both ends are
again named, so condition 4 suffices. The new entry satisfies conditions
2 and 4 by construction.

Keep condition 1 at the final stage. Let $v_i$ be the least recorded
bound at $b_i$, which exists by pseudofiniteness. The entry for $(i,j)$
at stage $m$ gives $v_i\le b_m\le b_j$, and condition 1 gives
$$
q_{ij}\le\max(v_i,v_j).
$$
Unless some $v_i$ interpolates, choose $f(i)<\mu$ with $v_i<a_{f(i)}$.
The pair supplied by the colouring then has both values strictly below
$q_{ij}$, a contradiction.

### Existence of the treetop cardinal

If all regular lengths were bounded, interpolation would hold for
arbitrary sets. In any distinguished order take the lengths with
infinitely much room as the lower set and those with finitely much room
up to the ceiling as the upper set. Every length in the first set has a
successor in that set, and every length in the second has a predecessor
there. No length interpolates. $\blacksquare$
