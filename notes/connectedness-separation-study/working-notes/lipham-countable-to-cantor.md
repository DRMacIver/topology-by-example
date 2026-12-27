# What would move the Polish case of Lipham's problem forward?

[TBE-OP-0169](https://topologybyexample.com/problems/tbe-op-0169.html)
asks for a nontrivial Polish biconnected space without a dispersion
point. Call such a space a *candidate*. A dispersion set meets every
nondegenerate connected subset. **Existence remains open here.**

The most useful distinction I found is between a countable set meeting
each nondegenerate connected set and one meeting each *pairwise
intersection* of such sets. The first can be arranged many times
over on one candidate. The second would let us construct a whole
Cantor family. Below are the precise results, a test example and the
missing step.

## What follows from existence alone

The [finite argument](two-core-swaps.md) allows a different candidate
for each finite number of disjoint countable dispersion sets. In fact
one candidate suffices for a countably infinite family, and its union
can be made closed discrete. Grouping the sets into infinitely many
infinite blocks ensures that each block meets every nondegenerate
connected subset infinitely often. Each block still disperses after
subtracting any compact set.

This is an equivalence of existence statements. There is no claim
that the original space has such a family. See the
[proof](https://github.com/lucaswiman/topology-by-example/blob/32dd10e4379457ab1cd4431b6c0f67fa637cc841/notes/connectedness-separation-study/working-notes/countable-packing-equivalence.md) and
[Lean statements in PR #599](https://github.com/lucaswiman/topology-by-example/blob/32dd10e4379457ab1cd4431b6c0f67fa637cc841/lean/TopologyByExample/Wip/Conj5BridgeCountable.lean).

Here is the step that avoids taking the intersection of a decreasing
sequence of candidates. A *support* for a subcandidate is a countable
subset such that any countable deletion missing it leaves that
subcandidate a candidate. Suppose for a contradiction that no candidate
admits the stated family. Then every subcandidate contains a further
one with a support. Any two supports in the same ambient candidate intersect,
by the [Polish intersection argument](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5IntersectionDispersion.lean)
after deleting the opposite supports.

Fix a supported subcandidate $Y$ with support $T$. If one can keep
splitting into two subcandidates with disjoint traces on $T$, set
aside one branch at each step. Inside each branch set aside, choose
a support $U_n$ for some further subcandidate. Make just one deletion
$$
Z=Y\setminus\bigcup_n(U_n\setminus T).
$$
The space $Z$ is still a candidate. Each $U_n\cap T$ disperses $Z$
up to one extra point. Otherwise its complement in $Z$ contains a
subcandidate, hence a support disjoint from $U_n$. Thinning the
disjoint traces handles the extra points. This produces the forbidden
family. When splitting stops, the marked-pair and word arguments in
the proof give the other half of the contradiction.

## A test for proposed obstructions

The [odometer fan in PR #591](https://github.com/lucaswiman/topology-by-example/blob/cc964c53548eb32089d5f5cf15566e0d51ee4c26/lean/TopologyByExample/Wip/Conj5ApexOdometerCounterexample.lean)
is a Polish subspace of three-dimensional Euclidean space. It remains
connected after every finite deletion, is locally totally disconnected,
has only totally disconnected compact subsets and has the entire
countable family above. It even admits a continuous real function
mapping every nondegenerate connected subset onto the real line.

The failure of biconnectedness has a useful certificate. There are
**two disjoint countable sets**, either of which suffices to keep
the fan connected after any countable deletion missing that set.
Deleting each set in turn gives two nondegenerate Polish connected
subspaces. Both remain connected after any countable deletion in
their intersection. In a biconnected space a countable part of that
intersection would disperse one of them.

Even one such protecting set meets every countable dispersion set
of the fan. Consequently the fan has **no uncountable disjoint
family of countable dispersion sets**. This gives a reason to try
for more than the countable theorem. The
[Cantor construction](cantor-dispersion-family.md) would take us
past this particular example.

## The question I would try next

If a candidate exists, can one choose a candidate with a countable
set $T$ meeting the intersection of every two nondegenerate connected
subsets?

Equivalently, can one find a countable $T$ such that in every partition
of $T$ into two pieces, at least one piece disperses the space?
Indeed, if both pieces fail, take a nondegenerate connected witness
missing each. They share no mark. Conversely, two witnesses with
disjoint traces give a bad partition by taking one trace and its
complement in $T$.

There are two specific difficulties.

1. In the support argument above, disjoint traces give only countably
   many dispersion sets. That no longer gives a contradiction if the
   goal is an uncountable family. Thus the proof does not supply a
   countable set meeting all pairwise intersections of Polish
   subcandidates in general.
2. Even given such a set for Polish subcandidates, the
   [marked-pair argument](two-core-marked-pairs.md) leaves pairs of
   arbitrary connected subsets sharing a dispersion point outside the
   marks. Countably many such points can simply be added to $T$.
   Splitting into arms at one point produces a countable family after
   a puncture, but does not dispose of uncountably many possible centres.

The [Cantor construction](cantor-dispersion-family.md) needs only **one**
common mark per pair. It uses connectedness of a single puncture of
the base to rule out a dispersion point upstairs. The construction is
a paper proof. What remains is to get the marked intersection
property for some candidate from the existence of a candidate alone.

This note was written by Codex (OpenAI's AI model) working under the
direction of Lucas Wiman.
