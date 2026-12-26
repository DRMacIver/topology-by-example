/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.BabelMarkers
public import TopologyByExample.Theorems.BabelCubeRefinement

/-!
# Marker products and specialization

In a product of finite upper chains with a T₀ space, the order lemmas
apply to homeomorphisms via the specialization order. A compact-open
test supported on a small factor therefore ignores the marker product.
The joint test for a finite family is again compact open.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.BabelMarker

variable {ι X G Y Z : Type} {m : ℕ} [TopologicalSpace X] [TopologicalSpace G]
  [TopologicalSpace Y] [TopologicalSpace Z]

public theorem residual [Nonempty X] [T0Space X] (e : X ≃ₜ G × Y) : T0Space Y := by
  let g := (e (Classical.arbitrary X)).1
  apply t0Space_of_injective_of_continuous (f := fun y ↦ e.symm (g, y))
  · exact fun _ _ h ↦ (Prod.mk.inj (e.symm.injective h)).2
  exact e.symm.continuous.comp (continuous_const.prodMk continuous_id)

variable [TopologicalSpace (Fin (m + 1))] [Topology.IsUpperSet (Fin (m + 1))]

private theorem box_spec [T0Space Z] (a b : Box ι m Z) :
    let _ : PartialOrder Z := specializationOrder Z
    a ≤ b ↔ b ⤳ a := by
  let _ : PartialOrder Z := specializationOrder Z
  rw [specializes_prod, specializes_pi]
  exact and_congr (forall_congr' fun _ ↦
    (Topology.IsUpperSet.specializes_iff_le (α := Fin (m + 1))).symm) Iff.rfl

public theorem fresh [Finite ι] [T0Space Z] [Finite G] [T0Space G] [T0Space Y]
    (e : Box ι m Z ≃ₜ G × Y) (h : Nat.card G < m + 1) (p q : ι → Fin (m + 1)) (z : Z) :
    (e (p, z)).1 = (e (q, z)).1 := by
  classical
  let _ : PartialOrder Z := specializationOrder Z
  let _ : PartialOrder G := specializationOrder G
  let _ : PartialOrder Y := specializationOrder Y
  let r : Box ι m Z ≃o G × Y :=
    { toEquiv := e.toEquiv
      map_rel_iff' := fun {x y} ↦ by
        change (e y).1 ⤳ (e x).1 ∧ (e y).2 ⤳ (e x).2 ↔ x ≤ y
        rw [← specializes_prod, e.isInducing.specializes_iff]
        exact (box_spec x y).symm }
  have h' : Nat.card G < Nat.card (Fin (m + 1)) := by simpa using h
  exact const_of_put (fun v ↦ (r v).1) (invisible r h') p q z

public theorem decode_homeo [Finite ι] [T0Space Z] (e : Box ι m Z ≃ₜ Box ι m Z)
    {l : ι ↪ ℕ} {U : ι → Set Z} (hm : ∀ i, 2 * l i + 2 ≤ m)
    (he : ∀ x, marked l U (e x) ↔ marked l U x) (x : Box ι m Z) (i : ι) :
    (e x).2 ∈ U i ↔ x.2 ∈ U i := by
  classical
  let _ : PartialOrder Z := specializationOrder Z
  let r : Box ι m Z ≃o Box ι m Z :=
    { toEquiv := e.toEquiv
      map_rel_iff' := fun {x y} ↦ by
        change e x ≤ e y ↔ x ≤ y
        exact (box_spec _ _).trans (e.isInducing.specializes_iff.trans (box_spec _ _).symm) }
  exact decoded r hm he x i

public theorem joint [Finite ι] [CompactSpace X] [QuasiSeparatedSpace X]
    (e : X ≃ₜ Box ι m Z) (A : ι → Set X) (ha : ∀ i, IsCompact (A i) ∧ IsOpen (A i))
    (U : ι → Set Z) (hu : ∀ i x, (e x).2 ∈ U i ↔ x ∈ A i) (l : ι ↪ ℕ) :
    IsCompact {x | marked l U (e x)} ∧ IsOpen {x | marked l U (e x)} := by
  have hsur : Surjective (Prod.snd ∘ e) := fun z ↦ ⟨e.symm (⊥, z), by simp⟩
  have : CompactSpace Z := hsur.compactSpace (continuous_snd.comp e.continuous)
  let C (i : ι) (k : ℕ) := {x : X | k ≤ ((e x).1 i).val}
  have test (i : ι) (k : ℕ) : IsCompact (C i k) ∧ IsOpen (C i k) := by
    let P := {p : ι → Fin (m + 1) | k ≤ (p i).val}
    have hop : IsOpen {t : Fin (m + 1) | k ≤ t.val} :=
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ h h' ↦ Nat.le_trans h' h
    have hp : IsOpen P := by
      change IsOpen ((fun p : ι → Fin (m + 1) ↦ p i) ⁻¹' {t | k ≤ t.val})
      exact hop.preimage (continuous_apply (A := fun _ : ι ↦ Fin (m + 1)) i)
    have eq : C i k = e ⁻¹' (P ×ˢ univ) := by ext; simp [C, P]
    rw [eq]
    exact ⟨e.isCompact_preimage.mpr ((Set.toFinite P).isCompact.prod isCompact_univ),
      (hp.prod isOpen_univ).preimage e.continuous⟩
  let W (i : ι) := C i (2 * l i + 2) ∪ C i (2 * l i + 1) ∩ A i
  have hw (i : ι) : IsCompact (W i) ∧ IsOpen (W i) := by
    obtain ⟨c, o⟩ := test i (2 * l i + 2)
    obtain ⟨d, p⟩ := test i (2 * l i + 1)
    exact ⟨c.union (QuasiSeparatedSpace.inter_isCompact _ _ p d (ha i).2 (ha i).1),
      o.union (p.inter (ha i).2)⟩
  have eq : {x | marked l U (e x)} = ⋃ i, W i := by
    ext x
    simp only [mem_ofPred_eq, marked, mem_iUnion, W, mem_union, mem_inter_iff, C, hu]
  rw [eq]
  exact ⟨isCompact_iUnion fun i ↦ (hw i).1, isOpen_iUnion fun i ↦ (hw i).2⟩

end TopologyByExample.OpenProblems.Resolved.BabelMarker
