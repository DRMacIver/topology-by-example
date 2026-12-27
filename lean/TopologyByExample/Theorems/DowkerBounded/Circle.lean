/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform

/-!
# Avoiding finitely many translates in a finite torus

Given a budget of k exclusions, choose k+1 points. A sufficiently small neighbourhood
of zero has the property that no translate of its closure contains two of these points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

open Filter Topology

/-- Among any k translations of the closed window there is a common gap. -/
def Gaps (I : Set UnitAddCircle) (k : ℕ) : Prop :=
  ∀ F : Finset UnitAddCircle, F.card ≤ k → ∃ w, ∀ z ∈ F, w + z ∉ closure I

/-- A nonempty open window with gaps after any prescribed number of translations. -/
theorem exists_window (k : ℕ) :
    ∃ I : Set UnitAddCircle, IsOpen I ∧ I.Nonempty ∧ Gaps I k := by
  classical
  let g : Fin (k + 1) → UnitAddCircle := fun i ↦ Infinite.natEmbedding _ i.val
  have hg : Function.Injective g :=
    (Infinite.natEmbedding UnitAddCircle).injective.comp Fin.val_injective
  let D := (range fun p : Fin (k + 1) × Fin (k + 1) ↦ g p.1 - g p.2) \ {0}
  have hD : D.Finite := (finite_range _).sdiff
  have ho : IsOpen {p : UnitAddCircle × UnitAddCircle | p.1 - p.2 ∉ D} :=
    hD.isClosed.isOpen_compl.preimage (continuous_fst.sub continuous_snd)
  have h0 : (0 : UnitAddCircle) - 0 ∉ D := by simp [D]
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds (x := (0, 0)) h0)
  obtain ⟨C, hc, hcl, hu⟩ := exists_mem_nhds_isClosed_subset (inter_mem ha hb)
  have ht : closure (interior C) ⊆ A ∩ B := (closure_minimal interior_subset hcl).trans hu
  refine ⟨interior C, isOpen_interior, ⟨0, mem_interior_iff_mem_nhds.mpr hc⟩, ?_⟩
  intro F hf
  by_contra! h
  choose f hm he using fun i ↦ h (g i)
  have hi : Function.Injective (fun i ↦ (⟨f i, hm i⟩ : F)) := by
    intro i j hij
    have eq : f i = f j := congrArg Subtype.val hij
    by_contra hn
    apply hs (a := (g i + f i, g j + f j)) ⟨(ht (he i)).1, (ht (he j)).2⟩
    change g i + f i - (g j + f j) ∈ D
    rw [eq, add_sub_add_right_eq_sub]
    exact ⟨⟨(i, j), rfl⟩, sub_ne_zero.mpr (hg.ne hn)⟩
  have hcard := Fintype.card_le_of_injective _ hi
  rw [Fintype.card_fin, Fintype.card_coe] at hcard
  exact (Nat.not_succ_le_self k) (hcard.trans hf)

/-- Uniform simultaneous visits for any finite set of coordinates. -/
theorem uniform_hits {z : Ω → UnitAddCircle} (hz : LinearIndependent ℤ z)
    (T : Finset Ω) (V : Ω → Set UnitAddCircle)
    (ho : ∀ y ∈ T, IsOpen (V y)) (hn : ∀ y ∈ T, (V y).Nonempty) :
    ∃ N : ℕ, ∀ n : ℕ, ∃ m ≤ N, ∀ y ∈ T, (n + m) • z y ∈ V y := by
  let e := (Fintype.equivFin T).symm
  let g : Fin (Fintype.card T) → Ω := fun i ↦ (e i).val
  let W := ⋂ i, {f : Fin (Fintype.card T) → UnitAddCircle | f i ∈ V (g i)}
  have hw : IsOpen W := isOpen_iInter_of_finite fun i ↦
    (ho _ (e i).property).preimage (continuous_apply i)
  choose u hu using fun i ↦ hn _ (e i).property
  have hg : Function.Injective g := Subtype.val_injective.comp e.injective
  obtain ⟨N, hN⟩ := uniformKronecker _ _ (hz.comp g hg) W hw ⟨u, mem_iInter.mpr hu⟩
  refine ⟨N, fun n ↦ ?_⟩
  obtain ⟨m, hm, ht⟩ := hN (n • (z ∘ g))
  refine ⟨m, hm, fun y hy ↦ ?_⟩
  obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
  have he : g i = y := congrArg Subtype.val hi
  rw [← he, add_smul]
  exact mem_iInter.mp ht i

end TopologyByExample.DowkerBounded
