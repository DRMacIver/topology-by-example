/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.Construction

/-!
# The Simon system produced by the construction

The final point filters of the continuum-length recursion are ultrafilters, since every subset
of `ℕ` was decided at some stage. With any ultrafilters extending the final index filters they
satisfy all the properties of a Simon system. The proof of `Final.y_ok` is adapted from
`exists_ok_ultrafilter` in `Theorems/OKUltrafilters.lean`, written by Codex (OpenAI's AI model)
under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

namespace Final

/-- The final state. -/
def res : State := simonRecursion.result

theorem inv_res : Inv res (freeCols \ simonRecursion.totalI) (univ \ simonRecursion.totalK) :=
  simonRecursion.inv_result

theorem res_le (a : Stage) : res ≤ (simonRecursion.stages a).state :=
  simonRecursion.result_le a

theorem res_le_init : res ≤ initState := simonRecursion.result_le_init

theorem stageReq (a : Stage) : StageReq (schedule a) (simonRecursion.stages a).state :=
  simonRecursion.req a

theorem neBotF (φ : List ℕ) : NeBot (res.1 φ) := (inv_res.indepF φ).neBot

theorem neBotG (φ : List ℕ) : NeBot (res.2 φ) := (inv_res.indepG φ).neBot

theorem decided (M : Set ℕ) (φ : List ℕ) : M ∈ res.1 φ ∨ Mᶜ ∈ res.1 φ := by
  obtain ⟨a, ha⟩ := schedule_surjective (0, fun _ ↦ M, fun _ ↦ univ, fun _ ↦ [])
  obtain ⟨s1, hs1, hdec, -⟩ := stageReq a
  rw [ha] at hdec
  have hle := (State.le_iff.mp ((res_le a).trans hs1)).1 φ
  rcases hdec 0 φ with h | h
  · exact Or.inl (hle h)
  · exact Or.inr (hle h)

/-- The points. -/
def x (φ : List ℕ) : Ultrafilter ℕ :=
  Ultrafilter.ofComplNotMemIff (res.1 φ) fun M ↦ by
    have := neBotF φ
    refine ⟨fun h ↦ (decided M φ).resolve_right h, fun h hc ↦ ?_⟩
    exact compl_notMem h hc

theorem coe_x (φ : List ℕ) : (x φ : Filter ℕ) = res.1 φ := rfl

/-- The index ultrafilters. -/
def y (φ : List ℕ) : Ultrafilter ℕ :=
  haveI := neBotG φ
  Ultrafilter.of (res.2 φ)

theorem y_le (φ : List ℕ) : (y φ : Filter ℕ) ≤ res.2 φ := by
  have := neBotG φ
  exact Ultrafilter.of_le _

theorem mem_x {φ : List ℕ} {M : Set ℕ} : M ∈ x φ ↔ M ∈ res.1 φ := Iff.rfl

/-- In each stage's intermediate state, membership of a decided set agrees with the points. -/
theorem mem_s1_iff {a : Stage} {s1 : State} (hs1 : (simonRecursion.stages a).state ≤ s1)
    {M : Set ℕ} {φ : List ℕ} (hdec : M ∈ s1.1 φ ∨ Mᶜ ∈ s1.1 φ) : M ∈ s1.1 φ ↔ M ∈ x φ := by
  have hle := (State.le_iff.mp ((res_le a).trans hs1)).1 φ
  refine ⟨fun h ↦ hle h, fun h ↦ hdec.resolve_right fun hc ↦ ?_⟩
  exact (x φ).compl_notMem_iff.mpr h (hle hc)

theorem y_ok (φ : List ℕ) : IsOKUltrafilter Index (y φ) := by
  intro U hU
  obtain ⟨a, ha⟩ := schedule_surjective (0, fun _ ↦ univ, U, fun _ ↦ [])
  obtain ⟨-, -, -, -, hseq, -⟩ := stageReq a
  rw [ha] at hseq
  have hh : SequenceHandled Index (y φ : Filter ℕ) (decreasingSequence U) :=
    (hseq φ).mono ((y_le φ).trans ((State.le_iff.mp (res_le a)).2 φ))
  rcases hh with ⟨n, hn⟩ | ⟨V, hV, hVU⟩
  · exact False.elim (compl_notMem (decreasingSequence_mem hU n) hn)
  · refine ⟨V, hV, fun E hE ↦ (hVU E hE).subset ?_⟩
    intro z hz
    exact ⟨hz.1, fun hzU ↦ hz.2 (decreasingSequence_subset U E.card hzU)⟩

theorem y_free (φ : List ℕ) : (y φ : Filter ℕ) ≤ cofinite :=
  (y_le φ).trans ((State.le_iff.mp res_le_init).2 φ)

theorem lim (φ : List ℕ) (F : Set ℕ) (hF : F ∈ x φ) : {j | F ∈ x (φ ++ [j])} ∈ y φ :=
  y_le φ (inv_res.lim φ F hF)

theorem ok4 (n0 : ℕ) (U : ℕ → Set ℕ) (h0 : ∀ χ : List ℕ, χ.length < n0 → U 0 ∉ x χ)
    (hmono : ∀ (χ : List ℕ) (i k : ℕ), χ.length = n0 + i → i < k → U i ∈ x χ → U k ∈ x χ) :
    ∃ V : Index → Set ℕ, (∀ χ, (∀ k, U k ∈ x χ) → ∀ α, V α ∈ x χ) ∧
      ∀ E : Finset Index, E.Nonempty →
        (finiteIntersection V E \ decreasingSequence U E.card).Finite := by
  obtain ⟨a, ha⟩ := schedule_surjective (n0, U, fun _ ↦ univ, fun _ ↦ [])
  obtain ⟨s1, hs1, hdec, hok, -, -⟩ := stageReq a
  rw [ha] at hdec hok
  have hiff (k : ℕ) (χ : List ℕ) : U k ∈ s1.1 χ ↔ U k ∈ x χ := mem_s1_iff hs1 (hdec k χ)
  have hyp : StageHyp s1 n0 U := by
    refine ⟨fun χ hχ hU ↦ h0 χ hχ ((hiff 0 χ).mp hU), fun χ i k hχ hik hU ↦ ?_⟩
    exact (hiff k χ).mpr (hmono χ i k hχ hik ((hiff i χ).mp hU))
  obtain ⟨V, hV, hE⟩ := hok hyp
  refine ⟨V, fun χ hχ α ↦ ?_, hE⟩
  exact (State.le_iff.mp (res_le a)).1 χ (hV χ (fun k ↦ (hiff k χ).mpr (hχ k)) α)

/-- Only finitely many entries of one column at a fixed degree lie in a free ultrafilter. -/
theorem finite_column_mem (u : Ultrafilter ℕ) (hu : (u : Filter ℕ) ≤ cofinite) (β : Index)
    (n : ℕ) : {α | mat α β n ∈ u}.Finite := by
  by_contra hinf
  obtain ⟨E, hEsub, hE⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 1)
  have hfin := mat_finite_excess β n E hE
  have hmem : (⋂ x ∈ E, mat x β n) ∈ u := (biInter_finset_mem E).mpr fun α hα ↦ hEsub hα
  exact hfin.compl_mem_cofinite |> hu |> fun h ↦ u.compl_notMem_iff.mpr hmem h

theorem kill5 (g : ℕ → List ℕ) : ∃ (T : Set ℕ) (n1 : ℕ), (∃ ψ, T ∈ x ψ) ∧
    ∀ φ : List ℕ, n1 ≤ φ.length → {j | φ ++ [j] ∉ g '' T} ∈ y φ := by
  obtain ⟨a, ha⟩ := schedule_surjective (0, fun _ ↦ univ, fun _ ↦ univ, g)
  obtain ⟨-, -, -, -, -, hkill⟩ := stageReq a
  rw [ha] at hkill
  have h1 := (State.le_iff.mp (res_le a)).1
  have h2 := (State.le_iff.mp (res_le a)).2
  rcases hkill with ⟨T, ψ, n1, hT, hn⟩ | ⟨β, W, hW, hWβ⟩
  · exact ⟨T, n1, ⟨ψ, h1 ψ hT⟩, fun φ hφ ↦ y_le φ (h2 φ (hn φ hφ))⟩
  · have hcount : (⋃ φ : List ℕ, {α | mat α β (φ.length + 1) ∈ y φ}).Countable :=
      countable_iUnion fun φ ↦ (finite_column_mem (y φ) (y_free φ) β _).countable
    obtain ⟨α, hα⟩ : ∃ α, α ∉ ⋃ φ : List ℕ, {α | mat α β (φ.length + 1) ∈ y φ} := by
      by_contra hc
      push Not at hc
      have huniv : (univ : Set Index).Countable := hcount.mono fun α _ ↦ hc α
      have := huniv.le_aleph0
      rw [mk_univ, cardinal_index] at this
      exact absurd this (not_le.mpr aleph0_lt_continuum)
    refine ⟨W α, 0, ⟨[], h1 [] (hW [] α)⟩, fun φ _ ↦ ?_⟩
    have hnot : mat α β (φ.length + 1) ∉ y φ := fun h ↦ hα (mem_iUnion.mpr ⟨φ, h⟩)
    refine mem_of_superset ((y φ).compl_mem_iff_notMem.mpr hnot) fun j hj hjW ↦ hj ?_
    exact hWβ φ α hjW

end Final

/-- The Simon system built by the construction. -/
def simonSystem : SimonSystem where
  x := Final.x
  y := Final.y
  A := sep
  mem_A φ := (State.le_iff.mp Final.res_le_init).1 φ (sep_mem_initF φ)
  A_child := sep_child
  A_disjoint _ _ hl hne := sep_disjoint hl hne
  lim := Final.lim
  y_free := Final.y_free
  y_ok := Final.y_ok
  ok4 := Final.ok4
  kill5 := Final.kill5

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
