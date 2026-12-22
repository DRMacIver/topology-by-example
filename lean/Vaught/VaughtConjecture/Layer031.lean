/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Fin.SuccPred
public import VaughtConjecture.Layer004
public import VaughtConjecture.Layer006
public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer011
public import VaughtConjecture.Layer017
public import VaughtConjecture.Layer021
public import VaughtConjecture.Layer022
public import VaughtConjecture.Layer026
public import VaughtConjecture.Layer027
public import VaughtConjecture.Order.FiniteSupportClosure

/-!
# `VaughtConjecture.Layer031`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.FiniteHull
section _Consolidated_001

/-!
# Canonical finite hulls of actual chart supports

Adapted from the newsimple14 canonical-hulls draft, using the verified finite-plan geometry.
Assumptions throughout are exact consistency and
covering only.  The DecidableEq instance is only Finset bookkeeping and can
always be supplied classically.  This module must initially sit ABOVE
Directedness: using its common-cover theorem to build hulls, and then importing
hulls back into Directedness, would create a cycle.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.KnightRealization.FiniteHull

open TypeTower StageType

variable {α : LimitStage} {M : Type*} [DecidableEq M]
variable {R : KnightRealization α M}

noncomputable section

/-- Finite support, without choosing an order on the carrier. -/
def support {n : ℕ} (t : Fin n ↪ M) : Finset M := Finset.univ.image t

@[simp] theorem mem_support {n : ℕ} (t : Fin n ↪ M) (x : M) :
    x ∈ support t ↔ ∃ i, t i = x := by
  simp [support]

@[simp] theorem support_trans {n m : ℕ} (f : Fin n ↪ Fin m) (t : Fin m ↪ M) :
    support (f.trans t) = (support f).image t := by
  change Finset.univ.image (t ∘ f) = (Finset.univ.image f).image t
  rw [Finset.image_image]

/-- An enumeration adapter. The support, not this enumeration, is canonical. -/
def enumerate (S : Finset M) : Fin S.card ↪ M :=
  ⟨fun i => (S.equivFin.symm i : M),
    fun _ _ h => S.equivFin.symm.injective (Subtype.coe_injective h)⟩

@[simp] theorem support_enumerate (S : Finset M) : support (enumerate S) = S := by
  ext x
  rw [mem_support]
  constructor
  · rintro ⟨i, rfl⟩
    exact (S.equivFin.symm i).2
  · intro hx
    refine ⟨S.equivFin ⟨x, hx⟩, ?_⟩
    exact congrArg Subtype.val (S.equivFin.symm_apply_apply ⟨x, hx⟩)

theorem factor_of_support_subset {n m : ℕ} (t : Fin n ↪ M) (u : Fin m ↪ M)
    (h : support t ⊆ support u) :
    ∃ f : Fin n ↪ Fin m, f.trans u = t := by
  classical
  have hex : ∀ i, ∃ j, u j = t i := fun i =>
    (mem_support u (t i)).mp (h ((mem_support t (t i)).mpr ⟨i, rfl⟩))
  choose f hf using hex
  refine ⟨⟨f, ?_⟩, ?_⟩
  · intro i j hij
    apply t.injective
    rw [← hf i, ← hf j, hij]
  · ext i
    exact hf i

/-- Exact consistency makes the old cover preorder simply support inclusion. -/
theorem le_iff_support_subset (hcons : R.IsExactParentConsistent)
    (x y : R.LabelledExt) : x ≤ y ↔ support x.tuple ⊆ support y.tuple := by
  constructor
  · rintro ⟨f, hft, _⟩ z hz
    obtain ⟨i, rfl⟩ := (mem_support x.tuple z).mp hz
    apply (mem_support y.tuple (x.tuple i)).mpr
    refine ⟨f i, ?_⟩
    exact congrArg (fun t => t i) hft
  · intro hxy
    obtain ⟨f, hft⟩ := factor_of_support_subset x.tuple y.tuple hxy
    refine ⟨f, hft, ?_⟩
    have h := hcons y.tuple y.type f y.eval_eq
    rw [hft, x.eval_eq] at h
    exact h.symm

/-- A finite closed set is the support of an actual chart. -/
def IsActualSupport (R : KnightRealization α M) (S : Finset M) : Prop :=
  ∃ x : R.LabelledExt, support x.tuple = S

/-- Every visible coordinate face of an actual chart is an actual support. -/
theorem actual_of_face (hcons : R.IsExactParentConsistent)
    (x : R.LabelledExt) {F : Finset (Fin x.arity)}
    (hF : F ∈ x.type.scheme.scheme.plan) :
    IsActualSupport R (F.image x.tuple) := by
  let f := enumerate F
  have hf : Finset.univ.image f ∈ x.type.scheme.scheme.plan := by
    change support f ∈ x.type.scheme.scheme.plan
    rw [support_enumerate]
    exact hF
  let p := x.type.restrictFace f hf
  have hp : R.eval (f.trans x.tuple) = some p := by
    have h := hcons x.tuple x.type f x.eval_eq
    change R.eval (f.trans x.tuple) = typeMap f x.type at h
    rw [h, typeMap_eq_some f x.type hf]
  refine ⟨⟨_, f.trans x.tuple, p, hp⟩, ?_⟩
  rw [support_trans, support_enumerate]

/-- Local-to-global visibility in a supplied actual chart. In the forward
direction the negative information in exact consistency is essential. -/
theorem actual_image_iff_face (hcons : R.IsExactParentConsistent)
    (x : R.LabelledExt) (F : Finset (Fin x.arity)) :
    IsActualSupport R (F.image x.tuple) ↔ F ∈ x.type.scheme.scheme.plan := by
  constructor
  · rintro ⟨y, hy⟩
    have hsub : support y.tuple ⊆ support x.tuple := by
      rw [hy]
      intro z hz
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hz
      exact (mem_support x.tuple (x.tuple i)).mpr ⟨i, rfl⟩
    obtain ⟨f, hft, hfp⟩ := (le_iff_support_subset hcons y x).mpr hsub
    have hvisible : support f ∈ x.type.scheme.scheme.plan :=
      (typeMap_isSome_iff f x.type).mp (by rw [hfp]; rfl)
    have him : (support f).image x.tuple = F.image x.tuple := by
      rw [← support_trans, hft, hy]
    have hface : support f = F := Finset.image_injective x.tuple.injective him
    simpa only [hface] using hvisible
  · exact actual_of_face hcons x

/-- Structural covering is cofinality of the actual finite supports. -/
theorem exists_actual_superset (hcov : R.IsInitialSegmentCovering) (S : Finset M) :
    ∃ A, IsActualSupport R A ∧ S ⊆ A := by
  obtain ⟨k, u, hu, hsome⟩ := hcov (enumerate S)
  obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp hsome
  refine ⟨support u, ⟨⟨_, u, p, hp⟩, rfl⟩, ?_⟩
  intro z hz
  have hz' : z ∈ support (enumerate S) := by simpa only [support_enumerate] using hz
  obtain ⟨i, hi⟩ := (mem_support (enumerate S) z).mp hz'
  apply (mem_support u z).mpr
  refine ⟨Fin.castAddEmb k i, ?_⟩
  exact (congrArg (fun t => t i) hu).trans hi

/-- Intersection is performed inside one actual common chart. -/
theorem actual_inter (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (A B : Finset M)
    (hA : IsActualSupport R A) (hB : IsActualSupport R B) :
    IsActualSupport R (A ∩ B) := by
  rcases hA with ⟨x, rfl⟩
  rcases hB with ⟨y, rfl⟩
  obtain ⟨z, hxz, hyz⟩ := directed_labelledExt hcons hcov x y
  obtain ⟨f, hft, hfp⟩ := hxz
  obtain ⟨g, hgt, hgp⟩ := hyz
  have hF : support f ∈ z.type.scheme.scheme.plan :=
    (typeMap_isSome_iff f z.type).mp (by rw [hfp]; rfl)
  have hG : support g ∈ z.type.scheme.scheme.plan :=
    (typeMap_isSome_iff g z.type).mp (by rw [hgp]; rfl)
  have hFG := z.type.scheme.scheme.isPlan.inter_mem hF hG
  have hactual := actual_of_face hcons z hFG
  have heq : (support f ∩ support g).image z.tuple =
      support x.tuple ∩ support y.tuple := by
    rw [Finset.image_inter _ _ z.tuple.injective, ← support_trans, ← support_trans, hft, hgt]
  simpa only [heq] using hactual

/-- The canonical least actual finite support. Not a chosen enumeration. -/
def hull (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering) :
    ClosureOperator (Finset M) :=
  FiniteSupportClosure.ofCofinalInterClosed (IsActualSupport R)
    (actual_inter hcons hcov) (exists_actual_superset hcov)

@[simp] theorem hull_isClosed (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (S : Finset M) :
    (hull hcons hcov).IsClosed S ↔ IsActualSupport R S := Iff.rfl

theorem hull_actual (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (S : Finset M) :
    IsActualSupport R (hull hcons hcov S) :=
  (hull hcons hcov).isClosed_closure S

theorem subset_hull (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (S : Finset M) :
    S ⊆ hull hcons hcov S := (hull hcons hcov).le_closure S

theorem hull_min (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {S A : Finset M}
    (hA : IsActualSupport R A) (hSA : S ⊆ A) : hull hcons hcov S ⊆ A := by
  exact (FiniteSupportClosure.hull_spec (IsActualSupport R)
    (actual_inter hcons hcov) (exists_actual_superset hcov) S).2.2 A hA hSA

/-- The old tuple-facing interface is recovered with literal occurrence maps. -/
theorem exists_hull_chart (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} (t : Fin n ↪ M) :
    ∃ (x : R.LabelledExt) (f : Fin n ↪ Fin x.arity),
      f.trans x.tuple = t ∧ support x.tuple = hull hcons hcov (support t) := by
  obtain ⟨x, hx⟩ := hull_actual hcons hcov (support t)
  have ht : support t ⊆ support x.tuple := by
    rw [hx]
    exact subset_hull hcons hcov (support t)
  obtain ⟨f, hf⟩ := factor_of_support_subset t x.tuple ht
  exact ⟨x, f, hf, hx⟩

/-- Closedness is independent of the enumeration of a finite support. -/
theorem eval_isSome_iff_actual (hcons : R.IsExactParentConsistent)
    {n : ℕ} (t : Fin n ↪ M) :
    (R.eval t).isSome ↔ IsActualSupport R (support t) := by
  constructor
  · intro h
    obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp h
    exact ⟨⟨n, t, p, hp⟩, rfl⟩
  · rintro ⟨x, hx⟩
    have hsub : support t ⊆ support x.tuple := by
      simpa only [hx] using (Finset.Subset.refl (support t))
    obtain ⟨f, hft⟩ := factor_of_support_subset t x.tuple hsub
    have him : (support f).image x.tuple = Finset.univ.image x.tuple := by
      rw [← support_trans, hft]
      exact hx.symm
    have hf : support f = Finset.univ := Finset.image_injective x.tuple.injective him
    have hv : Finset.univ.image f ∈ x.type.scheme.scheme.plan := by
      change support f ∈ x.type.scheme.scheme.plan
      rw [hf]
      exact x.type.scheme.scheme.isPlan.domain_mem
    have heval := hcons x.tuple x.type f x.eval_eq
    rw [hft] at heval
    change R.eval t = typeMap f x.type at heval
    rw [heval]
    exact typeMap_isSome_of_mem f x.type hv

@[simp] theorem hull_eq_iff_actual (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (S : Finset M) :
    hull hcons hcov S = S ↔ IsActualSupport R S := by
  constructor
  · intro h
    have hS := hull_actual hcons hcov S
    simpa only [h] using hS
  · intro hS
    exact Finset.Subset.antisymm
      (hull_min hcons hcov hS (Finset.Subset.refl S))
      (subset_hull hcons hcov S)

/-- Partial evaluation is precisely finite hull-closedness. -/
theorem eval_isSome_iff_hull_eq (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} (t : Fin n ↪ M) :
    (R.eval t).isSome ↔ hull hcons hcov (support t) = support t :=
  (eval_isSome_iff_actual hcons t).trans (hull_eq_iff_actual hcons hcov (support t)).symm

/-- The literal root type is recovered by consistency, never a capped equality. -/
theorem exists_hull_chart_of_eval (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) {n : ℕ} {t : Fin n ↪ M}
    {p : S α.1 n} (hp : R.eval t = some p) :
    ∃ (x : R.LabelledExt) (f : Fin n ↪ Fin x.arity),
      f.trans x.tuple = t ∧ typeMap f x.type = some p ∧
      support x.tuple = hull hcons hcov (support t) := by
  obtain ⟨x, f, hft, hx⟩ := exists_hull_chart hcons hcov t
  refine ⟨x, f, hft, ?_, hx⟩
  have h := hcons x.tuple x.type f x.eval_eq
  rw [hft, hp] at h
  exact h.symm

/-- Coordinates of a finite support in a supplied chart. -/
def coordinates (x : R.LabelledExt) (S : Finset M) : Finset (Fin x.arity) :=
  Finset.univ.filter fun i => x.tuple i ∈ S

@[simp] theorem mem_coordinates (x : R.LabelledExt) (S : Finset M) (i : Fin x.arity) :
    i ∈ coordinates x S ↔ x.tuple i ∈ S := by simp [coordinates]

/-- Coordinates recover the literal support, provided the chart contains it. -/
theorem image_coordinates (x : R.LabelledExt) (S : Finset M)
    (hS : S ⊆ support x.tuple) : (coordinates x S).image x.tuple = S := by
  ext z
  constructor
  · rintro hz
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hz
    exact (mem_coordinates x S i).mp hi
  · intro hz
    obtain ⟨i, rfl⟩ := (mem_support x.tuple z).mp (hS hz)
    exact Finset.mem_image.mpr ⟨i, (mem_coordinates x S i).mpr hz, rfl⟩

/-- Compute the actual hull inside any actual chart, with literal equality of supports. -/
theorem hull_image (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt)
    (F : Finset (Fin x.arity)) :
    hull hcons hcov (F.image x.tuple) =
      (AmalgamationPlan.Plan.hull Finset.univ x.type.scheme.scheme.plan F).image x.tuple := by
  let H := hull hcons hcov (F.image x.tuple)
  have hin : F.image x.tuple ⊆ support x.tuple :=
    Finset.image_subset_image (Finset.subset_univ _)
  have hH : H ⊆ support x.tuple := hull_min hcons hcov ⟨x, rfl⟩ hin
  have he := image_coordinates x H hH
  have hc : coordinates x H ∈ x.type.scheme.scheme.plan :=
    (actual_image_iff_face hcons x _).mp (he.symm ▸ hull_actual hcons hcov _)
  have hF : F ⊆ coordinates x H := by
    intro i hi
    exact (mem_coordinates x H i).mpr
      (subset_hull hcons hcov _ (Finset.mem_image_of_mem _ hi))
  apply Finset.Subset.antisymm
  · exact hull_min hcons hcov
      (actual_of_face hcons x x.type.scheme.scheme.isPlan.hull_mem)
      (Finset.image_subset_image (AmalgamationPlan.Plan.subset_hull (Finset.subset_univ _)))
  · change _ ⊆ H
    rw [← he]
    exact Finset.image_subset_image (AmalgamationPlan.Plan.hull_minimal hc hF)

/-- Any actual containing chart computes the canonical hull, independently of its enumeration. -/
theorem hull_eq_local (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt) (S : Finset M)
    (hS : S ⊆ support x.tuple) :
    hull hcons hcov S = (AmalgamationPlan.Plan.hull Finset.univ
      x.type.scheme.scheme.plan (coordinates x S)).image x.tuple := by
  simpa only [image_coordinates x S hS] using hull_image hcons hcov x (coordinates x S)

@[simp] theorem hull_empty (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) : hull hcons hcov ∅ = ∅ := by
  obtain ⟨x⟩ := nonempty_labelledExt hcov
  apply (hull_eq_iff_actual hcons hcov ∅).mpr
  simpa using actual_of_face hcons x x.type.scheme.scheme.isPlan.empty_mem

@[simp] theorem hull_singleton (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (a : M) : hull hcons hcov {a} = {a} := by
  obtain ⟨A, ⟨x, rfl⟩, hA⟩ := exists_actual_superset hcov {a}
  obtain ⟨i, rfl⟩ := (mem_support x.tuple a).mp (hA (Finset.mem_singleton_self a))
  apply (hull_eq_iff_actual hcons hcov _).mpr
  simpa using actual_of_face hcons x
    (x.type.scheme.scheme.isPlan.singleton_mem (Finset.mem_univ i))

/-- The actual hull is generated by at most two of the input points.
The generating set need not itself be an evaluated support. -/
theorem exists_small_generator (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (S : Finset M) :
    ∃ T ⊆ S, T.card ≤ 2 ∧ hull hcons hcov T = hull hcons hcov S := by
  obtain ⟨x, hx⟩ := hull_actual hcons hcov S
  have hS : S ⊆ support x.tuple := hx.symm ▸ subset_hull hcons hcov S
  obtain ⟨F, hF, hcard, he⟩ := x.type.scheme.scheme.isPlan.exists_small_generator
    (Finset.subset_univ (coordinates x S))
  refine ⟨F.image x.tuple, ?_, (Finset.card_image_le).trans hcard, ?_⟩
  · rw [← image_coordinates x S hS]
    exact Finset.image_subset_image hF
  · rw [hull_image hcons hcov x F, he, hull_eq_local hcons hcov x S hS]

end
end VaughtConjecture.Knight.KnightRealization.FiniteHull

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ModelAssembly
section _Consolidated_002

/-! # Modelhood assembly: `IsModel` from consistency + covering + copy servicing + candidates

#42, finite-block shortcut 1 (**model-clause requests leave the live scheduler**).  The four
existential-closure clauses of Def. 3.2.1(4) need no per-clause scheduling: each clause's
conclusion `RealizesSome t p U` factors as

* a **candidate**: some `q ∈ U` with `IsCoface p q` — pure `S`-level existence, no
  realization involved (`HasCandidates`); and
* **copy servicing**: the candidate, regarded as an exact-copy request at its tuple, is
  realized over a fresh point (`ServicesExactCopies` — the stopped-model projection of
  `CutoffCopyFair`, #42's terminology split; stated abstractly, with **no scheduler, no run,
  no construction state, and no fairness proof**).

The assembly theorem (`isModel_of_candidates`) is then: exact consistency (clause (2)) +
initial-segment covering (clause (3)) + copy servicing + candidate existence + `Nonempty M`
`⇒ IsModel`.  **Every clause decomposes this way — no clause resists** (the finding #42 asked
to record): `RealizesSome` is literally `∃ y hy q, q ∈ U ∧ IsCoface p q ∧ eval (t⌢y) = q`,
which is the candidate existential composed with exact-copy realization
(`ServicesExactCopies.realizesSome`).

## The candidate bundle, and what discharges

`HasCandidates` has one field per clause of Def. 3.2.1(4), each quantified over realized
`(t, p)` and stating exactly the candidate existence that clause requires:

* **(a)(i) `genSat`** — for each supplied extension domain `D` (`ExtendsDomain p D`), a
  coface of `p` in `GenSatFamily D`.  **Discharged** by the compiled
  `StageType.genSatFamily_nonempty` (bountifulness of `D` at cutoff `⊥`; `Knight/Coface.lean`).
* **(a)(ii) `bottomPattern`** — for `D` as above and a labelling `q'` respecting `D.rows`
  (no stage bound) and extending `p.label` along the face-cell map, a coface of `p` in
  `BottomPatternFamily D q'`.  **Discharged** by the compiled
  `StageType.bottomPatternFamily_nonempty` (the truncation of `q'` itself).
* **(b) `uniformity`** — for each non-successor `γ < α`, a coface of `p` with a cell labelled
  in `[γ, γ + ω)`.  **Open.**
* **(c) `highGradeDominance`** — for each `γ < α`, a coface of `p` with a cell of grade
  `n + 1` labelled strictly above `γ`.  **Open.**

`HasCandidates.of_band` is the smart constructor exposing the decomposition: it consumes
**only** the two open fields and fills (a)(i)/(a)(ii) from the compiled Coface lemmas;
`isModel_of_band_candidates` is the assembly theorem through it.

## Surviving obligations (the exact remaining unproved candidate constructors)

1. **The selected high/band candidate** (#42 "one exact-grade band candidate"): over a
   supplied extension domain, a coface with a cell of grade exactly `n + 1` labelled
   `limitPart γ + max (n + 1) (finitePart γ + 1)` — strictly above `γ` (discharging (c)) and,
   for non-successor `γ`, equal to `γ + (n + 1) ∈ [γ, γ + ω)` (discharging (b)).  One
   candidate serves **both** open fields.
2. **The `⊤`-flag production** (#42 unresolved producer obligation 1): the high-band case of
   that construction assumes a source grade-`(n + 1)` cell labelled `⊤`; nothing yet
   constructs that flag.  Until it exists, obligation 1 cannot close at every `γ < α`.

Nothing else remains: with those two, `HasCandidates` is total and modelhood of any stopped
structure reduces to clauses (2), (3) and the `CutoffCopyFair` projection — the properties
the one block recursion of #42's revised critical path produces.

**Quarantine.**  This module is *not* re-exported from the root (`VaughtConjecture.lean`); the
lakefile glob still compiles and audits it.  It enters the import cone when the block
recursion producing `ServicesExactCopies` lands.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

namespace KnightRealization

universe w

variable {M : Type w} {n : ℕ} {α : LimitStage} {R : KnightRealization α M}

/-! ### Copy servicing: the `CutoffCopyFair` projection -/

/-- **Exact-copy servicing** (the stopped-model projection of `CutoffCopyFair`, #42): every
coface `q` of a realized type `p = R(t)`, regarded as an exact-copy request at `t`, is
realized in the structure — there is a fresh `y ∉ range t` with `R(t⌢y) = q` **exactly**.
This is the single semantic property the fair block recursion's stopped union is to provide;
it is stated abstractly here: no scheduler, no run, no construction state. -/
def ServicesExactCopies (R : KnightRealization α M) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ q : S α.1 (n + 1), IsCoface p q →
      ∃ (y : M) (hy : y ∉ Set.range t), R.eval (snoc t y hy) = some q

/-- The decomposition of `RealizesSome` (the conclusion of every clause of Def. 3.2.1(4)):
a candidate — some `q ∈ U` that is a coface of the realized `p` — plus exact-copy servicing
realize some member of `U` over `t` as a coface of `p`. -/
theorem ServicesExactCopies.realizesSome (hserv : R.ServicesExactCopies) {t : Fin n ↪ M}
    {p : S α.1 n} (hp : R.eval t = some p) {U : Set (S α.1 (n + 1))}
    (hcand : ∃ q ∈ U, IsCoface p q) : R.RealizesSome t p U := by
  obtain ⟨q, hqU, hqc⟩ := hcand
  obtain ⟨y, hy, hq⟩ := hserv t p hp q hqc
  exact ⟨y, hy, q, hqU, hqc, hq⟩

/-! ### The candidate-existence bundle -/

/-- **Candidate existence**, one field per clause of Def. 3.2.1(4): for each realized
`(t, p)`, each clause's request family contains a coface of `p` — pure `S`-level existence,
no realization in the conclusion.  Fields (a)(i)/(a)(ii) are discharged outright by the
compiled Coface lemmas (`HasCandidates.of_band`); fields (b)/(c) are the surviving
obligations — both expected from the single exact-grade band candidate of #42 (see the
module docstring). -/
structure HasCandidates (R : KnightRealization α M) : Prop where
  /-- (a)(i): a generalised-saturation candidate over each supplied extension domain. -/
  genSat : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ D : SemScheme (n + 1), ExtendsDomain p D →
      ∃ q ∈ GenSatFamily (α := α.1) D, IsCoface p q
  /-- (a)(ii): a prescribed-`−∞`-pattern candidate for each faithful respecting labelling
  `q'` of a supplied extension domain extending `p`. -/
  bottomPattern : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd),
      RespectsSemantics D.rows q' → (∀ d, q' (hD.cellOf d) = p.label d) →
      ∃ q ∈ BottomPatternFamily (α := α.1) D q', IsCoface p q
  /-- (b): a uniformity candidate — a cell labelled in `[γ, γ + ω)` — for each non-successor
  `γ < α`.  **Open**: expected from the band candidate at value `γ + (n + 1)`. -/
  uniformity : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, Value.IsNonSuccessor γ → γ < α.1 →
      ∃ q ∈ UniformityFamily (α := α.1) γ, IsCoface p q
  /-- (c): a high-grade-dominance candidate — a cell of grade `n + 1` labelled above `γ` —
  for each `γ < α`.  **Open**: expected from the band candidate at value
  `limitPart γ + max (n + 1) (finitePart γ + 1)`; its high-band case is gated on the
  `⊤`-flag production (#42 unresolved producer obligation 1). -/
  highGradeDominance : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, γ < α.1 →
      ∃ q ∈ HighGradeDominanceFamily (α := α.1) γ, IsCoface p q

/-- **The (a)-clauses need no supplied candidates**: a candidate bundle from the two open
fields alone.  (a)(i) is `StageType.genSatFamily_nonempty` and (a)(ii) is
`StageType.bottomPatternFamily_nonempty` — bountifulness of the supplied extension domain at
cutoff `⊥`, then truncation to `α` (`Knight/Coface.lean`); neither consults the realization.
The two consumed hypotheses are exactly the surviving candidate constructors of #42. -/
theorem HasCandidates.of_band
    (huni : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ γ : Ordinal.{0}, Value.IsNonSuccessor γ → γ < α.1 →
        ∃ q ∈ UniformityFamily (α := α.1) γ, IsCoface p q)
    (hhigh : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ γ : Ordinal.{0}, γ < α.1 →
        ∃ q ∈ HighGradeDominanceFamily (α := α.1) γ, IsCoface p q) :
    R.HasCandidates where
  genSat _ p _ D hD := StageType.genSatFamily_nonempty α.2 p D hD
  bottomPattern _ _p _ _D hD q' hq' hext :=
    StageType.bottomPatternFamily_nonempty α.2 hD q' hq' hext
  uniformity := huni
  highGradeDominance := hhigh

/-! ### The assembly theorem -/

/-- **Modelhood assembly** (#42, finite-block shortcut 1): exact consistency + initial-segment
covering + exact-copy servicing + candidate existence + a nonempty carrier make a model.
Each clause of Def. 3.2.1(4) is its candidate field composed with
`ServicesExactCopies.realizesSome` — no per-clause scheduling, no tuple-readiness
bookkeeping. -/
theorem isModel_of_candidates (hM : Nonempty M) (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (hserv : R.ServicesExactCopies)
    (hcand : R.HasCandidates) : R.IsModel where
  nonempty := hM
  consistent := hcons
  covering := hcov
  genSat t p hp D hD := hserv.realizesSome hp (hcand.genSat t p hp D hD)
  bottomPattern t p hp D hD q' hq' hext :=
    hserv.realizesSome hp (hcand.bottomPattern t p hp D hD q' hq' hext)
  uniformity t p hp γ hns hγ := hserv.realizesSome hp (hcand.uniformity t p hp γ hns hγ)
  highGradeDominance t p hp γ hγ :=
    hserv.realizesSome hp (hcand.highGradeDominance t p hp γ hγ)

/-- Modelhood assembly through the smart constructor: only the two open candidate
constructors — the (b)/(c) band candidates — must be supplied beyond clauses (2), (3) and
copy servicing; the (a)-candidates come from the compiled Coface lemmas. -/
theorem isModel_of_band_candidates (hM : Nonempty M) (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (hserv : R.ServicesExactCopies)
    (huni : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ γ : Ordinal.{0}, Value.IsNonSuccessor γ → γ < α.1 →
        ∃ q ∈ UniformityFamily (α := α.1) γ, IsCoface p q)
    (hhigh : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ γ : Ordinal.{0}, γ < α.1 →
        ∃ q ∈ HighGradeDominanceFamily (α := α.1) γ, IsCoface p q) : R.IsModel :=
  isModel_of_candidates hM hcons hcov hserv (HasCandidates.of_band huni hhigh)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CoatomAmalgamation
section _Consolidated_003

/-! # Coatom amalgamation: the faithful receiver for Cor. 4.3.22

The paper's §4.3 completion ends in **Corollary 4.3.22**: if `pa ∈ S^α(A∖{a})` and
`pb ∈ S^α(A∖{b})` agree on the common lower face, `(pa)_b = (pb)_a`, then some `q ∈ S^α_A` has
`q_a = pa`, `q_b = pb`, and a cell `Ξ ∈ D'^{A,|A|}` (full scope, full grade) with
`q(Ξ) = max ran q`.  The contribution of Cor. 4.3.22 to the paper's later arguments — coface
existence (Prop. 4.3.23), the uniformity and high-arity dominance candidates
(Lemmas 4.4.2/4.4.3), and the countable model recursion (Prop. 4.4.5) — is consumed through this
statement; those arguments have further inputs of their own, recorded below.  This module states
it as a receiver on V-C's own objects and proves the first tier of consumers.

## The live coatom geometry

A plan on a set of size `≥ 2` has **exactly two** visible coatoms, the pivots `A∖{a}` and
`A∖{b}` of its step decomposition, and their intersection `A∖{a,b}` is visible in both
sub-plans (`IsPlan.pivot_pair`, Def. 2.1.1).  So the two inputs of the amalgamation are two
`(n+1)`-ary faces of an `(n+2)`-ary filler, not an `(n+1)`-type against a one-point type: a
`CoatomPair n` carries the two coatom embeddings `f₁ f₂ : Fin (n+1) ↪ Fin (n+2)` with distinct
ranges and explicit embeddings `g₁ g₂ : Fin n ↪ Fin (n+1)` of the common lower face, commuting
(`g₁.trans f₁ = g₂.trans f₂`).  Compatibility is the literal face equality
`typeMap g₁ pa = some r = typeMap g₂ pb` (Def. 3.1.5's partial restriction; the lower face is
visible on both sides by Def. 2.1.1(3)(a)), and the amalgam is asserted by the two literal face
equalities `typeMap f₁ q = some pa`, `typeMap f₂ q = some pb` (`CoatomPair.IsAmalgam`) together
with the maximal full cell (`StageType.HasMaximalFullCell`).

`MaximalCoatomAmalgamationSupply α` is the receiver: the corollary at every `n`, every coatom
pair, every compatible pair.  It is a **consumer** of the §4.3 construction — nothing here
builds a filler — and it is stated with no reference to the construction's internals
(stacks, caps, raw rows, decoders).

## Consumers proved here (Prop. 4.3.23 and Lemmas 4.4.2/4.4.3, faithfully)

* `CoatomPair.ofPoints a b'`: the canonical pair at a point `a` and a pivot `b'` of the
  `a`-face, with the lower-face embeddings `succAbove` and `predAbove`; commutation is
  Mathlib's `Fin.succAbove_succAbove_succAbove_predAbove`.
* `exists_amalgam_point` (**finite joint amalgamation**, the recursion of Prop. 4.3.23 and
  of "recursively amalgamated" in Lemma 4.4.3): from the supply, every `p : S α (n+1)` at the
  coatom `A∖{a}` and every one-point type `r : S α 1` at `{a}` have a common filler
  `q : S α (n+2)` with a maximal full cell.  Induction on `n`: a pivot of `dom p` supplies
  the second coatom (`exists_erase_mem_plan`), the induction hypothesis amalgamates the
  restriction of `p` with `r` on that coatom, and the supply glues.  One-point visibility
  propagates through `typeMap_trans`.
* `exists_isCoface` (Prop. 4.3.23): every `p : S α (n+1)` has a coface, with a maximal full
  cell.
* `exists_uniformity_candidate` / `exists_highGradeDominance_candidate`
  (Lemmas 4.4.2/4.4.3): a one-point type with a label in `[γ, γ+ω)`, resp. above `γ`,
  amalgamates into a coface in `UniformityFamily γ`, resp. `HighGradeDominanceFamily γ`; the
  latter reads the maximal full cell.
* `KnightRealization.hasCandidates_of_coatomAmalgamation`: the full candidate bundle of
  `Knight/ModelAssembly.lean` from the supply alone — the one-point types with label `γ + 1`
  it consumes are Lemma 4.2.2's second clause, compiled in `Knight/OnePointSuccessor.lean`
  (`exists_successorOneType_of_lt`); `hasCandidates_of_coatomAmalgamation_of_onePoint` keeps
  that input explicit.
* `KnightRealization.isModel_of_coatomAmalgamation`: the residual model inputs, exactly.  From
  the supply, a realization is a model as soon as it is exactly parent-consistent, initial-segment
  covering and exact-copy servicing.

## What is deliberately not here

This module does **not** produce `CofinalHighStageModels`: it reduces faithful model construction
to the three realization invariants just named (`isModel_of_candidates`), none of which is implied
by the amalgamation package and none of which is assumed or derived here.  The countable
recursion from the package to `CofinalHighStageModels` is a separate tranche.
Construction-private, not root-exported.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open StageType AmalgamationPlan.Plan

variable {α : Ordinal.{0}} {n : ℕ}

/-! ### Coatom pairs -/

/-- A **coatom pair** on `Fin (n+2)`: two coatom faces with distinct ranges, each given by an
embedding of `Fin (n+1)`, together with explicit embeddings of their common lower face into
each of them, commuting into the filler. -/
structure CoatomPair (n : ℕ) where
  /-- The first coatom face. -/
  f₁ : Fin (n + 1) ↪ Fin (n + 2)
  /-- The second coatom face. -/
  f₂ : Fin (n + 1) ↪ Fin (n + 2)
  /-- The common lower face inside the first coatom. -/
  g₁ : Fin n ↪ Fin (n + 1)
  /-- The common lower face inside the second coatom. -/
  g₂ : Fin n ↪ Fin (n + 1)
  /-- The two routes from the lower face into the filler agree. -/
  comm : g₁.trans f₁ = g₂.trans f₂
  /-- The two coatoms are distinct faces. -/
  ne : Finset.univ.image f₁ ≠ Finset.univ.image f₂

namespace CoatomPair

/-- The canonical coatom pair at a point `a : Fin (n+2)` and a point `b'` of the `a`-face:
the coatoms omit `a` and `b := a.succAbove b'`; the lower face omits `b'` inside the first and
`b'.predAbove a` inside the second.  Commutation is
`Fin.succAbove_succAbove_succAbove_predAbove`. -/
def ofPoints (a : Fin (n + 2)) (b' : Fin (n + 1)) : CoatomPair n where
  f₁ := Fin.succAboveEmb a
  f₂ := Fin.succAboveEmb (a.succAbove b')
  g₁ := Fin.succAboveEmb b'
  g₂ := Fin.succAboveEmb (b'.predAbove a)
  comm := by
    refine Function.Embedding.ext fun k => ?_
    simp only [Function.Embedding.trans_apply, Fin.succAboveEmb_apply]
    exact (Fin.succAbove_succAbove_succAbove_predAbove a b' k).symm
  ne := by
    intro h
    have hb : a.succAbove b' ∈ Finset.univ.image (Fin.succAboveEmb a) :=
      Finset.mem_image_of_mem _ (Finset.mem_univ b')
    rw [h] at hb
    obtain ⟨k, -, hk⟩ := Finset.mem_image.mp hb
    exact Fin.succAbove_ne _ k hk

@[simp] theorem ofPoints_f₁ (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    (ofPoints a b').f₁ = Fin.succAboveEmb a := rfl

@[simp] theorem ofPoints_f₂ (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    (ofPoints a b').f₂ = Fin.succAboveEmb (a.succAbove b') := rfl

@[simp] theorem ofPoints_g₁ (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    (ofPoints a b').g₁ = Fin.succAboveEmb b' := rfl

@[simp] theorem ofPoints_g₂ (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    (ofPoints a b').g₂ = Fin.succAboveEmb (b'.predAbove a) := rfl

/-- **Compatibility** on the common lower face: both inputs restrict, along their lower-face
embeddings, to one and the same type (`(pa)_b = (pb)_a`). -/
def Compatible (C : CoatomPair n) (pa pb : S α (n + 1)) : Prop :=
  ∃ r : S α n, typeMap C.g₁ pa = some r ∧ typeMap C.g₂ pb = some r

/-- `q` is an **amalgam** of `pa` and `pb` over the coatom pair: both are literal faces of
`q` along the two coatom embeddings (`q_a = pa`, `q_b = pb`). -/
structure IsAmalgam (C : CoatomPair n) (pa pb : S α (n + 1)) (q : S α (n + 2)) : Prop where
  /-- `q` restricts to `pa` along the first coatom. -/
  face₁ : typeMap C.f₁ q = some pa
  /-- `q` restricts to `pb` along the second coatom. -/
  face₂ : typeMap C.f₂ q = some pb

/-- The two inputs of an amalgam agree on the common lower face, definedness included
(`typeMap_trans` twice and the commutation of the pair). -/
theorem IsAmalgam.typeMap_lower_eq {C : CoatomPair n} {pa pb : S α (n + 1)} {q : S α (n + 2)}
    (h : C.IsAmalgam pa pb q) : typeMap C.g₁ pa = typeMap C.g₂ pb := by
  rw [typeMap_trans _ _ q pa h.face₁, typeMap_trans _ _ q pb h.face₂, C.comm]

end CoatomPair

/-- On a scheme over `Fin n`, a cell of grade `n` has full scope
(`grade_le_card_scope`: `n ≤ |scope| ≤ n`). -/
theorem CellScheme.scope_eq_univ_of_grade_eq (C : CellScheme (ι := Fin n) Finset.univ)
    (Ξ : Cell C) (h : C.grade Ξ = n) : C.scope Ξ = Finset.univ :=
  Finset.eq_univ_of_card _ (le_antisymm (Finset.card_le_univ _)
    (by simpa [h] using C.grade_le_card_scope Ξ))

/-- A stage type on `n` points **has a maximal full cell** (Cor. 4.3.22's `Ξ ∈ D'^{A,|A|}`
with `q(Ξ) = max ran q`): a cell of grade `n` — hence of full scope,
`CellScheme.scope_eq_univ_of_grade_eq` — whose label dominates every label. -/
def StageType.HasMaximalFullCell (q : S α n) : Prop :=
  ∃ Ξ : Cell q.scheme.scheme, q.scheme.scheme.grade Ξ = n ∧ ∀ d, q.label d ≤ q.label Ξ

/-- The maximal full cell has full scope. -/
theorem StageType.HasMaximalFullCell.exists_scope_univ {q : S α n} (h : q.HasMaximalFullCell) :
    ∃ Ξ : Cell q.scheme.scheme, q.scheme.scheme.scope Ξ = Finset.univ ∧
      q.scheme.scheme.grade Ξ = n ∧ ∀ d, q.label d ≤ q.label Ξ := by
  obtain ⟨Ξ, hΞ, hmax⟩ := h
  exact ⟨Ξ, q.scheme.scheme.scope_eq_univ_of_grade_eq Ξ hΞ, hΞ, hmax⟩

/-- **Maximal coatom amalgamation supply** (Knight, Cor. 4.3.22, verbatim on `S α`): at every
`n`, every coatom pair and every compatible pair of `(n+1)`-types has an amalgam in `S α (n+2)`
with a maximal full cell.  This is the receiver for the §4.3 completion; it is consumed below
and produced nowhere in this repository. -/
def MaximalCoatomAmalgamationSupply (α : Ordinal.{0}) : Prop :=
  ∀ (n : ℕ) (C : CoatomPair n) (pa pb : S α (n + 1)), C.Compatible pa pb →
    ∃ q : S α (n + 2), C.IsAmalgam pa pb q ∧ q.HasMaximalFullCell

/-! ### Faces of `Fin`: the pivot coatom and the one-point face -/

/-- The range of `Fin.succAboveEmb p` is the coatom omitting `p`. -/
theorem image_succAboveEmb (p : Fin (n + 1)) :
    Finset.univ.image (Fin.succAboveEmb p) = Finset.univ.erase p := by
  apply Finset.coe_injective
  rw [Finset.coe_image, Finset.coe_univ, Set.image_univ, Finset.coe_erase, Finset.coe_univ,
    Fin.coe_succAboveEmb, Fin.range_succAbove, Set.compl_eq_univ_sdiff]

/-- Every plan on `Fin (n+1)` has a visible coatom: for `n = 0` the empty face, otherwise a
pivot of the step decomposition (`IsPlan.pivot_pair`). -/
theorem exists_erase_mem_plan (C : CellScheme (ι := Fin (n + 1)) Finset.univ) :
    ∃ b' : Fin (n + 1), Finset.univ.erase b' ∈ C.plan := by
  cases n with
  | zero => exact ⟨0, by simpa using C.isPlan.empty_mem⟩
  | succ n =>
    obtain ⟨a, b, ha, -, -, hz, -, -⟩ := C.isPlan.pivot_pair (by simp)
    exact ⟨a, (hz a ha).mpr (Or.inl rfl)⟩

/-- The one-point face at `a`. -/
def pointEmb (a : Fin n) : Fin 1 ↪ Fin n :=
  ⟨fun _ => a, fun i j _ => Subsingleton.elim i j⟩

theorem pointEmb_fin_one (a : Fin 1) : pointEmb a = Function.Embedding.refl (Fin 1) :=
  Function.Embedding.ext fun _ => Subsingleton.elim _ _

/-- The one-point face at `a` factors through the second coatom of the canonical pair at
`(a, b')` (`Fin.succAbove_succAbove_predAbove`). -/
theorem pointEmb_eq_trans (a : Fin (n + 2)) (b' : Fin (n + 1)) :
    pointEmb a = (pointEmb (b'.predAbove a)).trans (Fin.succAboveEmb (a.succAbove b')) :=
  Function.Embedding.ext fun _ => (Fin.succAbove_succAbove_predAbove a b').symm

/-- The initial face `Fin.castSuccEmb` is the coatom omitting the last point. -/
theorem castSuccEmb_eq_succAboveEmb_last :
    (Fin.castSuccEmb : Fin n ↪ Fin (n + 1)) = Fin.succAboveEmb (Fin.last n) :=
  Function.Embedding.ext fun i => (Fin.succAbove_last_apply i).symm

/-- The empty face is visible in every plan. -/
theorem image_fin_zero_mem_plan (f : Fin 0 ↪ Fin n)
    (C : CellScheme (ι := Fin n) Finset.univ) : Finset.univ.image f ∈ C.plan := by
  simpa using C.isPlan.empty_mem

/-! ### Finite joint amalgamation (Prop. 4.3.23's recursion) -/

/-- **Finite joint amalgamation with a one-point type**: from the supply, for every point
`a : Fin (n+2)`, every `p : S α (n+1)` on the coatom omitting `a` and every one-point type
`r : S α 1`, there is `q : S α (n+2)` with `q ↾ (A∖{a}) = p`, `q ↾ {a} = r` and a maximal
full cell.  Induction on `n`; the second coatom is a pivot of `dom p`. -/
theorem exists_amalgam_point (H : MaximalCoatomAmalgamationSupply α) :
    ∀ (n : ℕ) (a : Fin (n + 2)) (p : S α (n + 1)) (r : S α 1),
      ∃ q : S α (n + 2), typeMap (Fin.succAboveEmb a) q = some p ∧
        typeMap (pointEmb a) q = some r ∧ q.HasMaximalFullCell := by
  intro n
  induction n with
  | zero =>
    intro a p r
    obtain ⟨b', hb'⟩ := exists_erase_mem_plan p.scheme.scheme
    have hvis : Finset.univ.image (Fin.succAboveEmb b') ∈ p.scheme.scheme.plan := by
      rwa [image_succAboveEmb]
    have hvis' : Finset.univ.image (Fin.succAboveEmb (b'.predAbove a)) ∈
        r.scheme.scheme.plan := image_fin_zero_mem_plan _ _
    obtain ⟨q, hq, hmax⟩ := H 0 (CoatomPair.ofPoints a b') p r
      ⟨p.restrictFace _ hvis, typeMap_eq_some _ p hvis, by
        rw [CoatomPair.ofPoints_g₂, typeMap_eq_some _ r hvis']
        exact congrArg some (Subsingleton.elim _ _)⟩
    have hface₂ : typeMap (Fin.succAboveEmb (a.succAbove b')) q = some r := hq.face₂
    refine ⟨q, hq.face₁, ?_, hmax⟩
    rw [pointEmb_eq_trans a b', ← typeMap_trans _ _ q r hface₂, pointEmb_fin_one,
      typeMap_refl]
  | succ n ih =>
    intro a p r
    obtain ⟨b', hb'⟩ := exists_erase_mem_plan p.scheme.scheme
    have hvis : Finset.univ.image (Fin.succAboveEmb b') ∈ p.scheme.scheme.plan := by
      rwa [image_succAboveEmb]
    obtain ⟨q', hq'₁, hq'₂, -⟩ := ih (b'.predAbove a) (p.restrictFace _ hvis) r
    obtain ⟨q, hq, hmax⟩ := H (n + 1) (CoatomPair.ofPoints a b') p q'
      ⟨p.restrictFace _ hvis, typeMap_eq_some _ p hvis, hq'₁⟩
    have hface₂ : typeMap (Fin.succAboveEmb (a.succAbove b')) q = some q' := hq.face₂
    refine ⟨q, hq.face₁, ?_, hmax⟩
    rw [pointEmb_eq_trans a b', ← typeMap_trans _ _ q q' hface₂, hq'₂]

/-- **Coface existence along any coatom** (Prop. 4.3.23): from the supply, at a limit stage,
every `p : S α (n+1)` is the `a`-face of some `q : S α (n+2)` with a maximal full cell. -/
theorem exists_coface_along (hα : Order.IsSuccLimit α) (H : MaximalCoatomAmalgamationSupply α)
    (a : Fin (n + 2)) (p : S α (n + 1)) :
    ∃ q : S α (n + 2), typeMap (Fin.succAboveEmb a) q = some p ∧ q.HasMaximalFullCell := by
  obtain ⟨r⟩ := StageType.nonempty (α := α) hα 1
  obtain ⟨q, hq, -, hmax⟩ := exists_amalgam_point H n a p r
  exact ⟨q, hq, hmax⟩

/-- **Coface existence** (Prop. 4.3.23, along the initial face): from the supply, at a limit
stage, every `p : S α (n+1)` has a coface with a maximal full cell. -/
theorem exists_isCoface (hα : Order.IsSuccLimit α) (H : MaximalCoatomAmalgamationSupply α)
    (p : S α (n + 1)) : ∃ q : S α (n + 2), IsCoface p q ∧ q.HasMaximalFullCell := by
  obtain ⟨q, hq, hmax⟩ := exists_coface_along hα H (Fin.last (n + 1)) p
  exact ⟨q, by rw [IsCoface, castSuccEmb_eq_succAboveEmb_last]; exact hq, hmax⟩

/-! ### The uniformity and high-grade dominance candidates (Lemmas 4.4.2/4.4.3) -/

/-- Every `r : S α 1` is a coface of the unique `p : S α 0`. -/
theorem isCoface_zero (p : S α 0) (r : S α 1) : IsCoface p r := by
  rw [IsCoface, typeMap_eq_some _ r (image_fin_zero_mem_plan _ _)]
  exact congrArg some (Subsingleton.elim _ _)

/-- A one-point type's cells have grade `1`. -/
theorem grade_eq_one (r : S α 1) (Sig : Cell r.scheme.scheme) :
    r.scheme.scheme.grade Sig = 1 := by
  have h₁ := r.scheme.scheme.grade_pos Sig
  have h₂ := r.scheme.scheme.grade_le_card_scope Sig
  have h₃ : (r.scheme.scheme.scope Sig).card ≤ 1 :=
    (Finset.card_le_univ _).trans (by simp)
  omega

/-- A label of the `{a}`-face of `q` is a label of `q`: the amalgam's cells include the cells
of its one-point face, with the same labels (`restrictFace_label`). -/
theorem exists_label_eq_of_typeMap_point {q : S α (n + 2)} {a : Fin (n + 2)} {r : S α 1}
    (h : typeMap (pointEmb a) q = some r) (Sig : Cell r.scheme.scheme) :
    ∃ d : Cell q.scheme.scheme, q.label d = r.label Sig := by
  have hvis : Finset.univ.image (pointEmb a) ∈ q.scheme.scheme.plan :=
    (typeMap_isSome_iff _ q).mp (by rw [h]; rfl)
  rw [typeMap_eq_some _ q hvis, Option.some.injEq] at h
  subst h
  exact ⟨_, rfl⟩

/-- **Uniformity candidate** (Lemma 4.4.2's amalgamation step): from the supply and a one-point
type with a label in `[γ, γ + ω)`, every `p : S α n` has a coface in `UniformityFamily γ`. -/
theorem exists_uniformity_candidate (H : MaximalCoatomAmalgamationSupply α) (p : S α n)
    {γ : Ordinal.{0}} (r : S α 1) (Sig : Cell r.scheme.scheme)
    (hlo : ExtOrd.ofOrd γ ≤ r.label Sig) (hhi : r.label Sig < ExtOrd.ofOrd (γ + Ordinal.omega0)) :
    ∃ q ∈ UniformityFamily (α := α) γ, IsCoface p q := by
  cases n with
  | zero => exact ⟨r, ⟨Sig, hlo, hhi⟩, isCoface_zero p r⟩
  | succ n =>
    obtain ⟨q, hq, hr, -⟩ := exists_amalgam_point H n (Fin.last (n + 1)) p r
    obtain ⟨d, hd⟩ := exists_label_eq_of_typeMap_point hr Sig
    refine ⟨q, ⟨d, hd ▸ hlo, hd ▸ hhi⟩, ?_⟩
    rw [IsCoface, castSuccEmb_eq_succAboveEmb_last]
    exact hq

/-- **High-grade dominance candidate** (Lemma 4.4.3's amalgamation step): from the supply and a
one-point type with a label above `γ`, every `p : S α n` has a coface in
`HighGradeDominanceFamily γ` — the maximal full cell of the amalgam dominates that label. -/
theorem exists_highGradeDominance_candidate (H : MaximalCoatomAmalgamationSupply α)
    (p : S α n) {γ : Ordinal.{0}} (r : S α 1) (Sig : Cell r.scheme.scheme)
    (hγ : ExtOrd.ofOrd γ < r.label Sig) :
    ∃ q ∈ HighGradeDominanceFamily (α := α) γ, IsCoface p q := by
  cases n with
  | zero => exact ⟨r, ⟨Sig, grade_eq_one r Sig, hγ⟩, isCoface_zero p r⟩
  | succ n =>
    obtain ⟨q, hq, hr, Ξ, hΞ, hmax⟩ := exists_amalgam_point H n (Fin.last (n + 1)) p r
    obtain ⟨d, hd⟩ := exists_label_eq_of_typeMap_point hr Sig
    refine ⟨q, ⟨Ξ, hΞ, lt_of_lt_of_le (hd ▸ hγ) (hmax d)⟩, ?_⟩
    rw [IsCoface, castSuccEmb_eq_succAboveEmb_last]
    exact hq

/-- **The candidate bundle from coatom amalgamation, one-point input explicit**
(`Knight/ModelAssembly.lean`): the supply, together with one-point types labelled `γ + 1` for
every `γ < α` (Lemma 4.2.2's second clause), gives the full `HasCandidates` of any realization at
the stage; the (a)-clauses come from the compiled Coface lemmas through `HasCandidates.of_band`.
Modelhood itself further needs consistency, covering and copy servicing, which are not touched
here. -/
theorem KnightRealization.hasCandidates_of_coatomAmalgamation_of_onePoint {M : Type*}
    {α : LimitStage} (R : KnightRealization α M) (H : MaximalCoatomAmalgamationSupply α.1)
    (hone : ∀ γ : Ordinal.{0}, γ < α.1 →
      ∃ (r : S α.1 1) (Sig : Cell r.scheme.scheme), r.label Sig = ExtOrd.ofOrd (γ + 1)) :
    R.HasCandidates := by
  refine KnightRealization.HasCandidates.of_band ?_ ?_
  · intro n t p _ γ _ hγ
    obtain ⟨r, Sig, hr⟩ := hone γ hγ
    refine exists_uniformity_candidate H p r Sig ?_ ?_
    · rw [hr, ExtOrd.ofOrd_le_ofOrd]
      exact Order.le_succ γ
    · rw [hr, ExtOrd.ofOrd_lt_ofOrd]
      exact (add_lt_add_iff_left γ).mpr Ordinal.one_lt_omega0
  · intro n t p _ γ hγ
    obtain ⟨r, Sig, hr⟩ := hone γ hγ
    refine exists_highGradeDominance_candidate H p r Sig ?_
    rw [hr, ExtOrd.ofOrd_lt_ofOrd]
    exact Order.lt_succ γ

/-- **The candidate bundle from coatom amalgamation**: the supply alone gives the full
`HasCandidates` of any realization at the stage — the one-point successor types are
`exists_successorOneType_of_lt` (`Knight/OnePointSuccessor.lean`). -/
theorem KnightRealization.hasCandidates_of_coatomAmalgamation {M : Type*} {α : LimitStage}
    (R : KnightRealization α M) (H : MaximalCoatomAmalgamationSupply α.1) : R.HasCandidates :=
  R.hasCandidates_of_coatomAmalgamation_of_onePoint H fun _ hγ =>
    exists_successorOneType_of_lt α.2 hγ

/-- **The residual model inputs**: from the supply, a nonempty realization is a model as soon
as it is exactly parent-consistent, initial-segment covering and exact-copy servicing
(`isModel_of_candidates`).  This reduces faithful model construction to those three
invariants; it does not produce a model. -/
theorem KnightRealization.isModel_of_coatomAmalgamation {M : Type*} {α : LimitStage}
    (R : KnightRealization α M) (hM : Nonempty M) (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (hserv : R.ServicesExactCopies)
    (H : MaximalCoatomAmalgamationSupply α.1) : R.IsModel :=
  KnightRealization.isModel_of_candidates hM hcons hcov hserv
    (R.hasCandidates_of_coatomAmalgamation H)

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.StageCappedRepair
section _Consolidated_004

/-! # Capped repair with stage-valued output

The donor's own bountifulness restores the visible face literally. Strict
truncation restores the stage bound and preserves each observation below it.
The raw repair and its historical names remain available.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCoverReceiving
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CellScheme.restrictFace
variable {α : LimitStage}

/-- Every cell of a scheme on `m` points has grade at most `m`. -/
theorem grade_le_points {m : ℕ} (D : SemScheme m) (d : Cell D.scheme) : D.scheme.grade d ≤ m :=
  (CellScheme.grade_le_card_scope _ d).trans
    ((Finset.card_le_univ _).trans_eq (Fintype.card_fin _))

/-- Every cell lies below the full index `(univ, m)`. -/
theorem gradedLe_full {m : ℕ} (D : SemScheme m) (d : Cell D.scheme) :
    GradedLe (D.scheme.cell d) (Finset.univ, m) :=
  ⟨Finset.subset_univ _, grade_le_points D d⟩

/-- Strict truncation below the stage does not change caps below the stage. -/
theorem min_truncExt_of_lt {γ : ExtOrd} (hγ : γ < ofOrd α.1) (x : ExtOrd) :
    min (truncExt α.1 x) γ = min x γ :=
  min_truncExt_of_le hγ.le x

/-- An ordinal is at most its sum with a natural number. -/
theorem le_add_nat (ν : Ordinal.{0}) (m : ℕ) : ν ≤ ν + m := by
  first

    | exact le_self_add

/-- Adding a finite offset stays below a nonzero limit stage. -/
theorem add_nat_lt_limitStage {ν : Ordinal.{0}} (hν : ν < α.1) (m : ℕ) : ν + m < α.1 := by
  induction m with
  | zero => simpa using hν
  | succ m ih =>
    rw [Nat.cast_succ, ← add_assoc]
    exact α.2.succ_lt ih

/-- `ofOrd (ν + m)` is self-visible at `m`. -/
theorem selfVis_ofOrd_add_nat (ν : Ordinal.{0}) (m : ℕ) : SelfVis m (ofOrd (ν + m)) := by
  rw [selfVis_ofOrd_iff]
  have h : ν + (m : Ordinal.{0}) = limitPart ν + ((finitePart ν + m : ℕ) : Ordinal.{0}) := by
    conv_lhs => rw [← limitPart_add_finitePart ν]
    rw [add_assoc, Nat.cast_add]
  rw [h, finitePart_limitPart_add_nat]
  exact Nat.le_add_left m _

/-- **Bountifulness along an arbitrary visible face**: a lawful labelling `Q` of `D` and a stage
type `q'` on the face `g` agreeing with `Q` below a cap `γ` self-visible at `D`'s point count are
joined by a lawful labelling of `D` restricting to `q'` literally and agreeing with `Q` below
`γ`.  For a proper face this is `D.bountiful` on the pair `(g[univ], k) ≺ (univ, m)`; for the
full face the transported `q'` itself serves. -/
theorem exists_respects_extends_capped_emb {k m : ℕ} (hk : 0 < k) (D : SemScheme m)
    (g : Fin k ↪ Fin m) (hv : Finset.univ.image g ∈ D.scheme.plan) (q' : S α.1 k)
    (hs : D.restrictFace g hv = q'.scheme) {Q : Cell D.scheme → ExtOrd}
    (hQ : RespectsSemantics D.rows Q) {γ : ExtOrd} (hγ : SelfVis m γ)
    (hcap : ∀ i, min (Q (toCell D.scheme g hv i)) γ = min (q'.label (SemScheme.castCell hs i)) γ) :
    ∃ l : Cell D.scheme → ExtOrd, RespectsSemantics D.rows l ∧
      (∀ d, min (l d) γ = min (Q d) γ) ∧
      ∀ i, l (toCell D.scheme g hv i) = q'.label (SemScheme.castCell hs i) := by
  obtain ⟨Ps, pl, pb, pr⟩ := q'
  dsimp only at hs hcap ⊢
  subst hs
  set CI : Finset (Fin m) × ℕ := (Finset.univ.image g, k) with hCIdef
  set BJ : Finset (Fin m) × ℕ := (Finset.univ, m) with hBJdef
  have hcardg : (Finset.univ.image g).card = k := by
    rw [Finset.card_image_of_injective _ g.injective, Finset.card_univ, Fintype.card_fin]
  have hkm : k ≤ m := by
    rw [← hcardg]
    exact (Finset.card_le_univ _).trans_eq (Fintype.card_fin _)
  have hCI : CI ∈ Plan.gradedPlan D.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨hv, hk, by change k ≤ (Finset.univ.image g).card; rw [hcardg]⟩
  have hBJ : BJ ∈ Plan.gradedPlan D.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨D.scheme.isPlan.domain_mem, hk.trans_le hkm, by
      change m ≤ (Finset.univ : Finset (Fin m)).card
      rw [Finset.card_univ, Fintype.card_fin]⟩
  have hle : GradedLe CI BJ := ⟨Finset.subset_univ _, hkm⟩
  have hpush : pushGraded g ((Finset.univ : Finset (Fin k)), k) = CI := rfl
  let pC : D.scheme.below CI → ExtOrd :=
    (fun d => pl d.1) ∘ (belowEquiv D.scheme g hv hpush).symm
  have hpC : RespectsSemanticsBelow D.rows CI pC :=
    (pr.toBelow (Finset.univ, k)).of_restrictFace hpush
  have hall : ∀ d : Cell D.scheme, GradedLe (D.scheme.cell d) BJ := gradedLe_full D
  have hcapC : ∀ d : D.scheme.below CI,
      min (Q (CellScheme.below.mono hle d).1) γ = min (pC d) γ := by
    intro d
    have h := hcap ((belowEquiv D.scheme g hv hpush).symm d).1
    change min (Q (toCell D.scheme g hv ((belowEquiv D.scheme g hv hpush).symm d).1)) γ =
      min (pl ((belowEquiv D.scheme g hv hpush).symm d).1) γ at h
    rw [toCell_belowEquiv_symm_val] at h
    exact h
  have hc : ∀ c : Cell (D.scheme.restrictFace g hv),
      GradedLe (D.scheme.cell (toCell D.scheme g hv c)) CI := fun c =>
    (gradedLe_cell_pushGraded_iff D.scheme g hv c).mp (gradedLe_full (D.restrictFace g hv) c)
  have hface : ∀ c : Cell (D.scheme.restrictFace g hv),
      pC ⟨toCell D.scheme g hv c, hc c⟩ = pl c := by
    intro c
    change pl ((belowEquiv D.scheme g hv hpush).symm ⟨toCell D.scheme g hv c, hc c⟩).1 = pl c
    rw [belowEquiv_symm_mk]
  obtain ⟨q'', hq'', hq''γ, hq''p⟩ :=
    CoatomBoundaryExtension.lift_of_bountiful D.bountiful hCI hBJ hle
      pC (fun d => Q d.1) γ hpC (hQ.toBelow BJ) hγ hcapC
  refine ⟨fun d => q'' ⟨d, hall d⟩, hq''.toRespects hall, fun d => hq''γ ⟨d, hall d⟩,
    fun c => ?_⟩
  calc q'' ⟨toCell D.scheme g hv c, hall _⟩
      = q'' (CellScheme.below.mono hle ⟨toCell D.scheme g hv c, hc c⟩) := rfl
    _ = pC ⟨toCell D.scheme g hv c, hc c⟩ := hq''p _
    _ = pl c := hface c

/-- Stage-valued capped repair on any visible face, including the empty and full face. -/
theorem exists_stage_extends_capped_emb {k m : ℕ} (D : SemScheme m)
    (g : Fin k ↪ Fin m) (hv : Finset.univ.image g ∈ D.scheme.plan) (p : S α.1 k)
    (hs : D.restrictFace g hv = p.scheme) {v : Cell D.scheme → ExtOrd}
    (hlaw : RespectsSemantics D.rows v) {γ : ExtOrd} (hγ : SelfVis m γ)
    (hγα : γ < ofOrd α.1)
    (hcap : ∀ i, min (v (toCell D.scheme g hv i)) γ =
      min (p.label (SemScheme.castCell hs i)) γ) :
    ∃ Q : S α.1 m, ∃ he : Q.scheme = D, typeMap g Q = some p ∧
      ∀ d, min (Q.label d) γ = min (v (SemScheme.castCell he d)) γ := by
  have raw : ∃ l : Cell D.scheme → ExtOrd, RespectsSemantics D.rows l ∧
      (∀ d, min (l d) γ = min (v d) γ) ∧
      ∀ i, l (toCell D.scheme g hv i) = p.label (SemScheme.castCell hs i) := by
    by_cases hk : 0 < k
    · exact exists_respects_extends_capped_emb hk D g hv p hs hlaw hγ hcap
    · have hk0 : k = 0 := by omega
      subst k
      exact ⟨v, hlaw, fun _ => rfl,
        fun i => ((CellScheme.isEmpty_cell_fin0 _).false i).elim⟩
  obtain ⟨l, hl, hlγ, hlp⟩ := raw
  let Q := ofRespects α.2 D l hl
  refine ⟨Q, rfl, ?_, fun d => (min_truncExt_of_lt hγα (l d)).trans (hlγ d)⟩
  rw [typeMap_eq_some g Q hv, Option.some.injEq]
  have he : ∀ i, (Q.restrictFace g hv).label i = p.label (SemScheme.castCell hs i) := by
    intro i
    change truncExt α.1 (l (toCell D.scheme g hv i)) = _
    rw [hlp i]
    exact truncExt_id_of_bound (p.label_bound _)
  obtain ⟨ps, pl, pb, pr⟩ := p
  dsimp only at hs he ⊢
  cases hs
  exact StageType.ext rfl (heq_of_eq (funext he))

/-- The coface form of stage-valued repair, with an exact original scheme. -/
theorem exists_stage_extends_capped {n : ℕ} {p : S α.1 n} {D : SemScheme (n + 1)}
    (hD : ExtendsDomain p D) {v : Cell D.scheme → ExtOrd}
    (hlaw : RespectsSemantics D.rows v) {γ : ExtOrd} (hγ : SelfVis (n + 1) γ)
    (hγα : γ < ofOrd α.1)
    (hcap : ∀ d, min (v (hD.cellOf d)) γ = min (p.label d) γ) :
    ∃ Q : S α.1 (n + 1), ∃ he : Q.scheme = D, IsCoface p Q ∧
      ∀ d, min (Q.label d) γ = min (v (SemScheme.castCell he d)) γ := by
  apply exists_stage_extends_capped_emb D Fin.castSuccEmb hD.visible p hD.restrict hlaw hγ hγα
  intro i
  have hcast : SemScheme.castCell hD.restrict.symm (SemScheme.castCell hD.restrict i) = i :=
    Fin.ext rfl
  simpa only [ExtendsDomain.cellOf, hcast] using
    hcap (SemScheme.castCell hD.restrict i)

end VaughtConjecture.Knight.FiniteCoverReceiving

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.FiniteCoverReceivingCore
section _Consolidated_005

/-! # Finite-cover receiving at one stage

**Transfer of an arbitrary finite legal donor over an exact realized root**, retaining the donor's
literal scheme and agreeing with it below a requested cutoff, without spending stage blocks
(newapproach17 new33 §3): finite-cut receiving (supplied independently of modelhood) is
applied one point at a time along a saturated chain of visible faces of the donor's plan
(`IsPlan.exists_visible_card_succ_superface`), at one auxiliary cap `γ` self-visible at the
donor's point count and above the requested cutoff.  Before each application the donor is
**repaired to the actual current receiving root**: bountifulness of the donor's own scheme
(`exists_respects_extends_capped_emb`, the arbitrary-embedding form of
`exists_respects_extends_capped`) installs the received face literally while retaining every
`γ`-cap, and the stage bound is restored by strict truncation (`truncExt`), which does not
disturb the `γ`-caps since `γ` lies below the stage.  Agreement below the cap is never treated
as equality of the intermediate roots: the next candidate restricts to the actual received type
exactly.  `finiteCoverReceiving` then chooses the cap `ofOrd (ν + m)` for the requested cutoff
`ofOrd ν` and caps down.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FiniteCoverReceiving

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CellScheme.restrictFace

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-- **Finite-cover receiving at an auxiliary cap.**  For a donor `Q` on `m` points whose face `f`
is the realized root `t ↦ p`, and a cap `γ` self-visible at `m`, proper and below the stage,
`r = m - n` applications of finite-cut receiving along a saturated visible chain of `Q`'s plan,
each preceded by a repair of the donor to the actual current root, produce an actual tuple `u`
over `t` on `Q`'s exact scheme agreeing with `Q` below `γ`. -/
theorem receive_cover_at_cap_of_receiving (hcons : R.IsExactParentConsistent)
    (hFC : FiniteCutReceiving R) {γ : ExtOrd} (hγbot : ⊥ < γ)
    (hγα : γ < ofOrd α.1) (r : ℕ) :
    ∀ {n m : ℕ} (Q : S α.1 m), SelfVis m γ → ∀ (f : Fin n ↪ Fin m), n + r = m →
      ∀ (t : Fin n ↪ M) (p : S α.1 n), typeMap f Q = some p → R.eval t = some p →
        ∃ (u : Fin m ↪ M) (Q' : S α.1 m), f.trans u = t ∧ R.eval u = some Q' ∧
          ∃ h : Q'.scheme = Q.scheme,
            ∀ d, min (Q'.label d) γ = min (Q.label (SemScheme.castCell h d)) γ := by
  induction r with
  | zero =>
    intro n m Q _ f hcard t p hp ht
    subst hcard
    have hbij : Function.Bijective f := Finite.injective_iff_bijective.mp f.injective
    let e : Fin n ≃ Fin (n + 0) := Equiv.ofBijective f hbij
    let g : Fin (n + 0) ↪ Fin n := e.symm.toEmbedding
    have hfg : f.trans g = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.symm_apply_apply i
    have hgf : g.trans f = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.apply_symm_apply i
    refine ⟨g.trans t, Q, ?_, ?_, rfl, fun _ => rfl⟩
    · rw [← Function.Embedding.trans_assoc, hfg, Function.Embedding.refl_trans]
    · have h1 := hcons t p g ht
      rw [h1]
      change typeMap g p = some Q
      rw [typeMap_trans g f Q p hp, hgf, typeMap_refl]
  | succ r ih =>
    intro n m Q hγ f hcard t p hp ht
    -- a one-coordinate visible superface of `f`'s face
    have hvis : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
      (typeMap_isSome_iff f Q).mp (by rw [hp]; rfl)
    have hcardF : (Finset.univ.image f).card = n := by
      rw [Finset.card_image_of_injective _ f.injective, Finset.card_univ, Fintype.card_fin]
    have hne : Finset.univ.image f ≠ (Finset.univ : Finset (Fin m)) := by
      intro heq
      rw [heq, Finset.card_univ, Fintype.card_fin] at hcardF
      omega
    obtain ⟨C, hC, hsub, hcardC⟩ :=
      Q.scheme.scheme.isPlan.exists_visible_card_succ_superface hvis hne
    obtain ⟨c, hcC, hcF⟩ := Finset.exists_of_ssubset hsub
    have hcf : c ∉ Set.range f := by
      rintro ⟨i, rfl⟩
      exact hcF (Finset.mem_image_of_mem f (Finset.mem_univ i))
    have himage : Finset.univ.image (snoc f c hcf) = C := by
      apply Finset.eq_of_subset_of_card_le
      · intro x hx
        obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
        induction i using Fin.lastCases with
        | last => rw [snoc_apply_last]; exact hcC
        | cast j =>
          rw [snoc_apply_castSucc]
          exact hsub.subset (Finset.mem_image_of_mem f (Finset.mem_univ j))
      · rw [hcardC, hcardF, Finset.card_image_of_injective _ (snoc f c hcf).injective,
          Finset.card_univ, Fintype.card_fin]
    set g : Fin (n + 1) ↪ Fin m := snoc f c hcf with hgdef
    have hvg : Finset.univ.image g ∈ Q.scheme.scheme.plan := himage ▸ hC
    -- the one-point candidate: the donor's restriction to the superface
    set p' : S α.1 (n + 1) := Q.restrictFace g hvg with hp'def
    have hp' : typeMap g Q = some p' := typeMap_eq_some g Q hvg
    have hcof : IsCoface p p' := by
      change typeMap Fin.castSuccEmb p' = some p
      rw [typeMap_trans Fin.castSuccEmb g Q p' hp', hgdef, castSuccEmb_trans_snoc]
      exact hp
    -- finite-cut receiving at the cap
    obtain ⟨y, hy, q', hq', h, hagree⟩ :=
      hFC t p ht p' hcof γ hγbot hγα
    -- repair the donor to the actual received root, retaining the `γ`-caps
    obtain ⟨⟨Ds, labels, bounds, lawful⟩, hDs, hQ₁g, hQ₁γ⟩ :=
      exists_stage_extends_capped_emb Q.scheme g hvg q' h.symm Q.respects hγ hγα
        (fun i => (hagree (SemScheme.castCell h.symm i)).symm)
    dsimp only at hDs
    subst Ds
    let Q₁ : S α.1 m := ⟨Q.scheme, labels, bounds, lawful⟩
    -- the induction hypothesis over the received root
    obtain ⟨u, Q', hgu, hu, h', hagree'⟩ :=
      ih Q₁ hγ g (by omega) (snoc t y hy) q' hQ₁g hq'
    refine ⟨u, Q', ?_, hu, h', fun d => (hagree' d).trans (hQ₁γ _)⟩
    have hf : f = Fin.castSuccEmb.trans g := (castSuccEmb_trans_snoc f c hcf).symm
    rw [hf, Function.Embedding.trans_assoc, hgu, castSuccEmb_trans_snoc]

/-- **Finite-cover receiving.**  Over an exact realized root `t ↦ p`, every finite legal donor
`Q` whose face `f` is `p` is received below any proper cutoff `δ` below the stage: an actual
tuple `u` over `t` on `Q`'s exact scheme agrees with `Q` below `δ`.  No stage block is spent. -/
theorem finiteCoverReceiving_of_receiving (hcons : R.IsExactParentConsistent)
    (hFC : FiniteCutReceiving R) {n m : ℕ} (Q : S α.1 m) (f : Fin n ↪ Fin m)
    (t : Fin n ↪ M) (p : S α.1 n) (hp : typeMap f Q = some p) (ht : R.eval t = some p)
    (δ : ExtOrd) (hδbot : ⊥ < δ) (hδα : δ < ofOrd α.1) :
    ∃ (u : Fin m ↪ M) (Q' : S α.1 m), f.trans u = t ∧ R.eval u = some Q' ∧
      ∃ h : Q'.scheme = Q.scheme,
        ∀ d, min (Q'.label d) δ = min (Q.label (SemScheme.castCell h d)) δ := by
  obtain ⟨ν, rfl, hν⟩ : ∃ ν : Ordinal.{0}, δ = ofOrd ν ∧ ν < α.1 := by
    rcases ExtOrd.cases δ with rfl | rfl | ⟨ν, rfl⟩
    · exact absurd hδbot (lt_irrefl _)
    · exact absurd hδα (not_lt.mpr le_top)
    · exact ⟨ν, rfl, ofOrd_lt_ofOrd.mp hδα⟩
  have hnm : n ≤ m := by
    have := Fintype.card_le_of_embedding f
    simpa only [Fintype.card_fin] using this
  obtain ⟨u, Q', hfu, hu, h, hagree⟩ :=
    receive_cover_at_cap_of_receiving hcons hFC (γ := ofOrd (ν + m))
    (bot_lt_ofOrd _) (ofOrd_lt_ofOrd.mpr (add_nat_lt_limitStage hν m)) (m - n) Q
    (selfVis_ofOrd_add_nat ν m) f (by omega) t p hp ht
  exact ⟨u, Q', hfu, hu, h, fun d => GradeTailRestoration.cap_below (hagree d)
    (ofOrd_le_ofOrd.mpr (le_add_nat ν m))⟩

end VaughtConjecture.Knight.FiniteCoverReceiving

end

end _Consolidated_005
