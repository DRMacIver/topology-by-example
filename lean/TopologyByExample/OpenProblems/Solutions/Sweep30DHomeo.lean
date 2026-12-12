/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.PolishSpacesSphereRP2

/-!
# Shared lemmas and small witness profiles for homeomorphism-group frontier rows

General transfer lemmas and witness profiles used across several homeomorphism-group Open Row
Frontier solutions in the SWEEP30 worker-D batch:

* Compact-open group reflection onto summands (`compactOpenHomeoGroup_sum_left`,
  `compactOpenHomeoGroup_sum_right`, `not_compactOpenHomeoGroup_sum_left`,
  `not_compactOpenHomeoGroup_sum_right`), sum non-connectedness (`not_preconnectedSpace_sum`),
  and upper-topology connectedness (`withUpper_preconnectedSpace`). These duplicate lemmas
  from pull request #358 (same contributor).
* Birkhoff-Kakutani obstruction
  (`not_admitsTopologicalGroupStructure_of_firstCountable_not_metrizable`),
  self-sum bihomogeneity (`bihomogeneous_sum_self`), non-2-homogeneity of sums with a connected
  nontrivial summand (`not_s2h_sum_of_connected_nontrivial`), and strong 2-homogeneity of
  zero-dimensional Hausdorff homogeneous spaces
  (`stronglyTwoHomogeneousSpace_of_zeroDimensional_homogeneous`).
* Reusable witness profiles:
  - `RealRat`: `ℝ × ℚ` (topological group, non-compact, not SLH).
  - `CofinitePair`: `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` (bihomogeneous, not s2h, not T₂).
  - `CofiniteExt`: one-point cofinite extension of `RigidDendrite` (rigid, T₁, not T₂).
  - `DendriteCircle`: `RigidDendrite ⊕ Circle` (compact T₂, uncountable Homeo, infinite orbits).
  - `RP2`: `RealProjectivePlane` (s2h, HFPP, uncountable non-abelian Homeo) and
    `RealProjectivePlane × ℕ` (bihomogeneous, metrizable, non-compact, not a topological group).

All arguments are short arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo

open TopologyByExample TopologyByExample.HomeoGroups

universe u v

/-! ### General helpers -/

section Helpers

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private theorem sumMapLeft_trans (f g : X ≃ₜ X) :
    sumMapLeft (Y := Y) (f.trans g) = (sumMapLeft (Y := Y) f).trans (sumMapLeft g) := by
  ext z; cases z <;> rfl

private theorem sumMapLeft_symm (f : X ≃ₜ X) :
    sumMapLeft (Y := Y) f.symm = (sumMapLeft (Y := Y) f).symm := by
  ext z; cases z <;> rfl

/-- If `Homeo(X ⊕ Y)` is a topological group in the compact-open topology, so is `Homeo(X)`.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem compactOpenHomeoGroup_sum_left [hco : CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup X := by
  let tX : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let tXY : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
  have hcomp : Continuous (fun p : ((X ⊕ Y) ≃ₜ (X ⊕ Y)) × ((X ⊕ Y) ≃ₜ (X ⊕ Y)) ↦
      p.1.trans p.2) := hco.continuous_comp
  have hsymm : Continuous (fun f : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ f.symm) := hco.continuous_symm
  have hι : Continuous (sumMapLeft (X := X) (Y := Y)) := by
    refine continuous_induced_rng.2 (ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_)
    have hK₁ : IsCompact (Sum.inl ⁻¹' K : Set X) := IsClosedEmbedding.inl.isCompact_preimage hK
    have heq : {f : X ≃ₜ X | MapsTo ((sumMapLeft (Y := Y) f).toContinuousMap) K U} =
        {f : X ≃ₜ X | MapsTo f.toContinuousMap (Sum.inl ⁻¹' K) (Sum.inl ⁻¹' U)} ∩
          {_f | MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)} := by
      ext f
      simp only [mem_ofPred_eq, mem_inter_iff, MapsTo, mem_preimage,
        Homeomorph.coe_toContinuousMap, id]
      constructor
      · intro h
        exact ⟨fun x hx ↦ h hx, fun y hy ↦ h hy⟩
      · rintro ⟨h₁, h₂⟩ (x | y) hz
        · exact h₁ hz
        · exact h₂ hz
    change IsOpen {f : X ≃ₜ X | MapsTo ((sumMapLeft (Y := Y) f).toContinuousMap) K U}
    rw [heq]
    refine IsOpen.inter ((ContinuousMap.isOpen_setOfPred_mapsTo hK₁
      (hU.preimage continuous_inl)).preimage continuous_induced_dom) ?_
    by_cases h : MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)
    · simp [h]
    · simp [h]
  let inl' : C(X, X ⊕ Y) := ⟨Sum.inl, continuous_inl⟩
  let A : (X ≃ₜ X) → C(X, X ⊕ Y) := fun f ↦ inl'.comp f.toContinuousMap
  have hA : IsInducing A :=
    (ContinuousMap.isInducing_postcomp inl' IsEmbedding.inl.isInducing).comp
      (IsInducing.induced _)
  let P : C(X ⊕ Y, X ⊕ Y) → C(X, X ⊕ Y) := fun G ↦ G.comp inl'
  have hP : Continuous P := ContinuousMap.continuous_precomp _
  have hAι : ∀ f : X ≃ₜ X, A f = P (sumMapLeft (Y := Y) f).toContinuousMap := fun f ↦ by
    ext x; rfl
  refine ⟨?_, ?_⟩
  · change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2)
    rw [hA.continuous_iff]
    have : (A ∘ fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
        fun p ↦ P ((sumMapLeft (Y := Y) p.1).trans (sumMapLeft p.2)).toContinuousMap := by
      funext p
      simp only [comp_apply, hAι, sumMapLeft_trans]
    rw [this]
    exact hP.comp (continuous_induced_dom.comp
      (hcomp.comp ((hι.comp continuous_fst).prodMk (hι.comp continuous_snd))))
  · change Continuous (fun f : X ≃ₜ X ↦ f.symm)
    rw [hA.continuous_iff]
    have : (A ∘ fun f : X ≃ₜ X ↦ f.symm) =
        fun f ↦ P (sumMapLeft (Y := Y) f).symm.toContinuousMap := by
      funext f
      simp only [comp_apply, hAι, sumMapLeft_symm]
    rw [this]
    exact hP.comp (continuous_induced_dom.comp (hsymm.comp hι))

/-- If `Homeo(X ⊕ Y)` is a topological group in the compact-open topology, so is `Homeo(Y)`.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem compactOpenHomeoGroup_sum_right [CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup (Y ⊕ X) :=
    TopologyByExample.Homeomorph.compactOpenHomeoGroup_of_homeomorph (Homeomorph.sumComm X Y)
  exact compactOpenHomeoGroup_sum_left (X := Y) (Y := X)

/-- A sum whose left summand fails `CompactOpenHomeoGroup` also fails it.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_compactOpenHomeoGroup_sum_left (h : ¬CompactOpenHomeoGroup X) :
    ¬CompactOpenHomeoGroup (X ⊕ Y) := fun _ ↦ h (compactOpenHomeoGroup_sum_left (Y := Y))

/-- A sum whose right summand fails `CompactOpenHomeoGroup` also fails it.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_compactOpenHomeoGroup_sum_right (h : ¬CompactOpenHomeoGroup Y) :
    ¬CompactOpenHomeoGroup (X ⊕ Y) := fun _ ↦ h (compactOpenHomeoGroup_sum_right (X := X))

/-- A sum of two nonempty spaces is not connected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_preconnectedSpace_sum [Nonempty X] [Nonempty Y] : ¬PreconnectedSpace (X ⊕ Y) := by
  intro h
  rcases isClopen_iff.1 (isClopen_range_inl (X := X) (Y := Y)) with h₁ | h₁
  · obtain ⟨x⟩ := ‹Nonempty X›
    exact (h₁ ▸ mem_range_self x : Sum.inl x ∈ (∅ : Set (X ⊕ Y)))
  · obtain ⟨y⟩ := ‹Nonempty Y›
    have : Sum.inr y ∈ range (Sum.inl : X → X ⊕ Y) := h₁ ▸ mem_univ _
    obtain ⟨x, hx⟩ := this
    exact Sum.inl_ne_inr hx

/-- Upper topologies on linear orders are connected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem withUpper_preconnectedSpace {α : Type u} [LinearOrder α] :
    PreconnectedSpace (WithUpper α) :=
  (preconnectedSpace_iff_clopen (α := WithUpper α)).2 fun U hU ↦ by
    by_cases hU' : U.Nonempty
    · right
      by_contra hne
      have hUc : Uᶜ.Nonempty := Set.nonempty_compl.2 hne
      obtain ⟨x, hxU, hxUc⟩ :=
        Topology.IsUpper.inter_nonempty_of_isOpen hU.isOpen hU.isClosed.isOpen_compl hU' hUc
      exact hxUc hxU
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hU')

/-- If the left summand is not `T₂`, neither is the sum. -/
theorem not_t2Space_sum_left (h : ¬T2Space X) : ¬T2Space (X ⊕ Y) := fun _ ↦
  h (IsEmbedding.inl (X := X) (Y := Y)).t2Space

/-- If the left summand is not `T₂`, the sum is not metrizable. -/
theorem not_metrizableSpace_sum_left (h : ¬T2Space X) : ¬MetrizableSpace (X ⊕ Y) := fun _ ↦
  not_t2Space_sum_left (Y := Y) h inferInstance

/-- A space that is not first-countable is not metrizable. -/
theorem not_metrizableSpace_of_not_firstCountable (h : ¬FirstCountableTopology X) :
    ¬MetrizableSpace X := fun _ ↦ h inferInstance

/-- Birkhoff-Kakutani obstruction: a first-countable `T₂` non-metrizable space does not admit a
topological group structure. -/
theorem not_admitsTopologicalGroupStructure_of_firstCountable_not_metrizable
    [FirstCountableTopology X] [T2Space X] (hnm : ¬MetrizableSpace X) :
    ¬AdmitsTopologicalGroupStructure X := by
  rintro ⟨hgrp, htg⟩
  let _ : Group X := hgrp
  have _ : IsTopologicalGroup X := htg
  let _ : UniformSpace X := IsTopologicalGroup.rightUniformSpace X
  have _ : (uniformity X).IsCountablyGenerated := Filter.comap.isCountablyGenerated _ _
  exact hnm UniformSpace.metrizableSpace

/-- The disjoint sum `X ⊕ X` of a bihomogeneous space with itself is bihomogeneous. -/
theorem bihomogeneous_sum_self [BihomogeneousSpace X] : BihomogeneousSpace (X ⊕ X) := by
  refine ⟨fun x y ↦ ?_⟩
  rcases x with a | a <;> rcases y with b | b
  · obtain ⟨h, hab, hba⟩ := BihomogeneousSpace.out a b
    exact ⟨sumMapLeft h, by simp [hab], by simp [hba]⟩
  · obtain ⟨h, hab, hba⟩ := BihomogeneousSpace.out a b
    refine ⟨(h.sumCongr h).trans (Homeomorph.sumComm X X), ?_, ?_⟩
    · change Sum.inr (h a) = Sum.inr b; rw [hab]
    · change Sum.inl (h b) = Sum.inl a; rw [hba]
  · obtain ⟨h, hab, hba⟩ := BihomogeneousSpace.out a b
    refine ⟨(h.sumCongr h).trans (Homeomorph.sumComm X X), ?_, ?_⟩
    · change Sum.inl (h a) = Sum.inl b; rw [hab]
    · change Sum.inr (h b) = Sum.inr a; rw [hba]
  · obtain ⟨h, hab, hba⟩ := BihomogeneousSpace.out a b
    exact ⟨sumMapRight h, by simp [hab], by simp [hba]⟩

/-- If `X` is connected and nontrivial and `Y` is nonempty, then `X ⊕ Y` is not strongly
2-homogeneous: two distinct points in `X` lie in the same connected component, while a point of
`X` and a point of `Y` do not. -/
theorem not_s2h_sum_of_connected_nontrivial [PreconnectedSpace X] [Nontrivial X] [Nonempty Y] :
    ¬StronglyTwoHomogeneousSpace (X ⊕ Y) := by
  intro hs2h
  obtain ⟨x₁, x₂, hne⟩ := exists_pair_ne X
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  obtain ⟨h, h1, h2⟩ := hs2h.out (Sum.inl x₁) (Sum.inl x₂) (Sum.inl x₁) (Sum.inr y₀)
    (fun heq ↦ hne (Sum.inl_injective heq)) Sum.inl_ne_inr
  have hconn : IsPreconnected (h '' range (Sum.inl : X → X ⊕ Y)) := by
    rw [← image_univ]
    exact (isPreconnected_univ.image Sum.inl continuous_inl.continuousOn).image h
      h.continuous.continuousOn
  have hclop : IsClopen (range (Sum.inl : X → X ⊕ Y)) := isClopen_range_inl
  have hmem1 : Sum.inl x₁ ∈ h '' range (Sum.inl : X → X ⊕ Y) :=
    ⟨Sum.inl x₁, mem_range_self x₁, h1⟩
  have hmem2 : Sum.inr y₀ ∈ h '' range (Sum.inl : X → X ⊕ Y) :=
    ⟨Sum.inl x₂, mem_range_self x₂, h2⟩
  have hsub : h '' range (Sum.inl : X → X ⊕ Y) ⊆ range (Sum.inl : X → X ⊕ Y) := by
    have hdisj := hconn _ _ hclop.isOpen hclop.isClosed.isOpen_compl
      (fun z _ ↦ em (z ∈ range Sum.inl))
    by_contra hns
    rw [not_subset] at hns
    obtain ⟨w, hw1, hw2⟩ := hns
    obtain ⟨z, _, hz2, hz3⟩ := hdisj ⟨Sum.inl x₁, hmem1, mem_range_self x₁⟩ ⟨w, hw1, hw2⟩
    exact hz3 hz2
  obtain ⟨z, hz⟩ := hsub hmem2
  exact Sum.inl_ne_inr hz

/-- A Hausdorff zero-dimensional homogeneous space is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace_of_zeroDimensional_homogeneous [T2Space X]
    [ZeroDimensionalSpace X] (htrans : ∀ a b : X, ∃ τ : X ≃ₜ X, τ a = b) :
    StronglyTwoHomogeneousSpace X := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨g, hg⟩ := htrans x₁ y₁
  have hgx₂ : g x₂ ≠ y₁ := fun heq ↦ hx (g.injective (hg.trans heq.symm))
  have hW : IsOpen ({y₁}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  by_cases hgy : g x₂ = y₂
  · exact ⟨g, hg, hgy⟩
  obtain ⟨τ, hτ⟩ := htrans (g x₂) y₂
  obtain ⟨P, Q, hP, hQ, haP, hbQ, hPQ⟩ := t2_separation hgy
  have hN : IsOpen (P ∩ {y₁}ᶜ ∩ τ ⁻¹' ({y₁}ᶜ ∩ Q)) :=
    (hP.inter hW).inter ((hW.inter hQ).preimage τ.continuous)
  obtain ⟨A, hA, haA, hAN⟩ :=
    exists_isClopen_mem_of_isOpen hN ⟨⟨haP, hgx₂⟩, by simpa [hτ] using ⟨hy.symm, hbQ⟩⟩
  have hAP : ∀ z ∈ A, z ∈ P := fun z hz ↦ (hAN hz).1.1
  have hAW : ∀ z ∈ A, z ∈ ({y₁}ᶜ : Set X) := fun z hz ↦ (hAN hz).1.2
  have hτW : ∀ z ∈ A, τ z ∈ ({y₁}ᶜ : Set X) ∧ τ z ∈ Q := fun z hz ↦ (hAN hz).2
  have hdisj : ∀ z ∈ A, τ z ∉ A := fun z hz hz' ↦
    hPQ.ne_of_mem (hAP _ hz') (hτW z hz).2 rfl
  let f := ClopenTranslationSwap.clopenSwap τ A hA hdisj
  refine ⟨g.trans f, ?_, ?_⟩
  · have hyA : y₁ ∉ A := fun h ↦ hAW y₁ h rfl
    have hyA' : τ.symm y₁ ∉ A := fun h ↦ (hτW _ h).1 (by simp)
    rw [Homeomorph.trans_apply, hg]
    exact ClopenTranslationSwap.clopenSwap_apply_of_not_mem τ A hA hdisj hyA hyA'
  · rw [Homeomorph.trans_apply,
      ClopenTranslationSwap.clopenSwap_apply_of_mem τ A hA hdisj haA, hτ]

end Helpers

/-! ### `ℝ × ℚ` (topological group, non-compact, not SLH) -/

namespace RealRat

/-- The additive topological group `ℝ × ℚ`. -/
abbrev Sp : Type := ℝ × ℚ

/-- `ℝ × ℚ` admits a topological group structure. -/
theorem admitsGroup : AdmitsTopologicalGroupStructure Sp := by
  let _ : Group Sp := inferInstanceAs (Group (Multiplicative (ℝ × ℚ)))
  refine ⟨inferInstance, ?_⟩
  exact
    { continuous_mul := continuous_add (M := ℝ × ℚ)
      continuous_inv := continuous_neg (G := ℝ × ℚ) }

/-- `ℝ × ℚ` is bihomogeneous via `z ↦ x + y - z`. -/
theorem bihomogeneous : BihomogeneousSpace Sp := by
  refine ⟨fun x y ↦ ?_⟩
  refine ⟨{
    toFun := fun z ↦ x + y - z
    invFun := fun z ↦ x + y - z
    left_inv := fun z ↦ by ext <;> dsimp <;> ring
    right_inv := fun z ↦ by ext <;> dsimp <;> ring
    continuous_toFun := continuous_const.sub continuous_id
    continuous_invFun := continuous_const.sub continuous_id }, ?_, ?_⟩
  · ext <;> dsimp <;> ring
  · ext <;> dsimp <;> ring

/-- `ℝ × ℚ` is not compact. -/
theorem not_compact : ¬CompactSpace Sp := by
  intro _
  have hcr : CompactSpace ℝ := by
    refine ⟨?_⟩
    have := isCompact_univ.image (continuous_fst : Continuous (Prod.fst : Sp → ℝ))
    rwa [image_univ, Prod.range_fst] at this
  exact not_compactSpace_of_noMaxOrder hcr

/-- `ℝ × ℚ` is not strongly locally homogeneous: any homeomorphism supported in `(-1, 1) × ℚ`
fixes `(2, 0)` and therefore preserves the connected component `ℝ × {0}` of `(0, 0)`. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp := by
  intro hslh
  let W : Set Sp := Ioo (-1 : ℝ) 1 ×ˢ univ
  have hWo : IsOpen W := isOpen_Ioo.prod isOpen_univ
  have h0W : ((0 : ℝ), (0 : ℚ)) ∈ W := ⟨⟨by norm_num, by norm_num⟩, trivial⟩
  obtain ⟨U, hUo, h0U, hUW, hU⟩ := hslh.out (0, 0) W hWo h0W
  rw [isOpen_prod_iff] at hUo
  obtain ⟨u, v, _, hvo, h0u, h0v, huv⟩ := hUo 0 0 h0U
  obtain ⟨ε, hε, hεv⟩ := Metric.isOpen_iff.1 hvo 0 h0v
  obtain ⟨q, hq0, hqε⟩ := exists_rat_btwn hε
  have hq_mem : q ∈ v := hεv (by
    rw [Metric.mem_ball, Rat.dist_eq]
    simpa [abs_of_pos hq0] using hqε)
  have hbU : ((0 : ℝ), q) ∈ U := huv ⟨h0u, hq_mem⟩
  obtain ⟨h, h0q, hfix⟩ := hU (0, 0) h0U (0, q) hbU
  have h2notW : ((2 : ℝ), (0 : ℚ)) ∉ W := fun hw ↦ by linarith [hw.1.2]
  have hfix2 : h (2, 0) = (2, 0) := hfix (2, 0) fun h2U ↦ h2notW (hUW h2U)
  let φ : ℝ → ℚ := fun r ↦ (h (r, 0)).2
  have hφ_cont : Continuous φ :=
    continuous_snd.comp (h.continuous.comp (continuous_id.prodMk continuous_const))
  have hconn : IsPreconnected (range φ) := by
    rw [← image_univ]
    exact isPreconnected_univ.image φ hφ_cont.continuousOn
  have hq_in : q ∈ range φ := ⟨0, by simp [φ, h0q]⟩
  have h0_in : (0 : ℚ) ∈ range φ := ⟨2, by simp [φ, hfix2]⟩
  have hq_eq : q = 0 :=
    (TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := ℚ) (range φ)
      (subset_univ _) hconn) hq_in h0_in
  exact (Rat.cast_pos.1 hq0).ne' (by simp [hq_eq])

end RealRat

/-! ### `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` -/

namespace CofinitePair

/-- The disjoint sum of two copies of the cofinite topology on `ℕ`. -/
abbrev Sp : Type := CofiniteTopology ℕ ⊕ CofiniteTopology ℕ

instance : PreconnectedSpace (CofiniteTopology ℕ) :=
  (CofiniteTopology.connectedSpace (X := ℕ)).toPreconnectedSpace

instance : Nontrivial (CofiniteTopology ℕ) := (CofiniteTopology.of (X := ℕ)).symm.nontrivial

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is bihomogeneous. -/
theorem bihomogeneous : BihomogeneousSpace Sp :=
  have : StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := cofiniteNat_stronglyTwoHomogeneous
  have : BihomogeneousSpace (CofiniteTopology ℕ) := stronglyTwoHomogeneous_bihomogeneous
  bihomogeneous_sum_self

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is not strongly 2-homogeneous. -/
theorem not_s2h : ¬StronglyTwoHomogeneousSpace Sp := not_s2h_sum_of_connected_nontrivial

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := not_t2Space_sum_left CofiniteTopology.not_t2Space

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` does not admit a topological group structure. -/
theorem not_admitsGroup : ¬AdmitsTopologicalGroupStructure Sp := fun _ ↦
  not_t2 t0_admitsGroup_t2

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `CofiniteTopology ℕ ⊕ CofiniteTopology ℕ` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp :=
  not_metrizableSpace_sum_left CofiniteTopology.not_t2Space

end CofinitePair

/-! ### One-point cofinite extension of `RigidDendrite` -/

namespace CofiniteExt

/-- One-point cofinite extension `Option RigidDendrite`: open sets restrict to open sets on
`RigidDendrite`, and any open set containing `none` misses only finitely many points. -/
structure Sp where
  /-- Underlying element of `Option RigidDendrite`. -/
  val : Option RigidDendrite

/-- Inclusion of `RigidDendrite` into its one-point cofinite extension. -/
def emb : RigidDendrite → Sp := fun d ↦ ⟨some d⟩

private theorem emb_injective : Injective emb :=
  fun _ _ h ↦ Option.some_injective _ (congrArg Sp.val h)

instance : TopologicalSpace Sp where
  IsOpen U := IsOpen (emb ⁻¹' U) ∧ (Sp.mk none ∈ U → (emb ⁻¹' U)ᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    have heq : (emb ⁻¹' (U ∩ V))ᶜ = (emb ⁻¹' U)ᶜ ∪ (emb ⁻¹' V)ᶜ := by
      ext d; simp
    rw [heq]
    exact (hU.2 h.1).union (hV.2 h.2)
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUF ↦ (hF U hUF).1
    · rintro ⟨U, hUF, hU⟩
      exact ((hF U hUF).2 hU).subset
        (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hUF)))

private theorem isOpen_sp_iff {U : Set Sp} :
    IsOpen U ↔ IsOpen (emb ⁻¹' U) ∧ (Sp.mk none ∈ U → (emb ⁻¹' U)ᶜ.Finite) := Iff.rfl

private theorem isOpenEmbedding_emb : IsOpenEmbedding emb where
  eq_induced := by
    ext U
    constructor
    · intro hU
      refine ⟨emb '' U, ?_, preimage_image_eq _ emb_injective⟩
      rw [isOpen_sp_iff]
      refine ⟨by rwa [preimage_image_eq _ emb_injective], fun h ↦ ?_⟩
      rcases h with ⟨d, _, hd⟩
      exact absurd (congrArg Sp.val hd) (by simp [emb])
    · rintro ⟨V, hV, rfl⟩
      exact (isOpen_sp_iff.1 hV).1
  injective := emb_injective
  isOpen_range := by
    rw [isOpen_sp_iff]
    refine ⟨?_, fun h ↦ ?_⟩
    · have : emb ⁻¹' range emb = univ := by ext d; simp
      rw [this]; exact isOpen_univ
    · rcases h with ⟨d, hd⟩
      exact absurd (congrArg Sp.val hd) (by simp [emb])

/-- `CofiniteExt.Sp` is `T₁`. -/
instance instT1Space : T1Space Sp where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_sp_iff]
    cases x with
    | mk o =>
      cases o with
      | none =>
        refine ⟨?_, fun h ↦ (h rfl).elim⟩
        have : emb ⁻¹' ({Sp.mk none}ᶜ : Set Sp) = univ := by
          ext d; simp [emb]
        exact this ▸ isOpen_univ
      | some d =>
        have hpre : emb ⁻¹' ({Sp.mk (some d)}ᶜ : Set Sp) = {d}ᶜ := by
          ext y; simp [emb]
        refine ⟨hpre ▸ isClosed_singleton.isOpen_compl, fun _ ↦ ?_⟩
        rw [hpre, compl_compl]
        exact finite_singleton d

/-- Every nonempty open set in `RigidDendrite` is infinite (connected nontrivial `T₁` space). -/
private theorem rigidDendrite_infinite_of_isOpen {U : Set RigidDendrite} (hUo : IsOpen U)
    (hUne : U.Nonempty) : U.Infinite := by
  intro hfin
  obtain ⟨x, hx⟩ := hUne
  have hcl : IsClosed U := hfin.isClosed
  have hclop : IsClopen U := ⟨hcl, hUo⟩
  have : PreconnectedSpace RigidDendrite := RigidDendrite.connectedSpace.toPreconnectedSpace
  rcases isClopen_iff.1 hclop with he | hu
  · exact Set.notMem_empty x (he ▸ hx)
  · have hfinAll : Finite RigidDendrite := Set.finite_univ_iff.1 (hu ▸ hfin)
    have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
    obtain ⟨a, b, hab⟩ := exists_pair_ne RigidDendrite
    have : DiscreteTopology RigidDendrite := Finite.instDiscreteTopology
    have : IsClopen ({a} : Set RigidDendrite) := isClopen_discrete {a}
    rcases isClopen_iff.1 this with he' | hu'
    · exact Set.notMem_empty a (he' ▸ mem_singleton a)
    · exact hab.symm (mem_singleton_iff.1 (hu' ▸ mem_univ b))

/-- `none` cannot be separated from any `emb d` by disjoint open sets. -/
private theorem not_separated_none (d : RigidDendrite) (U V : Set Sp) (hUo : IsOpen U)
    (hVo : IsOpen V) (hnone : Sp.mk none ∈ U) (hd : emb d ∈ V) : (U ∩ V).Nonempty := by
  have hinf : (emb ⁻¹' V).Infinite :=
    rigidDendrite_infinite_of_isOpen (isOpen_sp_iff.1 hVo).1 ⟨d, hd⟩
  have hfin : (emb ⁻¹' U)ᶜ.Finite := (isOpen_sp_iff.1 hUo).2 hnone
  obtain ⟨y, hyV, hyU⟩ := (hinf.sdiff hfin).nonempty
  refine ⟨emb y, ?_, hyV⟩
  by_contra hnot
  exact hyU hnot

/-- `CofiniteExt.Sp` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := by
  intro _
  obtain ⟨U, V, hUo, hVo, h1, h2, hdisj⟩ :=
    t2_separation (show Sp.mk none ≠ emb RigidDendrite.root from fun h ↦ by
      exact absurd (congrArg Sp.val h) (by simp [emb]))
  obtain ⟨z, hzU, hzV⟩ := not_separated_none RigidDendrite.root U V hUo hVo h1 h2
  exact Set.disjoint_left.1 hdisj hzU hzV

/-- `CofiniteExt.Sp` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp := fun _ ↦ not_t2 inferInstance

/-- `CofiniteExt.Sp` is rigid: every homeomorphism fixes `none` (the unique point inseparable
from every other point) and restricts to the identity on `RigidDendrite`. -/
theorem rigid : RigidSpace Sp := by
  refine ⟨fun h ↦ ?_⟩
  have hnone : h (Sp.mk none) = Sp.mk none := by
    by_contra hne
    rcases h_eq : h (Sp.mk none) with ⟨o⟩
    cases o with
    | none => exact hne h_eq
    | some d =>
      have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
      obtain ⟨d', hd'⟩ := exists_ne d
      obtain ⟨U, V, hUo, hVo, hdU, hd'V, hdisj⟩ := t2_separation hd'.symm
      have hU' : IsOpen (emb '' U) := isOpenEmbedding_emb.isOpenMap U hUo
      have hV' : IsOpen (emb '' V) := isOpenEmbedding_emb.isOpenMap V hVo
      have hmem1 : Sp.mk none ∈ h ⁻¹' (emb '' U) := by
        rw [mem_preimage, h_eq]; exact ⟨d, hdU, rfl⟩
      have hne_pre : h.symm (emb d') ≠ Sp.mk none := fun heq ↦ by
        have h1 : emb d' = h (Sp.mk none) := by rw [← heq, h.apply_symm_apply]
        rw [h_eq] at h1
        exact hd' (emb_injective h1)
      rcases hpre_eq : h.symm (emb d') with ⟨o'⟩
      cases o' with
      | none => exact hne_pre hpre_eq
      | some d₂ =>
        have hmem2 : emb d₂ ∈ h ⁻¹' (emb '' V) := by
          rw [mem_preimage]
          have : h (emb d₂) = emb d' := by
            have := congrArg h hpre_eq
            simpa [emb] using this.symm
          rw [this]; exact ⟨d', hd'V, rfl⟩
        obtain ⟨z, hzU, hzV⟩ := not_separated_none d₂ (h ⁻¹' (emb '' U)) (h ⁻¹' (emb '' V))
          (hU'.preimage h.continuous) (hV'.preimage h.continuous) hmem1 hmem2
        rcases hzU with ⟨u, hu, hequ⟩
        rcases hzV with ⟨v, hv, heqv⟩
        have : u = v := emb_injective (hequ.trans heqv.symm)
        exact Set.disjoint_left.1 hdisj hu (this ▸ hv)
  have hnone_symm : h.symm (Sp.mk none) = Sp.mk none := h.symm_apply_eq.2 hnone.symm
  have himg : ∀ d : RigidDendrite, ∃ d' : RigidDendrite, h (emb d) = emb d' := fun d ↦ by
    rcases heq : h (emb d) with ⟨o⟩
    cases o with
    | none =>
      have : emb d = Sp.mk none := h.injective (heq.trans hnone.symm)
      exact absurd (congrArg Sp.val this) (by simp [emb])
    | some d' => exact ⟨d', rfl⟩
  have himg_symm : ∀ d : RigidDendrite, ∃ d' : RigidDendrite, h.symm (emb d) = emb d' := fun d ↦ by
    rcases heq : h.symm (emb d) with ⟨o⟩
    cases o with
    | none =>
      have : emb d = Sp.mk none := h.symm.injective (heq.trans hnone_symm.symm)
      exact absurd (congrArg Sp.val this) (by simp [emb])
    | some d' => exact ⟨d', rfl⟩
  choose f hf using himg
  choose g hg using himg_symm
  let k : RigidDendrite ≃ₜ RigidDendrite :=
    { toFun := f
      invFun := g
      left_inv := fun d ↦ emb_injective (by rw [← hg, ← hf, h.symm_apply_apply])
      right_inv := fun d ↦ emb_injective (by rw [← hf, ← hg, h.apply_symm_apply])
      continuous_toFun := isOpenEmbedding_emb.isInducing.continuous_iff.2
        (by convert h.continuous.comp isOpenEmbedding_emb.continuous using 1
            funext d; exact (hf d).symm)
      continuous_invFun := isOpenEmbedding_emb.isInducing.continuous_iff.2
        (by convert h.symm.continuous.comp isOpenEmbedding_emb.continuous using 1
            funext d; exact (hg d).symm) }
  have hk : k = Homeomorph.refl RigidDendrite := RigidDendrite.rigidSpace.out k
  ext ⟨o⟩
  cases o with
  | none => exact hnone
  | some d =>
    have hfd : f d = d := congrArg (fun e : RigidDendrite ≃ₜ RigidDendrite ↦ e d) hk
    exact (hf d).trans (congrArg emb hfd)

/-- `CofiniteExt.Sp` has a finite homeomorphism group. -/
theorem finiteHomeo : FiniteHomeomorphismGroup Sp :=
  have := rigid
  rigid_finiteHomeomorphismGroup

/-- `CofiniteExt.Sp` has a countable homeomorphism group. -/
theorem countableHomeo : CountableHomeomorphismGroup Sp :=
  have := finiteHomeo
  finiteHomeomorphismGroup_countableHomeomorphismGroup

end CofiniteExt

/-! ### `RigidDendrite ⊕ Circle` -/

namespace DendriteCircle

/-- The compact Hausdorff sum `RigidDendrite ⊕ Circle`. -/
abbrev Sp : Type := RigidDendrite ⊕ Circle

instance : Nonempty RigidDendrite := ⟨RigidDendrite.root⟩
instance : PreconnectedSpace RigidDendrite := RigidDendrite.connectedSpace.toPreconnectedSpace
instance : RigidSpace RigidDendrite := RigidDendrite.rigidSpace

/-- Every homeomorphism of `RigidDendrite ⊕ Circle` preserves the `RigidDendrite` summand. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl := by
  refine sum_preserves_inl_of_connected_not_homeomorph ⟨fun e ↦ ?_⟩ h
  have hrig : RigidSpace Circle :=
    (TopologyByExample.Homeomorph.rigidSpace_iff e).1 RigidDendrite.rigidSpace
  have h1 := congrArg (fun k : Circle ≃ₜ Circle ↦ (k 1 : ℂ))
    (hrig.out (Homeomorph.mulLeft (-1 : Circle)))
  norm_num at h1

/-- `RigidDendrite ⊕ Circle` has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Sp := by
  intro _
  have : FinitelyManyOrbitsSpace RigidDendrite := (sum_finitelyManyOrbits_reflects_of_inv hinv).1
  have hfin : Finite RigidDendrite := finitelyManyOrbits_rigid_finite
  have : Infinite RigidDendrite := by
    have hinf : (univ : Set RigidDendrite).Infinite := by
      intro hf
      have hfin' : Finite RigidDendrite := Set.finite_univ_iff.1 hf
      have : DiscreteTopology RigidDendrite := Finite.instDiscreteTopology
      have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
      obtain ⟨a, b, hab⟩ := exists_pair_ne RigidDendrite
      rcases isClopen_iff.1 (isClopen_discrete ({a} : Set RigidDendrite)) with he | hu
      · exact Set.notMem_empty a (he ▸ mem_singleton a)
      · exact hab.symm (mem_singleton_iff.1 (hu ▸ mem_univ b))
    exact Set.infinite_univ_iff.1 hinf
  exact not_finite_iff_infinite.2 this hfin

/-- `RigidDendrite ⊕ Circle` has an uncountable homeomorphism group. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup Sp := by
  intro _
  have : CountableHomeomorphismGroup Circle :=
    (sum_countableHomeo_reflects (X := RigidDendrite) (Y := Circle)).2
  have : HomogeneousSpace Circle :=
    have : StronglyTwoHomogeneousSpace Circle := circle_stronglyTwoHomogeneous
    have : BihomogeneousSpace Circle := stronglyTwoHomogeneous_bihomogeneous
    ⟨fun x y ↦ let ⟨h, hx, _⟩ := BihomogeneousSpace.out x y; ⟨h, hx⟩⟩
  have hfin : Finite Circle := compact_t2_homogeneous_countableHomeo_finite
  have hinf : Infinite Circle := by
    refine Infinite.of_injective (fun n : ℕ ↦ Circle.exp (1 / ((n : ℝ) + 2))) ?_
    intro m n hmn
    obtain ⟨k, hk⟩ := Circle.exp_eq_exp.1 hmn
    have hpi : (3 : ℝ) < Real.pi := Real.pi_gt_three
    have hm_pos : (0 : ℝ) < 1 / ((m : ℝ) + 2) := by positivity
    have hn_pos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    have hm_lt : 1 / ((m : ℝ) + 2) < 1 := by
      rw [div_lt_one (by positivity)]; linarith
    have hn_lt : 1 / ((n : ℝ) + 2) < 1 := by
      rw [div_lt_one (by positivity)]; linarith
    have hk0 : k = 0 := by
      by_contra hne
      have h1 : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hne
      have h2 : |1 / ((m : ℝ) + 2) - 1 / ((n : ℝ) + 2)| = |(k : ℝ)| * (2 * Real.pi) := by
        have hsub : 1 / ((m : ℝ) + 2) - 1 / ((n : ℝ) + 2) = (k : ℝ) * (2 * Real.pi) := by linarith
        rw [hsub, abs_mul, abs_of_pos (show (0 : ℝ) < 2 * Real.pi by linarith)]
      have h3 : |1 / ((m : ℝ) + 2) - 1 / ((n : ℝ) + 2)| < 1 :=
        abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
      nlinarith
    subst hk0
    have heq : (1 : ℝ) / ((m : ℝ) + 2) = 1 / ((n : ℝ) + 2) := by simpa using hk
    have hmn' : (m : ℝ) + 2 = (n : ℝ) + 2 := by
      have hm0 : (m : ℝ) + 2 ≠ 0 := by positivity
      have hn0 : (n : ℝ) + 2 ≠ 0 := by positivity
      field_simp at heq
      linarith
    exact_mod_cast (by linarith : (m : ℝ) = n)
  exact not_finite_iff_infinite.2 hinf hfin

/-- `RigidDendrite ⊕ Circle` does not have a finite homeomorphism group. -/
theorem not_finiteHomeo : ¬FiniteHomeomorphismGroup Sp := fun _ ↦
  not_countableHomeo finiteHomeomorphismGroup_countableHomeomorphismGroup

end DendriteCircle

/-! ### `RealProjectivePlane` and `RealProjectivePlane × ℕ` -/

namespace RP2

open scoped LinearAlgebra.Projectivization

private abbrev E3 : Type := EuclideanSpace ℝ (Fin 3)

/-- `RealProjectivePlane` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty RealProjectivePlane :=
  have : FixedPointProperty RealProjectivePlane :=
    PolishSpaces.realProjectivePlane_fixedPointProperty
  fixedPointProperty_hfpp

/-- Two nonzero vectors representing distinct points of `ℝP²` are linearly independent. -/
private theorem linearIndependent_pair_of_mk_ne {v₁ v₂ : E3}
    (hv₁ : v₁ ≠ 0) (hv₂ : v₂ ≠ 0)
    (hne : Projectivization.mk ℝ v₁ hv₁ ≠ Projectivization.mk ℝ v₂ hv₂) :
    LinearIndependent ℝ ![v₁, v₂] := by
  rw [linearIndependent_fin2]
  refine ⟨hv₂, fun a ha ↦ ?_⟩
  apply hne
  rw [Projectivization.mk_eq_mk_iff]
  have ha' : a • v₂ = v₁ := by simpa using ha
  have ha0 : a ≠ 0 := fun h0 ↦ hv₁ (by simpa [h0] using ha'.symm)
  exact ⟨Units.mk0 a ha0, ha'⟩

/-- Extend two linearly independent vectors in `E3` to a linear automorphism sending them to
another linearly independent pair. -/
private theorem exists_linearEquiv_pair {v₁ v₂ w₁ w₂ : E3}
    (hv : LinearIndependent ℝ ![v₁, v₂]) (hw : LinearIndependent ℝ ![w₁, w₂]) :
    ∃ A : E3 ≃ₗ[ℝ] E3, A v₁ = w₁ ∧ A v₂ = w₂ := by
  have hcard : ∀ (u₁ u₂ : E3), LinearIndependent ℝ ![u₁, u₂] →
      ∃ u₃ : E3, LinearIndependent ℝ ![u₁, u₂, u₃] := by
    intro u₁ u₂ hu
    have hlt : Module.finrank ℝ (Submodule.span ℝ (range ![u₁, u₂])) <
        Module.finrank ℝ E3 := by
      rw [finrank_span_eq_card hu, finrank_euclideanSpace_fin]
      norm_num
    have hne_top : Submodule.span ℝ (range ![u₁, u₂]) ≠ ⊤ := fun htop ↦ by
      rw [htop, finrank_top] at hlt
      exact lt_irrefl _ hlt
    obtain ⟨u₃, hu₃⟩ : ∃ u₃, u₃ ∉ Submodule.span ℝ (range ![u₁, u₂]) := by
      by_contra h
      push Not at h
      exact hne_top (eq_top_iff.2 fun x _ ↦ h x)
    refine ⟨u₃, ?_⟩
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have hc2 : c 2 = 0 := by
      by_contra h2
      have : u₃ ∈ Submodule.span ℝ (range ![u₁, u₂]) := by
        have hsum : c 0 • u₁ + c 1 • u₂ + c 2 • u₃ = 0 := by
          simpa [Fin.sum_univ_three] using hc
        have hu3_eq : u₃ = ((c 2)⁻¹ * -c 0) • u₁ + ((c 2)⁻¹ * -c 1) • u₂ := by
          have h1 : c 2 • u₃ = -(c 0 • u₁ + c 1 • u₂) := eq_neg_of_add_eq_zero_right hsum
          have h2' := congrArg ((c 2)⁻¹ • ·) h1
          simp only [inv_smul_smul₀ h2, smul_add, smul_smul, neg_add, ← neg_smul] at h2'
          exact h2'
        rw [hu3_eq]
        exact Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
      exact hu₃ this
    have hsum2 : c 0 • u₁ + c 1 • u₂ = 0 := by
      simpa [Fin.sum_univ_three, hc2] using hc
    have h01 := (Fintype.linearIndependent_iff.1 hu) ![c 0, c 1]
      (by simpa [Fin.sum_univ_two] using hsum2)
    intro i
    fin_cases i
    · exact h01 0
    · exact h01 1
    · exact hc2
  obtain ⟨v₃, hv₃⟩ := hcard v₁ v₂ hv
  obtain ⟨w₃, hw₃⟩ := hcard w₁ w₂ hw
  let bv : Module.Basis (Fin 3) ℝ E3 :=
    basisOfLinearIndependentOfCardEqFinrank hv₃ (by simp)
  let bw : Module.Basis (Fin 3) ℝ E3 :=
    basisOfLinearIndependentOfCardEqFinrank hw₃ (by simp)
  refine ⟨bv.equiv bw (Equiv.refl (Fin 3)), ?_, ?_⟩
  · have h1 : bv 0 = v₁ := by simp [bv]
    have h2 : bw 0 = w₁ := by simp [bw]
    rw [← h1, bv.equiv_apply, Equiv.refl_apply, h2]
  · have h1 : bv 1 = v₂ := by simp [bv]
    have h2 : bw 1 = w₂ := by simp [bw]
    rw [← h1, bv.equiv_apply, Equiv.refl_apply, h2]

/-- `RealProjectivePlane` is strongly 2-homogeneous via `PGL(3, ℝ)`. -/
theorem stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace RealProjectivePlane := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  induction x₁ using Projectivization.ind with | h v₁ hv₁ =>
  induction x₂ using Projectivization.ind with | h v₂ hv₂ =>
  induction y₁ using Projectivization.ind with | h w₁ hw₁ =>
  induction y₂ using Projectivization.ind with | h w₂ hw₂ =>
  obtain ⟨A, hA1, hA2⟩ := exists_linearEquiv_pair
    (linearIndependent_pair_of_mk_ne hv₁ hv₂ hx)
    (linearIndependent_pair_of_mk_ne hw₁ hw₂ hy)
  let e : E3 ≃L[ℝ] E3 := A.toContinuousLinearEquiv
  refine ⟨projHomeoOfCLE e, ?_, ?_⟩
  · change Projectivization.mk ℝ (A v₁) _ = Projectivization.mk ℝ w₁ hw₁
    simp [hA1]
  · change Projectivization.mk ℝ (A v₂) _ = Projectivization.mk ℝ w₂ hw₂
    simp [hA2]

/-- `RealProjectivePlane` has an uncountable homeomorphism group. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup RealProjectivePlane := by
  intro _
  have : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : StronglyTwoHomogeneousSpace RealProjectivePlane := stronglyTwoHomogeneous
  have : BihomogeneousSpace RealProjectivePlane := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace RealProjectivePlane :=
    ⟨fun x y ↦ let ⟨h, hx, _⟩ := BihomogeneousSpace.out x y; ⟨h, hx⟩⟩
  exact RealProjectivePlane.not_finite compact_t2_homogeneous_countableHomeo_finite

/-- `RealProjectivePlane` has a non-abelian homeomorphism group. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup RealProjectivePlane := by
  intro _
  have : StronglyTwoHomogeneousSpace RealProjectivePlane := stronglyTwoHomogeneous
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : DiscreteTopology RealProjectivePlane := stronglyTwoHomogeneous_abelian_t0_discrete
  have : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  exact RealProjectivePlane.not_finite
    (Set.finite_univ_iff.1 isCompact_univ.finite_of_discrete)

/-- `RealProjectivePlane × ℕ` is metrizable. -/
theorem prodNat_metrizable : MetrizableSpace (RealProjectivePlane × ℕ) :=
  have : MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  inferInstance

/-- `RealProjectivePlane × ℕ` is bihomogeneous. -/
theorem prodNat_bihomogeneous : BihomogeneousSpace (RealProjectivePlane × ℕ) := by
  have : BihomogeneousSpace RealProjectivePlane :=
    PolishSpaces.realProjectivePlane_bihomogeneous
  refine ⟨fun ⟨p₁, n₁⟩ ⟨p₂, n₂⟩ ↦ ?_⟩
  obtain ⟨h, hp1, hp2⟩ := BihomogeneousSpace.out p₁ p₂
  refine ⟨h.prodCongr (discreteHomeomorph (Equiv.swap n₁ n₂)), ?_, ?_⟩
  · ext <;> simp [hp1, discreteHomeomorph]
  · ext <;> simp [hp2, discreteHomeomorph]

/-- `RealProjectivePlane × ℕ` is not compact. -/
theorem prodNat_not_compact : ¬CompactSpace (RealProjectivePlane × ℕ) := by
  intro _
  let v0 : E3 := WithLp.toLp 2 ![1, 0, 0]
  have hv0 : v0 ≠ 0 := fun h ↦ by
    have := congrArg (fun x : E3 ↦ x.ofLp 0) h
    simp [v0] at this
  have : Nonempty RealProjectivePlane := ⟨Projectivization.mk ℝ v0 hv0⟩
  have hc : IsCompact (univ : Set ℕ) := by
    have := isCompact_univ.image
      (continuous_snd : Continuous (Prod.snd : RealProjectivePlane × ℕ → ℕ))
    rwa [image_univ, Prod.range_snd] at this
  have hfin : (univ : Set ℕ).Finite := hc.finite_of_discrete
  exact not_finite_iff_infinite.2 inferInstance (Set.finite_univ_iff.1 hfin)

/-- `RealProjectivePlane × ℕ` does not admit a topological group structure: the connected
component of the identity would be a topological group homeomorphic to `RealProjectivePlane`. -/
theorem prodNat_not_admitsGroup : ¬AdmitsTopologicalGroupStructure (RealProjectivePlane × ℕ) := by
  rintro ⟨hgrp, htg⟩
  let _ : Group (RealProjectivePlane × ℕ) := hgrp
  have _ : IsTopologicalGroup (RealProjectivePlane × ℕ) := htg
  let G := Subgroup.connectedComponentOfOne (RealProjectivePlane × ℕ)
  have _ : PathPreconnectedSpace RealProjectivePlane :=
    RealProjectivePlane.pathPreconnectedSpace
  have hcomp : ∀ x : RealProjectivePlane × ℕ,
      x ∈ G ↔ x.2 = (1 : RealProjectivePlane × ℕ).2 := by
    intro ⟨p, n⟩
    change (p, n) ∈ connectedComponent (1 : RealProjectivePlane × ℕ) ↔ _
    rw [connectedComponent_prod]
    simp [PreconnectedSpace.connectedComponent_eq_univ, connectedComponent_eq_singleton]
  let e : RealProjectivePlane ≃ₜ G :=
    { toFun := fun p ↦ ⟨(p, (1 : RealProjectivePlane × ℕ).2), (hcomp _).2 rfl⟩
      invFun := fun x ↦ x.val.1
      left_inv := fun _ ↦ rfl
      right_inv := fun ⟨⟨p, n⟩, hn⟩ ↦
        Subtype.ext (Prod.ext rfl ((hcomp (p, n)).1 hn).symm)
      continuous_toFun := (continuous_id.prodMk continuous_const).subtype_mk _
      continuous_invFun := continuous_fst.comp continuous_subtypeVal }
  have hadmG : AdmitsTopologicalGroupStructure G := ⟨inferInstance, inferInstance⟩
  have hadmRP2 : AdmitsTopologicalGroupStructure RealProjectivePlane :=
    (TopologyByExample.Homeomorph.admitsTopologicalGroupStructure_iff e).2 hadmG
  exact PolishSpaces.realProjectivePlane_not_admitsTopologicalGroupStructure hadmRP2

end RP2

end TopologyByExample.OpenProblems.Solutions.Sweep30DHomeo
