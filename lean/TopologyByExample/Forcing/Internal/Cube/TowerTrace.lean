/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyNodes
public import TopologyByExample.Forcing.Internal.Cube.Diagonal
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Tower families do not split after taking compatible traces

The traces need only preserve almost inclusion and almost disjointness. A diagonal splitting
coordinate would have to be below every chosen member of the family. The greatest lower
bound of the chosen members then rules out such a coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open TowerFamily Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B e t : ZFSet.{u}}

/-- A map on the tower family need not preserve infinitude or greatest lower bounds. -/
structure RespectsTower (A e : ZFSet.{u}) : Prop where
  mono : ∀ a ∈ A, ∀ b ∈ A, AlmostSubset a b → AlmostSubset (apply e a) (apply e b)
  disjoint : ∀ a ∈ A, ∀ b ∈ A, AlmostDisjoint a b → AlmostDisjoint (apply e a) (apply e b)

/-- Record the trace of the greatest lower bound or use the empty set if the family is
unbounded below. -/
private theorem RespectsTower.bound (h : RespectsTower A e) (hA : A ∈ M) (he : e ∈ M)
    (hT : IsTowerFamilyIn M A B) (ht : t ∈ M) (htf : ZFSet.IsFunc ZFSet.omega A t) :
    ∃ F ∈ M, (∀ n ∈ ZFSet.omega, AlmostSubset F (apply e (apply t n))) ∧
      ∀ a ∈ A, (∀ n ∈ ZFSet.omega, AlmostSubset a (apply t n)) → AlmostSubset (apply e a) F := by
  have hi {a} (ha : a ∈ ran t) : ∃ n ∈ ZFSet.omega, a = apply t n := by
    rwa [mem_ran_iff (isFunction_of_isFunc htf), dom_eq_of_isFunc htf] at ha
  have hs : ran t ⊆ A := by
    intro a ha
    obtain ⟨n, hn, rfl⟩ := hi ha
    exact apply_mem_codomain htf hn
  have hb (a : ZFSet.{u}) (ha : ∀ n ∈ ZFSet.omega, AlmostSubset a (apply t n)) :
      ∀ b ∈ ran t, AlmostSubset a b := by
    intro b h
    obtain ⟨n, hn, rfl⟩ := hi h
    exact ha n hn
  by_cases hex : ∃ l ∈ A, ∀ a ∈ ran t, AlmostSubset l a
  · obtain ⟨g, hg, hl, hmax⟩ := hT.bound _ (ran_mem ht) hs hex
    refine ⟨apply e g, apply_mem he (trans hA hg), fun n hn ↦ ?_, fun a ha he ↦ ?_⟩
    · exact h.mono g hg _ (apply_mem_codomain htf hn) (hl _ (apply_mem_ran_of_isFunc htf hn))
    · exact h.mono a ha g hg (hmax a ha (hb a he))
  · exact ⟨∅, empty_mem M, fun _ _ ↦ AlmostSubset.of_subset (fun _ h ↦
      (ZFSet.notMem_empty _ h).elim), fun a ha h ↦ (hex ⟨a, ha, hb a h⟩).elim⟩

/-- No map preserving the two almost relations can split every internal infinite set. -/
theorem RespectsTower.not_splittingMap (h : RespectsTower A e) (hA : A ∈ M) (he : e ∈ M)
    (hT : IsTowerFamilyIn M A B) : ¬ SplittingMap M A e := by
  intro hs
  obtain ⟨t, ht, hd⟩ := hs.exists_chain hA he
  obtain ⟨ht, htf⟩ := (mem_funsIn omega_mem hA).mp ht
  obtain ⟨F, hF, hl, hmax⟩ := h.bound hA he hT ht htf
  obtain ⟨D, hD, hi, hle, hno⟩ := exists_avoiding_diagonal he ht hd hF hl
  obtain ⟨a, ha, hi', hi''⟩ := hs D hD hi
  have hb : ∀ n ∈ ZFSet.omega, AlmostSubset a (apply t n) := by
    intro n hn
    have htA := apply_mem_codomain htf hn
    rcases hT.nested a ha _ htA with h₁ | h₂ | h₃
    · exact h₁
    · obtain ⟨k, hk, htail⟩ := (hle n hn).trans (h.mono _ htA a ha h₂) hi.1
      obtain ⟨m, hm, hkm⟩ := hi''.2 k hk
      obtain ⟨hm, hnm⟩ := ZFSet.mem_sdiff.mp hm
      exact (hnm (htail m hm hkm)).elim
    · have ht' := h.disjoint a ha _ htA h₃
      have hs : AlmostSubset (D ∩ apply e a) D :=
        AlmostSubset.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).1
      have hs' : AlmostSubset (D ∩ apply e a) (apply e a) :=
        AlmostSubset.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).2
      exact ((ht'.mono hs' (hs.trans (hle n hn) hi'.1) hi'.1).not_self hi').elim
  obtain ⟨k, hk, htail⟩ := hmax a ha hb
  obtain ⟨m, hm, hkm⟩ := hi'.2 k hk
  obtain ⟨hm, hm'⟩ := ZFSet.mem_inter.mp hm
  exact hno m hm (htail m hm' hkm)

end TopologyByExample.Forcing.InternalCube
