/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpLindelofDegree.BigFamilies
public import TopologyByExample.OpenProblems.Solutions.CpLindelofDegree.Switches

/-!
# Simultaneous choice of switches for all labels

At each stage include the switches for each pair of tests seen so far. Every pair
in the final coordinate family occurs together at a finite stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.OriginalCoord0015
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
variable {κ : Bound}
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem lift_inj : Injective (lift (X := Y)) := by
  intro f g h
  apply Subtype.ext
  funext y
  apply strictMono_compress.injective
  simpa only [lift_unit] using congrArg (fun a : CpSpace (StoneCech Y) ↦ a.val (stoneCechUnit y)) h

private noncomputable def growWitness
    (W : CpSpace Y → CpSpace Y → Family κ (CpSpace (StoneCech Y)))
    (K : Family κ (CpSpace (StoneCech Y))) : Family κ (CpSpace (StoneCech Y)) := by
  let U := lift ⁻¹' K.val
  have hU : Small κ U := Small.preimage_inj κ K.prop _ lift_inj
  exact ⟨⋃ u : U, ⋃ v : U, (W u.val v.val).val,
    Small.iUnion κ _ hU fun u ↦ Small.iUnion κ _ hU fun v ↦ (W u.val v.val).prop⟩

/-- Choose switches simultaneously for every final label within the same cardinal bound. -/
theorem witness_families (κ : Bound) (hd : topLindelofDegree X ≤ κ.val) (e : CpSpace X ≃ₜ CpSpace Y)
    (P : Set (StoneCech Y)) (hc : IsClosed P) (disj : ∀ y, stoneCechUnit y ∉ P) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      Small κ D ∧ Compatible A C ∧ Compatible B D ∧ e '' A = B ∧
      ∀ u ∈ B, ∀ v ∈ B, ∀ (k : ℕ) (δ b : ℚ),
        extras κ hd P hc disj e.symm e.symm.continuous (u, v, k, δ, b) ⊆ D := by
  classical
  let W (u v : CpSpace Y) : Family κ (CpSpace (StoneCech Y)) :=
    ⟨⋃ (k : ℕ), ⋃ (δ : ℚ), ⋃ (b : ℚ),
      extras κ hd P hc disj e.symm e.symm.continuous (u, v, k, δ, b),
      Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun k ↦
        Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun δ ↦
        Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun b ↦
        extras_small ..⟩
  let closedW (D : Set (CpSpace (StoneCech Y))) := ∀ (u v : CpSpace Y),
    lift u ∈ D → lift v ∈ D → (W u v).val ⊆ D
  have enforce (K : ℕ → Family κ (CpSpace (StoneCech Y))) (hm : Monotone fun i ↦ (K i).val)
      (hi : ∀ i, (growWitness W (K i)).val ⊆ (K (i + 1)).val) : closedW (⋃ i, (K i).val) := by
    intro u v hu hv w hw
    obtain ⟨i, hui⟩ := mem_iUnion.mp hu
    obtain ⟨j, hvj⟩ := mem_iUnion.mp hv
    let m := max i j
    exact mem_iUnion.mpr ⟨m + 1, hi m (mem_iUnion.mpr
      ⟨⟨u, hm (le_max_left i j) hui⟩, mem_iUnion.mpr ⟨⟨v, hm (le_max_right i j) hvj⟩, hw⟩⟩)⟩
  obtain ⟨B, A, D, C, _, _, cnt, _, bd, ac, _, he, cl⟩ :=
    compatible_extra e.symm ⟨∅, Small.of_countable κ countable_empty⟩ (growWitness W)
      closedW enforce
  refine ⟨A, B, C, D, cnt, ac, bd, ?_, ?_⟩
  · rw [← he, image_image]
    simp
  · intro u hu v hv k δ b w hw
    apply cl u v (bd.lift_mem u hu) (bd.lift_mem v hv)
    exact mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨δ, mem_iUnion.mpr ⟨b, hw⟩⟩⟩
end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
