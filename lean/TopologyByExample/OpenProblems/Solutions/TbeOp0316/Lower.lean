/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Enrich
import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Fiber

/-!
# Small inductive dimension under perfect maps with totally disconnected fibers

Over a neighborhood of the value at a prescribed point, split the inverse image into
two disjoint open sets so that the side containing the point lies inside the prescribed
neighborhood. On this side the frontier of the lift of any smaller open set maps into
its frontier. The dimension bound follows by induction on these frontiers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology

private theorem split_neighborhood {X Y : Type} [TopologicalSpace X] [T2Space X]
    [NormalSpace X] [TopologicalSpace Y] (p : X → Y) (hp : Continuous p)
    (hc : IsClosedMap (rangeFactorization p)) (hk : ∀ y, IsCompact (p ⁻¹' {y}))
    (hl : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    (x : X) (U : Set X) (hu : IsOpen U) (hx : x ∈ U) :
    ∃ (W : Set X) (O : Set Y), IsOpen W ∧ x ∈ W ∧ W ⊆ U ∧ IsOpen O ∧ p x ∈ O ∧
      ∀ V ⊆ O, IsOpen V → MapsTo p (frontier (W ∩ p ⁻¹' V)) (frontier V) := by
  let f := rangeFactorization p
  have hk' : IsCompact (f ⁻¹' {f x}) := by
    have he : f ⁻¹' {f x} = p ⁻¹' {p x} := by ext; exact Subtype.ext_iff
    rw [he]
    exact hk _
  have hl' (C : Set X) (hK : IsCompact C) (hC : IsConnected C)
      (he : ∀ u ∈ C, ∀ v ∈ C, f u = f v) : C.Subsingleton :=
    hl C hK hC fun u h v h' ↦ congrArg Subtype.val (he u h v h')
  let A (i : Fin 2) := if i = 0 then U else {x}ᶜ
  have ha (i) : IsOpen (A i) := by
    unfold A
    split
    · exact hu
    · exact isClosed_singleton.isOpen_compl
  have hcov : ⋃ i, A i = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z = x
    · exact mem_iUnion.mpr ⟨0, by simpa [A, hz] using hx⟩
    · exact mem_iUnion.mpr ⟨1, by simp [A, hz]⟩
  obtain ⟨O, ho, hxo, B, hb, hd, hB⟩ :=
    split_at f hc A ha hcov (f x) hk' (light_fiber hl' hk')
  obtain ⟨T, ht, he⟩ := isOpen_induced_iff.mp ho
  subst O
  have hxB : x ∈ B 0 := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hB hxo)
    by_cases h : i = 0
    · exact h ▸ hi
    · have hin := (hb i).2 hi
      simp [A, h] at hin
  refine ⟨B 0, T, (hb 0).1, hxB, by simpa [A] using (hb 0).2, ht, hxo, ?_⟩
  intro V hVT hv
  let S := B 0 ∩ p ⁻¹' V
  have hs : IsOpen S := (hb 0).1.inter (hv.preimage hp)
  have hcl : closure S ⊆ p ⁻¹' closure V :=
    closure_minimal (inter_subset_right.trans (preimage_mono subset_closure))
      (isClosed_closure.preimage hp)
  change MapsTo p (frontier S) (frontier V)
  rw [hs.frontier_eq, hv.frontier_eq]
  intro z hz
  refine ⟨hcl hz.1, fun hin ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hB (show f z ∈ Subtype.val ⁻¹' T from hVT hin))
  by_cases he : i = 0
  · exact hz.2 ⟨he ▸ hi, hin⟩
  · have hsi : S ⊆ (B i)ᶜ := inter_subset_left.trans (hd (Ne.symm he)).subset_compl_right
    exact (closure_minimal hsi (hb i).1.isClosed_compl hz.1) hi

/-- A continuous map of a normal Hausdorff space which is perfect onto its range
and collapses no nondegenerate continuum reflects small inductive dimension bounds. -/
public theorem small_of_perfect_light {X Y : Type} [TopologicalSpace X] [T2Space X]
    [NormalSpace X] [TopologicalSpace Y] {n : ℕ} (h : SmallInductiveDimLe n Y)
    (p : X → Y) (hp : Continuous p) (hc : IsClosedMap (rangeFactorization p))
    (hk : ∀ y, IsCompact (p ⁻¹' {y}))
    (hl : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton) : SmallInductiveDimLe n X := by
  induction n generalizing X Y with
  | zero =>
    intro x U hu hx
    obtain ⟨W, O, hw, hxw, hwu, ho, hxo, hs⟩ :=
      split_neighborhood p hp hc hk hl x U hu hx
    obtain ⟨V, hv, hxv, hvo, he⟩ := h (p x) O ho hxo
    refine ⟨W ∩ p ⁻¹' V, hw.inter (hv.preimage hp), ⟨hxw, hxv⟩,
      inter_subset_left.trans hwu, eq_empty_of_forall_notMem fun z hz ↦ ?_⟩
    have hm := hs V hvo hv hz
    rw [he] at hm
    exact hm
  | succ n ih =>
    intro x U hu hx
    obtain ⟨W, O, hw, hxw, hwu, ho, hxo, hs⟩ :=
      split_neighborhood p hp hc hk hl x U hu hx
    obtain ⟨V, hv, hxv, hvo, he⟩ := h (p x) O ho hxo
    let S := frontier (W ∩ p ⁻¹' V)
    refine ⟨W ∩ p ⁻¹' V, hw.inter (hv.preimage hp), ⟨hxw, hxv⟩,
      inter_subset_left.trans hwu, ?_⟩
    have : NormalSpace S := isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace
    let g := MapsTo.restrict p S (frontier V) (hs V hvo hv)
    have hg : Continuous g := (hp.comp continuous_subtypeVal).subtype_mk _
    obtain ⟨hc', hk'⟩ := perfect_restrict p hc hk S isClosed_frontier (frontier V) (hs V hvo hv)
    refine ih he g hg hc' hk' fun C hK hC hq ↦ ?_
    have he' : (Subtype.val '' C : Set X).Subsingleton := by
      refine hl _ (hK.image continuous_subtypeVal)
        (hC.image _ continuous_subtypeVal.continuousOn) ?_
      rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩
      exact congrArg Subtype.val (hq u hu v hv)
    exact fun _ hu _ hv ↦ Subtype.ext (he' (mem_image_of_mem _ hu) (mem_image_of_mem _ hv))

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
