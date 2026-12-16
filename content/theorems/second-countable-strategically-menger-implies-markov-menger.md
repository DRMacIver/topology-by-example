---
name: Second-countable strategically Menger spaces are Markov Menger
kind: implication
hypotheses: [second-countable, strategically-menger]
conclusion: markov-menger
status: lean
lean: TopologyByExample.CoverGames.markov_of_second_strategic
cross_ids:
  pi-base: [T000167]
---
## Statement

Every [second-countable](../properties/second-countable.md)
[strategically Menger](../properties/strategically-menger.md) space is
[Markov Menger](../properties/markov-menger.md).

## Proof

Fix a winning strategy and restrict the first player to covers drawn
from a fixed countable base. At each finite history there are only
countably many possible responses, since each is a finite subset of the
base. Starting from the empty history, extend each history by one cover
for each possible response. This gives a countable tree.

At each node take the intersection of the unions of all possible
responses. These intersections cover the space, since a missed point
would allow us to follow a branch along which it is never covered.
Every open cover has a finite subfamily covering any one of the
intersections. Refine the cover by basic open sets, take the response at
the given node, and enlarge each of its members back to a member of the
original cover. Enumerating the nodes and doing this at the corresponding
innings gives a winning Markov strategy. $\blacksquare$
