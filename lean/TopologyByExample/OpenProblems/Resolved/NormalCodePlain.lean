/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeGeneric
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Systems without discrete separation requests

The same initial conditions are used for both the connected and the extremally
disconnected variants. A countable list at each base index allows each countable
set to be closed. Further coordinates can open closures in the second variant.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces.Plain

/-- A point and an auxiliary list for each base index. -/
def name : Pt ≃ Pt × (ℕ → Pt) := Classical.choice (Cardinal.eq.mp (by
  simp only [mk_prod, mk_arrow, sizePt, mk_nat, lift_id, continuum_power_aleph0,
    continuum_mul_self]))

/-- A closed discrete set, one or more points for every nonempty tag. -/
def D : Set Pt := {x | tag x ≠ none}

open Classical in
/-- Initial segments, countable lists and the distinguished set are zero off the centre. -/
def cfg (E : Prop) : Config where
  preset a x :=
    if x = (name a).1 then some 1 else
      if x < (name a).1 ∨ x ∈ D ∨ x ∈ range (name a).2 then some 0 else none
  permit _ := False
  cuts := E

/-- The distinguished set maps onto every nonempty tag and is uncountable. -/
theorem large : ¬D.Countable := by
  intro h
  obtain ⟨u, hu⟩ := manyPt _ ((h.image tag).preimage
    (f := some) (fun _ _ he => Option.some.inj he))
  obtain ⟨x, hx, _⟩ := realize ∅ countable_empty (fun _ => (0, none)) (some u) ∅ countable_empty
  exact hu ⟨x, by simp [D, hx], hx⟩

variable {E : Prop} (s : System (cfg E))

/-- A basic neighbourhood isolating the specified point from earlier points,
the other distinguished points and the rest of a countable set. -/
theorem isolate (x : Pt) (N : Set Pt) (hn : N.Countable) :
    ∃ U, IsOpen[s.space] U ∧ x ∈ U ∧ ∀ y ∈ U, y ≠ x → x < y ∧ y ∉ D ∧ y ∉ N := by
  let := s.space
  obtain ⟨u, hu⟩ := countable_iff_exists_subset_range.mp hn
  let a := name.symm (x, u)
  refine ⟨{y | 0 < (s.k (b a) y).1}, (coord_cont _ _).isOpen_preimage _ isOpen_Ioi,
    by simp [s.base_val, cfg, a], ?_⟩
  intro y hy he
  have h : ¬(y < x ∨ y ∈ D ∨ y ∈ range u) := by
    intro h
    change 0 < (s.k (b a) y).1 at hy
    rw [s.base_val] at hy
    have hp : (cfg E).preset a y = some 0 := by
      have h1 : y ≠ (name a).1 := by simpa [a] using he
      have h2 : y < (name a).1 ∨ y ∈ D ∨ y ∈ range (name a).2 := by simpa [a] using h
      exact (ite_eq_right h1).trans (ite_eq_left h2)
    rw [hp] at hy
    exact lt_irrefl _ hy
  push Not at h
  exact ⟨lt_of_le_of_ne h.1 he.symm, h.2.1, fun hm => h.2.2 (hu hm)⟩

/-- The countable list can exclude any specified other point. -/
theorem t1 : @T1Space Pt s.space := by
  let := s.space
  apply t1Space_iff_exists_open.mpr
  intro x y h
  obtain ⟨U, ho, hx, hu⟩ := isolate s x {y} (countable_singleton _)
  exact ⟨U, ho, hx, fun hy => (hu y hy h.symm).2.2 (mem_singleton _)⟩

/-- Every point outside a countable set has a neighbourhood missing that set. -/
theorem count_closed (N : Set Pt) (hn : N.Countable) : IsClosed[s.space] N := by
  let := s.space
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨U, ho, hm, h⟩ := isolate s x N hn
  exact ⟨U, fun y hy he => (h y hy (fun e => hx (e ▸ he))).2.2 he, ho, hm⟩

/-- No discrete values are needed in either variant. -/
theorem no_sep (i : Idx) (f : Pt → Option Pt) (h : s.rule i = .sep f) : False := by
  have hv := s.valid i
  rw [h] at hv
  exact hv.1

/-- The discrete part of every coordinate is constant. -/
theorem no_labels (i : Idx) (x : Pt) : (s.k i x).2 = none := by
  rw [s.value]
  cases e : s.rule i with
  | sep f => exact (no_sep s i f e).elim
  | _ => rfl

/-- The discrete part is also constant before imposing restrictions. -/
theorem raw_none (i : Idx) (v : Value) : (s.raw i v).2 = none := by
  unfold System.raw
  cases e : s.rule i with
  | sep f => exact (no_sep s i f e).elim
  | _ => rfl

/-- Realize the entire prescription, avoiding restrictions and any countable exception set. -/
theorem fresh (C : Set Idx) (hc : C.Countable) (v : Idx → Value) (S : Set Pt)
    (hs : S.Countable) :
    ∃ z, z ∉ S ∧ (∀ i ∈ C, s.clear i z) ∧ ∀ i ∈ C, free i z = v i := by
  let A (a : Pt) := insert (name a).1 (range (name a).2)
  have hA (a : Pt) : (A a).Countable := (countable_range _).insert _
  obtain ⟨z, ht, hz, he⟩ := realize C hc v none _
    (hs.union ((hc.preimage b_inj).biUnion fun a _ => hA a))
  refine ⟨z, fun h => lt_irrefl z (hz z (Or.inl h)), ?_, he⟩
  intro i hi a e
  subst i
  have h (y : Pt) (hy : y ∈ A a) : y < z :=
    hz y (Or.inr (mem_biUnion (show a ∈ b ⁻¹' C from hi) hy))
  have hlt := h _ (mem_insert _ _)
  have hn : z ∉ range (name a).2 := fun hm => lt_irrefl z (h z (mem_insert_of_mem _ hm))
  simp [cfg, hlt.ne', hlt.not_gt, D, ht, hn]

/-- Opening the closures gives exactly the final closure of every open set. -/
theorem extremal (he : E) : @ExtremallyDisconnected Pt s.space := by
  classical
  let := s.space
  constructor
  intro U hu
  let V := (closure U)ᶜ
  have hv : IsOpen V := isClosed_closure.isOpen_compl
  have dis : Disjoint U V := disjoint_left.mpr fun _ hx hy => hy (subset_closure hx)
  let W (x : Pt) := if x ∈ U then U else if x ∈ V then V else univ
  have ho (x : Pt) : IsOpen (W x) := by
    unfold W
    split_ifs <;> first | assumption | exact isOpen_univ
  have hm (x : Pt) : x ∈ W x := by unfold W; split_ifs <;> first | assumption | trivial
  obtain ⟨i, j, e, hi⟩ := capture s.k W ho hm (.inr (.inr U))
  have early (T : Set Pt) (h : ∀ x ∈ T, W x = T) : IsOpen[s.before i] T := by
    let := s.before i
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨B, hb, hm, hB⟩ := hi x
    exact ⟨B, (h x hx) ▸ hB, hb, hm⟩
  have hu' := early U fun x hx => ite_eq_left hx
  have hv' := early V fun x hx => by simp [W, hx, disjoint_right.mp dis hx]
  let T := closure[s.before i] U
  have hr : s.rule i = .cut U T := by
    have h : (cfg E).cuts ∧ IsOpen[s.before i] U := ⟨he, hu'⟩
    simp only [System.rule, process, e, ite_eq_left h, T]
  have hsub : T ⊆ closure U := by
    intro x hx
    by_contra hn
    let := s.before i
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _ hv' hn
    exact disjoint_left.mp dis hy' hy
  have hopen : IsOpen T ∧ IsClosed T := by
    have hc : Continuous (fun x => (s.k i x).1) := coord_cont _ _
    have h (x) : (s.k i x).1 = if x ∈ T then 0 else 1 := by rw [s.value, hr]; rfl
    constructor
    · convert (isClosed_singleton (X := ℝ) (x := 1)).isOpen_compl.preimage hc using 1
      ext x
      simp [h]
    · convert (isClosed_singleton (X := ℝ) (x := 0)).preimage hc using 1
      ext x
      simp [h]
  have ht : U ⊆ T := @subset_closure Pt (s.before i) U
  rw [Subset.antisymm (closure_minimal ht hopen.2) hsub]
  exact hopen.1

end TopologyByExample.OpenProblems.Resolved.CodedSpaces.Plain
