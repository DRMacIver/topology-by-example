/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.OpcRationals

/-!
# Oscillating columns over Ostaszewski's compactification

Each column is locally constant except at its own distinguished point.
Every noncompact closed subset of Ostaszewski's space contains a tail,
on which some column takes every value in the compactified rationals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.OstaszewskiEvaluation

open OrdinalCombinatorics Ostaszewski Conj3ScatteredNormalZD

/-- Column indices. -/
abbrev I := OrdinalCombinatorics.OmegaOne

/-- The labels. -/
abbrev V := OnePoint ℚ

variable (d : Diamond)

/-- The projection space before adding the point at infinity. -/
abbrev O := OstaszewskiSpace d

/-- The compact base for the columns. -/
abbrev K := OstaszewskiCompact d

/-- Points strictly below a given level in the ordinal construction. -/
abbrev early (a : I) :=
  CHScattered.belowOf (unitStageData (chosenDiamondData d)) a

/-- The part of Ostaszewski's space from level a onwards. -/
def tail (a : I) : Set (O d) := ((ostaszewskiHomeomorph d) ⁻¹' early d a)ᶜ

/-- Every noncompact closed subset contains a tail. -/
theorem large {F : Set (O d)} (hc : IsClosed F) (hn : ¬ IsCompact F) :
    ∃ a, tail d a ⊆ F := by
  let e := ostaszewskiHomeomorph d
  have hf := e.isClosedMap F hc
  rcases countable_or_tail_subset_of_isClosed _ hf with h | ⟨a, ha⟩
  · have hk := (isCompact_of_isClosed_of_countable _ hf h).image e.symm.continuous
    exact (hn (by simpa [e] using hk)).elim
  refine ⟨a, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := ha (show e x ∈ (early d a)ᶜ from hx)
  exact e.injective he ▸ hy

private theorem fresh (a : I) {P : Set (O d)} (hp : P.Countable) :
    ∃ z : O d, z ∉ P ∧ AccPt z (𝓟 (tail d a)) := by
  let e := ostaszewskiHomeomorph d
  obtain ⟨b, hb⟩ := exists_bound_below_of_countable
    ((hp.image e).union (show (early d a).Countable from countable_below a))
  have ho : IsClosed (tail d b) :=
    ((CHScattered.isOpen_belowOf _ _).preimage e.continuous).isClosed_compl
  have hi : (tail d b).Infinite := by
    intro h
    have hc : (univ : Set (O d)).Countable := by
      rw [← union_compl_self (tail d b)]
      refine h.countable.union ?_
      rw [tail, compl_compl]
      exact (show (early d b).Countable from countable_below b).preimage e.injective
    have hm := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
    exact Cardinal.aleph0_lt_aleph_one.not_ge ((cardinal_ostaszewskiSpace d).symm.trans_le hm)
  obtain ⟨z, hz, h⟩ := (ho.isCountablyCompact).exists_accPt_of_infinite Subset.rfl hi
  refine ⟨z, fun hp ↦ hz (hb (Or.inl (mem_image_of_mem e hp))), ?_⟩
  apply accPt_iff_nhds.mpr
  intro U hu
  obtain ⟨y, ⟨hy, h'⟩, hne⟩ := accPt_iff_nhds.mp h U hu
  exact ⟨y, ⟨hy, fun hm ↦ h' (hb (Or.inr hm))⟩, hne⟩

private theorem points : ∃ z : I → O d, Injective z ∧ ∀ a, AccPt (z a) (𝓟 (tail d a)) := by
  let step (a : I) (D : ∀ b, b < a → O d) :=
    (fresh d a (countable_range (fun b : Iio a ↦ D b b.property))).choose
  let z : I → O d := wellFounded_lt.fix step
  have hz (a) : z a ∉ range (fun b : Iio a ↦ z b) ∧ AccPt (z a) (𝓟 (tail d a)) := by
    have he : z a = step a (fun b _ ↦ z b) := wellFounded_lt.fix_eq _ _
    rw [he]
    exact (fresh d a (countable_range (fun b : Iio a ↦ z b))).choose_spec
  refine ⟨z, ?_, fun a ↦ (hz a).2⟩
  intro a b h
  rcases lt_trichotomy a b with hl | he | hg
  · exact ((hz b).1 ⟨⟨a, hl⟩, h⟩).elim
  · exact he
  · exact ((hz a).1 ⟨⟨b, hg⟩, h.symm⟩).elim

/-- First countability away from the compactification point. -/
theorem generated (x : K d) (hx : x ≠ ∞) : (𝓝 x).IsCountablyGenerated := by
  cases x using OnePoint.rec with
  | infty => exact (hx rfl).elim
  | coe =>
    rw [OnePoint.nhds_coe_eq]
    infer_instance

private theorem finite_label {X : Type} [TopologicalSpace X] [T1Space X] [ZeroDimensionalSpace X]
    {z : X} [(𝓝 z).IsCountablyGenerated] {T : Set X} (hz : AccPt z (𝓟 T)) :
    ∃ f : X → V, (∀ x, x ≠ z → ∀ᶠ y in 𝓝 x, f y = f x) ∧
      (∀ U ∈ 𝓝 z, (f '' Uᶜ).Finite) ∧ ∀ v, ∃ x ∈ T, x ≠ z ∧ f x = v := by
  classical
  obtain ⟨B, hb⟩ := (𝓝 z).exists_antitone_basis
  choose U hu hzu hsub using fun n ↦
    (isTopologicalBasis_isClopen (X := X)).mem_nhds_iff.mp (hb.mem n)
  have hU (n) : IsClopen (U n) := hu n
  have hB (W : Set X) (hw : W ∈ 𝓝 z) : ∃ n, U n ⊆ W := by
    obtain ⟨n, -, hm⟩ := hb.toHasBasis.mem_iff.mp hw
    exact ⟨n, (hsub n).trans hm⟩
  have hm (x : X) (hx : x ≠ z) : ∃ n, x ∉ U n := by
    obtain ⟨n, hn⟩ := hB {x}ᶜ (isOpen_compl_singleton.mem_nhds hx.symm)
    exact ⟨n, fun h ↦ hn h rfl⟩
  let m (x : X) := if hx : x ≠ z then Nat.find (hm x hx) else 0
  have out (x) (hx : x ≠ z) : x ∉ U (m x) := by
    simp only [m, dite_eq_left hx]
    exact Nat.find_spec (hm x hx)
  have le {x n} (hn : x ∉ U n) : m x ≤ n := by
    have hx : x ≠ z := fun h ↦ hn (h.symm ▸ hzu n)
    simp only [m, dite_eq_left hx]
    exact Nat.find_min' (hm x hx) hn
  have hi : (m '' (T \ {z})).Infinite := by
    intro hf
    have ha : (⋂ n ∈ m '' (T \ {z}), U n) ∈ 𝓝 z :=
      (biInter_mem hf).mpr fun n _ ↦ (hU n).isOpen.mem_nhds (hzu n)
    obtain ⟨x, ⟨hx, hx'⟩, hne⟩ := accPt_iff_nhds.mp hz _ ha
    exact out x hne (mem_iInter₂.mp hx (m x) ⟨x, ⟨hx', hne⟩, rfl⟩)
  obtain ⟨s, hs⟩ := exists_surjective_nat V
  let e : ℕ → ℕ := Subtype.val ∘ hi.natEmbedding
  have he : Injective e := Subtype.val_injective.comp hi.natEmbedding.injective
  let w : ℕ → V := s ∘ invFun e
  refine ⟨w ∘ m, ?_, ?_, ?_⟩
  · intro x hx
    have ha : (⋂ n ∈ Iio (m x), U n) ∈ 𝓝 x :=
      (biInter_mem (finite_Iio _)).mpr fun n hn ↦
        (hU n).isOpen.mem_nhds (by_contra fun h ↦ (le h).not_gt hn)
    filter_upwards [ha, (hU (m x)).isClosed.isOpen_compl.mem_nhds (out x hx)] with y hy hn
    have hy' : y ≠ z := fun h ↦ hn (h.symm ▸ hzu _)
    exact congrArg w (le_antisymm (le hn) (le_of_not_gt fun h ↦
      out y hy' (mem_iInter₂.mp hy (m y) h)))
  · intro W hw
    obtain ⟨n, hn⟩ := hB W hw
    exact ((Set.finite_Iic n).image w).subset (by
      rintro _ ⟨x, hx, rfl⟩
      exact ⟨m x, le (fun h ↦ hx (hn h)), rfl⟩)
  · intro v
    obtain ⟨n, rfl⟩ := hs v
    obtain ⟨x, hx, heq⟩ : e n ∈ m '' (T \ {z}) :=
      (Set.Infinite.natEmbedding _ hi n).property
    exact ⟨x, hx.1, hx.2, by simp [w, heq, leftInverse_invFun he _]⟩

/-- Column data at distinct points, each taking every label on its prescribed tail. -/
structure Columns where
  /-- Each column has one exceptional point. -/
  z : I → K d
  /-- The exceptional points are distinct. -/
  inj : Injective z
  /-- No exceptional point is the point at infinity. -/
  avoids : ∀ i, z i ≠ ∞
  /-- The label in each column. -/
  h : I → K d → V
  /-- A label is locally constant away from its exceptional point. -/
  stable : ∀ i x, x ≠ z i → ∀ᶠ y in 𝓝 x, h i y = h i x
  /-- The label takes only finitely many values off each neighbourhood of that point. -/
  finite : ∀ i U, U ∈ 𝓝 (z i) → (h i '' Uᶜ).Finite
  /-- All possible labels occur away from the exceptional point in the given tail. -/
  hits : ∀ i v, ∃ x ∈ tail d i, (x : K d) ≠ z i ∧ h i x = v

/-- Under diamond one can label the tails of Ostaszewski's space. -/
theorem exists_columns : Nonempty (Columns d) := by
  have : ZeroDimensionalSpace (K d) := zeroDimensionalSpace_ostaszewskiCompact d
  obtain ⟨z, hz, ha⟩ := points d
  let T (i : I) : Set (K d) := OnePoint.some '' tail d i
  have hp (i : I) : AccPt ((z i : O d) : K d) (𝓟 (T i)) := by
    apply accPt_iff_nhds.mpr
    intro U hu
    obtain ⟨y, ⟨hy, hy'⟩, hne⟩ := accPt_iff_nhds.mp (ha i) _
      (OnePoint.continuous_coe.continuousAt.preimage_mem_nhds hu)
    exact ⟨y, ⟨hy, mem_image_of_mem _ hy'⟩, OnePoint.coe_injective.ne hne⟩
  have (i : I) : (𝓝 ((z i : O d) : K d)).IsCountablyGenerated :=
    generated d _ (OnePoint.coe_ne_infty _)
  choose h hs hf hh using fun i ↦ finite_label (hp i)
  refine ⟨⟨_, OnePoint.coe_injective.comp hz, fun _ ↦ OnePoint.coe_ne_infty _, h, hs, hf, ?_⟩⟩
  intro i v
  obtain ⟨_, ⟨x, hx, rfl⟩, hne, he⟩ := hh i v
  exact ⟨x, hx, hne, he⟩

end TopologyByExample.OstaszewskiEvaluation
