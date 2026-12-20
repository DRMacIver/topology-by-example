# Compact covers on fans

## Compact pieces with countably many exceptions

Suppose $P$ and the $K_i$ for $i\in I$ are compact subsets of $X$.
Assume that each compact subset lies in $P$ together with finitely
many $K_i$, and that every open set containing $P$ includes all but
countably many $K_i$ in full. Then the second player can win the
strategic $k$-Rothberger game.

Assign the first turn the empty finite set of indices. At a turn
labelled $F$, choose a member containing $P$ and all $K_i$ with
$i\in F$. List the countably many exceptional indices for that
choice. For each such index $i$ assign a future turn the label
$F\cup\{i\}$. This scheduling uses only the history. One can use
$1+\langle n,m\rangle$ for the $m$th exception of round $n$, where
the pairing function satisfies $\langle n,m\rangle\ge n$. Unused
positions can repeat the old label or add arbitrary further indices.

For any finite target $T$ choose a turn whose label $F$ minimises
$|T\setminus F|$. If any $K_i$ for $i\in T$ is missing from the
choice then $i\notin F$ and a future label adds $i$, a contradiction.
Thus that single choice covers $P$ and all the target pieces.

## Cross fan

The [cross fan](../../content/spaces/cross-fan/index.md) refutes the
implication from compact coherence and $k$-Mengerness to hemicompactness.
It is even Fréchet–Urysohn with KC square, so satisfies the compact
Hausdorff subspace tests, and is strategically $k$-Rothberger.

Take $P=\{p,q\}$ and the compact pieces to be rows with their common
limit $p$ and columns with their common limit $q$. A compact set
lies in $P$ together with finitely many rows and columns. Otherwise
one can greedily select points on pairwise different rows and
pairwise different columns, obtaining an infinite closed discrete
subset. A neighbourhood of $P$ misses only finitely many points
of each row, hence only countably many points in all. Consequently
the criterion above applies.

No countable family of compact sets is cofinal. Choose a column
outside the countable union of their finite lists of columns. Each
of these compact sets contains only finitely many points of the
chosen column, so none contains that whole compact piece.

## Other fans

The [binary branch pair](../../content/spaces/branch-pair/index.md)
fails even $k$-Lindelöfness. Each branch together with its assigned
limit is compact. Every compact trace on the tree lies in finitely
many branches. Otherwise, from a node whose descendants in the trace
cannot be covered by finitely many branches, pass to a child retaining
this property. Infinitely often there is a point in the trace on the
unused side, since otherwise a single branch would suffice below
some node. These points form an infinite closed discrete antichain.
For each finite nonempty list of branches remove the antichain of
minimal words outside their union. The resulting proper opens form
a $k$-cover, and each contains precisely the listed branches in full.
No countable subfamily can handle every branch. This argument allows
arbitrary assignments to finitely many limits.

The other two examples fail $k$-Mengerness by the same
[compact bound lemma](../../content/theorems/compact-bound-eventual-k-menger.md).
In each case sets $A_n$ fall eventually in every neighbourhood of
the apex, but no $A_n$ lies in a compact set.

* In the [Golomb fan](../../content/spaces/golomb-fan/index.md) take
  $A_n=C_{0n}$. Each square has closure missing the apex since the
  other open squares are disjoint from it. If a compact set contained
  this square, its intersection with the closure of the square
  would be a compact Hausdorff subspace of the countable Golomb
  plane containing a nonempty crowded open subspace. That open
  subspace would be Baire by local compactness, which is impossible.
* In the [thick sequential fan](../../content/spaces/thick-sequential-fan/index.md)
  let $A_n$ consist of all isolated points in rows numbered at least
  $n$. A compact superset would be closed by Hausdorffness, so would
  include the limits of all these rows. Choosing one such limit from
  each spine gives an infinite closed discrete subset. The
  [thick ultrafilter fan](../../content/spaces/thick-ultrafilter-fan/index.md)
  has the same obstruction. Instead take an infinite subset of the
  remaining row indices outside the ultrafilter, by partitioning
  them into two infinite sets.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
