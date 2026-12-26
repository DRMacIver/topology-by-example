/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Evaluate

/-!
# Simultaneous limits from ordinary sequential compactness

Every subsequence argument in a single tree extension gives an
infinite ground set of indices. The point-name construction makes
a single further subsequence work in all extensions at once.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open SmallCompact

/-- The ordinary sequential compactness requirement, conditional on
the choice of generic branch. -/
def Sequential : Prop :=
  ∀ G, ∀ hg : IsGeneric E.poset G,
    SequentialAt (M.extend _ hg).carrier ZFSet.omega E.X (E.basis G)

/-- The chart of point names has the branchwise subsequence property. -/
theorem compact (hs : E.Sequential) : E.chart.BranchCompact := by
  intro G hg f hf hF A ha
  have := (M.extend _ hg).model
  have hm : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨g, hv, hg', hu⟩ := Indices.pick ha
  obtain ⟨ha', hl⟩ := Indices.mem_pool.mp ha
  obtain ⟨p, hp, hP, he⟩ := E.evaluate hg hf hF hl.1 hv hg'
  obtain ⟨x, hx, r, hr, hR, hi, hc⟩ := hs G hg p hp hP
  obtain ⟨B, hb, hba, ht⟩ := Indices.reindex (Indices.mem_pool.mpr ⟨hm ha', hl⟩)
    (hm hv) hg' hu hr hR hi
  obtain ⟨y, hy, hxy⟩ := E.constant hx
  refine ⟨B, E.old hg hb, hba, y, hy, fun i hI hiy ↦ ?_⟩
  have hxi : x ∈ E.basic G i :=
    ZFSet.mem_sep.mpr ⟨hx, (E.member hg hy hx (hxy G hg) hI).mp hiy⟩
  obtain ⟨m, hm', hc'⟩ := hc _ (E.mem_basis hI) hxi
  obtain ⟨n, hn, hh⟩ := ht m hm'
  refine ⟨n, hn, fun k hk hnk ↦ ?_⟩
  obtain ⟨j, hj, hmj, rfl⟩ := hh k hk hnk
  have hri := apply_mem_codomain hR hj
  have hfi := hl.1 (apply_mem_codomain hg' hri)
  have hx' := apply_mem_codomain hP hri
  have hi' := hc' j hj hmj _ hri (graph hR hj) _ hx' (graph hP hri)
  exact ⟨_, apply_mem_codomain hF hfi, graph hF hfi,
    (E.member hg (apply_mem_codomain hF hfi) hx' (he _ hri) hI).mpr (ZFSet.mem_sep.mp hi').2⟩

/-- Dow–Tall simultaneous subsequence selection on level names. -/
theorem subsequence (hs : E.Sequential) (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc ZFSet.omega E.codes f) (ha : A ∈ Indices.pool M.carrier) :
    ∃ B ∈ Indices.pool M.carrier, B ⊆ A ∧ ∃ x ∈ E.codes, E.chart.Limit f B x :=
  E.chart.common (E.compact hs) E.paste hf hF ha

end Reading

end TopologyByExample.Forcing.LevelSelection
