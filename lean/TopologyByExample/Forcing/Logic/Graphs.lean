/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetOperations
public import TopologyByExample.Forcing.Logic.FunctionRules

/-!
# Working with internal functions

The graph, its two arguments and all values live inside the model.
An expression such as `hf.get hx` evaluates a graph in a proof. When
defining another graph, use `M.Edge f x y` to bind that value in the
object language.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {a b c f x y z : M.Domain}

namespace Maps

theorem total (h : M.Maps a b f) (hx : x ∈ a) : ∃ y ∈ b, M.Edge f x y := by
  obtain ⟨y, hy, he, _⟩ := (maps_rule.mp h).2 _ hx
  exact ⟨y, hy, he⟩

/-- The value of a graph, determined by any proof of membership in its domain. -/
def get (h : M.Maps a b f) (hx : x ∈ a) : M.Domain := Classical.choose (h.total hx)

theorem get_mem (h : M.Maps a b f) (hx : x ∈ a) : h.get hx ∈ b :=
  (Classical.choose_spec (h.total hx)).1

theorem edge (h : M.Maps a b f) (hx : x ∈ a) : M.Edge f x (h.get hx) :=
  (Classical.choose_spec (h.total hx)).2

variable [M.Has .extensionality] [M.Has .pairing]

theorem bounds (h : M.Maps a b f) (he : M.Edge f x y) : x ∈ a ∧ y ∈ b := by
  obtain ⟨s, hs, t, ht, e⟩ := (maps_iff.mp h).proper _ (edge_iff.mp he)
  obtain ⟨rfl, rfl⟩ := pair_injective e
  exact ⟨hs, ht⟩

theorem source (h : M.Maps a b f) (he : M.Edge f x y) : x ∈ a := (h.bounds he).1

theorem target (h : M.Maps a b f) (he : M.Edge f x y) : y ∈ b := (h.bounds he).2

theorem unique (h : M.Maps a b f) (hy : M.Edge f x y) (hz : M.Edge f x z) : y = z :=
  (maps_iff.mp h).functionOn.unique (h.source hy) (edge_iff.mp hy) (edge_iff.mp hz)

theorem edge_iff_eq (h : M.Maps a b f) (hx : x ∈ a) : M.Edge f x y ↔ y = h.get hx :=
  ⟨fun hy => h.unique hy (h.edge hx), fun e => e.symm ▸ h.edge hx⟩

theorem ext {g : M.Domain} (h : M.Maps a b f) (k : M.Maps a c g)
    (he : ∀ x ∈ a, ∀ y, M.Edge f x y → M.Edge g x y) : f = g := by
  apply eq_of_subsets
  · intro p hp
    obtain ⟨x, hx, y, _, rfl⟩ := (maps_iff.mp h).proper _ hp
    exact edge_iff.mp (he x hx y (edge_iff.mpr hp))
  · intro p hp
    obtain ⟨x, hx, y, _, rfl⟩ := (maps_iff.mp k).proper _ hp
    obtain ⟨z, _, hz⟩ := h.total hx
    have e := k.unique (edge_iff.mpr hp) (he x hx z hz)
    exact e.symm ▸ edge_iff.mp hz

end Maps

/-- A specified internal injection. -/
def Injects (M : MembershipModel.{u}) (a b f : M.Domain) : Prop :=
  M.Maps a b f ∧ ∀ x ∈ a, ∀ y ∈ a, ∀ z ∈ b, M.Edge f x z → M.Edge f y z → x = y

derive_membership Injects

theorem BoundedBy.witness (h : M.BoundedBy a b) : ∃ f, M.Injects a b f := bounded_rule.mp h

theorem Injects.bound (h : M.Injects a b f) : M.BoundedBy a b := bounded_rule.mpr ⟨f, h⟩

theorem Injects.unique [M.Has .extensionality] [M.Has .pairing]
    (h : M.Injects a b f) (hx : M.Edge f x z) (hy : M.Edge f y z) : x = y :=
  h.2 x (h.1.source hx) y (h.1.source hy) z (h.1.target hx) hx hy

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] {R : M.Domain → M.Domain → Prop}

theorem RelDef.maps (hd : M.RelDef R) (a b : M.Domain)
    (ht : ∀ x ∈ a, ∃ y ∈ b, R x y)
    (hu : ∀ x ∈ a, ∀ y ∈ b, ∀ z ∈ b, R x y → R x z → y = z) :
    ∃ g, M.Maps a b g ∧ ∀ x y, M.Edge g x y ↔ x ∈ a ∧ y ∈ b ∧ R x y := by
  obtain ⟨g, hg⟩ := hd.code a b
  have e (x y) := edge_iff.trans (hg.edge x y)
  refine ⟨g, maps_iff.mpr ⟨?_, ?_, ?_⟩, e⟩
  · intro p hp
    obtain ⟨x, hx, y, hy, _, eq⟩ := (hg p).mp hp
    exact ⟨x, hx, y, hy, eq⟩
  · intro x hx
    obtain ⟨y, hy, r⟩ := ht x hx
    exact ⟨y, hy, (hg.edge x y).mpr ⟨hx, hy, r⟩⟩
  · intro x y z hx hy hz h₁ h₂
    exact hu x hx y hy z hz ((hg.edge x y).mp h₁).2.2 ((hg.edge x z).mp h₂).2.2

theorem RelDef.injection (hd : M.RelDef R) (a b : M.Domain)
    (ht : ∀ x ∈ a, ∃ y ∈ b, R x y)
    (hu : ∀ x ∈ a, ∀ y ∈ b, ∀ z ∈ b, R x y → R x z → y = z)
    (hi : ∀ x ∈ a, ∀ y ∈ a, ∀ z ∈ b, R x z → R y z → x = y) : M.BoundedBy a b := by
  obtain ⟨g, hg, e⟩ := hd.maps a b ht hu
  exact bounded_rule.mpr ⟨g, hg, fun x hx y hy z hz h₁ h₂ =>
    hi x hx y hy z hz ((e x z).mp h₁).2.2 ((e y z).mp h₂).2.2⟩

theorem Injects.restrict {s t : M.Domain} (h : M.Injects a b f)
    (hs : s ⊆ a) (ht : ∀ x ∈ s, ∀ y, M.Edge f x y → y ∈ t) : M.BoundedBy s t := by
  have hd : M.RelDef (fun x y => M.Edge f x y) := by set_definable
  refine hd.injection s t ?_ (fun _ _ _ _ _ _ => h.1.unique) (fun _ _ _ _ _ _ => h.unique)
  intro u hu
  obtain ⟨v, _, hv⟩ := h.1.total (hs _ hu)
  exact ⟨v, ht _ hu _ hv, hv⟩

theorem BoundedBy.of_subset (hs : a ⊆ b) : M.BoundedBy a b :=
  (RelDef.eq M).injection a b (fun x hx => ⟨x, hs _ hx, rfl⟩)
    (fun _ _ _ _ _ _ e e' => e.symm.trans e') (fun _ _ _ _ _ _ e e' => e.trans e'.symm)

theorem BoundedBy.mono {s t : M.Domain} (h : M.BoundedBy a b) (hs : s ⊆ a) (ht : b ⊆ t) :
    M.BoundedBy s t := by
  obtain ⟨_, hf⟩ := h.witness
  exact hf.restrict hs fun _ _ _ he => ht _ (hf.1.target he)

end TopologyByExample.Forcing.MembershipModel
