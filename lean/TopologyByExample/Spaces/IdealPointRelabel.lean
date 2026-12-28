/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointEmbedding
public import TopologyByExample.Spaces.IdealPointProper

/-!
# Relabelling an ideal and its one-point space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D E : Type}

/-- Two ideals agree up to a bijection of their labels. -/
def Relabel (I : System D) (J : System E) : Prop :=
  ∃ e : D ≃ E, ∀ A, I.Small A ↔ J.Small (e '' A)

namespace Relabel

variable {I : System D} {J : System E}

theorem refl (I : System D) : I.Relabel I :=
  ⟨Equiv.refl D, fun A ↦ by simp⟩

theorem proper (h : I.Relabel J) (hp : ¬J.Small univ) : ¬I.Small univ := by
  obtain ⟨e, he⟩ := h
  intro ha
  apply hp
  simpa using (he univ).mp ha

theorem card (h : I.Relabel J) : Cardinal.mk D = Cardinal.mk E := by
  obtain ⟨e, _⟩ := h
  exact Cardinal.mk_congr e

theorem countable (h : I.Relabel J) [Countable E] : Countable D := by
  obtain ⟨e, _⟩ := h
  exact e.injective.countable

theorem homeo (h : I.Relabel J) : Nonempty (I.Domain ≃ₜ J.Domain) := by
  obtain ⟨e, he⟩ := h
  have hi := (I.closed_embedding J e e.injective).mpr he
  refine ⟨hi.isEmbedding.toHomeomorphOfSurjective ?_⟩
  rintro (_ | d)
  · exact ⟨I.star, rfl⟩
  obtain ⟨d, rfl⟩ := e.surjective d
  exact ⟨I.point d, rfl⟩

theorem tall (h : I.Relabel J) (ht : J.Tall) : I.Tall :=
  I.anticompact_iff.mp ((Homeomorph.anticompactSpace_iff h.homeo.some).mpr
    (J.anticompact_iff.mpr ht))

end Relabel

end System

end TopologyByExample.IdealPoint
