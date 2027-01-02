/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitCantor
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitCantor
import Mathlib.Topology.Instances.CantorSet

/-!
# Open splitting at a singular cardinal

Splitting all convergent Cantor sequences gives the upper bound with no
regularity requirement. The lower bound can use just sequences of single-bit
changes. Together these two Cantor-space statements give a sufficient
criterion for the exact catalogue assertion about the line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Filter Function Set Topology

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open OpenSplit

/-- Change one coordinate of a binary sequence. -/
def flipAt (x : ℕ → Bool) (n j : ℕ) : Bool :=
  if j = n then !(x j) else x j

/-- All the one-coordinate changes are distinct. -/
theorem flipAt_injective (x : ℕ → Bool) : Injective (flipAt x) := by
  intro i j h
  by_contra hne
  have hi := congrFun h i
  simp [flipAt, hne] at hi

/-- The one-coordinate changes converge to the unmodified point. -/
theorem flipAt_tendsto (x : ℕ → Bool) : Tendsto (flipAt x) atTop (𝓝 x) := by
  refine tendsto_pi_nhds.2 fun j ↦ (tendsto_const_nhds (x := x j)).congr' ?_
  filter_upwards [eventually_gt_atTop j] with n hn
  simp [flipAt, hn.ne]

/-- For every small family of closed sets there is a point whose sequence of
one-coordinate changes eventually stays in each member containing the point. -/
def QuietFlips (κ : Cardinal.{0}) : Prop :=
  ∀ B : Set (Set (ℕ → Bool)), #B < κ → (∀ F ∈ B, IsClosed F) →
    ∃ x, ∀ F ∈ B, x ∈ F → ∀ᶠ n in atTop, flipAt x n ∈ F

private theorem freq_of_range {f : ℕ → ℝ} {V : Set ℝ} (h : (range f ∩ V).Infinite) :
    ∃ᶠ n in atTop, f n ∈ V := by
  apply Nat.frequently_atTop_iff_infinite.2
  apply Infinite.of_image f
  refine h.mono ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, hn, rfl⟩

/-- Quietness for small families gives the lower bound for splitting on the line. -/
theorem QuietFlips.le_family {κ : Cardinal.{0}} (h : QuietFlips κ)
    {B : Set (Set ℝ)} (hb : IsOpenSplittingFamily B) : κ ≤ #B := by
  by_contra! hsmall
  let e : (ℕ → Bool) → ℝ := Subtype.val ∘ cantorSetHomeomorphNatToBool.symm
  have he : Continuous e := continuous_subtypeVal.comp cantorSetHomeomorphNatToBool.symm.continuous
  have hi : Injective e := Subtype.val_injective.comp cantorSetHomeomorphNatToBool.symm.injective
  let K : B → Set (ℕ → Bool) := fun V ↦ (e ⁻¹' V.val)ᶜ
  obtain ⟨x, hx⟩ := h (range K) (mk_range_le.trans_lt hsmall)
    (by
      rintro _ ⟨V, rfl⟩
      exact ((hb.1 _ V.property).preimage he).isClosed_compl)
  let f := e ∘ flipAt x
  obtain ⟨V, hV, hin, hout⟩ := hb.2 (range f) (infinite_range_of_injective
    (hi.comp (flipAt_injective x)))
  by_cases hm : e x ∈ V
  · have hev : ∀ᶠ n in atTop, f n ∈ V :=
      (he.continuousAt.tendsto.comp (flipAt_tendsto x)).eventually
        ((hb.1 _ hV).eventually_mem hm)
    exact (freq_of_range (V := Vᶜ) hout) (hev.mono fun _ hn hh ↦ hh hn)
  exact freq_of_range hin (hx _ ⟨⟨V, hV⟩, rfl⟩ hm)

/-- Regularity of the indexing cardinal is unnecessary for the upper bound. -/
theorem lineFamily {ι : Type} (hs : CantorSplit ι) (hi : ℵ₀ ≤ #ι) :
    ∃ B : Set (Set ℝ), IsOpenSplittingFamily B ∧ #B ≤ #ι := by
  obtain ⟨U, hU, hu⟩ := hs
  obtain ⟨e, he, hc⟩ := OpenSplit.two_maps
  let V : ι × Bool × ℕ → Set ℝ := fun p ↦ interior (e p.2.1 ⁻¹' U p.1 p.2.2)
  refine ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_interior
  · intro A hA
    obtain ⟨b, hb⟩ := hc A hA
    let g := hb.natEmbedding _
    let t (k : ℕ) := (g k).val
    have ht : Injective t := Subtype.val_injective.comp g.injective
    obtain ⟨x, φ, hφ, hx⟩ := CompactSpace.tendsto_subseq (e b ∘ t)
    obtain ⟨i, n, h₁, h₂⟩ := hu _ x ((he b).comp (ht.comp hφ.injective)) hx
    have hinj := ht.comp hφ.injective
    refine ⟨V (i, b, n), ⟨_, rfl⟩, ?_, ?_⟩
    · refine ((Nat.frequently_atTop_iff_infinite.mp h₁).image hinj.injOn).mono ?_
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨(g (φ k)).property.1, mem_interior_iff_mem_nhds.mpr
        ((g (φ k)).property.2.preimage_mem_nhds ((hU i n).mem_nhds hk))⟩
    · refine ((Nat.frequently_atTop_iff_infinite.mp h₂).image hinj.injOn).mono ?_
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨(g (φ k)).property.1,
        fun h ↦ hk (interior_subset (s := e b ⁻¹' U i n) h)⟩
  · rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' le_rfl (mk_le_aleph0.trans hi)).trans_eq (mul_eq_self hi)

/-- The upper family and the quiet flip sequences determine the exact cardinal. -/
theorem splitting_eq {ι : Type} (hi : ℵ₀ ≤ #ι) (hs : CantorSplit ι) (hq : QuietFlips #ι) :
    openSplittingNumber = #ι := by
  obtain ⟨B, hb, hcard⟩ := lineFamily hs hi
  have hn : {κ | ∃ C : Set (Set ℝ), IsOpenSplittingFamily C ∧ #C = κ}.Nonempty :=
    ⟨_, B, hb, rfl⟩
  refine le_antisymm (le_trans (b := #B) ?_ hcard) ?_
  · exact csInf_le' ⟨B, hb, rfl⟩
  obtain ⟨C, hc, he⟩ := csInf_mem hn
  exact (hq.le_family hc).trans_eq he

/-- The exact assertion of TBE-OP-11792 follows from the Cantor-space criteria. -/
theorem of_cantor {ι : Type} (hi : ℵ₀ ≤ #ι) (hcf : (#ι).ord.cof = ℵ₀)
    (hs : CantorSplit ι) (hq : QuietFlips #ι) : OpenSplittingCountableCofinality := by
  unfold OpenSplittingCountableCofinality
  rwa [splitting_eq hi hs hq]

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
