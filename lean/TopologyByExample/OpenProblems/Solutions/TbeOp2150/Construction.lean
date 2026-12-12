/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Engine
public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Initial
public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Decide
public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Steps
public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.System

/-!
# Simon's construction

A recursion of length continuum, starting from the initial state. At each stage one scheduled
quadruple `(n0, U, S, g)` is handled: all sets `U k` are decided in every point filter (by a
recursion of length `ω` of the deciding step), the OK step is applied to `U` when its
hypotheses hold, the sequence `S` is resolved in every index filter, and the killing step is
applied to `g`. The final point filters are ultrafilters, and together with any ultrafilters
extending the final index filters they form a Simon system.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

theorem small_diff_countable {I D : Set Index} (hI : #(Iᶜ : Set Index) < 𝔠)
    (hD : D.Countable) : #((I \ D)ᶜ : Set Index) < 𝔠 := by
  rw [compl_sdiff]
  exact (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_le_continuum (hD.le_aleph0.trans_lt aleph0_lt_continuum) hI)

theorem nonempty_of_small {I : Set Index} (hI : #(Iᶜ : Set Index) < 𝔠) : I.Nonempty := by
  by_contra hc
  rw [not_nonempty_iff_eq_empty] at hc
  rw [hc, compl_empty, mk_univ, cardinal_index] at hI
  exact lt_irrefl _ hI

/-- Deciding a whole sequence of sets, by a recursion of length `ω`. -/
theorem Inv.decideAll {s : State} {I K : Set Index} (h : Inv s I K)
    (hI : #(Iᶜ : Set Index) < 𝔠) (hK : #(Kᶜ : Set Index) < 𝔠) (U : ℕ → Set ℕ) :
    ∃ t ≤ s, ∃ DI DK : Set Index, DI.Countable ∧ DK.Countable ∧ Inv t (I \ DI) (K \ DK) ∧
      ∀ k φ, U k ∈ t.1 φ ∨ (U k)ᶜ ∈ t.1 φ := by
  let R : Recursion ℕ := {
    init := s, I₀ := I, K₀ := K, inv_init := h, smallI := hI, smallK := hK
    small_Iio := fun n ↦ (finite_Iio n).lt_aleph0.trans aleph0_lt_continuum
    Req := fun k t ↦ ∀ φ, U k ∈ t.1 φ ∨ (U k)ᶜ ∈ t.1 φ
    step := fun k t I K ht _ _ ↦ ht.decide (U k) }
  refine ⟨R.result, R.result_le_init, R.totalI, R.totalK, R.totalI_countable,
    R.totalK_countable, R.inv_result, fun k φ ↦ ?_⟩
  have hle := (State.le_iff.mp (R.result_le k)).1 φ
  rcases R.req k φ with hk | hk
  · exact Or.inl (hle hk)
  · exact Or.inr (hle hk)

/-- The data scheduled at one stage. -/
abbrev Data := ℕ × (ℕ → Set ℕ) × (ℕ → Set ℕ) × (ℕ → List ℕ)

/-- The OK requirement of a stage. -/
def OkReq (s1 t : State) (n0 : ℕ) (U : ℕ → Set ℕ) : Prop :=
  StageHyp s1 n0 U → ∃ V : Index → Set ℕ, (∀ χ, (∀ k, U k ∈ s1.1 χ) → ∀ α, V α ∈ t.1 χ) ∧
    ∀ E : Finset Index, E.Nonempty →
      (finiteIntersection V E \ decreasingSequence U E.card).Finite

/-- Everything a stage guarantees for its data. -/
def StageReq (d : Data) (t : State) : Prop :=
  ∃ s1 : State, t ≤ s1 ∧ (∀ k φ, d.2.1 k ∈ s1.1 φ ∨ (d.2.1 k)ᶜ ∈ s1.1 φ) ∧
    OkReq s1 t d.1 d.2.1 ∧ (∀ φ, SequenceHandled Index (t.2 φ) (decreasingSequence d.2.2.1)) ∧
    KillReq d.2.2.2 t

theorem OkReq.mono {s1 t t' : State} {n0 : ℕ} {U : ℕ → Set ℕ} (h : OkReq s1 t n0 U)
    (ht : t' ≤ t) : OkReq s1 t' n0 U := by
  intro hyp
  obtain ⟨V, hV, hE⟩ := h hyp
  exact ⟨V, fun χ hχ α ↦ (State.le_iff.mp ht).1 χ (hV χ hχ α), hE⟩

theorem KillReq.mono {g : ℕ → List ℕ} {t t' : State} (h : KillReq g t) (ht : t' ≤ t) :
    KillReq g t' := by
  have h1 := (State.le_iff.mp ht).1
  have h2 := (State.le_iff.mp ht).2
  rcases h with ⟨T, ψ, n1, hT, hn⟩ | ⟨β, W, hW, hWβ⟩
  · exact Or.inl ⟨T, ψ, n1, h1 ψ hT, fun φ hφ ↦ h2 φ (hn φ hφ)⟩
  · exact Or.inr ⟨β, W, fun φ α ↦ h1 φ (hW φ α), hWβ⟩

/-- One stage of the construction. -/
theorem Inv.stage {s : State} {I K : Set Index} (h : Inv s I K)
    (hI : #(Iᶜ : Set Index) < 𝔠) (hK : #(Kᶜ : Set Index) < 𝔠) (d : Data) :
    ∃ t ≤ s, ∃ DI DK : Set Index, DI.Countable ∧ DK.Countable ∧ Inv t (I \ DI) (K \ DK) ∧
      StageReq d t := by
  classical
  obtain ⟨n0, U, S, g⟩ := d
  obtain ⟨s1, hs1, DI1, DK1, hDI1, hDK1, h1, hdec⟩ := h.decideAll hI hK U
  have hI1 := small_diff_countable hI hDI1
  have hK1 := small_diff_countable hK hDK1
  -- the OK step, when it applies
  obtain ⟨s2, hs2, DI2, hDI2, h2, hok⟩ : ∃ s2 ≤ s1, ∃ DI2 : Set Index, DI2.Countable ∧
      Inv s2 ((I \ DI1) \ DI2) (K \ DK1) ∧ OkReq s1 s2 n0 U := by
    by_cases hyp : StageHyp s1 n0 U
    · obtain ⟨t, ht, β, hinv, V, hV, hE⟩ := h1.okStep (nonempty_of_small hI1) hyp
      exact ⟨t, ht, {β}, countable_singleton β, hinv, fun _ ↦ ⟨V, hV, hE⟩⟩
    · exact ⟨s1, le_rfl, ∅, countable_empty, by simpa using h1, fun hc ↦ absurd hc hyp⟩
  have hI2 := small_diff_countable hI1 hDI2
  obtain ⟨s3, hs3, DK3, hDK3, h3, hseq⟩ := h2.gseq (nonempty_of_small hK1) S
  have hK3 := small_diff_countable hK1 hDK3
  obtain ⟨s4, hs4, DI4, DK4, hDI4, hDK4, h4, hkill⟩ := h3.kill (nonempty_of_small hK3) g
  refine ⟨s4, hs4.trans (hs3.trans (hs2.trans hs1)), DI1 ∪ DI2 ∪ DI4, DK1 ∪ DK3 ∪ DK4,
    (hDI1.union hDI2).union hDI4, (hDK1.union hDK3).union hDK4, ?_,
    ⟨s1, hs4.trans (hs3.trans hs2), hdec, hok.mono (hs4.trans hs3), ?_, hkill⟩⟩
  · refine h4.restrict ?_ ?_
    · intro x hx
      simp only [Set.mem_sdiff, mem_union, not_or] at hx ⊢
      exact ⟨⟨⟨hx.1, hx.2.1.1⟩, hx.2.1.2⟩, hx.2.2⟩
    · intro x hx
      simp only [Set.mem_sdiff, mem_union, not_or] at hx ⊢
      exact ⟨⟨⟨hx.1, hx.2.1.1⟩, hx.2.1.2⟩, hx.2.2⟩
  · exact fun φ ↦ (hseq φ).mono ((State.le_iff.mp hs4).2 φ)

theorem mk_data_le : #Data ≤ 𝔠 := by
  have h1 : #(ℕ → Set ℕ) ≤ 𝔠 := sequences_cardinal_le
  have h2 : #(ℕ → List ℕ) ≤ 𝔠 := by
    rw [mk_arrow]
    simp
  simp only [Data, mk_prod, lift_id]
  calc #ℕ * (#(ℕ → Set ℕ) * (#(ℕ → Set ℕ) * #(ℕ → List ℕ)))
      ≤ 𝔠 * (𝔠 * (𝔠 * 𝔠)) := by
        gcongr
        exact mk_nat.le.trans aleph0_le_continuum
    _ = 𝔠 := by simp only [continuum_mul_self]

theorem exists_schedule : ∃ e : Stage → Data, Function.Surjective e := by
  have h : #Data ≤ #Stage := by
    simpa only [BernsteinRecursion.cardinal_index] using mk_data_le
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩

/-- A fixed schedule of all data. -/
def schedule : Stage → Data := exists_schedule.choose

theorem schedule_surjective : Function.Surjective schedule := exists_schedule.choose_spec

/-- The continuum-length recursion. -/
def simonRecursion : Recursion Stage where
  init := initState
  I₀ := freeCols
  K₀ := univ
  inv_init := inv_initState
  smallI := small_freeCols
  smallK := by simpa using aleph0_pos.trans aleph0_lt_continuum
  small_Iio := BernsteinRecursion.cardinal_initial
  Req := fun a t ↦ StageReq (schedule a) t
  step := fun a _ _ _ h hI hK ↦ h.stage hI hK (schedule a)

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
