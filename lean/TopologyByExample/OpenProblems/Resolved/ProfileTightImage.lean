/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileShifts
import TopologyByExample.OpenProblems.Resolved.ProfileAntipodes
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Compact images of countably compact groups of countable tightness

If the compact image contains a copy of the Cantor cube of weight ℵ₁,
a finite closed cover of the group separates lifts of complementary patterns
even modulo countable changes. By countable compactness the resulting pieces
of the cube are stable under sequential limits off countable sets. The antipodal
covering theorem applied to polynomial signs rules out such a finite cover.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactGraph


variable {G X : Type} [TopologicalSpace G] [CountablyCompactSpace G]
  [TopologicalSpace X] [T2Space X]

private def patterns (f : G → X) (e : Pattern → X) (C : Set G) : Set Pattern :=
  {p | ∃ x ∈ C, ∃ q, f x = e q ∧ {α | p α ≠ q α}.Countable}

omit [CountablyCompactSpace G] in
private theorem clusterMem {C : Set G} {u : ℕ → G} {x : G}
    (h : MapClusterPt x atTop u) (hc : IsClosed C) (hu : ∀ᶠ n in atTop, u n ∈ C) :
    x ∈ C := by
  by_contra hn
  exact h.frequently (p := fun t ↦ t ∉ C) (hc.isOpen_compl.mem_nhds hn)
    (hu.mono fun _ hx ↦ not_not.mpr hx)

private theorem stable_patterns {f : G → X} (hf : Continuous f)
    {e : Pattern → X} (he : IsEmbedding e) {C : Set G} (hC : IsClosed C) :
    Stable (patterns f e C) := by
  intro u p hu hp
  choose v hv q hq hc using hu
  obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    v (Eventually.of_forall fun _ ↦ trivial)
  have hxC := clusterMem hx hC (Eventually.of_forall hv)
  have hxR : x ∈ f ⁻¹' range e := clusterMem hx
    ((isCompact_range he.continuous).isClosed.preimage hf)
    (Eventually.of_forall fun n ↦ ⟨q n, (hq n).symm⟩)
  change f x ∈ range e at hxR
  obtain ⟨r, hr⟩ := hxR
  refine ⟨x, hxC, r, hr.symm, (hp.union (countable_iUnion hc)).mono ?_⟩
  intro α hα
  by_contra h
  have ht : ∀ᶠ n in atTop, u n α = p α := by
    by_contra hn
    exact h (.inl hn)
  let S := {t : Pattern | t α = p α}
  have hs : IsClosed S := isClosed_eq (continuous_apply α) continuous_const
  have hsub : x ∈ f ⁻¹' (e '' S) := by
    apply clusterMem hx ((hs.isCompact.image he.continuous).isClosed.preimage hf)
    filter_upwards [ht] with n hn
    have heq : u n α = q n α := by
      by_contra hne
      exact h (.inr (mem_iUnion.mpr ⟨n, hne⟩))
    exact ⟨q n, heq.symm.trans hn, (hq n).symm⟩
  change f x ∈ e '' S at hsub
  obtain ⟨t, ht, heq⟩ := hsub
  obtain rfl := he.injective (heq.trans hr.symm)
  exact hα (Eq.symm ht)


open ArhangelskiiTkachenkoGroups2

/-- TBE-OP-1513 holds for groups of countable tightness. -/
public theorem op1513 :
    CompactImageCountablyCompactCountablyTightGroupMetrizable := by
  intro G X _ _ _ f hG ht hcc hct hX hx hf hs
  by_contra hn
  have : DyadicSpace X := dyadic f hf hs
  obtain ⟨e, he⟩ := CompactHausdorff.dyadic_not_metrizable_contains_cantorCube_omegaOne hn
  obtain ⟨ι, C, s, hC, hd, hcov⟩ := pieces f hf e he
  have hproper (i : ι) (p : Pattern) (hp : p ∈ patterns f e (C i))
      (q : Pattern) (hq : q ∈ patterns f e (C i)) : ¬ {α | p α = q α}.Countable := by
    obtain ⟨x, hxi, u, hxp, hu⟩ := hp
    obtain ⟨y, hyi, v, hyq, hv⟩ := hq
    intro h
    apply hd i x hxi y hyi u v hxp hyq
    apply (h.union (hu.union hv)).mono
    intro α hα
    by_contra h'
    have hp' : p α = u α := by_contradiction fun hn ↦ h' (.inr (.inl hn))
    have hq' : q α = v α := by_contradiction fun hn ↦ h' (.inr (.inr hn))
    exact h' (.inl (hp'.trans (Eq.trans hα hq'.symm)))
  obtain ⟨p, hp⟩ := avoid (fun i ↦ patterns f e (C i))
    (fun i ↦ stable_patterns hf he (hC i)) hproper s
  obtain ⟨x, hx⟩ := hs (e p)
  obtain ⟨i, hi, hxi⟩ := hcov x
  exact hp (mem_iUnion₂.mpr ⟨i, hi, x, hxi, p, hx, by simp⟩)

/-- TBE-OP-1514 follows since sequential spaces have countable tightness. -/
public theorem op1514 : CompactImageCountablyCompactSequentialGroupMetrizable := by
  intro G X _ _ _ f hG ht hcc hseq
  exact op1513 G X f hG ht hcc CompactHausdorff.sequential_countablyTight

assert_standard_axioms op1513
assert_standard_axioms op1514

end TopologyByExample.OpenProblems.Resolved.CompactGraph
