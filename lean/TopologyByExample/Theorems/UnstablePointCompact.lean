/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePointRemoval
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Compact tests for punctured contractible spaces

Small pushes provide a map from the ambient space to the punctured
space that fixes any prescribed compact subset. Contracting in the
ambient space and composing with this map gives a nullhomotopy of
each map with compact range in the punctured space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set ContinuousMap

namespace TopologyByExample.UnstablePoint

variable {X : Type*} [MetricSpace X] {a : X}

/-- Any map into the punctured space with relatively compact range
is nullhomotopic there if it is nullhomotopic in the ambient space. -/
theorem SmallPushes.nullhomotopic (h : SmallPushes a)
    {Y : Type*} [TopologicalSpace Y] {f : C(Y, ({a}ᶜ : Set X))}
    {K : Set ↥({a}ᶜ : Set X)} (hk : IsCompact K) (hf : range f ⊆ K)
    (hn : ((subtypeVal _).comp f).Nullhomotopic) : f.Nullhomotopic := by
  obtain ⟨g, -, hg⟩ := h.returns hk
  have he : g.comp ((subtypeVal _).comp f) = f :=
    ContinuousMap.ext fun y ↦ hg (f y) (hf (mem_range_self y))
  exact he ▸ hn.comp_right g

/-- Every map from a compact space to the puncture of a contractible
space is nullhomotopic if the point admits small pushes. -/
theorem SmallPushes.nullhomotopic_of_compact [ContractibleSpace X] (h : SmallPushes a)
    {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] (f : C(Y, ({a}ᶜ : Set X))) :
    f.Nullhomotopic :=
  h.nullhomotopic (isCompact_range f.continuous) (Subset.refl _)
    ((id_nullhomotopic X).comp_left ((subtypeVal _).comp f))

/-- Small pushes in a contractible space make the complement
of the point weakly contractible. -/
theorem SmallPushes.weak [ContractibleSpace X] (h : SmallPushes a) :
    LocalHomotopy.WeakContractible ↥({a}ᶜ : Set X) := by
  obtain ⟨g, -⟩ := h.returns isCompact_empty
  exact ⟨⟨g a⟩, fun _ f ↦ h.nullhomotopic_of_compact f⟩

end TopologyByExample.UnstablePoint
