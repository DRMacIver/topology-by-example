---
name: 'A graph inside an open set of tests'
order: 3
status: lean
lean: TopologyByExample.BranchBox.closed_graph
when: [cantor]
---
## Statement

Follow the [tree](tree.md) according to a branch $y$, marking
the word at each visited level and placing an impossible word
at every other level. Let the letter in position $n$ have level
$n$, this word and datum $y(n)$. The resulting set of points,
as $y$ varies, is closed in $X_A$.

## Proof

Read the data of an arbitrary point as a sequence $y$.
Each coordinate projection to the alphabet is continuous.
The prescribed letter at $n$ depends only on the first $n+1$
entries of $y$, since visited levels increase strictly.
Therefore any failure of a letter to be the prescribed one
persists in an open neighbourhood.

The graph lies in the set where a single test succeeds in
infinitely many positions, by the common name along a path.
This latter set is open since a neighbourhood using just
that test preserves its exact set of successful positions.
$\blacksquare$
