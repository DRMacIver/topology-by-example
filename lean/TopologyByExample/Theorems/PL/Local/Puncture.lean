/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Tactic.TypeStar

/-!
# Homotopy type of punctured neighborhoods

A local link admits a fixed projection that induces a homotopy equivalence on arbitrarily
small punctured neighborhoods. Interleaving two such neighborhood bases proves uniqueness of
the homotopy type, even when no single neighborhood is adapted to both projections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open ContinuousMap Filter Topology

variable {X L M : Type*} [TopologicalSpace X] [TopologicalSpace L] [TopologicalSpace M]

/-- The punctured set obtained from a neighborhood of a point by removing the point. -/
abbrev Puncture (x : X) (U : Set X) := {y : X // y ∈ U ∧ y ≠ x}

/-- Inclusion of punctured sets at the same point. -/
def punctureIncl (x : X) {U V : Set X} (h : U ⊆ V) : C(Puncture x U, Puncture x V) :=
  ⟨fun y ↦ ⟨y.val, h y.property.1, y.property.2⟩, continuous_subtypeVal.subtype_mk _⟩

/-- A local link describes the homotopy type of arbitrarily small punctured neighborhoods
by restricting the same projection to each one. -/
def IsLocalLink (x : X) (L : Type*) [TopologicalSpace L] : Prop :=
  ∃ U ∈ 𝓝 x, ∃ d : C(Puncture x U, L), ∀ O ∈ 𝓝 x,
    ∃ V ∈ 𝓝 x, ∃ h : V ⊆ U, V ⊆ O ∧ ∃ e : Puncture x V ≃ₕ L,
      e.toFun = d.comp (punctureIncl x h)

namespace IsLocalLink

variable {A B D : Type*} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace D]

private theorem cancel (a : A ≃ₕ L) (b : B ≃ₕ M) (d : D ≃ₕ L) (f : C(A, B)) (g : C(B, D))
    (h : d.toFun.comp (g.comp f) = a.toFun) :
    ((d.toFun.comp (g.comp b.invFun)).comp (b.toFun.comp (f.comp a.invFun))).Homotopic
      (ContinuousMap.id L) := by
  refine Homotopic.trans (g := (d.toFun.comp (g.comp f)).comp a.invFun) ?_ ?_
  · exact Homotopic.comp (.refl (d.toFun.comp g)) <|
      .comp b.left_inv (.refl (f.comp a.invFun))
  · rw [h]
    exact a.right_inv

private theorem right_inverse (F : C(L, M)) (G H : C(M, L))
    (hl : (G.comp F).Homotopic (ContinuousMap.id L))
    (hr : (F.comp H).Homotopic (ContinuousMap.id M)) :
    (F.comp G).Homotopic (ContinuousMap.id M) := by
  have h : G.Homotopic H := by
    refine Homotopic.trans (g := G.comp (F.comp H)) ?_ ?_
    · exact Homotopic.comp (.refl G) hr.symm
    · exact Homotopic.comp hl (.refl H)
  exact (Homotopic.comp (.refl F) h).trans hr

/-- Any two local links at the same point are homotopy equivalent. -/
theorem unique {x : X} (hL : IsLocalLink x L) (hM : IsLocalLink x M) : Nonempty (L ≃ₕ M) := by
  obtain ⟨U, _, πU, hu⟩ := hL
  obtain ⟨V, _, πV, hv⟩ := hM
  obtain ⟨D, hD, iD, _, d, hd⟩ := hu Set.univ univ_mem
  obtain ⟨C, hC, iC, hCD, c, hc⟩ := hv D hD
  obtain ⟨B, hB, iB, hBC, b, hb⟩ := hu C hC
  obtain ⟨A, _, iA, hAB, a, ha⟩ := hv B hB
  have hl := cancel b c d (punctureIncl x hBC) (punctureIncl x hCD) (by rw [hd, hb]; rfl)
  have hr := cancel a b c (punctureIncl x hAB) (punctureIncl x hBC) (by rw [hc, ha]; rfl)
  exact ⟨⟨_, _, hl, right_inverse _ _ _ hl hr⟩⟩

/-- Replacing a local link by a homotopy equivalent space preserves the local link property. -/
theorem congr {x : X} (h : IsLocalLink x L) (e : L ≃ₕ M) : IsLocalLink x M := by
  obtain ⟨U, hU, d, h⟩ := h
  refine ⟨U, hU, e.toFun.comp d, fun O hO ↦ ?_⟩
  obtain ⟨V, hV, i, hVO, f, hf⟩ := h O hO
  refine ⟨V, hV, i, hVO, f.trans e, ?_⟩
  change e.toFun.comp f.toFun = _
  rw [hf]
  rfl

end IsLocalLink

end TopologyByExample.PL
