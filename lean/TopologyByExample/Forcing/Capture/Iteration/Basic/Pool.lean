/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Patterns
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.Model.Elements

/-!
# Conditions of the coherent iteration

We index the names available at each stem by the countable ordinals,
allowing repetitions. Thus the sets of conditions do not depend on how
the names are chosen. Only the comparisons depend on the iterands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {i j k x e n ξ p E : ZFSet.{u}}

/-- The length of the iteration and its coherent family of guides. -/
structure Plan (V : Set ZFSet.{u}) [TransitiveModel V] (wide : Bool := false) where
  /-- Length of the iteration. -/
  κ : ZFSet.{u}
  /-- Base parameter for the pattern family. -/
  B : ZFSet.{u}
  sys : CapturePatterns.System V κ B wide
  ord : ZFSet.IsOrdinal κ

namespace Plan

variable {wide : Bool} {C : Plan V wide}

/-- The guide indices used by this iteration. -/
abbrev indices (_C : Plan V wide) := letters V wide

/-- The index set belongs to the ground model. -/
theorem indices_mem (C : Plan V wide) : C.indices ∈ V := letters_mem

/-- All conditions, without a cut on the support. -/
def reservoir (C : Plan V wide) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ guide p C.indices ∈ patterns V C.κ C.B wide)
    (cntPartialFunsIn V C.κ (entries V wide))

/-- The conditions through stage `i`, using coordinates strictly below `i`. -/
def pool (C : Plan V wide) (i : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ dom p ⊆ i) C.reservoir

/-- Condition membership described in terms of the graph and the guide. -/
structure Valid (C : Plan V wide) (i p : ZFSet.{u}) : Prop where
  mem : p ∈ V
  sub : p ⊆ ZFSet.prod C.κ (entries V wide)
  fn : IsFunction p
  bound : dom p ⊆ i
  pattern : guide p C.indices ∈ patterns V C.κ C.B wide

/-- The set containing all conditions belongs to the ground model. -/
theorem reservoir_mem (C : Plan V wide) : C.reservoir ∈ V := by
  have hT := patterns_mem (wide := wide) C.sys.coords C.sys.mem
  have hI := C.indices_mem
  exact sep_mem_of_definable (by zfdef [guideOn_def hI, guideOn_internal hI])
    (cntPartialFunsIn_mem C.sys.coords (entries_mem wide))

/-- The set of conditions through any cut belongs to the ground model. -/
theorem pool_mem (C : Plan V wide) (hi : i ∈ V) : C.pool i ∈ V :=
  sep_mem_of_definable (by zfdef) C.reservoir_mem

/-- The set of conditions is a definable function of the cut. -/
theorem pool_def (C : Plan V wide) : Definable2 V (fun P i ↦ P = C.pool i) := by
  have hm := C.reservoir_mem
  have h : Definable2 V (fun P i ↦ ∀ p ∈ V, p ∈ P ↔ p ∈ C.reservoir ∧ dom p ⊆ i) := by
    zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = C.pool (ρ 1)
  rw [eq_iff_forall_mem (hρ 0) (C.pool_mem (hρ 1))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl (by rw [pool, ZFSet.mem_sep])

/-- The positions of the entries are precisely the coordinates of the guide. -/
theorem Valid.dom_eq (h : C.Valid i p) : dom (guide p C.indices) = dom p := by
  ext x
  constructor
  · intro h
    obtain ⟨n, hn⟩ := mem_dom.mp h
    exact mem_dom.mpr ⟨_, (pair_mem_guide.mp hn).2.choose_spec⟩
  · intro hx
    obtain ⟨e, he⟩ := mem_dom.mp hx
    obtain ⟨n, hn, ξ, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (h.sub he)).2
    exact mem_dom.mpr ⟨n, pair_mem_guide.mpr ⟨hn, ξ, he⟩⟩

/-- Supports of conditions are countable in the ground model. -/
theorem Valid.countable (h : C.Valid i p) : IsCountableIn V (dom p) := by
  rw [← h.dom_eq]
  exact C.sys.countable h.pattern

/-- Membership in the set of conditions. -/
theorem mem_pool : p ∈ C.pool i ↔ C.Valid i p := by
  rw [pool, ZFSet.mem_sep, reservoir, ZFSet.mem_sep,
    mem_cntPartialFunsIn C.sys.coords (entries_mem wide)]
  exact ⟨fun ⟨⟨⟨hm, hs, hf, _⟩, hg⟩, hd⟩ ↦ ⟨hm, hs, hf, hd, hg⟩,
    fun h ↦ ⟨⟨⟨h.mem, h.sub, h.fn, h.countable⟩, h.pattern⟩, h.bound⟩⟩

/-- The empty condition at any stage. -/
theorem empty_valid (C : Plan V wide) (i : ZFSet.{u}) : C.Valid i ∅ := by
  refine ⟨empty_mem _, ZFSet.empty_subset _, ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    fun _ h ↦ (ZFSet.notMem_empty _ (mem_dom.mp h).choose_spec).elim, ?_⟩
  rw [guide_empty]
  exact C.sys.empty

namespace Valid

/-- Enlarging the cut preserves a condition. -/
theorem mono (h : C.Valid i p) (hi : i ⊆ j) : C.Valid j p :=
  ⟨h.mem, h.sub, h.fn, fun _ hx ↦ hi (h.bound hx), h.pattern⟩

/-- The coordinate of an entry belongs to the iteration length. -/
theorem coord (h : C.Valid i p) (hx : x ∈ dom p) : x ∈ C.κ :=
  (ZFSet.pair_mem_prod.mp (h.sub (pair_apply_mem h.fn hx))).1

/-- Evaluation at a supported coordinate yields an entry. -/
theorem entry (h : C.Valid i p) (hx : x ∈ dom p) : apply p x ∈ entries V wide :=
  (ZFSet.pair_mem_prod.mp (h.sub (pair_apply_mem h.fn hx))).2

/-- Recognise a guide value by the form of the entry. -/
theorem guide_iff (h : C.Valid i p) (hx : x ∈ dom p) :
    ZFSet.pair x n ∈ guide p C.indices ↔ ∃ ξ ∈ aleph1In V, apply p x = ZFSet.pair n ξ := by
  constructor
  · intro hg
    obtain ⟨-, ξ, hξ⟩ := pair_mem_guide.mp hg
    exact ⟨ξ, (mem_entries.mp (ZFSet.pair_mem_prod.mp (h.sub hξ)).2).2, apply_eq_of_mem h.fn hξ⟩
  · rintro ⟨ξ, -, he⟩
    have hh := h.entry hx
    rw [he] at hh
    exact pair_mem_guide.mpr ⟨(mem_entries.mp hh).1, ξ, he ▸ pair_apply_mem h.fn hx⟩

/-- Each supported coordinate has an entry consisting of its guide value and a tag. -/
theorem parts (h : C.Valid i p) (hx : x ∈ dom p) :
    ∃ n ∈ C.indices, ∃ ξ ∈ aleph1In V, ZFSet.pair x n ∈ guide p C.indices ∧
      apply p x = ZFSet.pair n ξ := by
  obtain ⟨n, hn, ξ, hξ, he⟩ := ZFSet.mem_prod.mp (h.entry hx)
  exact ⟨n, hn, ξ, hξ, (h.guide_iff hx).mpr ⟨ξ, hξ, he⟩, he⟩

/-- Restricting a condition to any internal set of coordinates preserves validity. -/
theorem cut (h : C.Valid i p) (hE : E ∈ V) : C.Valid E (restrict p E) := by
  refine ⟨restrict_mem h.mem hE, fun _ hx ↦ h.sub (mem_restrict.mp hx).1,
    isFunction_restrict h.fn, ?_, ?_⟩
  · rw [dom_restrict]
    exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
  · rw [guide_restrict]
    exact C.sys.cut hE h.pattern

/-- A condition restricted to any larger cut is unchanged. -/
theorem cut_eq (h : C.Valid i p) (hi : i ⊆ j) : restrict p j = p := by
  ext x
  refine ⟨fun hx ↦ (mem_restrict.mp hx).1, fun hx ↦ ?_⟩
  obtain ⟨k, e, rfl⟩ := h.fn.1 x hx
  exact pair_mem_restrict.mpr ⟨hx, hi (h.bound (mem_dom.mpr ⟨e, hx⟩))⟩

/-- The guide is a condition of the pattern order at the same cut. -/
theorem guide_mem (h : C.Valid i p) (hi : i ∈ V) : guide p C.indices ∈ (C.sys.poset hi).P :=
  System.mem_poset.mpr ⟨h.pattern, by rw [h.dom_eq]; exact h.bound⟩

end Valid

end Plan

end TopologyByExample.Forcing.CaptureIteration
