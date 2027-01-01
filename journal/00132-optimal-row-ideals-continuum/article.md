A prescription for one array of converging sequences can have
consequences everywhere at its limit point. Suppose, for instance,
that you specify which collections of rows can all have a tail
contained in one converging set. If two such collections are
possible, their union must be possible. This is the start of an
ideal. There are two more ideals, for keeping infinitely many
points per row and for keeping at least one.

[The original realisation theorem](https://topologybyexample.com/journal/00122/) showed that,
when the pseudointersection number equals the continuum, one can
prescribe any three nested ideals at a single point and attain
the best possible selection properties there. Its Open Question
8.1, TBE-OP-11786, asks whether that cardinal hypothesis can
consistently fail while the optimal realisation theorem remains true.

### One extra step changes the answer

The answer is yes. Moreover, we can compare two forcible hypotheses under which
the pseudointersection number is $\aleph_1$, the continuum is
$\aleph_2$, and all ten entries of Cichoń’s diagram agree. Under the second,
the universal optimal realisation theorem holds. In the first we
cannot even prescribe the following single ideal in the first
position. Partition the row numbers into blocks of sizes
$1,2,3,\ldots$ and ask that a collection be allowed exactly when
there is a uniform bound on how many row numbers it uses per block.

This difference is visible without specifying any ideal. In the
first case, if a space can always keep tails of infinitely many
disjoint rows, it can always keep tails of all of them. In the
second, even a countable Hausdorff Fréchet–Urysohn space with just
one nonisolated point can distinguish these two requests.

### Controlling convergence

We build the family of converging sets from generators, one at
a time. Each new generator may use parts of countably many earlier
ones. Each earlier generator contributes only after a specified finite initial segment has been discarded.

The issue is whether the topology will make extra sets converge.
Given a set outside the intended family, we must find infinitely
many of its points meeting each generator only finitely often.
The key to the construction is a system of numerical bounds on the
discarded segments. Every generator has a delay after which our
choices will miss it. If a late choice threatens to enter a
generator through an earlier one, either that earlier delay is
already past or the discarded segment is long enough to remove
the point. The proof constructs the bounds before any particular
three ideals have been chosen.
