/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Paths

/-!
# Dependent choice implies countable choice

For a total relation on ω × B, take the vertices to be its allowed
pairs. Edges lead to pairs at the next index. A path from a vertex
at zero gives a genuine selector by projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Choice

/-- The first coordinates of p and q are consecutive. -/
def Follows (M : MembershipModel.{u}) (p q : M.Domain) : Prop :=
  ∃ i x j y, M.Ordered i x p ∧ M.Ordered j y q ∧ M.Next i j

derive_membership Follows

variable [M.Has .extensionality] [M.Has .pairing]
variable {w A b c f R i j x y z : M.Domain}

theorem follows_pair (h : Follows M (M.pair i x) (M.pair j y)) : M.Next i j := by
  obtain ⟨_, _, _, _, ha, hb, hs⟩ := h
  obtain ⟨rfl, rfl⟩ := pair_injective (ordered_iff.mp ha)
  obtain ⟨rfl, rfl⟩ := pair_injective (ordered_iff.mp hb)
  exact hs

variable [M.Has .separation]

theorem at_index (hw : M.Naturals w) (hz : M.IsZero z)
    (h : M.Walk w A (M.pair z b) f (Follows M))
    (ht : ∀ p ∈ A, ∃ k t, M.Ordered k t p)
    (hi : i ∈ w) (he : M.Edge f i (M.pair j y)) : i = j := by
  suffices ∀ p, M.Edge f i p → ∀ k t, M.Ordered k t p → i = k from
    this _ he _ _ (ordered_iff.mpr rfl)
  refine hw.induction (P := fun l =>
    ∀ p, M.Edge f l p → ∀ k t, M.Ordered k t p → l = k) (by set_definable) ?_ ?_ i hi
  · intro a ha p hp k t e
    have eq := (h.1.unique (h.2.1 a ha) hp).trans (ordered_iff.mp e)
    exact (ha.unique hz).trans (pair_injective eq).1
  · intro a ha ih d hd p hp k t e
    obtain ⟨q, hq, heq⟩ := h.1.total ha
    obtain ⟨s, u, hu⟩ := ht q hq
    obtain rfl := ih q heq s u hu
    have hs := h.2.2 a ha d hd q p heq hp
    rw [ordered_iff.mp hu, ordered_iff.mp e] at hs
    exact hd.unique (follows_pair hs)

variable [M.Has .union] [M.Has .powerset]

theorem selector (hw : M.Naturals w) (hdc : M.Paths w) (B : M.Domain)
    (ht : ∀ i ∈ w, ∃ x ∈ B, M.Edge R i x) : ∃ g, M.Picks w B R g := by
  let A := M.cut (product w B) fun p => p ∈ R
  have ea (i x) : M.pair i x ∈ A ↔ (i ∈ w ∧ x ∈ B) ∧ M.Edge R i x :=
    mem_cut.trans (and_congr pair_mem_product edge_iff.symm)
  have parts (p) (hp : p ∈ A) : ∃ k t, M.Ordered k t p := by
    obtain ⟨k, _, t, _, e⟩ := mem_product.mp (mem_cut.mp hp).1
    exact ⟨k, t, e⟩
  obtain ⟨o, ho, hz⟩ := hw.zero
  obtain ⟨b, hb, hr⟩ := ht o ho
  have start := (ea o b).mpr ⟨⟨ho, hb⟩, hr⟩
  have total (p) (hp : p ∈ A) : ∃ q ∈ A, Follows M p q := by
    obtain ⟨i, hi, x, _, e⟩ := mem_product.mp (mem_cut.mp hp).1
    obtain ⟨j, hj, hs⟩ := hw.step i hi
    obtain ⟨y, hy, he⟩ := ht j hj
    exact ⟨_, (ea j y).mpr ⟨⟨hj, hy⟩, he⟩, i, x, j, y, e, ordered_iff.mpr rfl, hs⟩
  obtain ⟨f, hf⟩ := hdc.walk (P := Follows M) start total
  have hd : M.RelDef fun i x => ∃ p, M.Edge f i p ∧ M.Ordered i x p := by set_definable
  obtain ⟨g, hg, eg⟩ := hd.maps w B (by
    intro i hi
    obtain ⟨p, hp, he⟩ := hf.1.total hi
    obtain ⟨j, t, e⟩ := parts p hp
    obtain rfl := ordered_iff.mp e
    obtain rfl := at_index hw hz hf parts hi he
    exact ⟨t, ((ea _ _).mp hp).1.2, _, he, ordered_iff.mpr rfl⟩) (by
    rintro _ _ _ _ _ _ ⟨p, hp, ep⟩ ⟨q, hq, eq⟩
    obtain rfl := ordered_iff.mp ep
    obtain rfl := ordered_iff.mp eq
    exact (pair_injective (hf.1.unique hp hq)).2)
  refine ⟨g, hg, fun i _ t he => ?_⟩
  obtain ⟨_, _, p, hp, e⟩ := (eg i t).mp he
  obtain rfl := ordered_iff.mp e
  exact ((ea i t).mp (hf.1.target hp)).2

end Choice

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {w : M.Domain}

theorem Naturals.countable_of_dependent (hw : M.Naturals w) (h : M.profile .dependentChoice) :
    M.profile .countableChoice :=
  hw.profile_countable.mpr fun B =>
    selectsOn_of_graph fun _ ht => Choice.selector hw (hw.profile_paths.mp h) B ht

theorem Naturals.real_of_countable (hw : M.Naturals w) (h : M.profile .countableChoice) :
    M.profile .realChoice :=
  hw.profile_real.mpr fun B _ => hw.profile_countable.mp h B

end TopologyByExample.Forcing.MembershipModel
