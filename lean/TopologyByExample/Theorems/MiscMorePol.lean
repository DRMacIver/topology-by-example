/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise

import all TopologyByExample.Theorems.Collectionwise

/-!
# Perfect normality of Pol’s space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace Pol

private theorem sigma_clopen {U : Set Space} (ho : IsOpen U) :
    ∃ B : ℕ → Set Space, (∀ n, IsClopen (B n)) ∧ U = ⋃ n, B n := by
  choose G hg hc using countable_cells (fun x _ ↦ x ∈ U)
  let k (n : ℕ) := n.unpair.1
  let j (n : ℕ) := n.unpair.2
  let B (n : ℕ) := {x | x ∈ G (k n) (pre (k n) x) (j n)}
  have hB (n : ℕ) : IsClopen (B n) := by
    have hopen (F : (Fin (k n) → Level) → Set Space) (hF : ∀ p, IsOpen (F p)) :
        IsOpen {x | x ∈ F (pre (k n) x)} := by
      apply isOpen_iff_forall_mem_open.mpr
      intro x hx
      refine ⟨{y | pre (k n) y = pre (k n) x} ∩ F (pre (k n) x),
        fun y hy ↦ ?_, (pre_clopen _ _).isOpen.inter (hF _), rfl, hx⟩
      change y ∈ F (pre (k n) y)
      rw [show pre (k n) y = pre (k n) x from hy.1]
      exact hy.2
    exact ⟨isOpen_compl_iff.mp (hopen (fun p ↦ (G _ p (j n))ᶜ)
      fun p ↦ (hg _ _ _).1.isClosed.isOpen_compl),
      hopen (fun p ↦ G _ p (j n)) fun p ↦ (hg _ _ _).1.isOpen⟩
  refine ⟨B, hB, Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun n x hx ↦ ?_)⟩
  · obtain ⟨l, a, ha, hsub⟩ := local_basis ho hx
    obtain ⟨i, hi⟩ := hc l (pre l x) a (fun _ hy _ _ ↦ hsub hy)
      x ⟨ha, fun _ ↦ rfl⟩
    have he := congrArg (fun a : ℕ × ℕ ↦ x ∈ G a.1 (pre a.1 x) a.2) (Nat.unpair_pair l i)
    exact mem_iUnion.mpr ⟨Nat.pair l i, he.mpr hi⟩
  · exact (hg (k n) (pre (k n) x) (j n)).2 x hx x hx

/-- Every open set is a countable union of clopens. -/
theorem perfectlyNormalT1 : PerfectlyNormalSpace Space ∧ T1Space Space := by
  let _ := strongCollectionwise
  let _ := collectionwise_of_strongCollectionwise (X := Space)
  refine ⟨{ closed_gdelta := ?_ }, ⟨fun x ↦ ?_⟩⟩
  · intro F hF
    obtain ⟨B, hB, he⟩ := sigma_clopen hF.isOpen_compl
    rw [← compl_compl F, he, compl_iUnion]
    exact IsGδ.iInter fun n ↦ (hB n).isClosed.isOpen_compl.isGδ
  · have he : ({x} : Set Space) = ⋂ k : ℕ, {y | pre k y = pre k x} := by
      ext y
      refine ⟨fun h ↦ mem_iInter.mpr fun _ ↦ congrArg _ (show y = x from h), fun h ↦ ?_⟩
      have eq : y.coord = x.coord :=
        funext fun n ↦ congrFun (mem_iInter.mp h (n+1)) ⟨n, Nat.lt_succ_self _⟩
      cases x
      cases y
      cases eq
      rfl
    rw [he]
    exact isClosed_iInter fun k ↦ (pre_clopen _ _).isClosed

end Pol

end TopologyByExample
