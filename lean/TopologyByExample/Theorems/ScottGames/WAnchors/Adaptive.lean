/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Passage

/-!
# Why playing the W game on the shrinking pieces fails

At the parent point d one may use any neighbourhood strategy. At each
round one may also prescribe a neighbourhood at every mark, depending on
the entire preceding sequence of states. The reply at d can be selected
from the newly refined piece by any rule depending on the past and this
refinement. Every winning strategy forces convergence of these replies,
but no intersection point of the pieces lies above d.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.WAnchors

theorem Advance.mono {X : Type} [TopologicalSpace X] {U V : X → Set X}
    (hu : ∀ x, U x ⊆ V x) {s t : FCTree X} (h : Advance U s t) : Advance V s t := by
  induction h with
  | mk hr hs hc hk g hm _ ih => exact .mk hr (hs.trans (hu _)) hc hk g hm ih

theorem Advance.small {X : Type} [TopologicalSpace X] {U : X → Set X}
    {s t : FCTree X} (h : Advance U s t) : t.carrier ⊆ U s.point := by
  cases h with
  | mk _ hs _ _ _ _ _ => exact hs

namespace Passage

open ScottGame

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

/-- Refine at all the marks, with a simultaneous open demand at d. -/
theorem State.play (v : State) (U : Space → Set Space) (hu : ∀ x, U x ∈ 𝓝 x)
    {D : Set Space} (hd : D ∈ 𝓝 d) :
    ∃ w : State, Advance U v.tree w.tree ∧ w.tree.carrier ⊆ D := by
  let V x := interior (U x) ∩ interior D
  have hm : d ∈ interior D := mem_interior_iff_mem_nhds.mpr hd
  have he (x) : x ∈ interior (U x) := mem_interior_iff_mem_nhds.mpr (hu x)
  obtain ⟨w, hw⟩ := v.shrink (U := V)
    ⟨he _, specLE_iff_forall_isOpen.mp (Cap.greatest d) _ isOpen_interior hm⟩
    (isOpen_interior.inter isOpen_interior)
    ⟨he _, specLE_iff_forall_isOpen.mp v.above _ isOpen_interior hm⟩
  have hs (x) : V x ⊆ U x := inter_subset_left.trans interior_subset
  have hh : w.tree.carrier ⊆ D := hw.small.trans (inter_subset_right.trans interior_subset)
  exact ⟨w, hw.mono hs, hh⟩

/-- The previously reached state, or the original tree at the first turn. -/
def current (v : State) : (n : ℕ) → (Fin n → State) → State
  | 0, _ => v
  | n + 1, h => h (Fin.last n)

/-- A legal run for arbitrary adaptive choices of moves at d and at all
the marks. The states contain the full information about the pieces. -/
theorem adaptive (start : State)
    (U : (n : ℕ) → (Fin n → State) → Space → Set Space) (hu : ∀ n a x, U n a x ∈ 𝓝 x)
    (D : (n : ℕ) → (Fin n → State) → Set Space) (hd : ∀ n a, D n a ∈ 𝓝 d) :
    ∃ v : ℕ → State,
      (∀ n, Advance (U n (fun i ↦ v i)) (current start n (fun i ↦ v i)).tree (v n).tree ∧
        (v n).tree.carrier ⊆ D n (fun i ↦ v i)) ∧
      (∃ x, ∀ n, x ∈ (v n).tree.carrier) ∧
      ∀ x, (∀ n, x ∈ (v n).tree.carrier) → ¬SpecLE d x := by
  choose f hf hs using fun n a ↦ (current start n a).play (U n a) (hu n a) (hd n a)
  let F (n : ℕ) (a : ∀ i < n, State) := f n fun i ↦ a i i.isLt
  let v := Nat.lt_wfRel.wf.fix F
  have he (n) : v n = f n (fun i ↦ v i) := WellFounded.fix_eq _ _ _
  have h (n) : Advance (U n (fun i ↦ v i)) (current start n (fun i ↦ v i)).tree (v n).tree ∧
      (v n).tree.carrier ⊆ D n (fun i ↦ v i) := by
    rw [he n]
    exact ⟨hf n _, hs n _⟩
  exact ⟨v, h, loses (fun n ↦ (v n).tree) (fun _ ↦ mem_range_self _) fun n ↦
    (h (n + 1)).1.step⟩

/-- Reply rule given the whole history, followed by the just completed refinement. -/
abbrev Reply := (n : ℕ) → (Fin n → State) → State → Space

/-- The point sequence read from a run according to a reply rule. -/
def replies (r : Reply) (v : ℕ → State) (n : ℕ) : Space := r n (fun i ↦ v i) (v n)

/-- Read the replies so far from a finite history of states. -/
def past (r : Reply) (n : ℕ) (a : Fin n → State) (i : Fin n) : Space :=
  r i (fun k ↦ a (Fin.castLE i.isLt.le k)) (a i)

/-- Even reading the play from the successive compact sets by any rule
whatsoever, convergence supplied by a winning strategy does not carry
the order relation to a point of the intersection. -/
theorem plays (start : State)
    (U : (n : ℕ) → (Fin n → State) → Space → Set Space) (hu : ∀ n a x, U n a x ∈ 𝓝 x)
    (r : Reply) (hr : ∀ n a w, r n a w ∈ w.tree.carrier)
    (u : Moves Space) (hm : ∀ n a, u n a ∈ 𝓝 d)
    (hw : ∀ z : ℕ → Space, (∀ n, z n ∈ u n (fun i ↦ z i)) → Tendsto z atTop (𝓝 d)) :
    ∃ v : ℕ → State,
      (∀ n, Advance (U n (fun i ↦ v i)) (current start n (fun i ↦ v i)).tree (v n).tree ∧
        (v n).tree.carrier ⊆ u n (fun i ↦ replies r v i)) ∧
      (∀ n, replies r v n ∈ (v n).tree.carrier) ∧ Tendsto (replies r v) atTop (𝓝 d) ∧
      (∃ x, ∀ n, x ∈ (v n).tree.carrier) ∧
      ∀ x, (∀ n, x ∈ (v n).tree.carrier) → ¬SpecLE d x := by
  obtain ⟨v, h, hl⟩ := adaptive start U hu (fun n a ↦ u n (past r n a)) (fun _ _ ↦ hm _ _)
  exact ⟨v, h, fun n ↦ hr n _ _, hw _ (fun n ↦ (h n).2 (hr n _ _)), hl⟩

/-- In particular the reply can always be the current mark. -/
theorem marked (w : State) : w.tree.point ∈ w.tree.carrier ∧ SpecLE d w.tree.point :=
  ⟨mem_image_of_mem j w.anchor.1, w.above⟩

end Passage

end TopologyByExample.WAnchors
