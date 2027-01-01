/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Model.Recursion

/-!
# From parameter-free definitions to definability in a model

A predicate defined by a formula without parameters becomes definable in a transitive model after
some variables are replaced by elements of the model. The graph of a function defined by recursion
on `∈` with a `PureDelta0` step is an element of the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The pair membership lemma was moved here by Codex (OpenAI's AI model) working under the
direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem envOfList_mem {l : List ZFSet.{u}} (hl : ∀ p ∈ l, p ∈ M) (i : ℕ) :
    envOfList l i ∈ M := by
  unfold envOfList
  by_cases hi : i < l.length
  · simp only [List.getD, hi, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hi)]
  · simp only [List.getD, List.getElem?_eq_none (Nat.le_of_not_lt hi), Option.getD_none,
      TransitiveModel.empty_mem M]

/-- Convert a `PureDelta0` predicate with parameters `l` in `M` into a `Definable1 M`. -/
theorem PureDelta0.toDefinable1 {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable1 M (fun x => P (envCons x (envOfList l))) := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨φ.reindex (fun | 0 => 0 | n + 1 => 2 * n + 1), envOfList l, envOfList_mem hl,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envOfList l) ∘ (fun | 0 => 0 | n + 1 => 2 * n + 1) =
      envCons (ρ 0) (envOfList l) := by
    funext i; cases i with
    | zero => exact interleave_even ρ (envOfList l) 0
    | succ n => exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    cases i <;> [exact hρ 0; exact envOfList_mem hl _]).symm

/-- Convert a `PureDelta0` predicate with parameters `l` in `M` into a `Definable2 M`. -/
theorem PureDelta0.toDefinable2 {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable2 M (fun x y => P (envCons x (envCons y (envOfList l)))) := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨φ.reindex (fun | 0 => 0 | 1 => 2 | n + 2 => 2 * n + 1), envOfList l, envOfList_mem hl,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envOfList l) ∘ (fun | 0 => 0 | 1 => 2 | n + 2 => 2 * n + 1) =
      envCons (ρ 0) (envCons (ρ 1) (envOfList l)) := by
    funext i; rcases i with _ | _ | n
    · exact interleave_even ρ (envOfList l) 0
    · exact interleave_even ρ (envOfList l) 1
    · exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    rcases i with _ | _ | n <;> [exact hρ 0; exact hρ 1; exact envOfList_mem hl n]).symm

/-- Convert a `PureDelta0` predicate with parameters `l` in `M` into a `Definable3 M`. -/
theorem PureDelta0.toDefinable3 {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable3 M (fun x y z => P (envCons x (envCons y (envCons z (envOfList l))))) := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨φ.reindex (fun | 0 => 0 | 1 => 2 | 2 => 4 | n + 3 => 2 * n + 1),
    envOfList l, envOfList_mem hl, fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envOfList l) ∘ (fun | 0 => 0 | 1 => 2 | 2 => 4 | n + 3 => 2 * n + 1) =
      envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2) (envOfList l))) := by
    funext i; rcases i with _ | _ | _ | n
    · exact interleave_even ρ (envOfList l) 0
    · exact interleave_even ρ (envOfList l) 1
    · exact interleave_even ρ (envOfList l) 2
    · exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    rcases i with _ | _ | _ | n <;>
      [exact hρ 0; exact hρ 1; exact hρ 2; exact envOfList_mem hl n]).symm

/-- Convert a `PureFormula` with parameters `l` in `M` into a `Definable1 M`. -/
theorem PureFormula.toDefinable1 {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable1 M (fun x => P M (envCons x (envOfList l))) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨φ.reindex (fun | 0 => 0 | n + 1 => 2 * n + 1), envOfList l, envOfList_mem hl,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envOfList l) ∘ (fun | 0 => 0 | n + 1 => 2 * n + 1) =
      envCons (ρ 0) (envOfList l) := by
    funext i; cases i with
    | zero => exact interleave_even ρ (envOfList l) 0
    | succ n => exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    cases i <;> [exact hρ 0; exact envOfList_mem hl _]).symm

/-- Graph closure for well-founded recursion: `wfRecGraph G a ∈ M` whenever `a ∈ M` and `G` is
definable and maps `M` into `M`. -/
theorem wfRecGraph_mem {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r))
    {a : ZFSet.{u}} (ha : a ∈ M) : wfRecGraph G a ∈ M := by
  obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hGM hGDef ha
  have heq : wfRecGraph G a = restrict f a := by
    ext p; rw [mem_wfRecGraph, mem_restrict]
    constructor
    · rintro ⟨x, hxa, rfl⟩
      have hxdom : x ∈ dom f := haf.2.1.mem_trans hxa hdom
      exact ⟨haf.apply_eq hxdom ▸ pair_apply_mem haf.1 hxdom, x, hxa, wfRec G x, rfl⟩
    · rintro ⟨hpf, x, hxa, w, rfl⟩
      have hxdom : x ∈ dom f := haf.2.1.mem_trans hxa hdom
      have hweq : w = wfRec G x :=
        (apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hxdom)
      exact ⟨x, hxa, hweq ▸ rfl⟩
  rw [heq]
  exact restrict_mem hfM ha

/-- Convenience helper: if a `PureDelta0` predicate `P(p, n, r, l...)` defines a subset
`G n r = sep (fun p => P(p, n, r, l...)) domSet` with `domSet ∈ M` and `l ⊆ M`, then `G` maps
`M` into `M` and `y = G n r` is `Definable3 M`. -/
theorem sep_wfRec_mem_and_def {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    {domSet : ZFSet.{u}} (hDomM : domSet ∈ M) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M) :
    let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
      ZFSet.sep (fun p => P (envCons p (envCons n (envCons r (envOfList l))))) domSet
    (∀ n ∈ M, ∀ r ∈ M, G n r ∈ M) ∧ Definable3 M (fun n r y => y = G n r) := by
  intro G
  have hGM : ∀ n ∈ M, ∀ r ∈ M, G n r ∈ M := fun n hn r hr => by
    have hD := hP.toDefinable1 (M := M) (n :: r :: l) (fun z hz => by
      rcases List.mem_cons.mp hz with rfl | hz
      · exact hn
      · rcases List.mem_cons.mp hz with rfl | hz
        · exact hr
        · exact hl z hz)
    have hEq : (fun p => P (envCons p (envCons n (envCons r (envOfList l))))) =
        (fun p => P (envCons p (envOfList (n :: r :: l)))) := by
      funext p; congr 1; funext i; rcases i with _ | _ | _ | i <;> rfl
    rw [show G n r = ZFSet.sep (fun p => P (envCons p (envOfList (n :: r :: l)))) domSet from by
      simp only [G, hEq]]
    exact TransitiveModel.sep_mem_of_definable hD hDomM
  have hGDef : Definable3 M (fun n r y => y = G n r) := by
    -- `0=n, 1=r, 2=y, 3=domSet, 4+i=l[i]`:
    -- inside `ball 2` (p at 0): `0=p, 1=n, 2=r, 3=y, 4=domSet, 5+i=l[i]`.
    -- `P` expects `0=p, 1=n, 2=r, 3+i=l[i]`.
    let shiftP : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | k + 3 => k + 5
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ p ∈ ρ 2, p ∈ ρ 3 ∧ P (envCons p ρ ∘ shiftP)) ∧
        (∀ p ∈ ρ 3, P (envCons p ρ ∘ shiftP) → p ∈ ρ 2)) :=
      (PureDelta0.ball 2 ((PureDelta0.mem 0 4).and (hP.reindex shiftP))).and
      (PureDelta0.ball 3 ((hP.reindex shiftP).imp (PureDelta0.mem 0 3)))
    have hD3 := hRaw.toDefinable3 (M := M) (domSet :: l) (fun z hz => by
      rcases List.mem_cons.mp hz with rfl | hz <;> [exact hDomM; exact hl z hz])
    refine hD3.of_iff fun ρ _ => ?_
    have hComp : ∀ p, envCons p (envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2)
        (envOfList (domSet :: l))))) ∘ shiftP =
        envCons p (envCons (ρ 0) (envCons (ρ 1) (envOfList l))) := fun p => by
      funext i; rcases i with _ | _ | _ | i <;> rfl
    simp only [hComp, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    constructor
    · rintro ⟨h1, h2⟩; ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => h1 p hp, fun ⟨hp, hPp⟩ => h2 p hp hPp⟩
    · intro h; rw [h]
      exact ⟨fun p hp => ZFSet.mem_sep.mp hp, fun p hp hPp => ZFSet.mem_sep.mpr ⟨hp, hPp⟩⟩
  exact ⟨hGM, hGDef⟩

/-- Helper: any `PureDelta0` predicate is `DefinablePred M`. -/
theorem PureDelta0.toDefinablePred {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P) :
    DefinablePred M P := by
  obtain ⟨φ, _, hφ⟩ := h
  refine ⟨φ.reindex (2 * ·), fun _ => ∅, fun _ => TransitiveModel.empty_mem M, fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (fun _ => ∅) ∘ (2 * ·) = ρ := by
    funext i; exact interleave_even ρ (fun _ => ∅) i
  rw [hcomp]
  exact (hφ M TransitiveModel.trans ρ hρ).symm

/-- Membership of an ordered pair in a fixed ground-model set is definable. -/
theorem definablePred_pair_mem_const {c : ZFSet.{u}} (hc : c ∈ M) :
    DefinablePred M (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ c) :=
  (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hc 0 1).toDefinable

end TopologyByExample.Forcing
