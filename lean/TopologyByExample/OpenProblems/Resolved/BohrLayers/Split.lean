/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Basic
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Splitting successive layers

Each step is a vector space over the prime field. We exhibit a
complement in the ambient group so as to compare different cosets
and to assemble maps between the successive steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D : Type} [AddCommGroup D] {L M C : AddSubgroup D} {p i : ℕ}

/-- Internal direct sum of a subgroup with a complement. -/
structure Split (L M C : AddSubgroup D) : Prop where
  le : C ≤ L
  inc : M ≤ L
  dis : ∀ x ∈ C, x ∈ M → x = 0
  spans : ∀ x ∈ L, ∃ y ∈ C, x - y ∈ M

theorem split_exists (hp : p.Prime) (i : ℕ) :
    ∃ C : AddSubgroup D, Split (layer D p i) (layer D p (i + 1)) C := by
  let L := layer D p i
  let M := layer D p (i + 1)
  have : Fact p.Prime := ⟨hp⟩
  let := AddCommGroup.zmodModule (n := p)
    (show ∀ x : L, p • x = 0 from fun x ↦ Subtype.ext x.property.1)
  let H := AddSubgroup.toZModSubmodule p (M.addSubgroupOf L)
  obtain ⟨B, hB⟩ := H.exists_isCompl
  refine ⟨B.toAddSubgroup.map L.subtype, ?_, layer_mono (Nat.le_succ _), ?_, ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact x.property
  · rintro _ ⟨x, hx, rfl⟩ hm
    have he : x = 0 := Submodule.disjoint_def.mp hB.disjoint x hm hx
    exact congrArg Subtype.val he
  · intro x hx
    have ht : (⟨x, hx⟩ : L) ∈ H ⊔ B := by rw [codisjoint_iff.mp hB.codisjoint]; trivial
    obtain ⟨a, ha, b, hb, he⟩ := Submodule.mem_sup.mp ht
    refine ⟨b.val, ⟨b, hb, rfl⟩, ?_⟩
    have he' : a.val + b.val = x := congrArg Subtype.val he
    rw [← he', add_sub_cancel_right]
    exact ha

namespace Split

/-- Addition as a map from the factors to the original subgroup. -/
def join (h : Split L M C) : C × M →+ L where
  toFun x := ⟨x.1.val + x.2.val, L.add_mem (h.le x.1.property) (h.inc x.2.property)⟩
  map_zero' := Subtype.ext (zero_add _)
  map_add' _ _ := Subtype.ext (add_add_add_comm _ _ _ _)

theorem bijective (h : Split L M C) : Bijective h.join := by
  constructor
  · rintro ⟨c, m⟩ ⟨d, n⟩ he
    have e : c.val + m.val = d.val + n.val := congrArg Subtype.val he
    have ec : c.val - d.val = n.val - m.val := sub_eq_sub_iff_add_eq_add.mpr
      (e.trans (add_comm _ _))
    have eq : c = d := Subtype.ext (sub_eq_zero.mp (h.dis _ (C.sub_mem c.property d.property)
      (ec.symm ▸ M.sub_mem n.property m.property)))
    subst d
    rw [show m = n from Subtype.ext (add_left_cancel e)]
  · intro x
    obtain ⟨c, hc, hm⟩ := h.spans _ x.property
    exact ⟨(⟨c, hc⟩, ⟨_, hm⟩), Subtype.ext (add_sub_cancel _ _)⟩

/-- A choice of the two components of every element. -/
def parts (h : Split L M C) : L ≃+ C × M :=
  (AddEquiv.ofBijective h.join h.bijective).symm

theorem sum (h : Split L M C) (x : L) :
    (h.parts x).1.val + (h.parts x).2.val = x.val :=
  congrArg Subtype.val (h.parts.symm_apply_apply x)

theorem snd (h : Split L M C) (x : L) (hx : x.val ∈ M) :
    h.parts x = (0, ⟨x.val, hx⟩) := by
  apply h.parts.symm.injective
  rw [h.parts.symm_apply_apply]
  exact Subtype.ext (zero_add _).symm

end Split

end TopologyByExample.OpenProblems.Resolved.BohrLayers
