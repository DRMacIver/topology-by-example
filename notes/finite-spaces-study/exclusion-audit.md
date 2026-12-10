# Finite-space exclusion audit

The input for this audit is the 3,983 unwitnessed candidates from the
[initial search](initial-search.md). The exclusions are registered as signed
implications on the same 32 topological properties. Every exported clause
comes from a Lean rule with a proof of its soundness. The frontier tool
selects the unconditional rules by default and records the dependencies
of every selected rule. The 228 computed witnesses are checked for
consistency with the resulting SAT theory.

## Result

| Additional rules | Audited rows excluded | Unwitnessed candidates left |
|---|---:|---:|
| First homology and Stong's theorem | 768 | 3,215 |
| Plus the proved double-overlap cover theorem | 1,782 | 2,201 |
| Plus the aspherical free-group homology comparison | 1,870 | 2,113 |
| Plus the aspherical abelian Euler comparison | 1,890 | 2,093 |

The default run uses eleven unconditional rules and leaves 2,201 unwitnessed
candidates. These counts are relative to the original frontier and its research
assumptions. Evaluating the rule predicates directly in Lean agrees with
SAT enumeration, keeps all 228 witnesses, and reproduces the exact set
of rows from the earlier mathematical audit. The 2,093 survivors of
the second run have no computed witness in the existing search.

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
- `AsphericalFree` derives the torsion and Euler exclusions from the
  graph homology comparison. `Exclusion` proves the Boolean rejection
  criterion sound. `Audit` combines and exports the rules.
- `BouquetClassifyingMap` builds the continuous comparison from a bouquet
  to a path-connected aspherical space with free fundamental group. It
  proves that the comparison induces bijections on positive homotopy
  groups at every basepoint. In finite spaces the free basis is finite by
  finite generation of integral first homology. The passage from this
  weak comparison to singular homology is a separate hypothesis.
- `McCord` defines the geometric order realization and the comparison
  map to the finite space. The proof contracts the inverse images of
  principal upper sets and uses the natural Mayer–Vietoris sequence in
  `McCordGluing` to obtain isomorphisms on singular homology in every
  degree. It also identifies path components. `McCordLift` proves exact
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

## Deferred formalisation

The two inputs below remain theorem hypotheses for the indicated
deductions. The proofs above establish parts of the comparisons.

| Input | Exact statement and dependent results |
|---|---|
| `aspherical-free-homology` | `FinitePoset.AsphericalFreeComparison`. Integral homology is free and integral and rational homology vanish above degree one when the finite space is aspherical with free fundamental groups. On connected spaces, the rational first Betti number is the rank of the free fundamental group. McCord's comparison and uniqueness of a CW model of a (K(G,1)) give a bouquet of circles on each component. The input is used for the torsion and Euler exclusions and in the simply connected case. [McCord, Theorem 1](https://www.maths.ed.ac.uk/~v1ranick/papers/mccord1.pdf) · [Hatcher, §1.B](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=96) |
| `aspherical-abelian-euler` | `FinitePoset.AsphericalAbelianEulerComparison` requires the rational Betti numbers of a torus on each component. Classically, the geometric order realization gives finite CW models. The fundamental groups are finitely generated and torsion-free, so CW uniqueness identifies each component model with a torus. The positive-dimensional tori contribute zero and the rank-zero tori contribute one. Lean checks both contributions and uses Stong's theorem to get a rank-zero component in an H-space. The CW structure on the order realization, torsion-freeness from finite-dimensional asphericity, and CW uniqueness remain proof obligations on this route. [McCord, Theorem 1](https://www.maths.ed.ac.uk/~v1ranick/papers/mccord1.pdf) · [Hatcher, §1.B and Proposition 2.45](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=158) |

## Reproduce the filtering

From the repository root, use the witness report from the initial search.
The first SAT run uses only the additional clauses whose proofs have no
deferred inputs. The second includes the stated literature comparisons.

```sh
mkdir -p work/finite-poset-study
(cd lean && lake build --wfail TopologyByExample.Slices.FiniteT0.Audit)
(cd lean && lake env lean --run ../tools/export_finite_t0_exclusions.lean) \
  > work/finite-poset-study/lean-exclusions.json
uv run tools/finite_poset_frontier.py work/finite-poset-study/search-with-targeted.json \
  --lean-rules work/finite-poset-study/lean-exclusions.json --frontier-width 4 \
  -o work/finite-poset-study/frontier-lean-unconditional.json
uv run tools/finite_poset_frontier.py work/finite-poset-study/search-with-targeted.json \
  --lean-rules work/finite-poset-study/lean-exclusions.json --frontier-width 4 \
  --assume-lean-input aspherical-free-homology \
  --assume-lean-input aspherical-abelian-euler \
  -o work/finite-poset-study/frontier-lean-with-inputs.json
```

---

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
