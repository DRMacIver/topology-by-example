/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Polish
import all TopologyByExample.Spaces.BiconnectedGroups.Example

/-!
# Cantor sets on which countably many maps are injective

A Polish space with countably many continuous maps to Hausdorff spaces is either covered by
countably many fibres of these maps, or it contains a Cantor set on which all of them are
injective. The second alternative comes from Mycielski's theorem.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SharpGraphs

open BiconnectedGroups.Mycielski in
/-- If no map of a countable family is locally constant at any point of a completely metrizable
space, then all of them are injective on a common Cantor set. -/
theorem exists_cantor_injective {X ι : Type} [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    [Nonempty X] [Countable ι] [Nonempty ι] {Y : ι → Type} [∀ i, TopologicalSpace (Y i)]
    [∀ i, T2Space (Y i)] (p : ∀ i, X → Y i) (hp : ∀ i, Continuous (p i))
    (hv : ∀ i x, ∀ U ∈ 𝓝 x, ∃ y ∈ U, p i y ≠ p i x) :
    ∃ F : (ℕ → Bool) → X, Continuous F ∧ ∀ i, Injective (p i ∘ F) := by
  classical
  let := upgradeIsCompletelyMetrizable X
  have : PerfectSpace X := by
    constructor
    rw [preperfect_iff_nhds]
    intro x _ U hu
    obtain ⟨y, hy, he⟩ := hv (Classical.arbitrary ι) x U hu
    exact ⟨y, ⟨hy, trivial⟩, fun h ↦ he (congrArg _ h)⟩
  let R (i : ι) := {w : Bool → X | p i (w false) = p i (w true)}
  have hc (i : ι) : IsClosed (R i) :=
    isClosed_eq ((hp i).comp (continuous_apply false)) ((hp i).comp (continuous_apply true))
  have hn (i : ι) : IsNowhereDense (R i) := by
    rw [isNowhereDense_iff_forall_notMem_nhds, (hc i).closure_eq]
    intro w hw h
    let g (z : X) := fun b : Bool ↦ if b then w true else z
    have hg : Continuous g := continuous_pi fun b ↦ by
      cases b
      · exact continuous_id
      · exact continuous_const
    have he : g (w false) = w := by funext b; cases b <;> rfl
    obtain ⟨z, hz, hne⟩ := hv i (w false) (g ⁻¹' R i)
      (hg.continuousAt.preimage_mem_nhds (he.symm ▸ h))
    exact hne ((show p i z = p i (w true) from hz).trans
      (show p i (w false) = p i (w true) from hw).symm)
  obtain ⟨c, hcinj⟩ := Countable.exists_injective_nat ι
  obtain ⟨L, _, hs⟩ := levels_exist (A := fun _ : ι ↦ Bool) R c hc hn hcinj
    (fun _ ↦ ⟨univ, isOpen_univ, univ_nonempty⟩)
  choose F hF using branch_point (A := fun _ : ι ↦ Bool) R c L hs
  refine ⟨F, ?_, ?_⟩
  · apply continuous_iff_continuousAt.mpr
    intro a
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
      |>.eventually (gt_mem_nhds hε)).exists
    have hi : Continuous (fun b ↦ initial b (n + 1)) :=
      continuous_pi fun j ↦ continuous_apply j.val
    filter_upwards [hi.continuousAt (isOpen_discrete {initial a (n + 1)} |>.mem_nhds
      (mem_singleton _))] with b hb
    have he : initial b (n + 1) = initial a (n + 1) := hb
    exact ((hs n).2.1 _ _ (hF b (n + 1)) _ (he.symm ▸ hF a (n + 1))).trans hn
  intro i a b he
  by_contra hab
  let t (j : Bool) := if j then b else a
  have ht : Injective t := by
    rintro (_ | _) (_ | _) <;> simp [t, hab, Ne.symm hab]
  obtain ⟨n, hn, hi⟩ := separated ht (c i)
  let g : Bool ↪ Word (n + 1) := ⟨_, hi⟩
  let z := extend g (F ∘ t) (fun w ↦ (L (n + 1) w).property.2.some)
  have hz (w) : z w ∈ (L (n + 1) w).val := by
    by_cases h : ∃ j, g j = w
    · obtain ⟨j, rfl⟩ := h
      rw [show z (g j) = F (t j) from g.injective.extend_apply _ _ _]
      exact hF _ _
    rw [show z w = _ from extend_apply' _ _ _ h]
    exact (L (n + 1) w).property.2.some_mem
  apply ((hs n).2.2 z hz).2 i hn g
  rw [show z ∘ g = F ∘ t from extend_comp g.injective _ _]
  exact he

/-- Either countably many fibres of the given maps cover the space, or all the maps are injective
on a common Cantor set. -/
theorem fibres_or_cantor {A ι : Type} [TopologicalSpace A] [PolishSpace A] [Countable ι]
    [Nonempty ι] {Y : ι → Type} [∀ i, TopologicalSpace (Y i)] [∀ i, T2Space (Y i)]
    (p : ∀ i, A → Y i) (hp : ∀ i, Continuous (p i)) :
    (∃ S : ∀ i, Set (Y i), (∀ i, (S i).Countable) ∧ ∀ x, ∃ i, p i x ∈ S i) ∨
      ∃ F : (ℕ → Bool) → A, Continuous F ∧ ∀ i, Injective (p i ∘ F) := by
  classical
  let C (U : Set A) : Prop :=
    ∃ S : ∀ i, Set (Y i), (∀ i, (S i).Countable) ∧ ∀ x ∈ U, ∃ i, p i x ∈ S i
  obtain ⟨B, hb, -, hbasis⟩ := exists_countable_basis A
  let V := {U ∈ B | C U}
  let D := ⋃ U ∈ V, U
  have hd : C D := by
    have : Countable V := (hb.mono (sep_subset _ _)).to_subtype
    choose S hs h using fun u : V ↦ u.property.2
    refine ⟨fun i ↦ ⋃ u, S u i, fun i ↦ countable_iUnion fun u ↦ hs u i, fun x hx ↦ ?_⟩
    obtain ⟨U, hu, hxu⟩ := mem_iUnion₂.mp hx
    obtain ⟨i, hi⟩ := h ⟨U, hu⟩ x hxu
    exact ⟨i, mem_iUnion.mpr ⟨⟨U, hu⟩, hi⟩⟩
  obtain ⟨S, hs, h⟩ := hd
  by_cases hD : D = univ
  · exact .inl ⟨S, hs, fun x ↦ h x (hD ▸ mem_univ x)⟩
  right
  have hDo : IsOpen D := isOpen_biUnion fun U hU ↦ hbasis.isOpen hU.1
  let K := Dᶜ
  have : IsCompletelyMetrizableSpace K := hDo.isClosed_compl.isCompletelyMetrizableSpace
  have : Nonempty K := (nonempty_compl.mpr hD).to_subtype
  have hv (i : ι) (x : K) (U : Set K) (hu : U ∈ 𝓝 x) :
      ∃ y ∈ U, p i y.val ≠ p i x.val := by
    by_contra! hf
    rw [nhds_subtype_eq_comap] at hu
    obtain ⟨T, ht, htU⟩ := mem_comap.mp hu
    obtain ⟨W, hw, hxw, hwt⟩ := hbasis.mem_nhds_iff.mp ht
    apply x.property
    refine mem_iUnion₂.mpr ⟨W, ⟨hw, update S i (S i ∪ {p i x}), fun j ↦ ?_, ?_⟩, hxw⟩
    · by_cases hj : j = i
      · subst hj
        simpa using (hs j)
      · simpa [update_of_ne hj] using hs j
    intro a ha
    by_cases had : a ∈ D
    · obtain ⟨j, hj⟩ := h a had
      refine ⟨j, ?_⟩
      by_cases hji : j = i
      · subst hji
        simp [hj]
      · simpa [update_of_ne hji] using hj
    · exact ⟨i, by simp [hf ⟨a, had⟩ (htU (hwt ha))]⟩
  obtain ⟨F, hc, hi⟩ := exists_cantor_injective (fun i (x : K) ↦ p i x.val)
    (fun i ↦ (hp i).comp continuous_subtypeVal) hv
  exact ⟨fun a ↦ (F a).val, continuous_subtypeVal.comp hc, hi⟩

/-- A `G_δ` set in a Polish space that contains no Cantor set on which the given maps are all
injective is countable, provided that the maps have countable fibres. -/
theorem countable_of_no_cantor {A ι : Type} [TopologicalSpace A] [PolishSpace A] [Countable ι]
    [Nonempty ι] {Y : ι → Type} [∀ i, TopologicalSpace (Y i)] [∀ i, T2Space (Y i)]
    (p : ∀ i, A → Y i) (hp : ∀ i, Continuous (p i)) (hf : ∀ i y, (p i ⁻¹' {y}).Countable)
    {W : Set A} (hW : IsGδ W)
    (hn : ∀ F : (ℕ → Bool) → A, Continuous F → (∀ i, Injective (p i ∘ F)) → ¬ range F ⊆ W) :
    W.Countable := by
  have : PolishSpace W := hW.polishSpace
  rcases fibres_or_cantor (fun i (x : W) ↦ p i x.val)
    (fun i ↦ (hp i).comp continuous_subtypeVal) with ⟨S, hS, h⟩ | ⟨F, hF, hi⟩
  · refine (countable_iUnion fun i ↦ (hS i).biUnion fun y _ ↦ hf i y).mono fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := h ⟨x, hx⟩
    exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨_, hi, rfl⟩⟩
  · exact (hn (fun a ↦ (F a).val) (continuous_subtypeVal.comp hF) hi
      (range_subset_iff.mpr fun a ↦ (F a).property)).elim

end TopologyByExample.SharpGraphs
