# Isometries of the Urysohn sphere: Pestov's Questions 10 and 14 (TBE-OP-3947, 1977)

Two catalogue problems (`catalogue.json`) ask about the isometry group `Iso(U₁)` of the Urysohn
sphere `U₁`, the Urysohn universal metric space of diameter `1`. Both come from V. Pestov's
chapter of *Open Problems in Topology II* (Ch. 44), read in its arXiv version,
*Forty-plus annotated questions about large topological groups*, arXiv:math/0512564 (v3, 2006).
The library disproves `TBE-OP-3576` (Question 11) and now proves `1977`
(Question 14) by a [finite extension and concentration argument](../deferred-proofs/sphere.md).
The [orbit construction](../deferred-proofs/sphere-shift.md) disproves
`3947` (Question 10) and also answers Question 9 affirmatively.

## 1. The problems

Definitions used below, as the library states them (`OpenProblems/Opit2Ch38To55.lean`).
`IsUrysohnSphere U` says that `U` is complete, separable, of diameter at most `1`, that every
isometry between finite subsets extends to a bijective isometry of `U`, and that every finite
metric space of diameter at most `1` embeds isometrically in `U`. The statements quantify over
every such `U : Type` and over every group `G` given with a bijection `e` onto the bijective
isometries of `U` that respects identity and composition. In `3947` and `3576`, `G` also carries
the *uniform topology*: a set is open when it contains, around each of its points `g`, every `h`
with `sup_x d(e g x, e h x) < ε` for some `ε > 0`; this is the topology of Pestov's bi-invariant
metric `d(f, g) = sup_x d(f x, g x)`, which he notes is strictly finer than the pointwise one.

| id | Lean declaration (`TopologyByExample.OpenProblems.Opit2Ch38To55.`…) | Pestov | statement |
|---|---|---|---|
| `TBE-OP-1977` | `PestovDiscreteUrysohnSphereIsometryFixedPointMetricCompacta` | Q14 | every action of `G` (as a discrete group) by homeomorphisms on a nonempty compact metrizable space has a common fixed point |
| `TBE-OP-3947` | `PestovUrysohnSphereIsometryOneParameterCover` | Q10 | some uniform neighbourhood `V` of `1` has each `g ∈ V` equal to `γ(1)` for a homomorphism `γ : ℝ → G` continuous for the uniform topology |
| `TBE-OP-3576` | `PestovUrysohnSphereIsometryNoSmallSubgroups` | Q11 | some uniform neighbourhood of `1` contains no non-trivial subgroup |

Because each statement quantifies over all Urysohn spheres, a disproof needs one concrete
Urysohn sphere, and a proof has to work for an abstract one (or use their uniqueness up to
isometry, which the library does not state).

## 2. What is available: the construction for Question 11

The solution of `3576` in `OpenProblems/Resolved/Opit2Ch38To55Part02.lean`
provides

- `UU`, the completion of a countable space with rational distances built by explicit Katětov
  extensions, and `hasExt_UU`: every Katětov function on a finite subset (with values at most
  `1`) is realised exactly by a point (`HasExt`);
- for complete separable spaces of diameter at most `1` with `HasExt`: `exists_extend` (a partial
  isometry with dense domain and range extends to a surjective isometry), `homogeneous`,
  `universal`, and `exists_small_involution`: for each `0 < r ≤ 1` an involutive surjective
  isometry `σ ≠ 1` with `d(x, σ x) ≤ r` for all `x`;
- `isUrysohnSphere_UU`, and `IsoG` (the isometry group of `UU`) with the uniform metric and
  `isOpen_iff_isoG`, matching the catalogue's description of the uniform topology.

The small involutions also settle two of Pestov's questions that are not in the catalogue.
**Question 9** (is the uniform topology non-discrete?): yes, since every uniform ball about `1`
contains some `σ ≠ 1`; Pestov's footnote reports, as a private communication from J. Melleray,
that the answer is yes. **Question 12** (is `Iso(U₁)` with the uniform topology a Banach–Lie
group?): no, since a Banach–Lie group has a neighbourhood of `1` with no non-trivial subgroup,
which `3576` excludes. The answer to Question 9 is now in Lean
(`Urysohn.Sphere.not_discrete_uniform`); the deduction for Question 12 is not. Both are
immediate from `exists_small_involution`.

## 3. TBE-OP-1977 (Question 14): positive, by combining two theorems

**The original argument from the two sources.** Let the discrete group
`Iso(U₁)` act by homeomorphisms on a nonempty compact metrizable space `X`. This is a
homomorphism `π : Iso(U₁) → Homeo(X)`, and `Homeo(X)` with the compact-open topology is a Polish,
in particular separable, topological group.

1. *Automatic continuity.* M. Sabok, *Automatic continuity for isometry groups*, J. Inst. Math.
   Jussieu (2019), arXiv:1312.5141, Theorem 1.1: every homomorphism from `Iso(U)` or `Iso(U₁)`,
   with the pointwise topology, to a separable topological group is continuous. So `π` is
   continuous, and the action is a continuous action of the Polish group `Iso(U₁)` on `X`.
2. *Extreme amenability.* `Iso(U₁)` with the pointwise topology is extremely amenable: every
   continuous action on a compact Hausdorff space has a fixed point.

Hence the action has a common fixed point. This is the pattern Pestov quotes, just before
Question 13, for the Rosendal–Solecki theorem on `Aut(ℚ, ≤)` and `Homeo₊[0, 1]`: automatic
continuity together with extreme amenability.

**What was read.** Sabok, read: the abstract and introduction, Theorem 1.1 (stated for the
Urysohn space and the Urysohn sphere), Corollary 1.3, Theorem 1.4 (the abstract criterion: a
homogeneous complete metric structure with locally finite automorphisms, the extension property
and weakly isolated sequences has automatic continuity), Section 6 (through Theorem 6.3, which
shows the group is Steinhaus in the sense of Rosendal and Solecki), and the opening of Section 8.
Section 8 says there is no essential difference between the space and the sphere and writes out
only the space. Sabok does not mention Pestov's Question 14; the combination with extreme
amenability is ours and **is not claimed as new**: it is the obvious one given the chapter.

For extreme amenability, Pestov's chapter states it for `Iso(U)` only. The source for `U₁` is
V. Pestov, *Ramsey–Milman phenomenon, Urysohn metric spaces, and extremely amenable groups*,
Israel J. Math. 127 (2002), arXiv:math/0004010 (v4, 2003), read for this note: Theorem 4.11
proves extreme amenability of `Iso(U)`, and **Remark 4.12** says that the same argument verbatim
gives it for `Iso(U_d)`, the Urysohn space of diameter `d`; `U₁` is the case `d = 1`. That
argument was read for `U`: it approximates finitely many isometries by isometries generating a
finite group `H` (Theorem 4.6, from an approximation theorem for finite metric spaces and
Katětov extensions), and uses extreme amenability of the group `L⁰(I, H)` of measurable maps from
the unit interval to `H` (Theorem 2.2, by concentration of measure). The transfer to `U_d` was
not checked line by line. The journal version has a corrigendum (Israel J. Math. 145 (2005)),
not read. Independently, C. Carroy and J. Melleray (arXiv:2610.31548, read in part) cite
J. Melleray and T. Tsankov (Israel J. Math. 198 (2013), not read) for extreme amenability of a
generic monothetic subgroup of `Iso(U₁)`; that is a different statement and is not needed.

The checked proof below implements the two steps for the bounded space directly.

The same pattern looks likely to apply to Question 13 (`TBE-OP-0879`, the discrete unitary group
`U(ℓ²)`), with Tsankov's automatic continuity for `U(ℓ²)` (which Sabok reproves as his
Corollary 1.6) and the Gromov–Milman extreme amenability of `U(ℓ²)` with the strong topology. That
was not examined further.

**Original assessment, December 10.** Neither ingredient was in Mathlib at the pin
(`d747d5237e0ed5c590edf2e8a9bf17702373c0a4`) or in the library. The library has the definition
`IsExtremelyAmenable` but no positive instance; pull request #314 (open) shows that a different
automorphism group is *not* extremely amenable, which is no help here. Stages:

1. *`Homeo(X)` as a separable topological group* for compact metrizable `X`, and the passage from
   a continuous homomorphism to a jointly continuous action. Moderate.
2. *Automatic continuity.* Sabok's proof runs through the Steinhaus property, a Baire-category
   argument over countable dense substructures, Solecki's theorem that finite partial isometries
   of a finite metric space extend to isometries of a larger finite metric space (itself derived
   from the Herwig–Lascar theorem; Sabok gives a direct proof), and weakly isolated sequences. The
   continuous-logic framework of the paper could be replaced by direct arguments about `U₁`. A
   rough guess by an AI agent: 5,000–15,000 lines.
3. *Extreme amenability of `Iso(U₁)`.* By Pestov's route: Theorem 2.2 (concentration of measure
   for `L⁰(I, H)`), the finite-group approximation (Theorem 4.6, which in that paper rests on a
   theorem about finite metric spaces and free groups), and the Katětov extension. Alternatively,
   the Kechris–Pestov–Todorčević correspondence with a Ramsey theorem for finite ordered metric
   spaces of diameter at most `1` (Nešetřil's theorem, as adapted in the literature to bounded
   distance sets; not read). A rough guess: 5,000–15,000 lines either way.
4. *Assembly*, including either uniqueness of the Urysohn sphere or a proof for an abstract `U`
   satisfying `IsUrysohnSphere` (the construction of Section 2 assumes `HasExt`, which follows from
   `IsUrysohnSphere` by a short argument not yet in Lean). Short.

## 4. TBE-OP-3947 (Question 10)

**December 26 update.** One can prescribe the fixed set of the square of
a small isometry. Arrange that this set consists of two points and that
the isometry interchanges them. The obstruction to a square root survives
completion by an estimate on even iterates at a dense set. See the
[construction and proof](../deferred-proofs/sphere-shift.md).

### Original investigation

**Reading of the statement.** The Lean statement asks for an open `V ∋ 1` (uniform topology) such
that every `g ∈ V` is `γ(1)` for some `γ : ℝ → G` that is additive-to-multiplicative and
continuous for the uniform topology. That is, `g` lies on a one-parameter subgroup, continuous in
the uniform topology. This was judged faithful to Pestov's wording ("a uniform neighbourhood of
zero covered by one-parameter subgroups"). Note that `γ` itself need not stay in `V`.

**Literature.**

- C. Carroy and J. Melleray, *Searching for the power rangers*, arXiv:2610.31548 (October 2026),
  read in part: a generic element of `Iso(U)` or of `Iso(U₁)` (in the Baire-category sense for the
  pointwise topology) embeds in a flow, a one-parameter subgroup continuous **for the pointwise
  topology**. This says nothing about the uniform topology: the flows built need not be
  continuous for it.
- They also recall, citing J. Melleray, *Some geometric and dynamical properties of the Urysohn
  space*, Topology Appl. 155 (2008) (not read), that `Iso(U)` has elements with no square root;
  Pestov's footnote to his Question 6 reports Melleray's announcement of this. Those elements are
  not uniformly small, and the result is for `U`, not `U₁`.
- No paper addressing Question 10 was found.

**A disproof route that was tried.** Since `γ(1/2)² = γ(1)`, it would suffice to find, in every
uniform ball about `1`, an element with no square root in `Iso(U₁)`. The natural candidates are
the small involutions `σ` of Section 2. If `σ = γ(1)` then `γ(2) = 1`, so `γ` factors through the
circle `ℝ/2ℤ`: a disproof could equally show that some small `σ` lies in no uniformly continuous
circle subgroup. Observations made while trying this (AI-derived, checked only by AI agents):

- *Equidistance.* If `h² = σ`, write `D(x) = d(x, σ x)`. Then `c = h x` satisfies
  `d(c, x) = d(c, σ x)` and `D(c) = D(x)` (apply `h` to the pair `x, h x` and use that `h`
  commutes with `σ`). Along a flow, `t ↦ γ(t) x` is a path from `x` to `σ x` inside the level set
  `{D = D(x)}` that crosses the bisector `{y : d(y, x) = d(y, σ x)}`.
- *Displacement bounds do not obstruct this.* For any involutive isometry the triangle inequality
  forces `|d(z, w) - d(z, σ w)| ≤ D(z) ≤ d(z, w) + d(z, σ w)`, and the extension property supplies
  points with prescribed distances. For a pair `a`, `σ a` at the maximal displacement `r`, a point
  `p` with `d(p, a) = α`, `d(p, σ a) = α + r` (`r/2 ≤ α`, `α + r ≤ 1`) and then a point `x` with
  `d(x, a) = d(x, σ a) = r`, `d(x, p) = α`, `d(x, σ p) = α + r` both exist (the five distances
  satisfy the Katětov inequalities), and `x` lies on the bisector of `a, σ a` with `D(x) = r`.
  Midpoints of `a, σ a` have displacement at most `r`, and minimal displacement is attained in a
  similar way. So neither "uniquely attained maximal or minimal displacement" nor "the bisector
  avoids the level set" can rule out a square root.
- *Rigid fixed-point sets do not help.* One idea was a small `σ` whose fixed-point set has no
  non-trivial isometries, to pin down a putative root. J. Melleray, *Geometry in Urysohn's
  universal metric space*, arXiv:math/0505508 (read: §3.2), proves (Theorem 3.9) that an isometry
  of `U` with totally bounded orbits, in particular of finite order, has a fixed-point set that
  is empty or isometric to `U`. The analogue for `U₁` was not checked, but if it holds, the
  fixed-point set of an involution is empty or a copy of `U₁` and cannot be rigid. (His Theorem
  3.10, that every Polish metric space is the fixed-point set of some isometry, uses isometries
  with non-totally-bounded orbits.) Relatedly, an explicit Katětov point shows that an
  involution of `U₁` swapping `a` and `σ a` cannot fix their whole bisector: some `z` on the
  bisector has `d(z, q) ≠ d(z, σ q)` for a suitable `q`, so `σ z ≠ z`.

**What a proof or disproof would have to look like.** A disproof needs, in every uniform ball, an
isometry with no square root, or none on a uniformly continuous circle or line; the involutions
of `3576` are built by an unconstrained back-and-forth and carry no evident obstruction, so a
construction controlling infinitely many realisations at once (as in Melleray's fixed-point
theorems) seems necessary. A proof needs, for every uniformly small isometry, a flow that moves
each point uniformly little in small time: no method for building uniformly continuous flows in
`Iso(U₁)` is known to us, and the pointwise flows of Carroy and Melleray come from a
Baire-category argument that does not control the uniform distance. Either way this is a research
problem, not a formalisation task. The Lean framework for a disproof would be that of Section 2.

## 5. Status

The solution of `3576` includes the small involutions of Section 2.
For `3947`, `Theorems/UrysohnSphere/Shift` proves the existence of
arbitrarily small non-squares and nondiscreteness for any sphere.
`OpenProblems/Resolved/SphereShiftPestov.lean` applies this to the
model from `3576`.
The [fixed point proof](../deferred-proofs/sphere.md) of `1977` uses
`Theorems/MetricExtension` and `Theorems/UrysohnSphere`.
It derives a Steinhaus estimate with exponent 32 and uses the separability
of the space of continuous self-maps of the compactum. It proves the needed
fixed point theorem directly by concentration on finite powers.
The solution is in `OpenProblems/Resolved/UrysohnSphereFixedPoint.lean`.

What is **read in the sources**: Pestov's questions and footnotes; Sabok's Theorem 1.1 and the
parts listed in Section 3; Pestov's Theorem 4.11 and Remark 4.12 in arXiv:math/0004010; the
parts of Carroy–Melleray and Melleray (2005) cited above.

The estimates of proof size in the original investigation were conjectural.

This note was written by Claude (Anthropic's AI model) working under the direction of Lucas
Wiman (lucaswiman). The status update was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
