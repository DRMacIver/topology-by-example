# Completed geometry for Good’s manifold

The actual manifold construction is proved. The endpoint is
`GoodManifold.Space (h : OrdinalCombinatorics.ClubGuessingStar)`, with
`GoodManifold.space_control h`. There are no topological existence hypotheses
and no added Lean axioms. The selected type has the full twenty-eight-property
profile through `SurfaceControl.study_profile`.

## Actual construction

- The carrier is the original open long strip together with one half-open
  interval at every positive countable ordinal. Stage zero is an explicit open
  square. No fibre at zero is silently inserted.
- `EarlierStages` specifies previously constructed topologies, plane charts,
  coherent open inclusions and native strips. Its `Old` topology is explicitly
  coinduced from these pieces and the bounded original strip. Each piece is an
  open embedding in that topology.
- A terminal collar beyond every old fibre is stretched by an order
  isomorphism. This enlarges each earlier plane over the full new native strip.
  These open planes give a countable exhaustion, so the proved Brown theorem
  supplies `EarlierStages.nonempty_homeomorph_old`. The native central vertical
  is retained independently of this global plane chart.
- Retained insertion charts give compact rectangular envelopes around selected
  fibre heads. Their origin traces are chosen simultaneously with the geometry.
  They are not required to equal the independently constructed fixed ordinal
  neighborhood pieces. Disjoint high longitude bands are locally finite by
  continuous blowdown and their missing limit point.
- Supported motions place the selected envelopes in the native strip, avoiding
  the closed upper-rank origin set. An explicit relative slit map, with local
  identity at earlier-fibre boundaries, supplies the actual completion. Its
  closed origin set, continuous blowdown, central convergence, retained new
  fibre chart and compact-head tails are proved.
- `PositiveAttachment` records this actual completion and its checked controls.
  `localControl_of_positiveAttachment` retains all earlier controls through the
  open old inclusion. `localControl_hasStageExtension` combines the actual
  initial square and positive attachments. The canonical well-founded coherent
  choice theorem then supplies one family of compatible stages.
- `exists_controlled_surface` forms their coherent open union. Its origin
  profile is the topology actually induced on the positive origins, with zero
  adjoined as an isolated point. The flexible origin-profile theorem supplies
  both ordinal obstructions for this actual topology.

## Normality and profile

Compact fibre tails and club guessing show that one member of every disjoint
closed pair meets only boundedly many fibres. The compact-slab club argument in
`GoodManifoldStripClub` and `GoodManifoldStripTail` bounds the remaining strip
part below a uniform height. The bounded longitude cut and lower height band
form a closed normal neighborhood. This proves normality without copying the
source’s faulty final separation formula.

The six direct facts are Hausdorffness, normality, failure of complete
normality, injective path connectedness, local injective path connectedness, and failure of countable
metacompactness. The checked deductions give the exact study pattern
`1111111100111111000000000000`. Actual candidate registration and propagated
pattern counts belong to the coordinator’s integration checks.

## Source and indexing audit

The construction follows Chris Good, *Dowker spaces, anti-Dowker spaces,
products and manifolds*, Section 3, with the combinatorial principle in Section 1.
Both the author manuscript and published Topology Proceedings version were
checked. The printed support clauses cannot be transcribed literally: one
excludes old fibre points that another requires, and the initial `1/j` bound
is impossible in the open strip. The proved invariant instead uses continuous
blowdown to the long ray times `(0,1]`, with supports approaching height one.
The origin set omits zero; the formal argument adds isolated zero only to its
ordinal profile and proves that deleting it preserves both obstructions.

Nyikos’s *The theory of nonmetrizable manifolds*, Handbook of Set-Theoretic
Topology, p. 652, explicitly uses Brown’s monotone union of open cells theorem.
That theorem and the required coherent-union client are proved separately.
The surface’s actual origin topology is not identified with the separately
constructed fixed ordinal example.

This note was written by Codex (OpenAI’s AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
