/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CountableChoice
public import TopologyByExample.Forcing.Logic.PairingNumbers

/-!
# Countable choice and countable unions

Use countable choice once to put injections on the individual
members of the family. A least-index rule resolves overlaps, and
the arithmetic pairing function codes the two indices. The selected
graphs are all subsets of the same rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


open Arithmetic

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {A B C f w : M.Domain}

theorem Maps.subset_product (h : M.Maps A B f) (ha : A ⊆ C) : f ⊆ product C B := by
  intro p hp
  obtain ⟨x, hx, y, hy, rfl⟩ := (maps_iff.mp h).proper p hp
  exact pair_mem_product.mpr ⟨ha _ hx, hy⟩

theorem BoundedBy.union_of_injections (ha : M.BoundedBy A w) (hw : M.Naturals w)
    (hb : M.UnionOf A B) (hf : M.Maps A C f)
    (hi : ∀ x ∈ A, ∀ u, M.Edge f x u → M.Injects x w u) : M.BoundedBy B w := by
  obtain ⟨g, hg, hs⟩ := (ha.selects hw B).graph (P := fun t x => t ∈ x)
    (fun _ ht => (hb _).mp ht)
  obtain ⟨e, he⟩ := ha.witness
  obtain ⟨o, d, hd⟩ := doubling hw
  have rel : M.RelDef fun t z => ∃ x, M.Edge g t x ∧ ∃ i, M.Edge e x i ∧
      ∃ u, M.Edge f x u ∧ ∃ j, M.Edge u t j ∧ Packs M w d i j z := by set_definable
  refine rel.injection B w ?_ ?_ ?_
  · intro t ht
    obtain ⟨x, hx, hg'⟩ := hg.total ht
    obtain ⟨i, hi', hei⟩ := he.1.total hx
    obtain ⟨u, _, hfu⟩ := hf.total hx
    obtain ⟨j, hj, huj⟩ := (hi _ hx u hfu).1.total (hs _ ht _ hg')
    obtain ⟨z, hz, hp⟩ := hd.pack hw hi' hj
    exact ⟨z, hz, x, hg', i, hei, u, hfu, j, huj, hp⟩
  · rintro t _ _ _ _ _ ⟨x, hx, i, hei, u, hu, j, huj, hp⟩
      ⟨y, hy, k, hek, v, hv, l, hvl, hq⟩
    obtain rfl := hg.unique hx hy
    obtain rfl := he.1.unique hei hek
    obtain rfl := hf.unique hu hv
    obtain rfl := (hi _ (hg.target hx) u hu).1.unique huj hvl
    exact hp.unique hq hw hd
  · rintro t _ s _ _ _ ⟨x, hx, i, hei, u, hu, j, huj, hp⟩
      ⟨y, _, k, hek, v, hv, l, hvl, hq⟩
    obtain ⟨rfl, rfl⟩ := hd.unpack hw (he.1.target hei) (he.1.target hek) hp hq
    obtain rfl := he.unique hei hek
    obtain rfl := hf.unique hu hv
    exact (hi _ (hg.target hx) u hu).unique huj hvl

theorem Naturals.unions_of_countable (hw : M.Naturals w) (h : M.profile .countableChoice) :
    M.profile .countableUnions := by
  apply hw.profile_unions.mpr
  intro A ha hA B hb
  have ha' := boundedBy_iff.mpr ha
  let C := M.power (product B w)
  have total : ∀ x ∈ A, ∃ u ∈ C, M.Injects x w u := by
    intro x hx
    obtain ⟨u, hu⟩ := (boundedBy_iff.mpr (hA _ hx)).witness
    have hs : x ⊆ B := fun t ht => (hb _).mpr ⟨x, hx, ht⟩
    exact ⟨u, mem_power.mpr (hu.1.subset_product hs), hu⟩
  obtain ⟨f, hf, ht⟩ := (ha'.selectsOn (hw.profile_countable.mp h C)).graph
    (P := fun x u => M.Injects x w u) total
  exact boundedBy_iff.mp (ha'.union_of_injections hw hb hf ht)

end TopologyByExample.Forcing.MembershipModel
