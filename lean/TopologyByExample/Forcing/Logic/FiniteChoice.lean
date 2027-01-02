/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Selections
public import TopologyByExample.Forcing.Logic.FiniteInduction

/-!
# Finite choice and images of countable sets

A finite partial selector can be extended by any one specified
value. Induction gives a selector on every internally finite domain.
For countable images use a least preimage in the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


open Topology

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {A B w R f i x : M.Domain}

theorem Picks.extend (h : M.Picks A B R f) (hi : i ∉ A) (hx : x ∈ B)
    (he : M.Edge R i x) : ∃ g, M.Picks (M.insert i A) B R g := by
  have hd : M.RelDef fun j y => j = i ∧ y = x ∨ M.Edge f j y := by set_definable
  obtain ⟨g, hg, e⟩ := hd.maps (M.insert i A) B (by
    intro j hj
    rcases mem_insert.mp hj with rfl | hj
    · exact ⟨x, hx, .inl ⟨rfl, rfl⟩⟩
    obtain ⟨y, hy, he⟩ := h.1.total hj
    exact ⟨y, hy, .inr he⟩) (by
    rintro j _ y _ z _ (⟨rfl, rfl⟩ | hy) (⟨e, rfl⟩ | hz)
    · rfl
    · exact (hi (h.1.source hz)).elim
    · exact (hi (e ▸ h.1.source hy)).elim
    · exact h.1.unique hy hz)
  refine ⟨g, hg, fun j _ y hy => ?_⟩
  rcases ((e j y).mp hy).2.2 with ⟨rfl, rfl⟩ | h'
  · exact he
  · exact h.2 j (h.1.source h') y h'

theorem IsZero.picks (ha : M.IsZero A) (B R : M.Domain) : ∃ f, M.Picks A B R f := by
  obtain ⟨g, hg, _⟩ := (RelDef.eq M).maps A B (fun x hx => (ha x hx).elim)
    fun x hx => (ha x hx).elim
  exact ⟨g, hg, fun x hx => (ha x hx).elim⟩

theorem Topology.Finite.selects (h : Finite M w A) (hw : M.Naturals w) (B : M.Domain) :
    M.SelectsOn A B := by
  apply selectsOn_of_graph
  intro R ht
  refine h.induction hw (P := fun d => ∃ f, M.Picks d B R f) (fun _ he => he.picks _ _) ?_
  rintro d _ _ ⟨f, hf⟩ i hi hn
  obtain ⟨x, hx, he⟩ := ht _ hi
  exact hf.extend hn hx he

/-- Choose a preimage in a countable domain. Distinct values have
distinct preimages since f is a function. -/
theorem Maps.countable_image {C : M.Domain} (h : M.Maps A B f) (hw : M.Naturals w)
    (ha : M.BoundedBy A w) (hc : ∀ y ∈ C, ∃ x ∈ A, M.Edge f x y) :
    M.BoundedBy C w := by
  obtain ⟨g, hg, he⟩ := (ha.selects hw C).graph (P := fun y x => M.Edge f x y) hc
  obtain ⟨e, hk⟩ := ha.witness
  have hd : M.RelDef fun u v => ∃ x, M.Edge g u x ∧ M.Edge e x v := by set_definable
  refine hd.injection C w ?_ ?_ ?_
  · intro y hy
    obtain ⟨x, hx, heg⟩ := hg.total hy
    obtain ⟨z, hz, hez⟩ := hk.1.total hx
    exact ⟨z, hz, x, heg, hez⟩
  · rintro u _ y _ z _ ⟨x, hx, hxy⟩ ⟨t, ht, htz⟩
    obtain rfl := hg.unique hx ht
    exact hk.1.unique hxy htz
  · rintro u hu v hv z _ ⟨x, hx, hxz⟩ ⟨t, ht, htz⟩
    obtain rfl := hk.unique hxz htz
    exact h.unique (he u hu _ hx) (he v hv _ ht)

theorem Topology.Finite.of_mem (hi : i ∈ w) : Finite M w i :=
  ⟨i, hi, BoundedBy.of_subset (subset_refl _)⟩

end TopologyByExample.Forcing.MembershipModel
