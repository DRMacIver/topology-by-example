/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Cluster points in the Katětov extension of a crowded space

A locally finite subset of a crowded T₁ space is closed and nowhere dense.
Its complement belongs to every added point of the Katětov extension.
In particular a sequence of original points with no cluster point cannot
acquire one in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X] [T1Space X]

private theorem closed_of_locally_finite (hi : ¬ HasIsolatedPoint X) {S : Set X}
    (h : ∀ x, ∃ V ∈ 𝓝 x, (V ∩ S).Finite) : IsClosed (base '' S) := by
  have : PerfectSpace X := not_not.mp fun hn ↦ hi (hasIsolatedPoint_iff_not_perfectSpace.mpr hn)
  have ho : IsOpen Sᶜ := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨V, hv, hf⟩ := h x
    have hn : x ∈ (V ∩ S)ᶜ := fun he ↦ hx he.2
    exact mem_of_superset (inter_mem hv (hf.isClosed.isOpen_compl.mem_nhds hn))
      fun y hy hm ↦ hy.2 ⟨hy.1, hm⟩
  have hd : Dense Sᶜ := by
    intro x
    obtain ⟨V, hv, hf⟩ := h x
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨y, hy, hn⟩ := (infinite_of_mem_nhds x (inter_mem hv hu)).exists_notMem_finite hf
    exact ⟨y, hy.2, fun he ↦ hn ⟨hy.1, he⟩⟩
  have he : base ⁻¹' (base '' S)ᶜ = Sᶜ := by rw [preimage_compl, embedding.injective.preimage_image]
  refine isOpen_compl_iff.mp ⟨he.symm ▸ ho, fun p _ ↦ ?_⟩
  rw [he]
  exact p.mem_iff.mpr ⟨ho, p.supported.choose_spec.1 _ ho hd⟩

private theorem reflect_cluster (hi : ¬ HasIsolatedPoint X) {u : ℕ → X}
    {z : KatetovExtension X} (hc : MapClusterPt z atTop (base ∘ u)) :
    ∃ x, MapClusterPt x atTop u := by
  by_contra hn
  have h (x : X) : ∃ V ∈ 𝓝 x, (V ∩ range u).Finite := by
    by_contra! hbad
    refine hn ⟨x, mapClusterPt_iff_frequently.mpr fun V hv ↦ ?_⟩
    apply Nat.frequently_atTop_iff_infinite.mpr
    intro hf
    apply hbad _ hv
    refine (hf.image u).subset ?_
    rintro _ ⟨hm, n, rfl⟩
    exact ⟨n, hm, rfl⟩
  obtain ⟨x, _, rfl⟩ := (closed_of_locally_finite hi h).mem_of_mapClusterPt hc
    (.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n))
  refine hn ⟨x, mapClusterPt_iff_frequently.mpr fun V hv ↦ ?_⟩
  have hm : base '' V ∈ 𝓝 (base x) := embedding.isOpenMap.image_mem_nhds hv
  exact (mapClusterPt_iff_frequently.mp hc _ hm).mono fun n he ↦
    embedding.injective.mem_set_image.mp he

/-- A dense set witnessing countable pracompactness restricts to one in the original space. -/
theorem reflect_countablyPracompact (hi : ¬ HasIsolatedPoint X)
    (h : CountablyPracompactSpace (KatetovExtension X)) : CountablyPracompactSpace X := by
  obtain ⟨D, hd, he⟩ := h
  refine ⟨base ⁻¹' D, dense_iff_inter_open.mpr ?_, fun u hu ↦ ?_⟩
  · intro U ho hn
    obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := hd.inter_open_nonempty _
      (embedding.isOpenMap _ ho) (hn.image base)
    exact ⟨x, hx, hm⟩
  obtain ⟨z, hz⟩ := he (base ∘ u) hu
  exact reflect_cluster hi hz

/-- The open copy of the original space admits clustering selections. -/
theorem reflect_selectivelyPseudocompact (hi : ¬ HasIsolatedPoint X)
    (h : SelectivelyPseudocompactSpace (KatetovExtension X)) :
    SelectivelyPseudocompactSpace X := by
  intro U ho hn
  obtain ⟨u, hu, z, hz⟩ := h (fun n ↦ base '' U n)
    (fun n ↦ embedding.isOpenMap _ (ho n)) (fun n ↦ (hn n).image _)
  choose v hv he using hu
  rw [show u = base ∘ v from (funext he).symm] at hz
  exact ⟨v, hv, reflect_cluster hi hz⟩

/-- Every sequence from the original space that converges stays there in the limit. -/
theorem range_seqClosed (hi : ¬ HasIsolatedPoint X) :
    IsSeqClosed (range (base : X → KatetovExtension X)) := by
  rintro u (x | p) hu ht
  · exact mem_range_self _
  choose v hv using hu
  rw [show u = base ∘ v from (funext hv).symm] at ht
  obtain ⟨x, hx⟩ := reflect_cluster hi ht.mapClusterPt
  obtain ⟨U, ho, hm, hn⟩ := p.free x
  have hw := (open_insert (p.exterior ho hn)).mem_nhds (mem_insert _ _)
  obtain ⟨n, hvn, hnv⟩ := ((mapClusterPt_iff_frequently.mp hx _ (ho.mem_nhds hm)).and_eventually
    (ht.eventually hw)).exists
  exact ((show v n ∉ closure U by simpa using hnv) (subset_closure hvn)).elim

/-- If the extension is sequential, its dense original copy is the whole extension. -/
theorem quasiHClosed_of_sequential (hi : ¬ HasIsolatedPoint X)
    [SequentialSpace (KatetovExtension X)] : QuasiHClosedSpace X := by
  have hs : Function.Surjective (base : X → KatetovExtension X) :=
    range_eq_univ.mp ((range_seqClosed hi).isClosed.dense_iff.mp dense)
  exact (QuasiHClosedSpace.invariant (embedding.toHomeomorphOfSurjective hs)).mpr quasiHClosed

/-- Finite selections from the tail unions of a locally finite open family are locally finite. -/
theorem feeblyCompact_of_fanTightness (hi : ¬ HasIsolatedPoint X)
    [h : FanTightness .fin (KatetovExtension X)] : FeeblyCompactSpace X := by
  intro U ho hn
  obtain ⟨z, hz⟩ := (FeeblyCompactSpace.of_quasiHClosed quasiHClosed) (fun n ↦ base '' U n)
    (fun n ↦ embedding.isOpenMap _ (ho n)) (fun n ↦ (hn n).image _)
  have old {x : X} (he : base x = z) : ∀ V ∈ 𝓝 x, ∃ᶠ n in atTop, (V ∩ U n).Nonempty := by
    subst z
    intro V hv
    refine (hz _ (embedding.isOpenMap.image_mem_nhds hv)).mono ?_
    rintro _ ⟨_, hy, y, hm, rfl⟩
    exact ⟨y, embedding.injective.mem_set_image.mp hy, hm⟩
  let T (n : ℕ) := ⋃ k ≥ n, base '' U k
  have hc (n : ℕ) : z ∈ closure (T n) := by
    refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
    obtain ⟨k, hk, y, hy, hm⟩ := frequently_atTop.mp (hz V hv) n
    exact ⟨y, hy, mem_iUnion₂.mpr ⟨k, hk, hm⟩⟩
  obtain ⟨B, hb, hf, hm⟩ := h.out z T hc
  let S := base ⁻¹' ⋃ n, B n
  have hs : ⋃ n, B n ⊆ base '' S := by
    intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    obtain ⟨_, _, x, _, rfl⟩ := mem_iUnion₂.mp (hb n hn)
    exact ⟨x, hy, rfl⟩
  by_contra! hbad
  have hl (x : X) : ∃ V ∈ 𝓝 x, (V ∩ S).Finite := by
    obtain ⟨V, hv, he⟩ := hbad x
    obtain ⟨N, hN⟩ := eventually_atTop.mp he
    refine ⟨V, hv, ((finite_Iio N).biUnion (t := fun n ↦ base ⁻¹' B n)
      fun n _ ↦ (show (B n).Finite from hf n).preimage embedding.injective.injOn).subset ?_⟩
    rintro y ⟨hy, hy'⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy'
    refine mem_iUnion₂.mpr ⟨n, ?_, hn⟩
    obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp (hb n hn)
    exact lt_of_not_ge fun hle ↦ not_nonempty_iff_eq_empty.mpr (hN k (hle.trans hk))
      ⟨y, hy, embedding.injective.mem_set_image.mp hm⟩
  obtain ⟨x, _, he⟩ := closure_minimal hs (closed_of_locally_finite hi hl) hm
  obtain ⟨V, hv, hV⟩ := hbad x
  obtain ⟨n, hn, hm⟩ := ((old he V hv).and_eventually hV).exists
  exact not_nonempty_iff_eq_empty.mpr hm hn

end TopologyByExample.KatetovExtension
