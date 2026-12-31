---
name: 'Countable character of compact sets in well-filtered locally compact spaces'
kind: general
concerns:
  properties: [well-filtered, locally-compact, countable-type, gdelta-points]
status: lean
lean: TopologyByExample.FilteredCharacter.compact_iff
---
## Statement

Let $X$ be [locally compact](../properties/locally-compact.md) and
[well-filtered](../properties/well-filtered.md). A compact set $K$
has [countable character](../properties/countable-type.md) if and
only if its saturation, the intersection of all its open neighbourhoods,
is a $G_\delta$ set.

## Proof

The intersection of any countable outer base of open sets is the
saturation. Conversely, let the saturation be $\bigcap_n V_n$ with
each $V_n$ open.

Every open neighbourhood $U$ of $K$ contains a compact saturated
neighbourhood of $K$. Choose a compact neighbourhood inside $U$ at each
point of $K$ and take a finite union whose interior contains $K$.
Its saturation is still inside $U$ and is compact. Indeed a finite
collection of open sets covering the union also covers its saturation.

Choose compact saturated neighbourhoods $C_n$ of $K$, starting with
any such neighbourhood and taking
$$
C_{n+1}\subseteq \operatorname{int} C_n\cap V_n.
$$
Their intersection contains the saturation of $K$ and is contained
in $\bigcap_n V_n$, so equals the saturation. If $U$ is any open
neighbourhood of $K$, the intersection is contained in $U$. By
well-filteredness some $C_n$ lies inside $U$. Thus the interiors of
the $C_n$ form a countable outer base. $\blacksquare$
