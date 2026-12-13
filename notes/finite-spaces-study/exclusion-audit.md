# Finite-space exclusion audit

The input for this audit is the 3,983 unwitnessed candidates from the
[initial search](initial-search.md). The exclusions are registered as signed
implications on the same 32 topological properties. Every exported clause
comes from a Lean rule with a proof of its soundness. The 228 computed witnesses are checked for
consistency with the resulting SAT theory.

## Result

| Additional rules | Audited rows excluded | Unwitnessed candidates left |
|---|---:|---:|
| First homology and Stong's theorem | 768 | 3,215 |
| Plus the proved double-overlap cover theorem | 1,782 | 2,201 |
| Plus the aspherical free-group homology comparison | 1,870 | 2,113 |
| Plus the aspherical abelian Euler comparison | 1,890 | 2,093 |
| Plus the fixed-point-free symmetry rule | 1,891 | 2,092 |

The run with all sixteen unconditional rules left 2,092 unwitnessed
candidates, so 2,320 allowed profiles in all, consistent with all 228
witnesses of that time. For the
fifteen earlier rules, evaluating the rule predicates directly in Lean agreed
with SAT enumeration, kept all 228 witnesses, and reproduced the exact set of
rows from the earlier mathematical audit. That Lean replay has not been
repeated with the symmetry rule.

### Additions after the finite T₀ certification

The export now has 69 unconditional clauses. There are seventeen proved
rules (`provedRules`) and 52 projected clauses (`projectedClauseRules`).

- The seventeenth rule says that a rationally acyclic finite T₀ space has
  the fixed-point property (`lefschetzRules`). It combines two results. The
  first is the Lefschetz fixed-point theorem for finite posets
  (`FiniteT0.Lefschetz.exists_fixedPoint_of_orderComplexAcyclic`). The second is the
  identification of rational singular homology with the homology of the
  order complex
  (`FiniteT0.rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic`).
- The 52 projected clauses are the clauses over the 23 projected
  coordinates that bound the projected count to 230
  (`UpperBound.upperClauses_valid`), each read as an exclusion rule over
  all 32 coordinates (`ofValidClause`).

Both additions certify finite-space rules that the frontier tool already
applies in Python. Rerunning the frontier on
`work/finite-poset-study/full32-witnesses-final.json` gives identical
results with the 16-rule export and the 69-clause export: 2,320 allowed
profiles, 939 witnessed, 1,381 unwitnessed and 11 minimal unresolved
combinations of width 3. No witness violates a new clause. The witness
search over all 32 coordinates is recorded in
[full-property-extension.md](full-property-extension.md).

## Lean modules

- `Homology` proves the audited degree-one homology consequences. It
  transports the degree-one Hurewicz comparison through clopen path
  components, clears denominators in rational boundaries, and proves
  finite generation of integral first homology using Mayer–Vietoris over a
  minimal point's principal upper set and the complement of that point.
- `Components` proves the clopen component statements and Stong's finite
  H-space theorem. It also proves the Euler obstruction from the explicit
  numerical comparison described below.
- `DimensionGroup` proves that the principal upper sets of the minimal
  elements give a contractible open cover of multiplicity at most two
  when the covering dimension is at most one. The finite-space implications
  from free fundamental groups are registered in `DimensionRules`.
- `VanKampenCover` proves that a contractible finite open cover of
  multiplicity at most two gives free fundamental groups in a locally
  path-connected space. The proof constructs a covering space from group
  labels on the components of pairwise intersections. Its monodromy
  gives the comparison with the free groupoid of the overlap graph.
  [Brown and Razak Salleh, §2](https://groupoids.org.uk/pdffiles/brown-razak.pdf)
- `Symmetry` proves that a completely normal, semiregular finite T₀ space
  with an abelian homeomorphism group and a fixed-point-free
  homeomorphism is discrete
  (`discreteTopology_of_not_homeomorphismFixedPointProperty`). In the
  specialization order, complete normality makes every principal lower
  set a chain. In a non-discrete space, take a point `p` that is maximal
  among the non-maximal points. Semiregularity gives two maximal points
  `c ≠ d` above `p`, and every point strictly below either of them lies
  below `p`, so the transposition of `c` and `d` is a homeomorphism. A
  fixed-point-free homeomorphism commuting with it sends `c` to `d`, so it
  sends `p` strictly below `d`, hence below `p`. An order automorphism of
  a finite poset that moves a point downwards fixes it, a contradiction.
  The rule removes one candidate row. It is the only remaining row
  matching any of the three projected 23-property gaps that the
  construction audit left without witnesses: abelian homeomorphism group,
  completely normal, semiregular and no homeomorphism fixed point, together
  with one of not extremally disconnected, not discrete, or not uniquely
  homogeneous. A brute-force check over all posets with at most nine
  points found only the empty space and the two-point discrete space with
  the four premises.
- `AsphericalFree` derives the torsion and Euler exclusions from the
  graph homology comparison. `Exclusion` proves the Boolean rejection
  criterion sound. `Audit` combines and exports the rules.
- `BouquetClassifyingMap` builds the continuous comparison from a bouquet
  to a path-connected aspherical space with free fundamental group. It
  proves that the comparison induces bijections on positive homotopy
  groups at every basepoint. In finite spaces the free basis is finite by
  finite generation of integral first homology.
- `McCord` defines the geometric order realization and the comparison
  map to the finite space. The proof contracts the inverse images of
  principal upper sets and uses the natural Mayer–Vietoris sequence in
  `McCordGluing` to obtain isomorphisms on singular homology in every
  degree. Its product of chain maps (`McCord.prodChainMap`) is reused by
  `HomologyGluing`. It also identifies path components. `McCordLift` proves exact
  relative lifting for metrizable sources and closed subspaces. Applying
  this to cubes and boundary-prescribed homotopies gives the isomorphisms
  on homotopy groups.
- `AsphericalAbelian` computes the rational Betti numbers and Euler sums
  of finite products of circles, identifies their fundamental groups, and
  proves asphericity and the CW property. It proves Betti additivity over
  the finitely many clopen path components. The Euler obstruction then
  follows from a componentwise homology comparison with tori. `Homology`
  identifies an abelian, torsion-free fundamental group of a finite space
  with a finite-rank integer lattice.
- `LefschetzHopf`, `Lefschetz` and `LefschetzSpace` prove the Hopf trace
  formula for exact complexes and the Lefschetz fixed-point theorem for
  finite posets. `HomologyChains`, `HomologyCone`, `HomologyGluing` and
  `HomologyBridge` prove that the comparison from the order complex to
  singular chains is a rational quasi-isomorphism. They follow McCord's
  local-to-global argument. Together these give the seventeenth rule.
- `UpperBound*` proves the 52 projected clauses. `Witnesses` certifies the
  230 projected witnesses. Together they prove that exactly 230 rows of
  values of the 23 projected coordinates are realised
  (`UpperBound.ncard_realisedProjections`).

## Aspherical comparisons

The three inputs from the earlier audit now have unconditional proofs.
`doubleOverlapCoverFreeFundamentalGroup` is the open-cover result used in
the covering dimension rules. The two homology comparisons use regular
covering spaces and projective resolutions.

- `Aspherical.Acyclicity` proves that every simply connected aspherical
  space is acyclic. The proof uses a quotient of the cube to identify
  cubical null-homotopies with extensions across simplex boundaries.
  These extensions construct a coherent cone on the augmented singular
  chains. `Aspherical.UniversalCover` constructs the regular universal
  cover of a connected finite T₀ space from a simply connected atlas and
  proves that its total space is weakly contractible in the aspherical case.
- `Aspherical.DeckHomology` proves that the singular chains of an acyclic
  regular cover form a projective resolution of the trivial representation
  of its deck group. The coinvariant complex is the singular chain complex
  of the base. `asphericalFreeComparison` compares this resolution with
  the Cayley-tree cover of a bouquet. The first rational Betti number in
  the connected case is the cardinality of the free basis. Integral
  homology is free in every degree and integral and rational homology
  vanish above degree one.
- `asphericalAbelianEulerComparison` uses the decomposition of a finitely
  generated abelian fundamental group as a lattice times a finite group.
  Averaging over the finite factor proves rational homology invariance
  under adding that factor. The lattice resolution from the torus cover
  gives the rational Betti numbers on each component. The rank-zero
  components contribute one to the Euler characteristic and the
  positive-rank components contribute zero. Stong's theorem supplies a
  contractible component in an H-space.

## Reproduce the filtering

From the repository root, use the witness report from the initial search.

```sh
mkdir -p work/finite-poset-study
(cd lean && lake build --wfail TopologyByExample.Slices.FiniteT0.Audit)
(cd lean && lake env lean --run ../tools/export_finite_t0_exclusions.lean) \
  > work/finite-poset-study/lean-exclusions.json
uv run tools/finite_poset_frontier.py work/finite-poset-study/search-with-targeted.json \
  --lean-rules work/finite-poset-study/lean-exclusions.json --frontier-width 4 \
  -o work/finite-poset-study/frontier-lean-unconditional.json
```

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
