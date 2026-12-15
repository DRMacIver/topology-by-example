/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOneInitialCantor
public import TopologyByExample.Spaces.CountableClosureDeleted

/-!
# An anticompact hereditarily separable space that is not Lindelöf

Fix an injection `code` of the countable ordinals into the Cantor set `ℕ → Bool`. Declare a set
`V` of countable ordinals open when each `y ∈ V` admits an open set `U` of the Cantor set and a
set `C` with countable closure in the Cantor set, with `code y ∈ U \ C`, such that every `z ≤ y`
with `code z ∈ U \ C` lies in `V`.

* The initial segments `Set.Iic a` are countable open sets covering the uncountable space, so the
  space is not Lindelöf.
* `code` is continuous. An infinite compact set therefore has a compact image in the Cantor set,
  which contains an injective convergent sequence together with its limit; every subset of the
  preimage of that countable closed set is closed, so the preimage is an infinite compact discrete
  set, which is absurd. So the space is anticompact.
* Given a set `S` and a basic open set `B` of the Cantor set, either some initial segment
  `S ∩ Set.Iic α` has an image meeting `B` in a set with uncountable closure, and we keep the
  countable set of points of `S ∩ Set.Iic α` with code in `B`; or no initial segment does, and
  then (by separability of the Cantor set and since countable sets of countable ordinals are
  bounded) the points of `S` with code in `B` are countably many, and we keep them all. The
  countably many kept points are dense in `S`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CodedOmegaOneDeleted

/-- The countable ordinals, to carry the topology described in the module docstring. -/
def Space : Type := OmegaOne

/-- The order of the countable ordinals. -/
noncomputable instance : LinearOrder Space := inferInstanceAs (LinearOrder OmegaOne)

/-- There are uncountably many countable ordinals. -/
instance : Uncountable Space := inferInstanceAs (Uncountable OmegaOne)

/-- The initial segments are countable. -/
theorem countable_Iic (a : Space) : (Iic a).Countable := OmegaOne.countable_Iic a

/-- Countable sets of countable ordinals are bounded above. -/
theorem bddAbove_of_countable {s : Set Space} (hs : s.Countable) : BddAbove s :=
  OmegaOne.bddAbove_of_countable hs

/-- A fixed injection into the Cantor set. -/
noncomputable def code : Space → ℕ → Bool := OmegaOneInitialCantor.code

/-- The injection into the Cantor set is injective. -/
theorem code_injective : Function.Injective code := OmegaOneInitialCantor.code_injective

/-- The topology described in the module docstring. -/
instance : TopologicalSpace Space where
  IsOpen V := ∀ y ∈ V, ∃ U C : Set (ℕ → Bool), IsOpen U ∧ (closure C).Countable ∧ code y ∈ U ∧
    code y ∉ C ∧ ∀ z ≤ y, code z ∈ U → code z ∉ C → z ∈ V
  isOpen_univ _ _ := ⟨univ, ∅, isOpen_univ, by simp, mem_univ _, notMem_empty _,
    fun _ _ _ _ ↦ mem_univ _⟩
  isOpen_inter V W hV hW y hy := by
    obtain ⟨U₁, C₁, hU₁, hC₁, hy₁, hyC₁, h₁⟩ := hV y hy.1
    obtain ⟨U₂, C₂, hU₂, hC₂, hy₂, hyC₂, h₂⟩ := hW y hy.2
    refine ⟨U₁ ∩ U₂, C₁ ∪ C₂, hU₁.inter hU₂, by rw [closure_union]; exact hC₁.union hC₂,
      ⟨hy₁, hy₂⟩, fun h ↦ h.elim hyC₁ hyC₂, fun z hzy hz hzC ↦ ⟨?_, ?_⟩⟩
    · exact h₁ z hzy hz.1 fun h ↦ hzC (Or.inl h)
    · exact h₂ z hzy hz.2 fun h ↦ hzC (Or.inr h)
  isOpen_sUnion S hS := by
    rintro y ⟨V, hVS, hyV⟩
    obtain ⟨U, C, hU, hC, hy, hyC, h⟩ := hS V hVS y hyV
    exact ⟨U, C, hU, hC, hy, hyC, fun z hzy hz hzC ↦ ⟨V, hVS, h z hzy hz hzC⟩⟩

/-- The open sets of `Space`. -/
theorem isOpen_iff {V : Set Space} :
    IsOpen V ↔ ∀ y ∈ V, ∃ U C : Set (ℕ → Bool), IsOpen U ∧ (closure C).Countable ∧
      code y ∈ U ∧ code y ∉ C ∧ ∀ z ≤ y, code z ∈ U → code z ∉ C → z ∈ V := by
  rfl

/-- The initial segments are open. -/
theorem isOpen_Iic (a : Space) : IsOpen (Iic a) :=
  isOpen_iff.2 fun y hy ↦ ⟨univ, ∅, isOpen_univ, by simp, mem_univ _, notMem_empty _,
    fun z hzy _ _ ↦ le_trans hzy hy⟩

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro h
  obtain ⟨r, hr, hcover⟩ := (isLindelof_univ (X := Space)).elim_countable_subcover Iic isOpen_Iic
    fun y _ ↦ mem_iUnion.2 ⟨y, mem_Iic.2 le_rfl⟩
  have : (univ : Set Space).Countable :=
    (hr.biUnion fun i _ ↦ countable_Iic i).mono hcover
  exact not_countable (countable_univ_iff.1 this)

/-- The injection into the Cantor set is continuous. -/
theorem continuous_code : Continuous code := by
  refine continuous_def.2 fun O hO ↦ isOpen_iff.2 fun y hy ↦ ?_
  exact ⟨O, ∅, hO, by simp, hy, notMem_empty _, fun z _ hz _ ↦ hz⟩

/-- A set whose image has countable closure in the Cantor set is closed. -/
theorem isClosed_of_countable_closure {A : Set Space}
    (hA : (closure (code '' A)).Countable) : IsClosed A := by
  refine ⟨isOpen_iff.2 fun y hy ↦ ⟨univ, code '' A, isOpen_univ, hA, mem_univ _, ?_, ?_⟩⟩
  · rintro ⟨x, hx, hxy⟩
    exact hy (code_injective hxy ▸ hx)
  · intro z _ _ hz hzA
    exact hz ⟨z, hzA, rfl⟩

/-- The space is anticompact. -/
instance : TopologyByExample.AnticompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have hK' : IsCompact (code '' K) := hK.image continuous_code
  have hinf' : (code '' K).Infinite := Set.Infinite.image code_injective.injOn hinf
  let x : ℕ → ℕ → Bool := fun n ↦ hinf'.natEmbedding _ n
  have hxK : ∀ n, x n ∈ code '' K := fun n ↦ (hinf'.natEmbedding _ n).property
  have hxinj : Function.Injective x :=
    fun m n h ↦ (hinf'.natEmbedding _).injective (Subtype.ext h)
  obtain ⟨a, haK, φ, hφ, hlim⟩ := hK'.tendsto_subseq hxK
  let B : Set (ℕ → Bool) := insert a (range (x ∘ φ))
  have hBcl : IsClosed B := hlim.isCompact_insert_range.isClosed
  have hBcount : B.Countable := (countable_range _).insert a
  have hBinf : B.Infinite :=
    (infinite_range_of_injective (hxinj.comp hφ.injective)).mono (subset_insert _ _)
  have hBK : B ⊆ code '' K := by
    rintro _ (rfl | ⟨n, rfl⟩)
    · exact haK
    · exact hxK (φ n)
  let B' : Set Space := code ⁻¹' B
  have hsub : ∀ A ⊆ B', IsClosed A := by
    intro A hA
    refine isClosed_of_countable_closure (hBcount.mono ?_)
    refine closure_minimal ?_ hBcl
    rintro _ ⟨z, hz, rfl⟩
    exact hA hz
  have hB'K : B' ⊆ K := by
    intro z hz
    obtain ⟨w, hw, hwz⟩ := hBK hz
    exact code_injective hwz ▸ hw
  have hB'compact : IsCompact B' := hK.of_isClosed_subset (hsub B' le_rfl) hB'K
  have hB'disc : IsDiscrete B' := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
      ⟨(B' \ {y})ᶜ, (hsub _ sdiff_subset).isOpen_compl, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, hzB⟩
      by_contra hzy
      exact hz ⟨hzB, hzy⟩
    · rintro rfl
      exact ⟨fun h ↦ h.2 rfl, hy⟩
  have hB'fin : B'.Finite := hB'compact.finite hB'disc
  have : code '' B' = B := image_preimage_eq_of_subset (hBK.trans (image_subset_range _ _))
  exact hBinf (this ▸ hB'fin.image _)

/-- The points of `S` whose code lies in a set `B` form a countable set when no initial segment
of `S` has an image meeting `B` in a set with uncountable closure. -/
theorem countable_of_forall {S : Set Space} {B : Set (ℕ → Bool)}
    (h : ∀ α, (closure (code '' (S ∩ Iic α) ∩ B)).Countable) : (S ∩ code ⁻¹' B).Countable := by
  let W : Set (ℕ → Bool) := code '' S ∩ B
  obtain ⟨E, hEc, hEW, hWE⟩ := exists_countable_dense_subset W
  have hE₀ : (code ⁻¹' E).Countable := hEc.preimage code_injective
  obtain ⟨γ, hγ⟩ := bddAbove_of_countable hE₀
  have hEsub : E ⊆ code '' (S ∩ Iic γ) ∩ B := by
    intro e he
    obtain ⟨⟨s, hs, rfl⟩, heB⟩ := hEW he
    exact ⟨⟨s, ⟨hs, hγ he⟩, rfl⟩, heB⟩
  have hW : W.Countable := (h γ).mono (hWE.trans (closure_mono hEsub))
  have hsub : S ∩ code ⁻¹' B ⊆ code ⁻¹' W := fun z hz ↦ ⟨⟨z, hz.1, rfl⟩, hz.2⟩
  exact (hW.preimage code_injective).mono hsub

/-- The space is hereditarily separable. -/
instance : TopologyByExample.HereditarilySeparableSpace Space := by
  classical
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨𝔅, h𝔅c, -, h𝔅⟩ := exists_countable_basis (ℕ → Bool)
  let T : Set (ℕ → Bool) → Set Space :=
    fun B ↦ {α | ¬ (closure (code '' (S ∩ Iic α) ∩ B)).Countable}
  let DB : Set (ℕ → Bool) → Set Space := fun B ↦
    if h : (T B).Nonempty then S ∩ Iic h.some ∩ code ⁻¹' B else S ∩ code ⁻¹' B
  have hDBc : ∀ B, (DB B).Countable := by
    intro B
    by_cases h : (T B).Nonempty
    · simp only [DB, h, ↓reduceDIte]
      exact (countable_Iic _).mono fun z hz ↦ hz.1.2
    · simp only [DB, h, ↓reduceDIte]
      refine countable_of_forall fun α ↦ ?_
      by_contra hα
      exact h ⟨α, hα⟩
  have hDBS : ∀ B, DB B ⊆ S := by
    intro B
    by_cases h : (T B).Nonempty
    · simp only [DB, h, ↓reduceDIte]
      exact fun z hz ↦ hz.1.1
    · simp only [DB, h, ↓reduceDIte]
      exact fun z hz ↦ hz.1
  let D : Set Space := ⋃ B ∈ 𝔅, DB B
  refine CountableClosureDeleted.Deleted.separableSpace_of_countable (S := S) (D := D)
    (iUnion₂_subset fun B _ ↦ hDBS B) (h𝔅c.biUnion fun B _ ↦ hDBc B) ?_
  rintro V hV ⟨y, hyV, hyS⟩
  obtain ⟨U, C, hU, hC, hyU, hyC, hUC⟩ := isOpen_iff.1 hV y hyV
  obtain ⟨B, hB, hyB, hBU⟩ := h𝔅.exists_subset_of_mem_open hyU hU
  have hmem : ∀ z ∈ DB B, z ∈ D := fun z hz ↦ mem_biUnion hB hz
  by_cases h : (T B).Nonempty
  · have hDB : DB B = S ∩ Iic h.some ∩ code ⁻¹' B := by simp only [DB, h, ↓reduceDIte]
    by_cases hya : y ≤ h.some
    · exact ⟨y, hyV, hmem y (hDB ▸ ⟨⟨hyS, hya⟩, hyB⟩)⟩
    · obtain ⟨d, ⟨⟨hdS, hda⟩, hdB⟩, hdC⟩ : ∃ d, d ∈ S ∩ Iic h.some ∩ code ⁻¹' B ∧ code d ∉ C := by
        by_contra hcon
        push Not at hcon
        refine h.some_mem (hC.mono (closure_mono ?_))
        rintro _ ⟨⟨d, hd, rfl⟩, hdB⟩
        exact hcon d ⟨hd, hdB⟩
      have hdy : d ≤ y := le_trans hda (le_of_lt (not_le.1 hya))
      exact ⟨d, hUC d hdy (hBU hdB) hdC, hmem d (hDB ▸ ⟨⟨hdS, hda⟩, hdB⟩)⟩
  · have hDB : DB B = S ∩ code ⁻¹' B := by simp only [DB, h, ↓reduceDIte]
    exact ⟨y, hyV, hmem y (hDB ▸ ⟨hyS, hyB⟩)⟩

end TopologyByExample.CodedOmegaOneDeleted
