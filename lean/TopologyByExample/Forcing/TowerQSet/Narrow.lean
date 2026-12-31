/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Cond
public import TopologyByExample.Forcing.HechlerIteration.Poset
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Narrow
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Towers in finite support iterations

The complements of the members of a tower form a narrow sequence (`Tower.exists_narrow`). If it
remains narrow in a larger model with the same `ω₁`, then the tower remains a tower
(`Tower.Narrow.towerNumberEqAleph1In`). A stage of a finite support iteration keeps a narrow
sequence if the iterand is robust or has countable traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Tower

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- A robust iterand keeps a narrow sequence. -/
theorem narrow_step {A β : ZFSet.{u}} (hA : A ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf _ hα) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β))
    (htest : Robust (M.extend _ hK).carrier A (aleph1In M.carrier) (fsEvalRel M.carrier
      (apply book β) (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)))) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) :=
  (fsFrame M.carrier).narrow_succ (hb := hb) (hbf := hbf) (hα := hα) (hβ := hβ) hA aleph1In_mem
    hG hK (fun h ↦ (h hgood).elim) fun _ ↦ htest

/-- A stage whose iterand has countable traces keeps a narrow sequence. -/
theorem narrow_of_countableTraces {B : Book M} {A β : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (htr : CountableTraces (aleph1In M.carrier) (B.rel hβ (B.res G β)))
    (h : Narrow (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) :=
  narrow_step M B.mem B.func hA hβ (B.index_succ hβ) hgood hG hK
    (robust_of_countableTraces M B.mem B.func hβ hgood hK htr
      (subset_genericExtension _ hK.one_mem hA) h)

section Sources

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The set `A` consists of the complements of the members of the tower `T`. -/
structure Codes (T A O : ZFSet.{u}) : Prop where
  mem_iff : ∀ ξ ∈ O, ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair ξ j ∈ A ↔ j ∉ apply T ξ
  func : ∃ B, ZFSet.IsFunc O B T ∧ ∀ X ∈ B, X ⊆ ZFSet.omega
  decreasing : ∀ α ∈ O, ∀ β ∈ O, α ∈ β → AlmostSubset (apply T β) (apply T α)

/-- The complements of the members of a tower form a narrow sequence. -/
theorem exists_narrow {T : ZFSet.{u}} (hT : T ∈ N) (h : IsTowerIn N (aleph1In N) T) :
    ∃ A ∈ N, Codes T A (aleph1In N) ∧ Narrow N A (aleph1In N) := by
  obtain ⟨-, hf, hi, hd, hp⟩ := h
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hO := aleph1In_mem (M := N)
  have hd1 : Definable2 N fun ξ j ↦ j ∉ apply T ξ := by zfdef
  have hm {ξ j : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (hj : j ∈ ZFSet.omega.{u}) :
      ZFSet.pair ξ j ∈ ZFSet.pairSep (fun ξ j ↦ j ∉ apply T ξ) (aleph1In N) ZFSet.omega ↔
        j ∉ apply T ξ := by
    simp [hξ, hj]
  refine ⟨_, pairSep_mem hd1 hO hw, ⟨fun ξ hξ j hj ↦ hm hξ hj, ⟨_, hf, fun X hX ↦
    ((mem_powersetIn hw).mp hX).2⟩, fun α hα β hβ h ↦ (hd α hα β hβ h).1⟩, fun x hx ho ↦ ?_⟩
  have hx' : ZFSet.sep (· ∈ x) ZFSet.omega ∈ N := sep_mem_of_definable
    (((PureDelta0.mem 0 1).toDefinable1 (M := N) [x] (by simp [hx])).of_iff
      fun _ _ ↦ Iff.rfl) hw
  obtain ⟨ξ, hξ, hn⟩ := hp _ ((mem_powersetIn hw).mpr ⟨hx', ZFSet.sep_subset⟩)
    ⟨ZFSet.sep_subset, fun m hm ↦ let ⟨j, hj, hmj, h⟩ := ho m hm
      ⟨j, ZFSet.mem_sep.mpr ⟨hj, h⟩, hmj⟩⟩
  refine ⟨ξ, hξ, fun η hη hlt m hm' ↦ ?_⟩
  by_contra hno
  refine hn (AlmostSubset.trans ⟨m, hm', fun j hj hmj ↦ ?_⟩ (hd ξ hξ η hη hlt).1 ZFSet.sep_subset)
  obtain ⟨hj, hjx⟩ := ZFSet.mem_sep.mp hj
  by_contra hjT
  exact hno ⟨j, hj, hmj, (hm hη hj).mpr hjT, hjx⟩

/-- A tower whose complements are narrow in a larger model with the same `ω₁` is a tower there. -/
theorem Narrow.towerNumberEqAleph1In {K : Set ZFSet.{u}} [TransitiveModel K] (hNK : N ⊆ K)
    (h1 : aleph1In K = aleph1In N) {T A : ZFSet.{u}} (hT : T ∈ N)
    (h : IsTowerIn N (aleph1In N) T) (hA : Codes T A (aleph1In N))
    (hK : Narrow K A (aleph1In N)) : TowerNumberEqAleph1In K := by
  obtain ⟨ho, hf, hi, hd, -⟩ := h
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  refine ⟨T, hNK hT, ?_⟩
  rw [h1]
  refine ⟨ho, ⟨fun z hz ↦ ?_, hf.2⟩, hi, hd, fun S hS hSi ↦ ?_⟩
  · obtain ⟨a, ha, X, hX, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨hX, hXs⟩ := (mem_powersetIn hw).mp hX
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_powersetIn omega_mem).mpr ⟨hNK hX, hXs⟩⟩
  · obtain ⟨ξ, hξ, h⟩ := hK S (trans (powersetIn_mem omega_mem) hS) fun m hm ↦
      let ⟨j, hj, hmj⟩ := hSi.2 m hm; ⟨j, hSi.1 hj, hmj, hj⟩
    have hs := isLimitOrdinal_aleph1In.2.2 ξ hξ
    refine ⟨_, hs, fun ⟨m, hm, hsub⟩ ↦ ?_⟩
    obtain ⟨j, hj, hmj, hjA, hjS⟩ := h _ hs (ZFSet.mem_insert _ _) m hm
    exact (hA.mem_iff _ hs j hj).mp hjA (hsub j hjS hmj)

end Sources

end Tower

end TopologyByExample.Forcing
