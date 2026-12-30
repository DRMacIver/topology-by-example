/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartShrinking.Size
public import TopologyByExample.Theorems.LeafBundle025
public import Mathlib.Topology.Bases

/-!
# Open covers of locally countable spaces by complements of ordinal tails

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open Cardinal

variable {X : Type} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
  [SecondCountableTopology Y]

theorem ordinal_size : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- Choose one injective sequence of length ω₁ in the preimage of
each basic set with uncountable preimage. Local countability ensures
that the complements of the closed tails cover the space. -/
theorem tail_cover [LocallyCountableSpace X] (e : X → Y) :
    ∃ U : OmegaOne → Set X, Monotone U ∧ (∀ i, IsOpen (U i)) ∧ (⋃ i, U i) = Set.univ ∧
      ∀ i, (e ⁻¹' (closure (e '' (U i)ᶜ))ᶜ).Countable := by
  let L := {V ∈ countableBasis Y | ¬ (e ⁻¹' V).Countable}
  let S := {V ∈ countableBasis Y | (e ⁻¹' V).Countable}
  have : Countable L := ((countable_countableBasis Y).mono
    (show L ⊆ countableBasis Y from fun _ h ↦ h.1)).to_subtype
  have hs : S.Countable := (countable_countableBasis Y).mono fun _ h ↦ h.1
  have hm (V : L) : Nonempty (OmegaOne ↪ (e ⁻¹' V.val)) := by
    change #OmegaOne ≤ #(e ⁻¹' V.val)
    rw [ordinal_size, aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
    exact V.property.2
  let f (V : L) (i : OmegaOne) := ((hm V).some i).val
  have hi (V : L) : Function.Injective (f V) :=
    Subtype.val_injective.comp (hm V).some.injective
  let D (i : OmegaOne) := {x | ∃ V : L, ∃ j, i ≤ j ∧ f V j = x}
  let U (i : OmegaOne) := (closure (D i))ᶜ
  refine ⟨U, ?_, fun _ ↦ isClosed_closure.isOpen_compl, ?_, fun i ↦ ?_⟩
  · refine fun i j hij ↦ compl_subset_compl.mpr (closure_mono ?_)
    rintro _ ⟨V, k, hk, rfl⟩
    exact ⟨V, k, hij.trans hk, rfl⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨A, hx, ha⟩ := LocallyCountableSpace.out x
    have hc := countable_iUnion fun V : L ↦ ha.preimage (hi V)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
    obtain ⟨i, hbi⟩ := exists_gt b
    refine mem_iUnion.mpr ⟨i, fun h ↦ ?_⟩
    obtain ⟨y, hy, V, j, hj, rfl⟩ := mem_closure_iff_nhds.mp h A hx
    exact hbi.not_ge (hj.trans (hb (mem_iUnion.mpr ⟨V, hy⟩)))
  · refine (hs.biUnion fun V h ↦ h.2).mono fun x hx ↦ ?_
    obtain ⟨V, hv, he, hs⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open hx
      isClosed_closure.isOpen_compl
    refine mem_iUnion₂.mpr ⟨V, ⟨hv, ?_⟩, he⟩
    by_contra hn
    let W : L := ⟨V, hv, hn⟩
    have hw : f W i ∈ (U i)ᶜ :=
      fun h ↦ h (subset_closure (show f W i ∈ D i from ⟨W, i, le_rfl, rfl⟩))
    exact hs ((hm W).some i).property (subset_closure (mem_image_of_mem e hw))

end

end TopologyByExample.UltrafilterRows
