/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsConstruction

/-!
# A closed discrete set misses almost all tuples

The limit of each coordinate sequence of a test belongs to its own
block. A closed discrete subspace misses the sequence eventually,
provided each member is represented only once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DiamondRows

open Tsaban

namespace Run

variable (C : Run) {I : Set Ω}

private theorem finite_hits (hi : InjOn C.x I)
    (hc : IsClosed ((Subtype.val : C.Space → Cantor) ⁻¹' (C.x '' I)))
    (hd : IsDiscrete ((Subtype.val : C.Space → Cantor) ⁻¹' (C.x '' I)))
    {s : ℕ → Ω} (hs : Function.Injective s) {p : C.Space}
    (ht : Tendsto (fun n ↦ C.x (s n)) atTop (𝓝 p.val)) : {n | s n ∈ I}.Finite := by
  let D : Set C.Space := Subtype.val ⁻¹' (C.x '' I)
  have h : IsClosed (D \ {p}) := isClosed_of_subset_discrete_closed sdiff_subset hd hc
  have hp : p ∈ (D \ {p})ᶜ := fun h ↦ h.2 rfl
  have hv : Tendsto (fun n ↦ (⟨C.x (s n), mem_range_self _⟩ : C.Space)) atTop (𝓝 p) :=
    tendsto_subtype_rng.mpr ht
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hv.eventually (h.isOpen_compl.mem_nhds hp))
  have eq (n) (hn : N ≤ n) (hm : s n ∈ I) : C.x (s n) = p.val := by
    have he : (⟨C.x (s n), mem_range_self _⟩ : C.Space) = p :=
      Classical.byContradiction fun he ↦ hN n hn ⟨mem_image_of_mem C.x hm, he⟩
    exact congrArg Subtype.val he
  by_contra hinf
  obtain ⟨n, hn, h₁⟩ := Set.Infinite.exists_gt hinf N
  obtain ⟨k, hk, h₂⟩ := Set.Infinite.exists_gt hinf n
  exact h₂.ne (hs (hi hn hk ((eq n h₁.le hn).trans (eq k (h₁.trans h₂).le hk).symm)))

/-- No active test can have infinitely many tuples meeting a set of
representatives of a closed discrete subspace. -/
theorem avoids (hi : InjOn C.x I)
    (hc : IsClosed ((Subtype.val : C.Space → Cantor) ⁻¹' (C.x '' I)))
    (hd : IsDiscrete ((Subtype.val : C.Space → Cantor) ⁻¹' (C.x '' I)))
    {b : Ω} {T : Test} (ht : (C.blocks b).test = some T) : T.Avoids I := by
  obtain ⟨-, -, v, hv, he, hp⟩ := (C.legal b).valid T ht
  have hm (n) : v n ∈ T.family := he ▸ mem_range_self n
  have hf (i : Fin T.m) : {n | v n i ∈ I}.Finite := by
    refine C.finite_hits hi hc hd (p := ⟨_, C.mem b i⟩) (s := fun n ↦ v n i) ?_ (hp i)
    intro j k hj
    by_contra hne
    exact disjoint_left.mp (T.disj (hm j) (hm k) (hv.ne hne)) (mem_range_self i)
      ⟨i, hj.symm⟩
  refine ((finite_iUnion hf).image v).subset ?_
  rintro t ⟨ht, hn⟩
  obtain ⟨n, rfl⟩ := (show t ∈ range v by rwa [he])
  obtain ⟨_, ⟨i, rfl⟩, h⟩ := not_disjoint_iff.mp hn
  exact mem_image_of_mem _ (mem_iUnion.mpr ⟨i, h⟩)

/-- Under Lindelöfness the assignment omitting each representative label
has no closed discrete kernel. -/
theorem notD_of_lindelof (hl : LindelofSpace C.Space) : ¬ VanDouwenDSpace C.Space := by
  refine not_vanDouwenDSpace_of_contains_closed_discrete C.x C.below hl ?_
  intro I hI hi hc hd
  obtain ⟨a, ha, he⟩ := C.schedule.support_guess hI
  obtain ⟨u, hu, hs⟩ := admits_of_avoids (previous fun b (_ : b < a) ↦ C.legal b) ha
    (fun _ _ _ ht ↦ C.avoids hi hc hd ht)
  have hp := (C.legal a).prescribe (congrArg Prod.fst he) ⟨u, hu, by rw [he]; exact hs⟩
  rw [he] at hp
  exact ⟨_, C.mem a 0, fun _ h ↦ hp h⟩

end Run

end TopologyByExample.DiamondRows
