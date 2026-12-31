/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Chains in images of closed sets force high covering dimension

Let an open map have fibres of size at most one over a dense
set. If the images of disjoint closed sets form a finite chain,
each in the closure of the next, their open neighbourhoods must
have a common point. This bounds the length of such chains in
every finite-dimensional space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} (ho : IsOpenMap f) (hd : Dense {y | (f ⁻¹' {y}).Subsingleton})

include ho hd

theorem intersect_chain {m : ℕ} {E V : Fin (m + 1) → Set X}
    (h₀ : (E 0).Nonempty)
    (hn : ∀ i : Fin m, f '' E i.castSucc ⊆ closure (f '' E i.succ))
    (hv : ∀ i, IsOpen (V i)) (hs : ∀ i, E i ⊆ V i) :
    (⋂ i, V i).Nonempty := by
  have h (i : Fin (m + 1)) : ∃ y ∈ f '' E i, ∀ j ≤ i, y ∈ f '' V j := by
    induction i using Fin.induction with
    | zero =>
      obtain ⟨x, hx⟩ := h₀
      refine ⟨f x, mem_image_of_mem _ hx, fun j hj ↦ ?_⟩
      obtain rfl := Fin.le_zero_iff.mp hj
      exact mem_image_of_mem _ (hs 0 hx)
    | succ i ih =>
      obtain ⟨y, hy, ha⟩ := ih
      obtain ⟨z, hz, he⟩ := mem_closure_iff.mp (hn i hy)
        (⋂ j ∈ Finset.Iic i.castSucc, f '' V j)
        (isOpen_biInter_finset fun _ _ ↦ ho _ (hv _))
        (mem_iInter₂.mpr fun j hj ↦ ha j (Finset.mem_Iic.mp hj))
      refine ⟨z, he, fun j hj ↦ ?_⟩
      rcases hj.eq_or_lt with rfl | hj
      · exact image_mono (hs _) he
      exact mem_iInter₂.mp hz _ (Finset.mem_Iic.mpr (Fin.le_castSucc_iff.mpr hj))
  obtain ⟨y, -, ha⟩ := h (Fin.last _)
  obtain ⟨z, hz, hd'⟩ := hd.inter_open_nonempty (⋂ i, f '' V i)
    (isOpen_iInter_of_finite fun _ ↦ ho _ (hv _))
    ⟨y, mem_iInter.mpr fun i ↦ ha _ (Fin.le_last i)⟩
  obtain ⟨x, -, hx⟩ := mem_iInter.mp hz 0
  refine ⟨x, mem_iInter.mpr fun i ↦ ?_⟩
  obtain ⟨x', hx', he⟩ := mem_iInter.mp hz i
  have : x' = x := hd' he hx
  exact this ▸ hx'

theorem chain_obstruction {n : ℕ} {E : Fin (n + 2) → Set X}
    (h₀ : (E 0).Nonempty) (hc : ∀ i, IsClosed (E i))
    (hdj : Pairwise (Disjoint on E))
    (hn : ∀ i : Fin (n + 1), f '' E i.castSucc ⊆ closure (f '' E i.succ)) :
    ¬ CoveringDimLe X n := by
  intro h
  let U (i : Fin (n + 2)) := (⋃ j : {j // j ≠ i}, E j.val)ᶜ
  have hu (i) : IsOpen (U i) :=
    (isClosed_iUnion_of_finite fun _ ↦ hc _).isOpen_compl
  have hcov : (⋃ i, U i) = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : ∃ i, x ∈ E i
    · obtain ⟨i, hi⟩ := hx
      refine mem_iUnion.mpr ⟨i, fun h ↦ ?_⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp h
      exact disjoint_left.mp (hdj j.property) hj hi
    refine mem_iUnion.mpr ⟨0, fun h ↦ ?_⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    exact hx ⟨j.val, hj⟩
  obtain ⟨V, hv, hsub, hcov', horder⟩ := h _ _ hu hcov
  have hs (i) : E i ⊆ V i := by
    intro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov'.symm ▸ mem_univ x)
    by_cases he : i = j
    · exact he.symm ▸ hj
    exact (hsub j hj (mem_iUnion.mpr ⟨⟨i, he⟩, hx⟩)).elim
  obtain ⟨x, hx⟩ := intersect_chain ho hd h₀ hn hv hs
  have he : {i | x ∈ V i} = univ := eq_univ_of_forall (mem_iInter.mp hx)
  have hbad := horder x
  rw [he, ncard_univ, Nat.card_fin] at hbad
  omega

end TopologyByExample.BoundaryGerms
