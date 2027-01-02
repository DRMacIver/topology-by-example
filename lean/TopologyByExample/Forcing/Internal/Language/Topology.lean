/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.Logic.Quantifiers
public import TopologyByExample.Forcing.Logic.Sequences

/-!
# The internal topology predicates on a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

abbrev power (X : Obj M) : Obj M := ⟨powersetIn M X.val, powersetIn_mem X.property⟩

theorem power_iff : Power (view M) X D ↔ D = power X := by
  constructor
  · intro h
    refine Subtype.ext (ZFSet.ext fun z ↦ ?_)
    constructor
    · intro hz
      let Z : Obj M := ⟨z, trans D.property hz⟩
      exact sub_iff.mp ((h Z).mp hz)
    · intro hz
      let Z : Obj M := ⟨z, ((mem_powersetIn X.property).mp hz).1⟩
      exact (h Z).mpr (sub_iff.mpr hz)
  · rintro rfl
    exact fun _ ↦ sub_iff.symm

theorem family : Family (view M) X τ ↔ ∀ U ∈ τ.val, U ⊆ X.val :=
  all_mem (fun _ _ ↦ included)

theorem inter :
    (∃ W ∈ τ, ∀ x, x ∈ W ↔ x ∈ U ∧ x ∈ V) ↔ U.val ∩ V.val ∈ τ.val := by
  constructor
  · rintro ⟨W, hw, h⟩
    have he : W.val = U.val ∩ V.val := by
      refine ZFSet.ext fun x ↦ ?_
      rw [ZFSet.mem_inter]
      exact ⟨fun hx ↦ (h ⟨x, trans W.property hx⟩).mp hx,
        fun hx ↦ (h ⟨x, trans U.property hx.1⟩).mpr hx⟩
    exact he ▸ mem.mp hw
  intro hm
  exact ⟨⟨_, trans τ.property hm⟩, hm, fun _ ↦ ZFSet.mem_inter⟩

theorem topology : IsTopology (view M) X τ ↔ Internal.IsTopology M X.val τ.val := by
  unfold IsTopology Internal.IsTopology
  refine and_congr family (and_congr mem (and_congr ?_ ?_))
  · exact all_mem fun _ _ ↦ all_mem fun _ _ ↦ inter
  refine all_sub fun D _ ↦ ?_
  constructor
  · rintro ⟨U, hu, h⟩
    exact (union.mp h) ▸ mem.mp hu
  · exact fun h ↦ ⟨⟨_, trans τ.property h⟩, h, union.mpr rfl⟩

theorem spaces {P : Obj M → Obj M → Prop} {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ X τ, IsTopology (view M) X τ → (P X τ ↔ Q X.val τ.val)) :
    ForSpaces (view M) P ↔ Internal.ForSpaces M Q := by
  refine all fun X ↦ all fun τ ↦ ?_
  exact ⟨fun hp ht ↦ (h _ _ (topology.mpr ht)).mp (hp (topology.mpr ht)),
    fun hp ht ↦ (h _ _ ht).mpr (hp (topology.mp ht))⟩

theorem finite : Finite (view M) (omega M) X ↔ IsFiniteIn M X.val := by
  rw [isFiniteIn_iff_exists_hasInjectionIn_omega X.property]
  exact ex_mem (a := omega M) fun _ _ ↦ bounded

theorem small : Small (view M) (omega M) X ↔ Internal.Small M X.val := by
  unfold MembershipModel.Topology.Small
  simp only [power_iff, exists_eq_left]
  exact bounded (b := power (omega M))

theorem closed : Closed (view M) X τ A ↔ X.val \ A.val ∈ τ.val := by
  constructor
  · rintro ⟨U, hu, h⟩
    have he : U.val = X.val \ A.val := by
      refine ZFSet.ext fun x ↦ ?_
      rw [ZFSet.mem_sdiff]
      exact ⟨fun hx ↦ (h ⟨x, trans U.property hx⟩).mp hx,
        fun hx ↦ (h ⟨x, trans X.property hx.1⟩).mpr hx⟩
    exact he ▸ mem.mp hu
  intro hm
  exact ⟨⟨_, trans τ.property hm⟩, hm, fun _ ↦ ZFSet.mem_sdiff⟩

end TopologyByExample.Forcing.Language
