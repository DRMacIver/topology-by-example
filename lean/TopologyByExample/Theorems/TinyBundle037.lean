/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import TopologyByExample.Theorems.CountableLocalOrder
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.ReciprocalSubsets
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SparseTwin041
public import TopologyByExample.Theorems.TinyBundle028

/-!
# `TopologyByExample.Theorems.TinyBundle037`

Antichain bundle of 8 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AbelianOrbitCore
section _Consolidated_001

/-!
# Maximal orbit closures for abelian torsion groups

A maximal infinite orbit closure of a compact Hausdorff space with finitely many
orbits and abelian torsion homeomorphism group is clopen. All orbits inside it
are dense there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- A clopen subspace inherits commutativity of the full homeomorphism group. -/
theorem abelianHomeomorphismGroup_of_isClopen [AbelianHomeomorphismGroup X]
    {s : Set X} (hs : IsClopen s) : AbelianHomeomorphismGroup s := by
  classical
  let e : s ⊕ ↥(sᶜ) ≃ₜ X := (Equiv.Set.sumCompl s).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hs.isOpen.isOpenMap_subtypeVal, hs.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : AbelianHomeomorphismGroup (s ⊕ ↥(sᶜ)) :=
    (Homeomorph.abelianHomeomorphismGroup_iff e).mpr inferInstance
  exact (sum_abelian_reflects (X := s) (Y := ↥(sᶜ))).1

namespace AbelianOrbit

/-- Closure of an orbit under all homeomorphisms. -/
def hull (x : X) : Set X := closure (range fun g : X ≃ₜ X ↦ g x)

private theorem mem_hull (x : X) : x ∈ hull x := subset_closure ⟨Homeomorph.refl X, rfl⟩

private theorem hull_apply (g : X ≃ₜ X) (x : X) : hull (g x) = hull x := by
  unfold hull
  congr 1
  ext y
  constructor
  · rintro ⟨f, rfl⟩
    exact ⟨g.trans f, rfl⟩
  · rintro ⟨f, rfl⟩
    exact ⟨g.symm.trans f, by simp⟩

private theorem hull_subset {x y : X} (hy : y ∈ hull x) : hull y ⊆ hull x := by
  refine closure_minimal ?_ isClosed_closure
  rintro _ ⟨g, rfl⟩
  refine closure_mono (s := g '' range fun f : X ≃ₜ X ↦ f x) ?_ ?_
  · rintro _ ⟨_, ⟨f, rfl⟩, rfl⟩
    exact ⟨f.trans g, rfl⟩
  · rw [← g.image_closure]
    exact mem_image_of_mem g hy

private theorem finite_hulls [FinitelyManyOrbitsSpace X] : (range (hull (X := X))).Finite := by
  obtain ⟨S, hS, hc⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  apply (hS.image hull).subset
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, f, rfl⟩ := hc x
  exact ⟨y, hy, (hull_apply f y).symm⟩

private theorem maximal_region [FinitelyManyOrbitsSpace X] [Infinite X] :
    ∃ x : X, (hull x).Infinite ∧ IsOpen {y | hull y = hull x} := by
  have hf := finite_hulls (X := X)
  have hi : {s ∈ range (hull (X := X)) | s.Infinite}.Nonempty := by
    by_contra h
    have hfin : (univ : Set X).Finite := by
      refine (hf.sUnion fun s hs ↦ ?_).subset fun x _ ↦
        mem_sUnion.mpr ⟨hull x, mem_range_self x, mem_hull x⟩
      exact not_not.mp fun hn ↦ h ⟨s, hs, hn⟩
    exact infinite_univ hfin
  obtain ⟨K, ⟨⟨x, rfl⟩, hK⟩, hmax⟩ := (hf.sep fun s ↦ s.Infinite).exists_maximal hi
  refine ⟨x, hK, isClosed_compl_iff.mp ?_⟩
  let S := (range (hull (X := X))) \ {hull x}
  have he : {y | hull y = hull x}ᶜ = ⋃₀ S := by
    ext y
    constructor
    · exact fun hy ↦ mem_sUnion.mpr ⟨hull y, ⟨mem_range_self y, hy⟩, mem_hull y⟩
    · intro hy he
      obtain ⟨s, ⟨⟨z, rfl⟩, hne⟩, hz⟩ := mem_sUnion.mp hy
      have hsub : hull x ⊆ hull z := (show hull y = hull x from he) ▸ hull_subset hz
      exact hne (Subset.antisymm (hmax ⟨mem_range_self z, hK.mono hsub⟩ hsub) hsub)
  rw [he]
  refine (hf.sdiff).isClosed_sUnion ?_
  rintro _ ⟨⟨y, rfl⟩, _⟩
  exact isClosed_closure

variable [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X]

private theorem finite_generated (s : Finset (X ≃ₜ X)) :
    Finite (Subgroup.closure (s : Set (X ≃ₜ X))) := by
  let : CommGroup (X ≃ₜ X) :=
    { (inferInstance : Group (X ≃ₜ X)) with
      mul_comm := fun f g ↦ AbelianHomeomorphismGroup.out g f }
  let H := Subgroup.closure (s : Set (X ≃ₜ X))
  have : Group.FG H := (Subgroup.fg_iff H).mpr ⟨s, rfl, s.finite_toSet⟩
  apply CommGroup.finite_of_fg_isMulTorsion H
  intro g
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out g.val
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, Subtype.ext ?_⟩
  rw [Subgroup.coe_pow]
  have hp (m : ℕ) (x : X) : (g.val ^ m) x = (g.val : X → X)^[m] x := by
    induction m with
    | zero => rfl
    | succ m ih => rw [pow_succ', Homeomorph.mul_apply, ih, Function.iterate_succ_apply']
  exact Homeomorph.ext fun x ↦ (hp n x).trans (congrFun he x)

omit [TorsionHomeomorphismGroup X] in
private theorem supported_motion {B : Set X} (hB : IsClopen B) (f : X ≃ₜ X)
    (hf : ∀ z, z ∈ B ↔ f z ∈ B) {x : X} (hx : x ∈ B) (hm : f x ≠ x) : hull x ⊆ B := by
  classical
  let k : X ≃ₜ X :=
    { toFun := fun z ↦ if z ∈ B then f z else z
      invFun := fun z ↦ if z ∈ B then f.symm z else z
      left_inv := by
        intro z
        by_cases h : z ∈ B
        · simp [h, (hf z).mp h]
        · simp [h]
      right_inv := by
        intro z
        by_cases h : z ∈ B
        · have h' : f.symm z ∈ B := (hf _).mpr (by simpa)
          simp [h, h']
        · simp [h]
      continuous_toFun := Continuous.if (by simp [hB.frontier_eq]) f.continuous continuous_id
      continuous_invFun :=
        Continuous.if (by simp [hB.frontier_eq]) f.symm.continuous continuous_id }
  refine closure_minimal ?_ hB.isClosed
  rintro _ ⟨g, rfl⟩
  by_contra hn
  have he : g (k x) = k (g x) := DFunLike.congr_fun (AbelianHomeomorphismGroup.out k g) x
  exact hm (g.injective (by simpa [k, hx, hn] using he))

private theorem clopen_neighborhood (U : Set X) (ho : IsOpen U)
    (hc : IsCompact (closure U)) (h : ∀ y ∈ closure U, ∃ g : X ≃ₜ X, g y ∈ U)
    (f : X ≃ₜ X) :
    ∃ B : Set X, IsClopen B ∧ U ⊆ B ∧ (∀ z, z ∈ B ↔ f z ∈ B) ∧
      ∀ z ∈ B, ∃ g : X ≃ₜ X, g z ∈ U := by
  classical
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover (fun g : X ≃ₜ X ↦ g ⁻¹' U)
    (fun g ↦ ho.preimage g.continuous) (fun y hy ↦ mem_iUnion.mpr (h y hy))
  let H := Subgroup.closure (↑(insert f s : Finset (X ≃ₜ X)) : Set (X ≃ₜ X))
  have : Finite H := finite_generated (insert f s)
  let B := ⋃ g : H, g.val ⁻¹' U
  have hclosed : B = ⋃ g : H, g.val ⁻¹' closure U := by
    ext z
    constructor
    · intro hz
      obtain ⟨g, hg⟩ := mem_iUnion.mp hz
      exact mem_iUnion.mpr ⟨g, subset_closure hg⟩
    · intro hz
      obtain ⟨g, hg⟩ := mem_iUnion.mp hz
      obtain ⟨a, ha, he⟩ := mem_iUnion₂.mp (hs hg)
      have ha' : a ∈ H := Subgroup.subset_closure (Finset.mem_insert_of_mem ha)
      exact mem_iUnion.mpr ⟨(⟨a, ha'⟩ : H) * g, he⟩
  have hf : f ∈ H := Subgroup.subset_closure (Finset.mem_insert_self _ _)
  refine ⟨B, ⟨?_, isOpen_iUnion fun g : H ↦ ho.preimage g.val.continuous⟩,
    fun z hz ↦ mem_iUnion.mpr ⟨1, hz⟩, ?_, ?_⟩
  · rw [hclosed]
    exact isClosed_iUnion_of_finite fun g : H ↦ isClosed_closure.preimage g.val.continuous
  · intro z
    constructor
    · intro hz
      obtain ⟨g, hg⟩ := mem_iUnion.mp hz
      refine mem_iUnion.mpr ⟨g * (⟨f, hf⟩ : H)⁻¹, ?_⟩
      change g.val (f.symm (f z)) ∈ U
      rwa [f.symm_apply_apply]
    · intro hz
      obtain ⟨g, hg⟩ := mem_iUnion.mp hz
      exact mem_iUnion.mpr ⟨g * (⟨f, hf⟩ : H), hg⟩
  · intro z hz
    obtain ⟨g, hg⟩ := mem_iUnion.mp hz
    exact ⟨g.val, hg⟩

/-- There is an infinite clopen invariant subspace on which all ambient orbits
are dense. No metrizability is required. -/
theorem exists_clopen_hull [CompactSpace X] [T2Space X] [FinitelyManyOrbitsSpace X]
    [Infinite X] : ∃ x : X, (hull x).Infinite ∧ IsClopen (hull x) ∧
      ∀ y ∈ hull x, hull y = hull x := by
  obtain ⟨x, hi, ho⟩ := maximal_region (X := X)
  obtain ⟨U, hU, hx, hsub, hc⟩ := exists_open_between_and_isCompact_closure
    (isCompact_singleton (x := x)) ho (singleton_subset_iff.mpr rfl)
  have hxU := singleton_subset_iff.mp hx
  have hm : ∃ f : X ≃ₜ X, f x ≠ x := by
    by_contra! h
    exact hi ((finite_singleton x).subset
      (closure_minimal (range_subset_iff.mpr h) isClosed_singleton))
  obtain ⟨f, hf⟩ := hm
  have hcov (y : X) (hy : y ∈ closure U) : ∃ g : X ≃ₜ X, g y ∈ U := by
    have hyx : x ∈ hull y := (show hull y = hull x from hsub hy).symm ▸ mem_hull x
    obtain ⟨_, hz, g, rfl⟩ := mem_closure_iff.mp hyx U hU hxU
    exact ⟨g, hz⟩
  obtain ⟨B, hB, hUB, hBi, hBU⟩ := clopen_neighborhood U hU hc hcov f
  have hfull := supported_motion hB f hBi (hUB hxU) hf
  have he (y : X) (hy : y ∈ B) : hull y = hull x := by
    obtain ⟨g, hg⟩ := hBU y hy
    exact (hull_apply g y).symm.trans (hsub (subset_closure hg))
  have hEq : B = hull x :=
    Subset.antisymm (fun y hy ↦ (he y hy) ▸ mem_hull y) hfull
  exact ⟨x, hi, hEq ▸ hB, fun y hy ↦ he y (hfull hy)⟩

omit [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] in
private theorem preserves (x : X) (g : X ≃ₜ X) (z : X) : z ∈ hull x ↔ g z ∈ hull x := by
  have h (f : X ≃ₜ X) (w : X) (hw : w ∈ hull x) : f w ∈ hull x :=
    hull_subset hw (subset_closure ⟨f, rfl⟩)
  exact ⟨h g z, fun hz ↦ by simpa using h g.symm (g z) hz⟩

omit [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] in
/-- An orbit closure inherits finiteness of the number of orbits. -/
theorem finite_orbits_hull [FinitelyManyOrbitsSpace X] (x : X) :
    FinitelyManyOrbitsSpace (hull x) := by
  obtain ⟨S, hS, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨Subtype.val ⁻¹' S, hS.preimage Subtype.val_injective.injOn, ?_⟩
  rintro ⟨y, hy⟩
  obtain ⟨z, hz, g, rfl⟩ := hcov y
  exact ⟨⟨z, (preserves x g z).mpr hy⟩, hz, g.subtype (preserves x g), rfl⟩

omit [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] in
/-- If every point of an orbit closure generates it, the internal orbits are dense. -/
theorem dense_orbits_hull (x : X) (he : ∀ y ∈ hull x, hull y = hull x)
    (y : hull x) : Dense (range fun g : hull x ≃ₜ hull x ↦ g y) := by
  apply IsInducing.subtypeVal.dense_iff.mpr
  intro z
  have hz : z.val ∈ hull y.val := by rw [he _ y.property]; exact z.property
  refine closure_mono ?_ hz
  rintro _ ⟨g, rfl⟩
  exact ⟨_, mem_range_self (g.subtype (preserves x g)), rfl⟩

end AbelianOrbit

end TopologyByExample.HomeoGroups
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.AlternatingReciprocals
section _Consolidated_002

/-!
# The alternating reciprocal subset

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology OnePoint
namespace TopologyByExample.AlternatingReciprocals
open ReciprocalSubsets

/-- The exact range of the alternating sequence in Example 32, item 3. -/
def subset : Set ℝ := reciprocalSet ∪ range (fun n ↦ 1 + reciprocal n)

/-- The lower reciprocal tail, which omits the point one. -/
def tail (n : ℕ) : ℝ := reciprocal (n + 1)

/-- The upper convergent sequence, including its limit one. -/
def translated (p : OnePoint ℕ) : ℝ := 1 + (FortSpaces.harmonicMap p).val

/-- The lower tail is an embedded discrete sequence. -/
theorem isEmbedding_tail : IsEmbedding tail :=
  isEmbedding_reciprocal.comp
    (IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_of_discreteTopology
      Nat.succ_injective (fun _ _ ↦ isOpen_discrete _)).isEmbedding

/-- The upper sequence has exactly the convergent-sequence topology. -/
theorem isEmbedding_translated : IsEmbedding translated :=
  (Homeomorph.addLeft (1 : ℝ)).isEmbedding.comp
    (IsEmbedding.subtypeVal.comp harmonicHomeomorph.isEmbedding)

/-- Reassigning the shared point one gives the disjoint lower and upper pieces. -/
theorem subset_eq : subset = range tail ∪ range translated := by
  ext x
  constructor
  · rintro (⟨n, rfl⟩ | ⟨n, rfl⟩)
    · cases n with
      | zero => exact Or.inr ⟨∞, by norm_num [translated, FortSpaces.harmonicMap, reciprocal]⟩
      | succ n => exact Or.inl ⟨n, rfl⟩
    · exact Or.inr ⟨n, rfl⟩
  · rintro (⟨n, rfl⟩ | ⟨p, rfl⟩)
    · exact Or.inl ⟨n + 1, rfl⟩
    · cases p with
      | infty => exact Or.inl ⟨0, by norm_num [translated, FortSpaces.harmonicMap, reciprocal]⟩
      | coe n => exact Or.inr ⟨n, rfl⟩

/-- Every lower point is at most one half. -/
theorem tail_le_half (n : ℕ) : tail n ≤ 1 / 2 := by
  unfold tail reciprocal
  rw [div_le_iff₀ (by positivity)]
  have h : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  push_cast
  linarith

/-- Every upper point is at least one. -/
theorem one_le_translated (p : OnePoint ℕ) : 1 ≤ translated p := by
  cases p with
  | infty => simp [translated, FortSpaces.harmonicMap]
  | coe n =>
    change 1 ≤ 1 + 1 / ((n : ℝ) + 1)
    exact le_add_of_nonneg_right (by positivity)

/-- The alternating reciprocal subset is a discrete sequence plus a convergent sequence. -/
def homeomorph : subset ≃ₜ ℕ ⊕ OnePoint ℕ :=
  (Homeomorph.setCongr subset_eq).trans
    ((SeparatedRealSubsets.cutHomeomorph (range tail) (range translated) (3 / 4)
      (by
        rintro _ ⟨n, rfl⟩
        change tail n < (3 : ℝ) / 4
        have h := tail_le_half n
        linarith)
      (by
        rintro _ ⟨p, rfl⟩
        change (3 : ℝ) / 4 < translated p
        have h := one_le_translated p
        linarith)).trans
      (isEmbedding_tail.toHomeomorph.symm.sumCongr isEmbedding_translated.toHomeomorph.symm))

end TopologyByExample.AlternatingReciprocals
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.IndecomposableInverseLimits
section _Consolidated_003

/-!
# Compact subsets and indecomposability of inverse limits

Compact subsets of a sequential inverse limit are determined by all their
coordinate images. This gives the indecomposable inverse-sequence criterion
used for the bucket-handle continuum and solenoids.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- A space cannot be covered by two proper compact connected subsets. -/
def IndecomposableSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsCompact A → IsPreconnected A → IsCompact B → IsPreconnected B →
    A ∪ B = univ → A = univ ∨ B = univ

namespace SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- Agreement in a later coordinate implies agreement in every earlier coordinate. -/
theorem projection_eq_of_le {n m : ℕ} (hnm : n ≤ m) {x y : Limit f}
    (he : projection f m x = projection f m y) : projection f n x = projection f n y := by
  induction m generalizing n with
  | zero =>
    have hn : n = 0 := Nat.eq_zero_of_le_zero hnm
    subst n
    exact he
  | succ m ih =>
    rcases Nat.eq_or_lt_of_le hnm with h | h
    · subst n
      exact he
    · apply ih (Nat.le_of_lt_succ h)
      simpa only [bonding_projection] using congrArg (f m) he

/-- If all later bonding restrictions are injective, one projection separates the subset. -/
theorem injOn_projection_of_injOn_bonding {A : Set (Limit f)} (n : ℕ)
    (hf : ∀ m, n ≤ m → InjOn (f m) (projection f (m + 1) '' A)) :
    InjOn (projection f n) A := by
  intro x hx y hy he
  have hlater (k : ℕ) : projection f (n + k) x = projection f (n + k) y := by
    induction k with
    | zero => simpa using he
    | succ k ih =>
      apply hf (n + k) (by omega) (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
      simpa only [bonding_projection] using ih
  apply Subtype.ext
  funext m
  rcases le_total m n with hm | hm
  · exact projection_eq_of_le f hm he
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
    exact hlater k

variable [∀ n, T2Space (X n)]

/-- A compatible point belongs to a compact set exactly when each coordinate does. -/
theorem mem_compact_iff_projections {A : Set (Limit f)} (hA : IsCompact A) (x : Limit f) :
    x ∈ A ↔ ∀ n, projection f n x ∈ projection f n '' A := by
  refine ⟨fun hx n ↦ mem_image_of_mem _ hx, ?_⟩
  intro hx
  let F : ℕ → Set (Limit f) := fun n ↦ A ∩ {y | projection f n y = projection f n x}
  have hclosed (n : ℕ) : IsClosed (F n) :=
    hA.isClosed.inter (isClosed_eq (projection f n).continuous continuous_const)
  have hcompact (n : ℕ) : IsCompact (F n) :=
    hA.inter_right (isClosed_eq (projection f n).continuous continuous_const)
  have hnonempty (n : ℕ) : (F n).Nonempty := by
    obtain ⟨y, hy, he⟩ := hx n
    exact ⟨y, hy, he⟩
  have hmono : Antitone F := by
    intro n m hnm y hy
    exact ⟨hy.1, projection_eq_of_le f hnm hy.2⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hmono.directed_ge hnonempty hcompact hclosed
  have hyx : y = x := Subtype.ext (funext fun n ↦ (mem_iInter.mp hy n).2)
  exact hyx ▸ (mem_iInter.mp hy 0).1

/-- Inclusion of every coordinate image implies inclusion in a compact subset. -/
theorem subset_of_projection_images_subset {A B : Set (Limit f)} (hB : IsCompact B)
    (h : ∀ n, projection f n '' A ⊆ projection f n '' B) : A ⊆ B := by
  intro x hx
  exact (mem_compact_iff_projections f hB x).mpr fun n ↦ h n (mem_image_of_mem _ hx)

/-- Compact subsets with the same coordinate images are equal. -/
theorem eq_of_projection_images_eq {A B : Set (Limit f)} (hA : IsCompact A) (hB : IsCompact B)
    (h : ∀ n, projection f n '' A = projection f n '' B) : A = B :=
  Subset.antisymm (subset_of_projection_images_subset f hB fun n ↦ (h n).subset)
    (subset_of_projection_images_subset f hA fun n ↦ (h n).symm.subset)

/-- Cofinally many full coordinate images make a compact subset the whole limit. -/
theorem eq_univ_of_cofinally_full_projections {A : Set (Limit f)} (hA : IsCompact A)
    (hfull : ∀ n, ∃ m, n ≤ m ∧ projection f m '' A = univ) : A = univ := by
  apply eq_univ_of_forall
  intro x
  apply (mem_compact_iff_projections f hA x).mpr
  intro n
  obtain ⟨m, hnm, hm⟩ := hfull n
  obtain ⟨y, hy, he⟩ := (show projection f m x ∈ projection f m '' A by rw [hm]; trivial)
  exact ⟨y, hy, projection_eq_of_le f hnm he⟩

omit [∀ n, T2Space (X n)] in
/-- Bonding carries the next coordinate image of a subset to its preceding image. -/
theorem bonding_image_projection (A : Set (Limit f)) (n : ℕ) :
    f n '' (projection f (n + 1) '' A) = projection f n '' A := by
  rw [image_image]
  congr 1
  funext x
  exact bonding_projection f n x

/-- The two-subcontinuum bonding criterion implies indecomposability of the limit. -/
theorem indecomposableSpace [∀ n, Nonempty (X n)]
    (hf : ∀ n, Function.Surjective (f n))
    (hstep : ∀ n (A B : Set (X (n + 1))), IsCompact A → IsPreconnected A →
      IsCompact B → IsPreconnected B → A ∪ B = univ →
      f n '' A = univ ∨ f n '' B = univ) : IndecomposableSpace (Limit f) := by
  classical
  intro A B hAc hA hBc hB hcover
  have hfull (n : ℕ) : projection f n '' A = univ ∨ projection f n '' B = univ := by
    have hcov : projection f (n + 1) '' A ∪ projection f (n + 1) '' B = univ := by
      rw [← image_union, hcover, image_univ]
      exact (surjective_projection f hf (n + 1)).range_eq
    have h := hstep n _ _ (hAc.image (projection f (n + 1)).continuous)
      (hA.image _ (projection f (n + 1)).continuous.continuousOn)
      (hBc.image (projection f (n + 1)).continuous)
      (hB.image _ (projection f (n + 1)).continuous.continuousOn) hcov
    simpa only [bonding_image_projection] using h
  by_cases hcofinal : ∀ n, ∃ m, n ≤ m ∧ projection f m '' A = univ
  · exact Or.inl (eq_univ_of_cofinally_full_projections f hAc hcofinal)
  · push Not at hcofinal
    obtain ⟨N, hN⟩ := hcofinal
    right
    apply eq_univ_of_cofinally_full_projections f hBc
    intro n
    exact ⟨max N n, le_max_right _ _, (hfull _).resolve_left (hN _ (le_max_left _ _))⟩

end SequentialInverseLimit
end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.InverseLimitConjugacy
section _Consolidated_004

/-!
# Changing the coordinate models of an inverse limit

Coordinate homeomorphisms intertwining the bonding maps induce an actual
homeomorphism between the two inverse limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

namespace TopologyByExample.SequentialInverseLimit

variable {X Y : ℕ → Type*} [∀ n, TopologicalSpace (X n)] [∀ n, TopologicalSpace (Y n)]

/-- Coordinate conjugacies give a homeomorphism of sequential inverse limits. -/
def homeomorphOfConjugacy (f : ∀ n, C(X (n + 1), X n)) (g : ∀ n, C(Y (n + 1), Y n))
    (e : ∀ n, X n ≃ₜ Y n) (he : ∀ n x, g n (e (n + 1) x) = e n (f n x)) :
    Limit f ≃ₜ Limit g where
  toFun x := ⟨fun n ↦ e n (x.val n), fun n ↦ (he n _).trans (congrArg (e n) (x.property n))⟩
  invFun y := ⟨fun n ↦ (e n).symm (y.val n), fun n ↦ by
    apply (e n).injective
    rw [← he n, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
    exact y.property n⟩
  left_inv x := by
    apply Subtype.ext
    funext n
    exact (e n).symm_apply_apply (x.val n)
  right_inv y := by
    apply Subtype.ext
    funext n
    exact (e n).apply_symm_apply (y.val n)
  continuous_toFun := (continuous_pi fun n ↦
    (e n).continuous.comp (projection f n).continuous).subtype_mk _
  continuous_invFun := (continuous_pi fun n ↦
    (e n).symm.continuous.comp (projection g n).continuous).subtype_mk _

/-- Conjugate the bonding maps by specified coordinate homeomorphisms. -/
def conjugateBonding (f : ∀ n, C(X (n + 1), X n)) (e : ∀ n, X n ≃ₜ Y n) (n : ℕ) :
    C(Y (n + 1), Y n) :=
  (e n).toContinuousMap.comp ((f n).comp (e (n + 1)).symm.toContinuousMap)

/-- The conjugated bonding maps satisfy the intertwining equation. -/
theorem conjugateBonding_apply (f : ∀ n, C(X (n + 1), X n)) (e : ∀ n, X n ≃ₜ Y n)
    (n : ℕ) (x : X (n + 1)) : conjugateBonding f e n (e (n + 1) x) = e n (f n x) := by
  simp only [conjugateBonding, ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap,
    Homeomorph.symm_apply_apply]

/-- Conjugating onto bonding maps keeps them onto. -/
theorem surjective_conjugateBonding (f : ∀ n, C(X (n + 1), X n))
    (e : ∀ n, X n ≃ₜ Y n) (hf : ∀ n, Function.Surjective (f n)) (n : ℕ) :
    Function.Surjective (conjugateBonding f e n) :=
  (e n).surjective.comp ((hf n).comp (e (n + 1)).symm.surjective)

end TopologyByExample.SequentialInverseLimit
end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.LeafBundle010
section _Consolidated_005

/-!
# `C_p` of a compact well-ordered space

Let `K` be a complete, well-founded linear order with a successor function, carrying the order
topology: for instance a compact ordinal space `[0, α]`. The arguments given for `[0, ω₁]` apply
verbatim to `K`:

* every subspace of `C_p(K)` is `σ`-metacompact
  (`TopologyByExample.CpOrdinal.sigmaMetacompact_subset_of_wellOrder`);
* `C_p(K)` is metacompact (`TopologyByExample.CpOrdinal.metacompactSpace_of_wellOrder`).

Both statements are transported to any space homeomorphic to such a `K`. Hereditary
`σ`-metacompactness of function spaces over one-point compactifications of trees is due to
A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak topologies*, Proc. London
Math. Soc. (3) 75 (1997), 349–368; the statements here are not claimed as new.

As elsewhere, `C_p(K)` is presented as the subtype `{f : K → ℝ // Continuous f}` of `K → ℝ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.CpOrdinal

variable {K X : Type} [CompleteLinearOrder K] [SuccOrder K] [WellFoundedLT K]
  [TopologicalSpace K] [OrderTopology K] [TopologicalSpace X]

/-- Every subspace of `C_p(K)` is `σ`-metacompact, for `K` a complete well-ordered space with
the order topology (a compact ordinal space). -/
theorem sigmaMetacompact_subset_of_wellOrder (S : Set {f : K → ℝ // Continuous f}) :
    SigmaMetacompact ↥S :=
  isSigmaMetacompact_of_approx Order.succ id stepFn
    (fun f hf η hη ↦ finite_jumps f hf η hη) (fun f hf δ hδ ↦ exists_step_approx f hf δ hδ) S

/-- Every subspace of `C_p(X)` is `σ`-metacompact when `X` is homeomorphic to a compact
well-ordered space. -/
theorem sigmaMetacompact_subset_of_homeomorph_wellOrder (e : K ≃ₜ X)
    (S : Set {f : X → ℝ // Continuous f}) : SigmaMetacompact ↥S := by
  refine isSigmaMetacompact_of_approx (fun i ↦ e (Order.succ i)) (fun i ↦ e i)
    (fun F q x ↦ stepFn F q (e.symm x)) (fun f hf η hη ↦ ?_) (fun f hf δ hδ ↦ ?_) S
  · exact finite_jumps (f ∘ e) (hf.comp e.continuous) η hη
  · obtain ⟨F, q, hF, hq⟩ := exists_step_approx (f ∘ e) (hf.comp e.continuous) δ hδ
    exact ⟨F, q, hF, fun x ↦ by simpa using hq (e.symm x)⟩

/-- `C_p(X)` is metacompact when `X` is homeomorphic to a compact well-ordered space. -/
theorem metacompactSpace_of_homeomorph_wellOrder (e : K ≃ₜ X) :
    MetacompactSpace {f : X → ℝ // Continuous f} :=
  metacompact_of_sigma e <| isSigmaMetacompact_of_homeomorph
    (sigmaMetacompact_subset_of_homeomorph_wellOrder e univ) (Homeomorph.Set.univ _)

/-- `C_p(K)` is metacompact for `K` a complete well-ordered space with the order topology (a
compact ordinal space). -/
theorem metacompactSpace_of_wellOrder : MetacompactSpace {f : K → ℝ // Continuous f} :=
  metacompactSpace_of_homeomorph_wellOrder (Homeomorph.refl K)

end TopologyByExample.CpOrdinal
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.MooreProductNotCountableUnionMetrizable
section _Consolidated_006

/-!
# A countable power that is not a countable union of metrizable subspaces

Van Douwen, Lutzer, Pelant and Reed observed that if `X` is a separable first-countable space with
an uncountable discrete subspace `E`, then the countable power `X^ω` is not a countable union of
metrizable subspaces. The argument refines the product topology of `X^ω` to that of the power of
the discrete space `X`, which is completely metrizable and so a Baire space. Some metrizable member
`A` of a countable cover is then dense in a basic open set `B` of the finer topology. Its trace on
the corresponding subspace `Y` of the original power is dense in `Y`, which is separable and first
countable, so it is separable; a separable metrizable space is second countable, but it contains an
uncountable discrete subspace, obtained by moving one free coordinate over `E`.

## Main statements

* `TopologyByExample.Develop.developable_pi_nat`: a countable product of developable spaces is
  developable.
* `TopologyByExample.MooreProduct.sUnion_ne_univ_of_metrizable_pi`: the statement above.

## References

* E. K. van Douwen, D. J. Lutzer, J. Pelant, G. M. Reed, *On unions of metrizable subspaces*,
  Canad. J. Math. 32 (1980), 76–85, Example 2.1.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

universe u

namespace TopologyByExample.Develop

/-- **A countable product of developable spaces is developable.** Make the developments of the
factors decreasing by intersecting the first `n + 1` of them, and let the `n`th open set at `f` be
the set of `g` whose first `n` coordinates lie in the `n`th sets at those of `f`. -/
theorem developable_pi_nat {π : ℕ → Type*} [∀ n, TopologicalSpace (π n)]
    [∀ n, Developable (π n)] : Developable (∀ n, π n) := by
  classical
  choose V hVo hV using fun i ↦ Developable.out (X := π i)
  let V' (i n : ℕ) (x : π i) : Set (π i) := ⋂ k ∈ Finset.range (n + 1), V i k x
  have hV'o : ∀ i n x, IsOpen (V' i n x) := fun i n x ↦
    isOpen_biInter_finset fun k _ ↦ (hVo i k x).1
  have hV'mem : ∀ i n x, x ∈ V' i n x := fun i n x ↦
    mem_iInter₂.2 fun k _ ↦ (hVo i k x).2
  have hV'star : ∀ i x (U : Set (π i)), U ∈ 𝓝 x → ∃ n₀, ∀ n, n₀ ≤ n → ∀ y, x ∈ V' i n y →
      V' i n y ⊆ U := by
    intro i x U hU
    obtain ⟨n₀, hn₀⟩ := hV i x U hU
    refine ⟨n₀, fun n hn y hxy ↦ ?_⟩
    have hk : n₀ ∈ Finset.range (n + 1) := Finset.mem_range.2 (Nat.lt_succ_of_le hn)
    have hxy' : x ∈ V i n₀ y := mem_iInter₂.1 hxy n₀ hk
    exact (biInter_subset_of_mem hk).trans (hn₀ y hxy')
  refine ⟨fun n f ↦ {g | ∀ i ∈ Finset.range n, g i ∈ V' i n (f i)}, fun n f ↦ ⟨?_, ?_⟩, ?_⟩
  · have : {g : ∀ i, π i | ∀ i ∈ Finset.range n, g i ∈ V' i n (f i)} =
        ⋂ i ∈ Finset.range n, (fun g : ∀ i, π i ↦ g i) ⁻¹' V' i n (f i) := by
      ext g; simp
    change IsOpen {g : ∀ i, π i | ∀ i ∈ Finset.range n, g i ∈ V' i n (f i)}
    rw [this]
    exact isOpen_biInter_finset fun i _ ↦ (hV'o i n (f i)).preimage (continuous_apply i)
  · exact fun i _ ↦ hV'mem i n (f i)
  · intro f U hU
    rw [nhds_pi, Filter.mem_pi] at hU
    obtain ⟨I, hI, t, ht, hIt⟩ := hU
    choose n hn using fun i ↦ hV'star i (f i) (t i) (ht i)
    obtain ⟨m, hm⟩ := hI.bddAbove
    refine ⟨max (m + 1) ((Finset.range (m + 1)).sup n), fun y hfy g hg ↦ hIt fun i hi ↦ ?_⟩
    have him : i ∈ Finset.range (max (m + 1) ((Finset.range (m + 1)).sup n)) :=
      Finset.mem_range.2 (lt_max_of_lt_left (Nat.lt_succ_of_le (hm hi)))
    have hnle : n i ≤ max (m + 1) ((Finset.range (m + 1)).sup n) :=
      le_max_of_le_right (Finset.le_sup (f := n)
        (Finset.mem_range.2 (Nat.lt_succ_of_le (hm hi))))
    exact hn i _ hnle (y i) (hfy i him) (hg i him)

end TopologyByExample.Develop

namespace TopologyByExample.MooreProduct

/-- The underlying set of `X` with the discrete topology. -/
def Disc (X : Type u) : Type u := X

instance {X : Type u} : TopologicalSpace (Disc X) := ⊥

/-- The identity from the discrete copy. -/
def Disc.toX {X : Type u} (d : Disc X) : X := d

/-- The identity into the discrete copy. -/
def Disc.ofX {X : Type u} (x : X) : Disc X := x

instance {X : Type u} : DiscreteTopology (Disc X) := ⟨rfl⟩

variable {X : Type u} [TopologicalSpace X]

/-- A subset `S` with a countable subset `D` that is dense in `S` is a separable subspace. -/
theorem separableSpace_of_subset_closure {S D : Set X} (hDS : D ⊆ S) (hDc : D.Countable)
    (hSD : S ⊆ closure D) : SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
  rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
    Subtype.image_preimage_coe S D, inter_eq_right.2 hDS]
  exact hSD x.property

/-- **A countable power of a separable first-countable space with an uncountable discrete
subspace is not a countable union of metrizable subspaces** (van Douwen–Lutzer–Pelant–Reed,
Example 2.1). -/
theorem sUnion_ne_univ_of_metrizable_pi [SeparableSpace X] [FirstCountableTopology X]
    {E : Set X} (hE : IsDiscrete E) (hEc : ¬ E.Countable) {ℱ : Set (Set (ℕ → X))}
    (hℱ : ℱ.Countable) (hmet : ∀ A ∈ ℱ, MetrizableSpace A) : ⋃₀ ℱ ≠ univ := by
  classical
  intro hcov
  obtain ⟨e0, he0⟩ : E.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hEc (h ▸ countable_empty)
  -- the power of the discrete space, and the identity onto the original power
  let ι : (ℕ → Disc X) → (ℕ → X) := fun z n ↦ (z n).toX
  have hd : Continuous (Disc.toX : Disc X → X) := continuous_of_discreteTopology
  have hι : Continuous ι := continuous_pi fun n ↦ hd.comp (continuous_apply n)
  have : Nonempty (ℕ → Disc X) := ⟨fun _ ↦ Disc.ofX e0⟩
  have : Countable ℱ := hℱ.to_subtype
  have hunion : ⋃ A : ℱ, closure (ι ⁻¹' A.val) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨A, hA, hzA⟩ := mem_sUnion.1 (hcov ▸ mem_univ (ι z))
    exact mem_iUnion.2 ⟨⟨A, hA⟩, subset_closure hzA⟩
  obtain ⟨⟨A, hA⟩, z0, hz0⟩ := nonempty_interior_of_iUnion_of_closed
    (fun _ ↦ isClosed_closure) hunion
  -- a cylinder `B` of the finer topology inside the closure of `ι ⁻¹' A`
  have hz0n : interior (closure (ι ⁻¹' A)) ∈ 𝓝 z0 := isOpen_interior.mem_nhds hz0
  rw [nhds_pi, Filter.mem_pi] at hz0n
  obtain ⟨I, hI, t, ht, hIt⟩ := hz0n
  let B : Set (ℕ → Disc X) := I.pi fun i ↦ {z0 i}
  have hBo : IsOpen B := isOpen_set_pi hI fun i _ ↦ isOpen_discrete _
  have hBcl : B ⊆ closure (ι ⁻¹' A) := fun z hz ↦ interior_subset (hIt fun i hi ↦ by
    have hzi : z i = z0 i := hz i hi
    have : z0 i ∈ t i := mem_of_mem_nhds (ht i)
    rwa [hzi])
  let Y : Set (ℕ → X) := I.pi fun i ↦ {(z0 i).toX}
  have hBY : ∀ z, z ∈ B → ι z ∈ Y := fun z hz i hi ↦ by
    have := hz i hi
    simp only [mem_singleton_iff] at this ⊢
    exact congrArg (Disc.toX : Disc X → X) this
  have hYB : ∀ g : ℕ → X, g ∈ Y → (fun n ↦ Disc.ofX (g n)) ∈ B := fun g hg i hi ↦ by
    have := hg i hi
    simp only [mem_singleton_iff] at this ⊢
    exact this
  -- a coordinate outside `I`
  obtain ⟨b, hb⟩ := hI.bddAbove
  have hk : b + 1 ∉ I := fun h ↦ by have := hb h; omega
  set k := b + 1 with hkdef
  let S : Set (ℕ → X) := A ∩ Y
  -- (F1) the trace of `A` on `Y` is dense in `Y`
  have hF1 : ∀ O : Set (ℕ → X), IsOpen O → (O ∩ Y).Nonempty → (O ∩ S).Nonempty := by
    rintro O hO ⟨g, hgO, hgY⟩
    obtain ⟨z', ⟨hz'O, hz'B⟩, hz'A⟩ := mem_closure_iff.1
      (hBcl (hYB g hgY)) (ι ⁻¹' O ∩ B) ((hO.preimage hι).inter hBo)
      ⟨hgO, hYB g hgY⟩
    exact ⟨ι z', hz'O, hz'A, hBY z' hz'B⟩
  -- (F2) a point of `S` with prescribed `k`th coordinate
  have hF2 : ∀ a : X, ∃ f ∈ S, f k = a := fun a ↦ by
    let zg : ℕ → Disc X := Function.update z0 k (Disc.ofX a)
    have hzgB : zg ∈ B := fun i hi ↦ by
      have : i ≠ k := fun h ↦ hk (h ▸ hi)
      simp only [zg, mem_singleton_iff]
      exact Function.update_of_ne this _ _
    obtain ⟨z', ⟨hz'B, hz'k⟩, hz'A⟩ := mem_closure_iff.1 (hBcl hzgB)
      (B ∩ (fun z : ℕ → Disc X ↦ z k) ⁻¹' {Disc.ofX a})
      (hBo.inter ((isOpen_discrete _).preimage (continuous_apply k)))
      ⟨hzgB, by
        change Function.update z0 k (Disc.ofX a) k ∈ ({Disc.ofX a} : Set (Disc X))
        rw [Function.update_self]
        exact mem_singleton _⟩
    exact ⟨ι z', ⟨hz'A, hBY z' hz'B⟩, hz'k⟩
  choose φ hφS hφk using hF2
  -- the trace is separable
  let r : (ℕ → X) → (ℕ → X) := fun g i ↦ if i ∈ I then (z0 i).toX else g i
  have hr : Continuous r := continuous_pi fun i ↦ by
    by_cases hi : i ∈ I
    · simp only [r, hi, ↓reduceIte]; exact continuous_const
    · simp only [r, hi, ↓reduceIte]; exact continuous_apply i
  have hrY : ∀ g, r g ∈ Y := fun g i hi ↦ by simp [r, hi]
  have hYr : ∀ g ∈ Y, r g = g := fun g hg ↦ funext fun i ↦ by
    by_cases hi : i ∈ I
    · have := hg i hi
      simp only [mem_singleton_iff] at this
      simp only [r, hi, ↓reduceIte]
      exact this.symm
    · simp [r, hi]
  obtain ⟨D0, hD0c, hD0d⟩ := exists_countable_dense (ℕ → X)
  let Q : Set (ℕ → X) := r '' D0
  have hQc : Q.Countable := hD0c.image _
  have hQY : Q ⊆ Y := by rintro _ ⟨q, -, rfl⟩; exact hrY q
  have hYQ : Y ⊆ closure Q := fun g hg ↦ by
    have h1 : r g ∈ r '' closure D0 := ⟨g, by rw [hD0d.closure_eq]; trivial, rfl⟩
    rw [hYr g hg] at h1
    exact image_closure_subset_closure_image hr h1
  have hQd : ∀ O : Set (ℕ → X), IsOpen O → (O ∩ Y).Nonempty → (O ∩ Q).Nonempty := by
    rintro O hO ⟨g, hgO, hgY⟩
    obtain ⟨q, hqO, hqQ⟩ := mem_closure_iff.1 (hYQ hgY) O hO hgO
    exact ⟨q, hqO, hqQ⟩
  choose Bs hBs using fun q : ℕ → X ↦ (𝓝 q).exists_antitone_basis
  have hex : ∀ q : ℕ → X, q ∈ Q → ∀ n : ℕ, ∃ s ∈ S, s ∈ interior (Bs q n) := by
    intro q hq n
    obtain ⟨s, hsO, hsS⟩ := hF1 (interior (Bs q n)) isOpen_interior
      ⟨q, mem_interior_iff_mem_nhds.2 ((hBs q).mem n), hQY hq⟩
    exact ⟨s, hsS, hsO⟩
  choose! sf hsfS hsfO using hex
  let Dset : Set (ℕ → X) := (fun p : (ℕ → X) × ℕ ↦ sf p.1 p.2) '' (Q ×ˢ univ)
  have hDc : Dset.Countable := (hQc.prod countable_univ).image _
  have hDS : Dset ⊆ S := by
    rintro _ ⟨⟨q, n⟩, ⟨hq, -⟩, rfl⟩
    exact hsfS q hq n
  have hSD : S ⊆ closure Dset := fun m hm ↦ by
    refine mem_closure_iff.2 fun O hO hmO ↦ ?_
    obtain ⟨q, hqO, hqQ⟩ := hQd O hO ⟨m, hmO, hm.2⟩
    obtain ⟨n, hn⟩ := (hBs q).mem_iff.1 (hO.mem_nhds hqO)
    exact ⟨sf q n, hn (interior_subset (hsfO q hqQ n)), ⟨(q, n), ⟨hqQ, mem_univ _⟩, rfl⟩⟩
  -- `S` is metrizable and separable, hence second countable
  have hSA : S ⊆ A := inter_subset_left
  have : MetrizableSpace S := by
    have := hmet A hA
    exact (Topology.IsEmbedding.inclusion hSA).metrizableSpace
  have : SeparableSpace S := separableSpace_of_subset_closure hDS hDc hSD
  have : SecondCountableTopology S := by
    let := TopologicalSpace.metrizableSpaceMetric S
    exact UniformSpace.secondCountable_of_separable S
  -- the uncountable discrete subspace
  let F' : Set S := {s | ∃ a ∈ E, s.val = φ a}
  have hF'd : IsDiscrete F' := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun s hs ↦ ?_
    obtain ⟨a, haE, hsa⟩ := hs
    obtain ⟨u, hu, hua⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hE a haE
    refine ⟨{s' : S | s'.val k ∈ u}, hu.preimage ((continuous_apply k).comp continuous_subtypeVal),
      ?_⟩
    ext s'
    constructor
    · rintro ⟨hs'u, a', ha'E, hs'a'⟩
      have : a' ∈ u ∩ E := ⟨by simpa [hs'a', hφk a'] using hs'u, ha'E⟩
      rw [hua] at this
      rw [mem_singleton_iff] at this ⊢
      exact Subtype.ext (hs'a'.trans (this ▸ hsa.symm))
    · rintro rfl
      refine ⟨?_, a, haE, hsa⟩
      have : a ∈ u ∩ E := hua ▸ mem_singleton a
      simpa [hsa, hφk a] using this.1
  have hF'c : F'.Countable := (HereditarilyLindelofSpace.isLindelof F').countable_of_isDiscrete hF'd
  refine hEc (Set.Countable.mono ?_ (hF'c.image fun s : S ↦ s.val k))
  exact fun a ha ↦ ⟨⟨φ a, hφS a⟩, ⟨a, ha, rfl⟩, hφk a⟩

end TopologyByExample.MooreProduct
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.SumLocalArcs
section _Consolidated_007

/-!
# Local arc connectedness of sums

The sum theorem is provided by `LocalArcBasics`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CountableClopens
section _Consolidated_008

/-!
# Countable homeomorphism groups of totally separated spaces

A diagonal argument on an infinite clopen partition rules out countably many
homeomorphisms acting transitively on an infinite totally separated space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Filter Topology Function OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

private theorem different_in_open (hn : ∀ x : X, ¬ IsOpen ({x} : Set X))
    {W : Set X} (ho : IsOpen W) (hw : W.Nonempty) (z : X) : ∃ x ∈ W, x ≠ z := by
  by_contra! h
  obtain ⟨x, hx⟩ := hw
  have e : W = {z} := Subset.antisymm (fun y hy ↦ h y hy)
    (singleton_subset_iff.mpr (h x hx ▸ hx))
  exact hn z (e ▸ ho)

private theorem pieces [TotallySeparatedSpace X] (hn : ∀ x : X, ¬ IsOpen ({x} : Set X)) (e : ℕ → X)
    (he : Surjective e) :
    ∃ U : ℕ → Set X, Pairwise (Disjoint on U) ∧ (∀ n, IsClopen (U n) ∧ (U n).Nonempty) ∧
      ∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V := by
  let C := {W : Set X // IsClopen W ∧ W.Nonempty}
  have step (n : ℕ) (W : C) :
      ∃ V : C, V.val ⊆ W.val ∧ e n ∉ V.val ∧ (W.val \ V.val).Nonempty := by
    obtain ⟨x, hx, hxe⟩ := different_in_open hn W.property.1.isOpen W.property.2 (e n)
    obtain ⟨y, hy, hyx⟩ := different_in_open hn W.property.1.isOpen W.property.2 x
    obtain ⟨A, ha, hxa, hea⟩ := exists_isClopen_of_totally_separated hxe
    obtain ⟨B, hb, hxb, hyb⟩ := exists_isClopen_of_totally_separated hyx.symm
    exact ⟨⟨W.val ∩ (A ∩ B), W.property.1.inter (ha.inter hb), x, hx, hxa, hxb⟩,
      inter_subset_left, fun h ↦ hea h.2.1, y, hy, fun h ↦ hyb h.2.2⟩
  choose shrink hsub hout hne using step
  let W : ℕ → C := Nat.rec ⟨univ, isClopen_univ, e 0, mem_univ _⟩ shrink
  have ha : Antitone (fun n ↦ (W n).val) := antitone_nat_of_succ_le fun n ↦ hsub n (W n)
  let U := fun n ↦ (W n).val \ (W (n+1)).val
  have sep {i j : ℕ} (h : i < j) : Disjoint (U i) (U j) :=
    disjoint_left.mpr fun _ hi hj ↦ hi.2 (ha (Nat.succ_le_of_lt h) hj.1)
  refine ⟨U, fun i j hij ↦ (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm),
    fun n ↦ ⟨(W n).property.1.inter (W (n+1)).property.1.compl, hne n (W n)⟩, ?_⟩
  intro x
  obtain ⟨n, rfl⟩ := he x
  refine ⟨(W (n+1)).valᶜ, (W (n+1)).property.1.compl.isOpen.mem_nhds (hout n (W n)), ?_⟩
  exact (eventually_ge_atTop (n+1)).mono fun i hi ↦
    disjoint_left.mpr fun _ hu hv ↦ hv (ha hi hu.1)

variable [TotallySeparatedSpace X] [HomogeneousSpace X]

private theorem disagree (hn : ∀ x : X, ¬ IsOpen ({x} : Set X))
    (U : Set X) (hU : IsClopen U) (hne : U.Nonempty) (g : X ≃ₜ X) :
    ∃ f : X ≃ₜ X, (∀ x, x ∉ U → f x = x) ∧ ∃ x ∈ U, f x ≠ g x := by
  obtain ⟨x, hx⟩ := hne
  by_cases he : g x = x
  · obtain ⟨y, hy, hyx⟩ := different_in_open hn hU.isOpen ⟨x, hx⟩ x
    obtain ⟨e, hxy⟩ := HomogeneousSpace.out x y
    obtain ⟨A, hA, hxA, hyA⟩ := exists_isClopen_of_totally_separated hyx.symm
    let B := U ∩ A ∩ e ⁻¹' (U ∩ Aᶜ)
    have hB : IsClopen B := (hU.inter hA).inter ((hU.inter hA.compl).preimage e.continuous)
    have hxB : x ∈ B := ⟨⟨hx, hxA⟩, show e x ∈ U ∩ Aᶜ by rw [hxy]; exact ⟨hy, hyA⟩⟩
    have dis : ∀ z ∈ B, e z ∉ B := fun _ hz hz' ↦ hz.2.2 hz'.1.2
    refine ⟨clopenSwap e B hB dis, ?_, x, hx, ?_⟩
    · intro z hz
      apply clopenSwap_apply_of_not_mem
      · exact fun h ↦ hz h.1.1
      · exact fun h ↦ hz (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ U from h.2.1))
    · rw [clopenSwap_apply_of_mem _ _ _ _ hxB, hxy, he]
      exact hyx
  · exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, x, hx, Ne.symm he⟩

/-- An infinite homogeneous totally separated space has uncountably many homeomorphisms. -/
theorem finite_of_totallySeparated_countableHomeo [CountableHomeomorphismGroup X] :
    Finite X := by
  by_contra hinf
  have : Infinite X := ⟨hinf⟩
  have hn (x : X) (ho : IsOpen ({x} : Set X)) : False := by
    have : DiscreteTopology X := by
      apply discreteTopology_iff_isOpen_singleton.mpr
      intro y
      obtain ⟨f, rfl⟩ := HomogeneousSpace.out x y
      simpa using f.isOpenMap _ ho
    exact hinf discrete_countableHomeo_finite
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat (X ≃ₜ X)
  have := homogeneous_countableHomeo_countable (X := X)
  obtain ⟨a, ha⟩ := exists_surjective_nat X
  obtain ⟨U, hd, hu, hl⟩ := pieces hn a ha
  choose f hf hdiff using fun n ↦ disagree hn (U n) (hu n).1 (hu n).2 (e n)
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd hl f hf
  obtain ⟨n, rfl⟩ := he g
  obtain ⟨x, hx, hne⟩ := hdiff n
  exact hne (hg n hx).symm

/-- Countable strongly locally homogeneous Hausdorff spaces with countably many
homeomorphisms are finite. -/
theorem finite_of_countable_slh_countableHomeo (X : Type*) [TopologicalSpace X]
    [T2Space X] [StronglyLocallyHomogeneousSpace X] [Countable X]
    [CountableHomeomorphismGroup X] : Finite X := by
  suffices DiscreteTopology X from discrete_countableHomeo_finite
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  by_contra hp
  obtain ⟨W, hw, hpw, -, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out p univ isOpen_univ (mem_univ _)
  have hn (x : X) (hx : x ∈ W) : ¬ IsOpen ({x} : Set X) := by
    obtain ⟨f, hf, -⟩ := hm p hpw x hx
    intro ho
    rw [← hf] at ho
    exact hp (by simpa [Set.preimage_singleton] using ho.preimage f.continuous)
  obtain ⟨U, hd, ht, hu⟩ := exists_locally_finite_pieces W hw ⟨p, hpw⟩ hn
  choose q hq using fun n ↦ (hu n).2.1
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat (X ≃ₜ X)
  have step (n : ℕ) : ∃ f : X ≃ₜ X, (∀ x, x ∉ U n → f x = x) ∧ f (q n) ≠ e n (q n) := by
    by_cases h : e n (q n) = q n
    · obtain ⟨f, hf, hr⟩ := exists_local_nonreturn (q n) (hn _ ((hu n).2.2 (hq n)))
        (U n) ((hu n).1.mem_nhds (hq n)) 1
      exact ⟨f, hf, by rw [h]; exact hr 1 Nat.zero_lt_one le_rfl⟩
    · exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, Ne.symm h⟩
  choose f hf hr using step
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd ht f hf
  obtain ⟨n, rfl⟩ := he g
  exact hr n (hg n (hq n)).symm

end TopologyByExample.HomeoGroups
end

end _Consolidated_008
