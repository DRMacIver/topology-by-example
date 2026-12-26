---
name: A Rothberger strategy gives γ-subcovers
kind: implication
hypotheses: [strategically-rothberger]
conclusion: gamma-space
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_strategic
---
## Statement

Every [strategically Rothberger](../properties/strategically-rothberger.md)
space $X$ has the [Gerlits–Nagy γ property](../properties/gamma-space.md).

## Proof

Fix a winning strategy for the second player and an open $\omega$-cover of $X$.
After each finite legal history $p$ there is a point $x_p$ such that for each
open neighbourhood $V$ of $x_p$ some legal next cover elicits a response
contained in $V$. Otherwise choose one offending neighbourhood at every point
and offer the cover they form. The response is itself one of those neighbourhoods,
a contradiction.

Start with the empty history. In round $n$ keep a finite collection of histories.
Choose a member $U_n$ of the given $\omega$-cover containing all their points
$x_p$. For the next round retain all the histories and add, for each of them,
one extension eliciting a response contained in $U_n$.

Every infinite subsequence of $(U_n)$ covers $X$. Indeed, starting at the empty
history, extend at exactly the indices of the subsequence. This gives a legal
play, and the strategy covers $X$ by responses contained in the corresponding
sets. Thus each point lies in $U_n$ eventually. Since the $U_n$ are proper,
no one of them can occur infinitely often, so they form a $\gamma$-cover. $\blacksquare$
