/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroFibres.Basic

/-!
# Cozero closures under open quotient maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CozeroFibres

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {q : X → Y}

/-- A continuous open surjection preserves basic disconnectedness. -/
theorem basic_image (hq : IsQuotientMap q) (ho : IsOpenMap q)
    (hx : BasicallyDisconnectedSpace X) : BasicallyDisconnectedSpace Y := by
  constructor
  intro U hU
  apply hq.isOpen_preimage.mp
  rw [ho.preimage_closure_eq_closure_preimage hq.continuous]
  exact hx.out _ (hU.preimage hq.continuous)

/-- A continuous open surjection preserves the disjoint-closures F-space property. -/
theorem fSpace_image (hq : IsQuotientMap q) (ho : IsOpenMap q)
    (hx : FSpace X) : FSpace Y := by
  constructor
  intro f g h
  apply Disjoint.of_preimage hq.surjective
  rw [ho.preimage_closure_eq_closure_preimage hq.continuous,
    ho.preimage_closure_eq_closure_preimage hq.continuous]
  exact hx.out ⟨_, f.continuous.comp hq.continuous⟩ ⟨_, g.continuous.comp hq.continuous⟩
    (h.preimage q)

namespace RealQuotient

/-- Basic disconnectedness is unchanged under an open quotient on whose
fibres all continuous real functions are constant. -/
theorem basic_iff (h : RealQuotient q) (ho : IsOpenMap q) :
    BasicallyDisconnectedSpace X ↔ BasicallyDisconnectedSpace Y := by
  refine ⟨basic_image h.toIsQuotientMap ho, fun hy ↦ ⟨fun U hu ↦ ?_⟩⟩
  obtain ⟨V, hv, rfl⟩ := h.cozero hu
  rw [← ho.preimage_closure_eq_closure_preimage h.continuous]
  exact (hy.out V hv).preimage h.continuous

/-- The disjoint-closures F-space property is unchanged under the same condition. -/
theorem fSpace_iff (h : RealQuotient q) (ho : IsOpenMap q) : FSpace X ↔ FSpace Y := by
  refine ⟨fSpace_image h.toIsQuotientMap ho, fun hy ↦ ⟨fun f g hd ↦ ?_⟩⟩
  obtain ⟨F, hf⟩ := h.factor f
  obtain ⟨G, hg⟩ := h.factor g
  have he (f : C(X, ℝ)) (F : C(Y, ℝ)) (hf : ∀ x, F (q x) = f x) :
      {x | f x ≠ 0} = q ⁻¹' {y | F y ≠ 0} := by ext; simp [hf]
  rw [he f F hf, he g G hg] at hd ⊢
  rw [← ho.preimage_closure_eq_closure_preimage h.continuous,
    ← ho.preimage_closure_eq_closure_preimage h.continuous]
  exact (hy.out F G (Disjoint.of_preimage h.surjective hd)).preimage q

/-- Cozero complementation is also unchanged under these quotients. -/
theorem complemented_iff (h : RealQuotient q) (ho : IsOpenMap q) :
    CozeroComplementedSpace X ↔ CozeroComplementedSpace Y := by
  constructor
  · intro hx
    constructor
    intro U hu
    obtain ⟨V, hv, hd, he⟩ := hx.out _ (hu.preimage h.continuous)
    obtain ⟨W, hw, rfl⟩ := h.cozero hv
    refine ⟨W, hw, Disjoint.of_preimage h.surjective hd, ?_⟩
    rw [← preimage_union] at he
    exact (h.surjective.denseRange.dense_image h.continuous he).mono (image_preimage_subset _ _)
  · intro hy
    constructor
    intro U hu
    obtain ⟨W, hw, rfl⟩ := h.cozero hu
    obtain ⟨V, hv, hd, he⟩ := hy.out W hw
    exact ⟨q ⁻¹' V, hv.preimage h.continuous, hd.preimage q, he.preimage ho⟩

end RealQuotient

end TopologyByExample.CozeroFibres
