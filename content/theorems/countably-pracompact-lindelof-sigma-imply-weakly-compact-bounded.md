---
name: Countably pracompact Lindelöf Σ-spaces are weakly compact-bounded
kind: implication
hypotheses: [countably-pracompact, lindelof-sigma]
conclusion: weakly-compact-bounded
status: lean
lean: TopologyByExample.CountablyPracompactSpace.weaklyCompactBounded_of_lindelofSigma
---
## Statement

Every [countably pracompact](../properties/countably-pracompact.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) is
[weakly compact-bounded](../properties/weakly-compact-bounded.md).

## Proof

Given nonempty open sets $U_n$, choose $x_n\in U_n$ in a fixed dense set
witnessing countable pracompactness. Let $\mathcal N$ be a countable
network modulo a compact cover $\mathcal K$.

Thin the sequence successively for each $N\in\mathcal N$. If each open
set containing $N$ contains all but finitely many terms of the current
sequence, keep that sequence. Otherwise pass to a subsequence outside one
such open set. Both alternatives persist under further thinning. Take
a diagonal subsequence $(y_n)$, choosing its $n$th term from the $n$th
stage with strictly increasing original indices. For a finite family,
keep the last subsequence. The chosen alternative for each $N$ holds
up to finitely many initial terms.

Take a cluster point $x$ of $(y_n)$ and a member $K$ of $\mathcal K$
containing $x$. For any open $V\supseteq K$ take $N\in\mathcal N$ with
$K\subseteq N\subseteq V$. The second alternative for $N$ is impossible,
since $x\in N$. Thus $V$ contains all but finitely many $y_n$.

It follows that $K\cup\{y_n:n\in\mathbb N\}$ is compact. Finitely many
members of any open cover cover $K$, and their union misses at most
finitely many $y_n$. This compact set meets $U_n$ for infinitely many
indices. $\blacksquare$
