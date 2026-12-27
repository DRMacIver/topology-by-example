/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Subqueries

/-!
# Absoluteness for a selected formula and its witness choices

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

variable {T : Type} [LinearOrder T] {M : Frame T} {H : Set T} {D : ℕ → Query}

/-- The selected predicate has the same truth value on old tuples after
restricting the domain of quantification. -/
def Stable (M : Frame T) (H : Set T) (q : Query) : Prop :=
  ∀ v, Inside H v → (q.eval M v ↔ q.eval (M.on H) v)

theorem ClosedFor.stable [WellFoundedLT T] (h : ClosedFor M D H) (hs : H ⊆ M.carrier)
    {q : Query} (hd : q.parts ⊆ range D) : Stable M H q := by
  intro v hv
  induction q generalizing v with
  | relation | less | equal | name => rfl
  | subst l q ih => exact ih (fun _ ha ↦ hd (Or.inr ha)) _ (hv.select l)
  | neg q ih => exact not_congr (ih (fun _ ha ↦ hd (Or.inr ha)) _ hv)
  | conj q r ih jh =>
    exact and_congr (ih (fun _ ha ↦ hd (Or.inl (Or.inr ha))) _ hv)
      (jh (fun _ ha ↦ hd (Or.inr (Or.inr ha))) _ hv)
  | any q ih =>
    exact exists_congr fun i ↦
      ih i (fun _ ha ↦ hd (mem_iUnion.mpr ⟨i, Or.inr ha⟩)) _ hv
  | ex q ih =>
    obtain ⟨j, hj⟩ := hd (show q ∈ insert q q.parts from mem_insert _ _)
    have hs' := ih (fun _ ha ↦ hd (Or.inr ha))
    constructor
    · rintro ⟨x, hx, he⟩
      have hh : (D j).eval M (splice 0 v [x]) := by simpa [hj, splice] using he
      obtain ⟨z, hz, he'⟩ := first_exists (M := M) (q := D j)
        (show Inside M.carrier [x] by simp [hx]) hh
      obtain ⟨y, rfl⟩ := List.length_eq_one_iff.mp hz
      have hy := (inside_cons.mp (h j _ _ _ hv he')).1
      refine ⟨y, hy, (hs' _ (inside_cons.mpr ⟨hy, hv⟩)).mp ?_⟩
      simpa [hj, splice] using he'.holds
    · rintro ⟨x, hx, he⟩
      exact ⟨x, hs hx, (hs' _ (inside_cons.mpr ⟨hx, hv⟩)).mpr he⟩

end TopologyByExample.Approachability
