/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Table

/-!
# One row of the comparison book

The row records inclusion of the two tree names forced by a condition
of the prefix. It can be read both by an internal formula and by
quantifying over all generic extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
variable {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {A l U X m n ξ η a b p s T : ZFSet.{u}}

open CapturePatterns
variable {wide : Bool}

/-- All possible comparison triples over a condition set. -/
def triples (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) (wide : Bool := false) :=
  ZFSet.prod A (ZFSet.prod (entries V wide) (entries V wide))

/-- The triples form a set of the model. -/
theorem triples_mem (hA : A ∈ V) (wide : Bool := false) : triples V A wide ∈ V :=
  prod_mem hA (prod_mem (entries_mem wide) (entries_mem wide))

/-- The row induced by an enumeration of nice tree names. -/
def row (V : Set ZFSet.{u}) [TransitiveModel V] (A l X : ZFSet.{u}) (wide : Bool := false) :=
  ZFSet.sep (fun z ↦ ∃ p ∈ A, ∃ a ∈ entries V wide, ∃ b ∈ entries V wide,
    z = ZFSet.pair p (ZFSet.pair a b) ∧ ForcedSub V A l p (apply X a) (apply X b))
    (triples V A wide)

/-- The row is internal. -/
theorem row_mem (hA : A ∈ V) (hl : l ∈ V) (hX : X ∈ V) (wide : Bool := false) :
    row V A l X wide ∈ V := by
  have he := entries_mem (V := V) wide
  refine sep_mem_of_definable ?_ (triples_mem hA wide)
  bookdef [apply_def (V := V), apply_internal (V := V), sub_def (V := V)]

/-- Membership of any element in the row. -/
theorem mem_row {z : ZFSet.{u}} : z ∈ row V A l X wide ↔ ∃ p ∈ A, ∃ a ∈ entries V wide,
    ∃ b ∈ entries V wide, z = ZFSet.pair p (ZFSet.pair a b) ∧
      ForcedSub V A l p (apply X a) (apply X b) := by
  rw [row, ZFSet.mem_sep]
  refine ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨p, hp, a, ha, b, hb, rfl, -⟩ := h
  exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩

/-- The row as a definable function of the order and table. -/
theorem row_def (wide : Bool := false) : Def4 V (fun y A l X ↦ y = row V A l X wide) := by
  have he := entries_mem (V := V) wide
  have h : Def4 V (fun y A l X ↦ ∀ z ∈ V, z ∈ y ↔ ∃ p ∈ A, ∃ a ∈ entries V wide,
      ∃ b ∈ entries V wide, z = ZFSet.pair p (ZFSet.pair a b) ∧
        ForcedSub V A l p (apply X a) (apply X b)) := by
    bookdef [apply_def (V := V), apply_internal (V := V), sub_def (V := V)]
  unfold Def4 at *
  refine h.of_iff fun ρ hρ ↦ ?_
  beta_reduce
  rw [internal_ext (hρ 0) (row_mem (hρ 1) (hρ 2) (hρ 3) wide)]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl mem_row.symm

/-- The test for a comparison of two known entries. -/
theorem pair_mem_row (hp : p ∈ A) (ha : a ∈ entries V wide) (hb : b ∈ entries V wide) :
    ZFSet.pair p (ZFSet.pair a b) ∈ row V A l X wide ↔
      ForcedSub V A l p (apply X a) (apply X b) := by
  rw [mem_row]
  refine ⟨?_, fun h ↦ ⟨p, hp, a, ha, b, hb, rfl, h⟩⟩
  rintro ⟨_, -, _, -, _, -, he, h⟩
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact h

namespace Table

variable (L : Table P m U X wide)
include L

/-- The name denoted by an entry. -/
theorem name (ha : a ∈ entries M.carrier wide) : Name P (apply X a) :=
  nice_name L.top (apply_mem_codomain L.indexes.1 ha)

/-- The actual tree and its stem at a given entry. -/
theorem tree (hG : IsGeneric P G) (hn : n ∈ letters M.carrier wide) (hξ : ξ ∈ aleph1In M.carrier) :
    val G (apply X (ZFSet.pair n ξ)) ∈ (L.fan.system hG).poset.P ∧
      (L.fan.system hG).Stem (val G (apply X (ZFSet.pair n ξ))) (apply m n) :=
  (good_iff L.top L.fan (L.numbering.stem_at n) (L.name (mem_entries.mpr ⟨hn, hξ⟩))).mp
    (L.indexes.2.1 n hn ξ hξ) G hG

/-- Any entry denotes a condition. -/
theorem condition (hG : IsGeneric P G) (ha : a ∈ entries M.carrier wide) :
    val G (apply X a) ∈ (L.fan.system hG).poset.P := by
  obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp ha
  exact (L.tree hG hn hξ).1

/-- Any actual tree is available at every number coding its stem. -/
theorem tag (hG : IsGeneric P G) (hn : n ∈ letters M.carrier wide)
    (ht : T ∈ (L.fan.system hG).poset.P) (hs : (L.fan.system hG).Stem T (apply m n)) :
    ∃ ξ ∈ aleph1In M.carrier, val G (apply X (ZFSet.pair n ξ)) = T := by
  obtain ⟨a, ha, hga, he⟩ := L.fan.represent L.top hG ht hs
  obtain ⟨ξ, hξ, h⟩ := L.indexes.2.2 n hn a ha hga
  exact ⟨ξ, hξ, by rw [h, he]⟩

/-- Every actual condition is represented in the table. -/
theorem entry (hG : IsGeneric P G) (ht : T ∈ (L.fan.system hG).poset.P) :
    ∃ a ∈ entries M.carrier wide, val G (apply X a) = T := by
  obtain ⟨hl, s, hs⟩ := (L.fan.system hG).mem_poset.mp ht
  obtain ⟨n, hn, he⟩ := L.numbering.onto s (hl.2.1 hs.1)
  have hn' : n ∈ letters M.carrier wide := omega_subset_letters hn
  obtain ⟨ξ, hξ, hv⟩ := L.tag hG hn' ht (by rw [he]; exact hs)
  exact ⟨_, mem_entries.mpr ⟨hn', hξ⟩, hv⟩

/-- A comparison in the row is respected in every generic extension through the prefix. -/
theorem row_iff (hp : p ∈ P.P) (ha : a ∈ entries M.carrier wide) (hb : b ∈ entries M.carrier wide) :
    ZFSet.pair p (ZFSet.pair a b) ∈ row M.carrier P.P P.le X wide ↔
      ∀ G, IsGeneric P G → p ∈ G → val G (apply X a) ⊆ val G (apply X b) :=
  (pair_mem_row hp ha hb).trans (sub_iff (L.name ha) (L.name hb) hp)

/-- Any comparison in this generic extension is recorded at some prefix in the filter. -/
theorem row_truth (hG : IsGeneric P G) (ha : a ∈ entries M.carrier wide)
    (hb : b ∈ entries M.carrier wide) :
    val G (apply X a) ⊆ val G (apply X b) ↔
      ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ row M.carrier P.P P.le X wide :=
  (sub_truth (L.name ha) (L.name hb) hG).trans (exists_congr fun _ ↦ and_congr_right fun hp ↦
    (pair_mem_row (hG.subset hp) ha hb).symm)

/-- Intersections of two names at the same number are represented by one tag. -/
theorem meet (hn : n ∈ letters M.carrier wide) (hξ : ξ ∈ aleph1In M.carrier)
    (hη : η ∈ aleph1In M.carrier) : ∃ ζ ∈ aleph1In M.carrier,
      ∀ G, IsGeneric P G → val G (apply X (ZFSet.pair n ζ)) =
        val G (apply X (ZFSet.pair n ξ)) ∩ val G (apply X (ZFSet.pair n η)) := by
  obtain ⟨a, ha, hg, he⟩ := L.fan.inter L.top (L.numbering.stem_at n)
    (L.name (mem_entries.mpr ⟨hn, hξ⟩)) (L.name (mem_entries.mpr ⟨hn, hη⟩))
    (L.indexes.2.1 n hn ξ hξ) (L.indexes.2.1 n hn η hη)
  obtain ⟨ζ, hζ, h⟩ := L.indexes.2.2 n hn a ha hg
  exact ⟨ζ, hζ, fun G hG ↦ by rw [h, he G hG]⟩

end Table

end TopologyByExample.Forcing.CaptureIteration
