# Hand-back: parcel SF (new spaces of F-compact-open-basis)

Status (updated as work proceeds): space A5 `scott-power-set-omega-one` done and staged.
Spaces B1 (`cantor-set-cofinite-arcs-x2`) and C2 (`stone-cech-naturals-cofinite-arcs-x4`): see below.

## Space A5: `scott-power-set-omega-one` (staged)

- Not in `content/` under another name (`power-nat-scott` is P(N), `omega-one-succ-scott` is omega_1+1). A base space.
- Lean: `lean/TopologyByExample/Wip/SatSF1.lean`, `TopologyByExample.ScottPowerSetOmegaOne` (a structure around
  `Set OmegaOne`, the topology copied from `PowerNatScottSpace` with N replaced by `OmegaOne`). Builds with no warnings.
  Proved: `T0Space`, `BSpace`, `DSpace`, `CompactSpace`, `ConnectedSpace` (every nonempty open set contains the top set),
  `not_t1Space`, `not_radialSpace`.
- Non-radial argument (different from the results file's case analysis on cofinality, no cases needed): if a net `s`
  of finite sets in a linear order `S` converges to omega_1, choose `beta xi` with `xi in s t` for `t >= beta xi`; the
  finite sets `G t = {xi | beta xi <= t}` are monotone in `t`; the union `H n` of the `G t` with `|G t| <= n` is finite
  (n+1 elements would lie in a single `G t` with `t` maximal among finitely many indices, of size <= n), and omega_1 is
  the union of the `H n`, hence countable. Only linearity of `S` is used (not well-foundedness).
- Values asserted (`status: lean`): `b-space`, `d-space`, `compact`, `t0`, `connected` true; `t1`, `radial` false.
  `remaining` then derives all witnessed literals (c-space, cob via b-space, sober via c-space + d-space, ...).
- `--check` warns the row uses staged theorems `basically-disconnected-connected-implies-strongly-connected`,
  `c-space-implies-basically-disconnected`, `c-space-implies-locally-connected` (other parcels; promote together).
- Integrator: move `Wip/SatSF1.lean` to `lean/TopologyByExample/Spaces/ScottPowerSetOmegaOne.lean`, update the index
  `module:`, add to `lean/TopologyByExample.lean`, promote.

## Spaces B1 (`cantor-set-cofinite-arcs-x2`) and C2 (`stone-cech-naturals-cofinite-arcs-x4`): NOT done, nothing staged

Parked on the coordinator's instruction. No space records exist for either.

Design found for B1 (X2), saved in unfinished files that nothing imports:
- Key idea: X2 is the set [0,1] with a coarser topology. Gaps = order-connected components of the complement of the Cantor
  set K; U is open iff usual-open, `gap y \ U` finite for y in U, and a point of U that is a limit of a gap G outside G
  forces G inside U. Then the identity [0,1] -> X2 is a continuous bijection, so compact, connected, path- and arc-connected
  (linear paths) are immediate; T0 (use Iio q / Ioi q for q in K, gaps, cofinite sets), not T1 (a gap point and a boundary
  point of its gap), locally arc connected (component of x in U for x in K; injective paths into cofinite subsets of a gap,
  continuous automatically) all follow without the Cantor structure.
- `Wip/SatSF2CantorUnfinished.lean`: builds (only three long-line warnings). A self-contained Cantor function `cantorFun`
  (uniform limit of the iterates of the self-similarity operator), with continuity, monotonicity, values 0/1 outside (0,1),
  1/2 on [1/3,2/3], both self-similarity equations, and density of the open set `locConst` of points near which it is
  constant (so its complement K, the Cantor set, is closed and nowhere dense). No sorry.
- `Wip/SatSF2GapUnfinished.lean`: the generic `GapSpace K` topology, does not build yet (needs `noncomputable`, and `GapSpace K`
  is a plain def so `gap K y` needs `(y : I)` casts; the instance elaboration failed on that). Nothing proved beyond the topology.
- Remaining plan: not-F via the Cantor function (a continuous function on X2 is usual-continuous and constant on gaps; pick
  x0 in (0,1) with singleton fibre c^{-1}(c x0) (plateau values are countable), h1,h2 = positive/negative parts of
  u sin(1/u) at t0 = c x0, IVT gives points of both cozero sets near x0); compact open basis via J = G_p u [alpha,beta] u G_q
  with p,q gap points near x (density of locConst), compact since [alpha,beta] is compact and endpoints in a member force the
  adjacent gap in; second category since a gap is open with the cofinite topology, so nowhere dense sets in it are finite.
  The results file's repair for the sin(1/u) functions is needed (use u sin(1/u)).
- Note: the Mathlib `cantorSet` is not used; K is the support of the Cantor function (the same set).

C2 (X4): not started beyond reading. Notes: arcs t -> (x, I_{x,y} point, y) are continuous because neighbourhoods of x or y
contain all of I_{x,y}; take I_p = Ioo 0 1 for p an unordered pair (Sym2); all continuous real functions are constant, so
F-space is easy; embedded closed copy of beta N gives the non-radial / non-sequential values via the recorded theorems.
Arc connectedness needs concatenations through distinct pieces (the costly part).

## Files

- `lean/TopologyByExample/Wip/SatSF1.lean` (builds clean), `staging/spaces/scott-power-set-omega-one/` (index + 7 values).
- Unfinished, imported by nothing: `lean/TopologyByExample/Wip/SatSF2CantorUnfinished.lean`, `SatSF2GapUnfinished.lean`.
- The `new_space.py` stub for A5 was deleted. No generator scratch check was run for A5 (parked); `new_space.py --check` passed
  ("ready to promote").
