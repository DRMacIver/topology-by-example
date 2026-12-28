/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A right-ray refinement of a set of reals

Number the points of a set of reals by the countable ordinals, put one condensation
point at the top of the resulting order and declare final segments open. At that point
tightness is uncountable, since the ordinal indices of any countable set are bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.CodedRightRay

/-- The countable ordinals, with the topology defined below. -/
structure Space where
  /-- The original ordinal label. -/
  idx : OmegaOne

/-- The ordinal labels distinguish points. -/
theorem idx_injective : Function.Injective Space.idx :=
  fun ⟨_⟩ ⟨_⟩ h ↦ congrArg Space.mk h

/-- The underlying space has cardinality ℵ₁. -/
theorem cardinality : #Space = aleph 1 :=
  (mk_congr (show Space ≃ OmegaOne from ⟨Space.idx, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩)).trans
    OrdinalCardinalities.omegaOne

instance : Uncountable Space :=
  aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_eq cardinality.symm)

/-- Assign distinct real codes to the points. -/
def code : Space ↪ ℝ :=
  Classical.choice (show #Space ≤ #ℝ by
    rw [cardinality, mk_real]
    exact aleph_one_le_continuum)

/-- Every ordinary neighbourhood of the code contains uncountably many codes from A. -/
def Condensation (A : Set Space) (x : Space) : Prop :=
  ∀ V : Set ℝ, IsOpen V → code x ∈ V → ¬(A ∩ code ⁻¹' V).Countable

/-- All but countably many points of a set are condensation points for its codes. -/
theorem countable_exceptions (A : Set Space) : {x ∈ A | ¬Condensation A x}.Countable := by
  let B := {V ∈ countableBasis ℝ | (A ∩ code ⁻¹' V).Countable}
  have hc : B.Countable := (countable_countableBasis ℝ).mono fun _ h ↦ h.1
  refine (hc.biUnion fun _ h ↦ h.2).mono ?_
  rintro x ⟨hx, hn⟩
  by_contra hout
  refine hn fun V hv hx' hs ↦ hout ?_
  obtain ⟨U, hu, hxu, hsub⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx' hv
  exact mem_biUnion (show U ∈ B from ⟨hu, hs.mono (inter_subset_inter_right _
    (preimage_mono hsub))⟩) ⟨hx, hxu⟩

/-- The real codes have at least one condensation point among them. -/
theorem exists_tip : ∃ x : Space, Condensation univ x := by
  by_contra! h
  apply not_countable_univ (α := Space)
  refine (countable_exceptions (univ : Set Space)).mono ?_
  intro x hx
  exact ⟨hx, h x⟩

/-- The point placed at the top of the order. -/
def tip : Space := exists_tip.choose

/-- A tail includes the distinguished point independently of its ordinal index. -/
def tail (a : OmegaOne) : Set Space := {x | x = tip ∨ a ≤ x.idx}

/-- Tails shrink as the threshold increases. -/
theorem tail_anti : Antitone tail := by
  intro a b h x hx
  exact Or.imp_right (h.trans ·) hx

/-- The complement of each tail is countable. -/
theorem countable_compl_tail (a : OmegaOne) : (tail a)ᶜ.Countable :=
  ((OmegaOne.countable_Iic a).preimage idx_injective).mono fun _ hx ↦
    le_of_not_ge fun h ↦ hx (.inr h)

/-- Real neighbourhoods cut down by ordinal tails form a basis. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ (a : OmegaOne) (V : Set ℝ), IsOpen V ∧ code x ∈ V ∧
    x ∈ tail a ∧ tail a ∩ code ⁻¹' V ⊆ U
  isOpen_univ := fun x _ ↦ ⟨x.idx, univ, isOpen_univ, trivial, .inr le_rfl, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨a, A, ha, hx', hxa, hA⟩ := hu x hx.1
    obtain ⟨b, B, hb, hx'', hxb, hB⟩ := hv x hx.2
    refine ⟨max a b, A ∩ B, ha.inter hb, ⟨hx', hx''⟩, ?_, fun y hy ↦
      ⟨hA ⟨tail_anti (le_max_left _ _) hy.1, hy.2.1⟩,
       hB ⟨tail_anti (le_max_right _ _) hy.1, hy.2.2⟩⟩⟩
    rcases hxa with h | h
    · exact .inl h
    rcases hxb with h' | h'
    · exact .inl h'
    exact .inr (max_le h h')
  isOpen_sUnion F hf x hx := by
    obtain ⟨U, hu, hxu⟩ := hx
    obtain ⟨a, V, hv, hx', hxa, hs⟩ := hf U hu x hxu
    exact ⟨a, V, hv, hx', hxa, hs.trans (subset_sUnion_of_mem hu)⟩

/-- The tails are open. -/
theorem open_tail (a : OmegaOne) : IsOpen (tail a) :=
  fun _ hx ↦ ⟨a, univ, isOpen_univ, trivial, hx, inter_subset_left⟩

/-- The map recording the real code is continuous. -/
theorem continuous_code : Continuous code :=
  continuous_def.mpr fun U hu x hx ↦ ⟨x.idx, U, hu, hx, .inr le_rfl, inter_subset_right⟩

/-- Pulling back the real topology gives a coarser metric topology. -/
theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨induced code inferInstance, continuous_iff_le_induced.mp continuous_code, ?_⟩
  let : TopologicalSpace Space := induced code inferInstance
  exact (show IsEmbedding code from ⟨⟨rfl⟩, code.injective⟩).metrizableSpace

private theorem large {S : Set Space} (hS : S ∈ 𝓝 tip) : ¬S.Countable := by
  obtain ⟨U, hu, ho, htip⟩ := mem_nhds_iff.mp hS
  obtain ⟨a, V, hv, hx, -, hsub⟩ := ho tip htip
  intro hc
  refine exists_tip.choose_spec V hv hx ((hc.union (countable_compl_tail a)).mono ?_)
  intro y hy
  by_cases h : y ∈ tail a
  · exact .inl (hu (hsub ⟨h, hy.2⟩))
  exact .inr h

/-- Countable subsets avoiding the top point do not accumulate there. -/
theorem not_countablyTight : ¬CountablyTightSpace Space := by
  intro ht
  have hc : tip ∈ closure ({tip}ᶜ : Set Space) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    by_contra hn
    exact large (ho.mem_nhds hu) ((countable_singleton tip).mono fun x hx ↦
      by_contra fun h ↦ hn ⟨x, hx, h⟩)
  obtain ⟨C, hsub, hcount, hc'⟩ := ht.out _ _ hc
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hcount.image Space.idx)
  obtain ⟨a, ha⟩ := exists_gt b
  obtain ⟨x, hx, hxC⟩ := mem_closure_iff.mp hc' _ (open_tail a) (.inl rfl)
  exact hx.elim (hsub hxC) (not_le_of_gt ha ∘ fun h ↦ h.trans (hb (mem_image_of_mem _ hxC)))

/-- A separable subspace has bounded labels away from the top point. -/
theorem not_locallySeparable : ¬LocallySeparableSpace Space := by
  intro hl
  obtain ⟨S, hS, hs⟩ := hl.out tip
  obtain ⟨D, hd, hD⟩ := exists_countable_dense S
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hd.image fun x ↦ x.val.idx)
  obtain ⟨a, ha⟩ := exists_gt b
  refine large hS (((countable_singleton tip).union (countable_compl_tail a)).mono ?_)
  intro x hx
  by_cases ht : x ∈ tail a
  · left
    by_contra h
    have ho := (open_tail a).inter
      ((isClosed_singleton (x := code tip)).isOpen_compl.preimage continuous_code)
    obtain ⟨y, ⟨hy, hy'⟩, hyd⟩ :=
      hD.inter_open_nonempty _ (ho.preimage continuous_subtypeVal)
        ⟨⟨x, hx⟩, ht, fun he ↦ h (code.injective he)⟩
    rcases hy with hy | hy
    · exact hy' (congrArg code hy)
    exact ha.not_ge (hy.trans (hb (mem_image_of_mem _ hyd)))
  exact .inr ht

end TopologyByExample.CodedRightRay
