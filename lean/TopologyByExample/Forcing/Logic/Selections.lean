/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NaturalGrowth
public import TopologyByExample.Forcing.Logic.ChoiceProfiles

/-!
# Selections from an internally countable set

An injection of the target into ω picks the member with least code
in each nonempty fibre. The dual assertion, an arbitrary target
with domain ω, would be countable choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {A B w f R x y z : M.Domain}

theorem Maps.functionOn [M.Has .extensionality] [M.Has .pairing] (h : M.Maps A B f) :
    M.FunctionOn A (M.Edge f) where
  definable := by set_definable
  total _ hx := let ⟨y, _, hy⟩ := h.total hx; ⟨y, hy⟩
  unique _ := h.unique

/-- A selector graph for the relation coded by R. -/
def Picks (M : MembershipModel.{u}) (A B R f : M.Domain) : Prop :=
  M.Maps A B f ∧ ∀ i ∈ A, ∀ x, M.Edge f i x → M.Edge R i x

derive_membership Picks

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem SelectsOn.graph (h : M.SelectsOn A B) {P : M.Domain → M.Domain → Prop}
    (ht : ∀ i ∈ A, ∃ x ∈ B, P i x) (hd : M.RelDef P := by set_definable) :
    ∃ f, M.Maps A B f ∧ ∀ i ∈ A, ∀ x, M.Edge f i x → P i x := by
  obtain ⟨F, hf, hF⟩ := h P hd ht
  obtain ⟨g, hg, he⟩ := hf.graph (b := B) fun i hi x hx => (hF i hi x hx).1
  exact ⟨g, maps_iff.mpr hg, fun i hi x hx => (hF i hi x ((he i hi x).mp (edge_iff.mp hx))).2⟩

theorem selectsOn_of_graph
    (h : ∀ R, (∀ i ∈ A, ∃ x ∈ B, M.Edge R i x) → ∃ f, M.Picks A B R f) :
    M.SelectsOn A B := by
  intro P hd ht
  obtain ⟨R, hR⟩ := hd.code A B
  have total (i) (hi : i ∈ A) : ∃ x ∈ B, M.Edge R i x := by
    obtain ⟨x, hx, he⟩ := ht _ hi
    exact ⟨x, hx, hR.at_pair.mpr ⟨hi, hx, he⟩⟩
  obtain ⟨f, hf, he⟩ := h R total
  exact ⟨M.Edge f, hf.functionOn, fun i hi x hx =>
    (hR.at_pair.mp (he i hi x hx)).2⟩

/-- x has least e-code among elements in the fibre at i. -/
def FirstIn (M : MembershipModel.{u}) (B R e i x : M.Domain) : Prop :=
  M.Edge R i x ∧ ∃ j, M.Edge e x j ∧
    ∀ y ∈ B, M.Edge R i y → ∀ k, M.Edge e y k → j = k ∨ j ∈ k

derive_membership FirstIn

theorem BoundedBy.selects (h : M.BoundedBy B w) (hw : M.Naturals w) (A : M.Domain) :
    M.SelectsOn A B := by
  obtain ⟨e, he⟩ := h.witness
  apply selectsOn_of_graph
  intro R ht
  have total (i) (hi : i ∈ A) : ∃ x ∈ B, M.FirstIn B R e i x := by
    let D := M.cut w fun j => ∃ y ∈ B, M.Edge R i y ∧ M.Edge e y j
    have em (j) : j ∈ D ↔ j ∈ w ∧ ∃ y ∈ B, M.Edge R i y ∧ M.Edge e y j := mem_cut
    obtain ⟨y, hy, hr⟩ := ht _ hi
    obtain ⟨j, hj, hj'⟩ := he.1.total hy
    obtain ⟨k, hk, hmin⟩ := hw.least_member (a := D) (fun _ hd => (mem_cut.mp hd).1)
      ⟨j, (em _).mpr ⟨hj, y, hy, hr, hj'⟩⟩
    obtain ⟨_, x, hx, ht, hx'⟩ := (em k).mp hk
    exact ⟨x, hx, ht, k, hx', fun z hz e l el =>
      hmin l ((em l).mpr ⟨he.1.target el, z, hz, e, el⟩)⟩
  have hd : M.RelDef (M.FirstIn B R e) := by set_definable
  obtain ⟨f, hf, e'⟩ := hd.maps A B total (by
    rintro i _ x hx y hy ⟨hr, j, hj, ej⟩ ⟨hs, k, hk, ek⟩
    rcases ej y hy hs k hk with rfl | hjk
    · exact he.unique hj hk
    rcases ek x hx hr j hj with rfl | hkj
    · exact he.unique hj hk
    · exact (hw.asymm (he.1.target hk) hjk hkj).elim)
  exact ⟨f, hf, fun i _ x hx => ((e' i x).mp hx).2.2.1⟩

end TopologyByExample.Forcing.MembershipModel
