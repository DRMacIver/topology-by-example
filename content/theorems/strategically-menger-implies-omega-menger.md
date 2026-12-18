---
name: Strategically Menger spaces are ω-Menger
kind: implication
hypotheses: [strategically-menger]
conclusion: omega-menger
status: lean
lean: TopologyByExample.CoverGames.omegaMenger_of_strategic
cross_ids:
  pi-base: [T000353]
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md) space is
[$\omega$-Menger](../properties/omega-menger.md).

## Proof

In fact we can make the finite selections from successive $\omega$-covers
without seeing future covers. If there are no $\omega$-covers there is
nothing to prove, so suppose one exists. In particular the space is nonempty.

For each $n$ we construct a procedure for covering all $n$-tuples, meaning
that some selected member must contain all entries of each tuple. A procedure
starts with one task. When given an $\omega$-cover, a task makes a finite
selection and requests countably many further tasks, possibly with
repetitions. We require success whenever every requested task eventually
receives a cover. For $n=0$ simply choose any member and repeat.

Suppose the procedure for $n$ is available. For each of its tasks $P$ we
run a fresh copy of the winning Menger strategy. At each move of this copy,
given an $\omega$-cover $\mathcal U$, consider for every $x$ the subfamily
of members containing $x$. This is an $\omega$-cover, so we can simulate
$P$ on it. Intersect its finitely many choices to obtain an open
neighbourhood $J_x$ of $x$, taking the empty intersection to be the whole
space. Offer the cover by the $J_x$ to the Menger strategy. For each
selected neighbourhood take one representing $x$, play all the choices of
its simulation, and request fresh copies for all the successor tasks of
that simulation. Also request the next move of the current copy.

Fix a point $y$. Each copy eventually selects a neighbourhood containing
$y$. Retain that simulation and follow all its successors, making the same
choice in each fresh copy. Starting with the initial task for $n$, this
gives a complete execution of the procedure for $n$ using only sets
containing $y$. Thus every $n$-tuple is covered together with $y$, proving
the induction step.

Run the procedures for all $n$ on disjoint infinite subsequences of turns.
Within each subsequence use turn zero for the initial task and turn
$1+\langle i,j\rangle$ for request $j$ of turn $i$, using a bijective
pairing of natural numbers with $\langle i,j\rangle\ge i$. This serves
every request after it is made. Every finite set is covered in a single
chosen member by the procedure for its size. $\blacksquare$
