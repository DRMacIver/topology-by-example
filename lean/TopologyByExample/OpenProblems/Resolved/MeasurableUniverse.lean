/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.ZFC.VonNeumann
public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.OpenProblems.Resolved.LeastUniverse
public import TopologyByExample.Theorems.BelowMeasurable
import Mathlib.SetTheory.Cardinal.Regular
import TopologyByExample.Theorems.CardinalBoundTransfers

/-!
# A measurable cardinal gives a Grothendieck universe

If some set carries a nonprincipal countably complete ultrafilter, then the least cardinality of
such a set is an inaccessible cardinal `κ` (Ulam and Tarski), and the sets of rank less than `κ`
form a Grothendieck universe.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal Ordinal Set

universe u

namespace TopologyByExample.OpenProblems.Resolved.MeasurableUniverse

open Forcing LeastUniverse

/-- A set of least cardinality with a nonprincipal countably complete ultrafilter has inaccessible
cardinality. -/
theorem isInaccessible_of_least {T : Type u} (hT : ¬BelowMeasurable T)
    (hmin : ∀ B : Type u, #B < #T → BelowMeasurable B) : IsInaccessible #T := by
  have h0 : ℵ₀ < #T := by
    by_contra! h
    have : Countable T := mk_le_aleph0_iff.mp h
    exact hT .of_countable
  refine ⟨h0, ?_, fun {c} hc ↦ ?_⟩
  · by_contra! h
    let κ := #T
    have hT' : ¬BelowMeasurable κ.ord.ToType := fun h ↦
      hT (h.of_le (by rw [mk_toType, card_ord]))
    obtain ⟨s, hs, hs'⟩ := Order.exists_cof_eq (α := κ.ord.ToType)
    have hsB : BelowMeasurable s := hmin s (by
      rw [hs', cof_toType]
      exact h)
    have hI (i : κ.ord.ToType) : BelowMeasurable (Iic i) := hmin _ (by
      have h1 := mk_Iic_lt i (by rw [mk_toType, card_ord, type_toType])
        (by rw [mk_toType, card_ord]; exact h0.le)
      rwa [mk_toType, card_ord] at h1)
    refine hT' (BelowMeasurable.of_injective
      (f := fun t (i : s) ↦ ({x | x.val = t} : Set (Iic i.val))) (fun t t' he ↦ ?_)
      (BelowMeasurable.pi hsB fun i ↦ (hI i).powerset))
    obtain ⟨i, hi, hti⟩ := hs t
    have h1 : (⟨t, hti⟩ : Iic i) ∈ ({x | x.val = t'} : Set (Iic i)) := by
      have h2 := congrFun he ⟨i, hi⟩
      dsimp only at h2
      exact h2 ▸ rfl
    exact h1
  · have h1 : BelowMeasurable c.out := hmin _ (by rwa [mk_out])
    by_contra! h
    exact hT (h1.powerset.of_le (by rwa [mk_set, mk_out]))

/-- The sets of rank less than an inaccessible cardinal form a universe. -/
theorem isUniverse {κ : Cardinal.{u}} (hκ : IsInaccessible κ) :
    IsUniverseIn univ (ZFSet.vonNeumann κ.ord) := by
  have hlim : Order.IsSuccLimit κ.ord := isSuccLimit_ord hκ.aleph0_lt.le
  have hmem {x : ZFSet.{u}} : x ∈ ZFSet.vonNeumann κ.ord ↔ x.rank < κ.ord := ZFSet.mem_vonNeumann
  have hcard {x : ZFSet.{u}} (hx : x.rank < κ.ord) : x.card < κ := by
    refine (ZFSet.card_mono (ZFSet.subset_vonNeumann_self x)).trans_lt ?_
    rw [ZFSet.card_vonNeumann]
    exact (preBeth_strictMono hx).trans_eq hκ.preBeth_ord
  -- the values of a function with small domain form a member
  have hrange {ι : Type u} (hι : #ι < κ) (f : ι → ZFSet.{u}) (hf : ∀ i, (f i).rank < κ.ord) :
      (ZFSet.range f).rank < κ.ord := by
    refine (ZFSet.rank_le_iff.mpr fun y hy ↦ ?_).trans_lt
      (iSup_add_one_lt_of_lt_cof (hι.trans_le hκ.le_cof_ord) hf)
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hy
    exact Ordinal.lt_iSup_add_one _ i
  have hpair {x y : ZFSet.{u}} (hx : x.rank < κ.ord) (hy : y.rank < κ.ord) :
      ({x, y} : ZFSet.{u}).rank < κ.ord := by
    rw [ZFSet.rank_pair]
    exact max_lt (hlim.succ_lt hx) (hlim.succ_lt hy)
  refine ⟨⟨fun x hx ↦ ?_, ⟨_, hmem.mpr ?_, rfl⟩, fun x hx y hy ↦ ⟨{x, y}, hmem.mpr
    (hpair (hmem.mp hx) (hmem.mp hy)), ?_, ?_⟩, fun x hx ↦ ⟨ZFSet.sUnion x, hmem.mpr
    ((ZFSet.rank_sUnion_le x).trans_lt (hmem.mp hx)), ?_, ?_⟩, fun x hx ↦ ⟨ZFSet.powerset x,
    hmem.mpr ?_, fun y _ hy ↦ ZFSet.mem_powerset.mpr hy⟩, fun a ha ↦ ?_⟩,
    fun z _ ↦ ⟨fun x hx hzx ↦ hmem.mpr ((ZFSet.rank_mono hzx).trans_lt (hmem.mp hx)),
      fun a ha hex ↦ ?_⟩⟩
  · exact (ZFSet.isTransitive_vonNeumann _).subset_of_mem hx
  · rw [← omega0_toZFSet', rank_toZFSet, lt_ord, card_omega0]
    exact hκ.aleph0_lt
  · exact ⟨ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.mem_pair.mpr (Or.inr rfl)⟩
  · exact fun z hz ↦ ZFSet.mem_pair.mp hz
  · exact fun y hy z hz ↦ ZFSet.mem_sUnion.mpr ⟨y, hy, hz⟩
  · exact fun z hz ↦ ZFSet.mem_sUnion.mp hz
  · rw [ZFSet.rank_powerset]
    exact hlim.succ_lt (hmem.mp hx)
  · -- a small set is the image of a small ordinal
    let μ := a.card
    have hμ : μ < κ := hcard (hmem.mp ha)
    have hμ' : μ.ord < κ.ord := ord_lt_ord.mpr hμ
    obtain ⟨e⟩ : Nonempty (μ.ord.ToType ≃ Shrink a) := Cardinal.eq.mp (by
      rw [mk_toType, card_ord]; rfl)
    let g (i : μ.ord.ToType) : ZFSet.{u} := ((equivShrink a).symm (e i)).val
    let t (i : μ.ord.ToType) : ZFSet.{u} := (ToType.mk.symm i).val.toZFSet
    have hg (i : μ.ord.ToType) : g i ∈ a := ((equivShrink a).symm (e i)).property
    have ht (i : μ.ord.ToType) : t i ∈ μ.ord.toZFSet :=
      toZFSet_mem_toZFSet_iff.mpr (ToType.mk.symm i).property
    have htinj : Function.Injective t := fun i j h ↦
      ToType.mk.symm.injective (Subtype.ext (toZFSet_injective h))
    refine ⟨μ.ord.toZFSet, hmem.mpr (by rwa [rank_toZFSet]), ZFSet.isOrdinal_toZFSet _,
      ZFSet.range fun i ↦ ZFSet.pair (t i) (g i), hmem.mpr (hrange ?_ _ fun i ↦ ?_), ⟨?_, ?_⟩, ?_⟩
    · rwa [mk_toType, card_ord]
    · have h1 : (t i).rank < κ.ord := (ZFSet.rank_lt_of_mem (ht i)).trans (by rwa [rank_toZFSet])
      have h2 : (g i).rank < κ.ord := (ZFSet.rank_lt_of_mem (hg i)).trans (hmem.mp ha)
      refine hpair ?_ (hpair h1 h2)
      rw [ZFSet.rank_singleton]
      exact hlim.succ_lt h1
    · intro p hp
      obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ht i, hg i⟩
    · intro ξ hξ
      obtain ⟨o, ho, rfl⟩ := mem_toZFSet_iff.mp hξ
      have h1 : t (ToType.mk ⟨o, ho⟩) = o.toZFSet := by simp [t]
      refine ⟨g (ToType.mk ⟨o, ho⟩), ZFSet.mem_range.mpr ⟨ToType.mk ⟨o, ho⟩, by rw [h1]⟩, ?_⟩
      intro y hy
      obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
      obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp hj
      rw [htinj (h2.trans h1.symm)]
    · intro y hy
      have h1 : g (e.symm (equivShrink a ⟨y, hy⟩)) = y := by simp [g]
      exact ⟨_, ht (e.symm (equivShrink a ⟨y, hy⟩)), ZFSet.mem_range.mpr ⟨_, by rw [h1]⟩⟩
  · choose! f hf hfz using hex
    refine ⟨ZFSet.range fun i : Shrink a ↦ f ((equivShrink a).symm i).val,
      hmem.mpr (hrange (hcard (hmem.mp ha)) _ fun i ↦
        hmem.mp (hf _ ((equivShrink a).symm i).property)), fun x hx ↦ ⟨f x, ?_, hfz x hx⟩⟩
    exact ZFSet.mem_range.mpr ⟨equivShrink a ⟨x, hx⟩, by simp⟩

/-- A measurable cardinal gives a Grothendieck universe. -/
theorem exists_universe {A : Type u} (hA : ¬BelowMeasurable A) :
    ∃ U : ZFSet.{u}, IsUniverseIn univ U := by
  let S : Set Cardinal.{u} := {c | ∃ B : Type u, #B = c ∧ ¬BelowMeasurable B}
  obtain ⟨T, hT, hT'⟩ := csInf_mem (s := S) ⟨#A, A, rfl, hA⟩
  refine ⟨_, isUniverse (isInaccessible_of_least hT' fun B hB ↦ ?_)⟩
  by_contra h
  exact notMem_of_lt_csInf' (hB.trans_eq hT) ⟨B, rfl, h⟩

end TopologyByExample.OpenProblems.Resolved.MeasurableUniverse
