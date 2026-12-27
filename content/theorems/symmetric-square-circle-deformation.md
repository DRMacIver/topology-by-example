---
name: A strong deformation retraction of the symmetric square of a circle
kind: general
concerns:
  spaces: [circle]
  properties: [contractible, finite-fundamental-group]
status: lean
lean: TopologyByExample.Circle.symmetricSquare_deformation
---
## Statement

Write $F_2(S^1)$ for the nonempty subsets of the [circle](../spaces/circle/index.md)
of size at most two, with the Vietoris topology. For some $p\in S^1$ the copy
$$
C_p=\bigl\{\{p,x\}:x\in S^1\bigr\}
$$
is a strong deformation retract of $F_2(S^1)$. Thus such a retraction
is possible even when the original continuum is
[noncontractible](../spaces/circle/index.md).

## Proof

Parametrize the circle by $e(u)=\exp(2\pi i u)$ for $0\le u\le 1$
and take $p=e(0)$. Write an unordered pair as $\{e(u),e(v)\}$ with
$u\le v$, allowing equality. Put $d=\min(u,1-v)$ and at time $t$ send
the pair to
$$
\bigl\{e(u-td),e(v+td)\bigr\}.
$$
Both parameters stay in the interval. At time one at least one of
them is an endpoint. If either starts at an endpoint, then $d=0$,
so the pair stays fixed. This also settles the only ambiguity in the
choice of ordered parameters.

The map from the closed parameter triangle to $F_2(S^1)$ is continuous.
Indeed, requiring a pair to lie in an open set puts both coordinates
in it, and requiring it to meet the open set puts at least one in it.
The hyperspace is Hausdorff, since a point of one finite set outside
another can be separated from that other set by disjoint open sets.
The parametrization, even after taking the product with the time
interval, is therefore a continuous surjection from a compact space
to a Hausdorff space and hence a quotient map. The displayed formula
descends to a continuous deformation. $\blacksquare$
