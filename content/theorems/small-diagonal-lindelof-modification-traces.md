---
name: Counting traces of neighbourhoods on a continuous injection
kind: general
concerns: {properties: [small-diagonal, lindelof-gdelta-modification, countable]}
status: lean
lean: TopologyByExample.SmallDiagonal.countable_of_few_opens
---
## Statement

Suppose $X$ has a [small diagonal](../properties/small-diagonal.md)
and a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).
If $Y$ has at most $\aleph_1$ open sets and there is a continuous
injection $f\colon Y\to X$, then $Y$ is [countable](../properties/countable.md).

## Proof

Otherwise take distinct $y_\alpha\in Y$ for $\alpha<\omega_1$. We
claim that every $x\in X$ belongs to a $G_\delta$ set containing only
countably many of the $f(y_\alpha)$.

For each distinct inverse image of an open neighbourhood of $x$, choose
one such neighbourhood. Index the chosen neighbourhoods by distinct
countable ordinals, possible by continuity and the bound on the number
of open sets in $Y$. If the claim fails at $x$, for each $\alpha$
there is a $\beta(\alpha)>\alpha$ with $f(y_{\beta(\alpha)})$ in all
the chosen neighbourhoods indexed below $\alpha$. Indeed their
intersection is a $G_\delta$ set containing $x$.

Every neighbourhood of $x$ now contains $f(y_{\beta(\alpha)})$ for
all but countably many $\alpha$, since it contains an open one whose
inverse image occurs in the list. The
[range must be countable](small-diagonal-cocountable-limits.md),
contradicting injectivity and the unboundedness of the indices
$\beta(\alpha)$. This proves the claim.

The resulting $G_\delta$ cover has a countable subcover, which
cannot cover all the $f(y_\alpha)$. $\blacksquare$
