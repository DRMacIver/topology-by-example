/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.LeafBundle014
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CofiniteHereditarilySeparable
import TopologyByExample.Cardinals.LeafBundle002
import TopologyByExample.Cardinals.SparseTwin002
import TopologyByExample.Theorems.HereditarySeparability

/-!
# A locally arc connected space of countable spread with a non-Lindelöf subspace

Adjoin the countable ordinals to a cofinite line, giving them the cofinite left
ray topology and requiring every nonempty open set to contain almost all of the
line. Paths can travel along the line. Multiplication by a plane supplies arcs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ ord

namespace TopologyByExample.OrdinalPlane

private inductive Point
  | ord (a : CofiniteLeftRayOmegaOne)
  | line (r : ℝ)

open Point

private instance : TopologicalSpace Point where
  IsOpen U := IsOpen (ord ⁻¹' U) ∧ (U.Nonempty → (line ⁻¹' U)ᶜ.Finite)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun ⟨x, hx, hy⟩ ↦ ?_⟩
    rw [preimage_inter, compl_inter]
    exact (hu.2 ⟨x, hx⟩).union (hv.2 ⟨x, hy⟩)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨x, hx⟩
      obtain ⟨U, hu, h⟩ := mem_sUnion.mp hx
      exact ((hs U hu).2 ⟨x, h⟩).subset (compl_subset_compl.mpr
        (preimage_mono (subset_sUnion_of_mem hu)))

private instance : T1Space Point where
  t1 x := by
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun _ ↦ ?_⟩
    · rw [preimage_compl]
      have hh : Set.Subsingleton (ord ⁻¹' {x}) := fun _ ha _ hb ↦
        ord.inj ((show _ = x from ha).trans (show _ = x from hb).symm)
      exact hh.isClosed.isOpen_compl
    · rw [preimage_compl, compl_compl]
      exact (finite_singleton x).preimage (show Function.Injective line from
        fun _ _ h ↦ line.inj h).injOn

private instance : LocallyPathConnectedSpace Point := by
  classical
  apply LocallyPathConnectedSpace.of_bases (fun x ↦ nhds_basis_opens x)
  rintro x U ⟨hx, hu⟩
  refine ⟨x, hx, fun y hy ↦ ?_⟩
  have hc := hu.2 ⟨x, hx⟩
  obtain ⟨e⟩ : Nonempty (unitInterval ↪ (line ⁻¹' U)) := by
    have he := mk_compl_of_infinite _ (hc.lt_aleph0.trans_le (aleph0_le_mk ℝ))
    rw [compl_compl, mk_real] at he
    rw [← lift_mk_le', mk_unitInterval, he]
  let g : unitInterval → Point := fun t ↦ if t = 0 then x else if t = 1 then y else line (e t)
  have hg : Continuous g := by
    apply continuous_def.mpr
    intro V hv
    rcases V.eq_empty_or_nonempty with rfl | hn
    · simp
    rw [← isClosed_compl_iff]
    have hf := (hv.2 hn).preimage (Subtype.val_injective.comp e.injective).injOn
    apply Set.Finite.isClosed
    apply ((hf.insert 0).insert 1).subset
    intro t ht
    by_cases h0 : t = 0
    · exact Or.inr (Or.inl h0)
    by_cases h1 : t = 1
    · exact Or.inl h1
    exact Or.inr (Or.inr (by simpa [g, h0, h1] using ht))
  refine ⟨⟨⟨g, hg⟩, by simp [g], by simp [g]⟩, fun t ↦ ?_⟩
  change g t ∈ U
  unfold g
  split_ifs
  exacts [hx, hy, (e t).property]

private theorem dense_part {X : Type} [TopologicalSpace X] [h : HereditarilySeparableSpace X]
    (S : Set Point) {f : X → Point} (hf : Continuous f) :
    ∃ D : Set Point, D ⊆ S ∧ D.Countable ∧ ∀ x, f x ∈ S → f x ∈ closure D := by
  have := h.out (f ⁻¹' S)
  obtain ⟨d, hd, hs, hc⟩ := exists_countable_dense_subset (f ⁻¹' S)
  exact ⟨f '' d, image_subset_iff.mpr hs, hd.image f, fun x hx ↦
    image_closure_subset_closure_image hf ⟨x, hc hx, rfl⟩⟩

private theorem hs : HereditarilySeparableSpace Point := by
  have : HereditarilySeparableSpace CofiniteLeftRayOmegaOne :=
    Cardinals.hereditaryDensity_countable_iff.mp Cardinals.Standard.hereditaryDensity_cofiniteLeft
  have : HereditarilySeparableSpace (_root_.CofiniteTopology ℝ) :=
    CofiniteTopology.hereditarilySeparableSpace
  have ho : Continuous ord := continuous_def.mpr fun _ h ↦ h.1
  let f : _root_.CofiniteTopology ℝ → Point := line ∘ _root_.CofiniteTopology.of.symm
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    rw [_root_.CofiniteTopology.isOpen_iff]
    rintro ⟨x, hx⟩
    exact (hu.2 ⟨f x, hx⟩).preimage _root_.CofiniteTopology.of.symm.injective.injOn
  constructor
  intro S
  obtain ⟨A, ha, ca, da⟩ := dense_part S ho
  obtain ⟨B, hb, cb, db⟩ := dense_part S hf
  apply separableSpace_coe_of_subset_closure (ca.union cb) (union_subset ha hb)
  rintro (x|x) hx
  · exact closure_mono subset_union_left (da _ hx)
  · exact closure_mono subset_union_right (db (_root_.CofiniteTopology.of x) hx)

private theorem not_hl : ¬ HereditarilyLindelofSpace (Point × ℝ × ℝ) := by
  intro h
  let U (a : CofiniteLeftRayOmegaOne) : Set Point := range line ∪ ord '' Iic a
  have ho (a) : IsOpen (U a) := by
    constructor
    · have he : ord ⁻¹' U a = Iic a := by ext; simp [U]
      rw [he]
      exact CofiniteLeftRayOmegaOne.isOpen_Iic a
    · intro _
      simp [U, preimage_union]
  let W (a) := (Prod.fst : Point × ℝ × ℝ → Point) ⁻¹' U a
  let g (a) : Point × ℝ × ℝ := (ord a, 0, 0)
  obtain ⟨t, ht, hcov⟩ := (HereditarilyLindelofSpace.isLindelof (range g)).elim_countable_subcover W
    (fun a ↦ (ho a).preimage continuous_fst)
    (by rintro _ ⟨a, rfl⟩; exact mem_iUnion.mpr ⟨a, Or.inr ⟨a, mem_Iic.mpr le_rfl, rfl⟩⟩)
  obtain ⟨b, hb⟩ : BddAbove t := OmegaOne.bddAbove_of_countable ht
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨a, ha, hm⟩ := mem_iUnion₂.mp (hcov (mem_range_self c))
  have hca : c ≤ a := by simpa [W, g, U] using hm
  exact hc.not_ge (hca.trans (hb ha))

/-- TBE-OP-11360. Hereditary separability gives countable spread in the product. -/
public theorem ordinalPlane_11360 : OpenProblems.FrontierMined.RankedTriple0484 := by
  have := hs
  have : HereditarilySeparableSpace (Point × ℝ × ℝ) :=
    CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right
  exact ⟨Point × ℝ × ℝ, inferInstance, countableSpread_of_hereditarilySeparable,
    not_hl, EmbeddedArcs.local_plane⟩

end TopologyByExample.OrdinalPlane
