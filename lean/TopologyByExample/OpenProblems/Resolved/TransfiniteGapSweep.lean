/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapCylinder
import Mathlib.Tactic

/-!
# Nonvanishing across finitely many cuts

An arbitrary bit constant with the prescribed values near the ends of an
interval suspends a relative obstruction. The bits for the earlier coordinates
can depend on the entire enlarged cylinder.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

namespace Lists
open Filter Topology Set
open scoped unitInterval

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

/-- The cochain is already zero near every point. -/
theorem Away.trivial {a : Co X} (h : Away a univ) (A : Set X) : Trivial a A := by
  refine ⟨0, away_zero _, ?_⟩
  exact h.add (away_zero univ).d

/-- Transfer exactness across the new coordinate. -/
theorem suspend [CompactSpace X] {A : Set X} (hA : IsCompact A) {a : Co (X × I)}
    (ha : Away a (A ×ˢ univ)) (hd : Away (d a) univ) (he : a [] = 0)
    {q : X × I → Bit} (h₀ : ∀ x, q (x, 0) = 0) (h₁ : ∀ x, q (x, 1) = 1)
    {B : Set (X × I)} (hl : A ×ˢ univ ⊆ B)
    (hb : ∀ x, (x, (0 : I)) ∈ B) (ht : ∀ x, (x, (1 : I)) ∈ B)
    (h : Trivial (cut q a) B) : Trivial (pre (atTime 1) a) A := by
  obtain ⟨b, hB, hc⟩ := h
  let c := times q a + b
  have hside : Away c (A ×ˢ univ) := (ha.times q).add fun p hp ↦ hB p (hl hp)
  have hclosed : Away (d c) univ := by
    have e : d c = (cut q a + d b) + times q (d a) := by
      unfold c cut
      rw [d_add]
      funext w
      simp only [Pi.add_apply]
      grind only
    rw [e]
    exact hc.add (hd.times q)
  have e₀ : pre (atTime 0) c = pre (atTime 0) b := by
    funext w
    cases w <;> simp [pre, c, times, atTime, h₀]
  have e₁ : pre (atTime 1) c + pre (atTime 1) a = pre (atTime 1) b := by
    funext w
    cases w <;> simp [pre, c, times, atTime, h₁, he]
    grind only
  have hbot : Away (pre (atTime 0) c) univ := by
    rw [e₀]
    exact hB.pre (continuous_time 0) fun x _ ↦ hb x
  have hend := ends hA hside hclosed (hbot.trivial A)
  refine transport (a := pre (atTime 1) c) ?_ hend
  rw [e₁]
  exact (hB.pre (continuous_time 1) (B := univ) fun x _ ↦ ht x).trivial _

/-- Apply a finite sequence of cuts, with the first coordinate outermost. -/
def sweep : {k : ℕ} → (Fin k → X → Bit) → Co X → Co X
  | 0, _, a => a
  | _ + 1, q, a => cut (q 0) (sweep (fun i ↦ q i.succ) a)

omit [TopologicalSpace X] in
/-- The empty tuple stays zero. -/
theorem sweep_nil (q : Fin n → X → Bit) {a : Co X} (ha : a [] = 0) : sweep q a [] = 0 := by
  cases n with
  | zero => exact ha
  | succ n => simp [sweep, cut, times, d]

omit [TopologicalSpace X] in
/-- Sweep commutes with the coboundary. -/
theorem d_sweep (q : Fin n → X → Bit) (a : Co X) : d (sweep q a) = sweep q (d a) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sweep, d_cut, ih, sweep]

omit [TopologicalSpace X] in
/-- Sweep commutes with sums. -/
theorem sweep_add (q : Fin n → X → Bit) (a b : Co X) :
    sweep q (a + b) = sweep q a + sweep q b := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sweep, ih, cut_add, sweep, sweep]

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- Restriction to a face restricts every bit. -/
theorem pre_sweep (f : X → Y) (q : Fin n → Y → Bit) (a : Co Y) :
    pre f (sweep q a) = sweep (fun i ↦ q i ∘ f) (pre f a) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sweep, pre_cut, ih, sweep]

/-- Local vanishing is preserved by all the cuts. -/
theorem Away.sweep {a : Co X} {A : Set X} (ha : Away a A) (q : Fin n → X → Bit) :
    Away (Lists.sweep q a) A := by
  induction n with
  | zero => exact ha
  | succ n ih =>
    intro p hp
    obtain ⟨U, hu, e⟩ := ih (fun i ↦ q i.succ) p hp
    exact ⟨U, hu, e.cut _⟩

/-- A locally constant bit kills the product near that point. -/
theorem away_sweep {a : Co X} (ha : a [] = 0) (q : Fin n → X → Bit) (p : X)
    (i : Fin n) (r : Bit) (h : ∀ᶠ x in 𝓝 p, q i x = r) :
    ∃ U ∈ 𝓝 p, ZeroOn (sweep q a) U := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    cases i using Fin.cases with
    | zero =>
      rw [sweep]
      exact ⟨{x | q 0 x = r}, h, cut_const (sweep_nil _ ha) (r := r) fun _ hx ↦ hx⟩
    | succ i =>
      obtain ⟨U, hu, e⟩ := ih (fun i ↦ q i.succ) i h
      exact ⟨U, hu, e.cut _⟩

/-- The union of all wall pairs. -/
def walls (u : Fin n → X → I) : Set X := {x | ∃ i, u i x = 0 ∨ u i x = 1}

/-- Each bit has the specified germ on the corresponding walls. -/
def Adapted (u : Fin n → X → I) (q : Fin n → X → Bit) : Prop :=
  ∀ i p, (u i p = 0 → ∀ᶠ x in 𝓝 p, q i x = 0) ∧ (u i p = 1 → ∀ᶠ x in 𝓝 p, q i x = 1)

/-- The product is zero near all the walls. -/
theorem Adapted.away {u : Fin n → X → I} {q : Fin n → X → Bit} (hq : Adapted u q)
    {a : Co X} (ha : a [] = 0) : Away (sweep q a) (walls u) := by
  rintro p ⟨i, h | h⟩
  · exact away_sweep ha q p i 0 ((hq i p).1 h)
  · exact away_sweep ha q p i 1 ((hq i p).2 h)

/-- A nonvanishing relative test for every choice of bits. -/
def Test (u : Fin n → X → I) (a : Co X) : Prop :=
  ∀ q, Adapted u q → ¬ Trivial (sweep q a) (walls u)

/-- Add an interval coordinate to the tests. -/
def longer (u : Fin n → X → I) : Fin (n + 1) → X × I → I :=
  Fin.cons Prod.snd (fun i ↦ u i ∘ Prod.fst)

/-- All tests persist on taking a cylinder. -/
theorem Test.longer [CompactSpace X] {u : Fin n → X → I} {a : Co X} (h : Test u a)
    (hu : ∀ i, Continuous (u i)) (ha : a [] = 0) (hd : Away (d a) univ) :
    Test (Lists.longer u) (pre Prod.fst a) := by
  intro q hq he
  let r := fun i : Fin n ↦ q i.succ
  let v := fun i : Fin n ↦ u i ∘ (Prod.fst : X × I → X)
  have hr : Adapted v r := by
    intro i p
    simpa only [Lists.longer, Fin.cons_succ] using hq i.succ p
  have ht : Adapted u (fun i ↦ r i ∘ atTime 1) := by
    intro i p
    exact ⟨fun e ↦ (continuous_time 1).continuousAt.eventually ((hr i (p, 1)).1 e),
      fun e ↦ (continuous_time 1).continuousAt.eventually ((hr i (p, 1)).2 e)⟩
  have hw : IsCompact (walls u) := by
    have e : walls u = ⋃ i, u i ⁻¹' ({0, 1} : Set I) := by
      ext x
      simp [walls]
    rw [e]
    exact (isClosed_iUnion_of_finite fun i ↦
      ((Set.finite_singleton (1 : I)).insert 0).isClosed.preimage (hu i)).isCompact
  have hl : Away (sweep r (pre Prod.fst a)) (walls u ×ˢ (univ : Set I)) := by
    rintro ⟨x, t⟩ ⟨⟨i, hi⟩, _⟩
    exact hr.away (a := pre Prod.fst a) ha (x, t) ⟨i, hi⟩
  have hc : Away (d (sweep r (pre (Prod.fst : X × I → X) a))) univ := by
    rw [d_sweep, d_pre]
    exact (hd.pre continuous_fst (mapsTo_univ _ _)).sweep _
  have htop := suspend hw hl hc (sweep_nil r (a := pre Prod.fst a) ha)
    (q := q 0) (fun x ↦ ((hq 0 (x, 0)).1 rfl).self_of_nhds)
    (fun x ↦ ((hq 0 (x, 1)).2 rfl).self_of_nhds) (B := walls (Lists.longer u))
    (by
      rintro ⟨x, t⟩ ⟨⟨i, hi⟩, _⟩
      exact ⟨i.succ, by simpa only [Lists.longer, Fin.cons_succ, Function.comp_apply] using hi⟩)
    (fun _ ↦ ⟨0, .inl rfl⟩) (fun _ ↦ ⟨0, .inr rfl⟩) he
  have ef : pre (atTime 1) (pre Prod.fst a) = a := by
    funext w
    simp [pre, List.map_map, Function.comp_def, atTime]
  rw [pre_sweep, ef] at htop
  exact h _ ht htop

end Lists
end TopologyByExample.OpenProblems.Resolved.Gap
