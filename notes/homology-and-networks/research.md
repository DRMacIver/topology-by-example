# Homology, open components and networks

## Survey

At `da6e1cd6f`, project the theory with
`topology_by_example.rows.open_engine().project` onto the properties of
[the study](../../content/slices/homology-and-networks.md), in order.
There are 9,408 candidates. Only 197 have complete unconditional
witnesses among the named spaces and selected constructions. Of the
others, seven have only conditional examples and 9,204 have no example
in that pool. There are no ambient assumptions.

The first scan used the eight algebraic questions and eight countability
conditions, giving 135 of 3,610 at `bc1c08a36` and 142 at `da6e1cd6f`.
The seven additional examples came from
the [local homotopy classification](../local-homotopy-study/research.md).
The degree-zero group suggests including openness of components. On the
countability side, global and local π-bases differ even among hereditarily
Lindelöf and hereditarily separable spaces. Add these four properties.

## The missing example

The finite-sum method gives 25 maximal sets obtained by retaining as
many positive properties as possible while omitting a specified one.
There is an example for each of the fourteen maxima among the first
nine properties, with every other property true. For the last eleven
properties, ten of the eleven maxima have examples passing all nine of
the first tests. To fill the last gap we have to lose countable
π-character and hence countable π-weight while keeping everything else.
An open extension will take care of the algebraic properties.

### Character group

Take the group of finite sums of coordinate projections on the Cantor
group, with pointwise convergence. On any finite set of tests two
different projections agree by pigeonhole, so their difference is an
undetected nonzero element. The group is countable and has no isolated
points. In a pointwise convergent sequence, the closed sets of tests
on which the sequence agrees with its limit from term $n$ on cover the
compact domain. By Baire one has nonempty interior. Finitely many
translates of this interior cover the domain. Eventual agreement on
the finitely many translating elements forces eventual agreement
everywhere by cancellation. This proof works for continuous
homomorphisms from an arbitrary compact topological group into a discrete
group. Thus the group is sequentially discrete. It cannot have countable
π-character since in a topological group that would imply first
countability. Its compact sets are finite, so its singletons give a
countable $k$-network.

### Fan tightness and sums

Suppose a character is in the pointwise closure of each of the sets
$A_n$. For each $n$, the regions of agreement of the character with
members of $A_n$ on tuples of length $n$ form an open cover of a
compact power. Take a finite subcover. The union of the finite
selections meets every neighbourhood of the character. Single
selections fail if $A_n$ consists of all differences of two distinct
coordinate projections from the $n$th of disjoint infinite blocks.
One test can distinguish the two chosen coordinates in every block.

The old space is open in its open extension. At the extra point even a
single selection from each set suffices. Thus the open extension retains
both fan tightness answers. The last sum rule needed for the enlarged
list is countable π-weight, proved by restricting a π-base to each open
summand and, conversely, taking the union of the π-bases.

## Completion

Take coordinatewise intersections in breadth-first order, starting with
the all-positive profile. Close the two families separately. Their 147
and 64 results pair freely. The resulting 9,408 patterns agree with the
full projection and every sign checks under the transfer rules. The
chosen constructions have at most eight summands from these 25 examples. Twenty-four use eight.
The one-point space takes care of the all-positive case. This excludes
1,039,168 assignments out of the 1,048,576 possible strings.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
