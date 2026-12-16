/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.AmalgamationPlan.Part02
public import VaughtConjecture.Core.All
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part03
public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part06
public import VaughtConjecture.Knight.Part26
public import VaughtConjecture.Knight.Part30
public import VaughtConjecture.Knight.Part31
public import VaughtConjecture.Knight.Part32
public import VaughtConjecture.Order.FiniteSupportClosure
public import VaughtConjecture.Spectrum.All

/-!
# `VaughtConjecture.Knight.Part33`

Consolidated from 5 module(s) to reduce build overhead.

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

-- Source: VaughtConjecture.Knight.LowOnlyResidualClassificationCore
section _Consolidated_002

/-! # Cap-native rooted classification of the residual

A directional step needs source consistency, covering and a top-grade bound. The target
supplies consistency, finite-cut receiving, an eventual constant top-grade tail, and
flexibility. Two-sided comparison uses these data on each side and preserves the supplied
common root coordinatewise. No old-model reconstruction is used.

A constant tail here is `KnightRealization.IsCoinitial`: above every context is a context
whose every extension has the stated grade. The zero-grade converse is not part of this API.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyResidualClassification
open TypeTower StageType KnightRealization Value ExtOrd
noncomputable section
universe w
variable {α : LimitStage} {M₁ M₂ : Type w}
  {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}

/-- Extend an exact common chart to cover a scheduled point on the first side.
Only the receiving side needs to be in the residual branch. -/
theorem exists_step_left_of_receiving
    (hcons₁ : W₁.IsExactParentConsistent) (hcov₁ : W₁.IsInitialSegmentCovering)
    (hcons₂ : W₂.IsExactParentConsistent) (hFC₂ : FiniteCutReceiving W₂) {K : ℕ}
    (hbound₁ : ∀ x : W₁.LabelledExt, x.type.topGrade ≤ K)
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B)
    (nd : CommonChartNode (A₁ := W₁) (A₂ := W₂)) (x : M₁) :
    ∃ (next : CommonChartNode (A₁ := W₁) (A₂ := W₂)) (emb : Fin nd.arity ↪ Fin next.arity),
      emb.trans next.tuple₁ = nd.tuple₁ ∧ emb.trans next.tuple₂ = nd.tuple₂ ∧
      ∃ i, next.tuple₁ i = x := by
  classical
  by_cases hx : x ∈ Set.range nd.tuple₁
  · obtain ⟨i, hi⟩ := hx
    exact ⟨nd, Function.Embedding.refl _, Function.Embedding.refl_trans _,
      Function.Embedding.refl_trans _, i, hi⟩
  -- Use the least actual support of the old chart and the requested point.
  obtain ⟨c, g, hg, _hull⟩ := FiniteHull.exists_hull_chart
    hcons₁ hcov₁ (snoc nd.tuple₁ x hx)
  let f : Fin nd.arity ↪ Fin c.arity := Fin.castSuccEmb.trans g
  have hfs : f.trans c.tuple = nd.tuple₁ := by
    change (Fin.castSuccEmb.trans g).trans c.tuple = _
    rw [Function.Embedding.trans_assoc, hg, castSuccEmb_trans_snoc]
  have hfp : typeMap f c.type = some nd.type := by
    have h := hcons₁ c.tuple c.type f c.eval_eq
    rw [hfs, nd.eval₁] at h
    exact h.symm
  have hPK : ∀ d, c.type.label d = ⊤ → c.type.scheme.scheme.grade d ≤ K := fun _ hd =>
    (le_csSup c.type.topGrades_bddAbove (grade_mem_topGrades hd)).trans (hbound₁ c)
  obtain ⟨u, hfu, hu⟩ := LowOnlyResidualReceiving.receive_cover_of_tail hcons₂ hFC₂ hcoin₂ hKpos
    hres₂ c.type hPK f
    nd.tuple₂ nd.type hfp nd.eval₂
  refine ⟨⟨c.arity, c.tuple, u, c.type, c.eval_eq, hu⟩, f, hfs, hfu,
    g (Fin.last nd.arity), ?_⟩
  have hlast := congrArg (fun t : Fin (nd.arity + 1) ↪ M₁ => t (Fin.last nd.arity)) hg
  simpa only [Function.Embedding.trans_apply, snoc_apply_last] using hlast

/-- Exact chart density follows from the constructed receiver on both sides. -/
theorem stepSupply_of_receiving (hcons₁ : W₁.IsExactParentConsistent)
    (hcov₁ : W₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving W₁) (hcons₂ : W₂.IsExactParentConsistent)
    (hcov₂ : W₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving W₂) {K : ℕ}
    (hcoin₁ : KnightRealization.IsCoinitial {x : W₁.LabelledExt | x.type.topGrade = K})
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres₁ : ∀ {k : ℕ} (B : Fin k ↪ M₁), ¬ TopSupportRigidCore.RigidCore W₁ B)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B) :
    CommonChartStepSupply (A₁ := W₁) (A₂ := W₂) := by
  intro nd z
  rcases z with x | y
  · obtain ⟨next, emb, h₁, h₂, hx⟩ := exists_step_left_of_receiving hcons₁ hcov₁ hcons₂ hFC₂
      (topGrade_le_of_isCoinitial hcoin₁) hcoin₂ hKpos hres₂ nd x
    exact ⟨⟨next, emb, h₁, h₂, fun _ hx' => (Sum.inl.inj hx') ▸ hx,
      fun _ hy => absurd hy Sum.inl_ne_inr⟩⟩
  · obtain ⟨next, emb, h₂, h₁, hy⟩ := exists_step_left_of_receiving hcons₂ hcov₂ hcons₁ hFC₁
      (topGrade_le_of_isCoinitial hcoin₂) hcoin₁ hKpos hres₁
      (TopSupportRigidCore.swapNode nd) y
    exact ⟨⟨TopSupportRigidCore.swapNode next, emb, h₁, h₂,
      fun _ hx => absurd hx Sum.inr_ne_inl, fun _ hy' => (Sum.inr.inj hy') ▸ hy⟩⟩

/-- **Root-preserving residual classification**: in the positive finite-characteristic
residual, every common chart of two countable models extends to an isomorphism carrying the
one tuple onto the other coordinatewise. -/
theorem exists_iso_of_commonChart_of_receiving [Countable M₁] [Countable M₂]
    [Nonempty M₁] [Nonempty M₂]
    (hcons₁ : W₁.IsExactParentConsistent) (hcov₁ : W₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving W₁) (hcons₂ : W₂.IsExactParentConsistent)
    (hcov₂ : W₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving W₂) {K : ℕ}
    (hcoin₁ : KnightRealization.IsCoinitial {x : W₁.LabelledExt | x.type.topGrade = K})
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres₁ : ∀ {k : ℕ} (B : Fin k ↪ M₁), ¬ TopSupportRigidCore.RigidCore W₁ B)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B)
    {k : ℕ} (t₁ : Fin k ↪ M₁) (t₂ : Fin k ↪ M₂) {p : S α.1 k}
    (h₁ : W₁.eval t₁ = some p) (h₂ : W₂.eval t₂ = some p) :
    ∃ e : W₁.Iso W₂, ∀ i, e.1 (t₁ i) = t₂ i :=
  exists_iso_of_commonChartStepSupply hcons₁ hcons₂ ⟨k, t₁, t₂, p, h₁, h₂⟩
    (stepSupply_of_receiving hcons₁ hcov₁ hFC₁ hcons₂ hcov₂ hFC₂ hcoin₁ hcoin₂ hKpos hres₁ hres₂)

/-- At any limit stage, at most one countable residual class has each positive
finite characteristic. -/
theorem nonempty_iso_of_receiving [Countable M₁] [Countable M₂]
    [Nonempty M₁] [Nonempty M₂]
    (hcons₁ : W₁.IsExactParentConsistent) (hcov₁ : W₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving W₁) (hcons₂ : W₂.IsExactParentConsistent)
    (hcov₂ : W₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving W₂) {K : ℕ}
    (hcoin₁ : KnightRealization.IsCoinitial {x : W₁.LabelledExt | x.type.topGrade = K})
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres₁ : ∀ {k : ℕ} (B : Fin k ↪ M₁), ¬ TopSupportRigidCore.RigidCore W₁ B)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B) :
    Nonempty (W₁.Iso W₂) := by
  obtain ⟨p₁, hp₁⟩ := exists_eval_empty_of_structural hcons₁ hcov₁
  obtain ⟨p₂, hp₂⟩ := exists_eval_empty_of_structural hcons₂ hcov₂
  obtain rfl : p₁ = p₂ := Subsingleton.elim _ _
  obtain ⟨e, -⟩ := exists_iso_of_commonChart_of_receiving hcons₁ hcov₁ hFC₁
    hcons₂ hcov₂ hFC₂ hcoin₁ hcoin₂ hKpos hres₁ hres₂
    Function.Embedding.ofIsEmpty Function.Embedding.ofIsEmpty hp₁ hp₂
  exact ⟨e⟩

end
end VaughtConjecture.Knight.LowOnlyResidualClassification

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.TopGradeTerminalCounting
section _Consolidated_003

/-! # Counting terminal classes directly from top-grade behaviour

At a countable stage the models are covered by countably many conditions, each met by
at most one isomorphism class:

* an actual globally rigid core of a given finite type (rigid-core comparison);
* no globally rigid core, and top grade eventually a given `K` (cap-native residual
  comparison, which consumes the coinitial top-grade tail itself);
* hollow top-grade growth (hollow-growth comparison).

The top-grade dichotomy places every model without a core in the second or third
condition. Eventual top grade zero leaves no actual top cell, so the empty tuple is then a
globally rigid core; the second condition therefore only occurs with `K > 0`.

No characteristic arity, stable spectrum, or characteristic-based growth predicate on
terminal classes is used. Growth prolongation and hollow-growth comparison are consumed
as hypotheses here and supplied in `ConstructedTerminalCountability`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.TopGradeTerminalCounting
open TypeTower StageType KnightRealization Value ExtOrd TopSupport Cardinal
noncomputable section
universe w
variable {α : LimitStage} {M : Type w} {W : KnightRealization α M}

/-- Countably many conditions, each met by at most one member of a family and jointly
covering it, make the family countable. -/
theorem countable_of_cover {ι κ : Type*} [Countable κ] (P : κ → ι → Prop)
    (hsub : ∀ c i j, P c i → P c j → i = j) (hcover : ∀ i, ∃ c, P c i) : Countable ι :=
  CountableCover.countable_of_cover P hsub hcover

/-- **Eventual top grade zero gives a rigid core**: every actual top grade is then zero,
so no actual cover has a top cell, and every tuple (in particular the empty one) is a
globally rigid core. -/
theorem rigidCore_of_isCoinitial_zero
    (hcoin : KnightRealization.IsCoinitial {x : W.LabelledExt | x.type.topGrade = 0})
    {k : ℕ} (B : Fin k ↪ M) : TopSupportRigidCore.RigidCore W B := by
  intro m C c hc e he H hH ht
  apply Set.Subset.antisymm hH.subset
  intro d hd
  have hg : c.scheme.scheme.grade d ≤ 0 :=
    (le_csSup c.topGrades_bddAbove (grade_mem_topGrades (mem_topSet.mp hd))).trans
      (topGrade_le_of_isCoinitial hcoin ⟨m, C, c, hc⟩)
  exact ((c.scheme.scheme.grade_pos d).ne' (Nat.le_zero.mp hg)).elim

/-- Without a globally rigid core, an eventual top grade is positive. -/
theorem pos_of_isCoinitial {K : ℕ}
    (hcoin : KnightRealization.IsCoinitial {x : W.LabelledExt | x.type.topGrade = K})
    (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore W B) : 0 < K := by
  rcases Nat.eq_zero_or_pos K with rfl | hK
  · exact (hres (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
      (rigidCore_of_isCoinitial_zero hcoin _)).elim
  · exact hK

/-- **At most one coreless class per eventual top grade**: two countable models at the
same stage without globally rigid cores, whose top grades are eventually the same `K`,
are isomorphic. Positivity of `K` is derived, not assumed. -/
theorem nonempty_iso_of_isCoinitial {M₁ M₂ : Type w} [Countable M₁] [Countable M₂]
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (hM₁ : W₁.IsModel) (hM₂ : W₂.IsModel) {K : ℕ}
    (hcoin₁ : KnightRealization.IsCoinitial {x : W₁.LabelledExt | x.type.topGrade = K})
    (hcoin₂ : KnightRealization.IsCoinitial {x : W₂.LabelledExt | x.type.topGrade = K})
    (hres₁ : ∀ {k : ℕ} (B : Fin k ↪ M₁), ¬ TopSupportRigidCore.RigidCore W₁ B)
    (hres₂ : ∀ {k : ℕ} (B : Fin k ↪ M₂), ¬ TopSupportRigidCore.RigidCore W₂ B) :
    Nonempty (W₁.Iso W₂) := by
  have := hM₁.nonempty
  have := hM₂.nonempty
  exact LowOnlyResidualClassification.nonempty_iso_of_receiving hM₁.consistent hM₁.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₁) hM₂.consistent hM₂.covering
    (OrdinaryModelReceiving.finiteCutReceiving hM₂) hcoin₁ hcoin₂
    (pos_of_isCoinitial hcoin₁ hres₁) hres₁ hres₂

/-- **Counting by top-grade conditions.** At a countable stage, a pairwise non-isomorphic
family of countable models is countable when its growth members are hollow and hollow
growth members compare. The cover: an actual rigid core of a given finite type; no rigid
core and eventual top grade a given `K`; hollow growth. -/
theorem countable {ι : Type*} (hα : α.1.card ≤ Cardinal.aleph0)
    {N : ι → Type w} [∀ i, Countable (N i)]
    (W : ∀ i, KnightRealization α (N i)) (hW : ∀ i, (W i).IsModel)
    (hhollow : ∀ i, (W i).HasTopGradeGrowth → (W i).IsHollow)
    (hcompare : ∀ i j, (W i).HasTopGradeGrowth → (W j).HasTopGradeGrowth →
      (W i).IsHollow → (W j).IsHollow → Nonempty ((W i).Iso (W j)))
    (hanti : ∀ i j, i ≠ j → IsEmpty ((W i).Iso (W j))) : Countable ι := by
  have : ∀ n, Countable (S α.1 n) := fun n => StageType.countable_S hα n
  have heq : ∀ i j, Nonempty ((W i).Iso (W j)) → i = j := by
    intro i j h
    by_contra hne
    exact (hanti i j hne).false h.some
  refine countable_of_cover (κ := (Σ n : ℕ, S α.1 n) ⊕ ℕ ⊕ Unit)
    (Sum.elim
      (fun p i => ∃ B : Fin p.1 ↪ N i,
        (W i).eval B = some p.2 ∧ TopSupportRigidCore.RigidCore (W i) B)
      (Sum.elim
        (fun K i => (∀ {k : ℕ} (B : Fin k ↪ N i), ¬ TopSupportRigidCore.RigidCore (W i) B) ∧
          KnightRealization.IsCoinitial {x : (W i).LabelledExt | x.type.topGrade = K})
        (fun _ i => (W i).HasTopGradeGrowth ∧ (W i).IsHollow))) ?_ ?_
  · rintro (⟨k, p⟩ | K | ⟨⟩) i j hi hj
    · obtain ⟨B₁, h₁, r₁⟩ := hi
      obtain ⟨B₂, h₂, r₂⟩ := hj
      exact heq i j (TopSupportRigidCore.nonempty_iso_of_rigidCores (hW i) (hW j) h₁ h₂ r₁ r₂)
    · exact heq i j (nonempty_iso_of_isCoinitial (hW i) (hW j) hi.2 hj.2 hi.1 hj.1)
    · exact heq i j (hcompare i j hi.1 hj.1 hi.2 hj.2)
  · intro i
    by_cases hcore : ∃ (k : ℕ) (B : Fin k ↪ N i), TopSupportRigidCore.RigidCore (W i) B
    · obtain ⟨k, B, b, hb, hr⟩ := TopSupportRigidCore.exists_labelled_core (hW i) hcore
      exact ⟨.inl ⟨k, b⟩, B, hb, hr⟩
    · rcases (hW i).hasTopGradeGrowth_or_coinitial_constant with hg | ⟨K, hK⟩
      · exact ⟨.inr (.inr ()), hg, hhollow i hg⟩
      · exact ⟨.inr (.inl K), fun B hB => hcore ⟨_, B, hB⟩, hK⟩

/-- **Terminal countability from top-grade behaviour.** At a countable block, the terminal
classes are countable once non-hollow growth prolongs and hollow growth models compare.
Terminality turns the prolongation into hollowness of every growth representative. -/
theorem countable_terminalClass {ρ : Ordinal.{0}} (hρ : ρ < (aleph 1).ord)
    (hprolong : ∀ W : TerminalModel ρ, ¬ W.1.IsHollow → W.1.HasTopGradeGrowth →
      W.1.ProlongsToIn IsModelClass (blockStage_le_succ ρ))
    (hcompare : ∀ W V : TerminalModel ρ,
      W.1.HasTopGradeGrowth → V.1.HasTopGradeGrowth → W.1.IsHollow → V.1.IsHollow →
        Nonempty (W.1.Iso V.1)) : Countable (TerminalClass ρ) := by
  apply countable
    (Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp (blockLevel_lt_ord_aleph_one hρ)))
    (fun q : TerminalClass ρ => q.out.1) (fun q => q.out.2.1)
  · intro q hg
    by_contra hn
    exact q.out.2.2 (hprolong q.out hn hg)
  · intro q r
    exact hcompare q.out r.out
  · intro q r hne
    exact ⟨fun e => hne (Quotient.out_equiv_out.mp ⟨e⟩)⟩

/-- The same count in the neutral per-rank fibre contract. -/
theorem countableTerminalFibres_of_growth_results
    (hprolong : ∀ (ρ : Ordinal.{0}), ρ < (aleph 1).ord → ∀ W : TerminalModel ρ,
      ¬ W.1.IsHollow → W.1.HasTopGradeGrowth →
        W.1.ProlongsToIn IsModelClass (blockStage_le_succ ρ))
    (hcompare : ∀ (ρ : Ordinal.{0}), ρ < (aleph 1).ord →
      ∀ W V : TerminalModel ρ,
        W.1.HasTopGradeGrowth → V.1.HasTopGradeGrowth → W.1.IsHollow → V.1.IsHollow →
          Nonempty (W.1.Iso V.1)) : CountableTerminalFibres := by
  intro ρ hρ
  exact Cardinal.mk_le_aleph0_iff.mpr
    (countable_terminalClass hρ (hprolong ρ hρ) (hcompare ρ hρ))

end
end VaughtConjecture.Knight.TopGradeTerminalCounting

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ConstructedTerminalCountability
section _Consolidated_004

/-! # Constructed terminal countability, before the spectrum applications

Non-hollow growth prolongs; hollow growth models compare. Together with the
top-grade count of `TopGradeTerminalCounting` (rigid cores, eventual top grade,
hollow growth), these give countable terminal fibres. The count consumes the
coinitial top-grade tail directly; it does not pass through characteristic.
Neither cofinal high-stage existence nor an exact-cardinality conclusion is an
input. Both cardinality and expansion-domain thinness consume this producer.

The historical namespace and theorem names are retained. This separates the
producer from the cardinality application, not from all rank-related imports
inside the existing classification infrastructure.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ConstructedSpectrumEndpoint
open TypeTower KnightRealization
universe w

/-- The constructed non-hollow growth prolongation producer at every block stage. -/
theorem growthAnchorProlongationAt {M : Type w} {ρ : Ordinal.{0}}
    {W : KnightRealization (blockStage ρ) M} (hW : W.IsModel) :
    GrowthAnchorProlongationAt W := by
  rintro ⟨hh, hg⟩
  rw [prolongsToIn_isModelClass_iff_on]
  exact NonHollowGrowthReceiving.prolongsToOnIn_of_eq_nextBlock hW hh hg
    (blockStage_succ_eq_nextBlock ρ) _

/-- Every countable-rank terminal fibre has countably many isomorphism classes. -/
theorem countableTerminalFibres : CountableTerminalFibres :=
  TopGradeTerminalCounting.countableTerminalFibres_of_growth_results
    (fun _ _ W hh hg => growthAnchorProlongationAt W.2.1 ⟨hh, hg⟩)
    (fun _ _ W V hgW hgV hhW hhV =>
      HollowGrowth.nonempty_iso W.2.1 V.2.1 hgW hgV hhW hhV)

end VaughtConjecture.Knight.ConstructedSpectrumEndpoint

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ExpansionDomainEndpoint
section _Consolidated_005

/-! # Spectrum and thinness without global termination

Countable terminal losses and limit continuity give countable exceptions to
uniform logical comparison. Scott separation makes the persistent core a subsingleton;
counting that core and the `ℵ₁` countable complements gives the upper bound without Morley.
Locally constructed top-free terminal models supply nonempty successor losses and the lower
bound. Direct analytic BF boundedness supplies thinness separately.

This is the recommended combined spectrum/thinness entry point. It never needs
to prove that every counted class eventually stops. Historical cardinality
proofs remain separate; the old perfect-set names delegate here. The theorem
is about the repository's infinitary sentence and defined spectrum, not a
first-order Vaught statement; mathematical definitional review remains separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ExpansionDomainEndpoint

open FirstOrder Language Cardinal Spectrum StoppingRankFiltration

/-- All construction receipts for generic filtration counting and sentence separation. -/
def certificate : FiltrationCertificate Classes knightLang.Sentenceω realizes :=
  ExpansionDomain.filtrationCertificate ConstructedSpectrumEndpoint.countableTerminalFibres
    ExpansionDomain.cofinal_losses

/-- The certificate supplies cardinality and sentence-minimality; countable BF quotients
and analytic boundedness supply thinness independently of sentence recovery. -/
theorem filtration_conclusions :
    #Classes = aleph 1 ∧ knightSentence.IsThinOnNatModels ∧
      ∀ φ, ({q : Classes | realizes φ q} : Set Classes).Countable ∨
        ({q : Classes | ¬ realizes φ q} : Set Classes).Countable :=
  ⟨certificate.cardinality,
    ExpansionDomain.isThinOnNatModels_of_bfBoundedness
      ConstructedSpectrumEndpoint.countableTerminalFibres,
    certificate.countable_truth_side⟩

/-- Direct boundedness thinness from uniform finite-cover comparison and countable
terminal fibres. Neither sentence-minimality nor sentence recovery is used. -/
theorem isThinOnNatModels : knightSentence.IsThinOnNatModels :=
  ExpansionDomain.isThinOnNatModels_of_bfBoundedness
    ConstructedSpectrumEndpoint.countableTerminalFibres

/-- Exact spectrum from Scott-separated core counting and local losses. Neither thinness,
Morley counting, nor eventual departure is used in this proof. -/
theorem natModelSpectrum_eq_aleph_one : natModelSpectrum knightSentence = aleph 1 := by
  rw [natModelSpectrum_knightSentence]
  exact certificate.cardinality

/-- The standard direct upper bound, retained under the existing public name. -/
theorem natModelSpectrum_le_aleph_one : natModelSpectrum knightSentence ≤ aleph 1 :=
  natModelSpectrum_eq_aleph_one.le

/-- The all-countable-carrier spectrum agrees, since there are no finite models. -/
theorem allCountableSpectrum_eq_aleph_one : allCountableSpectrum knightSentence = aleph 1 :=
  allCountableSpectrum_knightSentence.trans natModelSpectrum_eq_aleph_one

/-- The natural-number perfect-set property fails, independently of global termination. -/
theorem not_vaughtConjecturePerfectSetFor : ¬ VaughtConjecturePerfectSetFor knightSentence :=
  not_vaughtConjecturePerfectSetFor_of_thin
    (by rw [natModelSpectrum_eq_aleph_one]; exact aleph0_lt_aleph_one) isThinOnNatModels

/-- The all-countable perfect-set property fails, with the finite-tier guard explicit. -/
theorem not_allCountableVaughtConjecturePerfectSetFor :
    ¬ AllCountableVaughtConjecturePerfectSetFor knightSentence :=
  not_allCountableVaughtConjecturePerfectSetFor_of_thin
    (by rw [allCountableSpectrum_eq_aleph_one]; exact aleph0_lt_aleph_one)
    isThinOnNatModels hasNoFiniteModels_knightSentence

end VaughtConjecture.Knight.ExpansionDomainEndpoint

end

end _Consolidated_005
