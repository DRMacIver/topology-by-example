/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Outer
public import TopologyByExample.Theorems.ScottGames.Convergence.Finite
public import TopologyByExample.Theorems.LeafBundle011

/-!
# Putting one minimal point below a compact set

Compactness, a basis of compact opens and coherence all pass to
the resulting space. Its W game at the new point detects countable
outer character when the old space is a Scott dcpo with a compact-open basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Convergence

open WAnchors WAnchors.Add

variable {X : Type} [TopologicalSpace X] {K : Set X}

/-- The one-point version of the adjoin construction. -/
abbrev Cone (K : Set X) := Add (fun _ : Unit ↦ K)

/-- The old copy. -/
abbrev incl (K : Set X) : X → Cone K := old

/-- The new point. -/
abbrev apex (K : Set X) : Cone K := atom ()

variable {S : Set (Cone K)}

theorem compact_of_old (h : IsCompact (incl K ⁻¹' S)) : IsCompact S := by
  have he : S = (incl K '' (incl K ⁻¹' S)) ∪ (S ∩ {apex K}) := by
    ext x
    cases x <;> simp [incl, apex]
  rw [he]
  exact (h.image continuous_old).union ((finite_singleton _).subset inter_subset_right).isCompact

theorem compact_cone [CompactSpace X] : CompactSpace (Cone K) :=
  ⟨compact_of_old (by rw [preimage_univ]; exact isCompact_univ)⟩

theorem compact_old (hk : IsCompact K) (hs : IsCompact S) (ht : IsSaturated S) :
    IsCompact (incl K ⁻¹' S) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro I U ho hu
  let P (D : Set (Cone K)) := ∃ t : Finset I, incl K ⁻¹' D ⊆ ⋃ i ∈ t, U i
  apply hs.induction_on (p := P)
  · exact ⟨∅, by simp⟩
  · rintro _ _ h ⟨t, ht⟩
    exact ⟨t, (preimage_mono h).trans ht⟩
  · rintro _ _ ⟨t, h⟩ ⟨r, g⟩
    use t ∪ r
    rintro y (hy | hy)
    · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (h hy)
      exact mem_iUnion₂.mpr ⟨_, Finset.mem_union_left _ hi, hm⟩
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (g hy)
    exact mem_iUnion₂.mpr ⟨_, Finset.mem_union_right _ hi, hm⟩
  rintro (y | ⟨⟩) hy
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hu (show y ∈ incl K ⁻¹' S from hy))
    refine ⟨incl K '' U i, mem_nhdsWithin_of_mem_nhds
      ((open_old (ho i)).mem_nhds (mem_image_of_mem _ hi)), {i}, ?_⟩
    intro z hz
    simpa [incl] using hz
  have hem : K ⊆ incl K ⁻¹' S := fun x hx ↦ isSaturated_iff_forall_specLE.mp ht _ hy _
    (atom_old.mpr ⟨x, hx, specLE_refl _⟩)
  obtain ⟨t, he⟩ := hk.elim_finite_subcover U ho (hem.trans hu)
  refine ⟨insert (apex K) (incl K '' ⋃ i ∈ t, U i), mem_nhdsWithin_of_mem_nhds
    ((open_one (i := ()) (isOpen_biUnion fun i _ ↦ ho i) he).mem_nhds
      (mem_insert _ _)), t, ?_⟩
  intro z hz
  simpa [apex, incl] using hz

theorem saturated_old (h : IsSaturated S) : IsSaturated (incl K ⁻¹' S) :=
  isSaturated_iff_forall_specLE.mpr fun _ ha _ he ↦
    isSaturated_iff_forall_specLE.mp h _ ha _ (old_old.mpr he)

theorem coherent_cone [CoherentSpace X] (hk : IsCompact K) : CoherentSpace (Cone K) where
  isCompact_inter S T hs hs' ht ht' := by
    apply compact_of_old
    rw [preimage_inter]
    exact CoherentSpace.isCompact_inter _ _ (compact_old hk hs hs') (saturated_old hs')
      (compact_old hk ht ht') (saturated_old ht')

theorem prespectral_cone [PrespectralSpace X] (hk : IsCompact K) :
    PrespectralSpace (Cone K) := by
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro (x | ⟨⟩) U hu ho
  · obtain ⟨V, hv, hv', hx, he⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
      (isCompact_singleton (x := x)) ho.1 (singleton_subset_iff.mpr hu)
    exact ⟨incl K '' V, ⟨open_old hv', hv.image continuous_old⟩,
      mem_image_of_mem _ (hx (mem_singleton _)), image_subset_iff.mpr he⟩
  obtain ⟨V, hv, hv', he, hs⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
    hk ho.1 (ho.2 _ hu)
  exact ⟨insert (apex K) (incl K '' V), ⟨open_one hv' he, (hv.image continuous_old).insert _⟩,
    mem_insert _ _, insert_subset hu (image_subset_iff.mpr hs)⟩

theorem outer_of_win [DSpace X] [ScottTopologySpace X] [PrespectralSpace X] (hk : IsCompact K)
    (hw : Batches.PointWin (apex K)) : (𝓝ˢ K).IsCountablyGenerated := by
  have := prespectral_cone hk
  obtain ⟨_, he⟩ := hw.trace
  have h : (𝓝 (apex K)).IsCountablyGenerated := by
    apply he.of_countable_approximation
    intro U ho hx
    obtain ⟨F, hf, ht, hs⟩ := approx_scott _ _ ho hx
    exact ⟨F, hf, ht.countable, hs⟩
  rw [Outer.comap_atom]
  exact inferInstanceAs (comap (incl K) (𝓝 (apex K))).IsCountablyGenerated

theorem outer_of_around [DSpace X] [ScottTopologySpace X] [PrespectralSpace X]
    (hk : IsCompact K) (hw : WinsAround K) : (𝓝ˢ K).IsCountablyGenerated := by
  apply outer_of_win hk
  obtain ⟨u, hu, he⟩ := win_atom (Q := fun _ : Unit ↦ K) (i := ()) hw
  exact ⟨u, fun n j ↦ (hu n j).1.mem_nhds (singleton_subset_iff.mp (hu n j).2),
    fun z hz ↦ tendsto_nhds.mpr fun V hv hd ↦ he z hz V hv (singleton_subset_iff.mpr hd)⟩

end TopologyByExample.ScottGame.Convergence
