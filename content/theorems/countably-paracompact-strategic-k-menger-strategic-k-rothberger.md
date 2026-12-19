---
name: 'Single choices in the $k$-cover game on countably paracompact spaces'
kind: implication
hypotheses: [countably-paracompact, strategically-k-menger]
conclusion: strategically-k-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategicKRothberger_of_countablyParacompact
lean_proof: "@TopologyByExample.CoverGames.strategicKRothberger_of_countablyParacompact X t h1 h2"
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md)
space is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

The space $X$ is [$k$-Menger](strategically-k-menger-implies-k-menger.md),
hence [$k$-Lindelöf](k-menger-implies-k-lindelof.md) and therefore
[Lindelöf](k-lindelof-implies-lindelof.md). Thus it is
[paracompact](lindelof-countably-paracompact-implies-paracompact.md).

By the [criterion for single choices](k-cover-strategy-finite-closures.md)
it suffices to show that a closed set $S$ is compact if every open
cover of $X$ has a finite subfamily whose union has closure containing
$S$. Given a cover of $S$ by open subsets of $X$, adjoin
$X\setminus S$ and take a locally finite open refinement $\mathcal V$
covering $X$. The open sets meeting only finitely many members of
$\mathcal V$ cover $X$. Choose finitely many whose union $W$ has
closure containing $S$. Each member of $\mathcal V$ meeting $S$
meets $W$ by openness. There are only finitely many such members,
and each lies in some member of the original cover. $\blacksquare$
