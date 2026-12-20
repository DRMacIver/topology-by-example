A point $x$ in an open set $U$ has a compact neighbourhood inside $U$
whenever the space is locally compact. Core-compactness asks for a
weaker form of control. There should be an open neighbourhood $V$ of
$x$ such that every open cover of $U$ has a finite subfamily covering
$V$. A natural extra condition is coherence, meaning that intersections
of two compact saturated sets are compact.

In a countable coherent core-compact $T_0$ space, one way to get back to local
compactness is to require that each nonempty directed set in the specialisation
order have a supremum in its closure. How close can a counterexample
come to this order condition? In the space constructed here, every
nonempty bounded directed set has a greatest element and any two points have a
join depending continuously on the pair. The space is countable and
second countable. Even so, one point has no compact neighbourhood.

### Why use finite sets?

The points are nonempty finite subsets of another space $X$. An open
condition asks a set to meet a prescribed open subset of $X$. Such
conditions generate the lower Vietoris topology. They make union
continuous, so compact saturated families have compact intersection.
Indeed their intersection is precisely the image of their product
under union. The paper also proves that the finite lower hyperspace is
core-compact exactly when $X$ is, and describes every irreducible closed
family in terms of a single closed subset of $X$.

The hard part is excluding compact neighbourhoods. A family surrounding
a singleton might contain large finite sets without containing any of
their individual singletons. To take this into account, we record the
answers to questions about extensions of finite sets.

### One binary path for an entire family

Points of $X$ are labelled binary words with rational heights.
A path specifies which words to keep permanently. At each depth,
the construction reads answers about the current finite set and adds
one batch of words. The test asks whether, by adding words above a
given height supported inside a given cylinder, the permanent set can
be made to contain a member of a proposed compact neighbourhood.

The path stores answers for every possible finite set and every finite
prefix. This makes the recursion well defined. Negative answers let us
add permanent words safely. Persistent positive answers produce open
sets which together hit every member of the neighbourhood. No finite
subfamily suffices. A countable base is enough for the whole construction.

The example answers TBE-OP-6138 and, with disjoint sums, TBE-OP-6134
and TBE-OP-6088. Two point adjunctions give further control. Among
second countable coherent core-compact $T_0$ spaces failing local compactness,
countability, $T_D$, compactness and the Baire property can all be
prescribed independently.
