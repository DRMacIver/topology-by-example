---
name: Strategically Menger spaces are $\omega$-Menger
kind: implication
hypotheses: [strategically-menger]
conclusion: omega-menger
status: lean
lean: TopologyByExample.CoverGames.Wins.omegaSelection
references:
  - {source: caruvana-clontz-holshouser-2024-selection, locator: "Theorem 4.5(1), p. 528"}
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md)
space is [$\omega$-Menger](../properties/omega-menger.md).

## Proof

Fix a winning strategy for the ordinary Menger game. We may assume the
space is nonempty, since the empty space admits no $\omega$-cover.
During the proof we allow the whole space as a member of an $\omega$-cover.

We prove by induction on $n$ that from each cover of a sequence of
$\omega$-covers we can select finitely many members so that every set of
at most $n$ points lies in a single selected member. For $n=0$ take one
member of each cover.

For the induction step partition the sequence into infinite blocks, one
for each finite string of natural numbers. The empty string starts with
an empty game history. At any string with its assigned history, replace
each cover $\mathcal U$ in its block by the following family. For each
ordinary subcover $\mathcal A\subseteq\mathcal U$, take the intersection
of the strategy's response to $\mathcal A$ after that history, interpreting
the empty intersection as the whole space. These intersections are open.
They form an $\omega$-cover, since for any finite $E$ the members of
$\mathcal U$ containing $E$ cover the space.

Apply the induction hypothesis to the replacement covers of this block.
For each selected intersection choose a subcover giving it and retain
all members of the corresponding response in the original cover.
This retains only finitely many members per cover. The possible next
moves so chosen are countable and nonempty. List them, repeating if
necessary, and assign the extended histories to the successor strings.

Given a set $E$ of at most $n$ points and one further point $x$, follow
a branch always choosing a move whose entire response consists of sets
containing $E$. The winning strategy eventually selects a member containing
$x$, and this retained member contains $E\cup\{x\}$. This proves the step.

Finally partition the original sequence into infinite subsequences, one
for each $n$, and apply the result for $n$ on the corresponding subsequence.
The selections together form an $\omega$-cover. $\blacksquare$
