/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Sapirovskii.Dyadic
public import TopologyByExample.Theorems.GridProperties

/-!
# A non-scattered compact Hausdorff space maps onto the square

Inside a nonempty perfect set, split each closed perfect piece into two disjoint nonempty
perfect subsets. The closed sets collecting each bit at each depth form a countable dyadic
system. The dyadic mapping theorem yields a continuous map onto the Hilbert cube.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.DiscreteSelection

/-- The classical square-image characterization, in the direction needed for the game. -/
theorem exists_square_of_not_scattered {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (hX : ¬ScatteredSpace X) :
    ∃ p : X → unitInterval × unitInterval, Continuous p ∧ Surjective p := by
  classical
  rw [scatteredSpace_iff] at hX
  push Not at hX
  obtain ⟨S, hS, hne⟩ := hX
  let Cell := {s : Set X // Perfect s ∧ s.Nonempty}
  let root : Cell := ⟨closure S, hS.perfect_closure, hne.mono subset_closure⟩
  have branch (s : Cell) : ∃ l r : Cell,
      l.val ⊆ s.val ∧ r.val ⊆ s.val ∧ Disjoint l.val r.val := by
    obtain ⟨l, r, ⟨hl, hln, hls⟩, ⟨hr, hrn, hrs⟩, hd⟩ := s.property.1.splitting s.property.2
    exact ⟨⟨l, hl, hln⟩, ⟨r, hr, hrn⟩, hls, hrs, hd⟩
  choose L R hL hR hd using branch
  let child (s : Cell) (b : Bool) := if b then R s else L s
  let A : ℕ → Cell → Bool → Set X := Nat.rec (fun s b ↦ (child s b).val)
    (fun _ prev s b ↦ prev (L s) b ∪ prev (R s) b)
  have closed (n : ℕ) (s : Cell) (b : Bool) : IsClosed (A n s b) := by
    induction n generalizing s with
    | zero => exact (child s b).property.1.isClosed
    | succ n ih => exact (ih (L s)).union (ih (R s))
  have sub (n : ℕ) (s : Cell) (b : Bool) : A n s b ⊆ s.val := by
    induction n generalizing s with
    | zero => cases b <;> first | exact hL s | exact hR s
    | succ n ih => exact union_subset ((ih _).trans (hL s)) ((ih _).trans (hR s))
  have dis (n : ℕ) (s : Cell) : Disjoint (A n s false) (A n s true) := by
    induction n generalizing s with
    | zero => exact hd s
    | succ n ih =>
      refine disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨ih _, ?_⟩,
        disjoint_union_right.mpr ⟨?_, ih _⟩⟩
      · exact (hd s).mono (sub _ _ _) (sub _ _ _)
      · exact (hd s).symm.mono (sub _ _ _) (sub _ _ _)
  have realize (b : ℕ → Bool) : ∃ x, ∀ n, x ∈ A n root (b n) := by
    let p : ℕ → Cell := Nat.rec root (fun n s ↦ child s (b n))
    have dec (n : ℕ) : (p (n + 1)).val ⊆ (p n).val := by
      cases hb : b n
      · simpa [p, child, hb] using hL (p n)
      · simpa [p, child, hb] using hR (p n)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ (p n).val) dec (fun n ↦ (p n).property.2) (p 0).property.1.isClosed.isCompact
      (fun n ↦ (p n).property.1.isClosed)
    have aux (k n : ℕ) : x ∈ A k (p n) (b (n + k)) := by
      induction k generalizing n with
      | zero => exact mem_iInter.mp hx (n + 1)
      | succ k ih =>
        have hh := ih (n + 1)
        rw [show n + 1 + k = n + (k + 1) by omega] at hh
        cases hb : b n
        · exact Or.inl (by simpa [p, child, hb] using hh)
        · exact Or.inr (by simpa [p, child, hb] using hh)
    exact ⟨x, fun n ↦ by simpa [p] using aux n 0⟩
  have system : Sapirovskii.IsDyadicSystem (fun n ↦ A n root false) (fun n ↦ A n root true) := by
    refine ⟨fun n ↦ closed _ _ _, fun n ↦ closed _ _ _, fun n ↦ dis _ _, fun F G h ↦ ?_⟩
    obtain ⟨x, hx⟩ := realize (fun n ↦ decide (n ∈ G))
    refine ⟨x, mem_iInter₂.mpr (fun n hn ↦ ?_), mem_iInter₂.mpr (fun n hn ↦ ?_)⟩
    · simpa [Finset.disjoint_left.mp h hn] using hx n
    · simpa [hn] using hx n
  obtain ⟨g, hg, hs⟩ := system.exists_continuous_surjective_cube
  refine ⟨fun x ↦ (g x 0, g x 1),
    ((continuous_apply 0).comp hg).prodMk ((continuous_apply 1).comp hg), fun ⟨a, b⟩ ↦ ?_⟩
  obtain ⟨x, hx⟩ := hs (fun i ↦ if i = 0 then a else b)
  exact ⟨x, by simp [hx]⟩

end TopologyByExample.OpenProblems.Solutions.DiscreteSelection
