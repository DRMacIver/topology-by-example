---
name: Classifying maps of finite-range function spaces up to homotopy
kind: general
concerns:
  properties: [contractible, connected]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.homotopic_iff
---
## Statement

For continuous maps $f,g:X_A\to X_B$ of
[finite-range function spaces](../spaces/finite-range-evaluations/index.md)
write
$$
E(f,g)=\{b\in B:\exists a\in A,\ f(e_a)=e_b\ne g(e_a)\}.
$$
Then $f$ and $g$ are homotopic if and only if both $E(f,g)$
and $E(g,f)$ are countable.

## Proof

*Given a homotopy*, apply the
[countable departure theorem](finite-range-departures.md) to the
parameter interval. Both sets lie among the departing values.

*Given countability*, postcompose each map with the
[deformation of the target](finite-range-flatten.md) for the union
of these two sets. At a principal input where the original values
differ, both resulting maps are continuous into the uniform metric.
Indeed each original value there was either nonprincipal or one of
the selected evaluations. This also works when the two original
values coincide at a nonprincipal point. Where they agree at a
principal point, that value is unchanged.

Now [regularize](finite-range-regularization.md) each of these
maps. They are continuous into the uniform metric off $D_A$ and
retain that continuity at the principal inputs just considered.
At every remaining input they agree at a principal value. Join
the two maps by straight segments. In the first case continuity
follows by the norm estimates for linear interpolation. In the
second it follows coordinatewise since the segment at that input
is constant and principal. This completes the homotopy.
$\blacksquare$
