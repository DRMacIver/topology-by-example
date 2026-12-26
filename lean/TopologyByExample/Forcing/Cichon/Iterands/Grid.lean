/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Iterands.GridLayer

/-!
# Limits in a matrix iteration

Only the finitely many shared coordinates need local hypotheses. The grid
they determine is finite even when the full set of coordinates is unbounded
in either direction. Its last window gives an ultralimit on the full
completion with an explicit basic lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I L A R : Type u} [Zero L] [LinearOrder A] [WellFoundedLT A] [LinearOrder R]
variable {D : Schedule I A R}

namespace Grid

theorem layer_exists (E : Engine D.layout L) (p : ℕ → Assignment I L) (r : Finset I)
    (hdis : Rooted p r) (hlim : ∀ i ∈ r, Good E p i) (a : ℕ) :
    ∃ q, Nonempty (Layer E p q (cut D r a) (Finset.range (r.card + 1))) := by
  induction a with
  | zero =>
    rw [cut_zero]
    exact ⟨0, empty_layer E p _⟩
  | succ a ih =>
    obtain ⟨q, ⟨F⟩⟩ := ih
    exact advance hdis hlim F

theorem limit (E : Engine D.layout L) (p : ℕ → Assignment I L) (r : Finset I)
    (hdis : Rooted p r) (hlim : ∀ i ∈ r, Good E p i) :
    ∃ (q : Assignment I L) (T : Ultra (E.Val ⊤)),
      E.basic ⊤ q ≤ T (fun n => E.basic ⊤ (p n)) := by
  obtain ⟨q, ⟨F⟩⟩ := layer_exists E p r hdis hlim (r.card + 1)
  rw [← cut_full D r]
  exact ⟨q, F.limit r.card, F.bound r.card (Finset.mem_range.mpr (Nat.lt_succ_self _))⟩

end Grid

/-- Given local limits on a finite root and pairwise disjoint supports
outside it, a single assignment witnesses a limit on the whole matrix. -/
theorem matrix_limit (E : Engine D.layout L) (p : ℕ → Assignment I L) (r : Set I)
    (hr : r.Finite) (hdis : ∀ m n : ℕ, m ≠ n → (p m).supp ∩ (p n).supp ⊆ r)
    (hlim : ∀ i ∈ r, ∀ T : Ultra (E.Val (D.layout.before i)), ∃ l, ∀ b,
      (E.atStep i).rel b l ≤ T (fun n => ⨆ c, (E.atStep i).rel c b ⊓ (E.atStep i).rel c (p n i))) :
    ∃ (q : Assignment I L) (T : Ultra (E.Val ⊤)),
      E.basic ⊤ q ≤ T (fun n => E.basic ⊤ (p n)) := by
  refine Grid.limit E p hr.toFinset ?_ ?_
  · intro m n hmn i hi hm hn
    exact hi (hr.mem_toFinset.mpr (hdis m n hmn ⟨hm, hn⟩))
  · exact fun i hi => hlim i (hr.mem_toFinset.mp hi)

end TopologyByExample.Forcing.Preparation.Engine
