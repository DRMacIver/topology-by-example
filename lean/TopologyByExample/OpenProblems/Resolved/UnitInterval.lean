/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.SwingleMillerMainClosures
import Mathlib.Analysis.SpecialFunctions.Sigmoid

/-!
# Metacompactness of `C_p(X, [0, 1])` and of `C_p(X)`

A subspace of a metacompact space is metacompact if it is a countable union of sets closed in the
whole space. For compact `X`, composition with a homeomorphism of the line onto the open unit
interval embeds `C_p(X)` in `C_p(X, [0, 1])` as the union of the closed sets of functions with
values in `[1 / (n + 2), 1 - 1 / (n + 2)]`. So `C_p(X)` is metacompact if `C_p(X, [0, 1])` is.

This fails for general Tychonoff spaces. If `X` is discrete of the cardinality of the continuum,
then `C_p(X, [0, 1])` is compact, while `C_p(X)` contains the corresponding power of
the discrete space of natural numbers as a closed subspace, which is not even countably
metacompact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpUnitInterval

/-- Countable unions of closed subsets inherit metacompactness. -/
theorem metacompactSpace_of_sigma_closed {Z M : Type*} [TopologicalSpace Z] [TopologicalSpace M]
    [MetacompactSpace M] {e : Z → M} (he : IsInducing e) {F : ℕ → Set M}
    (hF : ∀ n, IsClosed (F n)) (hFe : ∀ n, F n ⊆ range e)
    (hcov : ∀ z, ∃ n, e z ∈ F n) : MetacompactSpace Z := by
  refine ⟨fun 𝒰 h𝒰 h𝒰c ↦ ?_⟩
  choose! T hT hTU using fun U (hU : U ∈ 𝒰) ↦ he.isOpen_iff.1 (h𝒰 U hU)
  have h (n : ℕ) := MetacompactSpace.pointFinite_refinement (insert (F n)ᶜ (T '' 𝒰))
    (by
      rintro _ (rfl | ⟨U, hU, rfl⟩)
      · exact (hF n).isOpen_compl
      · exact hT U hU)
    (eq_univ_of_forall fun x ↦ by
      by_cases hx : x ∈ F n
      · obtain ⟨z, rfl⟩ := hFe n hx
        obtain ⟨U, hU, hz⟩ := h𝒰c.symm ▸ mem_univ z
        refine ⟨T U, mem_insert_of_mem _ (mem_image_of_mem T hU), ?_⟩
        rw [← hTU U hU] at hz
        exact hz
      · exact ⟨_, mem_insert _ _, hx⟩)
  choose V hV hVc hVf hVr using h
  let L : ℕ → Set M := fun n ↦ ⋃ k ∈ Finset.range n, F k
  have hL : ∀ n, IsClosed (L n) := fun n ↦ isClosed_biUnion_finset fun k _ ↦ hF k
  let W : ℕ → Set (Set Z) := fun n ↦
    (fun v ↦ e ⁻¹' (v \ L n)) '' {v ∈ V n | (v ∩ F n).Nonempty}
  refine ⟨⋃ n, W n, ?_, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_, ?_⟩
  · intro w hw
    obtain ⟨n, v, hv, rfl⟩ := mem_iUnion.1 hw
    exact ((hV n v hv.1).sdiff (hL n)).preimage he.continuous
  · classical
    obtain ⟨v, hv, hz⟩ := (hVc (Nat.find (hcov z))).symm ▸ mem_univ (e z)
    refine ⟨_, mem_iUnion.2 ⟨Nat.find (hcov z), v,
      ⟨hv, e z, hz, Nat.find_spec (hcov z)⟩, rfl⟩, hz, fun h ↦ ?_⟩
    obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.1 h
    exact Nat.find_min (hcov z) (Finset.mem_range.1 hk) hzk
  · obtain ⟨m, hm⟩ := hcov z
    have hfin : (⋃ n ∈ Finset.range (m + 1), (fun v ↦ e ⁻¹' (v \ L n)) ''
        {v ∈ V n | e z ∈ v}).Finite := by
      refine Set.Finite.biUnion (Finset.finite_toSet _) fun n _ ↦ Set.Finite.image _ ?_
      refine ((hVf n (e z)).image Subtype.val).subset ?_
      rintro v ⟨hv, hz⟩
      exact ⟨⟨v, hv⟩, hz, rfl⟩
    refine Set.Finite.of_finite_image (f := Subtype.val) (hfin.subset ?_)
      Subtype.val_injective.injOn
    rintro _ ⟨⟨w, hw⟩, hz, rfl⟩
    obtain ⟨n, v, hv, rfl⟩ := mem_iUnion.1 hw
    refine mem_iUnion₂.2 ⟨n, ?_, v, ⟨hv.1, hz.1⟩, rfl⟩
    by_contra hn
    refine hz.2 (mem_iUnion₂.2 ⟨m, ?_, hm⟩)
    simp only [Finset.mem_range] at hn ⊢
    omega
  · intro w hw
    obtain ⟨n, v, ⟨hv, x, hxv, hxF⟩, rfl⟩ := mem_iUnion.1 hw
    obtain ⟨u, rfl | ⟨U, hU, rfl⟩, hvu⟩ := hVr n v hv
    · exact (hvu hxv hxF).elim
    · refine ⟨U, hU, fun z hz ↦ ?_⟩
      rw [← hTU U hU]
      exact hvu hz.1

/-! ### Compact spaces -/

section Compact

variable {X : Type} [TopologicalSpace X]

/-- The homeomorphism of the line onto the open unit interval, as a map to the closed one. -/
private noncomputable def squash (t : ℝ) : Icc (0 : ℝ) 1 :=
  ⟨Real.sigmoid t, Real.sigmoid_nonneg t, Real.sigmoid_le_one t⟩

private theorem isEmbedding_squash : IsEmbedding squash := by
  refine .of_comp (continuous_sigmoid.subtype_mk _) continuous_subtypeVal ?_
  exact Real.sigmoid_strictMono.isEmbedding_of_ordConnected
    (by rw [Real.range_sigmoid]; exact ordConnected_Ioo)

private noncomputable def squashCp (f : CpSpace X) : {f : X → Icc (0 : ℝ) 1 // Continuous f} :=
  ⟨squash ∘ f.val, isEmbedding_squash.continuous.comp f.property⟩

private theorem isInducing_squashCp : IsInducing (squashCp (X := X)) := by
  have hpi : IsInducing fun (f : X → ℝ) (x : X) ↦ squash (f x) :=
    IsInducing.piMap fun _ ↦ isEmbedding_squash.isInducing
  exact .of_comp (Continuous.subtype_mk (hpi.continuous.comp continuous_subtypeVal) _)
    continuous_subtypeVal (hpi.comp ⟨rfl⟩)

private def level (n : ℕ) : Set {f : X → Icc (0 : ℝ) 1 // Continuous f} :=
  {f | ∀ x, (1 : ℝ) / (n + 2) ≤ f.val x ∧ ((f.val x : ℝ)) ≤ 1 - 1 / (n + 2)}

private theorem isClosed_level (n : ℕ) : IsClosed (level (X := X) n) := by
  rw [level, ofPred_forall]
  refine isClosed_iInter fun x ↦ ?_
  have h : Continuous fun f : {f : X → Icc (0 : ℝ) 1 // Continuous f} ↦ ((f.val x : ℝ)) :=
    continuous_subtypeVal.comp ((continuous_apply x).comp continuous_subtypeVal)
  exact (isClosed_le continuous_const h).inter (isClosed_le h continuous_const)

private theorem level_subset (n : ℕ) : level (X := X) n ⊆ range squashCp := by
  intro f hf
  have h (x : X) : ∃ t, squash t = f.val x := by
    have hpos : (0 : ℝ) < 1 / (n + 2) := by positivity
    have hx : (f.val x : ℝ) ∈ range Real.sigmoid := by
      rw [Real.range_sigmoid]
      exact ⟨hpos.trans_le (hf x).1, (hf x).2.trans_lt (by linarith)⟩
    obtain ⟨t, ht⟩ := hx
    exact ⟨t, Subtype.ext ht⟩
  choose g hg using h
  have hgc : Continuous g := by
    rw [isEmbedding_squash.isInducing.continuous_iff]
    exact f.property.congr fun x ↦ (hg x).symm
  exact ⟨⟨g, hgc⟩, Subtype.ext (funext hg)⟩

private theorem exists_level [CompactSpace X] (f : CpSpace X) : ∃ n, squashCp f ∈ level n := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨0, fun x ↦ (hX.false x).elim⟩
  have hs : Continuous fun x ↦ Real.sigmoid (f.val x) :=
    continuous_sigmoid.comp f.property
  obtain ⟨a, -, ha⟩ := isCompact_univ.exists_isMinOn univ_nonempty hs.continuousOn
  obtain ⟨b, -, hb⟩ := isCompact_univ.exists_isMaxOn univ_nonempty hs.continuousOn
  have h1 := Real.sigmoid_pos (f.val a)
  have h2 := Real.sigmoid_lt_one (f.val b)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min h1 (sub_pos.2 h2))
  have h3 : (1 : ℝ) / (n + 2) ≤ 1 / (n + 1) := by gcongr; norm_num
  have h4 := hn.trans_le (min_le_left _ _)
  have h5 := hn.trans_le (min_le_right _ _)
  refine ⟨n, fun x ↦ ⟨?_, ?_⟩⟩
  · exact (h3.trans h4.le).trans (ha (mem_univ x))
  · have h6 : Real.sigmoid (f.val x) ≤ Real.sigmoid (f.val b) := hb (mem_univ x)
    change Real.sigmoid (f.val x) ≤ _
    linarith

/-- **TBE-OP-4384**: for compact `X`, metacompactness of `C_p(X, [0, 1])` implies that of
`C_p(X)`. -/
theorem op4384 : CpTheoryAndFunctionSpaces.CpUnitIntervalMetacompactImpliesCpMetacompact :=
  fun _ _ _ _ _ _ ↦ metacompactSpace_of_sigma_closed isInducing_squashCp isClosed_level
    level_subset exists_level

end Compact

/-! ### A discrete space -/

/-- A discrete space of the cardinality of the continuum. -/
private def D : Type := unitInterval

private instance : TopologicalSpace D := ⊥

private instance : DiscreteTopology D := ⟨rfl⟩

private def constrained : (unitInterval → ℕ) → CpSpace D := fun f ↦
  ⟨fun x ↦ (f x : ℝ), continuous_of_discreteTopology⟩

private theorem isClosedEmbedding_constrained : IsClosedEmbedding constrained := by
  have hpi : IsClosedEmbedding fun (f : unitInterval → ℕ) (x : unitInterval) ↦ ((f x : ℕ) : ℝ) :=
    IsClosedEmbedding.piMap fun _ ↦ Nat.isClosedEmbedding_coe_real
  exact .of_comp ⟨⟨rfl⟩, Subtype.val_injective⟩ hpi

private theorem compactSpace_unit : CompactSpace {f : D → Icc (0 : ℝ) 1 // Continuous f} := by
  have : IsClosed {f : D → Icc (0 : ℝ) 1 | Continuous f} := by
    have h : {f : D → Icc (0 : ℝ) 1 | Continuous f} = univ :=
      eq_univ_of_forall fun f ↦ by
        change Continuous f
        exact continuous_of_discreteTopology
    rw [h]
    exact isClosed_univ
  exact isCompact_iff_compactSpace.1 this.isCompact

/-- **TBE-OP-2729**, negative answer. -/
theorem op2729 : ¬ Opit2Ch38To55.TkachukCpUnitIntervalMetacompactGeneralImpliesCp := fun h ↦ by
  have := compactSpace_unit
  have hm : MetacompactSpace (CpSpace D) := h D inferInstance inferInstance
  have hn : MetacompactSpace (unitInterval → ℕ) :=
    metacompactSpace_of_sigma_closed isClosedEmbedding_constrained.isInducing
      (F := fun _ ↦ range constrained) (fun _ ↦ isClosedEmbedding_constrained.isClosed_range)
      (fun _ ↦ Subset.rfl) fun z ↦ ⟨0, z, rfl⟩
  exact NaturalsPowerMetacompact.not_countablyMetacompactContinuum inferInstance

end TopologyByExample.OpenProblems.Resolved.CpUnitInterval

end
