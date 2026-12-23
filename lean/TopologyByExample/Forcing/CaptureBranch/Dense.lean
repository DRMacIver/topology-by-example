/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Graph

/-!
# A dense map onto the order of regions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

include B

/-- An entry denoting a subregion gives a refinement after strengthening
the prefix in the filter. -/
theorem push_refines (hg : IsGeneric I.prev.poset G) (hp : p ∈ (I.quotient I.prev hg).P)
    (he : e ∈ entries M.carrier true) (ht : val G (apply X e) ⊆ lastRegion M G X j p) :
    ∃ u ∈ G, I.poset.Le (push j u e) p := by
  obtain ⟨hp', hpg⟩ := (I.mem_quotient I.prev hg).mp hp
  by_cases hj : j ∈ dom p
  · rw [last_of_mem hj] at ht
    obtain ⟨v, hv, htv⟩ := B.exists_test hg he (hp'.entry hj) ht
    obtain ⟨u, hu, huv, hup⟩ := hg.directed hv hpg
    have hu' := I.prev.mem_iff.mp (hg.subset hu)
    obtain ⟨-, hv', he'⟩ := I.prev.le_iff.mp huv
    exact ⟨u, hu, (I.push_iff hu' he hp').mpr ⟨hup, fun _ ↦
      (I.laws j (ZFSet.mem_insert _ _)).mono hu' hv' he' he (hp'.entry hj) htv⟩⟩
  exact ⟨_, hpg, (I.push_iff (hp'.cut I.prev.mem) he hp').mpr
    ⟨.refl (hg.subset hpg), fun h ↦ (hj h).elim⟩⟩

/-- Two refinements are realized simultaneously by the same tagged entry. -/
theorem push_common (hg : IsGeneric I.prev.poset G) (hp : p ∈ (I.quotient I.prev hg).P)
    (hq : q ∈ (I.quotient I.prev hg).P) (he : e ∈ entries M.carrier true)
    (htp : val G (apply X e) ⊆ lastRegion M G X j p)
    (htq : val G (apply X e) ⊆ lastRegion M G X j q) :
    ∃ u ∈ G, I.poset.Le (push j u e) p ∧ I.poset.Le (push j u e) q := by
  obtain ⟨u, hu, hup⟩ := B.push_refines hg hp he htp
  obtain ⟨v, hv, hvq⟩ := B.push_refines hg hq he htq
  obtain ⟨w, hw, hwu, hwv⟩ := hg.directed hu hv
  exact ⟨w, hw, I.poset.le_trans (I.push_mono hwu he) hup,
    I.poset.le_trans (I.push_mono hwv he) hvq⟩

/-- Reading the last region defines a surjective map lifting common lower bounds. -/
theorem dense (hg : IsGeneric I.prev.poset G) :
    DenseMap (I.quotient I.prev hg) (B.system hg).poset (lastRegion M G X j) := by
  refine ⟨B.graph hg, fun _ hp ↦ B.region_mem hg ((I.mem_quotient I.prev hg).mp hp).1,
    ?_, fun _ _ ↦ B.mono hg, ?_⟩
  · intro T hT
    obtain ⟨e, he, ht⟩ := B.table.entry hg hT
    have h0 := I.prev.mem_iff.mp I.prev.poset.one_mem_P
    exact ⟨_, Plan.Link.push_mem (I := I) hg hg.one_mem he, (last_push h0 I.last_mem he).trans ht⟩
  intro p q T hp hq htp htq
  obtain ⟨e, he, hte⟩ := B.table.entry hg htp.mem_left
  obtain ⟨u, hu, hup, huq⟩ := B.push_common hg hp hq he
    (hte.symm ▸ ((le_order (B.levels hg)).mp htp).2.2)
    (hte.symm ▸ ((le_order (B.levels hg)).mp htq).2.2)
  have hur := Plan.Link.push_mem (I := I) hg hu he
  exact ⟨_, (I.quotient_le I.prev hg).mpr ⟨hur, hp, hup⟩,
    (I.quotient_le I.prev hg).mpr ⟨hur, hq, huq⟩,
    (last_push (I.prev.mem_iff.mp (hg.subset hu)) I.last_mem he).trans hte⟩

end Link


end TopologyByExample.Forcing.CaptureBranch
