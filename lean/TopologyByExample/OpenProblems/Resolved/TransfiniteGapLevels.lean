/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapChallenge
public import TopologyByExample.OpenProblems.Opit2Ch57To70
import Mathlib.Tactic

/-!
# The upper bounds for the two inductive dimensions

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open ClosedUnions Opit2Ch57To70
open scoped Ordinal

variable {Y : Type} [TopologicalSpace Y] {S T : Set Y}

/-- The three kinds of levels in the cutting hierarchy. -/
inductive Level : Ordinal.{0} → Set Y → Prop
  /-- A finite cutting bound. -/
  | fin {k : ℕ} {K : Set Y} (h : Cut k K) : Level k K
  /-- One cut leaves a finite cutting bound. -/
  | limit {K : Set Y} (h : Limit K) : Level ω K
  /-- Two cuts leave a finite cutting bound. -/
  | last {K : Set Y} (h : Step K Limit) : Level (ω + 1) K

private theorem limit_mono (h : Limit S) (ht : T ⊆ S) : Limit T := by
  intro A B ha hb hd
  obtain ⟨P,Q,hP,hQ,hc,h₀,h₁,k,hk⟩ := h A B ha hb hd
  exact ⟨_,_,hP,hQ,ht.trans hc,h₀,h₁,k,hk.mono (inter_subset_inter ht Subset.rfl)⟩

/-- Every level is hereditary. -/
theorem Level.mono {β : Ordinal.{0}} (h : Level β S) (ht : T ⊆ S) : Level β T := by
  cases h with
  | fin h => exact .fin (h.mono ht)
  | limit h => exact .limit (limit_mono h ht)
  | last h =>
    apply Level.last
    intro A B ha hb hd
    obtain ⟨P,Q,hP,hQ,hc,h₀,h₁,hL⟩ := h A B ha hb hd
    exact ⟨_,_,hP,hQ,ht.trans hc,h₀,h₁,limit_mono hL (inter_subset_inter ht Subset.rfl)⟩

/-- Level zero is empty. -/
theorem Level.empty (h : Level 0 S) : S = ∅ := by
  generalize e : (0 : Ordinal.{0}) = β at h
  cases h with
  | @fin k _ h =>
    have : k = 0 := by exact_mod_cast e.symm
    subst k
    exact h
  | limit _ => exact (Ordinal.omega0_ne_zero e.symm).elim
  | last _ => exact (ne_of_gt (show (0 : Ordinal.{0}) < ω + 1 by positivity) e.symm).elim

private theorem step_map {r s : Set Y → Prop} (h : Step S r) (hs : ∀ T, r T → s T) :
    Step S s := by
  intro A B ha hb hd
  obtain ⟨P,Q,hP,hQ,hc,h₀,h₁,hr⟩ := h A B ha hb hd
  exact ⟨_,_,hP,hQ,hc,h₀,h₁,hs _ hr⟩

/-- Every positive level allows a cut to a strictly smaller level. -/
theorem Level.lower {β : Ordinal.{0}} (h : Level β S) (hb : 0 < β) :
    Step S (fun T ↦ ∃ γ < β, Level γ T) := by
  cases h with
  | @fin k _ h =>
    cases k with
    | zero => simp at hb
    | succ k =>
      exact step_map (r := Cut k) h fun _ ht ↦
        ⟨k, by exact_mod_cast Nat.lt_succ_self k, .fin ht⟩
  | limit h =>
    exact step_map h fun _ ⟨k,hk⟩ ↦ ⟨k, Ordinal.natCast_lt_omega0 k, .fin hk⟩
  | last h => exact step_map h fun _ ht ↦ ⟨ω, lt_add_one _, .limit ht⟩

/-- The ordinal indexing convention does not change this infinite bound. -/
theorem index_eq : (1 : Ordinal.{0}) + (ω + 1) = ω + 1 :=
  Ordinal.one_add_of_omega0_le (le_add_right le_rfl)

/-- A large inductive dimension bound in the ambient formulation. -/
theorem trInd (h : Step (univ : Set Y) Limit) : TransfiniteLargeIndLe (ω + 1) Y := by
  refine ⟨fun β S ↦ IsClosed S ∧ Level β S,
    ⟨isClosed_univ, by rw [index_eq]; exact .last h⟩, fun _ hs ↦ hs.2.empty, ?_⟩
  rintro β K hb ⟨hc,hl⟩ F U hF hU hfu
  obtain ⟨P,Q,hP,hQ,hcov,h₀,h₁,γ,hγ,ht⟩ := hl.lower hb (K ∩ F) Uᶜ
    (hc.inter hF) hU.isClosed_compl (disjoint_left.mpr fun _ hx hn ↦ hn (hfu hx))
  refine ⟨U ∩ Qᶜ, hU.inter hQ.isOpen_compl,
    fun _ hx ↦ ⟨hfu hx, fun hq ↦ disjoint_left.mp h₁ hq hx⟩, inter_subset_left,
    γ, hγ, (hc.inter isClosed_closure).sdiff (hU.inter hQ.isOpen_compl), ht.mono ?_⟩
  have hs : K ∩ (U ∩ Qᶜ) ⊆ P := fun _ hx ↦ (hcov hx.1).resolve_right hx.2.2
  rintro x ⟨⟨hx, hx'⟩, hn⟩
  have hp := closure_minimal hs hP hx'
  exact ⟨hx,hp, by_contra fun hq ↦ hn ⟨by_contra fun hu ↦ disjoint_left.mp h₀ hp hu, hq⟩⟩

/-- The same bound for binary covering pairs. -/
theorem ind_two (h : Step (univ : Set Y) Limit) : TransfiniteIndMLe 2 (ω + 1) Y := by
  refine ⟨fun β S ↦ IsClosed S ∧ Level β S,
    ⟨isClosed_univ, by rw [index_eq]; exact .last h⟩, fun _ hs ↦ hs.2.empty, ?_⟩
  rintro β K hb ⟨hc,hl⟩ U F hf hu hd
  let A := K ∩ (F 0 ∪ (U 1)ᶜ)
  let B := K ∩ (F 1 ∪ (U 0)ᶜ)
  have ha : IsClosed A := hc.inter ((hf 0).2.1.union (hf 1).1.isClosed_compl)
  have hb' : IsClosed B := hc.inter ((hf 1).2.1.union (hf 0).1.isClosed_compl)
  have hab : Disjoint A B := by
    apply disjoint_left.mpr
    rintro x ⟨hx,h₀|h₀⟩ ⟨-,h₁|h₁⟩
    · exact disjoint_left.mp (hd (show (0 : Fin 2) ≠ 1 by decide)) ⟨hx,h₀⟩ ⟨hx,h₁⟩
    · exact h₁ ((hf 0).2.2 ⟨hx,h₀⟩)
    · exact h₀ ((hf 1).2.2 ⟨hx,h₁⟩)
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (hu hx)
      fin_cases i
      · exact h₁ hi
      · exact h₀ hi
  obtain ⟨P,Q,hP,hQ,hcov,h₀,h₁,γ,hγ,ht⟩ := hl.lower hb A B ha hb' hab
  let O : Fin 2 → Set Y := ![U 0 ∩ Qᶜ, U 1 ∩ Pᶜ]
  have ho (i) : IsOpen (O i) ∧ K ∩ F i ⊆ O i ∧ O i ⊆ U i := by
    fin_cases i
    · exact ⟨(hf 0).1.inter hQ.isOpen_compl, fun _ hx ↦
        ⟨(hf 0).2.2 hx, fun hq ↦ disjoint_left.mp h₁ hq ⟨hx.1,.inl hx.2⟩⟩, inter_subset_left⟩
    · exact ⟨(hf 1).1.inter hP.isOpen_compl, fun _ hx ↦
        ⟨(hf 1).2.2 hx, fun hp ↦ disjoint_left.mp h₀ hp ⟨hx.1,.inl hx.2⟩⟩, inter_subset_left⟩
  have hd' : Disjoint (K ∩ O 0) (K ∩ O 1) := disjoint_left.mpr fun _ hx hy ↦
    (hcov hx.1).elim hy.2.2 hx.2.2
  refine ⟨O,ho,?_,γ,hγ,hc.sdiff (isOpen_iUnion fun i ↦ (ho i).1),ht.mono ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact hd' | exact hd'.symm | contradiction
  · rintro x ⟨hx,hn⟩
    refine ⟨hx, by_contra fun hp ↦ hn (mem_iUnion.mpr ⟨1, ?_, hp⟩),
      by_contra fun hq ↦ hn (mem_iUnion.mpr ⟨0, ?_, hq⟩)⟩
    · exact by_contra fun h' ↦ disjoint_left.mp h₁ ((hcov hx).resolve_left hp) ⟨hx,.inr h'⟩
    · exact by_contra fun h' ↦ disjoint_left.mp h₀ ((hcov hx).resolve_right hq) ⟨hx,.inr h'⟩

end TopologyByExample.OpenProblems.Resolved.Gap
