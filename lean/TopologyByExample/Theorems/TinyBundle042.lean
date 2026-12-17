/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Theorems.CountableLocalOrder
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.TinyBundle018

/-!
# `TopologyByExample.Theorems.TinyBundle042`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableClopenCovers
section _Consolidated_001

/-!
# `TopologyByExample.Theorems.CountableClopenCovers`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenFixedOrbit
section _Consolidated_001

/-!
# A homeomorphism orbit in a single quasi-component

If every orbit of a compact space crosses a clopen cut, a finite sequence of clopen
swaps produces a fixed-point-free homeomorphism. Thus the homeomorphism fixed-point
property forces one orbit to stay in one quasi-component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem remove_fixed_points (f g : X ≃ₜ X) (B : Set X)
    (hf : IsClopen {x | f x = x}) (hB : IsClopen B) (hg : ∀ x ∈ B, g x ∉ B) :
    ∃ k : X ≃ₜ X, IsClopen {x | k x = x} ∧ ∀ x, k x = x → f x = x ∧ x ∉ B := by
  classical
  let A := B ∩ {x | f x = x}
  have hA : IsClopen A := hB.inter hf
  have hd : ∀ x ∈ A, g x ∉ A := fun x hx h ↦ hg x hx.1 h.1
  let k := (clopenSwap g A hA hd).trans f
  have heq : {x | k x = x} = {x | f x = x} ∩ (A ∪ g.symm ⁻¹' A)ᶜ := by
    ext x
    change f (clopenSwap g A hA hd x) = x ↔ f x = x ∧ ¬(x ∈ A ∨ g.symm x ∈ A)
    by_cases hx : x ∈ A
    · rw [clopenSwap_apply_of_mem g A hA hd hx]
      have hne : f (g x) ≠ x := fun h ↦ hd x hx ((f.injective (h.trans hx.2.symm)).symm ▸ hx)
      simp [hne, hx]
    by_cases hy : g.symm x ∈ A
    · have hswap : clopenSwap g A hA hd x = g.symm x := by simp [clopenSwap, hx, hy]
      have hne : g.symm x ≠ x := fun h ↦ hx (h ▸ hy)
      rw [hswap, show f (g.symm x) = g.symm x from hy.2]
      simp [hy, hne]
    rw [clopenSwap_apply_of_not_mem g A hA hd hx hy]
    simp [hx, hy]
  refine ⟨k, heq.symm ▸ hf.inter (hA.union (hA.preimage g.symm.continuous)).compl, ?_⟩
  intro x hx
  have h : x ∈ {x | k x = x} := hx
  rw [heq] at h
  exact ⟨h.1, fun hb ↦ h.2 (Or.inl ⟨hb, h.1⟩)⟩

variable [CompactSpace X] [HomeomorphismFixedPointProperty X]

/-- Some orbit of a compact space with the homeomorphism fixed-point property stays in
the quasi-component of its starting point. -/
theorem exists_orbit_in_quasiComponent (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [HomeomorphismFixedPointProperty X] :
    ∃ x : X, ∀ U : Set X, IsClopen U → x ∈ U → ∀ g : X ≃ₜ X, g x ∈ U := by
  classical
  by_contra! h
  have hcover : ∀ x : X, ∃ B : Set X, IsClopen B ∧ x ∈ B ∧
      ∃ g : X ≃ₜ X, ∀ y ∈ B, g y ∉ B := by
    intro x
    obtain ⟨U, hU, hx, g, hg⟩ := h x
    exact ⟨U ∩ g ⁻¹' Uᶜ, hU.inter (hU.compl.preimage g.continuous), ⟨hx, hg⟩,
      g, fun _ hy hgy ↦ hy.2 hgy.1⟩
  choose B hB hx g hg using hcover
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover B (fun x ↦ (hB x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have aux (t : Finset X) : ∃ f : X ≃ₜ X, IsClopen {x | f x = x} ∧
      ∀ x, f x = x → ∀ i ∈ t, x ∉ B i := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Homeomorph.refl X, by simp [isClopen_univ], by simp⟩
    | @insert i t _ ih =>
      obtain ⟨f, hf, ht⟩ := ih
      obtain ⟨k, hk, hsub⟩ := remove_fixed_points f (g i) (B i) hf (hB i) (hg i)
      refine ⟨k, hk, fun x hfix j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (hsub x hfix).2
      · exact ht x (hsub x hfix).1 j hj
  obtain ⟨f, _, hf⟩ := aux s
  obtain ⟨x, hfix⟩ := HomeomorphismFixedPointProperty.out f
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact hf x hfix i hi hxi

/-- Every compact homogeneous space with the homeomorphism fixed-point property is
connected. -/
theorem preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty
    [HomogeneousSpace X] : PreconnectedSpace X := by
  obtain ⟨x, hx⟩ := exists_orbit_in_quasiComponent X
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  by_cases h : x ∈ U
  · right
    apply eq_univ_of_forall
    intro y
    obtain ⟨g, rfl⟩ := HomogeneousSpace.out x y
    exact hx U hU h g
  · left
    apply eq_empty_of_forall_notMem
    intro y
    obtain ⟨g, rfl⟩ := HomogeneousSpace.out x y
    exact hx Uᶜ hU.compl h g

end TopologyByExample.HomeoGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableClopenCovers
section _Consolidated_002

/-!
# Clopen covers of homogeneous spaces with countable homeomorphism group

A clopen cover without a finite subcover yields a locally finite sequence of
disjoint clopen pieces. We can arrange for two points in each piece to be
separated by a clopen cut. Patching homeomorphisms that interchange such
points gives a diagonal contradiction. A finite clopen cover suffices for
the fixed-point removal argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Topology Filter Function OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [HomogeneousSpace X]

private theorem move_in_clopen {U B : Set X} (hu : IsClopen U) (hb : IsClopen B)
    {x y : X} (hx : x ∈ U) (hy : y ∈ U) (hxb : x ∈ B) (hyb : y ∉ B) :
    ∃ f : X ≃ₜ X, (∀ z ∉ U, f z = z) ∧ f x = y := by
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  let A := (U ∩ B) ∩ e ⁻¹' (U ∩ Bᶜ)
  have ha : IsClopen A := (hu.inter hb).inter ((hu.inter hb.compl).preimage e.continuous)
  have hxa : x ∈ A := ⟨⟨hx, hxb⟩, show e x ∈ U ∩ Bᶜ by rw [he]; exact ⟨hy, hyb⟩⟩
  have hd : ∀ z ∈ A, e z ∉ A := fun _ hz h ↦ hz.2.2 h.1.2
  refine ⟨clopenSwap e A ha hd, ?_, (clopenSwap_apply_of_mem _ _ _ _ hxa).trans he⟩
  intro z hz
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ hz h.1.1
  · exact fun h ↦ hz (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ U from h.2.1))

variable [CountableHomeomorphismGroup X]

/-- A choice of one clopen neighbourhood at each point has a finite subcover. -/
theorem finite_clopen_subcover (B : X → Set X) (hb : ∀ x, IsClopen (B x))
    (hm : ∀ x, x ∈ B x) : ∃ s : Finset X, univ ⊆ ⋃ i ∈ s, B i := by
  classical
  let W (s : Finset X) := ⋃ i ∈ s, B i
  have hw (s : Finset X) : IsClopen (W s) := by
    induction s using Finset.induction_on with
    | empty => simp [W, isClopen_empty]
    | @insert i s _ ih => simpa [W] using (hb i).union ih
  have hmono : Monotone W := fun _ _ h ↦ biUnion_subset_biUnion_left (fun _ hx ↦ h hx)
  by_contra! h
  have miss (s : Finset X) : ∃ x, x ∉ W s := by
    by_contra! hn
    exact h s (fun x _ ↦ hn x)
  obtain ⟨x₀, _⟩ := miss ∅
  have : Nonempty X := ⟨x₀⟩
  have := homogeneous_countableHomeo_countable (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨g, hg⟩ := exists_surjective_nat (X ≃ₜ X)
  have step (n : ℕ) (s : Finset X) : ∃ t : Finset X, s ⊆ t ∧ e n ∈ W t ∧
      ∃ f : X ≃ₜ X, (∀ z ∉ W t \ W s, f z = z) ∧ ∃ z ∈ W t \ W s, f z ≠ g n z := by
    obtain ⟨x, hx⟩ := miss s
    obtain ⟨y, hy⟩ := miss (insert x s)
    have hxy : y ∉ B x := fun h ↦ hy (mem_iUnion₂.mpr ⟨x, Finset.mem_insert_self _ _, h⟩)
    have hy' : y ∉ W s := fun h ↦ hy (hmono (Finset.subset_insert _ _) h)
    let t := insert (e n) (insert y (insert x s))
    have mem (a) (h : a ∈ t) : a ∈ W t := mem_iUnion₂.mpr ⟨a, h, hm a⟩
    have hxu : x ∈ W t \ W s := ⟨mem x (by simp [t]), hx⟩
    have hyu : y ∈ W t \ W s := ⟨mem y (by simp [t]), hy'⟩
    refine ⟨t, fun a ha ↦ by simp [t, ha], mem _ (by simp [t]), ?_⟩
    by_cases hfix : g n x = x
    · obtain ⟨f, hf, hf'⟩ := move_in_clopen ((hw t).inter (hw s).compl) (hb x) hxu hyu (hm x) hxy
      exact ⟨f, hf, x, hxu, fun h ↦ hxy ((hf'.symm.trans (h.trans hfix)).symm ▸ hm x)⟩
    exact ⟨Homeomorph.refl _, fun _ _ ↦ rfl, x, hxu, Ne.symm hfix⟩
  choose nextStep hsub hin f hf hdiff using step
  let S : ℕ → Finset X := Nat.rec ∅ nextStep
  have hs : Monotone S := monotone_nat_of_le_succ fun n ↦ hsub n (S n)
  let U (n : ℕ) := W (S (n + 1)) \ W (S n)
  have sep {i j : ℕ} (hij : i < j) : Disjoint (U i) (U j) :=
    disjoint_left.mpr fun _ hi hj ↦ hj.2 (hmono (hs hij) hi.1)
  have hd : Pairwise (Disjoint on U) :=
    fun _ _ h ↦ (lt_or_gt_of_ne h).elim sep (fun h ↦ (sep h).symm)
  have hl (x : X) : ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V := by
    obtain ⟨k, rfl⟩ := he x
    refine ⟨W (S (k + 1)), (hw _).isOpen.mem_nhds (hin k (S k)), ?_⟩
    exact (eventually_ge_atTop (k + 1)).mono fun _ h ↦
      disjoint_left.mpr fun _ hu hv ↦ hu.2 (hmono (hs h) hv)
  obtain ⟨k, hk⟩ := exists_locally_finite_patch U hd hl (fun n ↦ f n (S n)) (fun n ↦ hf n (S n))
  obtain ⟨n, rfl⟩ := hg k
  obtain ⟨x, hx, hne⟩ := hdiff n (S n)
  exact hne (hk n hx).symm

/-- A homogeneous space with countably many homeomorphisms and the homeomorphism
fixed-point property is connected. -/
theorem connected_of_countableHomeo_homogeneous_hfpp [HomeomorphismFixedPointProperty X] :
    PreconnectedSpace X := by
  classical
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_contra! h
  obtain ⟨a, ha⟩ := h.1
  obtain ⟨b, hb⟩ := nonempty_compl.mpr h.2
  have cover (x : X) : ∃ B : Set X, IsClopen B ∧ x ∈ B ∧
      ∃ g : X ≃ₜ X, ∀ y ∈ B, g y ∉ B := by
    obtain ⟨V, hv, hx, y, hy⟩ : ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ ∃ y, y ∉ V := by
      by_cases e : x ∈ U
      · exact ⟨U, hu, e, b, hb⟩
      exact ⟨Uᶜ, hu.compl, e, a, not_not.mpr ha⟩
    obtain ⟨g, rfl⟩ := HomogeneousSpace.out x y
    exact ⟨V ∩ g ⁻¹' Vᶜ, hv.inter (hv.compl.preimage g.continuous), ⟨hx, hy⟩,
      g, fun _ h₁ h₂ ↦ h₁.2 h₂.1⟩
  choose B hB hx g hg using cover
  obtain ⟨s, hs⟩ := finite_clopen_subcover B hB hx
  have aux (t : Finset X) : ∃ f : X ≃ₜ X, IsClopen {x | f x = x} ∧
      ∀ x, f x = x → ∀ i ∈ t, x ∉ B i := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Homeomorph.refl X, by simp [isClopen_univ], by simp⟩
    | @insert i t _ ih =>
      obtain ⟨f, hf, ht⟩ := ih
      obtain ⟨k, hk, hsub⟩ := remove_fixed_points f (g i) (B i) hf (hB i) (hg i)
      refine ⟨k, hk, fun x hfix j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (hsub x hfix).2
      · exact ht x (hsub x hfix).1 j hj
  obtain ⟨f, _, hf⟩ := aux s
  obtain ⟨x, hfix⟩ := HomeomorphismFixedPointProperty.out f
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact hf x hfix i hi hxi

end TopologyByExample.HomeoGroups

end
end _Consolidated_002

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SolomonVariantLevels
section _Consolidated_002

/-!
# Replacing isolated points by countably many isolated copies

Inside the product of a space with the convergent sequence, keep the isolated stratum
at every finite level and the complementary stratum at infinity. Taking the
ultrafilter limit of the indicators on the finite levels sends clopen sets in
this subspace to clopen sets in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint
namespace TopologyByExample.IsolatedLevels

variable {X : Type*} [TopologicalSpace X]

/-- The level at infinity is the complementary stratum. -/
abbrev Space (D : Set X) := {z : X × OnePoint ℕ // z.2 = ∞ ↔ z.1 ∉ D}

variable (D : Set X)

/-- Projection to the old space. -/
def proj (z : Space D) : X := z.val.1

/-- Projection to the convergent sequence. -/
def level (z : Space D) : OnePoint ℕ := z.val.2

theorem continuous_proj : Continuous (proj D) := continuous_fst.comp continuous_subtypeVal

theorem continuous_level : Continuous (level D) := continuous_snd.comp continuous_subtypeVal

/-- At an ordinary point use the requested copy, at a residual point use the limit copy. -/
noncomputable def sample (x : X) (n : ℕ) : Space D := by
  classical
  exact if h : x ∈ D then ⟨(x,n), by simp [h]⟩ else ⟨(x,∞), by simp [h]⟩

omit [TopologicalSpace X] in
@[simp] theorem proj_sample (x : X) (n : ℕ) : proj D (sample D x n) = x := by
  classical
  by_cases h : x ∈ D <;> simp [proj, sample, h]

/-- A clopen indicator will be evaluated along a free ultrafilter on the isolated copies. -/
noncomputable def trace (C : Set (Space D)) : Set X :=
  {x | {n | sample D x n ∈ C} ∈ Ultrafilter.of (cofinite : Filter ℕ)}

omit [TopologicalSpace X] in
theorem trace_compl (C : Set (Space D)) : trace D Cᶜ = (trace D C)ᶜ := by
  ext x
  change ({n | sample D x n ∈ C}ᶜ ∈ Ultrafilter.of (cofinite : Filter ℕ)) ↔ _
  exact Ultrafilter.compl_mem_iff_notMem

omit [TopologicalSpace X] in
theorem trace_preimage (U : Set X) : trace D (proj D ⁻¹' U) = U := by
  ext x
  have hall : univ ∈ Ultrafilter.of (cofinite : Filter ℕ) := Filter.univ_mem
  by_cases h : x ∈ U <;> simp [trace, h, hall]

omit [TopologicalSpace X] in
theorem trace_mono {C B : Set (Space D)} (h : C ⊆ B) : trace D C ⊆ trace D B :=
  fun _ hx ↦ mem_of_superset hx fun _ hn ↦ h hn

omit [TopologicalSpace X] in
theorem mem_trace_of_notMem {x : X} (hx : x ∉ D) (C : Set (Space D)) :
    x ∈ trace D C ↔ sample D x 0 ∈ C := by
  classical
  have hall : univ ∈ Ultrafilter.of (cofinite : Filter ℕ) := Filter.univ_mem
  by_cases h : (⟨(x,∞), by simp [hx]⟩ : Space D) ∈ C <;> simp [trace, sample, hx, h, hall]

/-- Traces of open sets are open when the ordinary stratum consists of isolated points. -/
theorem isOpen_trace (hD : ∀ x ∈ D, IsOpen ({x} : Set X))
    {C : Set (Space D)} (hC : IsOpen C) : IsOpen (trace D C) := by
  classical
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  by_cases hxD : x ∈ D
  · exact ⟨{x}, singleton_subset_iff.mpr hx, hD x hxD, rfl⟩
  obtain ⟨W, hWo, hWC⟩ := isOpen_induced_iff.mp hC
  have hxC := (mem_trace_of_notMem D hxD C).mp hx
  rw [← hWC] at hxC
  have hxW : (x, (∞ : OnePoint ℕ)) ∈ W := by simpa [sample, hxD] using hxC
  obtain ⟨U, V, hU, hV, hxU, hv, huv⟩ := isOpen_prod_iff.mp hWo _ _ hxW
  refine ⟨U, ?_, hU, hxU⟩
  intro y hy
  have hvlim : Tendsto ((↑) : ℕ → OnePoint ℕ) cofinite (𝓝 ∞) := by
    simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using
      (OnePoint.tendsto_coe_infty (X := ℕ))
  have hvf := (Ultrafilter.of_le (cofinite : Filter ℕ)) (hvlim (hV.mem_nhds hv))
  apply mem_of_superset hvf
  intro n hn
  rw [← hWC]
  by_cases hyd : y ∈ D
  · simpa [sample, hyd] using huv (show (y, (n : OnePoint ℕ)) ∈ U ×ˢ V from ⟨hy, hn⟩)
  · simpa [sample, hyd] using huv (show (y, (∞ : OnePoint ℕ)) ∈ U ×ˢ V from ⟨hy, hv⟩)

/-- Both sides of a clopen partition have open trace. -/
theorem isClopen_trace (hD : ∀ x ∈ D, IsOpen ({x} : Set X))
    {C : Set (Space D)} (hC : IsClopen C) : IsClopen (trace D C) :=
  ⟨isOpen_compl_iff.mp (trace_compl D C ▸ isOpen_trace D hD hC.compl.isOpen),
    isOpen_trace D hD hC.isOpen⟩

/-- The original stratum present at coordinate i. -/
def stratum (i : OnePoint ℕ) : Set X := {x | i = ∞ ↔ x ∉ D}

/-- Forget the fixed coordinate of a horizontal level. -/
def down (i : OnePoint ℕ) (z : ↥(level D ⁻¹' {i})) : stratum D i :=
  ⟨proj D z, ⟨fun hi ↦ z.val.property.mp ((show level D z = i from z.property).trans hi),
    fun hx ↦ (show level D z = i from z.property).symm.trans (z.val.property.mpr hx)⟩⟩

/-- Include a point on its specified level. -/
def up (i : OnePoint ℕ) (x : stratum D i) : ↥(level D ⁻¹' {i}) :=
  ⟨⟨(x.val, i), x.property⟩, rfl⟩

/-- Each horizontal level is a copy of its old stratum. -/
def stratumHomeomorph (i : OnePoint ℕ) :
    ↥(level D ⁻¹' {i}) ≃ₜ stratum D i where
  toFun := down D i
  invFun := up D i
  left_inv z := by
    rcases z with ⟨⟨⟨x,j⟩, hj⟩, hj'⟩
    have he : j = i := hj'
    subst j
    rfl
  right_inv _ := rfl
  continuous_toFun := by
    exact ((continuous_proj D).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact continuous_subtypeVal.prodMk continuous_const

/-- Countable metacompactness of the two strata suffices because the countably many
horizontal levels are closed. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace D] [CountablyMetacompactSpace ↥(Dᶜ)] :
    CountablyMetacompactSpace (Space D) := by
  classical
  let i : ℕ → OnePoint ℕ := fun n ↦ n.casesOn ∞ fun k ↦ (k : OnePoint ℕ)
  have hs : Function.Surjective i := by
    intro j
    induction j using OnePoint.rec with
    | infty => exact ⟨0, rfl⟩
    | coe k => exact ⟨k+1, rfl⟩
  apply countablyMetacompactSpace_of_countable_closed_cover (fun k ↦ level D ⁻¹' {i k})
    (fun _ ↦ isClosed_singleton.preimage (continuous_level D))
  · exact eq_univ_of_forall fun z ↦ let ⟨n, hn⟩ := hs (level D z); mem_iUnion.mpr ⟨n, hn.symm⟩
  · intro n
    apply (Homeomorph.countablyMetacompactSpace_iff (stratumHomeomorph D (i n))).mpr
    generalize i n = j
    induction j using OnePoint.rec with
    | infty =>
      have he : stratum D (∞ : OnePoint ℕ) = Dᶜ := by ext x; simp [stratum]
      rw [he]
      infer_instance
    | coe k =>
      have he : stratum D (k : OnePoint ℕ) = D := by ext x; simp [stratum]
      rw [he]
      infer_instance

end TopologyByExample.IsolatedLevels
end

end _Consolidated_002
