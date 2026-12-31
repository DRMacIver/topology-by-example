/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Subcover
public import TopologyByExample.Forcing.LabelCovers.Survival
public import TopologyByExample.Forcing.LabelCovers.Patterns
public import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.HereditarySeparability

/-!
# A nonseparable perfectly normal compact Hausdorff space

Thin a right-separated sequence to increasing active coordinates.
The corresponding cylinders have labels in the original algebra.
A finite cover of a later label by earlier ones would cover the
later point even in the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Set TopologicalSpace

variable {X B H : ZFSet.{0}}

theorem Algebra.hl (ha : Algebra ambient X B H) (hc : Subcover B H) :
    HereditarilyLindelofSpace (cube X H) := by
  classical
  by_contra hn
  obtain ⟨p, F, hs⟩ := separated hn
  obtain ⟨i, d, hi, hd, ht⟩ := hs.thin
  let A := fun j ↦ insert (d j) (F (i j))
  choose f hb hf using fun j ↦ ha.label (p (i j)).val (A j)
  have hh (j) : f j ⊆ apply H (idx (d j)) := by
    intro x hx
    exact point_true.mp (((hf j x).mp hx).2 _ (Finset.mem_insert_self _ _)
      |>.trans (ht j))
  obtain ⟨j, S, hs', hsj, hcov⟩ := hc d hd f hb hh
  let E := (A j : Set OmegaOne) ∪ ⋃ k ∈ S, (F (i k) : Set OmegaOne)
  have he : E.Finite :=
    (A j).finite_toSet.union (hs'.biUnion fun k _ ↦ (F (i k)).finite_toSet)
  obtain ⟨x, hx, hg⟩ := match_finite (p (i j)) E he
  obtain ⟨k, hk, hk'⟩ := hcov x
    ((hf j x).mpr ⟨hx, fun v hv ↦ hg v (Or.inl hv)⟩)
  apply hs _ _ (hi (hsj hk))
  intro v hv
  exact (((hf k x).mp hk').2 _ (Finset.mem_insert_of_mem hv)).symm.trans
    (hg v (Or.inr (mem_iUnion₂.mpr ⟨k, hk, hv⟩)))

/-- The finite cover and survival conditions refute separability for
perfectly normal compact Hausdorff spaces. -/
theorem LabelsIn.not_forall_separable (h : LabelsIn ambient) :
    ¬∀ (Y : Type) [TopologicalSpace Y], CompactSpace Y → T2Space Y →
      PerfectlyNormalSpace Y → SeparableSpace Y := by
  obtain ⟨X, B, H, ha, hc⟩ := h.subcover
  have : HereditarilyLindelofSpace (cube X H) := ha.hl hc
  have : PerfectlyNormalSpace (cube X H) :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  obtain ⟨C, hC, hn⟩ := exists_isClosed_not_separableSpace ha.not_hs
  exact fun hL ↦ hn (hL C (isCompact_iff_compactSpace.mp hC.isCompact) inferInstance
    inferInstance)

end TopologyByExample.Forcing.LabelCovers
