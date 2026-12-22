# Strong measure zero in cells 2 and 6

All eight undecided assignments in [the table](universe-combinations.md#the-101-assignments)
require

$$
  \operatorname{cov}(\mathcal M)=\aleph_1<\mathfrak b
  \quad\text{and an uncountable strong measure zero set }S\subseteq 2^\omega.
$$

Take $|S|=\aleph_1$ by passing to a subset. Six assignments also require
$\mathfrak s>\aleph_1$, and four require an uncountable $Q$-set.

The first restriction concerns what one can obtain from points of $S$ by a
closed relation. The second explains why even a forcing that captures $S$ and
adds both a dominating real and an unsplit real can fail to give cell 2.
Neither rules out an assignment.

## Countable sections

Write $K_x=\{y:(x,y)\in K\}$. For a closed relation $K\subseteq 2^\omega\times 2^\omega$ put

$$
  T=\bigcup\{K_x:x\in S,\ K_x\text{ countable}\}.
$$

Then **$T$ has strong measure zero**, even if some other sections of $K$ are
perfect. Moreover **$T$ meets every $Q$-set in a countable set**.

For example, suppose we index an uncountable $Q$-set $Q$ by distinct points
of $S$. There cannot be a sequence of closed relations which recovers each
$q\in Q$ among countably many candidates from its index. In the other direction,
if a continuous map on a compact domain sends points of $Q$ into $S$, only
countably many of those points can have countable fibres in the domain. Apply
the result to the transposed graph.

Here are the arguments, formalised in
[`RothbergerQSet.lean`](../../lean/TopologyByExample/Theorems/RothbergerQSet.lean).

1. Every subset $A$ of $S$ is Rothberger. Given a sequence of open covers of
   $A$, let $l_x(n)$ be a prefix length at which the cylinder about $x$ in $A$
   refines the $n$th cover. Choose a common eventual upper bound $d$ for these
   functions. Strong measure zero gives one cylinder of length $d(n)$ for
   each $n$, hitting each point infinitely often. Choose a cover member
   containing the trace of that cylinder whenever possible. For each $x$,
   every sufficiently late hit works.
2. Restrict to $A=\{x\in S:K_x\text{ countable}\}$. For continuous
   $f_n:2^\omega\to\omega$ there is $g\in\omega^\omega$ matching
   $f_n(y)$ infinitely often for each $y\in T$. To get one match, partition
   $\omega$ into infinite blocks $B_i$. For a choice $v\in\omega^{B_i}$,
   let $U_{i,v}$ consist of the $x\in A$ such that every $y\in K_x$
   matches $v$ somewhere in $B_i$. Its relative complement is closed by
   compactness of the second factor. For fixed $i$ these sets cover $A$,
   since one can assign distinct positions to the members of $K_x$.
   Rothberger selection gives one $v$ per block. Repeat on disjoint infinite
   sets of coordinates to obtain infinitely many matches. Applying this to
   codes of prefixes of any prescribed lengths gives strong measure zero of
   $T$ (`IsStrongMeasureZero.countable_sections`).
3. On a $Q$-set of size less than $\mathfrak b$, arbitrary functions
   $a_n:Q\to\omega$ admit continuous readings $f_n:2^\omega\to\omega$
   with $f_n(y)=a_n(y)$ eventually for each $y\in Q$. For fixed $n$, list
   the closed pieces representing all fibres of $a_n$, labelled by the
   value on the trace. Read the label of the first piece meeting a given
   prefix cylinder, using a default if none meets it. As the prefix grows,
   this stabilizes at the right value. Bound the required lengths eventually
   over all points, as in step 1.
4. If $T$ met a $Q$-set in uncountably many points, take $\aleph_1$ of them.
   They still form a $Q$-set. By the
   [matching characterization of the covering number](../../lean/TopologyByExample/Axioms/MeagreCovering.lean),
   assign to those points functions $n\mapsto a_n(y)$ with no single $g$
   matching each of them even once. Steps 2 and 3 contradict this
   (`IsStrongMeasureZero.countable_qset_trace`).

The same argument applies to limits of continuous maps $u_j:2^\omega\to 2^\omega$
at points of $T$. If $\aleph_1$ distinct limits in $Q$ occurred, choose a
witness $y\in T$ for each. For each $n$, the reading $f_n(u_j(y))$ stabilizes
as $j$ grows. One eventual bound $j(n)$ on the stabilization times lets us use
$f_n\circ u_{j(n)}$ in step 2. In fact the bound on the number of such limits
is strictly below $\operatorname{cov}(\mathcal M)$ whenever
$\operatorname{cov}(\mathcal M)<\mathfrak b$, for countable sections over
any Rothberger space (`IsQSubset.lt_covering_of_section_limits`).

In **cell 2**, given any sequence $u_j$ as above, take an infinite set
unsplit by the $\aleph_1$ bit tests $\{j:u_j(x)(k)=1\}$ for $x\in S$,
$k\in\omega$. The corresponding subsequence converges at every point of
$S$. By applying the limit argument to the diagonal, only countably many of
these limits belong to $Q$ (`IsStrongMeasureZero.subsequence_avoids_qset`).

### Analytic relations and finite tuples

This extension and the forcing arguments below are informal. If $K$ is
analytic, write it as the projection of a closed set with a witness in
$\omega^\omega$. For every pair in the countable sections over $S$ choose
one witness. There are at most $\aleph_1$ witnesses. An eventual bound
puts them in a countable union of compact boxes, by allowing all possible
finite initial segments. Restriction to each box projects to a closed
subrelation of $K$. At each relevant $x$ its section is still countable,
so the conclusions follow by countable unions. In particular, for any
fixed real parameter, all reals obtained from members of $S$ by Borel maps
in a fixed countable list form a strong measure zero set and meet every
$Q$-set countably.

We can even use finite tuples from $S$ as parameters. To see this, let
$A,B$ be strong measure zero sets of size at most $\aleph_1$ and prescribe
lengths $l_n$ for both coordinates of a guess of $A\times B$. Choose
strings of these lengths guessing each $b\in B$ infinitely often.
Eventually bound the next-hit functions of the $b$ by a single strict
bound $d$ above the identity. Iterating $d$ from zero gives successive
finite blocks in almost all of which each fixed $b$ is hit. For each
block choose one string of the maximum length in it, guessing every
$a\in A$ in infinitely many blocks. Use its restriction as the first
coordinate throughout the block. This guesses every pair infinitely
often. Interleaving bits and inducting proves the assertion for all
finite powers.

In particular in cell 2, given countably many sequences of Borel maps
from finite powers of Cantor space to Cantor space, there is a single
subsequence along which each sequence converges on all the corresponding
tuples from $S$. Use all the bit tests at once. The graph of the limit
on the set of convergence is Borel, so only countably many points of
any given $Q$-set occur among all these limits.

## An eventually different family in all eight assignments

The following result is formalised as `exists_uniformly_avoiding_words` in
[`StrongMeasureZeroAvoidance.lean`](../../lean/TopologyByExample/Theorems/StrongMeasureZeroAvoidance.lean).

Fix any list widths $h(n)$, however fast they grow. There are finite
alphabets and pairwise eventually different words $(w_\xi)_{\xi<\omega_1}$
in their product with the following property. Let $A$ be **any** strong
measure zero set in Cantor space. Suppose that at each $n$ we use a fixed
number $l_n$ of initial bits of $x$ to choose a list $L_n(x)$ of $h(n)$ numbers.
Then **all but countably many** $w_\xi$ eventually avoid the lists of
**every** $x\in A$. The exceptional indices may depend on $A$ and the
rule for choosing lists. The last hit can depend on both $\xi$ and $x$.
In particular, we can take $A$ to be the union of countable sections
in the first part of this note.

First consider lists independent of $x$. Take functions $z_\beta$ for
$\beta<\omega_1$ such that no function matches each of them even once.
For each $\xi$ assign distinct natural numbers $i$ to the ordinals
$\beta\le\xi$. Let $w_\xi(n)$ code a table with rows $i\le n$ and
columns $k<h(n)$. In row $i$ assigned to $\beta$ put

$$
   z_\beta(\langle n,i,k\rangle)
$$

in column $k$, using a fixed injective coding of triples. Fill unused
rows with zeroes. Include also the first $n$ bits of a distinct real
for each $\xi$, to ensure pairwise eventual difference. Bound the codes
eventually using $\mathfrak b$ and replace excessive values by zero.
This gives finite alphabets and changes each word only finitely often.

Suppose a single sequence of lists hits uncountably many words infinitely
often. Define a function at $\langle n,i,k\rangle$ by reading entry
$(i,k)$ from the $k$th code on list $n$, defaulting to zero for invalid
inputs. For any $\beta$ choose a word hit infinitely often with
$\xi\ge\beta$. At a late enough hit the row for $\beta$ is present and
the code is unchanged. Hence this function matches $z_\beta$, a contradiction.

Finally suppose uncountably many words are hit infinitely often, each
by the lists of some $x_\xi\in A$. Bound the functions giving the next
hit after each index by a common strict eventual bound above the identity.
Iterate that bound from zero to form finite intervals. For each $\xi$,
almost every interval contains a hit. Choose one prefix per interval,
long enough to determine all its lists, guessing each $x_\xi$ infinitely
often by strong measure zero. Reading the lists from these guesses
gives a single sequence hitting each of those words infinitely often,
which we just ruled out.

## A forcing that captures a set and adds a Cohen real

A natural way to try to get cell 2 is to put finite lists of guesses on
the edges of a tree which adds a dominating real. Here is a version that
can also add a set unsplit by every old subset of $\omega$. It fails for
a specific reason. **A finite list with even one freely prescribable long
entry can encode a Cohen real, even when we cannot prescribe the position
of that entry or control the other entries.**

Let $U\subseteq 2^\omega$ be uncountable and captured along every function.
Thus for any lengths $l_k$ and widths $r_k\to\infty$ with $r_k\ge1$, there
are lists of at most $r_k$ strings of length $l_k$ containing the prefix of
each fixed $u\in U$ eventually. Width $k$ suffices for this definition,
by grouping the indices into finite intervals on which the minimum width
is at least the interval number and taking maximum lengths.

Such a $U$ exists under CH. Enumerate the sequences of lengths in
$\omega_1$ steps. At each step construct a countable family of nonempty
perfect sets and pick a fresh point in their union. Make this union a
subset of every earlier union and arrange that each nonempty relatively
open part of each earlier perfect set contains a member of the new
family. It suffices to handle basic open parts. Inside each such part
we can first find a perfect set contained in all earlier unions. At a
successor step use the preceding family. At a limit take a sequence of
stages cofinal in the limit above the given part's stage. Inside the
part choose a member of the first family, then inside two disjoint
small open parts of it choose members of the next family, and continue
with diameters tending to zero. The branches give the desired perfect
set. Start the construction with Cantor space.

Thin these countably many candidate sets so that their union and the
previously chosen points are captured along the current lengths $l_k$.
In each candidate retain a perfect subset with at most $2^j$ prefixes
of length $l_k$ for $k<4^{j+1}$. This is done by delaying the next
split in each of the $2^j$ current pieces past all those lengths.
For $4^j\le k<4^{j+1}$ list the prefixes from the first $j$ thinned
sets and the first $j$ previous points. Eventually $j(2^j+1)\le k$.
Each point picked at any stage is therefore captured along this sequence.
The set of all picked points works.

### The conditions

Partition $\omega$ into finite blocks $B_k$ of sizes tending to infinity.
Fix a free ultrafilter $\mathcal F$ on the block indices. Conditions are
trees of finite sequences of naturals with a stem, splitting infinitely
at every node at or above the stem. Each edge $t\to t^\frown i$ there has
a clopen label $O_{t,i}\subseteq 2^\omega$. Strengthening prunes the tree,
possibly extending the stem, and shrinks labels. Discard labels below the
new stem.

At $t$ the norm is the largest $m\le |t|$ such that for some integers
$a_k\to\infty$, for each tuple $z\in U^m$,

$$
  \{k:\text{at least }a_k\text{ successors in }B_k
       \text{ have labels containing every entry of }z\}\in\mathcal F.
$$

Use zero if no positive $m$ works. Require norms to tend to infinity
along each branch. The full tree with all labels full is a condition.

* At a node of norm $m\ge2$, any partition of the successors in two has
  a part retaining norm at least $\lfloor m/2\rfloor$. Otherwise concatenate
  two witnessing tuples for the threshold $\lfloor a_k/2\rfloor$ and
  intersect their two large sets of failures. At lower norms keep any
  infinite part.
* One can move the stem so that every subsequent norm is at least a
  prescribed constant. Otherwise every node extends to another violating
  this bound, giving a bad branch. Deleting finitely many successors at
  each node does not change positive norms. This forces the branch to
  dominate every old function. Likewise restricting to blocks from any
  member of $\mathcal F$ costs no positive norm, so the block indices can
  be made eventually strictly increasing and their range is unsplit by old sets.
* For a fixed $u\in U$, keeping only edges whose labels contain $u$ costs
  at most one unit of norm, by adjoining $u$ to each tuple. Start where
  all norms are at least two.

### Refining the labels

At a node of norm at least $m\ge1$, prescribe a length $l_i$ for each
successor. We can shrink each label to lie inside a union of at most $m$
cylinders of length $l_i$ while retaining norm at least $m$. Record those
cylinders as its list. In block $k$ take a
common length above all $l_i$ there and all lengths determining the old
labels. Take captures of $U$ at these common lengths of widths $r_k$
tending to infinity so slowly that $r_k^m=o(a_k)$. Each tuple of captured
strings jointly contained in at least $a_k$ labels gets
$\lfloor a_k/(1+r_k^m)\rfloor$ of these labels, with disjoint allocations
to different tuples. Greedy assignment works since there are at most
$r_k^m$ tuples. Intersect each assigned label with the union of the
prescribed shorter cylinders and empty the other labels. Every fixed
tuple of points is captured eventually, so the smaller threshold works.

### Properness and capture

Suppose all norms above and at the stem are at least $8n$, where $n\ge1$.
Given a dense open set $D$, give rank zero to a node if its cone has a
strengthening in $D$ with the same stem and all subsequent norms at least
$8(n+1)$, including at that stem. Give a node a rank once the successors
of smaller rank retain at least half its norm rounded down. If a node
never gets a rank, keeping unranked successors recursively gives a
condition by the two-colour argument. Extend into $D$ and move the stem
to where all norms are at least $8(n+1)$. This contradicts the absence
of a rank there.

Thus we can prune to a front of rank-zero nodes, following strictly
decreasing ranks. Start separately at each child of the stem so this
front is strictly later. Thin once more at nodes before the front so
that either all their successors are on the front or none are. Graft
the witnesses at the remaining front nodes. Norms before the front are
still at least $2n$.

Repeat this procedure for $n=1,2,\ldots$ above each successive front,
freezing the edges up to it. The intersection is a condition since every
branch meets every front and the lower bounds on the intervening norms
tend to infinity. For a countable elementary submodel, take its dense
open sets in turn, performing each finite stage inside it. All witnesses
on each front belong to the submodel and are predense below the fusion,
since any stronger tree can have its stem extended past that front.
This proves properness.

For a name for a function $h$, take the $n$th dense set to decide $h(n)$.
At the last parents before the front, refine the labels with $m=n$ and
lengths the decided values on their respective children. Record the
lists of strings on these edges. They are read from the branch using
this fixed fusion tree. For each $u$, the third observation above forces
all sufficiently late selected edges to carry $u$ in their frozen labels.
Thus the lists capture $U$ along $h$.

### Why this fails for the covering number

Below any condition first move to positive norms. At every node $t$ use
the refinement with its original norm $m$ and length $k$ on block $B_k$.
Fix this tree and all its lists. Even if they are later shrunk, read the
original lists from the generic branch.

Let $P$ be the condensation points of $U$. The complement of $P$ meets
$U$ countably by second countability. Thus $P$ is a nonempty perfect
compactum with $U\cap P$ dense in it. Fix a homeomorphism $P\to 2^\omega$.
A finite string determines the prefix common to the images of points of
$P$ extending it, truncated to the length of the string. Use no bits
for an empty intersection. Along the prefixes of each point of $P$ the
number of determined bits tends to infinity.

Use a prefix-free binary code for finite tables which prescribe proper
extensions of binary strings. Decode a table if its code is a prefix
of the bits determined by a string on the list. Each string thus supplies
at most one table. Starting with an empty output, at each edge do the following.

1. Among unused tables on this edge offering a reply to the current
   output, take one with a shortest reply, breaking ties in a fixed order.
2. Replace the output by that extension, discard this table and repeat
   until there are no offers. Then append a zero and move on.

To meet a dense open set $D$ of binary strings from the ground model,
move the stem to a node of positive norm. The output so far and the
original list bound $m$ at this node are fixed. Starting with the current
output length $L_0$, build a table in $m$ rounds. At round $j<m$ give
every string of length at most $L_j$ still without an entry a proper
extension in $D$. Let $L_{j+1}$ be the largest reply length so far.
Some $u\in U\cap P$ codes this table by density. Positive norm allows a
successor in an arbitrarily late block whose label contains $u$. Hence
one string of its original list supplies the table.

Until that table is used, the shortest reply rule keeps the length after
$j$ rounds at most $L_j$. Our table can therefore always reply and must
be used within $m$ rounds. The output enters $D$. This works below every
strengthening, proving that the output is Cohen over the ground model.

Only the availability of the chosen point after the running output and
list bound are known was needed here. In particular the same argument
works with an intervening unlabelled level if, below every strengthening,
after fixing both the output and the list bound we can still obtain an
arbitrarily long prefix of any requested point on the next list.
In a regular length $\omega_2$ iteration
where every family of $\aleph_1$ meagre-set codes appears at a bounded
stage, cofinally many such steps give
$\operatorname{cov}(\mathcal M)>\aleph_1$. Within this scheme one would
need to restrict the points available after fixing the list bound.

### Lists at the lengths of a fast real

The same obstruction can apply when the lengths are already fixed before
the forcing that adds the lists. Let $V\subseteq W$ and suppose $d\in W$
is strictly increasing with $d(i+1)>g(d(i))$ eventually for each
$g\in\omega^\omega\cap V$. A Laver real or the increasing enumeration
of a Mathias real over $V$ works. Suppose a forcing in $W$ adds lists of
at most $n$ strings of length $d(n)$. Assume that below each condition,
at every sufficiently large $n$, all but at most $H(n)$ of the possible
strings can individually be forced onto the list, for some $H$ in $V$
depending on the condition. Then the extension contains a Cohen real
over $V$.

Read just the lists at $n=2^j$, starting at $n=8$. Use the shortest reply
rule above with the strings themselves as codes, ignoring replies of
length at least $d(n)$. Including the final zero, the output has length
at most $d(n)$ after this stage. Fix a dense open $D$ in $V$ and a
condition. The output before stage $n$ has length at most $d(n/2)$.
Build the table in $n$ rounds starting with this upper bound, so it
works for every possible preceding output.

To see that the table fits, choose an increasing $g$ in $V$ above the
identity bounding the lengths of replies in $D$ to all words of length
at most its argument. Eventually $d(i+1)>g^4(d(i))$, where $g^4$ denotes
four iterations. Thus the $n$ rounds need reply lengths at most
$d(3n/4)$. In $V$ fix an increasing function $b(t)$ bounding the code
lengths of all tables with input and reply lengths at most $t$. For
large $n$ we have

$$
  d(n)>b(d(3n/4))+H(n)+1
$$

by the gap property applied to $t\mapsto b(t)+H(2t)+1$ with $H$
replaced by its increasing envelope. More than $H(n)$ strings therefore
start with the desired code. Force one of them onto the list. Regardless
of the other entries and the earlier output, the resulting real meets
$D$. This proves the claim. In particular, requiring even single strings
to be freely available at all late levels of a finitely branching capture
forcing after a Mathias step is too strong for this iteration.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
