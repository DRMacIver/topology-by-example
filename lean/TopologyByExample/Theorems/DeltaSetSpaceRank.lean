/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpace
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Tactic.TypeStar

/-!
# Natural-valued bounds in Δ-spaces

An arbitrary natural-valued map is bounded above pointwise by one
with closed sublevels. This forces all point closures to be finite.
The converse holds in Alexandrov spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace
variable {X : Type*} [TopologicalSpace X]

/-- Characterization by pointwise majorants with closed lower level sets. -/
theorem iff_majorants : DeltaSetSpace X ↔
    ∀ f : X → ℕ, ∃ g : X → ℕ, (∀ x, f x ≤ g x) ∧ ∀ n, IsClosed {x | g x ≤ n} := by
  classical
  constructor
  · intro h f
    obtain ⟨F, hf, he⟩ := iff_closed_covers.mp h (fun n ↦ {x | f x ≤ n})
      (fun _ _ h _ hx ↦ le_trans hx h) (eq_univ_of_forall fun x ↦
        mem_iUnion.mpr ⟨f x, le_refl (f x)⟩)
    have hm (x : X) : ∃ i, x ∈ F i := mem_iUnion.mp (he.symm.subset (mem_univ x))
    let g (x : X) := Nat.find (hm x)
    refine ⟨g, fun x ↦ (hf (g x)).2 (Nat.find_spec (hm x)), fun n ↦ ?_⟩
    have heq : {x | g x ≤ n} = ⋃ i ≤ n, F i := by
      ext x
      refine ⟨fun hx ↦ mem_iUnion₂.mpr ⟨g x, hx, Nat.find_spec (hm x)⟩, fun hx ↦ ?_⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
      exact (Nat.find_min' (hm x) hxi).trans hi
    rw [heq]
    exact (finite_Iic n).isClosed_biUnion (f := F) (fun i _ ↦ (hf i).1)
  refine fun h ↦ iff_closed_covers.mpr fun H hm he ↦ ?_
  have hn (x : X) : ∃ n, x ∈ H n := mem_iUnion.mp (he.symm.subset (mem_univ x))
  choose f hf using hn
  obtain ⟨g, hg, hc⟩ := h f
  exact ⟨fun n ↦ {x | g x ≤ n}, fun n ↦ ⟨hc n,
    fun x hx ↦ hm ((hg x).trans hx) (hf x)⟩,
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨g x, le_refl (g x)⟩⟩

/-- Every singleton has finite closure. -/
theorem finite_closure (h : DeltaSetSpace X) (x : X) : (closure {x}).Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding _ hinf
  obtain ⟨f, hf⟩ := (Subtype.val_injective.comp e.injective).hasLeftInverse
  obtain ⟨g, hfg, hc⟩ := iff_majorants.mp h f
  have hb : closure {x} ⊆ {y | g y ≤ g x} :=
    closure_minimal (singleton_subset_iff.mpr (le_refl (g x))) (hc (g x))
  have hbound (n : ℕ) : n ≤ g x :=
    (hf n).symm.le.trans ((hfg _).trans (hb (e n).property))
  exact Nat.not_succ_le_self _ (hbound (g x + 1))

/-- On an Alexandrov space finite singleton closures suffice. -/
theorem of_finite_closure [AlexandrovDiscrete X] (h : ∀ x : X, (closure {x}).Finite) :
    DeltaSetSpace X := by
  classical
  refine iff_majorants.mpr fun f ↦ ?_
  have hm (x : X) : ∃ n, ∀ y ∈ closure ({x} : Set X), f y ≤ n := by
    obtain ⟨n, hn⟩ := ((h x).image f).bddAbove
    exact ⟨n, fun _ hy ↦ hn (mem_image_of_mem f hy)⟩
  let g (x : X) := Nat.find (hm x)
  have hfg (x : X) : f x ≤ g x := Nat.find_spec (hm x) x (subset_closure rfl)
  refine ⟨g, hfg, fun n ↦ isOpen_compl_iff.mp
    (isOpen_iff_forall_specializes.mpr fun x y hxy hy hx ↦ hy ?_)⟩
  exact le_trans (Nat.find_min' (hm y) (m := g x) fun z hz ↦
    Nat.find_spec (hm x) z (hxy.closure_subset hz)) hx

end TopologyByExample.DeltaSetSpace
