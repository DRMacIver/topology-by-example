/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Witness

/-!
# Sequentiality of finite-dimensional compactly generated R₀ spaces

Two inductions on simultaneous limits remove the uniqueness hypothesis.
The first extracts countable compact witnesses to nonclosedness. The
second assembles these sets into configurations of unbounded dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

open Cardinal hiding univ

universe u

variable {K X : Type u} [TopologicalSpace K] [TopologicalSpace X] {A P : Set X}
  [R0Space X] [CountablyTightSpace X]

namespace Simultaneous

private theorem accumulate [CompactSpace K] [T2Space K] {g : K → X} {z : K}
    (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (hg : Continuous g) (ha : IsSeqClosed A) (hP : P.Countable) (hn : ¬Witness A P)
    (hz : z ∈ closure (g ⁻¹' A)) (hza : g z ∉ A) (n : ℕ) :
    ∃ (F : Filter X) (B : Set X), F.NeBot ∧ B.Finite ∧ B ⊆ A ∧ Limits B n F ∧
      z ∈ closure ({y | ClusterPt (g y) F} ∩ g ⁻¹' A) := by
  induction n with
  | zero =>
    have : Nonempty X := ⟨g z⟩
    refine ⟨⊤, ∅, inferInstance, finite_empty, empty_subset _, Limits.zero _ _, ?_⟩
    refine closure_mono ?_ hz
    exact fun _ h ↦ ⟨ClusterPt.of_nhds_le le_top, h⟩
  | succ n ih =>
    obtain ⟨F, B, _, hfin, hb, hlim, hm⟩ := ih
    let Q := ⋃ x ∈ B, closure ({x} : Set X)
    have hq : IsClosed Q := hfin.isClosed_biUnion fun _ _ ↦ isClosed_closure
    have hzQ : g z ∉ Q := by
      intro h
      obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp h
      exact hza (ha (x := fun _ ↦ x) (fun _ ↦ hb hx)
        (tendsto_const_nhds.mono_right (specializes_iff_mem_closure.mpr h)))
    obtain ⟨N, hnz, hnc, hnq⟩ :=
      exists_mem_nhds_isClosed_subset ((hq.isOpen_compl.preimage hg).mem_nhds hzQ)
    let D := {y | ClusterPt (g y) F} ∩ N
    have hdc : IsClosed D := (isClosed_setOfPred_clusterPt.preimage hg).inter hnc
    have hzD : z ∈ closure (D ∩ g ⁻¹' A) := by
      refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
      obtain ⟨y, ⟨hy, hyn⟩, hcl, hya⟩ := mem_closure_iff_nhds.mp hm _ (inter_mem hu hnz)
      exact ⟨y, hy, ⟨hcl, hyn⟩, hya⟩
    obtain ⟨y, hy, hyz⟩ :=
      extract hd hp hc hg ha hP hdc (F := F) (fun _ h ↦ h.1) hzD hza hn
    let G := F ⊓ 𝓝 (g y)
    have hnew (x) (hx : x ∈ B) : g y ∉ closure {x} :=
      fun h ↦ hnq hy.1.2 (mem_iUnion₂.mpr ⟨x, hx, h⟩)
    refine ⟨G, insert (g y) B, ?_, hfin.insert _, insert_subset hy.2 hb, ?_,
      closure_mono ?_ hyz⟩
    · have hcl : ClusterPt (g y) F := hy.1.1
      unfold G
      rw [inf_comm]
      exact hcl.neBot
    · have hlow : Limits B n G := by
        obtain ⟨x, hx, hf, he⟩ := hlim
        exact ⟨x, hx, fun i ↦ inf_le_left.trans (hf i), he⟩
      exact hlow.add (subset_insert _ _) (mem_insert _ _) hnew inf_le_right
    · exact fun _ h ↦ ⟨h.2, h.1.2⟩

variable [CompactlyGeneratedSpace X] [hd : FiniteDimensionalSpace X]

theorem witness (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (ha : IsSeqClosed A) (hna : ¬IsClosed A) (hP : P.Countable) : Witness A P := by
  by_contra hn
  refine hna (CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦ ?_)
  by_contra hk
  obtain ⟨z, hz, hza⟩ := not_subset.mp (mt isClosed_of_closure_subset hk)
  obtain ⟨d, hdim⟩ := hd.out
  obtain ⟨_, _, hf, _, _, hlim, _⟩ :=
    accumulate (.inl hd) hp hc hg ha hP hn hz hza (d + 2)
  exact Limits.impossible hdim hf hlim

private theorem stack (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (ha : IsSeqClosed A) (hna : ¬IsClosed A) (n : ℕ) :
    ∃ C B : Set X, C ⊆ A ∧ IsCompact C ∧ C.Countable ∧ ¬closure C ⊆ A ∧
      B.Countable ∧ C ⊆ B ∧
      ∀ F : Filter X, OpenBase F → (F ⊓ 𝓟 C).NeBot →
        ∃ G ≤ F, G.NeBot ∧ Limits B n G := by
  induction n with
  | zero =>
    obtain ⟨C, hca, hck, hcc, hbad, _⟩ := witness hp hc ha hna countable_empty
    exact ⟨C, C, hca, hck, hcc, hbad, hcc, Subset.rfl,
      fun F _ hF ↦ ⟨F, le_rfl, hF.mono inf_le_left, Limits.zero _ _⟩⟩
  | succ n ih =>
    obtain ⟨C, B, hca, _, _, hbad, hbc, _, step⟩ := ih
    have hseq : IsSeqClosed (A ∩ closure C) := by
      intro x y hx hy
      exact ⟨ha (fun i ↦ (hx i).1) hy, isClosed_closure.isSeqClosed (fun i ↦ (hx i).2) hy⟩
    have hn : ¬IsClosed (A ∩ closure C) :=
      fun h ↦ hbad ((closure_minimal (subset_inter hca subset_closure) h).trans inter_subset_left)
    obtain ⟨D, hda, hdk, hdc, hdbad, hfresh⟩ := witness hp hc hseq hn hbc
    have hsub : D ⊆ closure C := hda.trans inter_subset_right
    refine ⟨D, B ∪ D, hda.trans inter_subset_left, hdk, hdc,
      fun h ↦ hdbad (subset_inter h (closure_minimal hsub isClosed_closure)),
      hbc.union hdc, subset_union_right, fun F hF hne ↦ ?_⟩
    obtain ⟨x, hx, hm⟩ := hF.backwards hdk hsub hne
    obtain ⟨G, hg, hgn, hgl⟩ := step _ (hF.inf_nhds x) hm
    exact ⟨G, hg.trans inf_le_left, hgn,
      hgl.add subset_union_left (Or.inr hx) (hfresh _ hx) (hg.trans inf_le_right)⟩

theorem no_stack (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (ha : IsSeqClosed A) (hna : ¬IsClosed A) : False := by
  obtain ⟨d, hdim⟩ := hd.out
  obtain ⟨C, _, _, _, _, hbad, _, _, step⟩ := stack hp hc ha hna (d + 2)
  have hne : C.Nonempty := by
    by_contra! h
    exact hbad (by simp [h])
  have hb : OpenBase (⊤ : Filter X) :=
    fun U hu ↦ ⟨univ, univ_mem, (mem_top.mp hu).symm.subset, isOpen_univ⟩
  have hnf : ((⊤ : Filter X) ⊓ 𝓟 C).NeBot := by
    rw [top_inf_eq]
    exact principal_neBot_iff.mpr hne
  obtain ⟨F, _, hf, hlim⟩ := step _ hb hnf
  exact Limits.impossible hdim hf hlim

end Simultaneous

/-- Finite-dimensional R₀ spaces of countable tightness generated by
compact Hausdorff spaces are sequential under PFA with continuum ℵ₂. -/
theorem sequential_finite_r0 [CompactlyGeneratedSpace X] [FiniteDimensionalSpace X]
    (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : SequentialSpace X := by
  refine ⟨fun A ha ↦ ?_⟩
  by_contra hn
  exact Simultaneous.no_stack hp hc ha hn

end TopologyByExample.OrdinalCopies
