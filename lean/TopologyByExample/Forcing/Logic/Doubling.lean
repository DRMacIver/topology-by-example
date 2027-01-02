/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Recursion
public import TopologyByExample.Forcing.Logic.NaturalGrowth

/-!
# Arithmetic of the internal natural numbers

A graph obtained by bounded recursion doubles each natural number.
Its values and their successors have disjoint images. No identification
of ω with the natural numbers of the metatheory is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {w i j k x y z d o : M.Domain}

namespace Arithmetic

/-- The two consecutive successor steps in the recursion equation. -/
def Advance (M : MembershipModel.{u}) (x y : M.Domain) : Prop :=
  ∃ z, M.Next x z ∧ M.Next z y

derive_membership Advance

/-- The graph of n ↦ 2n, with the zero element specified. -/
def Doubles (M : MembershipModel.{u}) (w o d : M.Domain) : Prop :=
  M.IsZero o ∧ Iteration.Solves M w w o d (fun _ => Advance M)

derive_membership Doubles unfolding Iteration.Solves

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem doubling (hw : M.Naturals w) : ∃ o d, Doubles M w o d := by
  obtain ⟨o, ho, hz⟩ := hw.zero
  have ht : ∀ _i ∈ w, ∀ x ∈ w, ∃ y ∈ w, Advance M x y := by
    intro i _ x hx
    obtain ⟨k, hk, hs⟩ := hw.step _ hx
    obtain ⟨y, hy, ht⟩ := hw.step _ hk
    exact ⟨y, hy, k, hs, ht⟩
  obtain ⟨d, hd⟩ := hw.recursion ho (fun _ => Advance M) ht (by
    rintro _ _ _ _ _ _ _ _ ⟨u, hu, hv⟩ ⟨s, hs, ht⟩
    obtain rfl := hu.unique hs
    exact hv.unique ht)
  exact ⟨o, d, hz, hd⟩

variable (hw : M.Naturals w) (hd : Doubles M w o d)

include hw hd

omit [M.Has .union] [M.Has .powerset] in
theorem Doubles.gap (hx : M.Edge d i x) (hy : M.Edge d j y) (hij : i ∈ j)
    (hz : M.Next x z) : z ∈ y := by
  have hf := hd.2.1
  refine hw.induction (P := fun n => i ∈ n → ∀ t, M.Edge d n t → z ∈ t)
    (by set_definable) (fun _ he hi => (he _ hi).elim) ?_ j (hf.source hy) hij _ hy
  intro a ha ih b hb hib t ht
  obtain ⟨u, hu, he⟩ := hf.total ha
  obtain ⟨v, hv, hvt⟩ := hd.2.2.2 _ ha _ hb _ _ he ht
  rcases hb.cases hib with rfl | hia
  · obtain rfl := hf.unique hx he
    exact hz.unique hv ▸ hvt.mem
  · exact hvt.subset _ (hv.subset _ (ih hia _ he))

omit [M.Has .union] [M.Has .powerset] in
theorem Doubles.strict (hx : M.Edge d i x) (hy : M.Edge d j y) (hij : i ∈ j) : x ∈ y := by
  obtain ⟨z, _, hz⟩ := hw.step _ (hd.2.1.target hx)
  exact hw.transitive (hd.2.1.target hy) (hd.gap hw hx hy hij hz) _ hz.mem

omit [M.Has .union] [M.Has .powerset] in
theorem Doubles.injective (hx : M.Edge d i x) (hy : M.Edge d j x) : i = j := by
  have hf := hd.2.1
  rcases hw.compare (hf.source hx) (hf.source hy) with e | e | e
  · exact (hw.irrefl (hf.target hx) (hd.strict hw hx hy e)).elim
  · exact e
  · exact (hw.irrefl (hf.target hx) (hd.strict hw hy hx e)).elim

omit [M.Has .union] [M.Has .powerset] in
theorem Doubles.not_next (hx : M.Edge d i x) (hy : M.Edge d j y) (hs : M.Next x y) : False := by
  have hf := hd.2.1
  rcases hw.compare (hf.source hx) (hf.source hy) with e | e | e
  · exact hw.irrefl (hf.target hy) (hd.gap hw hx hy e hs)
  · subst j
    exact hw.irrefl (hf.target hy) (hf.unique hx hy ▸ hs.mem)
  · exact hw.asymm (hf.target hy) hs.mem (hd.strict hw hy hx e)

end Arithmetic

end TopologyByExample.Forcing.MembershipModel
