---
name: 'Combining local developments in a submetacompact space'
kind: general
concerns:
  properties: [submetacompact, developable]
status: lean
lean: TopologyByExample.HalfLineBridges.develop
references:
  - {source: encyclopedia-general-topology, locator: "p. 6", note: "the theorem of Worrell and Wicke deriving developability from submetacompactness and a base of countable order"}
---
## Statement

Let $X$ be [submetacompact](../properties/submetacompact.md).
If every point has a [developable](../properties/developable.md)
neighbourhood, then $X$ is developable.

## Proof

Cover $X$ by the interiors of the given neighbourhoods.
By submetacompactness there are open covers $\mathcal V_n$ refining
this cover such that, for each $x$, only finitely many members of
some $\mathcal V_n$ contain $x$.

*Developments on the smaller sets.* For each $V\in\mathcal V_n$,
restrict a development of a neighbourhood containing $V$ to $V$.
Restriction shrinks stars, so this is still a development.
Refine its first $k+1$ covers by taking all intersections of one member
from each. Write $\mathcal D_k(n,V)$ for the resulting cover of $V$.
For any $x\in V$, the stars at $x$ in these covers decrease with $k$
and form a neighbourhood base in $V$.

*The combined covers.* For $n,k\in\mathbb N$ use the open cover
$$
\mathcal W_{n,k}=\bigcup_{V\in\mathcal V_n}\mathcal D_k(n,V).
$$
Its members are open in $X$ because $V$ is open.
Given $x$ and a neighbourhood $U$ of $x$, choose $n$ with only finitely
many $V\in\mathcal V_n$ containing $x$. In each of these $V$ all
sufficiently late stars at $x$ lie in $U\cap V$. Take a common bound $k$.
Every member of $\mathcal W_{n,k}$ containing $x$ comes from one of
these $V$, so the whole star lies in $U$. Enumerating the pairs $(n,k)$
gives a development. $\blacksquare$
