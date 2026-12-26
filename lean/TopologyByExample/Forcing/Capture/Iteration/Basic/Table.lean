/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.MixTrees

/-!
# Enumerating all available names at each stem

At a proper cut choose an injection from the nice names into the
countable ordinals. At a tag reserved for a name and at any compatible
stem use that name. Else use a full cone. Repetitions are harmless.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
variable {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {m X U n s a b e ξ η T : ZFSet.{u}}

/-- An internal enumeration of all stems by the natural numbers. -/
structure Numbering (V : Set ZFSet.{u}) (m : ZFSet.{u}) : Prop where
  mem : m ∈ V
  fn : ZFSet.IsFunc ZFSet.omega (finSeqs ZFSet.omega) m
  onto : ∀ s ∈ finSeqs ZFSet.omega, ∃ n ∈ ZFSet.omega, apply m n = s

omit [TransitiveModel V] in
/-- A numbering of the finite sequences works in any larger model. -/
theorem Numbering.mono {W : Set ZFSet.{u}} (n : Numbering V m) (h : V ⊆ W) : Numbering W m :=
  ⟨h n.mem, n.fn, n.onto⟩

/-- The set of finite sequences admits a numbering. -/
theorem exists_numbering (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ m, Numbering V m := by
  have hS := finSeqs_mem_of_mem (omega_mem (M := V))
  obtain ⟨m, hm, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn hS hS
    (fun _ h ↦ h) isCountableIn_finSeqs_omega empty_mem_finSeqs_omega
  obtain ⟨hm, hf⟩ := (mem_funsIn omega_mem hS).mp hm
  refine ⟨m, hm, hf, fun s hs ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_ran.mp (show s ∈ ran m by rw [hr]; exact hs)
  exact ⟨n, (ZFSet.pair_mem_prod.mp (hf.1 hn)).1, apply_eq_of_mem (isFunction_of_isFunc hf) hn⟩

omit [TransitiveModel V] in
/-- A stem number always denotes a finite sequence. -/
theorem Numbering.stem (hm : Numbering V m) (hn : n ∈ ZFSet.omega) :
    apply m n ∈ finSeqs ZFSet.omega := apply_mem_codomain hm.fn hn

omit [TransitiveModel V] in
/-- Guide indices beyond the original numbering all use the empty stem. -/
theorem Numbering.stem_at (hm : Numbering V m) (n : ZFSet.{u}) :
    apply m n ∈ finSeqs ZFSet.omega := by
  by_cases hn : n ∈ ZFSet.omega
  · exact hm.stem hn
  rw [apply_eq_empty_of_notMem_dom (by rwa [dom_eq_of_isFunc hm.fn])]
  exact empty_mem_finSeqs_omega

open CapturePatterns
variable {wide : Bool}

/-- Every tag denotes a globally valid name, and all globally valid nice names
are denoted by tags at their prescribed stems. -/
def Indexes (V : Set ZFSet.{u}) [TransitiveModel V] (m P l U X : ZFSet.{u})
    (wide : Bool := false) : Prop :=
  ZFSet.IsFunc (entries V wide) (laverNiceB V P l) X ∧
  (∀ n ∈ letters V wide, ∀ ξ ∈ aleph1In V,
    Good V P l U (apply m n) (apply X (ZFSet.pair n ξ))) ∧
  ∀ n ∈ letters V wide, ∀ a ∈ laverNiceB V P l, Good V P l U (apply m n) a →
    ∃ ξ ∈ aleph1In V, apply X (ZFSet.pair n ξ) = a

/-- The test for an enumeration of local names is definable in all of its arguments. -/
theorem indexes_def (wide : Bool := false) :
    Def5 V (fun m P l U X ↦ Indexes V m P l U X wide) := by
  have he := entries_mem (V := V) wide
  have ho := letters_mem (V := V) (wide := wide)
  have hκ := aleph1In_mem (M := V)
  unfold Indexes
  bookdef [nice_def (V := V), nice_internal (V := V), apply_def (V := V),
    apply_internal (V := V), good_def (V := V)]

/-- The table of names, together with the data for its interpretation. -/
structure Table (P : ForcingPoset M.carrier) (m U X : ZFSet.{u})
    (wide : Bool := false) : Prop where
  top : P.one = ∅
  numbering : Numbering M.carrier m
  fan : FanName P U
  mem : X ∈ M.carrier
  indexes : Indexes M.carrier m P.P P.le U X wide

/-- At a proper cut the table can be chosen in the ground model. -/
theorem exists_table (ho : P.one = ∅) (hm : Numbering M.carrier m) (H : FanName P U)
    (hCH : CHIn M.carrier) (hc : HasCCC M.carrier P)
    (hs : HasInjectionIn M.carrier P.P (aleph1In M.carrier)) (wide : Bool := false) :
    ∃ X, Table P m U X wide := by
  obtain ⟨f, hfm, hf⟩ := nice_size hCH hc hs
  let B := laverNiceB M.carrier P.P P.le
  let R (e a : ZFSet.{u}) := ∀ n ∈ letters M.carrier wide,
      ∀ ξ ∈ aleph1In M.carrier,
    e = ZFSet.pair n ξ →
      Good M.carrier P.P P.le U (apply m n) a ∧
      ∀ b ∈ B, Good M.carrier P.P P.le U (apply m n) b → apply f b = ξ → a = b
  have hB : B ∈ M.carrier := laverNiceB_mem P.P_mem P.le_mem
  have hω := letters_mem (V := M.carrier) (wide := wide)
  have hκ := aleph1In_mem (M := M.carrier)
  have hP := P.P_mem
  have hl := P.le_mem
  have hU := H.toName.mem
  have hmem := hm.mem
  have hR : Definable2 M.carrier R := by
    unfold R
    bookdef [apply_def (V := M.carrier), apply_internal (V := M.carrier), good_def (V := M.carrier)]
  have h : ∀ e ∈ entries M.carrier wide, ∃ a ∈ B, R e a := by
    intro e he
    obtain ⟨n, -, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    by_cases hx : ∃ b ∈ B, Good M.carrier P.P P.le U (apply m n) b ∧ apply f b = ξ
    · obtain ⟨b, hb, hgb, hfb⟩ := hx
      refine ⟨b, hb, fun n' _ ξ' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hgb, fun a ha _ hfa ↦ hf.apply_inj hb ha (hfb.trans hfa.symm)⟩
    obtain ⟨a, ha, hga⟩ := H.cone ho (hm.stem_at n)
    refine ⟨a, ha, fun n' _ ξ' _ he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hga, fun b hb hg heq ↦ (hx ⟨b, hb, hg, heq⟩).elim⟩
  obtain ⟨X, hX, hx, hx'⟩ := exists_selector_of_definable (entries_mem wide) hB hR h
  refine ⟨X, ho, hm, H, hX, hx, ?_, ?_⟩
  · intro n hn ξ hξ
    exact (hx' _ (mem_entries.mpr ⟨hn, hξ⟩) n hn ξ hξ rfl).1
  intro n hn a ha hg
  have hξ := apply_mem_codomain hf.1 ha
  exact ⟨_, hξ, (hx' _ (mem_entries.mpr ⟨hn, hξ⟩) n hn _ hξ rfl).2 a ha hg rfl⟩

end TopologyByExample.Forcing.CaptureIteration
