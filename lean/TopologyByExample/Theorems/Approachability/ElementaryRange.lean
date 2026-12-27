/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CoverQuery

/-!
# An elementary substructure containing the domain of a surjection

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

variable {H : Set (Record L)} {p : List (Record L)} {q : Query}

omit [WellFoundedLT L] in
theorem elementary_range (h : Elementary (prior f g) H) (hs : H ⊆ Iio (mark g))
    (ha : mark a ∈ H) (hm : mark m ∈ H) (hp : Inside H p)
    (he : ∀ y ∈ keys a, y ∈ H → ∃ x ∈ keys m, q.eval (prior f g) (x :: y :: p)) :
    ∀ y ∈ keys a, ∃ x ∈ keys m, q.eval (prior f g) (x :: y :: p) := by
  let M := prior f g
  let P y := y ∈ keys a ∧ ¬∃ x ∈ keys m, q.eval M (x :: y :: p)
  let u := mark a :: mark m :: p
  let v := variableOf M :: constants M.carrier u
  have hr : Reads (fun _ ↦ M) v (fun i ↦ P i.val) := by
    have ha' : (fun _ : M.carrier ↦ mark a) ∈ v := by simp [v, u, constants]
    have hm' : (fun _ : M.carrier ↦ mark m) ∈ v := by simp [v, u, constants]
    have hi : constants M.carrier p ⊆ v := fun _ h ↦
      List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ h))
    have hx : variableOf M ∈ v := List.mem_cons_self
    exact (read_keys f g ha' hx).and
      (read_covered f q (mark_lt_mark.mp (hs hm)) hm' hx hi).neg
  intro y hy
  by_contra hn
  have hi : Inside H u := inside_cons.mpr ⟨ha, inside_cons.mpr ⟨hm, hp⟩⟩
  have ht : y < mark g := lt_of_le_of_lt (keys_below hy) (hs ha)
  obtain ⟨w, hw, hw', h'⟩ := h.witness hs hi (P := P) hr ht ⟨hy, hn⟩
  exact h' (he _ hw' hw)

omit [WellFoundedLT L] in
theorem elementary_onto (h : Elementary (prior f g) H) (hs : H ⊆ Iio (mark g))
    (ha : mark a ∈ H) (hm : mark m ∈ H) (hk : keys m ⊆ H) (hp : Inside H p)
    (he : ∀ y ∈ keys a, y ∈ H → ∃ x ∈ keys m, q.eval (prior f g) (x :: y :: p))
    (hu : ∀ x ∈ keys m, ∃ z ∈ H, ∀ y ∈ H, q.eval (prior f g) (x :: y :: p) → y = z) :
    keys a ⊆ H := by
  intro y hy
  let M := prior f g
  obtain ⟨x, hx, hxy⟩ := elementary_range h hs ha hm hp he y hy
  obtain ⟨z, hz, he'⟩ := hu x hx
  have ht : y < mark g := lt_of_le_of_lt (keys_below hy) (hs ha)
  let v := variableOf M :: constants M.carrier (x :: p)
  let P w := q.eval M (x :: w :: p)
  have hr : Reads (fun _ ↦ M) v (fun i ↦ P i.val) := by
    have hw : (fun _ ↦ x) :: variableOf M :: constants M.carrier p ⊆ v := by
      simp [v, constants]
    exact (read_query q hw).congr fun _ ↦ by rw [values_cons, values_cons, values_constants]; rfl
  have hg := h.unique hs (inside_cons.mpr ⟨hk hx, hp⟩) (P := P) hr ht hxy hz he'
  exact hg.symm ▸ hz

end TopologyByExample.Approachability
