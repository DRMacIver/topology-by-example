/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Model

/-!
# Sections avoiding a closed obstacle

At a point on the current frontier all later labels vary continuously, since
their recording vectors vanish. Thus a closed obstacle cuts out a closed
relation between the current label and the freely varying tail. The alphabet
ensures a choice avoiding all those relations at once. The choices need only
be made in the ordinary order of the natural numbers. Including a parameter
space `Z` among the indices makes the choice uniform in this parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

/-- No family of closed relations indexed by the base projects onto precisely
the complement of the distinguished labels. -/
def Avoids (X : Type) {C : Type} [TopologicalSpace C] (B : Set C) : Prop :=
  ∀ R : X → Set (C × (ℕ → C)), (∀ x, IsClosed (R x)) →
    (∀ x c k, (c, k) ∈ R x → c ∉ B) → ∃ c, c ∉ B ∧ ∀ x k, (c, k) ∉ R x

namespace Supports

variable {X C : Type} [TopologicalSpace X] [TopologicalSpace C]
  (s : Supports X) (B : Set C)

private def fill (a : ℕ → ↥Bᶜ) (n : ℕ) (p : C × (ℕ → C)) (j : ℕ) : C :=
  if j < n then (a j).val else if j = n then p.1 else p.2 j

private theorem later {x : X} {n j : ℕ} (hx : x ∈ frontier (s.U n)) (hj : n < j) :
    x ∉ closure (s.U j) :=
  disjoint_left.mp (s.sep n j hj) hx

private theorem before {x : X} {n j : ℕ} (hx : x ∈ frontier (s.U n)) (hj : j < n) :
    x ∉ frontier (s.U j) :=
  fun h ↦ disjoint_left.mp (s.sep j n hj) h (frontier_subset_closure hx)

private theorem continuous_fill (a : ℕ → ↥Bᶜ) {n : ℕ} {x : X}
    (hx : x ∈ frontier (s.U n)) :
    Continuous (fun p ↦ s.point x (fill B a n p)) := by
  classical
  refine continuous_const.prodMk ((continuous_pi fun j ↦ ?_).prodMk (continuous_pi fun j ↦ ?_))
  · unfold fill
    split_ifs
    · exact continuous_const
    · exact continuous_fst
    · exact (continuous_apply j).comp continuous_snd
  · by_cases hj : j < n
    · simp only [fill, ite_eq_left hj]
      exact continuous_const
    have hz : s.d j x = 0 := by
      by_contra hne
      have hmem := (s.nz j x).mp hne
      rcases (le_of_not_gt hj).eq_or_lt with rfl | h
      · exact ((s.op _).frontier_eq ▸ hx : x ∈ closure (s.U _) \ s.U _) |>.2 hmem
      exact s.later hx h (subset_closure hmem)
    simp only [hz, lp.single_zero]
    exact continuous_const

omit [TopologicalSpace C] in
private theorem allowed_fill (a : ℕ → ↥Bᶜ) {n : ℕ} {x : X}
    (hx : x ∈ frontier (s.U n)) {c : C} (hc : c ∈ B) (k : ℕ → C) :
    s.Allowed B x (fill B a n (c, k)) := by
  intro j
  rcases lt_trichotomy j n with h | rfl | h
  · exact ⟨fun _ ↦ by simpa only [fill, ite_eq_left h, mem_compl_iff] using (a j).property,
      fun hj ↦ (s.before hx h hj).elim⟩
  · have hn := hx
    rw [(s.op _).frontier_eq] at hn
    exact ⟨fun hu ↦ (hn.2 hu).elim, fun _ ↦ by simpa [fill] using hc⟩
  · exact ⟨fun hj ↦ (s.later hx h (subset_closure hj)).elim,
      fun hj ↦ (s.later hx h (frontier_subset_closure hj)).elim⟩

variable {Z : Type} [TopologicalSpace Z]

private theorem next_label (ha : Avoids (X × Z) B) {F : Set (Ambient X C × Z)}
    (hf : IsClosed F) (hm : Disjoint F (s.model B ×ˢ univ)) (n : ℕ) (a : ℕ → ↥Bᶜ) :
    ∃ c : ↥Bᶜ, ∀ x ∈ frontier (s.U n), ∀ t : Z, ∀ k : ℕ → C,
      (s.point x (fill B a n (c.val, k)), t) ∉ F := by
  let R (u : X × Z) := {p : C × (ℕ → C) | u.1 ∈ frontier (s.U n) ∧
    (s.point u.1 (fill B a n p), u.2) ∈ F}
  have hR (u : X × Z) : IsClosed (R u) := by
    by_cases hx : u.1 ∈ frontier (s.U n)
    · simp only [R, hx, true_and]
      exact hf.preimage ((s.continuous_fill B a hx).prodMk continuous_const)
    · simp [R, hx]
  obtain ⟨c, hc, h⟩ := ha R hR fun u c k hp hb ↦
    disjoint_left.mp hm hp.2 ⟨⟨s.allowed_fill B a hp.1 hb k, rfl⟩, mem_univ _⟩
  exact ⟨⟨c, hc⟩, fun x hx t k hk ↦ h (x, t) k ⟨hx, hk⟩⟩

/-- Every open neighborhood of the model times the parameter space
contains a continuous section over the base times the parameter space. -/
theorem sections (ha : Avoids (X × Z) B) (F : Set (Ambient X C × Z))
    (hf : IsClosed F) (hm : Disjoint F (s.model B ×ˢ univ)) :
    ∃ f : X × Z → Ambient X C × Z, Continuous f ∧ (∀ u, ((f u).1.1, (f u).2) = u) ∧
      ∀ u, f u ∉ F := by
  classical
  obtain ⟨c, hc, -⟩ := ha (fun _ ↦ ∅) (fun _ ↦ isClosed_empty) (by simp)
  choose next hn using s.next_label B ha hf hm
  let a : ℕ → ℕ → ↥Bᶜ := Nat.rec (fun _ ↦ ⟨c, hc⟩) fun n prev ↦
    Function.update prev n (next n prev)
  have stable (j n : ℕ) (h : j < n) : a n j = next j (a j) := by
    induction n with
    | zero => omega
    | succ n ih =>
      change Function.update (a n) n (next n (a n)) j = _
      rcases (Nat.le_of_lt_succ h).eq_or_lt with rfl | h'
      · exact Function.update_self ..
      · rw [Function.update_of_ne h'.ne, ih h']
  let z : ℕ → C := fun n ↦ (next n (a n)).val
  refine ⟨fun u ↦ (s.point u.1 z, u.2),
    ((s.continuous_point z).comp continuous_fst).prodMk continuous_snd, fun _ ↦ rfl, ?_⟩
  rintro ⟨x, t⟩ hx
  by_cases he : ∃ n, x ∈ frontier (s.U n)
  · obtain ⟨n, hu⟩ := he
    have heq : fill B (a n) n ((next n (a n)).val, z) = z := by
      funext j
      unfold fill
      split_ifs with h h
      · exact congrArg Subtype.val (stable j n h)
      · subst j
        rfl
      · rfl
    exact hn n (a n) x hu t z (by rwa [heq])
  · exact disjoint_left.mp hm hx ⟨⟨fun n ↦ ⟨fun _ ↦ (next n (a n)).property,
      fun hu ↦ (he ⟨n, hu⟩).elim⟩, rfl⟩, mem_univ _⟩

end Supports

end TopologyByExample.OpenProblems.DimensionGap
