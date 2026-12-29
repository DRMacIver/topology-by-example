/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Extend
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Submodels.HTheta

/-!
# Hereditary data for a relation

The tag of a countable ordinal records two things. It specifies all
predecessors for the relation. It also says which finite sets up to
and including that ordinal have a common strict upper bound anywhere
in the relation. Both lists are hereditarily countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I D W F S i z x : ZFSet.{u}}

/-- A common strict upper bound for the finite set of rows. -/
@[expose] def Bound (W S a : ZFSet.{u}) : Prop :=
  ∃ y ∈ W, ∀ x ∈ a, x ∈ y ∧ ZFSet.pair x y ∈ S

/-- Data stored at one rank. The test can be ordinary membership
or membership after interpreting a table of forcing decisions. -/
@[expose] def Tag (test : ZFSet.{u} → ZFSet.{u} → Prop) (W F S z : ZFSet.{u}) : Prop :=
  fst z ∈ W ∧ (∀ x ∈ W, test x (fst (snd z)) ↔ ZFSet.pair x (fst z) ∈ S) ∧
    ∀ a ∈ F, (∀ x ∈ a, x ∈ fst z ∨ x = fst z) → (test a (snd (snd z)) ↔ Bound W S a)

/-- An index contains tags at all ranks, for the same relation. -/
@[expose] def Codes (test : ZFSet.{u} → ZFSet.{u} → Prop) (W F S i : ZFSet.{u}) : Prop :=
  (∀ z ∈ i, Tag test W F S z) ∧ ∀ x ∈ W, ∃ z ∈ i, fst z = x

/-- Each relation is coded and every index comes from such a relation. -/
@[expose] def Indexed (test : ZFSet.{u} → ZFSet.{u} → Prop) (W F D I : ZFSet.{u}) : Prop :=
  (∀ S ∈ D, ∃ i ∈ I, Codes test W F S i) ∧ ∀ i ∈ I, ∃ S ∈ D, Codes test W F S i

theorem Indexed.ranked {test} (h : Indexed test W F D I) : Ranked I W := by
  intro i hi z hz
  obtain ⟨_, -, h⟩ := h.2 i hi
  exact (h.1 z hz).1

private theorem definable_tag (hW : W ∈ V) (hF : F ∈ V) : Definable2 V (Tag (· ∈ ·) W F) := by
  unfold Tag Bound
  zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

private theorem definable_codes (hW : W ∈ V) (hF : F ∈ V) : Definable2 V (Codes (· ∈ ·) W F) := by
  unfold Codes
  zfdef [definable_tag hW hF, definable_fst (V := V)]
  exact fun _ h ↦ fst_mem h

local notation "HC" => heredCardLtIn V (aleph1In V)

/-- The finite tests involving only ranks at most x are hereditarily countable. -/
theorem finite_tests_hc (hx : x ∈ aleph1In V) : finSubsetsIn V (insert x x) ∈ HC := by
  have hw := aleph1In_mem (M := V)
  have hxv := trans hw hx
  have hxc := isCountableIn_of_mem_aleph1In hx
  have hxh := ordinal_mem_heredCardLtIn hw isCardinalIn_aleph1In hx
  have hy := insert_mem hxv hxv
  have hyc := isCountableIn_insert hxv hxv hxc
  have hyh := insert_mem_heredCardLtIn hw isRegularCardinalIn_aleph1In omega_mem_aleph1In hxh hxh
  refine mem_heredCardLtIn_of_subset hw isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (finSubsetsIn_mem hy) (fun a ha ↦ ?_) ⟨_, omega_mem_aleph1In,
      isCountableIn_finSubsetsIn hy hyc⟩
  obtain ⟨hm, ha, -⟩ := (mem_finSubsetsIn hy).mp ha
  exact subset_mem_heredCardLtIn_of_mem hw isCardinalIn_aleph1In hm hyh ha

private theorem tag_exists (hS : S ∈ V) (hs : ∀ y, ZFSet.pair y x ∈ S → y ∈ x)
    (hx : x ∈ aleph1In V) :
    ∃ z ∈ HC, Tag (· ∈ ·) (aleph1In V) (finSubsetsIn V (aleph1In V)) S z ∧ fst z = x := by
  have hw := aleph1In_mem (M := V)
  have hxv := trans hw hx
  have hxh := ordinal_mem_heredCardLtIn hw isCardinalIn_aleph1In hx
  let u := ZFSet.sep (fun y ↦ ZFSet.pair y x ∈ S) x
  have hu : u ∈ V := sep_mem_of_definable (by zfdef) hxv
  have huh := subset_mem_heredCardLtIn_of_mem hw isCardinalIn_aleph1In hu hxh ZFSet.sep_subset
  have hy := insert_mem hxv hxv
  let v := ZFSet.sep (Bound (aleph1In V) S) (finSubsetsIn V (insert x x))
  have hv : v ∈ V := sep_mem_of_definable (by unfold Bound; zfdef) (finSubsetsIn_mem hy)
  have hfh := finite_tests_hc hx
  have hvh := subset_mem_heredCardLtIn_of_mem hw isCardinalIn_aleph1In hv hfh ZFSet.sep_subset
  refine ⟨_, pair_mem_heredCardLtIn hw isRegularCardinalIn_aleph1In omega_mem_aleph1In hxh
    (pair_mem_heredCardLtIn hw isRegularCardinalIn_aleph1In omega_mem_aleph1In huh hvh),
    ?_, fst_pair⟩
  simp only [Tag, fst_pair, snd_pair, u, v, ZFSet.mem_sep]
  refine ⟨hx, fun y _ ↦ and_iff_right_of_imp (hs y), fun a ha h ↦ and_iff_right ?_⟩
  obtain ⟨ha, -, hf⟩ := (mem_finSubsetsIn hw).mp ha
  exact (mem_finSubsetsIn hy).mpr ⟨ha,
    fun z hz ↦ ZFSet.mem_insert_iff.mpr (Or.symm (h z hz)), hf⟩

/-- All the required indices can be chosen among sets of hereditarily countable objects. -/
theorem indices (hD : D ∈ V) (hlt : ∀ S ∈ D, ∀ x y, ZFSet.pair x y ∈ S → x ∈ y) :
    ∃ I ∈ V, (∀ i ∈ I, i ⊆ HC) ∧
      Indexed (· ∈ ·) (aleph1In V) (finSubsetsIn V (aleph1In V)) D I := by
  have hw := aleph1In_mem (M := V)
  have hh := heredCardLtIn_mem hw
  have ht := definable_tag hw (finSubsetsIn_mem hw)
  have hc := definable_codes hw (finSubsetsIn_mem hw)
  let I := ZFSet.sep (fun i ↦ ∃ S ∈ D, Codes (· ∈ ·) (aleph1In V) (finSubsetsIn V (aleph1In V)) S i)
    (powersetIn V HC)
  have hi : I ∈ V := sep_mem_of_definable (by zfdef [hc]) (powersetIn_mem hh)
  refine ⟨_, hi, fun _ h ↦ ((mem_powersetIn hh).mp (ZFSet.mem_sep.mp h).1).2,
    fun S hS ↦ ?_, fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  let i := ZFSet.sep (Tag (· ∈ ·) (aleph1In V) (finSubsetsIn V (aleph1In V)) S) HC
  have hm := trans hD hS
  have him : i ∈ V := sep_mem_of_definable (by zfdef [ht]) hh
  have h : Codes (· ∈ ·) (aleph1In V) (finSubsetsIn V (aleph1In V)) S i := by
    refine ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).2, fun x hx ↦ ?_⟩
    obtain ⟨z, hz, ht, he⟩ := tag_exists hm (fun y ↦ hlt S hS y x) hx
    exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, ht⟩, he⟩
  exact ⟨i, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hh).mpr ⟨him, ZFSet.sep_subset⟩, S, hS, h⟩, h⟩

end TopologyByExample.Forcing.FreeBranches
