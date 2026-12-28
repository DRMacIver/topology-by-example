---
name: An obstruction to upper semicontinuous covers
status: lean
lean: TopologyByExample.CoDiscreteCodes.no_representation
order: 1
---
## Statement

The [space of closed discrete complements on a diagonal set](../index.md)
has no cover $(K_p)_{p\in B}$ indexed by Baire space with both
of the following properties.

- Whenever $K_p\subseteq U$ with $U$ open, $K_q\subseteq U$
  for every $q$ in some neighbourhood of $p$.
- For every increasing sequence of open sets covering $X$,
  each $K_p$ is contained in a single term of the sequence.

## Proof

Every closed subset of $B^2$ has the form $C_x$, since its
complement is a union of basic open sets. None has second
projection $Y$. Indeed if $C_x$ did, then $x\in Y$ would hold
exactly when $x\notin Y$.

Suppose such a cover exists and take the closure in $B^2$ of
$$
G=\{(p,y):y\in K_p\}.
$$
The second projection of $G$ is $Y$. Therefore there is a sequence
$(p_n,y_n)\in G$ converging to $(p,y)$ with $y\notin Y$, since
otherwise the second projection of the closure would still be $Y$.

Each point of $Y$ has an ordinary neighbourhood disjoint from
some neighbourhood of $y$ and thus meeting only finitely many
terms $y_n$. Consequently
$$
V_m=X\setminus\{y_n:n\ge m\}
$$
are open sets of $X$ increasing to $X$. By the second property
$K_p\subseteq V_m$ for some $m$. By the first property,
$K_{p_n}\subseteq V_m$ for all large $n$, contradicting
$y_n\in K_{p_n}$ for $n\ge m$. $\blacksquare$
