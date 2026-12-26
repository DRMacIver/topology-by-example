/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.MixGuide

/-!
# A ground forcing at the first coordinate

If a dense subset of a forcing can be indexed by guide letters, a single
coordinate suffices to present it. Each letter already specifies a condition.
Thus the tag can be ignored, which gives both uniform meets and mixing.
Pure decisions on later intervals place no further requirements on this row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
  {P : ForcingPoset V} {D f j p q n m ξ η : ZFSet.{u}}

/-- A family of ground conditions indexed by guide letters and dense in the ground poset. -/
structure Seed (P : ForcingPoset V) (wide : Bool) where
  /-- Graph of the family. -/
  index : ZFSet.{u}
  mem : index ∈ V
  fn : ZFSet.IsFunc (letters V wide) P.P index
  dense : ∀ p ∈ P.P, ∃ n ∈ letters V wide, P.Le (apply index n) p

namespace Seed

/-- Every condition in the specified set occurs in the family. -/
def Covers (S : Seed P wide) (D : ZFSet.{u}) : Prop :=
  ∀ p ∈ D, ∃ n ∈ letters V wide, apply S.index n = p

/-- A dense subset of size at most the alphabet suffices. -/
theorem of_dense (hm : D ∈ V) (hs : D ⊆ P.P) (hd : P.IsDense D)
    (hsize : HasInjectionIn V D (letters V wide)) : ∃ S : Seed P wide, S.Covers D := by
  obtain ⟨_, hq, -⟩ := hd _ P.one_mem_P
  obtain ⟨a, ha, hf, ho⟩ := hasSurjectionIn_of_hasInjectionIn hm letters_mem hq hsize
  have h (q) (hq : q ∈ D) : ∃ n ∈ letters V wide, apply a n = q := by
    obtain ⟨n, hn, he⟩ := ho q hq
    exact ⟨n, hn, apply_eq_of_mem (isFunction_of_isFunc hf) he⟩
  refine ⟨⟨a, ha, ⟨?_, hf.2⟩, fun p hp ↦ ?_⟩, h⟩
  · intro z hz
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hs hx⟩
  obtain ⟨q, hq, hqp⟩ := hd p hp
  obtain ⟨n, hn, rfl⟩ := h q hq
  exact ⟨n, hn, hqp⟩

/-- In particular one can index the entire forcing. -/
theorem of_small (h : HasInjectionIn V P.P (letters V wide)) : ∃ S : Seed P wide, S.Covers P.P :=
  of_dense P.P_mem (fun _ hp ↦ hp) (fun p hp ↦ ⟨p, hp, P.le_refl _ hp⟩) h

variable (S : Seed P wide)

/-- The row which always compares the ground conditions specified by the guide letters. -/
def row (C : Plan V wide) (j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (C.pool j) (ZFSet.pairSep (fun e e' ↦
    ∃ n ∈ C.indices, ∃ ξ ∈ aleph1In V, ∃ m ∈ C.indices, ∃ η ∈ aleph1In V,
      e = ZFSet.pair n ξ ∧ e' = ZFSet.pair m η ∧ P.Le (apply S.index n) (apply S.index m))
    (entries V wide) (entries V wide))

/-- The comparison row belongs to the ground model. -/
theorem row_mem (C : Plan V wide) (hj : j ∈ V) : S.row C j ∈ V := by
  have ha := S.mem
  have hi := C.indices_mem
  have hw := aleph1In_mem (M := V)
  exact prod_mem (C.pool_mem hj) (pairSep_mem (by
    zfdef [le_def P, apply_def (V := V), apply_internal (V := V)])
      (entries_mem wide) (entries_mem wide))

/-- A test at the ground row depends only on the two letters. -/
theorem test_iff (hf : apply f j = S.row C j) (hp : p ∈ C.pool j)
    (hn : n ∈ C.indices) (hξ : ξ ∈ aleph1In V) (hm : m ∈ C.indices) (hη : η ∈ aleph1In V) :
    Test f j p (ZFSet.pair n ξ) (ZFSet.pair m η) ↔ P.Le (apply S.index n) (apply S.index m) := by
  rw [Test, hf, row, ZFSet.pair_mem_prod, Filling.pair_mem_pairSep]
  refine ⟨?_, fun h ↦ ⟨hp, mem_entries.mpr ⟨hn, hξ⟩, mem_entries.mpr ⟨hm, hη⟩,
    n, hn, ξ, hξ, m, hm, η, hη, rfl, rfl, h⟩⟩
  rintro ⟨-, -, -, n', -, ξ', -, m', -, η', -, he, he', h⟩
  rw [(ZFSet.pair_inj.mp he).1, (ZFSet.pair_inj.mp he').1]
  exact h

/-- The order laws reduce to those of the ground forcing. -/
theorem law (hf : apply f j = S.row C j) : C.Law f j where
  refl := by
    intro p e hp he
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    exact (S.test_iff hf (mem_pool.mpr hp) hn hξ hn hξ).mpr
      (P.le_refl _ (apply_mem_codomain S.fn hn))
  trans := by
    intro p e e' e'' hp he he' he'' h₁ h₂
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    obtain ⟨m, hm, η, hη, rfl⟩ := ZFSet.mem_prod.mp he'
    obtain ⟨k, hk, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp he''
    have h := mem_pool.mpr hp
    exact (S.test_iff hf h hn hξ hk hζ).mpr
      (((S.test_iff hf h hn hξ hm hη).mp h₁).trans ((S.test_iff hf h hm hη hk hζ).mp h₂))
  mono := by
    intro p q e e' hp hq _ he he' h
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    obtain ⟨m, hm, η, hη, rfl⟩ := ZFSet.mem_prod.mp he'
    exact (S.test_iff hf (mem_pool.mpr hp) hn hξ hm hη).mpr
      ((S.test_iff hf (mem_pool.mpr hq) hn hξ hm hη).mp h)
  meet := by
    intro n ξ η hn hξ hη
    have h := P.le_refl _ (apply_mem_codomain S.fn hn)
    exact ⟨ξ, hξ, fun _ hp ↦ ⟨(S.test_iff hf hp hn hξ hn hξ).mpr h,
      (S.test_iff hf hp hn hξ hn hη).mpr h⟩⟩

/-- With the letter fixed, every tag realises all instructions. -/
theorem mixes {M : CTM.{u}} {P : ForcingPoset M.carrier} {C : Plan M.carrier wide}
    (S : Seed P wide) {I : C.Iter f j} (hf : apply f j = S.row C j) : Mixes I := by
  intro n hn A _ hlabels _
  have hz := omega_subset_aleph1In (M := M.carrier) ZFSet.omega_zero
  refine ⟨∅, hz, fun p hp e he h ↦ ?_⟩
  obtain ⟨ξ, hξ, rfl⟩ := hlabels p hp e he h
  have hr := P.le_refl _ (apply_mem_codomain S.fn hn)
  exact ⟨(S.test_iff hf hp hn hz hn hξ).mpr hr, (S.test_iff hf hp hn hξ hn hz).mpr hr⟩

/-- The one-row book implementing the seed. -/
def book (C : Plan V wide) : ZFSet.{u} := {ZFSet.pair ∅ (S.row C ∅)}

private theorem book_fn (C : Plan V wide) : IsFunction (S.book C) := by
  refine ⟨fun z hz ↦ ⟨∅, S.row C ∅, ZFSet.mem_singleton.mp hz⟩, ?_⟩
  exact fun _ _ _ h h' ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).2.trans
    (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')).2.symm

/-- The comparison at zero in the one-row book. -/
theorem first (C : Plan V wide) : apply (S.book C) ∅ = S.row C ∅ :=
  apply_eq_of_mem (S.book_fn C) (ZFSet.mem_singleton.mpr rfl)

/-- A nonempty plan can start with the ground forcing. -/
theorem iter (h : ∅ ∈ C.κ) : C.Iter (S.book C) (insert ∅ ∅) := by
  refine ⟨singleton_mem (empty_mem _), ZFSet.isOrdinal_succ ZFSet.isOrdinal_empty,
    fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ h,
    singleton_mem (pair_mem (empty_mem _) (S.row_mem C (empty_mem _))), S.book_fn C,
    fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · rw [ZFSet.mem_singleton.mp hx]
    exact mem_dom.mpr ⟨_, ZFSet.mem_singleton.mpr rfl⟩
  rw [ZFSet.mem_singleton.mp hx]
  exact S.law (S.first C)

end Seed

end Plan

end TopologyByExample.Forcing.CaptureIteration
