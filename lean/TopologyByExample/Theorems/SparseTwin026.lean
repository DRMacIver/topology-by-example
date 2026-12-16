/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin025

/-!
# `TopologyByExample.Theorems.SparseTwin026`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTransfersSeparation
section _Consolidated_001

/-!
# Separation properties of the ultrafilter bridge tree

An interpolating function on the seed determines a separator on the whole tree.
Hereditary normality follows by the same interpolation on each open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology unitInterval
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type} [TopologicalSpace B]
private abbrev Tree (B : Type) := BiconnectedBridgeTree B

private theorem treeContinuousOn {D : Set (Tree B)} (hD : IsOpen D) {f : Tree B → ℝ}
    (hs : ContinuousOn (f ∘ base) (base ⁻¹' D))
    (hc : ∀ w, ContinuousOn (f ∘ copy w) (copy w ⁻¹' D)) : ContinuousOn f D := by
  refine (continuousOn_open_iff hD).mpr fun U hU ↦ isOpen_iff.mpr ⟨?_, ?_⟩
  · exact hs.isOpen_inter_preimage (hD.preimage continuous_base) hU
  · exact fun w ↦ (hc w).isOpen_inter_preimage (hD.preimage (continuous_copy w)) hU

private theorem continuousInterpolate (K L : Set (Tree B)) (hK : IsClosed K) (hL : IsClosed L)
    (hd : Disjoint K L) (seed : C(B, ℝ)) (hz : EqOn seed 0 (base ⁻¹' K))
    (ho : EqOn seed 1 (base ⁻¹' L)) :
    ∃ f : C(Tree B, ℝ), EqOn f 0 K ∧ EqOn f 1 L := by
  obtain ⟨f, hbase, hcopy, hf₀, hf₁⟩ := interpolate K L hK hL hd seed hz ho
  have hcont : Continuous f := continuous_def.mpr fun U hU ↦ isOpen_iff.mpr
    ⟨(show Continuous (f ∘ base) from hbase ▸ seed.continuous).isOpen_preimage _ hU,
      fun w ↦ (hcopy w).isOpen_preimage _ hU⟩
  exact ⟨⟨f, hcont⟩, hf₀, hf₁⟩

private theorem separatedByReal {X : Type*} [TopologicalSpace X] {K L : Set X}
    (f : C(X, ℝ)) (hf₀ : EqOn f 0 K) (hf₁ : EqOn f 1 L) : SeparatedNhds K L := by
  refine ⟨f ⁻¹' Iio (1/2), f ⁻¹' Ioi (1/2), isOpen_Iio.preimage f.continuous,
    isOpen_Ioi.preimage f.continuous, ?_, ?_, ?_⟩
  · intro x hx
    change f x < 1/2
    rw [hf₀ hx]
    norm_num
  · intro x hx
    change 1/2 < f x
    rw [hf₁ hx]
    norm_num
  · exact Set.disjoint_left.mpr fun _ h₁ h₂ ↦ lt_asymm h₁ h₂

/-- Normality of the seed gives normality of the tree. -/
theorem normalSpace [NormalSpace B] : NormalSpace (BiconnectedBridgeTree B) := by
  refine ⟨fun K L hK hL hd ↦ ?_⟩
  obtain ⟨s, hs₀, hs₁, _⟩ := exists_continuous_zero_one_of_isClosed
    (hK.preimage continuous_base) (hL.preimage continuous_base) (hd.preimage base)
  obtain ⟨f, hf₀, hf₁⟩ := continuousInterpolate K L hK hL hd s hs₀ hs₁
  exact separatedByReal f hf₀ hf₁

private theorem seedSingletons [FunctionallyHausdorffSpace B] (x y : Tree B) (hxy : x ≠ y) :
    ∃ seed : C(B, ℝ), EqOn seed 0 (base ⁻¹' {x}) ∧ EqOn seed 1 (base ⁻¹' {y}) := by
  by_cases hx : x ∈ range (base (B := B))
  · obtain ⟨b, rfl⟩ := hx
    by_cases hy : y ∈ range (base (B := B))
    · obtain ⟨c, rfl⟩ := hy
      obtain ⟨s, hs₀, hs₁⟩ :=
        FunctionallyHausdorffSpace.exists_continuousMap b c (fun h ↦ hxy (congrArg base h))
      refine ⟨⟨fun t ↦ (s t : ℝ), continuous_subtypeVal.comp s.continuous⟩, ?_, ?_⟩
      · intro z hz
        rw [show z = b from base_injective hz]
        exact congrArg Subtype.val hs₀
      · intro z hz
        rw [show z = c from base_injective hz]
        exact congrArg Subtype.val hs₁
    · exact ⟨0, fun _ _ ↦ rfl, fun z hz ↦ (hy ⟨z, hz⟩).elim⟩
  · exact ⟨1, fun z hz ↦ (hx ⟨z, hz⟩).elim, fun _ _ ↦ rfl⟩

/-- Real functions on the tree separate points whenever they do on the seed. -/
theorem functionallyHausdorffSpace [FunctionallyHausdorffSpace B] :
    FunctionallyHausdorffSpace (BiconnectedBridgeTree B) := by
  have : T1Space (Tree B) := t1Space
  refine functionallyHausdorffSpace_iff_real.mpr fun x y hxy ↦ ?_
  obtain ⟨s, hz, ho⟩ := seedSingletons x y hxy
  obtain ⟨f, hf₀, hf₁⟩ := continuousInterpolate {x} {y} isClosed_singleton isClosed_singleton
    (by simpa using hxy) s hz ho
  exact ⟨f, (hf₀ (mem_singleton x)).trans_ne (zero_ne_one.trans_eq (hf₁ (mem_singleton y)).symm)⟩

/-- Complete regularity passes from a T₁ seed to its tree. -/
theorem completelyRegularSpace [T1Space B] [CompletelyRegularSpace B] :
    CompletelyRegularSpace (BiconnectedBridgeTree B) := by
  have : T1Space (Tree B) := t1Space
  refine ⟨fun x K hK hx ↦ ?_⟩
  obtain ⟨s, hz, ho⟩ : ∃ s : C(B, ℝ), EqOn s 0 (base ⁻¹' {x}) ∧ EqOn s 1 (base ⁻¹' K) := by
    by_cases hb : x ∈ range (base (B := B))
    · obtain ⟨b, rfl⟩ := hb
      obtain ⟨u, hu, hub, huK⟩ := CompletelyRegularSpace.completely_regular b _
        (hK.preimage continuous_base) hx
      refine ⟨⟨fun z ↦ (u z : ℝ), continuous_subtypeVal.comp hu⟩, ?_, ?_⟩
      · intro z hz
        rw [show z = b from base_injective hz]
        exact congrArg Subtype.val hub
      · exact fun _ hz ↦ congrArg Subtype.val (huK hz)
    · exact ⟨1, fun z hz ↦ (hb ⟨z, hz⟩).elim, fun _ _ ↦ rfl⟩
  obtain ⟨f, hf₀, hf₁⟩ := continuousInterpolate {x} K isClosed_singleton hK
    (disjoint_singleton_left.mpr hx) s hz ho
  refine ⟨fun z ↦ projIcc 0 1 zero_le_one (f z), continuous_projIcc.comp f.continuous, ?_, ?_⟩
  · simp [hf₀ (mem_singleton x)]
  · intro z hz
    simp [hf₁ hz]

/-- Hereditary normality of the seed gives hereditary normality of the tree. -/
theorem completelyNormalSpace [CompletelyNormalSpace B] :
    CompletelyNormalSpace (BiconnectedBridgeTree B) := by
  classical
  refine completelyNormalSpace_iff_forall_isOpen_normalSpace.mpr fun D hD ↦
    ⟨fun K L hK hL hd ↦ ?_⟩
  obtain ⟨K', hK', rfl⟩ := isClosed_induced_iff.mp hK
  obtain ⟨L', hL', rfl⟩ := isClosed_induced_iff.mp hL
  let V := base ⁻¹' D
  let j : V → Tree B := base ∘ Subtype.val
  have hj : Continuous j := continuous_base.comp continuous_subtypeVal
  have hdisj (x) (hx : x ∈ D) : x ∈ K' → x ∉ L' :=
    fun h₁ h₂ ↦ Set.disjoint_left.mp hd (show (⟨x, hx⟩ : D) ∈ Subtype.val ⁻¹' K' from h₁) h₂
  obtain ⟨v, hv₀, hv₁, _⟩ := exists_continuous_zero_one_of_isClosed (hK'.preimage hj)
    (hL'.preimage hj) (Set.disjoint_left.mpr fun x ↦ hdisj _ x.property)
  let seed : B → ℝ := fun b ↦ if hb : b ∈ V then v ⟨b, hb⟩ else 0
  have hsv (b : V) : seed b = v b := dite_eq_left b.property
  obtain ⟨f, hfb, hfc, hf₀, hf₁⟩ := interpolateOn D K' L' hK' hL' hdisj seed
    (fun b hb ↦ (hsv ⟨b, hb.1⟩).trans (hv₀ hb.2))
    (fun b hb ↦ (hsv ⟨b, hb.1⟩).trans (hv₁ hb.2))
  have hseed : ContinuousOn seed V := continuousOn_iff_continuous_domRestrict.mpr
    (v.continuous.congr fun b ↦ (hsv b).symm)
  have hcf := treeContinuousOn hD (f := f) (hfb ▸ hseed) hfc
  refine separatedByReal ⟨_, continuousOn_iff_continuous_domRestrict.mp hcf⟩
    (fun b hb ↦ hf₀ ⟨b.property, hb⟩) (fun b hb ↦ hf₁ ⟨b.property, hb⟩)

end TopologyByExample.BiconnectedBridgeTree

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTreeRegularity
section _Consolidated_002

/-!
# Regularity of the tree of ultrafilter bridges

An open neighbourhood in the seed and its closed enlargement determine three levels of a
real function. Extending that function continuously on each bridge gives the required open
and closed neighbourhoods of a tree point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type} [TopologicalSpace B] [T1Space B]

omit [T1Space B] in
private theorem seed_neighbourhoods [RegularSpace B] (x : BiconnectedBridgeTree B)
    (V : Set (BiconnectedBridgeTree B)) (hV : IsOpen V) (hx : x ∈ V) :
    ∃ U K : Set B, IsOpen U ∧ IsClosed K ∧ base ⁻¹' {x} ⊆ U ∧ U ⊆ K ∧ K ⊆ base ⁻¹' V := by
  by_cases h : ∃ b, x = base b
  · obtain ⟨b, rfl⟩ := h
    obtain ⟨K, hKn, hK, hKV⟩ := exists_mem_nhds_isClosed_subset
      ((hV.preimage continuous_base).mem_nhds (x := b) hx)
    obtain ⟨U, hUK, hU, hbU⟩ := mem_nhds_iff.mp hKn
    exact ⟨U, K, hU, hK, fun b' hb ↦ base_injective hb ▸ hbU, hUK, hKV⟩
  · refine ⟨∅, ∅, isOpen_empty, isClosed_empty, ?_, Subset.rfl, empty_subset _⟩
    exact fun b hb ↦ (h ⟨b, (show base b = x from hb).symm⟩).elim

/-- The tree over a regular T₁ seed is regular. -/
theorem regularSpace [RegularSpace B] : RegularSpace (BiconnectedBridgeTree B) := by
  classical
  let : T1Space (BiconnectedBridgeTree B) := t1Space
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨V, hVW, hV, hx⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, K, hU, hK, hxU, hUK, hKV⟩ := seed_neighbourhoods x V hV hx
  let seed (b : B) : ℝ := if b ∈ U then 0 else if b ∈ K then 1 / 2 else 1
  obtain ⟨f,hf,hc,h₀,h₁⟩ := interpolate {x} Vᶜ isClosed_singleton hV.isClosed_compl
    (disjoint_singleton_left.mpr fun h ↦ h hx) seed
    (fun b hb ↦ ite_eq_left (hxU hb)) (fun b hb ↦ by
      have hbk : b ∉ K := fun hk ↦ hb (hKV hk)
      simp [seed, hbk, show b ∉ U from fun hu ↦ hbk (hUK hu)])
  have hsmall : seed ⁻¹' Iio (1 / 4) = U := by
    ext b
    by_cases hb : b ∈ U <;> by_cases hk : b ∈ K <;> norm_num [seed, hb, hk]
  have hlarge : seed ⁻¹' Iic (3 / 4) = K := by
    ext b
    by_cases hb : b ∈ U <;> by_cases hk : b ∈ K <;> norm_num [seed, hb, hk]
    exact hk (hUK hb)
  have hopen : IsOpen (f ⁻¹' Iio (1 / 4)) := isOpen_iff.mpr ⟨by
    rw [← preimage_comp, hf, hsmall]; exact hU, fun w ↦ isOpen_Iio.preimage (hc w)⟩
  have hclosed : IsClosed (f ⁻¹' Iic (3 / 4)) := isClosed_iff.mpr ⟨by
    rw [← preimage_comp, hf, hlarge]; exact hK, fun w ↦ isClosed_Iic.preimage (hc w)⟩
  have hfx : f x = 0 := h₀ rfl
  refine ⟨f ⁻¹' Iic (3 / 4), mem_of_superset (hopen.mem_nhds (x := x) ?_) ?_, hclosed, ?_⟩
  · change f x < 1 / 4; rw [hfx]; norm_num
  · intro y hy
    change f y < 1 / 4 at hy
    change f y ≤ 3 / 4
    linarith
  · intro y hy
    apply hVW
    by_contra h
    have hf1 : f y = 1 := h₁ h
    change f y ≤ 3 / 4 at hy
    linarith

/-- A continuous real function distinguishes two apexes. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace (BiconnectedBridgeTree B) := by
  let : T1Space (BiconnectedBridgeTree B) := t1Space
  have h01 : (apex 0 : BiconnectedBridgeTree B) ≠ apex 1 :=
    fun h ↦ Nat.zero_ne_one (apex_injective h)
  obtain ⟨f,hf,hc,h₀,h₁⟩ := interpolate {apex 0} {apex 1} isClosed_singleton isClosed_singleton
    (disjoint_singleton.mpr h01) 0 (fun _ _ ↦ rfl) (fun b hb ↦ by
      change base b = apex 1 at hb
      cases hb)
  have hcont : Continuous f := continuous_def.mpr fun V hV ↦ isOpen_iff.mpr ⟨by
    rw [← preimage_comp, hf]; exact hV.preimage continuous_const, fun w ↦ hV.preimage (hc w)⟩
  intro h
  have hh := h.apply_eq_apply (⟨f,hcont⟩ : C(_,ℝ)) (apex 0) (apex 1)
  change f (apex 0) = f (apex 1) at hh
  have ha : f (apex 0) = 0 := h₀ rfl
  have hb : f (apex 1) = 1 := h₁ rfl
  linarith

end TopologyByExample.BiconnectedBridgeTree

end
end _Consolidated_002
