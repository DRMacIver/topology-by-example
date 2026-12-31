/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Cover
public import TopologyByExample.Theorems.ChartLoops.Vanishing

/-!
# Higher singular homology of the base and of lifted charts

If the inverse images of the charts and their two sides have no
positive homology, the domain has no homology above degree one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Cover

variable {X ι : Type} [TopologicalSpace X] [LinearOrder ι] [WellFoundedLT ι]
    (C : Cover X ι) (R : Type) [CommRing R]

include C in
/-- Pull the open cover back along a continuous map. Vanishing of the
positive homology of inverse images of contractible open sets ensures
vanishing of homology of the domain above degree one. -/
theorem lifted {E : Type} [TopologicalSpace E] {f : E → X} (hf : Continuous f)
    (h : ∀ S : Set X, IsOpen S → ContractibleSpace S → ∀ k : ℕ,
      Subsingleton (SingularHomology R (f ⁻¹' S) (k + 1))) (n : ℕ) :
    Subsingleton (SingularHomology R E (n + 2)) := by
  refine vanish_cover (fun i ↦ f ⁻¹' C.U i) (fun i ↦ (C.isOpen i).preimage hf)
    (fun x ↦ C.covers (f x)) (fun i ↦ h _ (C.isOpen i) (C.contractible i) (n + 1)) ?_
  intro i
  induction i using WithBot.recBotCoe with
  | bot =>
    have he : (⋃ j < (⊥ : WithBot ι), f ⁻¹' C.U j) = ∅ := by simp
    rw [he, inter_empty]
    exact isEmpty_singularHomology_subsingleton R _
  | coe i =>
    have he : f ⁻¹' C.U i ∩ (⋃ j < (i : WithBot ι), f ⁻¹' C.U j) =
        (f ⁻¹' C.side i false) ∪ (f ⁻¹' C.side i true) := by
      rw [← preimage_union, ← C.overlap, preimage_inter]
      simp only [preimage_iUnion]
    rw [he]
    refine vanish_union ((C.open_side i false).preimage hf) ((C.open_side i true).preimage hf)
      (h _ (C.open_side i false) (C.contractible_side i false) n)
      (h _ (C.open_side i true) (C.contractible_side i true) n) ?_
    rw [disjoint_iff_inter_eq_empty.mp ((C.disjoint i).preimage f)]
    exact isEmpty_singularHomology_subsingleton R _

include C in
/-- Homology vanishes above degree one, over any commutative ring. -/
theorem higher (n : ℕ) : Subsingleton (SingularHomology R X (n + 2)) := by
  apply C.lifted R continuous_id
  intro S _ hs k
  rw [preimage_id]
  exact contractible_singularHomology_subsingleton R (Nat.succ_pos k)

end Cover

end TopologyByExample.ChartLoops
