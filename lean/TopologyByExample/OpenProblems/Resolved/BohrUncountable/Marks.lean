/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrUncountable.Grid

/-!
# A marked sequence after translation

Translate by the terminal point and use one marker for each consecutive
pair. With the pair absent the original separation gives its value.
With the pair present the local test at its first summand gives the
other value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

open BohrEmbedding

variable {A I D : Type} [AddCommGroup D] {f : D → Two I}

theorem mark [Uncountable A] (hD : ∀ x : D, 4 • x = 0) (hf : Matches f)
    {u : A → D} {t : A → I} {L : A → AddSubgroup D} (h : Separate f u t L) :
    ∃ (r : A) (s : ℕ → A) (P : ℕ → AddSubgroup D),
      Marks (fun x ↦ f (u r + x)) (fun m ↦ u (s (2 * m)) - u (s (2 * m + 1)))
        (fun n ↦ t (s (2 * n))) P := by
  obtain ⟨r, s, P, hs, hr, hp, ht, he⟩ := grid hD hf u t
  let i (n) := s (2 * n)
  let j (n) := s (2 * n + 1)
  let w (n) := u (i n) - u (j n)
  have hoff (n x) (hx : x ∈ L (i n)) :
      f (u r + x) (t (i n)) = f 0 (t (i n)) :=
    h.fixed _ _ ((L (i n)).add_mem (h.other _ _ (hr _)) hx)
  have hon (n x) (hx : x ∈ P n) :
      f (u r + (w n + x)) (t (i n)) = f (u (i n)) (t (i n)) := by
    rw [show u r + (w n + x) = u (i n) + (u r - u (j n) + x) from by unfold w; abel]
    exact he _ _ ((P n).add_mem (ht n) hx)
  have h₀ (n) : f (u r + 0) (t (i n)) = f 0 (t (i n)) := hoff n _ (L _).zero_mem
  have h₁ (n) : f (u r + w n) (t (i n)) = f (u (i n)) (t (i n)) := by
    simpa only [add_zero] using hon n _ (P _).zero_mem
  refine ⟨r, s, fun n ↦ L (i n) ⊓ P n, fun n ↦ ?_, fun n m hnm ↦ ?_, fun n x hx ↦ ?_⟩
  · exact fun e ↦ h.changes _ ((h₁ n).symm.trans (e.trans (h₀ n)))
  · exact ⟨(L _).sub_mem (h.other _ _ (fun e ↦ by have := hs e; omega))
      (h.other _ _ (fun e ↦ by have := hs e; omega)), hp n m hnm⟩
  exact ⟨(hoff n _ hx.1).trans (h₀ n).symm, (hon n _ hx.2).trans (h₁ n).symm⟩

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
