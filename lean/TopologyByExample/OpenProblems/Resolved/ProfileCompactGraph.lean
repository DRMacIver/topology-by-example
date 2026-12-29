/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.Consolidated.GeneralLayer030
import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2Part02
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Continuous compact images of countably compact groups

For a continuous function into a compact Hausdorff space, the closure of its
graph in the product of the compact completion with the range is again a
graph. We prove this by choosing two sequences above a decreasing sequence
of neighbourhoods in the completion, then translating by the difference of
the cluster points. The dyadicity of compact groups therefore passes to
these images.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactGraph


open TopologyByExample.OpenProblems.Solutions

variable {G K X : Type} [Group G] [Group K] [TopologicalSpace K] [TopologicalSpace X]

private theorem clusterClosed {A : Set X} {x : X} {u : ℕ → X} (hx : MapClusterPt x atTop u)
    (hc : IsClosed A) (hA : ∀ᶠ n in atTop, u n ∈ A) : x ∈ A := by
  by_contra h
  exact hx.frequently (p := fun t ↦ t ∉ A) (hc.isOpen_compl.mem_nhds h)
    (hA.mono fun _ hn ↦ not_not.mpr hn)

private theorem chooseAbove {i : G →* K} {f : G → X} {t : K} {x : X} (U : Set X)
    (hU : U ∈ 𝓝 x) (h : (t, x) ∈ closure (range (fun a ↦ (i a, f a)))) {C : Set K}
    (hC : C ∈ 𝓝 t) : ∃ a, i a ∈ C ∧ f a ∈ U := by
  obtain ⟨_, ha, a, rfl⟩ := mem_closure_iff_nhds.mp h (C ×ˢ U)
    (mem_nhds_prod_iff.mpr ⟨C, hC, U, hU, Subset.rfl⟩)
  exact ⟨a, ha⟩

variable [TopologicalSpace G] [IsTopologicalGroup G] [IsTopologicalGroup K]
  [CompactSpace K] [T2Space K]

private theorem control (i : G →* K) (hi : IsEmbedding i) (f : G → X) (hf : Continuous f)
    {U : Set X} (hU : IsOpen U) {a : G} (ha : f a ∈ U) (t : K) :
    ∃ C ∈ 𝓝 t, IsClosed C ∧ ∀ x y : G, i x ∈ C → i y ∈ C → f (a * (x⁻¹ * y)) ∈ U := by
  have hm : Continuous fun x : G ↦ f (a * x) := by fun_prop
  have hh := hm.continuousAt (x := 1) |>.preimage_mem_nhds (hU.mem_nhds (by simpa using ha))
  rw [hi.isInducing.nhds_eq_comap] at hh
  obtain ⟨W, hW, h⟩ := mem_comap.mp hh
  rw [map_one] at hW
  have hd : Continuous fun p : K × K ↦ p.1⁻¹ * p.2 := by fun_prop
  have hp := hd.continuousAt (x := (t, t)) |>.preimage_mem_nhds (t := W) (by simpa using hW)
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hp
  obtain ⟨C, hC, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hA hB)
  refine ⟨C, hC, hc, fun x y hx hy ↦ h ?_⟩
  change i (x⁻¹ * y) ∈ W
  rw [map_mul, map_inv]
  exact hAB (show (i x, i y) ∈ A ×ˢ B from ⟨(hs hx).1, (hs hy).2⟩)

variable [CountablyCompactSpace G] [T2Space X] [CompactSpace X]

private theorem unique (i : G →* K) (hi : IsEmbedding i) (f : G → X) (hf : Continuous f)
    {t : K} {y z : X} (hy : (t, y) ∈ closure (range (fun a ↦ (i a, f a))))
    (hz : (t, z) ∈ closure (range (fun a ↦ (i a, f a)))) : y = z := by
  by_contra h
  obtain ⟨U, hyU, hU, V, hzV, hV, hd⟩ := exists_open_nhds_disjoint_closure h
  let P (p : G × G × Set K) := f p.1 ∈ U ∧ f p.2.1 ∈ V ∧ p.2.2 ∈ 𝓝 t ∧ IsClosed p.2.2 ∧
    ∀ a b : G, i a ∈ p.2.2 → i b ∈ p.2.2 → f (p.1 * (a⁻¹ * b)) ∈ U
  let r (p q : G × G × Set K) := i q.1 ∈ p.2.2 ∧ i q.2.1 ∈ p.2.2
  have hs : ∀ S : Finset (G × G × Set K), (∀ p ∈ S, P p) → ∃ q, P q ∧ ∀ p ∈ S, r p q := by
    intro S hS
    have hC : (⋂ p ∈ (S : Set (G × G × Set K)), p.2.2) ∈ 𝓝 t :=
      (biInter_mem S.finite_toSet).mpr fun p hp ↦ (hS p hp).2.2.1
    obtain ⟨a, ha, hfa⟩ := chooseAbove U (hU.mem_nhds hyU) hy hC
    obtain ⟨b, hb, hfb⟩ := chooseAbove V (hV.mem_nhds hzV) hz hC
    obtain ⟨C, hC', hc, hq⟩ := control i hi f hf hU hfa t
    exact ⟨(a, b, C), ⟨hfa, hfb, hC', hc, hq⟩, fun p hp ↦
      ⟨mem_iInter₂.mp ha p hp, mem_iInter₂.mp hb p hp⟩⟩
  obtain ⟨s, hp, hr⟩ := exists_seq_of_forall_finset_exists P r hs
  obtain ⟨a, _, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n ↦ (s n).1) (Eventually.of_forall fun _ ↦ trivial)
  obtain ⟨b, _, hb⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n ↦ (s n).2.1) (Eventually.of_forall fun _ ↦ trivial)
  have hmem (n : ℕ) : f ((s n).1 * (a⁻¹ * b)) ∈ U := by
    have hc := (hp n).2.2.2.1
    exact (hp n).2.2.2.2 a b
      (clusterClosed (ha.continuousAt_comp hi.continuous.continuousAt) hc
        ((eventually_gt_atTop n).mono fun m hm ↦ (hr n m hm).1))
      (clusterClosed (hb.continuousAt_comp hi.continuous.continuousAt) hc
        ((eventually_gt_atTop n).mono fun m hm ↦ (hr n m hm).2))
  have hcon : Continuous fun x ↦ f (x * (a⁻¹ * b)) := by fun_prop
  have h₁ : f (a * (a⁻¹ * b)) ∈ closure U :=
    clusterClosed (ha.continuousAt_comp (f := fun x ↦ f (x * (a⁻¹ * b))) hcon.continuousAt)
      isClosed_closure
      (Eventually.of_forall fun n ↦ subset_closure (hmem n))
  rw [mul_inv_cancel_left] at h₁
  exact disjoint_left.mp hd h₁ (clusterClosed (hb.continuousAt_comp hf.continuousAt)
    isClosed_closure (Eventually.of_forall fun n ↦ subset_closure (hp n).2.1))


/-- Continuous maps into compact Hausdorff spaces extend over the compact completion. -/
public theorem extend (i : G →* K) (hi : IsEmbedding i) (hd : DenseRange i)
    (f : G → X) (hf : Continuous f) : ∃ F : K → X, Continuous F ∧ ∀ a, F (i a) = f a := by
  let R := closure (range (fun a ↦ (i a, f a)))
  have : CompactSpace R := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let p : R → K := fun x ↦ x.val.1
  have hp : Continuous p := continuous_subtypeVal.fst
  have hpi : Injective p := by
    rintro ⟨⟨t, y⟩, hy⟩ ⟨⟨u, z⟩, hz⟩ e
    change t = u at e
    subst u
    exact Subtype.ext (Prod.ext rfl (unique i hi f hf hy hz))
  have hps : Surjective p := by
    have hc : IsClosed (range p) := isCompact_range hp |>.isClosed
    intro t
    exact closure_minimal (s := range i) (t := range p) (fun _ ⟨a, ha⟩ ↦
      ⟨⟨(i a, f a), subset_closure (mem_range_self a)⟩, ha⟩) hc (hd t)
  let e : R ≃ₜ K := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective p ⟨hpi, hps⟩) hp
  refine ⟨fun x ↦ (e.symm x).val.2, (continuous_subtypeVal.comp e.symm.continuous).snd, ?_⟩
  intro a
  let w : R := ⟨(i a, f a), subset_closure (mem_range_self a)⟩
  exact congrArg (fun q : R ↦ q.val.2) (e.symm_apply_apply w)

/-- Every compact Hausdorff continuous image of a countably compact Hausdorff group is dyadic. -/
public theorem dyadic [T2Space G] (f : G → X) (hf : Continuous f) (hs : Surjective f) :
    DyadicSpace X := by
  obtain ⟨K, _, _, _, _, _, i, hi, hd⟩ := TbeOp0898.exists_compact_completion G
  obtain ⟨F, hF, ha⟩ := extend i hi hd f hf
  obtain ⟨ι, g, hg, hgs⟩ := (TbeOp3236.proved K univ continuous_mul inferInstance
    isCompact_univ univ_nonempty isOpen_univ.isGδ).out.2.2.resolve_left
      (fun h ↦ h.false ⟨1, mem_univ _⟩)
  refine ⟨inferInstance, inferInstance, .inr ⟨ι, fun x ↦ F (g x).val,
    hF.comp (continuous_subtypeVal.comp hg), ?_⟩⟩
  intro y
  obtain ⟨a, rfl⟩ := hs y
  obtain ⟨x, hx⟩ := hgs ⟨i a, mem_univ _⟩
  exact ⟨x, (congrArg (fun y : (univ : Set K) ↦ F y.val) hx).trans (ha a)⟩

assert_standard_axioms extend
assert_standard_axioms dyadic

end TopologyByExample.OpenProblems.Resolved.CompactGraph
