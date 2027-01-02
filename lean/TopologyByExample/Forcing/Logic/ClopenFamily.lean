/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OpenCovers

/-!
# Point-finite families of clopen sets

A separating family of clopens witnesses Hausdorffness directly.
When it is point-finite it also gives a Corson family, by using the
same clopen in both slots of every closed-open pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable (M : MembershipModel.{u})

/-- A clopen family distinguishing all pairs in X. -/
def ClopenFamily (X τ I : M.Domain) : Prop :=
  (∀ U ∈ I, U ∈ τ ∧ Closed M X τ U) ∧
  ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ U ∈ I, (x ∈ U ∧ y ∉ U) ∨ (y ∈ U ∧ x ∉ U)

derive_membership ClopenFamily

variable {M} {w X τ I f : M.Domain}

theorem ClopenFamily.hausdorff (h : ClopenFamily M X τ I) : Hausdorff M X τ := by
  intro x hx y hy ne
  obtain ⟨U, hu, he⟩ := h.2 x hx y hy ne
  obtain ⟨ho, V, hv, e⟩ := h.1 U hu
  rcases he with ⟨a, b⟩ | ⟨a, b⟩
  · exact ⟨U, ho, a, V, hv, (e y).mpr ⟨hy, b⟩, fun z hz k => ((e z).mp k).2 hz⟩
  · exact ⟨V, hv, (e x).mpr ⟨hx, b⟩, U, ho, a, fun z hz => ((e z).mp hz).2⟩

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem ClopenFamily.corson (h : ClopenFamily M X τ I) (hw : M.Naturals w)
    (ht : IsTopology M X τ) (hf : PointFinite M w X I) : HasCorsonFamily M w X τ := by
  have hs : Family M X I := fun U hu => ht.1 U (h.1 _ hu).1
  obtain ⟨f, hg, e⟩ := hs.identity
  refine ⟨I, f, hg, f, hg, ?_, ?_, ?_⟩
  · intro U hu
    obtain ⟨ho, hc⟩ := h.1 U hu
    exact ⟨U, e U hu, U, e U hu, hc, ho, subset_refl U⟩
  · intro x hx
    obtain ⟨D, ⟨hd, hfin⟩, k⟩ := hf x hx
    exact ⟨D, hd, hfin.countable hw, fun U hu => ⟨U, e U hu, k _ hu⟩⟩
  · intro x hx y hy ne
    obtain ⟨U, hu, k⟩ := h.2 x hx y hy ne
    exact ⟨U, hu, U, e U hu, U, e U hu, k⟩

end Topology

end TopologyByExample.Forcing.MembershipModel
