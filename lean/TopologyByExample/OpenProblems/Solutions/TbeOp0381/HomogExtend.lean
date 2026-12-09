/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.HomogBasic

/-!
# The extension step of Balogh's Lemma 5.1

Let `x n = (α n, k n)` be a reflection into `A` of a sequence `β n` of columns above `A`, and let
`B n` be a downward closed set of stages (the stages "below the bound" for the `n`th term).
Suppose that at the stages of `R` lying in `B m` and `B n` the points `(β m, k m)` and
`(β n, k n)` lie on the same side. Then a stage lying in `B m` and `B n` and used by the
neighbourhoods of `x m` and `x n` gives the same index to both points (Claim 1 of the
exposition): family stages cannot be shared because of the heights, and shared binary stages lie
in the small model, where sides are transferred along the reflection. Hence the table assigning to
the trace of such a stage the index of the corresponding points is well defined (traces separate
stages), and a good column `γ` with control pair `(A, table)` exists. The key Claim 2: for every
`n`, the first `k n` points of the column `γ` lie in the pieces of `x n` at all stages of its
neighbourhood lying in `B n`. This is an induction along these stages, using the completeness of
the chosen neighbourhoods and the observation `mem_piece_of_pref_eq`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.ScreenableDowker

variable {C I : Type} [LinearOrder C] [WellFoundedLT C] [LinearOrder I] [WellFoundedLT I]
variable {req : I → Request C} {ctrl : C → Ctrl C} {G : ℕ → Set (C × ℕ)}

namespace Models

variable {D : ChoiceData req ctrl G}

open Classical in
/-- The table of the control pair built from a reflection `x n = (α n, k n)` and bounds `B n`:
the trace of a stage of the neighbourhood of `x n` lying in `B n` gets the index of `x n` at
that stage. -/
def table (Mo : Models D) (α : ℕ → C) (k : ℕ → ℕ) (B : ℕ → Set I) :
    Request C → Option (Bool ⊕ C) := fun r ↦
  if h : ∃ p : ℕ × I, p.2 ∈ D.t (α p.1, k p.1) ∧ p.2 ∈ B p.1 ∧ trace Mo.A (req p.2) = r then
    (baloghFrame req ctrl).index h.choose.2 (α h.choose.1, k h.choose.1)
  else none

variable {Mo : Models D}

/-- The consistency hypothesis of the extension step: at the stages of `R` below both bounds,
the points `(β m, k m)` and `(β n, k n)` lie on the same side. -/
def Consistent (Mo : Models D) (β : ℕ → C) (k : ℕ → ℕ) (B : ℕ → Set I) : Prop :=
  ∀ m n ξ, ξ ∈ Mo.R → ξ ∈ B m → ξ ∈ B n →
    ((baloghFrame req ctrl).side ξ (β m, k m) ↔ (baloghFrame req ctrl).side ξ (β n, k n))

/-- **Claim 1.** A stage below both bounds used by the neighbourhoods of `x m` and `x n` gives
the same index to both points. -/
theorem IsRefl.index_eq {β α : ℕ → C} {k : ℕ → ℕ} (hr : Mo.IsRefl β α k) {B : ℕ → Set I}
    (hcons : Mo.Consistent β k B) {m n : ℕ} {ξ : I} (hm : ξ ∈ D.t (α m, k m)) (hBm : ξ ∈ B m)
    (hn : ξ ∈ D.t (α n, k n)) (hBn : ξ ∈ B n) :
    (baloghFrame req ctrl).index ξ (α m, k m) = (baloghFrame req ctrl).index ξ (α n, k n) := by
  rcases eq_or_ne m n with rfl | hmn
  · rfl
  rcases hrq : (baloghFrame req ctrl).req ξ with ⟨S₀, S₁⟩ | ⟨n', S⟩
  · have hp : (baloghFrame req ctrl).IsPair ξ := ⟨S₀, S₁, hrq⟩
    have hMI := hr.shared m n hmn ξ hp hm hn
    have hRξ : ξ ∈ Mo.R := ⟨hMI, hp, α m, hr.mem m, k m, hm⟩
    have hβm := (hr.t_iff m ξ hMI hp).2 hm
    have hβn := (hr.t_iff n ξ hMI hp).2 hn
    refine (baloghFrame req ctrl).index_eq_of_side_iff hp ?_
    exact (hr.side_iff m ξ hMI hp hβm).trans
      ((hcons m n ξ hRξ hBm hBn).trans (hr.side_iff n ξ hMI hp hβn).symm)
  · exfalso
    have key : ∀ a b, a < b → ξ ∈ D.t (α a, k a) → ξ ∈ D.t (α b, k b) → False := by
      intro a b hab ha hb
      have h₁ := hr.height a b hab ξ ha
      have h₂ := D.height_lt (α b, k b) ξ hb n' S hrq
      simp only [Frame.height, hrq] at h₁
      exact absurd h₂ (not_lt.2 h₁.le)
    rcases lt_or_gt_of_ne hmn with h | h
    · exact key m n h hm hn
    · exact key n m h hn hm

/-- The table reads off the index of `x n` at the stages of its neighbourhood below `B n`. -/
theorem IsRefl.table_eq {β α : ℕ → C} {k : ℕ → ℕ} (hr : Mo.IsRefl β α k) {B : ℕ → Set I}
    (hcons : Mo.Consistent β k B) {n : ℕ} {ξ : I} (hn : ξ ∈ D.t (α n, k n)) (hB : ξ ∈ B n) :
    Mo.table α k B (trace Mo.A (req ξ)) = (baloghFrame req ctrl).index ξ (α n, k n) := by
  have h : ∃ p : ℕ × I, p.2 ∈ D.t (α p.1, k p.1) ∧ p.2 ∈ B p.1 ∧
      trace Mo.A (req p.2) = trace Mo.A (req ξ) := ⟨(n, ξ), hn, hB, rfl⟩
  unfold table
  simp only [h, dite_true]
  obtain ⟨h₁, h₂, h₃⟩ := h.choose_spec
  have heq : h.choose.2 = ξ :=
    Mo.trace_inj _ (Mo.t_sub _ (hr.mem _) _ h₁) _ (Mo.t_sub _ (hr.mem n) _ hn)
      (D.active_t _ _ h₁) (D.active_t _ _ hn) h₃
  rw [heq] at h₁ h₂ ⊢
  exact hr.index_eq hcons h₁ h₂ hn hB

/-- The table has countable support. -/
theorem countable_table_support (α : ℕ → C) (k : ℕ → ℕ) (B : ℕ → Set I) :
    {r | Mo.table α k B r ≠ none}.Countable := by
  refine (Set.countable_iUnion fun n ↦ ((D.t (α n, k n)).finite_toSet.image
    (fun ξ ↦ trace Mo.A (req ξ))).countable).mono ?_
  intro r hr
  simp only [mem_ofPred_eq, table] at hr
  split_ifs at hr with h
  · obtain ⟨p, h₁, -, h₃⟩ := h
    exact mem_iUnion.2 ⟨p.1, p.2, h₁, h₃⟩
  · exact absurd rfl hr

/-- The table is supported on traces. -/
theorem trace_eq_of_table_ne_none {α : ℕ → C} {k : ℕ → ℕ} {B : ℕ → Set I} (r : Request C)
    (hr : Mo.table α k B r ≠ none) : trace Mo.A r = r := by
  simp only [table] at hr
  split_ifs at hr with h
  · obtain ⟨p, -, -, h₃⟩ := h
    rw [← h₃, trace_trace]
  · exact absurd rfl hr

/-- **The extension step (Claims 1 and 2).** Given a reflection `x n = (α n, k n)` of `β n`,
downward closed bounds `B n` and the consistency hypothesis, there is a good column `γ` whose
first `k n` points lie in the pieces of `x n` at all the stages of its neighbourhood in `B n`. -/
theorem exists_extend (hS : Setting req ctrl) {β α : ℕ → C} {k : ℕ → ℕ}
    (hr : Mo.IsRefl β α k) {B : ℕ → Set I} (hB : ∀ n, ∀ ξ ∈ B n, ∀ η < ξ, η ∈ B n)
    (hcons : Mo.Consistent β k B) :
    ∃ γ, Mo.Good γ ∧ ∀ n ξ, ξ ∈ D.t (α n, k n) → ξ ∈ B n → ∀ j < k n,
      (γ, j) ∈ (baloghFrame req ctrl).piece ξ (α n, k n) := by
  obtain ⟨β₀, hβ₀⟩ := hS.bounded Mo.A Mo.countable_A
  obtain ⟨γ, hγ, hctrl⟩ := hS.recurrent ⟨Mo.A, Mo.table α k B⟩ Mo.countable_A
    (countable_table_support α k B) trace_eq_of_table_ne_none β₀
  have hgood : Mo.Good γ := ⟨by rw [hctrl], fun a ha ↦ (hβ₀ a ha).trans hγ⟩
  refine ⟨γ, hgood, fun n ξ hξt hξB j hj ↦ ?_⟩
  induction ξ using WellFoundedLT.induction with
  | ind ξ IH =>
    have hnb : (γ, j) ∈ (baloghFrame req ctrl).nbhd ((D.t (α n, k n)).filter (· < ξ))
        (D.K (α n, k n)) (α n, k n) := by
      refine ⟨mem_iInter₂.2 fun η hη ↦ ?_, ?_, fun hK ↦ ?_⟩
      · obtain ⟨hηt, hηlt⟩ := Finset.mem_filter.1 hη
        exact IH η hηlt hηt (hB n ξ hξB η hηlt)
      · change j < k n + 1
        omega
      · exact lt_irrefl γ (hgood.2 γ (Mo.K_col (α n) (hr.mem n) (k n) (γ, j) hK))
    have htarget := D.complete (α n, k n) ξ hξt hnb
    refine mem_piece_of_pref_eq req ctrl htarget (fun n' S h ↦ ?_) ?_
    · have := D.height_lt (α n, k n) ξ hξt n' S h
      change j < n'
      change k n < n' at this
      omega
    · simp only [pref, hctrl]
      exact hr.table_eq hcons hξt hξB

/-- **Covering the new column.** If the first `k n` points of `γ` lie in the pieces of `x n` at
the stages of its neighbourhood in `B n`, then at a stage of `R` eventually in the bounds, the
first `k n` points of `γ` lie on the side of `(β n, k n)`, for all large `n`. -/
theorem side_iff_of_piece {β α : ℕ → C} {k : ℕ → ℕ} (hr : Mo.IsRefl β α k)
    (hβ : ∀ n, Mo.Good (β n)) {B : ℕ → Set I} {γ : C}
    (hpiece : ∀ n ξ, ξ ∈ D.t (α n, k n) → ξ ∈ B n → ∀ j < k n,
      (γ, j) ∈ (baloghFrame req ctrl).piece ξ (α n, k n))
    {ξ : I} (hξ : ξ ∈ Mo.R) {N : ℕ} (hN : ∀ n, N ≤ n → ξ ∈ B n) :
    ∃ n₀, ∀ n, n₀ ≤ n → ∀ j < k n,
      ((baloghFrame req ctrl).side ξ (γ, j) ↔ (baloghFrame req ctrl).side ξ (β n, k n)) := by
  obtain ⟨hMI, hp, hex⟩ := hξ
  obtain ⟨k₁, hk₁⟩ := D.uniform_mem Mo.A ξ hex hp
  refine ⟨max N k₁, fun n hn j hj ↦ ?_⟩
  have hkn : n ≤ k n := hr.mono.id_le n
  have hβt : ξ ∈ D.t (β n, k n) :=
    hk₁ (β n) (hβ n).1 (hβ n).2 (k n) (by omega)
  have hαt : ξ ∈ D.t (α n, k n) := (hr.t_iff n ξ hMI hp).1 hβt
  have h := hpiece n ξ hαt (hN n (by omega)) j hj
  rw [(baloghFrame req ctrl).mem_piece_iff_side hp] at h
  exact h.trans (hr.side_iff n ξ hMI hp hβt)

end Models

end TopologyByExample.ScreenableDowker
