/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.UltraTrace
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice

/-!
# Representing small subsets by real-indexed families of ultrafilters

Index the points of a nonempty small subset of the closure of a sequence by
reals and choose ultrafilters representing these points. Their membership
relation is the set of pairs used in the forcing principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}

/-- A set of points indexed by reals and represented by ultrafilters along `d`. -/
structure UltraFamily (d : S.Sequence) (H : S.Part) where
  /-- The enumeration of the given set of points by reals. -/
  points : ZFSet.{u}
  /-- The ultrafilter associated to each index of the enumeration. -/
  sets : ZFSet.{u}
  points_mem : points ∈ M
  sets_mem : sets ∈ M
  onto : IsSurjection (powersetIn M ZFSet.omega) H.val points
  func : ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M (powersetIn M ZFSet.omega)) sets
  represents : ∀ i ∈ powersetIn M ZFSet.omega, UltraAt M S.opens d.graph
    (apply points i) (apply sets i)

namespace UltraFamily

variable {d : S.Sequence} {H : S.Part} {x i A : ZFSet.{u}}

/-- Small nonempty subsets of the closure admit such representations. -/
theorem nonempty (hs : Small M H.val) (hx : x ∈ H.val) (hh : H ⊆ d.range.closure) :
    Nonempty (UltraFamily d H) := by
  have hR := powersetIn_mem (M := M) omega_mem
  obtain ⟨g, hg, hf⟩ := hasSurjectionIn_of_hasInjectionIn H.mem hR hx hs
  obtain ⟨s, hm, hsf, he⟩ := exists_selector_of_definable
    (P := fun i z ↦ UltraAt M S.opens d.graph (apply g i) z)
    hR (powersetIn_mem hR) (by in_model)
    fun _ hi ↦ d.exists_ultraAt (hh (apply_mem_codomain hf.1 hi))
  exact ⟨⟨g, s, hg, hm, hf, hsf, he⟩⟩

variable (p : UltraFamily d H)

theorem mem (hi : i ∈ powersetIn M ZFSet.omega) : apply p.points i ∈ H.val :=
  apply_mem_codomain p.onto.1 hi

theorem index (hx : x ∈ H.val) :
    ∃ i ∈ powersetIn M ZFSet.omega, apply p.points i = x := by
  obtain ⟨i, hi, he⟩ := p.onto.2 x hx
  exact ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc p.onto.1) he⟩

/-- The membership relation of the chosen ultrafilters. -/
def relation : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i ∈ powersetIn M ZFSet.omega, ∃ A ∈ powersetIn M ZFSet.omega,
    z = ZFSet.pair i A ∧ A ∈ apply p.sets i)
    (ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega))

theorem relation_mem : p.relation ∈ M := by unfold relation; in_model

theorem mem_relation (hi : i ∈ powersetIn M ZFSet.omega) :
    ZFSet.pair i A ∈ p.relation ↔ A ∈ apply p.sets i := by
  constructor
  · intro h
    obtain ⟨-, _, -, _, -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · intro h
    have ha := ((mem_powersetIn (powersetIn_mem omega_mem)).mp
      (apply_mem_codomain p.func hi)).2 h
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩, i, hi, A, ha, rfl, h⟩

theorem ultra (i : ZFSet.{u}) (hi : i ∈ powersetIn M ZFSet.omega) :
    IsUltraOn ZFSet.omega (powersetIn M ZFSet.omega) fun A ↦ ZFSet.pair i A ∈ p.relation := by
  have he : (fun A ↦ ZFSet.pair i A ∈ p.relation) = (· ∈ apply p.sets i) :=
    funext fun _ ↦ propext (p.mem_relation hi)
  rw [he]
  exact (p.represents i hi).1

end UltraFamily

end TopologyByExample.Forcing.Internal
