/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.ConeMap
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.EmbeddingHeredity

/-!
# Two punctures of a cone

The base is a retract of the cone minus its apex. Removing a point on
the base leaves the radial contraction intact. The two complements are
therefore different whenever the base fails to contract.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

namespace ConeMap

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X] [CompactSpace K] [T2Space X]
    {v : X} (c : ConeMap K v)

include c in
/-- A contraction of the punctured cone would contract the base. -/
theorem contractible_of_delete_apex (h : ContractibleSpace (↥({v}ᶜ : Set X))) :
    ContractibleSpace K := by
  let U : Set X := {v}ᶜ
  let p := U.restrictPreimage c.point
  have hq : IsQuotientMap p :=
    (c.continuous.isClosedMap.isQuotientMap c.continuous c.onto).restrictPreimage_isOpen
      isClosed_singleton.isOpen_compl
  obtain ⟨s, hs⟩ := hq.surjective.hasRightInverse
  have hi (a b : ↥(c.point ⁻¹' U)) (he : p a = p b) : a = b :=
    Subtype.ext (c.unique _ _ (congrArg Subtype.val he)
      (fun hz ↦ a.property ((c.apex _).mpr hz)))
  let i : C(K, U) :=
    ⟨fun k ↦ ⟨c.point (1, k), fun h' ↦ one_ne_zero ((c.apex _).mp h')⟩,
      (c.continuous.comp (continuous_const.prodMk continuous_id)).subtype_mk _⟩
  let r : C(U, K) := ⟨fun x ↦ (s x).val.2, hq.continuous_iff.mpr (by
    have he : (fun x ↦ (s x).val.2) ∘ p = fun a ↦ a.val.2 :=
      funext fun a ↦ congrArg (fun b : ↥(c.point ⁻¹' U) ↦ b.val.2) (hi _ _ (hs (p a)))
    rw [he]
    exact continuous_subtypeVal.snd)⟩
  refine contractibleSpace_of_retract i r (fun k ↦ ?_)
  have hz : s (i k) = (⟨(1, k), (i k).property⟩ : ↥(c.point ⁻¹' U)) :=
    hi _ _ (hs _)
  exact congrArg (fun a : ↥(c.point ⁻¹' U) ↦ a.val.2) hz

include c in
/-- A cone on a noncontractible compact space is not homogeneous. -/
theorem not_homogeneous (hk : ¬ContractibleSpace K) : ¬HomogeneousSpace X := by
  intro hx
  obtain ⟨k⟩ := c.nonempty
  obtain ⟨e, he⟩ := hx.out v (c.point (1, k))
  have d : (↥({v}ᶜ : Set X)) ≃ₜ (↥({c.point (1, k)}ᶜ : Set X)) :=
    e.subtype fun x ↦ by
      change x ≠ v ↔ e x ≠ c.point (1, k)
      rw [← he, ne_eq, ne_eq, e.injective.eq_iff]
  exact hk (c.contractible_of_delete_apex (d.contractibleSpace_iff.mpr (c.delete_base k)))

end ConeMap

end TopologyByExample.ConeSquare
