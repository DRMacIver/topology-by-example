/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Choice
public import TopologyByExample.Forcing.Tracked.Higher.Preserve
public import TopologyByExample.Forcing.Tracked.Points
import TopologyByExample.Forcing.CompactPoints.Small
import TopologyByExample.Forcing.ProperIteration.Guarded

/-!
# The second forcing for a free sequence

When no free sequence is present, use the jointly prepared levels.
The point order preserves closure of the same completed space as in the
preparatory step. The clopen algebra condition therefore holds in the
extension. If the sequence already exists, the trivial order suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel TreePoset FarRelationRows CompactPoints CompactPoints.Cells
open ProperIteration RowHitting

variable {N : CTM.{u}} {A : Boundary.{u}} {T : Space.{u}} {R k I : ZFSet.{u}}

private theorem point (S : Prepared N.carrier R k I) (hJ : Joint N.carrier T R k I)
    (hR : R ⊆ ZFSet.prod (realsIn N.carrier) (realsIn N.carrier))
    (hT : T.Good N.carrier) (hc : T.Close N.carrier) (hk : A.Restores T N.carrier) :
    ∃ Q, GoodPoset N Q ∧ ∀ H (hH : IsGeneric Q H), A.Holds (N.extend Q hH).carrier ∧
      HasFreeSequenceOver N.carrier (N.extend Q hH).carrier R := by
  have ht := S.setting.totallyProper S.ch S.close S.noFree S.supplied
  refine ⟨S.setting.poset, ⟨S.setting.conds_subset_small S.ch hR,
    S.setting.isPicIn S.ch S.close S.noFree S.supplied, ht⟩, fun H hH ↦ ?_⟩
  have ho := proper_preserves_aleph1 _ _ ht.isProperIn hH
  exact ⟨hk.holds ht hH (Space.close_extend hT.toInternal hH ho fun _ hp _ hD _ hq hl ↦
    exists_settles S hT hc hJ hp hD hq hl), S.setting.hasFreeSequenceOver S.close S.pointed hH ho⟩

theorem exists_point (h : A.Holds N.carrier) (hR : R ⊆ ZFSet.prod (realsIn N.carrier)
    (realsIn N.carrier)) (hT : T.Good N.carrier) (hc : T.Close N.carrier)
    (hk : A.Restores T N.carrier) (he : NoFree N.carrier R →
      ∃ k I, Prepared N.carrier R k I ∧ Joint N.carrier T R k I) :
    ∃ Q, GoodPoset N Q ∧ ∀ H (hH : IsGeneric Q H), A.Holds (N.extend Q hH).carrier ∧
      HasFreeSequenceOver N.carrier (N.extend Q hH).carrier R := by
  by_cases hn : NoFree N.carrier R
  · obtain ⟨k, I, S, hJ⟩ := he hn
    exact point S hJ hR hT hc hk
  unfold NoFree at hn
  push Not at hn
  obtain ⟨a, ha, b, hb, hf⟩ := hn
  have hf : HasFreeSequenceOver N.carrier N.carrier R := ⟨a, ha, b, hb, hf⟩
  let Q := ForcingPoset.onePoint ∅ (empty_mem N.carrier)
  have h0 : ∀ q ∈ Q.P, q = ∅ := fun _ h ↦ ZFSet.mem_singleton.mp h
  refine ⟨Q, ⟨fun _ hq ↦ (h0 _ hq) ▸ PartitionForcing.small_empty,
    isPicIn_onePoint _, totallyProper_onePoint _⟩, fun _ hH ↦ ?_⟩
  exact ⟨holds_of_trivial h0 h hH,
    hf.mono subset_rfl (subset_genericExtension Q hH.one_mem) subset_rfl⟩

end TopologyByExample.Forcing.Tracked.Boundary
