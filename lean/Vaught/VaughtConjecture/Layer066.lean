/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer005
public import VaughtConjecture.Layer022
public import VaughtConjecture.Layer035
public import VaughtConjecture.Layer054
public import VaughtConjecture.Layer058

/-!
# `VaughtConjecture.Layer066`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ReducedProjectionRequest
section _Consolidated_001

/-! # One requested reduced projection over the actual context: what the request forces

Working backwards from **one** requested reduced projection `P` (a stage-`β` one-point type over
the root `t`), over the model-produced reference context `C` (arbitrary arity `C.m` and scheme
`C.p₀.scheme`), reduced at a limit `β` (`Knight/ReductReferenceContext.lean`).  The request is
served by an extension domain `D` on `C.m + 1` points together with reduced projected
correctness: every relevant coface `q` of the reduced context with domain `D` satisfies
`typeMap (onePointProj C.proj) q = some P`.  This module identifies what that target forces,
before any rows are chosen.

**1. The required domain and visible face** (`face_of_typeMap_eq_some`,
`typeMap_eq_some_iff_labels`): a projection to `P` along `f` exists only if the face
`univ.image f` is visible in the domain and the domain restricts *as a domain with semantics* to
`P.scheme` there — the request pins `D`'s plan on the request face and the rows of every cell on
it, not just labels.  Given that, projected correctness is exactly the cellwise statement: every
cell of the face reads `P`'s label at the corresponding cell (`toCell`).  **Geometry**
(`exists_pivot_outside_root`): if the request face is proper, the domain's plan has pivots
`last` and an old point `b` outside the root, and `univ.erase b` is a visible face of the
**context's own plan** — a necessary condition on the context, read off `IsPlan.pivot_pair`.

**2. Exact below `β`, at least `β` above** (`truncExt_eq_iff_of_bound`, `reduced_label_iff`):
a stage-`β` request label is either `< β` or `⊤`; an upstairs coface meets it after reduction
exactly when its label is literally the requested value (the `< β` case) or is **at least `β`**
(the `⊤` case).  So the request splits its cells into exact requirements and lower-bound
requirements, and the block-`β` representative (which reduces to `⊤`) certifies only the latter;
exact low readback must go through genuinely lower representatives (`reduct_rep_exact`).

**3. What follows from the realized context** (`projection_root_face`,
`request_root_compatible`): for every coface of the reduced context, the root part of its
projection is the realized reduced root — the labels of the request's cells on the root face are
forced by the context alone, whatever `D` is, and a request whose root face is not the reduced
root is unservable.  The cells containing the fresh point are the only ones that need the
mechanism, and none of them follows from the reference data without rows: the reference data
constrain labellings only through the controller rows that transform onto them.

## The audit: the smallest legal extension, and where it stops

The smallest candidate is a one-point extension of `C.p₀.scheme` whose plan is the step with
pivots `last` and `castSucc b` (`IsPlan.step`): the pushed context plan on the old face, a plan
`R` on `univ.erase (castSucc b)` containing the request face with the request's plan and
agreeing with the context's plan on `(univ.erase last).erase (castSucc b)`, and the full domain.
Its cells are the old cells (old rows, by the face equation), the request-face cells (the
request's rows, by the face equation), and one cell per remaining graded pair of the plan —
in particular the full-scope controllers `(univ, k)`.

**Geometry first.**  `R` is an amalgam of two support plans along the common face
`univ.image C.proj`.  The library's one-point extension (`isPlan_extend_one`,
`Plan.extendOnePlan`) adds a point along a fixed branch; the amalgam of a whole plan with a
prescribed one-point plan over one of its visible faces is `IsPlan.attach_one_over_face`
(`AmalgamationPlan/PlanAttachment.lean`), from the two plans and their agreement on the shared
face — so the geometry is supplied from its stated premises, and the pivot lemma above is a
necessary-condition check on the result, not a further hypothesis.  Instantiating it on the
actual context and request is the next step; it is verified before rows.

**Then the rows.**  With the plan in hand, every old and request-face row is fixed by the two
face equations, and the **first genuinely new obligation** is the rows of the new cells — the
full-scope controllers and any new mixed proper scopes, possibly several cells at one graded
index (one cell per remaining index is index completeness, not semantic adequacy): they must be
consistent with both the context's rows and the request's rows (mixed locality across the two
faces), correct for the reference data (equality form on the exact requests, inequality form on
the lower-bound requests) so that `ReadbackInputs.readback` and `CutoffBound.readback_top` read
every fresh cell back, and bountiful for **every** permitted labelling of the old and request
faces — the quantifier that fixed-inventory constructions discharged by hand (the coupled
semantics' no-go and single-row repair) and that no theorem in the repository discharges for a
domain given only as a scheme with rows.  Nothing here replaces
the context by the fixed coupled example, demands upstairs uniqueness, or adds a supply record.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization AmalgamationPlan Value ExtOrd
open CellScheme.restrictFace (toCell)

universe w

/-! ## Exact below `β`, at least `β` above -/

section LabelSplit

variable {β : Ordinal.{0}}

/-- A stage-`β` label `y` is met by the reduction of `x` exactly when `y = ⊤` and `x ≥ β`, or
`y < β` and `x = y`. -/
theorem truncExt_eq_iff_of_bound {x y : ExtOrd} (hy : y < ofOrd β ∨ y = ⊤) :
    truncExt β x = y ↔ (y = ⊤ ∧ ofOrd β ≤ x) ∨ (y < ofOrd β ∧ x = y) := by
  rcases hy with hy | rfl
  · have hne : y ≠ ⊤ := ne_top_of_lt hy
    constructor
    · intro h
      right
      refine ⟨hy, ?_⟩
      rcases ExtOrd.cases x with rfl | rfl | ⟨δ, rfl⟩
      · rw [truncExt_bot] at h; exact h
      · rw [truncExt_top] at h; exact absurd h.symm hne
      · rcases lt_or_ge δ β with hδ | hδ
        · rwa [truncExt_ofOrd_of_lt hδ] at h
        · rw [truncExt_ofOrd_of_le hδ] at h; exact absurd h.symm hne
    · rintro (⟨h, -⟩ | ⟨-, rfl⟩)
      · exact absurd h hne
      · exact truncExt_eq_self_of_lt hy
  · constructor
    · intro h
      left
      refine ⟨rfl, ?_⟩
      rcases ExtOrd.cases x with rfl | rfl | ⟨δ, rfl⟩
      · rw [truncExt_bot] at h; exact absurd h bot_ne_top
      · exact le_top
      · rcases lt_or_ge δ β with hδ | hδ
        · rw [truncExt_ofOrd_of_lt hδ] at h; exact absurd h (ofOrd_ne_top δ)
        · exact ofOrd_le_ofOrd.mpr hδ
    · rintro (⟨-, h⟩ | ⟨h, -⟩)
      · exact truncExt_eq_top_of_le h
      · exact absurd h not_top_lt

/-- **The label split on a coface**: the reduced label of an upstairs type meets a stage-`β`
request label exactly when it is the requested value (below `β`) or at least `β` (requested
`⊤`). -/
theorem reduced_label_iff {α : Ordinal.{0}} (hβ : Order.IsSuccLimit β) (hβα : β ≤ α) {m : ℕ}
    (q : S α m) (d : Cell q.scheme.scheme) {y : ExtOrd} (hy : y < ofOrd β ∨ y = ⊤) :
    (reduceType hβ hβα q).label d = y ↔
      (y = ⊤ ∧ ofOrd β ≤ q.label d) ∨ (y < ofOrd β ∧ q.label d = y) := by
  rw [reduceType_label]
  exact truncExt_eq_iff_of_bound hy

end LabelSplit

/-! ## The required domain and visible face -/

section RequiredFace

variable {γ : Ordinal.{0}} {k m : ℕ}

/-- **The requested projection forces the domain**: a projection along `f` to `P` exists only if
the face `univ.image f` is visible in the domain and the domain (with its rows) restricts to
`P`'s domain there. -/
theorem face_of_typeMap_eq_some (f : Fin k ↪ Fin m) {q : S γ m} {P : S γ k}
    (h : typeMap f q = some P) :
    ∃ hv : Finset.univ.image f ∈ q.scheme.scheme.plan, q.scheme.restrictFace f hv = P.scheme := by
  have hv : Finset.univ.image f ∈ q.scheme.scheme.plan :=
    (typeMap_isSome_iff f q).mp (by rw [h]; rfl)
  refine ⟨hv, ?_⟩
  rw [typeMap_eq_some f q hv] at h
  exact congrArg StageType.scheme (Option.some_injective _ h)

/-- **Projected correctness, cellwise**: once the face is visible and the domains match,
`typeMap f q = some P` says exactly that every cell of the face reads `P`'s label at the
corresponding cell. -/
theorem typeMap_eq_some_iff_labels (f : Fin k ↪ Fin m) (q : S γ m) (P : S γ k)
    (hv : Finset.univ.image f ∈ q.scheme.scheme.plan)
    (hs : q.scheme.restrictFace f hv = P.scheme) :
    typeMap f q = some P ↔
      ∀ i : Cell (q.scheme.restrictFace f hv).scheme,
        q.label (toCell q.scheme.scheme f hv i) = P.label (SemScheme.castCell hs i) := by
  rw [typeMap_eq_some f q hv, Option.some_inj]
  constructor
  · rintro rfl i
    rfl
  · intro h
    obtain ⟨Ps, Pl, Pb, Pr⟩ := P
    dsimp only at hs h
    subst hs
    exact StageType.ext rfl (heq_of_eq (funext fun i => h i))

end RequiredFace

/-! ## The root part of every projection is the realized reduced root -/

section RootPart

variable {M : Type w} {α β : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} (C : ReferenceContext R t reqs) (hβ : β ≤ α)

theorem castSucc_trans_onePointProj {k m : ℕ} (e : Fin k ↪ Fin m) :
    Fin.castSuccEmb.trans (onePointProj e) = e.trans Fin.castSuccEmb :=
  Function.Embedding.ext fun i => onePointProj_castSucc e i

/-- **Realized cofaces of the reduced context are cofaces** (exact consistency of the reduct). -/
theorem ReferenceContext.reduct_isCoface_of_eval (hM : R.IsModel) {y : M}
    (hy : y ∉ Set.range C.ctx) {q' : S β.1 (C.m + 1)}
    (hq' : (R.reduct hβ).eval (snoc C.ctx y hy) = some q') : IsCoface (C.reducedType hβ) q' :=
  isCoface_of_consistent (hM.consistent_reduct hβ) (C.reduct_eval_ctx hβ) hq'

/-- **The root part of any projection is the realized reduced root**: for every coface `q'` of
the reduced context and every projection `P'` of it along `onePointProj C.proj`, the initial
face of `P'` is the reduction of the root's type.  The labels of a request on the root face are
thus forced by the context alone, whatever the extension domain. -/
theorem ReferenceContext.projection_root_face (hM : R.IsModel) {p : S α.1 n}
    (hp : R.eval t = some p) {q' : S β.1 (C.m + 1)} (hc : IsCoface (C.reducedType hβ) q')
    {P' : S β.1 (n + 1)} (hP' : typeMap (onePointProj C.proj) q' = some P') :
    typeMap Fin.castSuccEmb P' = some (reduceType β.2 hβ p) := by
  rw [typeMap_trans _ _ q' P' hP', castSucc_trans_onePointProj,
    ← typeMap_trans _ _ q' _ hc]
  exact C.reduct_root_face hβ hM hp

/-- **A servable request has the reduced root as its initial face**: if some coface of the
reduced context projects to `P`, then `P`'s root face is the reduction of the root's type.  A
request violating this is unservable by any extension domain. -/
theorem ReferenceContext.request_root_compatible (hM : R.IsModel) {p : S α.1 n}
    (hp : R.eval t = some p) {P : S β.1 (n + 1)}
    (h : ∃ q' : S β.1 (C.m + 1), IsCoface (C.reducedType hβ) q' ∧
      typeMap (onePointProj C.proj) q' = some P) :
    typeMap Fin.castSuccEmb P = some (reduceType β.2 hβ p) := by
  obtain ⟨q', hc, hP⟩ := h
  exact C.projection_root_face hβ hM hp hc hP

end RootPart

/-! ## Geometry: the request face forces a pivot of the context's plan outside the root -/

section Geometry

variable {m : ℕ}

theorem image_castSuccEmb_univ :
    (Finset.univ : Finset (Fin m)).image Fin.castSuccEmb =
      (Finset.univ : Finset (Fin (m + 1))).erase (Fin.last m) := by
  ext x
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_erase, and_true,
    Fin.castSuccEmb_apply]
  exact Fin.exists_castSucc_eq

theorem erase_erase_eq_image_erase (b : Fin m) :
    ((Finset.univ : Finset (Fin (m + 1))).erase (Fin.last m)).erase (Fin.castSucc b) =
      ((Finset.univ : Finset (Fin m)).erase b).image Fin.castSuccEmb := by
  ext x
  simp only [Finset.mem_erase, Finset.mem_univ, and_true, Finset.mem_image,
    Fin.castSuccEmb_apply]
  constructor
  · rintro ⟨hxb, hxl⟩
    obtain ⟨y, rfl⟩ := Fin.exists_castSucc_eq.mpr hxl
    exact ⟨y, fun e => hxb (e ▸ rfl), rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨fun e => hy (Fin.castSucc_injective _ e), (Fin.castSucc_lt_last y).ne⟩

/-- **The request face forces a pivot of the context's plan outside the root**: if a domain on
`m + 1` points extends `p₀`'s domain and the request face `univ.image (onePointProj e)` is a
proper visible face, then the plan's pivots are `last` and an old point `b` outside the range of
`e`, and `univ.erase b` is a visible face of the context's own plan. -/
theorem exists_pivot_outside_root {k : ℕ} (e : Fin k ↪ Fin m) {γ : Ordinal.{0}} {p₀ : S γ m}
    {D : SemScheme (m + 1)} (hD : ExtendsDomain p₀ D) (hm : 1 ≤ m)
    (hF : Finset.univ.image (onePointProj e) ∈ D.scheme.plan)
    (hne : Finset.univ.image (onePointProj e) ≠ Finset.univ) :
    ∃ b : Fin m, b ∉ Set.range e ∧ Finset.univ.erase b ∈ p₀.scheme.scheme.plan := by
  classical
  have hcard : 2 ≤ (Finset.univ : Finset (Fin (m + 1))).card := by
    rw [Finset.card_univ, Fintype.card_fin]; omega
  obtain ⟨a, b, -, -, hab, hmax, hboth, hfull⟩ := D.scheme.isPlan.pivot_pair hcard
  have hO : (Finset.univ : Finset (Fin (m + 1))).erase (Fin.last m) ∈ D.scheme.plan := by
    rw [← image_castSuccEmb_univ]; exact hD.visible
  have hlast : Fin.last m = a ∨ Fin.last m = b :=
    (hmax (Fin.last m) (Finset.mem_univ _)).mp hO
  have hlastF : Fin.last m ∈ Finset.univ.image (onePointProj e) :=
    Finset.mem_image.mpr ⟨Fin.last k, Finset.mem_univ _, onePointProj_last e⟩
  -- the other pivot `c`
  obtain ⟨c, hcl, hcmem, hcF⟩ : ∃ c : Fin (m + 1), c ≠ Fin.last m ∧
      ((Finset.univ : Finset (Fin (m + 1))).erase (Fin.last m)).erase c ∈ D.scheme.plan ∧
      c ∉ Finset.univ.image (onePointProj e) := by
    rcases hlast with rfl | rfl
    · refine ⟨b, hab.symm, hboth, fun hbF => hne (hfull _ hF hlastF hbF)⟩
    · refine ⟨a, hab, ?_, fun haF => hne (hfull _ hF haF hlastF)⟩
      rwa [Finset.erase_right_comm]
  obtain ⟨b', rfl⟩ := Fin.exists_castSucc_eq.mpr hcl
  refine ⟨b', ?_, ?_⟩
  · rintro ⟨j, hj⟩
    apply hcF
    exact Finset.mem_image.mpr ⟨Fin.castSucc j, Finset.mem_univ _,
      by rw [onePointProj_castSucc, hj]⟩
  · rw [erase_erase_eq_image_erase] at hcmem
    have := (CellScheme.mem_restrictFace_plan D.scheme Fin.castSuccEmb hD.visible).mpr hcmem
    have hplan : (D.scheme.restrictFace Fin.castSuccEmb hD.visible).plan =
        p₀.scheme.scheme.plan :=
      congrArg (fun X : SemScheme m => X.scheme.plan) hD.restrict
    rw [hplan] at this
    exact this

end Geometry

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.RequestAttachment
section _Consolidated_002

/-! # The common plan of the actual context and one requested one-point extension

`IsPlan.attach_one_over_face` (`AmalgamationPlan/PlanAttachment.lean`) attaches a prescribed
one-point plan over a visible face of a plan, retaining both plans literally.  This module
instantiates it on the actual model-produced reference context `C` and a requested reduced
one-point type `P` over the root:

* the **context plan** is embedded on the old coordinates (`Fin.castSuccEmb`);
* the **request plan** is embedded on the root coordinates plus the fresh point
  (`onePointProj C.proj`), its domain being the root face plus `last`
  (`univ_image_onePointProj`);
* their **agreement on the shared root face** is derived from the request's root compatibility
  (`typeMap castSucc P = some (reduce p)`) and the context's exact consistency
  (`typeMap C.proj C.p₀ = some p`): both restrict to the root's own plan, pushed
  (`plan_of_typeMap_eq_some`, `restrictPlan_image`);
* the result (`exists_common_plan`) is a support plan on all `C.m + 1` points in which the old
  face and the request face are visible and carry the context's and the request's plans
  **exactly** (`restrictPlan` equalities); in the form the explicit one-point extension of cell
  schemes consumes, `common_plan_hface`.

The pivot lemma (`exists_pivot_outside_root`) remains a necessary-condition check on any such
plan; it is not a hypothesis here — the attachment theorem supplies the geometry from the two
plans and their agreement.  For a whole finite candidate envelope rather than one fresh point,
`IsPlan.amalgamate` (#344) attaches two support plans agreeing on a common visible overlap on
their literal union; the one-point form is what one requested projection needs.

**The cell inventory** (`requestInventory`, over the common plan, by the explicit one-point
extension `CellScheme.extendOneWith`): the old cells, the request's **fresh cells** (those
containing the fresh point, pushed along `onePointProj e`), and one cell per **remaining graded
index** — in the plan, containing the fresh point, not inside the request face.  It is complete
(`requestInventory_complete`, from the context's and the request's completeness), its old face
is literally the context's domain (`requestInventory_old_face`), its request face is visible
and carries the request's plan (`requestInventory_request_face`), each fresh request cell sits
at its pushed graded index (`cell_freshCell`, injectively), and every cell is an old cell, a
fresh request cell, or a remaining-index cell (`requestInventory_cases`); the fresh request
cells are visible on the request face, the remaining-index cells are not, and an old cell is
visible on the request face exactly when it is visible on the root face of the context
(`scope_castAdd_subset_iff`).  Over the actual context and request:
`ReferenceContext.exists_requestInventory`, and the **shared root with rows**
(`ReferenceContext.shared_root`): the context's domain restricted to the root face and the
request's domain restricted to its initial face are both the root's domain, rows included, so
the rows the two faces prescribe agree on the shared root.

## Where this stops: the first genuinely new mixed-semantic obligation

The rows of the old cells and of the request's fresh cells are prescribed by the two faces (the
old face literally; the request face through the fresh-cell embedding and the shared root), and
they agree where both apply.  Not prescribed by anything are the rows of the **remaining-index
cells**: the full-scope controllers `(univ, k)` and every new mixed proper scope containing the
fresh point outside the request face.  Their rows must be consistent with the context's rows
and with the request's rows at once (mixed locality across the two faces), correct for the
reference data (equality on the exact requests, inequality on the lower-bound requests), and
bountiful for **every** permitted labelling of the two faces.  Two qualifications are part of
the obligation, not resolved by the inventory: one cell per remaining index is index
completeness, not semantic adequacy — owned witnesses or availability may require several cells
at one index — and the mixed proper scopes need the same work as the full-scope controllers.
`ReducedDeterminingProbe` (#343) is a template for a small determining set of probes; its proof
uses the fixed repaired scheme and does not transfer to this inventory.  No supply record is
added; nothing replaces the context by the fixed coupled example.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization AmalgamationPlan Value ExtOrd

universe w

/-! ## Plans of faces -/

section PlanImage

/-- Restriction commutes with the image along an injection. -/
theorem restrictPlan_image {ι κ : Type*} [DecidableEq ι] [DecidableEq κ] (g : ι ↪ κ)
    (S : Finset (Finset ι)) (T : Finset ι) :
    Plan.restrictPlan (S.image (Finset.image g)) (T.image g) =
      (Plan.restrictPlan S T).image (Finset.image g) := by
  ext U
  simp only [Plan.restrictPlan, Finset.mem_inter, Finset.mem_powerset, Finset.mem_image]
  constructor
  · rintro ⟨⟨V, hV, rfl⟩, hsub⟩
    exact ⟨V, ⟨hV, (Finset.image_subset_image_iff g.injective).mp hsub⟩, rfl⟩
  · rintro ⟨V, ⟨hV, hVT⟩, rfl⟩
    exact ⟨⟨V, hV, rfl⟩, Finset.image_subset_image hVT⟩

variable {k m : ℕ}

/-- The image of a restricted scheme's plan is the restriction of the plan to the face. -/
theorem image_restrictFace_plan (D : CellScheme (ι := Fin m) Finset.univ) (f : Fin k ↪ Fin m)
    (hr : Finset.univ.image f ∈ D.plan) :
    (D.restrictFace f hr).plan.image (Finset.image f) =
      Plan.restrictPlan D.plan (Finset.univ.image f) := by
  ext S
  simp only [Finset.mem_image, CellScheme.mem_restrictFace_plan D f hr, Plan.restrictPlan,
    Finset.mem_inter, Finset.mem_powerset]
  constructor
  · rintro ⟨T, hT, rfl⟩
    exact ⟨hT, Finset.image_subset_image (Finset.subset_univ T)⟩
  · rintro ⟨hS, hsub⟩
    obtain ⟨T, -, rfl⟩ := Finset.subset_image_iff.mp hsub
    exact ⟨T, hS, rfl⟩

/-- **The plan of a projection**: if `q` projects along `f` to `P`, then `P`'s plan, pushed
along `f`, is the restriction of `q`'s plan to the face. -/
theorem plan_of_typeMap_eq_some {γ : Ordinal.{0}} (f : Fin k ↪ Fin m) {q : S γ m} {P : S γ k}
    (h : typeMap f q = some P) :
    P.scheme.scheme.plan.image (Finset.image f) =
      Plan.restrictPlan q.scheme.scheme.plan (Finset.univ.image f) := by
  obtain ⟨hv, hs⟩ := face_of_typeMap_eq_some f h
  rw [← image_restrictFace_plan q.scheme.scheme f hv]
  have : (q.scheme.restrictFace f hv).scheme.plan = P.scheme.scheme.plan :=
    congrArg (fun X : SemScheme k => X.scheme.plan) hs
  rw [← this]
  rfl

theorem univ_image_onePointProj (e : Fin k ↪ Fin m) :
    (Finset.univ : Finset (Fin (k + 1))).image (onePointProj e) =
      Finset.univ.image (e.trans Fin.castSuccEmb) ∪ {Fin.last m} := by
  ext x
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_union, Finset.mem_singleton]
  constructor
  · rintro ⟨i, rfl⟩
    induction i using Fin.lastCases with
    | last => exact Or.inr (onePointProj_last e)
    | cast i => exact Or.inl ⟨i, (onePointProj_castSucc e i).symm⟩
  · rintro (⟨i, rfl⟩ | rfl)
    · exact ⟨Fin.castSucc i, onePointProj_castSucc e i⟩
    · exact ⟨Fin.last k, onePointProj_last e⟩

theorem image_castSuccEmb_union_last :
    (Finset.univ : Finset (Fin m)).image Fin.castSuccEmb ∪ {Fin.last m} = Finset.univ := by
  rw [image_castSuccEmb_univ, Finset.union_comm, ← Finset.insert_eq,
    Finset.insert_erase (Finset.mem_univ _)]

end PlanImage

/-! ## The common plan over the actual context -/

section Attach

variable {M : Type w} {α β : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} (C : ReferenceContext R t reqs) (hβ : β ≤ α)

/-- **The root face is visible in the context** (exact consistency of the model). -/
theorem ReferenceContext.typeMap_proj (hM : R.IsModel) {p : S α.1 n} (hp : R.eval t = some p) :
    typeMap C.proj C.p₀ = some p := by
  have h := hM.consistent C.ctx C.p₀ C.proj C.eval_ctx
  rw [C.proj_ctx, hp] at h
  exact h.symm

/-- **The common plan**: a support plan on the context's points plus the fresh point in which
the old face carries the context's plan and the request face carries the request's plan,
both exactly.  From `IsPlan.attach_one_over_face`, with the agreement on the shared root face
derived from the request's root compatibility and the context's exact consistency. -/
theorem ReferenceContext.exists_common_plan (hM : R.IsModel) {p : S α.1 n}
    (hp : R.eval t = some p) {P : S β.1 (n + 1)}
    (hroot : typeMap Fin.castSuccEmb P = some (reduceType β.2 hβ p)) :
    ∃ Rp : Finset (Finset (Fin (C.m + 1))), Plan.IsPlan Finset.univ Rp ∧
      Finset.univ.image Fin.castSuccEmb ∈ Rp ∧
      Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
        C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb) ∧
      Finset.univ.image (onePointProj C.proj) ∈ Rp ∧
      Plan.restrictPlan Rp (Finset.univ.image (onePointProj C.proj)) =
        P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj)) := by
  classical
  -- the context plan on the old coordinates
  have hP : Plan.IsPlan (Finset.univ.image Fin.castSuccEmb)
      (C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb)) :=
    Plan.isPlan_image _ C.p₀.scheme.scheme.isPlan
  have hpt := C.typeMap_proj hM hp
  obtain ⟨hvroot, -⟩ := face_of_typeMap_eq_some C.proj hpt
  -- the root face, on the old coordinates
  have hcomp : ((Finset.univ : Finset (Fin n)).image C.proj).image Fin.castSuccEmb =
      Finset.univ.image (C.proj.trans Fin.castSuccEmb) := by
    rw [Finset.image_image]; rfl
  have hB : Finset.univ.image (C.proj.trans Fin.castSuccEmb) ∈
      C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb) :=
    Finset.mem_image.mpr ⟨Finset.univ.image C.proj, hvroot, hcomp⟩
  have hx : Fin.last C.m ∉ (Finset.univ : Finset (Fin C.m)).image Fin.castSuccEmb := by
    rw [image_castSuccEmb_univ]; exact Finset.notMem_erase _ _
  -- the request plan on the root coordinates plus the fresh point
  have hQ : Plan.IsPlan (Finset.univ.image (C.proj.trans Fin.castSuccEmb) ∪ {Fin.last C.m})
      (P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj))) := by
    rw [← univ_image_onePointProj]
    exact Plan.isPlan_image _ P.scheme.scheme.isPlan
  obtain ⟨hvP, -⟩ := face_of_typeMap_eq_some Fin.castSuccEmb hroot
  have hcomp' : ((Finset.univ : Finset (Fin n)).image Fin.castSuccEmb).image (onePointProj C.proj)
      = Finset.univ.image (C.proj.trans Fin.castSuccEmb) := by
    rw [Finset.image_image]
    congr 1
    funext i
    exact onePointProj_castSucc C.proj i
  have hBQ : Finset.univ.image (C.proj.trans Fin.castSuccEmb) ∈
      P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj)) :=
    Finset.mem_image.mpr ⟨Finset.univ.image Fin.castSuccEmb, hvP, hcomp'⟩
  -- agreement on the shared root face: both restrict to the root's plan, pushed
  have hL : Plan.restrictPlan (P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj)))
        (Finset.univ.image (C.proj.trans Fin.castSuccEmb)) =
      p.scheme.scheme.plan.image (Finset.image (C.proj.trans Fin.castSuccEmb)) := by
    rw [← hcomp', restrictPlan_image, ← plan_of_typeMap_eq_some Fin.castSuccEmb hroot,
      Finset.image_image]
    change p.scheme.scheme.plan.image
      (Finset.image (onePointProj C.proj) ∘ Finset.image Fin.castSuccEmb) = _
    congr 1
    funext V
    change (V.image Fin.castSuccEmb).image (onePointProj C.proj) = _
    rw [Finset.image_image]
    congr 1
    funext i
    exact onePointProj_castSucc C.proj i
  have hR' : Plan.restrictPlan (C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb))
        (Finset.univ.image (C.proj.trans Fin.castSuccEmb)) =
      p.scheme.scheme.plan.image (Finset.image (C.proj.trans Fin.castSuccEmb)) := by
    rw [← hcomp, restrictPlan_image, ← plan_of_typeMap_eq_some C.proj hpt, Finset.image_image]
    congr 1
    funext V
    change (V.image C.proj).image Fin.castSuccEmb = _
    rw [Finset.image_image]
    rfl
  have hres := hL.trans hR'.symm
  obtain ⟨Rp, hR, hAR, hRA, hBR, hRB⟩ := hP.attach_one_over_face hB hx hQ hBQ hres
  rw [image_castSuccEmb_union_last] at hR
  rw [← univ_image_onePointProj] at hBR hRB
  exact ⟨Rp, hR, hAR, hRA, hBR, hRB⟩

/-- The retained old face, in the form the explicit one-point extension of cell schemes
consumes: a face of the context's points is visible in the common plan exactly when it is
visible in the context's plan. -/
theorem common_plan_hface {m : ℕ} {Rp : Finset (Finset (Fin (m + 1)))}
    {P₀ : Finset (Finset (Fin m))}
    (hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
      P₀.image (Finset.image Fin.castSuccEmb)) :
    ∀ B : Finset (Fin m), B.image Fin.castSuccEmb ∈ Rp ↔ B ∈ P₀ := by
  intro B
  have hsub : B.image Fin.castSuccEmb ⊆ Finset.univ.image Fin.castSuccEmb :=
    Finset.image_subset_image (Finset.subset_univ B)
  constructor
  · intro h
    have : B.image Fin.castSuccEmb ∈ Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) :=
      Finset.mem_inter.mpr ⟨h, Finset.mem_powerset.mpr hsub⟩
    rw [hRA, Finset.mem_image] at this
    obtain ⟨B', hB', e⟩ := this
    rwa [(Finset.image_injective Fin.castSuccEmb.injective) e] at hB'
  · intro h
    have : B.image Fin.castSuccEmb ∈ Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) := by
      rw [hRA]; exact Finset.mem_image_of_mem _ h
    exact (Finset.mem_inter.mp this).1

end Attach

/-! ## The cell inventory: old cells, the request's fresh cells, one cell per remaining index

`requestInventory` is the explicit one-point extension (`CellScheme.extendOneWith`) of the
context scheme `X` along the common plan, with two kinds of new cells: the request's **fresh
cells** (those containing the fresh point, pushed along `onePointProj e`) and one cell per
remaining graded index of the plan that contains the fresh point but is **not** inside the
request face (`OutsideIndex`).  Index completeness is by construction; the old face is literal;
the request face carries the request's plan and each fresh request cell sits at its pushed
graded index.  What this does **not** decide is semantic adequacy at the outside indices:
whether one cell per index suffices, and which rows those cells carry. -/

section Inventory

open CellScheme
open CellScheme.restrictFace (pushGraded)

variable {m n : ℕ} (X : CellScheme (ι := Fin m) Finset.univ)
  (Y : CellScheme (ι := Fin (n + 1)) Finset.univ) (e : Fin n ↪ Fin m)
  (Rp : Finset (Finset (Fin (m + 1)))) (hR : Plan.IsPlan Finset.univ Rp)
  (hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb))
  (hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e)))

/-- The request's fresh cells: those whose scope contains the fresh point. -/
abbrev FreshReq : Type := {c : Cell Y // Fin.last n ∈ Y.scope c}

/-- The remaining graded indices: in the common plan, containing the fresh point, not inside the
request face. -/
abbrev OutsideIndex : Type :=
  {BJ : Finset (Fin (m + 1)) × ℕ // BJ ∈ (Plan.gradedPlan Rp).filter
    (fun BJ => Fin.last m ∈ BJ.1 ∧ ¬ BJ.1 ⊆ Finset.univ.image (onePointProj e))}

/-- The new cells' graded indices. -/
def newIndex : FreshReq Y ⊕ OutsideIndex e Rp → Finset (Fin (m + 1)) × ℕ
  | Sum.inl c => pushGraded (onePointProj e) (Y.cell c.1)
  | Sum.inr BJ => BJ.1

include hRB in
theorem newIndex_mem (x : FreshReq Y ⊕ OutsideIndex e Rp) :
    newIndex Y e Rp x ∈ Plan.gradedPlan Rp := by
  classical
  rcases x with c | BJ
  · have hmem : (Y.scope c.1).image (onePointProj e) ∈ Rp := by
      have : (Y.scope c.1).image (onePointProj e) ∈
          Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) := by
        rw [hRB]; exact Finset.mem_image_of_mem _ (Y.scope_mem_plan c.1)
      exact (Finset.mem_inter.mp this).1
    have h := Plan.mem_gradedPlan.mp (Y.cell_mem c.1)
    refine Plan.mem_gradedPlan.mpr ⟨hmem, h.2.1, ?_⟩
    change (Y.cell c.1).2 ≤ ((Y.cell c.1).1.image (onePointProj e)).card
    rw [Finset.card_image_of_injective _ (onePointProj e).injective]
    exact h.2.2
  · exact (Finset.mem_filter.mp BJ.2).1

theorem newIndex_last (x : FreshReq Y ⊕ OutsideIndex e Rp) :
    Fin.last m ∈ (newIndex Y e Rp x).1 := by
  rcases x with c | BJ
  · exact Finset.mem_image.mpr ⟨Fin.last n, c.2, onePointProj_last e⟩
  · exact (Finset.mem_filter.mp BJ.2).2.1

/-- **The cell inventory** over the common plan. -/
noncomputable def requestInventory : CellScheme (ι := Fin (m + 1)) Finset.univ :=
  extendOneWith X Rp hR (common_plan_hface hRA) (newIndex Y e Rp) (newIndex_mem Y e Rp hRB)

variable {X Y e Rp hR hRA hRB}

theorem requestInventory_plan : (requestInventory X Y e Rp hR hRA hRB).plan = Rp := rfl

/-- The fresh point of the request face comes only from the request's fresh point. -/
theorem last_mem_of_mem_image {S : Finset (Fin (n + 1))}
    (h : Fin.last m ∈ S.image (onePointProj e)) : Fin.last n ∈ S := by
  obtain ⟨i, hi, hgi⟩ := Finset.mem_image.mp h
  induction i using Fin.lastCases with
  | last => exact hi
  | cast i =>
    rw [onePointProj_castSucc] at hgi
    exact absurd hgi (Fin.castSucc_ne_last _)

/-- **Index completeness**, from the context's and the request's. -/
theorem requestInventory_complete (hX : X.IsComplete) (hY : Y.IsComplete) :
    (requestInventory X Y e Rp hR hRA hRB).IsComplete := by
  classical
  refine IsComplete.extendOneWith hX fun BJ hBJ hlast => ?_
  by_cases hF : BJ.1 ⊆ Finset.univ.image (onePointProj e)
  · -- inside the request face: a fresh request cell at that index
    have h := Plan.mem_gradedPlan.mp hBJ
    have hmem : BJ.1 ∈ Y.plan.image (Finset.image (onePointProj e)) := by
      rw [← hRB]
      exact Finset.mem_inter.mpr ⟨h.1, Finset.mem_powerset.mpr hF⟩
    obtain ⟨S, hS, hSB⟩ := Finset.mem_image.mp hmem
    obtain ⟨c, hc⟩ := hY (S, BJ.2) (Plan.mem_gradedPlan.mpr ⟨hS, h.2.1, by
      have := h.2.2
      rwa [← hSB, Finset.card_image_of_injective _ (onePointProj e).injective] at this⟩)
    refine ⟨Sum.inl ⟨c, ?_⟩, ?_⟩
    · change Fin.last n ∈ (Y.cell c).1
      rw [hc]
      exact last_mem_of_mem_image (hSB.symm ▸ hlast)
    · change pushGraded (onePointProj e) (Y.cell c) = BJ
      rw [hc]
      exact Prod.ext hSB rfl
  · exact ⟨Sum.inr ⟨BJ, Finset.mem_filter.mpr ⟨hBJ, hlast, hF⟩⟩, rfl⟩

/-- **The old face is literal.** -/
theorem requestInventory_old_face :
    (requestInventory X Y e Rp hR hRA hRB).restrictFace Fin.castSuccEmb extendOneWith_visible
      = X :=
  restrictFace_extendOneWith (newIndex_last Y e Rp)

/-- **The request face is visible and carries the request's plan.** -/
theorem requestInventory_request_face :
    Finset.univ.image (onePointProj e) ∈ (requestInventory X Y e Rp hR hRA hRB).plan ∧
      Plan.restrictPlan (requestInventory X Y e Rp hR hRA hRB).plan
        (Finset.univ.image (onePointProj e)) = Y.plan.image (Finset.image (onePointProj e)) := by
  refine ⟨?_, hRB⟩
  have : Finset.univ.image (onePointProj e) ∈
      Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) := by
    rw [hRB]
    exact Finset.mem_image_of_mem _ Y.isPlan.domain_mem
  exact (Finset.mem_inter.mp this).1

/-- The request's fresh cells, as cells of the inventory. -/
noncomputable def freshCell (c : FreshReq Y) : Cell (requestInventory X Y e Rp hR hRA hRB) :=
  Fin.natAdd X.card (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp) (Sum.inl c))

/-- The remaining-index cells. -/
noncomputable def outsideCell (b : OutsideIndex e Rp) :
    Cell (requestInventory X Y e Rp hR hRA hRB) :=
  Fin.natAdd X.card (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp) (Sum.inr b))

/-- **Each fresh request cell sits at its pushed graded index.** -/
theorem cell_freshCell (c : FreshReq Y) :
    (requestInventory X Y e Rp hR hRA hRB).cell (freshCell c) =
      pushGraded (onePointProj e) (Y.cell c.1) := by
  unfold freshCell requestInventory
  rw [extendOneWith_cell_natAdd, Equiv.symm_apply_apply]
  rfl

theorem cell_outsideCell (b : OutsideIndex e Rp) :
    (requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b) = b.1 := by
  unfold outsideCell requestInventory
  rw [extendOneWith_cell_natAdd, Equiv.symm_apply_apply]
  rfl

theorem freshCell_injective :
    Function.Injective (freshCell (hR := hR) (hRA := hRA) (hRB := hRB) :
      FreshReq Y → Cell (requestInventory X Y e Rp hR hRA hRB)) := by
  intro c c' h
  unfold freshCell at h
  have := Fin.natAdd_injective _ _ h
  exact Sum.inl_injective ((Fintype.equivFin _).injective this)

/-- **Every cell** is an old cell, a fresh request cell, or a remaining-index cell. -/
theorem requestInventory_cases (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    (∃ i : Cell X, d = Fin.castAdd _ i) ∨ (∃ c, d = freshCell c) ∨ ∃ b, d = outsideCell b := by
  induction d using Fin.addCases with
  | left i => exact Or.inl ⟨i, rfl⟩
  | right j =>
    rcases hx : (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp)).symm j with c | b
    · refine Or.inr (Or.inl ⟨c, ?_⟩)
      unfold freshCell
      rw [← hx, Equiv.apply_symm_apply]
    · refine Or.inr (Or.inr ⟨b, ?_⟩)
      unfold outsideCell
      rw [← hx, Equiv.apply_symm_apply]

/-- A fresh request cell is visible on the request face. -/
theorem scope_freshCell_subset (c : FreshReq Y) :
    (requestInventory X Y e Rp hR hRA hRB).scope (freshCell c) ⊆
      Finset.univ.image (onePointProj e) := by
  change ((requestInventory X Y e Rp hR hRA hRB).cell (freshCell c)).1 ⊆ _
  rw [cell_freshCell]
  exact Finset.image_subset_image (Finset.subset_univ _)

/-- A remaining-index cell is **not** visible on the request face. -/
theorem scope_outsideCell_not_subset (b : OutsideIndex e Rp) :
    ¬ (requestInventory X Y e Rp hR hRA hRB).scope (outsideCell b) ⊆
      Finset.univ.image (onePointProj e) := by
  change ¬ ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)).1 ⊆ _
  rw [cell_outsideCell]
  exact (Finset.mem_filter.mp b.2).2.2

/-- An old cell is visible on the request face exactly when it is visible on the root face of
the context. -/
theorem scope_castAdd_subset_iff (i : Cell X) :
    (requestInventory X Y e Rp hR hRA hRB).scope (Fin.castAdd _ i) ⊆
        Finset.univ.image (onePointProj e) ↔
      X.scope i ⊆ Finset.univ.image e := by
  unfold requestInventory
  rw [extendOneWith_scope_castAdd]
  constructor
  · intro h x hx
    have hmem := h (Finset.mem_image_of_mem _ hx)
    obtain ⟨y, -, hy⟩ := Finset.mem_image.mp hmem
    induction y using Fin.lastCases with
    | last =>
      rw [onePointProj_last] at hy
      exact absurd hy.symm (Fin.castSucc_ne_last x)
    | cast y =>
      rw [onePointProj_castSucc] at hy
      have hyx : e y = x := Fin.castSucc_injective _ (hy.trans (Fin.castSuccEmb_apply x))
      exact Finset.mem_image.mpr ⟨y, Finset.mem_univ _, hyx⟩
  · intro h x hx
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp (h hy)
    exact Finset.mem_image.mpr ⟨Fin.castSucc z, Finset.mem_univ _, onePointProj_castSucc e z⟩

end Inventory

/-! ## Over the actual context -/

section Actual

open CellScheme
open CellScheme.restrictFace (pushGraded)

variable {M : Type w} {α β : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} (C : ReferenceContext R t reqs) (hβ : β ≤ α)

/-- **The shared root, with rows**: the context's domain restricted to the root face and the
request's domain restricted to its initial face are both the root's domain — as domains with
semantics, rows included.  So the rows prescribed by the two faces agree on the shared root. -/
theorem ReferenceContext.shared_root (hM : R.IsModel) {p : S α.1 n} (hp : R.eval t = some p)
    {P : S β.1 (n + 1)} (hroot : typeMap Fin.castSuccEmb P = some (reduceType β.2 hβ p)) :
    (∃ hv, C.p₀.scheme.restrictFace C.proj hv = p.scheme) ∧
      ∃ hv', P.scheme.restrictFace Fin.castSuccEmb hv' = p.scheme :=
  ⟨face_of_typeMap_eq_some C.proj (C.typeMap_proj hM hp),
    face_of_typeMap_eq_some Fin.castSuccEmb hroot⟩

/-- **The inventory over the actual context and request**: a complete cell scheme on the
context's points plus the fresh point, whose old face is literally the context's domain, whose
request face is visible and carries the request's plan, and in which every fresh request cell
sits at its pushed graded index. -/
theorem ReferenceContext.exists_requestInventory (hM : R.IsModel) {p : S α.1 n}
    (hp : R.eval t = some p) {P : S β.1 (n + 1)}
    (hroot : typeMap Fin.castSuccEmb P = some (reduceType β.2 hβ p)) :
    ∃ (D : CellScheme (ι := Fin (C.m + 1)) Finset.univ)
      (hv : Finset.univ.image Fin.castSuccEmb ∈ D.plan), D.IsComplete ∧
      D.restrictFace Fin.castSuccEmb hv = C.p₀.scheme.scheme ∧
      Finset.univ.image (onePointProj C.proj) ∈ D.plan ∧
      Plan.restrictPlan D.plan (Finset.univ.image (onePointProj C.proj)) =
        P.scheme.scheme.plan.image (Finset.image (onePointProj C.proj)) ∧
      ∃ fresh : FreshReq P.scheme.scheme → Cell D, Function.Injective fresh ∧
        ∀ c, D.cell (fresh c) = pushGraded (onePointProj C.proj) (P.scheme.scheme.cell c.1) := by
  obtain ⟨Rp, hR, -, hRA, -, hRB⟩ := C.exists_common_plan hβ hM hp hroot
  refine ⟨requestInventory C.p₀.scheme.scheme P.scheme.scheme C.proj Rp hR hRA hRB,
    extendOneWith_visible, requestInventory_complete C.p₀.scheme.complete P.scheme.complete,
    requestInventory_old_face, (requestInventory_request_face).1,
    (requestInventory_request_face).2, freshCell (hR := hR) (hRA := hRA) (hRB := hRB),
    freshCell_injective, fun c => cell_freshCell c⟩

end Actual

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.RequestFaceIdentification
section _Consolidated_003

/-! # The exact identification of the request face

On the cell inventory `requestInventory` over the common plan
(`Knight/RequestAttachment.lean`), the cells visible on the request face are identified with
**all** the request's cells, not only its fresh ones: a fresh request cell is its embedding
`freshCell`; a root request cell (one not containing the fresh point) is identified through
the **shared root** — the equality of the context's restriction to the root face with the
request's restriction to its initial face — and the context's own cell map `toCell`.

* `reqCell : Cell Y → Cell (requestInventory …)` is injective (`reqCell_injective`: distinct
  request cells sharing a graded index stay distinct — index equality is not cell equality),
  lands in the cells visible on the request face (`scope_reqCell_subset`), and every visible
  cell is hit (`exists_reqCell_eq`).
* **Graded-index transport** (`cell_reqCell`): the inventory's graded index of `reqCell c` is
  the request's, pushed along `onePointProj e`.
* **Lower-domain transport** (`gradedLe_reqCell_iff`, `reqBelowEquiv`): the graded order of
  the request is the graded order of the inventory on the identified cells, and the lower set
  of a request cell corresponds bijectively to the lower set of its image.  Likewise for old
  cells (`oldBelowEquiv`): the lower set of an old cell consists of old cells.
* **The rows prescribed by both faces** (`prescribedRows`): old cells carry the context's rows,
  fresh request cells the request's rows, remaining-index cells a parameter; **literal old-face
  preservation** (`prescribedRows_old`), **request-face preservation up to the explicit
  enumeration** on fresh cells (`prescribedRows_fresh`) and on root cells through the context's
  cells (`prescribedRows_root`) — the request's row there exactly when the two faces' rows agree
  on the shared root, which is `ReferenceContext.shared_root` (rows included) over the actual
  context.
* **The first mixed scope** (section `MixedScope`): a degenerate consistent row (the mute row)
  is available but mutes the cell; the diagonal row is consistent under diagonal respect of the
  lower rows (sufficient, not an equivalence); bountifulness, realization of the prescribed
  pair, and the forced reduced projection remain three separate obligations.

Two distinctions kept throughout.  The request's **rows** are prescribed literally, but its
**labels** are prescribed after reduction: a requested `⊤` is an upstairs value at least `β`,
not a literal upstairs `⊤` (`reduced_label_iff`).  And reference-row correctness remains a
sufficient construction route for readback, not a necessary interface.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme
open CellScheme.restrictFace (toCell pushGraded gradedLe_pushGraded_iff)

/-! ## Cell transport along an equality of schemes -/

section Cast

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}

/-- Transport of a cell along an equality of schemes. -/
def CellScheme.castCellEq {D₁ D₂ : CellScheme A} (h : D₁ = D₂) (i : Cell D₁) : Cell D₂ :=
  Fin.cast (congrArg CellScheme.card h) i

theorem CellScheme.cell_castCellEq {D₁ D₂ : CellScheme A} (h : D₁ = D₂) (i : Cell D₁) :
    D₂.cell (castCellEq h i) = D₁.cell i := by
  subst h; rfl

theorem CellScheme.castCellEq_injective {D₁ D₂ : CellScheme A} (h : D₁ = D₂) :
    Function.Injective (castCellEq h) := by
  subst h; exact fun _ _ e => e

theorem CellScheme.castCellEq_symm_castCellEq {D₁ D₂ : CellScheme A} (h : D₁ = D₂)
    (i : Cell D₁) : castCellEq h.symm (castCellEq h i) = i := by
  subst h; rfl

theorem CellScheme.castCellEq_castCellEq_symm {D₁ D₂ : CellScheme A} (h : D₁ = D₂)
    (j : Cell D₂) : castCellEq h (castCellEq h.symm j) = j := by
  subst h; rfl

end Cast

/-! ## The identification -/

section Identification

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}
  (hvX : Finset.univ.image e ∈ X.plan) (hvY : Finset.univ.image Fin.castSuccEmb ∈ Y.plan)
  (hroot : X.restrictFace e hvX = Y.restrictFace Fin.castSuccEmb hvY)

/-- A request cell without the fresh point lies on the request's initial face. -/
theorem scope_subset_castSucc_of_not_last {c : Cell Y} (hc : Fin.last n ∉ Y.scope c) :
    Y.scope c ⊆ Finset.univ.image Fin.castSuccEmb := by
  rw [image_castSuccEmb_univ]
  intro x hx
  exact Finset.mem_erase.mpr ⟨fun e => hc (e ▸ hx), Finset.mem_univ _⟩

/-- The context cell of a root request cell: through the shared root. -/
noncomputable def rootCell (j : Cell (Y.restrictFace Fin.castSuccEmb hvY)) : Cell X :=
  toCell X e hvX (castCellEq hroot.symm j)

theorem rootCell_injective : Function.Injective (rootCell hvX hvY hroot) := fun _ _ h =>
  castCellEq_injective hroot.symm (restrictFace.toCell_injective X e hvX h)

/-- The graded index of the context cell of a root request cell is the request's index of
that cell, pulled to the root and pushed to the context. -/
theorem cell_rootCell (j : Cell (Y.restrictFace Fin.castSuccEmb hvY)) :
    X.cell (rootCell hvX hvY hroot j) =
      pushGraded e (Y.pullCell Fin.castSuccEmb (toCell Y Fin.castSuccEmb hvY j)) := by
  unfold rootCell
  rw [← restrictFace.pushGraded_cell X e hvX, cell_castCellEq]
  rfl

theorem scope_rootCell_subset (j : Cell (Y.restrictFace Fin.castSuccEmb hvY)) :
    X.scope (rootCell hvX hvY hroot j) ⊆ Finset.univ.image e :=
  restrictFace.scope_toCell_subset X e hvX _

/-- **The identification** of all request cells with inventory cells: fresh cells by their
embedding, root cells through the shared root. -/
noncomputable def reqCell (c : Cell Y) : Cell (requestInventory X Y e Rp hR hRA hRB) :=
  if hc : Fin.last n ∈ Y.scope c then freshCell ⟨c, hc⟩
  else Fin.castAdd _ (rootCell hvX hvY hroot (Classical.choose
    (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY (scope_subset_castSucc_of_not_last hc))))

theorem reqCell_of_last {c : Cell Y} (hc : Fin.last n ∈ Y.scope c) :
    reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) c = freshCell ⟨c, hc⟩ := by
  unfold reqCell; exact dite_eq_left hc

theorem reqCell_of_not_last {c : Cell Y} (hc : Fin.last n ∉ Y.scope c) :
    reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) c =
      Fin.castAdd _ (rootCell hvX hvY hroot (Classical.choose
        (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
          (scope_subset_castSucc_of_not_last hc)))) := by
  unfold reqCell; exact dite_eq_right hc

theorem pushGraded_pushGraded {k l p : ℕ} (f : Fin k ↪ Fin l) (g : Fin l ↪ Fin p)
    (Z : Finset (Fin k) × ℕ) : pushGraded g (pushGraded f Z) = pushGraded (f.trans g) Z := by
  unfold pushGraded
  rw [Finset.image_image]
  rfl

/-- **Graded-index transport**: the inventory's index of an identified request cell is the
request's index, pushed. -/
theorem cell_reqCell (c : Cell Y) :
    (requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c) =
      pushGraded (onePointProj e) (Y.cell c) := by
  by_cases hc : Fin.last n ∈ Y.scope c
  · rw [reqCell_of_last hvX hvY hroot hc, cell_freshCell]
  · rw [reqCell_of_not_last hvX hvY hroot hc]
    unfold requestInventory
    rw [extendOneWith_cell_castAdd, cell_rootCell, pushGraded_pushGraded,
      Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
        (scope_subset_castSucc_of_not_last hc)), ← castSucc_trans_onePointProj,
      ← pushGraded_pushGraded]
    congr 1
    exact Prod.ext (image_pullCell_fst Y Fin.castSuccEmb (scope_subset_castSucc_of_not_last hc))
      rfl

theorem natAdd_ne_castAdd {k l : ℕ} (j : Fin k) (i : Fin l) :
    Fin.natAdd l j ≠ Fin.castAdd k i :=
  Fin.ne_of_val_ne (by simp [Fin.castAdd, Fin.natAdd]; omega)

theorem reqCell_injective : Function.Injective (reqCell hvX hvY hroot (hR := hR) (hRA := hRA)
    (hRB := hRB)) := by
  intro c c' h
  by_cases hc : Fin.last n ∈ Y.scope c <;> by_cases hc' : Fin.last n ∈ Y.scope c'
  · rw [reqCell_of_last hvX hvY hroot hc, reqCell_of_last hvX hvY hroot hc'] at h
    exact congrArg Subtype.val (freshCell_injective h)
  · rw [reqCell_of_last hvX hvY hroot hc, reqCell_of_not_last hvX hvY hroot hc'] at h
    exact absurd h (by unfold freshCell; exact natAdd_ne_castAdd _ _)
  · rw [reqCell_of_not_last hvX hvY hroot hc, reqCell_of_last hvX hvY hroot hc'] at h
    exact absurd h.symm (by unfold freshCell; exact natAdd_ne_castAdd _ _)
  · rw [reqCell_of_not_last hvX hvY hroot hc, reqCell_of_not_last hvX hvY hroot hc'] at h
    have h1 := rootCell_injective hvX hvY hroot (Fin.castAdd_injective _ _ h)
    have s := Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
      (scope_subset_castSucc_of_not_last hc))
    have s' := Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
      (scope_subset_castSucc_of_not_last hc'))
    rw [← s, ← s', h1]

/-- Identified cells are visible on the request face. -/
theorem scope_reqCell_subset (c : Cell Y) :
    (requestInventory X Y e Rp hR hRA hRB).scope (reqCell hvX hvY hroot c) ⊆
      Finset.univ.image (onePointProj e) := by
  change ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c)).1 ⊆ _
  rw [cell_reqCell]
  exact Finset.image_subset_image (Finset.subset_univ _)

/-- **Every cell visible on the request face is an identified request cell.** -/
theorem exists_reqCell_eq {d : Cell (requestInventory X Y e Rp hR hRA hRB)}
    (hd : (requestInventory X Y e Rp hR hRA hRB).scope d ⊆ Finset.univ.image (onePointProj e)) :
    ∃ c, reqCell hvX hvY hroot c = d := by
  rcases requestInventory_cases d with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · -- an old cell visible on the root face: through the shared root
    have hi : X.scope i ⊆ Finset.univ.image e := (scope_castAdd_subset_iff i).mp hd
    obtain ⟨j', hj'⟩ := restrictFace.exists_toCell_eq X e hvX hi
    set j : Cell (Y.restrictFace Fin.castSuccEmb hvY) := castCellEq hroot j' with hj
    refine ⟨toCell Y Fin.castSuccEmb hvY j, ?_⟩
    have hnl : Fin.last n ∉ Y.scope (toCell Y Fin.castSuccEmb hvY j) := by
      intro h
      have := restrictFace.scope_toCell_subset Y Fin.castSuccEmb hvY j h
      rw [image_castSuccEmb_univ] at this
      exact (Finset.mem_erase.mp this).1 rfl
    rw [reqCell_of_not_last hvX hvY hroot hnl]
    have hch : Classical.choose (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
        (scope_subset_castSucc_of_not_last hnl)) = j :=
      restrictFace.toCell_injective Y Fin.castSuccEmb hvY
        (Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
          (scope_subset_castSucc_of_not_last hnl)))
    rw [hch]
    unfold rootCell
    rw [hj, castCellEq_symm_castCellEq, hj']
  · exact ⟨c.1, by rw [reqCell_of_last hvX hvY hroot c.2]⟩
  · exact absurd hd (scope_outsideCell_not_subset b)

/-! ## Lower-domain transport -/

/-- **The graded order transports** along the identification. -/
theorem gradedLe_reqCell_iff (c c' : Cell Y) :
    GradedLe ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c'))
        ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c)) ↔
      GradedLe (Y.cell c') (Y.cell c) := by
  rw [cell_reqCell, cell_reqCell]
  exact gradedLe_pushGraded_iff (onePointProj e)

/-- The lower set of a request cell, transported into the inventory. -/
noncomputable def reqBelow (c : Cell Y) (d : Y.below (Y.cell c)) :
    (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c)) :=
  ⟨reqCell hvX hvY hroot d.1, (gradedLe_reqCell_iff hvX hvY hroot c d.1).mpr d.2⟩

theorem reqBelow_bijective (c : Cell Y) :
    Function.Bijective (reqBelow (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot c) := by
  constructor
  · intro d d' h
    exact Subtype.ext (reqCell_injective hvX hvY hroot (congrArg Subtype.val h))
  · intro d
    have hvis : (requestInventory X Y e Rp hR hRA hRB).scope d.1 ⊆
        Finset.univ.image (onePointProj e) :=
      d.2.1.trans (scope_reqCell_subset hvX hvY hroot c)
    obtain ⟨c', hc'⟩ := exists_reqCell_eq hvX hvY hroot hvis
    refine ⟨⟨c', ?_⟩, Subtype.ext hc'⟩
    rw [← gradedLe_reqCell_iff hvX hvY hroot, hc']
    exact d.2

/-- **Lower-domain transport**: the lower set of a request cell corresponds bijectively to the
lower set of its identified cell. -/
noncomputable def reqBelowEquiv (c : Cell Y) :
    Y.below (Y.cell c) ≃ (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (reqCell hvX hvY hroot c)) :=
  Equiv.ofBijective _ (reqBelow_bijective (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot c)

/-- The lower set of an old cell, transported into the inventory. -/
def oldBelow (i : Cell X) (d : X.below (X.cell i)) :
    (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (Fin.castAdd _ i)) :=
  ⟨Fin.castAdd _ d.1, by
    unfold requestInventory
    rw [extendOneWith_cell_castAdd, extendOneWith_cell_castAdd]
    exact (gradedLe_pushGraded_iff Fin.castSuccEmb).mpr d.2⟩

theorem oldBelow_bijective (i : Cell X) :
    Function.Bijective (oldBelow (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB) i) := by
  constructor
  · intro d d' h
    exact Subtype.ext (Fin.castAdd_injective _ _ (congrArg Subtype.val h))
  · intro d
    have hold : (requestInventory X Y e Rp hR hRA hRB).scope d.1 ⊆
        Finset.univ.image Fin.castSuccEmb := by
      refine d.2.1.trans ?_
      unfold requestInventory
      rw [extendOneWith_cell_castAdd]
      exact Finset.image_subset_image (Finset.subset_univ _)
    obtain ⟨i', hi'⟩ := (extendOneWith_scope_subset_iff (newIndex_last Y e Rp) d.1).mp hold
    refine ⟨⟨i', ?_⟩, Subtype.ext hi'⟩
    have := d.2
    rw [← hi'] at this
    unfold requestInventory at this
    rw [extendOneWith_cell_castAdd, extendOneWith_cell_castAdd] at this
    exact (gradedLe_pushGraded_iff Fin.castSuccEmb).mp this

/-- **The lower set of an old cell consists of old cells**, bijectively. -/
noncomputable def oldBelowEquiv (i : Cell X) :
    X.below (X.cell i) ≃ (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (Fin.castAdd _ i)) :=
  Equiv.ofBijective _ (oldBelow_bijective (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB) i)

/-! ## Root request cells, explicitly -/

/-- The context cell of a root request cell (one without the fresh point). -/
noncomputable def rootOf (c : Cell Y) (hc : Fin.last n ∉ Y.scope c) : Cell X :=
  rootCell hvX hvY hroot (Classical.choose (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
    (scope_subset_castSucc_of_not_last hc)))

theorem reqCell_eq_castAdd_rootOf {c : Cell Y} (hc : Fin.last n ∉ Y.scope c) :
    reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) c =
      Fin.castAdd _ (rootOf hvX hvY hroot c hc) :=
  reqCell_of_not_last hvX hvY hroot hc

/-- The graded index of the context cell of a root request cell. -/
theorem cell_rootOf {c : Cell Y} (hc : Fin.last n ∉ Y.scope c) :
    X.cell (rootOf hvX hvY hroot c hc) = pushGraded e (Y.pullCell Fin.castSuccEmb c) := by
  unfold rootOf
  rw [cell_rootCell, Classical.choose_spec (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
    (scope_subset_castSucc_of_not_last hc))]

/-- A cell below a root request cell is a root request cell. -/
theorem not_last_of_gradedLe {c c' : Cell Y} (hc : Fin.last n ∉ Y.scope c)
    (h : GradedLe (Y.cell c') (Y.cell c)) : Fin.last n ∉ Y.scope c' := fun hl => hc (h.1 hl)

/-- The graded order of root request cells transports to their context cells. -/
theorem gradedLe_rootOf_iff {c c' : Cell Y} (hc : Fin.last n ∉ Y.scope c)
    (hc' : Fin.last n ∉ Y.scope c') :
    GradedLe (X.cell (rootOf hvX hvY hroot c' hc')) (X.cell (rootOf hvX hvY hroot c hc)) ↔
      GradedLe (Y.cell c') (Y.cell c) := by
  rw [cell_rootOf, cell_rootOf, gradedLe_pushGraded_iff,
    gradedLe_pullCell_iff Y Fin.castSuccEmb (scope_subset_castSucc_of_not_last hc')]

end Identification

/-! ## The rows prescribed by both faces -/

section Rows

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}
  (hvX : Finset.univ.image e ∈ X.plan) (hvY : Finset.univ.image Fin.castSuccEmb ∈ Y.plan)
  (hroot : X.restrictFace e hvX = Y.restrictFace Fin.castSuccEmb hvY)
  (rowsX : Semantics X) (rowsY : Semantics Y)
  (ctrl : ∀ b : OutsideIndex e Rp, (requestInventory X Y e Rp hR hRA hRB).below
    ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) → ExtOrd)

open Classical in
/-- The row of an old cell, as a total function: the context's row on the old cells below it. -/
noncomputable def oldRowFun (i : Cell X) (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    ExtOrd :=
  if hd : ∃ d' : X.below (X.cell i), Fin.castAdd _ d'.1 = d then rowsX.E i (Classical.choose hd)
  else ⊥

open Classical in
/-- The row of a fresh request cell, as a total function: the request's row on the identified
cells below it. -/
noncomputable def freshRowFun (c : FreshReq Y) (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    ExtOrd :=
  if hd : ∃ d' : Y.below (Y.cell c.1), reqCell hvX hvY hroot d'.1 = d
  then rowsY.E c.1 (Classical.choose hd) else ⊥

open Classical in
/-- The row of a remaining-index cell, as a total function. -/
noncomputable def outsideRowFun (b : OutsideIndex e Rp)
    (d : Cell (requestInventory X Y e Rp hR hRA hRB)) : ExtOrd :=
  if hd : ∃ d' : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)), d'.1 = d
  then ctrl b (Classical.choose hd) else ⊥

/-- **The prescribed row function**: by the kind of the cell. -/
noncomputable def prescribedRowFun (Sig : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    Cell (requestInventory X Y e Rp hR hRA hRB) → ExtOrd :=
  Fin.addCases (motive := fun _ => Cell (requestInventory X Y e Rp hR hRA hRB) → ExtOrd)
    (fun i => oldRowFun rowsX i)
    (fun j => match (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp)).symm j with
      | Sum.inl c => freshRowFun hvX hvY hroot rowsY c
      | Sum.inr b => outsideRowFun ctrl b) Sig

theorem prescribedRowFun_castAdd (i : Cell X) :
    prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (Fin.castAdd _ i) = oldRowFun rowsX i :=
  Fin.addCases_left i

theorem prescribedRowFun_freshCell (c : FreshReq Y) :
    prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (freshCell c) =
      freshRowFun hvX hvY hroot rowsY c := by
  unfold prescribedRowFun freshCell
  rw [Fin.addCases_right, Equiv.symm_apply_apply]

theorem prescribedRowFun_outsideCell (b : OutsideIndex e Rp) :
    prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (outsideCell b) = outsideRowFun ctrl b := by
  unfold prescribedRowFun outsideCell
  rw [Fin.addCases_right, Equiv.symm_apply_apply]

/-- **Literal old-face preservation**, cellwise. -/
theorem oldRowFun_castAdd (i : Cell X) (d' : X.below (X.cell i)) :
    oldRowFun (hR := hR) (hRA := hRA) (hRB := hRB) rowsX i
        (Fin.castAdd (Fintype.card (FreshReq Y ⊕ OutsideIndex e Rp)) d'.1) =
      rowsX.E i d' := by
  unfold oldRowFun
  have hd : ∃ d'' : X.below (X.cell i), Fin.castAdd _ d''.1 =
      Fin.castAdd (Fintype.card (FreshReq Y ⊕ OutsideIndex e Rp)) d'.1 := ⟨d', rfl⟩
  rw [dite_eq_left hd]
  congr 1
  exact Subtype.ext (Fin.castAdd_injective _ _ (Classical.choose_spec hd))

/-- **Request-face preservation on fresh cells**, cellwise along the identification. -/
theorem freshRowFun_reqCell (c : FreshReq Y) (d' : Y.below (Y.cell c.1)) :
    freshRowFun hvX hvY hroot rowsY c
        (reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) d'.1) =
      rowsY.E c.1 d' := by
  unfold freshRowFun
  have hd : ∃ d'' : Y.below (Y.cell c.1),
      reqCell hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) d''.1 =
        reqCell hvX hvY hroot d'.1 := ⟨d', rfl⟩
  rw [dite_eq_left hd]
  congr 1
  exact Subtype.ext (reqCell_injective hvX hvY hroot (Classical.choose_spec hd))

theorem outsideRowFun_apply (b : OutsideIndex e Rp)
    (d' : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b))) :
    outsideRowFun ctrl b d'.1 = ctrl b d' := by
  unfold outsideRowFun
  have hd : ∃ d'' : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)), d''.1 = d'.1 := ⟨d', rfl⟩
  rw [dite_eq_left hd]
  congr 1
  exact Subtype.ext (Classical.choose_spec hd)

/-- The grade of an identified request cell is the request's. -/
theorem grade_reqCell (c : Cell Y) :
    (requestInventory X Y e Rp hR hRA hRB).grade (reqCell hvX hvY hroot c) = Y.grade c :=
  congrArg Prod.snd (cell_reqCell hvX hvY hroot c)

/-- **The prescribed rows are orderly** on every lower set, given orderly remaining-index rows. -/
theorem grade_castAdd (i : Cell X) :
    (requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ i) = X.grade i :=
  congrArg Prod.snd (extendOneWith_cell_castAdd i)

/-- **The prescribed rows are orderly** on every lower set, given orderly remaining-index rows. -/
theorem prescribedRowFun_orderly
    (hctrl : ∀ b, Transform.IsOrderly
      (fun d : (requestInventory X Y e Rp hR hRA hRB).below
        ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) =>
        (requestInventory X Y e Rp hR hRA hRB).grade d.1) (ctrl b))
    (Sig : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    Transform.IsOrderly
      (fun d : (requestInventory X Y e Rp hR hRA hRB).below
        ((requestInventory X Y e Rp hR hRA hRB).cell Sig) =>
        (requestInventory X Y e Rp hR hRA hRB).grade d.1)
      (fun d => prescribedRowFun hvX hvY hroot rowsX rowsY ctrl Sig d.1) := by
  intro d
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl Sig d.1 =
    Value.extVisibilityReplace (prescribedRowFun hvX hvY hroot rowsX rowsY ctrl Sig d.1)
      ((requestInventory X Y e Rp hR hRA hRB).grade d.1)
      ((requestInventory X Y e Rp hR hRA hRB).grade d.1)
  rcases requestInventory_cases Sig with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · obtain ⟨d', rfl⟩ :=
      (oldBelow_bijective (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB) i).2 d
    change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (Fin.castAdd _ i)
        (Fin.castAdd _ d'.1) =
      Value.extVisibilityReplace (prescribedRowFun hvX hvY hroot rowsX rowsY ctrl
        (Fin.castAdd _ i) (Fin.castAdd _ d'.1))
        ((requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ d'.1))
        ((requestInventory X Y e Rp hR hRA hRB).grade (Fin.castAdd _ d'.1))
    rw [prescribedRowFun_castAdd, oldRowFun_castAdd, grade_castAdd]
    exact rowsX.orderly i d'
  · have hvis : (requestInventory X Y e Rp hR hRA hRB).scope d.1 ⊆
        Finset.univ.image (onePointProj e) := d.2.1.trans (scope_freshCell_subset c)
    obtain ⟨c', hc'⟩ := exists_reqCell_eq hvX hvY hroot hvis
    have hle : GradedLe (Y.cell c') (Y.cell c.1) := by
      have this := d.2
      have e3 : freshCell c = reqCell hvX hvY hroot c.1 :=
        (reqCell_of_last (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot c.2).symm
      rw [← hc', e3] at this
      exact (gradedLe_reqCell_iff hvX hvY hroot c.1 c').mp this
    have hd : d.1 = reqCell hvX hvY hroot (⟨c', hle⟩ : Y.below (Y.cell c.1)).1 := hc'.symm
    have hv := freshRowFun_reqCell (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot rowsY c
      ⟨c', hle⟩
    have hg := grade_reqCell (hR := hR) (hRA := hRA) (hRB := hRB) hvX hvY hroot c'
    rw [hd, prescribedRowFun_freshCell]
    erw [hv, hg]
    exact rowsY.orderly c.1 ⟨c', hle⟩
  · rw [prescribedRowFun_outsideCell, outsideRowFun_apply]
    exact hctrl b d

/-- **The rows prescribed by both faces**, with the remaining-index rows as a parameter. -/
noncomputable def prescribedRows
    (hctrl : ∀ b, Transform.IsOrderly
      (fun d : (requestInventory X Y e Rp hR hRA hRB).below
        ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) =>
        (requestInventory X Y e Rp hR hRA hRB).grade d.1) (ctrl b)) :
    Semantics (requestInventory X Y e Rp hR hRA hRB) where
  E Sig d := prescribedRowFun hvX hvY hroot rowsX rowsY ctrl Sig d.1
  orderly := prescribedRowFun_orderly hvX hvY hroot rowsX rowsY ctrl hctrl

variable {ctrl}
variable (hctrl : ∀ b, Transform.IsOrderly
      (fun d : (requestInventory X Y e Rp hR hRA hRB).below
        ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) =>
        (requestInventory X Y e Rp hR hRA hRB).grade d.1) (ctrl b))

/-- **Literal old-face preservation**: the row of an old cell at an old cell is the context's. -/
theorem prescribedRows_old (i : Cell X) (d' : X.below (X.cell i)) (h) :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E (Fin.castAdd _ i)
        ⟨Fin.castAdd _ d'.1, h⟩ =
      rowsX.E i d' := by
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (Fin.castAdd _ i)
    (Fin.castAdd _ d'.1) = _
  rw [prescribedRowFun_castAdd, oldRowFun_castAdd]

/-- **Request-face preservation on fresh cells**: the row of a fresh request cell at an
identified request cell is the request's. -/
theorem prescribedRows_fresh (c : FreshReq Y) (d' : Y.below (Y.cell c.1)) (h) :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E (freshCell c)
        ⟨reqCell hvX hvY hroot d'.1, h⟩ =
      rowsY.E c.1 d' := by
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (freshCell c)
    (reqCell hvX hvY hroot d'.1) = _
  rw [prescribedRowFun_freshCell, freshRowFun_reqCell]

/-- **Request-face preservation on root cells, up to the shared root**: the row of a root
request cell at an identified root cell is the context's row at the corresponding context
cells; it is the request's row exactly when the two faces' rows agree on the shared root. -/
theorem prescribedRows_root (c : Cell Y) (hc : Fin.last n ∉ Y.scope c) (d' : Y.below (Y.cell c))
    (h) (h') :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E (reqCell hvX hvY hroot c)
        ⟨reqCell hvX hvY hroot d'.1, h⟩ =
      rowsX.E (rootOf hvX hvY hroot c hc)
        ⟨rootOf hvX hvY hroot d'.1 (not_last_of_gradedLe hc d'.2), h'⟩ := by
  have e1 := reqCell_eq_castAdd_rootOf hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB) hc
  have e2 := reqCell_eq_castAdd_rootOf hvX hvY hroot (hR := hR) (hRA := hRA) (hRB := hRB)
    (not_last_of_gradedLe hc d'.2)
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (reqCell hvX hvY hroot c)
    (reqCell hvX hvY hroot d'.1) = _
  rw [e1, e2, prescribedRowFun_castAdd]
  exact oldRowFun_castAdd rowsX (rootOf hvX hvY hroot c hc)
    ⟨rootOf hvX hvY hroot d'.1 (not_last_of_gradedLe hc d'.2), h'⟩

/-- **The remaining-index rows are the parameter**, literally. -/
theorem prescribedRows_outside (b : OutsideIndex e Rp) (d') :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E (outsideCell b) d' = ctrl b d' := by
  change prescribedRowFun hvX hvY hroot rowsX rowsY ctrl (outsideCell b) d'.1 = _
  rw [prescribedRowFun_outsideCell, outsideRowFun_apply]

end Rows

/-! ## The first mixed scope: a degenerate consistent row is available; adequacy is separate

At a remaining-index cell `M` (the first mixed scope: its lower set carries old cells with the
context's rows, fresh request cells with the request's rows, and lower remaining-index cells),
two candidate rows are compiled with their witnesses.

* **The mute row** (`⊥` everywhere below `M`) is a **degenerate consistent row**, available
  unconditionally: every row transforms onto constant `⊥` (`TransformsTo.to_bot`, shifter
  constantly `⊥`), availability is trivial (`respects_bot_row`).  It is semantically inadequate:
  every labelling respecting the rows reads `⊥` at `M` (`label_eq_bot_of_bot_row`, the mute
  obstruction of `Knight/Domain.lean` at one cell), and availability then pins lower same-grade
  cells whenever `M` is the only cell at its index.  Useful nonmute rows still require their
  own consistency proofs.
* **The diagonal row** (each lower cell read at its own diagonal, a dominating orderly top at
  `M`) is consistent **under** diagonal respect of the lower rows — a sufficient condition, not
  an equivalence: each lower row transforms onto the capped diagonals of its own lower set, and
  the diagonals are available (`respects_diagonal_row`, with the identity witness at `M`).
  Diagonal respect is a condition on the input rows that coding and consistency do not imply:
  a row reading `⊥` at a lower cell whose own diagonal is not `⊥` cannot transform onto the
  capped diagonals when the capping diagonal is also not `⊥` (a shifter fixes `⊥`, and the cap
  would have to be `⊥` for the target to be); both relevant diagonals must be nonbottom for
  this bottom-source obstruction — a nonbottom lower diagonal alone is not enough.

Three obligations stay separate, as the legal-glue counterexample of the coupled construction
already showed they are: **bountifulness** of the rows (respecting extensions of every
permitted labelling of the two faces), **realization of the prescribed pair**, and the
**forced reduced projection** (reduced projected correctness), to which reference-row
correctness remains a sufficient route.  None of the three is settled by either candidate row;
additional cells at an outside index (several rows at one index) are the room availability
leaves.  The slack-cut pasting theorem (#346) takes two labellings already respecting the rows
on the common lower set and pastes them at a cap self-visible one grade above the scheme, with
availability reduced to an overlap condition on their high controllers; it can simplify the
subsequent paste at slack caps, but it does not produce the first section and it does not
discharge boundary caps. -/

section MixedScope

open Transform Value

/-- Every labelling transforms onto the constant bottom: the shifter constantly `⊥`. -/
theorem TransformsTo.to_bot {E : Type*} {grade : E → ℕ} (p : E → ExtOrd) :
    TransformsTo grade p (fun _ => ⊥) :=
  ⟨fun _ => ⊤, fun _ => ⊥, fun _ _ _ => le_rfl, fun _ => rfl, rfl, monotone_const,
    fun _ _ _ _ _ => (extVisibilityReplace_bot _ _).symm,
    fun _ => (min_eq_left bot_le).symm⟩

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} (sem : Semantics D)

/-- **The mute row at one cell is consistent**, unconditionally. -/
theorem respects_bot_row (M : Cell D) (hM : ∀ d, sem.E M d = ⊥) :
    RespectsSemanticsBelow sem (D.cell M) (sem.E M) where
  orderly d := by rw [hM]; exact (extVisibilityReplace_bot _ _).symm
  locality Sig := by
    have : (fun d => min (sem.E M (CellScheme.below.incl Sig d)) (sem.E M Sig)) =
        fun _ => (⊥ : ExtOrd) := funext fun d => by rw [hM, hM, min_self]
    rw [this]
    exact TransformsTo.to_bot _
  availability Sig Xi₀ _ _ := ⟨Xi₀, rfl, by rw [hM, hM]⟩

/-- **The mute obstruction at one cell**: a labelling respecting rows with a mute row at `M`
reads `⊥` at `M`. -/
theorem label_eq_bot_of_bot_row {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (h : RespectsSemanticsBelow sem BJ r) (M : D.below BJ) (hM : ∀ d, sem.E M.1 d = ⊥) :
    r M = ⊥ := by
  obtain ⟨g, σ, -, -, hσ, -, -, heq⟩ := h.locality M
  have key := heq ⟨M.1, GradedLe.refl _⟩
  have hincl : CellScheme.below.incl M ⟨M.1, GradedLe.refl _⟩ = M := Subtype.ext rfl
  dsimp only at key
  have hMM : sem.E M.1 ⟨M.1, GradedLe.refl _⟩ = ⊥ := hM _
  rw [hincl, min_self, hMM, hσ] at key
  exact le_bot_iff.mp (key ▸ min_le_left _ _)

/-- The diagonal labelling: what each cell reads at itself. -/
def Semantics.diagonal (d : Cell D) : ExtOrd := sem.E d ⟨d, GradedLe.refl _⟩

/-- **The diagonal row at one cell is consistent under diagonal respect of the lower rows** (a
sufficient condition): if `M`'s row reads every lower cell at its own diagonal, is dominated by
its orderly top, every lower row transforms onto the capped diagonals of its own lower set, and
the diagonals are available below `M`. -/
theorem respects_diagonal_row (M : Cell D)
    (hM : ∀ d : D.below (D.cell M), sem.E M d = sem.diagonal d.1)
    (htop : ∀ d : D.below (D.cell M), sem.E M d ≤ sem.E M ⟨M, GradedLe.refl _⟩)
    (hord : sem.E M ⟨M, GradedLe.refl _⟩ =
      extVisibilityReplace (sem.E M ⟨M, GradedLe.refl _⟩) (D.grade M) (D.grade M))
    (hloc : ∀ Sig : D.below (D.cell M), Sig.1 ≠ M →
      TransformsTo (fun d : D.below (D.cell Sig.1) => D.grade d.1) (sem.E Sig.1)
        (fun d => min (sem.diagonal d.1) (sem.diagonal Sig.1)))
    (havail : ∀ Sig Xi₀ : D.below (D.cell M), Xi₀.1 ≠ M → D.scope Sig.1 ⊆ D.scope Xi₀.1 →
      D.grade Sig.1 = D.grade Xi₀.1 →
      ∃ Xi : D.below (D.cell M), D.cell Xi.1 = D.cell Xi₀.1 ∧
        sem.diagonal Sig.1 ≤ sem.diagonal Xi.1) :
    RespectsSemanticsBelow sem (D.cell M) (sem.E M) where
  orderly d := by
    by_cases hd : d.1 = M
    · have : d = ⟨M, GradedLe.refl _⟩ := Subtype.ext hd
      rw [this]; exact hord
    · rw [hM]
      exact sem.orderly d.1 ⟨d.1, GradedLe.refl _⟩
  locality Sig := by
    have htarget : (fun d => min (sem.E M (CellScheme.below.incl Sig d)) (sem.E M Sig)) =
        fun d : D.below (D.cell Sig.1) => min (sem.diagonal d.1) (sem.diagonal Sig.1) :=
      funext fun d => by rw [hM, hM]; rfl
    rw [htarget]
    by_cases hS : Sig.1 = M
    · -- at `M` itself: the target is the row (the top dominates), the identity witness
      have hrow : (fun d : D.below (D.cell Sig.1) => min (sem.diagonal d.1)
          (sem.diagonal Sig.1)) = sem.E Sig.1 := by
        funext d
        have e : Sig = ⟨M, GradedLe.refl _⟩ := Subtype.ext hS
        subst e
        change min (sem.diagonal d.1) (sem.diagonal M) = sem.E M d
        rw [← hM d]
        exact min_eq_left (htop d)
      rw [hrow]
      exact TransformsTo.refl _
    · exact hloc Sig hS
  availability Sig Xi₀ hsub hgr := by
    by_cases hX : Xi₀.1 = M
    · refine ⟨⟨M, GradedLe.refl _⟩, by rw [hX], htop Sig⟩
    · obtain ⟨Xi, hXi, hle⟩ := havail Sig Xi₀ hX hsub hgr
      exact ⟨Xi, hXi, by rw [hM, hM]; exact hle⟩

end MixedScope

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.MixedOwnValues
section _Consolidated_004

/-! # The own values of the mixed cells over the actual context

The reviewer's assignment (2026-09-15, V-C item 1): construct the mixed cells' own values over
the actual reference context by a finite assignment from same-grade lower-value bounds, keeping
every prescribed context and request label fixed, with visibility and the required inequalities
checked explicitly.

**The assignment.**  On the cell inventory `requestInventory` (old cells of the context, fresh
cells of the request, one cell per remaining graded index containing the fresh point), the
**own value** of a graded index `(B, j)` is the supremum of the labels of the same-grade cells
of both faces whose pushed scope lies in `B` (`ownValue`): the context's grade-`j` cells inside
`B` and the request's grade-`j` cells inside `B`.  The **full labelling** (`fullLabel`) keeps
the context's labels on old cells and the request's labels on fresh cells literally, and gives
each remaining-index cell its own value.

**Checked.**  The own value is self-visible at its grade (`ownValue_selfVis`: a supremum of
labels self-visible at `j`), dominates every same-grade label below it on either face
(`le_ownValue_old`, `le_ownValue_req`), is monotone in the scope (`ownValue_mono`), and is one
of the existing labels or `⊥` (`ownValue_eq_or`) — so the value set is unchanged and no new
codebook is introduced.  The full labelling is orderly (`fullLabel_selfVis`), keeps the
prescribed labels (`fullLabel_castAdd`, `fullLabel_freshCell`), takes only existing values
(`fullLabel_eq_or`), and **satisfies availability on the whole inventory**
(`fullLabel_availability`): a cell of the same grade with a larger scope is dominated at that
index, on either face and at every mixed index, by the own value; the one hypothesis is that no
old cell is visible on the root face (the empty root, `no_old_on_root_of_isEmpty`).

Rows and consistency are `Knight/MixedRows.lean`'s business; bountifulness is not touched.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd
open CellScheme.restrictFace (pushGraded)

private theorem selfVis_max' {K : ℕ} {a b : ExtOrd} (ha : SelfVis K a) (hb : SelfVis K b) :
    SelfVis K (max a b) := by
  rcases le_total a b with h | h
  · rw [max_eq_right h]; exact hb
  · rw [max_eq_left h]; exact ha

section OwnValues

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  (labX : Cell X → ExtOrd) (labY : Cell Y → ExtOrd)

/-- The old cells of grade `j` whose pushed scope lies in `B`. -/
noncomputable def oldBelowIndex (B : Finset (Fin (m + 1))) (j : ℕ) : Finset (Cell X) :=
  Finset.univ.filter fun d => X.grade d = j ∧ (X.scope d).image Fin.castSuccEmb ⊆ B

/-- The request cells of grade `j` whose pushed scope lies in `B`. -/
noncomputable def reqBelowIndex (B : Finset (Fin (m + 1))) (j : ℕ) : Finset (Cell Y) :=
  Finset.univ.filter fun c => Y.grade c = j ∧ (Y.scope c).image (onePointProj e) ⊆ B

/-- **The own value of a graded index**: the supremum of the same-grade labels below it on both
faces. -/
noncomputable def ownValue (B : Finset (Fin (m + 1))) (j : ℕ) : ExtOrd :=
  max ((oldBelowIndex (X := X) B j).sup labX) ((reqBelowIndex (Y := Y) (e := e) B j).sup labY)

theorem le_ownValue_old {B : Finset (Fin (m + 1))} {j : ℕ} {d : Cell X} (hd : X.grade d = j)
    (hs : (X.scope d).image Fin.castSuccEmb ⊆ B) :
    labX d ≤ ownValue (Y := Y) (e := e) labX labY B j :=
  (Finset.le_sup (f := labX) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd, hs⟩)).trans
    (le_max_left _ _)

theorem le_ownValue_req {B : Finset (Fin (m + 1))} {j : ℕ} {c : Cell Y} (hc : Y.grade c = j)
    (hs : (Y.scope c).image (onePointProj e) ⊆ B) :
    labY c ≤ ownValue (X := X) (e := e) labX labY B j :=
  (Finset.le_sup (f := labY) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc, hs⟩)).trans
    (le_max_right _ _)

theorem ownValue_mono {B B' : Finset (Fin (m + 1))} (h : B ⊆ B') (j : ℕ) :
    ownValue (X := X) (Y := Y) (e := e) labX labY B j ≤
      ownValue (X := X) (Y := Y) (e := e) labX labY B' j := by
  apply max_le_max
  · apply Finset.sup_mono
    intro d hd
    unfold oldBelowIndex at hd ⊢
    rw [Finset.mem_filter] at hd ⊢
    exact ⟨hd.1, hd.2.1, hd.2.2.trans h⟩
  · apply Finset.sup_mono
    intro c hc
    unfold reqBelowIndex at hc ⊢
    rw [Finset.mem_filter] at hc ⊢
    exact ⟨hc.1, hc.2.1, hc.2.2.trans h⟩

/-- The own value is self-visible at its grade. -/
theorem ownValue_selfVis (hX : ∀ d, SelfVis (X.grade d) (labX d))
    (hY : ∀ c, SelfVis (Y.grade c) (labY c)) (B : Finset (Fin (m + 1))) (j : ℕ) :
    SelfVis j (ownValue (e := e) labX labY B j) := by
  apply selfVis_max'
  · refine Finset.sup_induction (selfVis_bot j) (fun _ ha _ hb => selfVis_max' ha hb) ?_
    intro d hd
    have := hX d
    rwa [(Finset.mem_filter.mp hd).2.1] at this
  · refine Finset.sup_induction (selfVis_bot j) (fun _ ha _ hb => selfVis_max' ha hb) ?_
    intro c hc
    have := hY c
    rwa [(Finset.mem_filter.mp hc).2.1] at this

/-- The own value is `⊥` or one of the existing labels. -/
theorem ownValue_eq_or (B : Finset (Fin (m + 1))) (j : ℕ) :
    ownValue (e := e) labX labY B j = ⊥ ∨
      (∃ d, ownValue (e := e) labX labY B j = labX d) ∨
      ∃ c, ownValue (e := e) labX labY B j = labY c := by
  unfold ownValue
  have h1 : (oldBelowIndex (X := X) B j).sup labX = ⊥ ∨
      ∃ d, (oldBelowIndex (X := X) B j).sup labX = labX d := by
    rcases (oldBelowIndex (X := X) B j).eq_empty_or_nonempty with h | h
    · exact Or.inl (by rw [h, Finset.sup_empty])
    · obtain ⟨d, -, hd⟩ := Finset.exists_mem_eq_sup _ h labX
      exact Or.inr ⟨d, hd⟩
  have h2 : (reqBelowIndex (Y := Y) (e := e) B j).sup labY = ⊥ ∨
      ∃ c, (reqBelowIndex (Y := Y) (e := e) B j).sup labY = labY c := by
    rcases (reqBelowIndex (Y := Y) (e := e) B j).eq_empty_or_nonempty with h | h
    · exact Or.inl (by rw [h, Finset.sup_empty])
    · obtain ⟨c, -, hc⟩ := Finset.exists_mem_eq_sup _ h labY
      exact Or.inr ⟨c, hc⟩
  rcases max_choice ((oldBelowIndex (X := X) B j).sup labX)
      ((reqBelowIndex (Y := Y) (e := e) B j).sup labY) with h | h <;> rw [h]
  · rcases h1 with h1 | ⟨d, hd⟩
    · exact Or.inl h1
    · exact Or.inr (Or.inl ⟨d, hd⟩)
  · rcases h2 with h2 | ⟨c, hc⟩
    · exact Or.inl h2
    · exact Or.inr (Or.inr ⟨c, hc⟩)

end OwnValues

/-! ## The full labelling of the inventory -/

section FullLabel

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}
  (labX : Cell X → ExtOrd) (labY : Cell Y → ExtOrd)

/-- **The full labelling**: the context's labels on old cells, the request's on fresh cells,
the own value at each remaining index. -/
noncomputable def fullLabel : Cell (requestInventory X Y e Rp hR hRA hRB) → ExtOrd :=
  Fin.addCases (motive := fun _ => ExtOrd) (fun i => labX i)
    (fun j => match (Fintype.equivFin (FreshReq Y ⊕ OutsideIndex e Rp)).symm j with
      | Sum.inl c => labY c.1
      | Sum.inr b => ownValue (e := e) labX labY b.1.1 b.1.2)

theorem fullLabel_castAdd (i : Cell X) :
    fullLabel (Y := Y) (e := e) (hR := hR) (hRA := hRA) (hRB := hRB) labX labY
      (Fin.castAdd _ i) = labX i :=
  Fin.addCases_left i

theorem fullLabel_freshCell (c : FreshReq Y) :
    fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY (freshCell c) = labY c.1 := by
  unfold fullLabel freshCell
  rw [Fin.addCases_right, Equiv.symm_apply_apply]

theorem fullLabel_outsideCell (b : OutsideIndex e Rp) :
    fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY (outsideCell b) =
      ownValue (e := e) labX labY b.1.1 b.1.2 := by
  unfold fullLabel outsideCell
  rw [Fin.addCases_right, Equiv.symm_apply_apply]

theorem grade_outsideCell (b : OutsideIndex e Rp) :
    (requestInventory X Y e Rp hR hRA hRB).grade (outsideCell b) = b.1.2 :=
  congrArg Prod.snd (cell_outsideCell b)

theorem scope_outsideCell (b : OutsideIndex e Rp) :
    (requestInventory X Y e Rp hR hRA hRB).scope (outsideCell b) = b.1.1 :=
  congrArg Prod.fst (cell_outsideCell b)

theorem grade_freshCell (c : FreshReq Y) :
    (requestInventory X Y e Rp hR hRA hRB).grade (freshCell c) = Y.grade c.1 :=
  congrArg Prod.snd (cell_freshCell c)

theorem scope_freshCell (c : FreshReq Y) :
    (requestInventory X Y e Rp hR hRA hRB).scope (freshCell c) =
      (Y.scope c.1).image (onePointProj e) :=
  congrArg Prod.fst (cell_freshCell c)

/-- The full labelling is orderly. -/
theorem fullLabel_selfVis (hX : ∀ d, SelfVis (X.grade d) (labX d))
    (hY : ∀ c, SelfVis (Y.grade c) (labY c)) (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    SelfVis ((requestInventory X Y e Rp hR hRA hRB).grade d)
      (fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d) := by
  rcases requestInventory_cases d with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · rw [fullLabel_castAdd, grade_castAdd]
    exact hX i
  · rw [fullLabel_freshCell, grade_freshCell]
    exact hY c.1
  · rw [fullLabel_outsideCell, grade_outsideCell]
    exact ownValue_selfVis labX labY hX hY _ _

/-- The full labelling takes only the existing labels, or `⊥`. -/
theorem fullLabel_eq_or (d : Cell (requestInventory X Y e Rp hR hRA hRB)) :
    fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d = ⊥ ∨
      (∃ i, fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d = labX i) ∨
      ∃ c, fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY d = labY c := by
  rcases requestInventory_cases d with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · exact Or.inr (Or.inl ⟨i, fullLabel_castAdd labX labY i⟩)
  · exact Or.inr (Or.inr ⟨c.1, fullLabel_freshCell labX labY c⟩)
  · rw [fullLabel_outsideCell]
    exact ownValue_eq_or labX labY _ _

/-- Over the empty root no old cell is visible on the root face. -/
theorem no_old_on_root_of_isEmpty [IsEmpty (Fin n)] (i : Cell X) :
    ¬ X.scope i ⊆ Finset.univ.image e := by
  intro h
  have hpos := X.grade_le_card_scope i
  have hcard := X.grade_pos i
  have himg : (Finset.univ : Finset (Fin n)).image e = ∅ := by
    rw [Finset.univ_eq_empty, Finset.image_empty]
  have : X.scope i = ∅ := by
    rw [himg] at h
    exact Finset.subset_empty.mp h
  rw [this, Finset.card_empty] at hpos
  omega

/-- **Availability of the full labelling on the whole inventory**: a cell of the same grade
with a larger scope is dominated at its index — on the old face by the context's availability,
on the request face by the request's, and at every remaining index by the own value.  The
hypothesis is that no old cell is visible on the root face. -/
theorem fullLabel_availability
    (hn : ∀ i : Cell X, ¬ X.scope i ⊆ Finset.univ.image e)
    (hX : ∀ Sig Xi₀ : Cell X, X.scope Sig ⊆ X.scope Xi₀ → X.grade Sig = X.grade Xi₀ →
      ∃ Xi, X.cell Xi = X.cell Xi₀ ∧ labX Sig ≤ labX Xi)
    (hY : ∀ Sig Xi₀ : Cell Y, Y.scope Sig ⊆ Y.scope Xi₀ → Y.grade Sig = Y.grade Xi₀ →
      ∃ Xi, Y.cell Xi = Y.cell Xi₀ ∧ labY Sig ≤ labY Xi)
    (Sig Xi₀ : Cell (requestInventory X Y e Rp hR hRA hRB))
    (hs : (requestInventory X Y e Rp hR hRA hRB).scope Sig ⊆
      (requestInventory X Y e Rp hR hRA hRB).scope Xi₀)
    (hg : (requestInventory X Y e Rp hR hRA hRB).grade Sig =
      (requestInventory X Y e Rp hR hRA hRB).grade Xi₀) :
    ∃ Xi, (requestInventory X Y e Rp hR hRA hRB).cell Xi =
        (requestInventory X Y e Rp hR hRA hRB).cell Xi₀ ∧
      fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY Sig ≤
        fullLabel (hR := hR) (hRA := hRA) (hRB := hRB) labX labY Xi := by
  rcases requestInventory_cases Xi₀ with ⟨i, rfl⟩ | ⟨c, rfl⟩ | ⟨b, rfl⟩
  · -- the old face
    have hold : (requestInventory X Y e Rp hR hRA hRB).scope Sig ⊆
        Finset.univ.image Fin.castSuccEmb := by
      refine hs.trans ?_
      unfold requestInventory
      rw [extendOneWith_scope_castAdd]
      exact Finset.image_subset_image (Finset.subset_univ _)
    obtain ⟨i', rfl⟩ := (extendOneWith_scope_subset_iff (newIndex_last Y e Rp) Sig).mp hold
    have hs' : X.scope i' ⊆ X.scope i := by
      have := hs
      unfold requestInventory at this
      rw [extendOneWith_scope_castAdd, extendOneWith_scope_castAdd] at this
      exact (Finset.image_subset_image_iff Fin.castSuccEmb.injective).mp this
    have hg' : X.grade i' = X.grade i := by
      rwa [grade_castAdd, grade_castAdd] at hg
    obtain ⟨Xi, hXi, hle⟩ := hX i' i hs' hg'
    refine ⟨Fin.castAdd _ Xi, ?_, ?_⟩
    · unfold requestInventory
      rw [extendOneWith_cell_castAdd, extendOneWith_cell_castAdd, hXi]
    · rw [fullLabel_castAdd, fullLabel_castAdd]
      exact hle
  · -- the request face
    have hreq : (requestInventory X Y e Rp hR hRA hRB).scope Sig ⊆
        Finset.univ.image (onePointProj e) :=
      hs.trans (scope_freshCell_subset c)
    rcases requestInventory_cases Sig with ⟨i', rfl⟩ | ⟨c', rfl⟩ | ⟨b', rfl⟩
    · exact absurd ((scope_castAdd_subset_iff i').mp hreq) (hn i')
    · have hs' : Y.scope c'.1 ⊆ Y.scope c.1 := by
        rw [scope_freshCell, scope_freshCell] at hs
        exact (Finset.image_subset_image_iff (onePointProj e).injective).mp hs
      have hg' : Y.grade c'.1 = Y.grade c.1 := by
        rwa [grade_freshCell, grade_freshCell] at hg
      obtain ⟨Xi, hXi, hle⟩ := hY c'.1 c.1 hs' hg'
      have hlast : Fin.last n ∈ Y.scope Xi := by
        change Fin.last n ∈ (Y.cell Xi).1
        rw [hXi]
        exact c.2
      refine ⟨freshCell ⟨Xi, hlast⟩, ?_, ?_⟩
      · rw [cell_freshCell, cell_freshCell, hXi]
      · rw [fullLabel_freshCell, fullLabel_freshCell]
        exact hle
    · exact absurd hreq (scope_outsideCell_not_subset b')
  · -- a remaining index: dominated by the own value
    refine ⟨outsideCell b, rfl, ?_⟩
    rw [fullLabel_outsideCell]
    rw [scope_outsideCell] at hs
    rw [grade_outsideCell] at hg
    rcases requestInventory_cases Sig with ⟨i', rfl⟩ | ⟨c', rfl⟩ | ⟨b', rfl⟩
    · rw [fullLabel_castAdd]
      rw [grade_castAdd] at hg
      refine le_ownValue_old labX labY hg ?_
      have := hs
      unfold requestInventory at this
      rwa [extendOneWith_scope_castAdd] at this
    · rw [fullLabel_freshCell]
      rw [grade_freshCell] at hg
      rw [scope_freshCell] at hs
      exact le_ownValue_req labX labY hg hs
    · rw [fullLabel_outsideCell]
      rw [grade_outsideCell] at hg
      rw [scope_outsideCell] at hs
      rw [hg]
      exact ownValue_mono labX labY hs _

end FullLabel

end VaughtConjecture.Knight

end

end _Consolidated_004
