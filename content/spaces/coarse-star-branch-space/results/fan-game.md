---
name: Finite selections in the fan game
order: 5
status: lean
lean: TopologyByExample.Alpha.TransversalStars.Coarse.markov
---
## Statement

At each point $x$ player II has a winning Markov strategy in the
[finite fan game](../../../theorems/alpha-fan-markov-filter.md).
In inning $n$ player I chooses $A_n$ with $x\in\overline{A_n}$.
Using only $n$ and $A_n$, player II can choose a finite
$F_n\subseteq A_n$ so that $x\in\overline{\bigcup_n F_n}$ in
every play.

## Proof

At an isolated point $x$ every legal move contains $x$, so player II
can always respond with $\{x\}$.

Now let $x=\varnothing$. Every neighbourhood of $x$ is open since
enlarging an open neighbourhood of the root preserves openness.
By the [description of open sets](open-codes.md), the open sets form
a countable union of compact families in $2^T$. Intersect each with the clopen
condition $x\in U$ and take successive finite unions. We obtain
increasing compact families $K_n$ exhausting the neighbourhoods of $x$.

At inning $n$, all members of $K_n$ meet $A_n$. Thus the clopen
sets $\{U\in K_n:y\in U\}$ for $y\in A_n$ cover $K_n$. For each
possible $(n,A_n)$ fix a finite set of indices giving a subcover
and use it as $F_n$. Every neighbourhood of $x$ belongs to some
$K_n$ and meets the corresponding $F_n$, as required. $\blacksquare$
