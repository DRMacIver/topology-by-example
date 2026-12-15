---
name: Markov Rothberger spaces are $\omega$-Rothberger
kind: implication
hypotheses: [markov-rothberger]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.CoverGames.omega_of_markovRothberger
---
## Statement

Every Markov Rothberger space is $\omega$-Rothberger.

## Proof

The empty space has no $\omega$-cover. Otherwise take a sequence of
[point targets](markov-rothberger-point-targets.md) $a_n$.
Enumerate the finite subsets of $\mathbb N$ as $F_0,F_1,\ldots$.
From the $n$th $\omega$-cover choose a member containing every $a_i$
with $i\in F_n$. For any finite set of points, choose for each point
an index $i$ such that every neighbourhood of $a_i$ contains that point.
The resulting set of indices occurs as some $F_n$, so the $n$th choice
contains the entire finite set. $\blacksquare$
