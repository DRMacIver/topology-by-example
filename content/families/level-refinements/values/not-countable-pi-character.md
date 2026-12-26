---
property: countable-pi-character
value: false
when: [unbounded-principals]
status: lean
lean: TopologyByExample.LevelRefinement.Beta.unbounded_not_countablePiCharacter
---
Pass to the [open copy](../results/distinct-copy.md) with distinct
principal heights, then to its [open remainder](../results/open-remainder.md).
A countable local $\pi$-base at a point of an open subspace restricts to
one there by keeping just the members contained in the subspace.

Suppose a free ultrafilter $p$ has a countable local $\pi$-base
$\mathcal B$ in this remainder. Inside each $B\in\mathcal B$, choose a
nonempty [ordinary open set](../results/ordinary-interior.md) and then
a basic clopen $A_B^*$ inside it. Each $A_B$ is infinite.

Choose $H\subseteq\mathbb N$ meeting each $A_B$ in infinitely many points
and missing infinitely many points of each $A_B$. To do this, enumerate
the triples $(B,n,i)$ with $B\in\mathcal B$, $n\in\mathbb N$ and
$i\in\{0,1\}$, choosing a fresh element of $A_B$ at each step. Take
for $H$ the points chosen with $i=1$. The triples form a countably
infinite set since a local $\pi$-base is nonempty.

Exactly one of $H^*$ and $(\mathbb N\setminus H)^*$ contains $p$.
By [inclusion modulo finite sets](../../../spaces/stone-cech-remainder/results/clopen-inclusion.md),
neither contains any $A_B^*$, hence neither contains a member of
$\mathcal B$. This contradicts the local $\pi$-base property. $\blacksquare$
