/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchSeparation
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Clopen separators on the tree of rows

To separate two zero sets, give a row a colour according to which
set it approaches. If neither side is forced, inherit the colour of
the preceding row. On every branch at least one instruction eventually
ceases to occur, so the colours stabilize.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.BranchRows

open Space

private theorem stabilize {P : ℕ → Prop} (h : ∀ᶠ n in atTop, P n → P (n + 1)) :
    (∀ᶠ n in atTop, P n) ∨ ∀ᶠ n in atTop, ¬ P n := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  by_cases h : ∃ n ≥ N, P n
  · obtain ⟨n, hn, hp⟩ := h
    refine Or.inl (eventually_atTop.mpr ⟨n, fun m hm ↦ ?_⟩)
    induction m, hm using Nat.le_induction with
    | base => exact hp
    | succ m hm ih => exact hN m (hn.trans hm) ih
  exact Or.inr (eventually_atTop.mpr ⟨N, fun n hn hp ↦ h ⟨n, hn, hp⟩⟩)

private def mark (U : Set Space) (x : ℕ → Bool) (n : ℕ) : Prop :=
  ∀ᶠ k in atTop, row x n k ∈ U

private def red (U V : Set Space) (x : ℕ → Bool) : ℕ → Prop
  | 0 => mark U x 0
  | n + 1 => mark U x (n + 1) ∨ (red U V x n ∧ ¬ mark V x (n + 1))

private theorem red_prefix {x y : ℕ → Bool} {n : ℕ} (U V : Set Space)
    (h : ∀ i < n, y i = x i) : red U V y n ↔ red U V x n := by
  induction n with
  | zero => simp only [red, mark, row_eq h]
  | succ n ih =>
    rw [red, red, ih (fun i hi ↦ h i (Nat.lt_succ_of_lt hi))]
    simp only [mark, row_eq h]

private theorem no_marks {U : Set Space} {x : ℕ → Bool} (h : tip x ∉ closure U) :
    ∀ᶠ n in atTop, ¬ mark U x n := by
  apply ((isOpen_iff _).mp isClosed_closure.isOpen_compl x h).mono
  intro n hn hm
  obtain ⟨k, hk, hk'⟩ := (hn.and hm).exists
  exact hk (subset_closure hk')

private theorem stable {U V : Set Space} (h : Disjoint (closure U) (closure V)) (x : ℕ → Bool) :
    (∀ᶠ n in atTop, red U V x n) ∨ ∀ᶠ n in atTop, ¬ red U V x n := by
  by_cases hx : tip x ∈ closure U
  · obtain ⟨N, hn⟩ := eventually_atTop.mp (no_marks (disjoint_left.mp h hx))
    refine stabilize (eventually_atTop.mpr ⟨N, fun n hN hr ↦ ?_⟩)
    rw [red]
    exact Or.inr ⟨hr, hn _ (hN.trans (Nat.le_succ n))⟩
  · obtain ⟨N, hn⟩ := eventually_atTop.mp (no_marks hx)
    have hs : (∀ᶠ n in atTop, ¬ red U V x n) ∨ ∀ᶠ n in atTop, ¬ ¬ red U V x n := by
      refine stabilize (eventually_atTop.mpr ⟨N, fun n hN hr he ↦ ?_⟩)
      rw [red] at he
      exact hr (he.resolve_left (hn _ (hN.trans (Nat.le_succ n)))).1
    exact hs.symm.imp_left (fun he ↦ he.mono fun _ ↦ not_not.mp)

private def colored (U V : Set Space) : Space → Prop
  | tip x => ∀ᶠ n in atTop, red U V x n
  | dot a => red U V (bit (dot a)) a.1.1

private theorem colored_row (U V : Set Space) (x : ℕ → Bool) (n k : ℕ) :
    colored U V (row x n k) ↔ red U V x n :=
  red_prefix U V (y := bit (row x n k)) fun _ hi ↦ bit_row hi x k

/-- Closed sets with neighbourhoods having disjoint closures are
separated by a clopen set. -/
theorem clopen_of_disjoint_closures {A B U V : Set Space} (ha : IsClosed A) (hb : IsClosed B)
    (hu : IsOpen U) (hv : IsOpen V) (hau : A ⊆ U) (hbv : B ⊆ V)
    (hd : Disjoint (closure U) (closure V)) :
    ∃ C : Set Space, IsClopen C ∧ A ⊆ C ∧ B ⊆ Cᶜ := by
  have dis := hd.mono (hau.trans subset_closure) (hbv.trans subset_closure)
  let C := A ∪ {z | colored U V z ∧ z ∉ B}
  have ac : A ⊆ C := subset_union_left
  have bc : B ⊆ Cᶜ := fun _ h h' ↦ h'.elim (fun he ↦ disjoint_left.mp dis he h) (fun he ↦ he.2 h)
  have hred (x) (hx : tip x ∈ A) : ∀ᶠ n in atTop, red U V x n := by
    filter_upwards [(isOpen_iff _).mp hu x (hau hx)] with n hn
    cases n with
    | zero => exact hn
    | succ n => exact Or.inl hn
  have hblue (x) (hx : tip x ∈ B) : ∀ᶠ n in atTop, ¬ red U V x n := by
    have hmiss : tip x ∉ closure U := disjoint_left.mp hd.symm (subset_closure (hbv hx))
    filter_upwards [(isOpen_iff _).mp hv x (hbv hx), no_marks hmiss] with n hn hm
    cases n with
    | zero => exact hm
    | succ n => exact fun he ↦ ((he.resolve_left hm).2 hn)
  refine ⟨C, ⟨isOpen_compl_iff.mp ((isOpen_iff _).mpr ?_), (isOpen_iff _).mpr ?_⟩, ac, bc⟩
  · intro x hx
    have ha' : tip x ∉ A := fun h ↦ hx (ac h)
    have he : ∀ᶠ n in atTop, ¬ red U V x n := by
      rcases stable hd x with h | h
      · by_cases hxb : tip x ∈ B
        · exact hblue x hxb
        exact (hx (Or.inr ⟨h, hxb⟩)).elim
      · exact h
    filter_upwards [he, (isOpen_iff _).mp ha.isOpen_compl x ha'] with n hn hn'
    exact hn'.mono fun k hk h ↦ h.elim hk (fun h ↦ hn ((colored_row U V x n k).mp h.1))
  · intro x hx
    have hb' : tip x ∉ B := fun h ↦ bc h hx
    have he : ∀ᶠ n in atTop, red U V x n := hx.elim (hred x) fun h ↦ h.1
    filter_upwards [he, (isOpen_iff _).mp hb.isOpen_compl x hb'] with n hn hn'
    exact hn'.mono fun k hk ↦ Or.inr ⟨(colored_row U V x n k).mpr hn, hk⟩

instance : StronglyZeroDimensionalSpace Space where
  out A B ha hb hd := by
    have ha' := ha.isClosed
    have hb' := hb.isClosed
    obtain ⟨f, hf, he⟩ := ha
    obtain ⟨g, hg, he'⟩ := hb
    let U := {z | 2 * |f z| < |g z|}
    let V := {z | 2 * |g z| < |f z|}
    have hu : IsOpen U := isOpen_lt (continuous_const.mul hf.abs) hg.abs
    have hv : IsOpen V := isOpen_lt (continuous_const.mul hg.abs) hf.abs
    have af (z) : z ∈ A ↔ f z = 0 := by rw [← he]; rfl
    have bg (z) : z ∈ B ↔ g z = 0 := by rw [← he']; rfl
    refine clopen_of_disjoint_closures ha' hb' hu hv ?_ ?_ ?_
    · intro z hz
      have hn : g z ≠ 0 := fun h ↦ disjoint_left.mp hd hz ((bg z).mpr h)
      simpa [U, (af z).mp hz] using abs_pos.mpr hn
    · intro z hz
      have hn : f z ≠ 0 := fun h ↦ disjoint_left.mp hd ((af z).mpr h) hz
      simpa [V, (bg z).mp hz] using abs_pos.mpr hn
    · refine disjoint_left.mpr fun z hz hz' ↦ ?_
      have h₁ : 2 * |f z| ≤ |g z| :=
        closure_minimal (s := U) (fun _ h ↦ le_of_lt h)
          (isClosed_le (continuous_const.mul hf.abs) hg.abs) hz
      have h₂ : 2 * |g z| ≤ |f z| :=
        closure_minimal (s := V) (fun _ h ↦ le_of_lt h)
          (isClosed_le (continuous_const.mul hg.abs) hf.abs) hz'
      have h₃ := abs_nonneg (f z)
      have h₄ := abs_nonneg (g z)
      exact disjoint_left.mp hd ((af z).mpr (abs_eq_zero.mp (by linarith)))
        ((bg z).mpr (abs_eq_zero.mp (by linarith)))

end TopologyByExample.BranchRows
