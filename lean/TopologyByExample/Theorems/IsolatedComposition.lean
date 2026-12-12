/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenComposition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.RealExtensions

/-!
# Failure of compact-open composition with dense isolated points

At a point without a compact neighbourhood, a convergent sequence of isolated points
supplies a compact test set. A transposition close to the identity can send one of its
points outside all compact sets currently controlled. A second transposition fixes those
sets and sends the moved point outside the target open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X]

private theorem move_isolated {a b : X} (ha : IsOpen ({a} : Set X))
    (hb : IsOpen ({b} : Set X)) :
    ∃ h : X ≃ₜ X, h a = b ∧ ∀ y, y ≠ a → y ≠ b → h y = y := by
  classical
  have hc : Continuous (Equiv.swap a b : X → X) := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases hy : y ∈ ({a, b} : Set X)
    · have ho : IsOpen ({y} : Set X) := by
        rcases hy with rfl | hy
        · exact ha
        · exact (show y = b from hy).symm ▸ hb
      rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp ho, tendsto_pure_left]
      exact fun _ h ↦ mem_of_mem_nhds h
    · apply continuousAt_id.congr
      filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds
        (show y ∈ ({a, b}ᶜ : Set X) from hy)] with z hz
      exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))).symm
  exact ⟨⟨Equiv.swap a b, hc, by simpa [Equiv.symm_swap] using hc⟩,
    Equiv.swap_apply_left a b, fun _ h₁ h₂ ↦ Equiv.swap_apply_of_ne_of_ne h₁ h₂⟩

omit [T2Space X] in
private theorem noncompact_exterior [RegularSpace X] (x : X)
    (hx : ¬∃ K, IsCompact K ∧ K ∈ 𝓝 x) :
    ∃ C ∈ 𝓝 x, IsClosed C ∧ ∀ K : Set X, IsCompact K → ¬Cᶜ ⊆ K := by
  by_contra! h
  apply hx
  refine ⟨univ, isCompact_iff_ultrafilter_le_nhds'.mpr ?_, univ_mem⟩
  intro f _
  by_cases hf : (f : Filter X) ≤ 𝓝 x
  · exact ⟨x, trivial, hf⟩
  rw [Filter.le_def] at hf
  push Not at hf
  obtain ⟨S, hS, hn⟩ := hf
  obtain ⟨C, hC, hc, hsub⟩ := exists_mem_nhds_isClosed_subset hS
  obtain ⟨K, hK, hCK⟩ := h C hC hc
  have hm : K ∈ f := Filter.mem_of_superset
    (Ultrafilter.compl_mem_iff_notMem.mpr hn) ((compl_subset_compl.mpr hsub).trans hCK)
  obtain ⟨y, _, hy⟩ := hK.ultrafilter_le_nhds' f hm
  exact ⟨y, trivial, hy⟩

/-- A point without a compact neighbourhood that is approached by a sequence of isolated
points obstructs continuity of composition when isolated points are dense. -/
theorem not_compactOpenHomeoGroup_of_isolated_limit [RegularSpace X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) (x : X)
    (hx : ¬∃ K, IsCompact K ∧ K ∈ 𝓝 x)
    (hseq : ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ u : ℕ → X, (∀ n, u n ∈ U ∩ {y : X | IsOpen ({y} : Set X)}) ∧
        Tendsto u atTop (𝓝 x)) : ¬CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  obtain ⟨C, hC, hc, hCK⟩ := noncompact_exterior x hx
  have hxi := mem_interior_iff_mem_nhds.mpr hC
  obtain ⟨u, hu, ht⟩ := hseq _ isOpen_interior hxi
  let L := insert x (range u)
  have hL : IsCompact L := ht.isCompact_insert_range
  have hsub : L ⊆ interior C := insert_subset hxi (range_subset_iff.mpr fun n ↦ (hu n).1)
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f L (interior C)}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hL isOpen_interior).preimage continuous_induced_dom
  have hcomp := ho.preimage h.continuous_comp
  rw [isOpen_prod_iff] at hcomp
  obtain ⟨A, D, hA, hD, ha, hd', sub⟩ :=
    hcomp (Homeomorph.refl X) (Homeomorph.refl X) (show MapsTo id L (interior C) from hsub)
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (hA.inter hD)
  have hi : Homeomorph.refl X ∈ A ∩ D := ⟨ha, hd'⟩
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨n, hnV⟩ := (ht.eventually (hV.eventually_mem hxV)).exists
  have hb : (V \ K).Nonempty := Set.not_subset.mp fun hVK ↦
    hx ⟨K, hK, mem_of_superset (hV.mem_nhds hxV) hVK⟩
  obtain ⟨b, ⟨hbV, hbK⟩, hbo⟩ := hd.inter_open_nonempty _ (hV.sdiff hK.isClosed) hb
  obtain ⟨c, ⟨hcC, hcK⟩, hco⟩ := hd.inter_open_nonempty _
    (hc.isOpen_compl.sdiff hK.isClosed) (Set.not_subset.mp (hCK K hK))
  obtain ⟨f, hf, hfix⟩ := move_isolated (hu n).2 hbo
  obtain ⟨g, hg, gfix⟩ := move_isolated hbo hco
  have hfA : f ∈ A ∩ D := by
    rw [← he]
    apply test
    intro y hy
    by_cases heq : y = u n
    · exact .inr ⟨heq.symm ▸ hnV, by rwa [heq, hf]⟩
    · exact .inl (hfix y heq (fun h ↦ hbK (h ▸ hy)))
  have hgD : g ∈ A ∩ D := by
    rw [← he]
    exact test g fun y hy ↦ .inl (gfix y (fun h ↦ hbK (h ▸ hy)) (fun h ↦ hcK (h ▸ hy)))
  have hm : MapsTo (g ∘ f) L (interior C) := sub (show (f, g) ∈ A ×ˢ D from ⟨hfA.1, hgD.2⟩)
  have hmem : g (f (u n)) ∈ C := interior_subset (hm (mem_insert_of_mem _ (mem_range_self n)))
  rw [hf, hg] at hmem
  exact hcC hmem

/-- In a regular Hausdorff Fréchet–Urysohn space with dense isolated points, continuity of
the compact-open group operations forces every point to have a compact neighbourhood. -/
theorem not_compactOpenHomeoGroup_of_dense_isolated [RegularSpace X] [FrechetUrysohnSpace X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) (hn : ¬WeaklyLocallyCompactSpace X) :
    ¬CompactOpenHomeoGroup X := by
  intro h
  have hn' : ¬∀ x : X, ∃ K, IsCompact K ∧ K ∈ 𝓝 x := fun he ↦ hn ⟨he⟩
  obtain ⟨x, hx⟩ := not_forall.mp hn'
  apply not_compactOpenHomeoGroup_of_isolated_limit hd x hx _ h
  exact fun _ hU hu ↦ mem_closure_iff_seq_limit.mp (hd.open_subset_closure_inter hU hu)

omit [T2Space X] in
/-- In a regular scattered Fréchet–Urysohn space the compact-open group property
implies weak local compactness. -/
theorem weaklyLocallyCompactSpace_of_scattered_compactOpenHomeoGroup [ScatteredSpace X]
    [RegularSpace X] [FrechetUrysohnSpace X] [CompactOpenHomeoGroup X] :
    WeaklyLocallyCompactSpace X := by
  by_contra hn
  refine not_compactOpenHomeoGroup_of_dense_isolated ?_ hn inferInstance
  rw [dense_iff_inter_open]
  intro U hU ne
  obtain ⟨x, hx, W, hw, hs⟩ := ScatteredSpace.exists_isolated ne
  refine ⟨x, hx, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro y (rfl : y = x)
  exact mem_of_superset (inter_mem hw (hU.mem_nhds hx)) hs

/-- Composition is discontinuous on the Michael line's compact-open homeomorphism group. -/
theorem michaelLine_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup MichaelLine :=
  not_compactOpenHomeoGroup_of_dense_isolated
    (MichaelLine.dense_irrationals.mono fun _ hx ↦ MichaelLine.isOpen_singleton hx)
    MichaelLine.not_weaklyLocallyCompactSpace

/-- Composition is discontinuous for the discrete rational extension of the real line. -/
theorem discreteRationalExtension_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup DiscreteRationalExtension := by
  refine not_compactOpenHomeoGroup_of_dense_isolated ?_ (fun _ ↦
    DiscreteRationalExtension.not_sigmaCompactSpace inferInstance)
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  by_cases hq : DiscreteExtension.toReal x ∈ range ((↑) : ℚ → ℝ)
  · exact ⟨x, hx, DiscreteExtension.isOpen_singleton hq⟩
  have hn := hU.mem_nhds hx
  rw [DiscreteExtension.nhds_of_notMem hq, mem_comap] at hn
  obtain ⟨V, hv, hvu⟩ := hn
  obtain ⟨r, hr, hrV⟩ := Rat.denseRange_cast.inter_nhds_nonempty hv
  refine ⟨DiscreteExtension.toReal.symm r, hvu ?_, DiscreteExtension.isOpen_singleton ?_⟩
  · simpa using hrV
  · simpa using hr

end TopologyByExample.HomeoGroups
