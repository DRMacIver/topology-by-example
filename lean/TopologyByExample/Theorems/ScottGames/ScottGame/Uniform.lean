/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Complex

/-!
# A Hausdorff compactness test for the Scott question

Consider compact sets of countably supported functions into the unit
interval with pointwise convergence. At each positive uniform error,
require every sequence to have a subsequence approximately dominated by
one point of the compact set. If the union of the supports is uncountable
we recover the obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open Cardinal hiding univ
open CorsonCcc

variable {I : Type} {K : Set (I → ℝ)}

/-- Every sequence has an infinite subsequence bounded above by a
single member of K, allowing the indicated uniform error. -/
def ApproxUpper (K : Set (I → ℝ)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ x : ℕ → I → ℝ, (∀ n, x n ∈ K) →
    ∃ y ∈ K, ∃ T : Set ℕ, T.Infinite ∧ ∀ n ∈ T, ∀ i, x n i ≤ y i + ε

/-- Our compacta are concrete Corson representations. -/
structure UnitFamily (K : Set (I → ℝ)) : Prop where
  /-- Compactness in the product topology. -/
  compact : IsCompact K
  /-- All coordinates have values in the unit interval. -/
  unit : ∀ x ∈ K, ∀ i, x i ∈ Icc (0 : ℝ) 1
  /-- Every member is countably supported. -/
  small : ∀ x ∈ K, {i | x i ≠ 0}.Countable

namespace UnitFamily

theorem corson (h : UnitFamily K) : CorsonCompactSpace K :=
  ⟨isCompact_iff_compactSpace.mp h.compact, inferInstance, I, Subtype.val,
    IsEmbedding.subtypeVal, fun x ↦ h.small x x.property⟩

private theorem many (h : UnitFamily K) (hn : ¬{i | ∃ x ∈ K, x i ≠ 0}.Countable) :
    ∃ a : ℝ, 0 < a ∧ ∃ e : OmegaOne → I,
      Function.Injective e ∧ ∀ b, ∃ x ∈ K, a ≤ x (e b) := by
  let P (r : ℚ) := {i | ∃ x ∈ K, (r : ℝ) ≤ x i}
  have : ∃ r : ℚ, 0 < (r : ℝ) ∧ ¬(P r).Countable := by
    by_contra! he
    apply hn
    apply (countable_iUnion fun r : {r : ℚ // 0 < (r : ℝ)} ↦ he _ r.property).mono
    rintro i ⟨x, hx, hi⟩
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn ((h.unit x hx i).1.lt_of_ne hi.symm)
    exact mem_iUnion.mpr ⟨⟨r, hr⟩, x, hx, hr'.le⟩
  obtain ⟨r, hr, hu⟩ := this
  have he : #OmegaOne ≤ #(P r) := by
    rw [show #OmegaOne = ℵ₁ by simp [OmegaOne], aleph_one_le_iff]
    exact lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hu)
  obtain ⟨e⟩ := he
  exact ⟨r, hr, Subtype.val ∘ e, Subtype.val_injective.comp e.injective,
    fun i ↦ (e i).property⟩

/-- Extract the ordinal families from a compact set of functions. -/
theorem failure (h : UnitFamily K) (hu : ApproxUpper K)
    (hn : ¬{i | ∃ x ∈ K, x i ≠ 0}.Countable) : ¬Sobriety := by
  obtain ⟨a, ha, e, hi, he⟩ := h.many hn
  have : Nontrivial (Ioo 0 a) := by
    obtain ⟨v, hv, hv'⟩ := exists_between ha
    obtain ⟨w, hw, hw'⟩ := exists_between hv'
    exact ⟨⟨⟨v, hv, hv'⟩, ⟨w, hv.trans hw, hw'⟩,
      fun he ↦ hw.ne (congrArg Subtype.val he)⟩⟩
  obtain ⟨p⟩ := Order.embedding_from_countable_to_dense ℚ (Ioo 0 a)
  apply failure_iff_families.mpr
  refine ⟨⟨fun s D ↦ ∃ x ∈ K, ∀ i ∈ D, (p s).val ≤ x (e i), ?_, ?_, ?_, ?_, ?_⟩⟩
  · rintro s t D E hst hDE ⟨x, hx, hl⟩
    exact ⟨x, hx, fun i hi ↦ le_trans (p.monotone hst) (hl i (hDE hi))⟩
  · intro s i
    obtain ⟨x, hx, ht⟩ := he i
    exact ⟨x, hx, by simpa using (p s).property.2.le.trans ht⟩
  · intro s ι f E hh
    choose x hx hm using hh
    obtain ⟨z, hz, ht⟩ := h.compact.ultrafilter_le_nhds (f.map x)
      (le_principal_iff.mpr ((Ultrafilter.coe_map x f).symm ▸
        (show K ∈ Filter.map x (f : Filter ι) from
          show ∀ᶠ i in (f : Filter ι), x i ∈ K from Eventually.of_forall hx)))
    rw [Ultrafilter.coe_map] at ht
    refine ⟨z, hz, fun i hi ↦ ?_⟩
    exact ge_of_tendsto (((continuous_apply (e i)).tendsto z).comp (show
      Tendsto x (f : Filter ι) (𝓝 z) from ht)) (hi.mono fun j hj ↦ hm j i hj)
  · intro s t hst E hh S hs
    let b := hs.natEmbedding _
    choose x hx hm using hh
    obtain ⟨z, hz, T, ht, he⟩ := hu _ (sub_pos.mpr
      (show (p s).val < (p t).val from p.strictMono hst))
      (fun n ↦ x (b n)) fun _ ↦ hx _
    refine ⟨(Subtype.val ∘ b) '' T, fun _ ⟨n, _, h⟩ ↦ h ▸ (b n).property,
      ht.image (Subtype.val_injective.comp b.injective).injOn, z, hz, ?_⟩
    intro i hg
    obtain ⟨j, ⟨n, hn, rfl⟩, hj⟩ := mem_iUnion₂.mp hg
    have hle : (p t).val ≤ z (e i) + ((p t).val - (p s).val) :=
      (hm (b n) i hj).trans (he n hn (e i))
    linarith
  · intro s E hh
    choose x hx hm using hh
    obtain ⟨b, hb⟩ := Luzin.later (⋃ i, E i) (countable_iUnion fun i ↦
      ((h.small _ (hx i)).preimage hi).mono (fun j hj ↦
        ((p s).property.1.trans_le (hm i j hj)).ne'))
    exact ⟨b, fun i h ↦ lt_irrefl b (hb b (mem_iUnion.mpr ⟨i, h⟩))⟩

end UnitFamily

end TopologyByExample.ScottGame
