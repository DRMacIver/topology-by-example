---
name: Separating countable sets in a space of good ultrafilters
kind: general
concerns: {properties: [tychonoff-space, countable-sets-closed]}
status: lean
lean: TopologyByExample.StarUltrafilters.separate
---
## Statement

Use $A,J,K,\kappa,g$ from the [column construction](independent-columns-membership.md)
with $K$ [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md). Let $X$ consist of the ultrafilters $q$ on $A$
[good for $\kappa$](good-ultrafilter-countable-avoidance.md) and containing
a set of size at most $\kappa$. Give $X$ the topology induced by
$$
e(q)=\lim_q g\in K\times 2^J.
$$
Here $\lim_q g$ is the unique point all of whose neighbourhoods $W$
satisfy $g^{-1}(W)\in q$. It exists since $K\times 2^J$ is compact Hausdorff.

If $D\subseteq X$ is countable and $q\in X\setminus D$, a single Boolean
coordinate of $e$ is $1$ at $q$ and $0$ throughout $D$.

## Proof

Choose $B\in q$ belonging to no member of $D$ by
[countable avoidance](good-ultrafilter-countable-avoidance.md).
For each point of $D\cup\{q\}$ choose a member of that ultrafilter
of size at most $\kappa$. Their union $T$ has size at most $\kappa$
and belongs to all these ultrafilters.

Take a column agreeing on $T$ with membership in $B\cap T$. Its
value at $e(p)$ is $1$ exactly when the set of rows with bit $1$
belongs to $p$. For each of our ultrafilters we can intersect that
set with $T$ without changing the answer. Thus this column separates
$q$ from $D$. $\blacksquare$
