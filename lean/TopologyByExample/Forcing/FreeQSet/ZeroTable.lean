/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Zero
public import TopologyByExample.Forcing.FreeQSet.Basic
import TopologyByExample.Forcing.HechlerSplitting.Combine

/-!
# Decision tables for the two families of Cohen reals

Record the one-stage conditions already specifying a given bit. In any nonempty
iteration prefix, the table reads exactly the bits in the first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

/-- Every code in the first coordinate supplies the bits it specifies. -/
@[expose] def Links (M : CTM.{u}) (e b T : ZFSet.{u}) : Prop :=
  ∀ {B : Book M} {α} {hα : B.Index α} {G}, IsGeneric (B.poset hα) G → ∅ ∈ α →
    ∀ {ξ x}, ξ ∈ aleph1In M.carrier → Reads T (genericSet (B.poset hα) G) ξ x →
      ∀ {i n l}, i ∈ B.coord G ∅ → n ∈ ZFSet.omega → l ∈ zfNat 2 →
        ZFSet.pair (ZFSet.pair (ZFSet.pair b ξ) n) l ∈ apply e i → ZFSet.pair n l ∈ x

/-- The one-stage conditions specifying bits in family `b`. -/
@[expose] def decisions (M : CTM.{u}) (e b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p z ↦ ∃ i ∈ aleph1In M.carrier, ZFSet.pair ∅ i ∈ p ∧
    ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ∃ l ∈ zfNat 2,
      z = ZFSet.pair ξ (ZFSet.pair n l) ∧
      ZFSet.pair (ZFSet.pair (ZFSet.pair b ξ) n) l ∈ apply e i)
    (fsDomain M.carrier (insert ∅ ∅))
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega (zfNat 2)))

variable {M : CTM.{u}} {e b p z ξ n l : ZFSet.{u}}

theorem decisions_mem (he : e ∈ M.carrier) (hb : b ∈ zfNat 2) : decisions M e b ∈ M.carrier := by
  have hw := aleph1In_mem (M := M.carrier)
  have hbm := trans (zfNat_two_mem (M := M.carrier)) hb
  exact pairSep_mem (by zfdef) (fsDomain_mem (zfNat_mem 1))
    (prod_mem hw (prod_mem omega_mem zfNat_two_mem))

theorem decisions_domain (h : ZFSet.pair p z ∈ decisions M e b) :
    p ∈ fsDomain M.carrier (insert ∅ ∅) :=
  (pair_mem_pairSep.mp h).1

/-- A table entry holds in the generic filter exactly when the coordinate has a code
specifying this bit. -/
theorem decisions_iff {B : Book M} {α : ZFSet.{u}} {hα : B.Index α} {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset hα) G) (h0 : ∅ ∈ α) (hξ : ξ ∈ aleph1In M.carrier)
    (hn : n ∈ ZFSet.omega) (hl : l ∈ zfNat 2) :
    (∃ p ∈ genericSet (B.poset hα) G,
      ZFSet.pair p (ZFSet.pair ξ (ZFSet.pair n l)) ∈ decisions M e b) ↔
    ∃ i ∈ B.coord G ∅, ZFSet.pair (ZFSet.pair (ZFSet.pair b ξ) n) l ∈ apply e i := by
  constructor
  · rintro ⟨p, hp, hz⟩
    obtain ⟨-, -, i, hi, hpi, ξ', -, n', -, l', -, he, h⟩ := pair_mem_pairSep.mp hz
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨i, Book.mem_coord.mpr ⟨hi, p, (mem_genericSet hG.subset).mp hp, hpi⟩, h⟩
  rintro ⟨i, hi, h⟩
  have hw : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hs : (insert ∅ ∅ : ZFSet.{u}) ⊆ α := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | h'
    exacts [h0, (ZFSet.notMem_empty _ h').elim]
  rw [← Book.coord_res hα (B.index_succ hw) hs hG (ZFSet.mem_insert _ _)] at hi
  obtain ⟨hi, p, hp, hpi⟩ := Book.mem_coord.mp hi
  exact ⟨p, (mem_genericSet hG.subset).mpr hp.1, pair_mem_pairSep.mpr ⟨hp.2,
    ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, hl⟩⟩,
    i, hi, hpi, ξ, hξ, n, hn, l, hl, rfl, h⟩⟩

theorem links_decisions : Links M e b (decisions M e b) := by
  intro B α hα G hG h0 ξ x hξ hx i n l hi hn hl h
  exact (hx _ hn _ hl).mpr ((decisions_iff hG h0 hξ hn hl).mpr ⟨i, hi, h⟩)

end TopologyByExample.Forcing.FreeQSet
