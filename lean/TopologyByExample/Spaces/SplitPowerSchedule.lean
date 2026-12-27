/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerAdvance

/-!
# A schedule covering the two dense sets

Every step protects the coordinates whose time has arrived.
The source and target requests together determine the required
image of the first dense set under any pointwise limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

variable {X J : Type} [TopologicalSpace X] {T : Tests X J} {c : Control T}
  {W D E : Set X} {P : X → X → Prop}

namespace Match

/-- A source point or target point already covered by the partial match. -/
def Done (s : Match c W D E P) : (D ⊕ E) → Prop
  | .inl x => x.val ∈ s.K
  | .inr y => y.val ∈ s.h '' s.K

theorem step [T1Space X] (s : Match c W D E P) (n : ℕ)
    (hd : D ⊆ c.H) (he : E ⊆ c.H) (ho : IsOpen W) (hw : D ⊆ W) (hv : E ⊆ W)
    (hp : Flexible W D E P) (hq : Flexible W E D (fun x y ↦ P y x)) (u : D ⊕ E) :
    ∃ t, Next n s t ∧ t.Done u := by
  rcases u with x | y
  · exact s.forward n hd he ho hw hp x.property
  obtain ⟨t, ht, hy⟩ := s.flip.forward n he hd ho hv hq y.property
  exact ⟨t.flip, ht.of_flip, t.h y.val, mem_image_of_mem _ hy, t.h.symm_apply_apply _⟩

theorem run [T1Space X] (hn : D.Nonempty)
    (hd : D ⊆ c.H) (he : E ⊆ c.H) (ho : IsOpen W) (hw : D ⊆ W) (hv : E ⊆ W)
    (hp : Flexible W D E P) (hq : Flexible W E D (fun x y ↦ P y x))
    (hc : D.Countable) (hc' : E.Countable) :
    ∃ s : ℕ → Match c W D E P, (∀ n, Next n (s n) (s (n + 1))) ∧
      (∀ x ∈ D, ∃ n, x ∈ (s n).K) ∧ ∀ y ∈ E, ∃ n, y ∈ (s n).h '' (s n).K := by
  have : Countable D := hc
  have : Countable E := hc'
  have : Nonempty D := hn.to_subtype
  obtain ⟨u, hu⟩ := exists_surjective_nat (D ⊕ E)
  choose b hb ht using fun (s : Match c W D E P) n ↦ s.step n hd he ho hw hv hp hq (u n)
  let s : ℕ → Match c W D E P :=
    Nat.rec (motive := fun _ ↦ Match c W D E P) (start c W D E P) (fun n t ↦ b t n)
  have done (j : D ⊕ E) : ∃ n, (s n).Done j := by
    obtain ⟨n, rfl⟩ := hu j
    exact ⟨n + 1, ht (s n) n⟩
  exact ⟨s, fun n ↦ hb (s n) n, fun x hx ↦ done (.inl ⟨x, hx⟩),
    fun y hy ↦ done (.inr ⟨y, hy⟩)⟩

end Match

end TopologyByExample.SplitPower
