/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0696.Family
import TopologyByExample.OpenProblems.Solutions.TbeOp0932.Levels

/-!
# Compact metric models for the two Vietoris hyperspaces

Use the closedness of connected members from TBE-OP-0932. Continuous maps
induce continuous maps on both hyperspaces by taking direct images.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508

namespace Family

variable {X Y : Type} [MetricSpace X] [MetricSpace Y] {P : Prop}

/-- The underlying set of points of a member of either hyperspace. -/
abbrev pts (A : Family X P) : Set X := A.val

/-- Equality can be checked on the underlying sets. -/
theorem eq_of_pts {A B : Family X P} (h : pts A = pts B) : A = B :=
  Subtype.ext (NonemptyCompacts.ext h)

/-- Both hyperspaces contain the singletons. -/
theorem inhabited [Nonempty X] : Nonempty (Family X P) :=
  ⟨⟨⟨⟨{Classical.arbitrary X}, isCompact_singleton⟩, singleton_nonempty _⟩,
    fun _ ↦ isConnected_singleton⟩⟩

/-- Both hyperspaces are compact whenever the underlying space is compact. -/
theorem compact [CompactSpace X] : CompactSpace (Family X P) := by
  have hc : IsClosed {A : NonemptyCompacts X | P → IsConnected (A : Set X)} := by
    by_cases h : P
    · simpa only [h, true_implies] using (TbeOp0932.isClosed_connected_compacts (X := X))
    · simp [h]
  exact isCompact_iff_compactSpace.mp hc.isCompact

/-- The connected variant is the catalogue's hyperspace of subcontinua. -/
noncomputable def connected (X : Type) [MetricSpace X] [CompactSpace X] :
    SubcontinuaHyperspace X ≃ₜ Family X True :=
  (vietoris X).subtype fun A ↦
    ⟨fun h _ ↦ h.2, fun h ↦ ⟨A.property.1.isCompact, h trivial⟩⟩

/-- Without connectedness we obtain the full Vietoris hyperspace. -/
noncomputable def all (X : Type) [MetricSpace X] [CompactSpace X] :
    VietorisHyperspace X ≃ₜ Family X False :=
  (Homeomorph.Set.univ _).symm.trans ((vietoris X).subtype fun _ ↦
    ⟨fun _ h ↦ h.elim, fun _ ↦ mem_univ _⟩)

/-- The direct image under a continuous map. -/
def push (f : X → Y) (hf : Continuous f) (A : Family X P) : Family Y P :=
  ⟨A.val.map f hf, fun h ↦ (A.property h).image f hf.continuousOn⟩

/-- Direct images vary continuously with the input set. -/
theorem continuous_push {f : X → Y} (hf : Continuous f) :
    Continuous (push (P := P) f hf) :=
  (hf.nonemptyCompacts_map.comp continuous_subtypeVal).subtype_mk _

end Family

end TopologyByExample.OpenProblems.Solutions.TbeOp0696
