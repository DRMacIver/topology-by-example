/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.Collectionwise

/-!
# Finite coordinate tests in dense subspaces of cubes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DenseCube

noncomputable section

variable {I D : Type*} [TopologicalSpace D] [DiscreteTopology D] {S : Set (I → D)}

/-- The cylinder about `f` at a finite set of coordinates, traced on the subspace. -/
@[expose] def patch (S : Set (I → D)) (f : I → D) (F : Finset I) : Set S :=
  {x | ∀ i ∈ F, x.val i = f i}

theorem clopen (f : I → D) (F : Finset I) : IsClopen (patch S f F) := by
  have he : patch S f F = ⋂ i ∈ F, (fun x : S => x.val i) ⁻¹' {f i} := by
    ext x
    simp [patch]
  rw [he]
  exact ⟨isClosed_biInter fun i _ => (isClosed_discrete _).preimage
    ((continuous_apply i).comp continuous_subtypeVal),
    isOpen_biInter_finset fun i _ => (isOpen_discrete _).preimage
    ((continuous_apply i).comp continuous_subtypeVal)⟩

omit [DiscreteTopology D] in
theorem refine {U : Set S} (ho : IsOpen U) {x : S} (hx : x ∈ U) :
    ∃ F : Finset I, patch S x.val F ⊆ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, u, ho, hu⟩ := isOpen_pi_iff.mp hv _ hx
  refine ⟨F, fun y hy => hu fun i hi => ?_⟩
  rw [hy i hi]
  exact (ho i hi).2

theorem realize (hd : Dense S) (f : I → D) (F : Finset I) :
    (patch S f F).Nonempty := by
  let U := ⋂ i ∈ F, (fun y : I → D => y i) ⁻¹' {f i}
  have ho : IsOpen U := isOpen_biInter_finset fun i _ =>
    (isOpen_discrete _).preimage (continuous_apply i)
  obtain ⟨y, hy, hS⟩ := hd.inter_open_nonempty U ho ⟨f, by simp [U]⟩
  exact ⟨⟨y, hS⟩, fun i hi => mem_iInter₂.mp hy i hi⟩

theorem overlap (hd : Dense S) (f g : I → D) (F H : Finset I)
    (hc : ∀ i ∈ F, i ∈ H → f i = g i) :
    (patch S f F ∩ patch S g H).Nonempty := by
  classical
  obtain ⟨x, hx⟩ := realize hd (fun i => if i ∈ F then f i else g i) (F ∪ H)
  refine ⟨x, fun i hi => ?_, fun i hi => ?_⟩
  · simpa [hi] using hx i (Finset.mem_union_left _ hi)
  · by_cases h : i ∈ F
    · simpa [h, hc i h hi] using hx i (Finset.mem_union_right _ hi)
    · simpa [h] using hx i (Finset.mem_union_right _ hi)

end

end TopologyByExample.DenseCube
