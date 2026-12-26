# Sequences and compact covers

## The question

Take the following twenty properties of arbitrary spaces, in order.

| Letters | Properties |
|---|---|
| ABC | $\alpha_2$, $\alpha_3$, $\alpha_4$ |
| DEFG | Markov $k$-Rothberger, strategically $k$-Menger, strategically $k$-Rothberger, hemicompact |
| HIJ | cardinality $\le 2^{\mathfrak c}$, cardinality $\le\mathfrak c$, density $\le\mathfrak c$ |
| KLMN | dimension at most one, finite-dimensional, countable-dimensional, weakly infinite-dimensional |
| OPQ | F-space, F-space in the zero-set sense, cozero complemented |
| RST | locally connected, open components, Baire |

At `5d1f1d076` the projection has 21,120 candidates. The witness
index supplies 398 unconditionally and twelve more only under extra
hypotheses. This leaves 20,710 without examples and a gap of 20,722
between the unconditional bounds.

A compact set has to be caught in a *single* member of a $k$-cover.
How much of the resulting game can be played by handling finite sets
of points? How far can the three convergence conditions vary in such
examples? An F-space makes compact test sets particularly restrictive
for real-valued functions. This brings in the size bounds, and normality
connects separation by functions to covering dimension.

## First pass

As in the covers and domains study, work first with the inclusion-minimal
ways to fail a given property. The initial projection has 24 such
patterns after duplicates are removed. Fifteen already have examples.
Group the remaining nine by the obstruction to using an ordinary sum.
Recompute the minimal patterns as implications are proved.

1. **Failure of A, or A and B.** Try adjoining a closed point, then
   an open point, to each of the tree of increasing words and the
   labelled almost-disjoint space. The two extensions should retain the
   exact convergence threshold while making the space compact and
   forcing the real functions to be constant.
2. **Failure of I and J.** The open extension of a discrete space of
   size $2^{\mathfrak c}$ has large density even though the extra point
   makes it compact.
3. **Failure of D and G, with either answer to F.** Try finite words on
   an uncountable alphabet. The desired games require a strategy that
   cannot be reduced to a countable exhaustion by compact sets.
4. **Failure of Q with O and S.** Test compact subsets by continuous
   real functions. First seek a restriction at small cardinalities,
   then separate the cases that survive it.

## Finite words

The following construction is the plan for the third group. Let $X$
be a nonempty space in which every countable subset is closed. Take
the disjoint union of all $X^n$ for $n\ge 0$. An open set has open
trace on each power. Whenever it contains a word it must contain all
strictly shorter words formed from that word's letters, with repetitions
allowed. One can still prescribe any open trace in a single power
by taking everything below it and nothing above.

The empty word is an isolated dense point, also in every nonempty
open subspace. This gives the Baire property and local connectedness.
Any two words have a common strict extension in the sense of the
definition, by concatenating them and one extra letter. Thus any
two nonempty closed sets meet. In fact each finite open cover must
contain the whole space. A countable decomposition of $X$ into
discrete subspaces gives one for the word space by specifying the
length and the piece of each letter.

Each compact set is finite. Given countably many words, a neighbourhood
of a word $w$ can bound the length by that of $w$ and forbid all
letters of the countable family except the letters of $w$. This
neighbourhood meets the family in only finitely many words. An infinite
compact set would have a countably infinite subset, contradicted by
a finite subcover of such neighbourhoods. This also precludes
countably infinite convergent sets. For an uncountable alphabet the
space cannot be hemicompact.

Suppose the second player can respond to open families catching all
finite sets of $X$, allowing the whole space, so that each finite
set is caught in all sufficiently late rounds. In round $m$ of the
word game consider the open sets $V$ of letters whose words of length
at most $m$ lie in a single member of the given cover. These sets
catch every finite alphabet $E$. Indeed, use a member containing the
finitely many words of those lengths on $E$. Choose open boxes in its
traces about all those words. For each letter intersect the finitely
many coordinate neighbourhoods chosen for that letter and take the
union of the intersections over the letters. This gives the required
$V$. Play the strategy on these families and respond by corresponding
members of the given cover. A finite set of words has bounded length
and finite alphabet, so is eventually caught. For a one-member game
fill in an empty response arbitrarily.

Conversely, turn an open family catching all finite alphabets into
one on words by taking all lengths. A selection catching all finite
sets of words catches every finite alphabet via the words of length
one. Thus even a predetermined sequence of such families witnessing
failure of the one-member principle transfers.

## Compact tests and remainders

The compact test on a small F-space is the following. If a real
function has infinite image on a compact set, some fibre fails to be
relatively open. The existing cozero-set test then gives a subset
mapping onto $\beta\mathbb N$ and hence at least $2^{\mathfrak c}$
points. Investigate extending this to the sets which the second
player can guarantee after any given finite history in the Menger
game. A countable real image is constant on components. With open
components all cozero sets are therefore closed. In a normal space,
cutting a separating function at an omitted value separates disjoint
closed sets by a clopen set.

For the large examples use the remainder of $[0,\infty)\times I^n$,
where $I=[0,1]$. This should be a compact connected F-space. Any
finite open cover of the remainder lifts to a cover of a tail.
If an open shrinking there had order at most $n$, shrink once more
and use closures to retain the order on a whole tail. Slices of
that tail contain $n$-cubes. Apply this to a cover pulled back from
the cube to obtain the lower dimensional bound. The upper bound
comes from the dimension of the cylinder and preservation of
covering dimension under Stone–Čech compactification.

To control countable dimension, write the cylinder as a finite
union of zero-dimensional subspaces. For each such piece take the
points of the compactification missing the closure of every closed
subset of the cylinder disjoint from the piece. The resulting sets
cover by the finite-intersection theorem for closures. Clopen cuts
on the original pieces separate the two sides of a neighbourhood
on the corresponding sets. This supplies the desired decomposition
of the remainder.

## Two projections with nineteen questions in common

The cardinality bound at the continuum interacts with dimension in a
way the bound at $2^{\mathfrak c}$ does not. A strategy in the
$k$-Menger game gives a Menger strategy. If the space is an F-space
of cardinality at most $\mathfrak c$, all real images are then
countable. This forces strong zero-dimensionality and rules out 528
of the original candidates. The remaining upper bound is 20,592.
Finite sums of 27 spaces and the one-point space give 20,464
unconditional examples. The 128 outstanding cases are impossible
if $2^{\aleph_1} > \mathfrak c$. The two extra implications in the
second appendix of the guide exclude precisely those cases. The question when $2^{\aleph_1} = \mathfrak c$ deserves
separate investigation.

For the other projection replace the bound at the continuum by
strong zero-dimensionality. Order the columns as in the study,
with density and the Baire property at I and J and strong
zero-dimensionality at T. At the same starting commit the index
supplied 371 unconditional examples and six additional conditional
examples among 20,736 candidates. The unconditional gap was 20,365.

Sixteen implications leave exactly $128$ admissible answers to A–J
and $162$ to K–T. Every pairing occurs. The one-point space and 26
other spaces suffice. Starting with individual examples and adjoining
one summand at a time, the numbers first reached with one through
nine summands are $27,252,1241,3472,5763,5704,3239,939,99$.
These are shortest lengths for this list of summands. The full
study gives a checked recipe for each of the $20{,}736$ possibilities,
leaving $1{,}027{,}840$ impossible assignments.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
