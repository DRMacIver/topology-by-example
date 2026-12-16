---
name: Retractions are constant or the identity
order: 5
status: lean
lean: TopologyByExample.StationaryLimits.retractions
---
## Statement

Every continuous idempotent self-map $f$ of the [space](../index.md)
is constant or the identity.

## Proof

If $f$ has countable range, some fibre is uncountable. Fibres
are closed since the space is [$T_1$](../t1.md), so by
[countability of proper closed sets](closed-countable.md)
that fibre is the whole space.

Otherwise fix $x$ and [choose a ladder](ladders.md) in
$f(X)\setminus\{f(x)\}$ at an ordinal $\alpha>f(x)$ with label
$x$. The ladder converges to $x$ and its terms are fixed by $f$,
so it converges to $f(x)$ too. Its terms together with $\alpha$
and $x$ form a closed set. Indeed every ladder at a different
ordinal eventually misses this set because two ladders with
distinct suprema share only finitely many points. Thus $f(x)$
belongs to this set. It is neither $\alpha$ nor a ladder term,
so $f(x)=x$. $\blacksquare$
