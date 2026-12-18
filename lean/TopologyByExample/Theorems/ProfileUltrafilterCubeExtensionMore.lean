/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProfileUltrafilterCubeExtensionSigma
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Compactness and regular open sets in the ultrafilter extension of a Cantor cube

The set of added points is closed, discrete and uncountable, so the space is neither
Lindelöf nor limit point compact and has uncountable extent. The cube is compact and dense, so
every continuous real function is bounded and every open cover has a countable subfamily with
dense union. Finally, every regular open set containing an added point contains the whole
face of that point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterCubeExtension

open UniformUltrafilterOmegaOne Space

theorem hub_injective : Function.Injective hub := fun _ _ h ↦ hub.inj h

theorem not_countable_label : ¬ (univ : Set Label).Countable := fun h ↦
  notMem_ultra_of_countable h Filter.univ_mem

/-- The open set consisting of one added point and the cube minus its face. -/
def patch (p : Label) : Set Space := insert (hub p) (base '' (univ \ face p))

theorem isOpen_patch' (p : Label) : IsOpen (patch p) :=
  isOpen_patch p isOpen_univ (subset_univ _)

theorem hub_mem_patch_iff {p q : Label} : hub q ∈ patch p ↔ q = p := by
  constructor
  · rintro (h | ⟨y, -, h⟩)
    · exact hub_injective h
    · cases h
  · rintro rfl
    exact mem_insert _ _

theorem isOpen_range_base : IsOpen (range base : Set Space) := by
  simpa [image_univ] using isOpen_image_base (isOpen_univ : IsOpen (univ : Set Cube))

theorem dense_range_base : Dense (range base : Set Space) := by
  rintro (x | p)
  · exact subset_closure ⟨x, rfl⟩
  · rw [mem_closure_iff]
    intro V hv hp
    obtain ⟨y, hy, -⟩ := exists_near zero ∅ p (by simp) hv hp
    exact ⟨base y, hy, y, rfl⟩

/-- Every point has a neighbourhood containing no added point other than itself. -/
theorem exists_nhds_hub (x : Space) :
    ∃ N ∈ 𝓝 x, ∀ p, hub p ∈ N → hub p = x := by
  cases x with
  | base x =>
    refine ⟨range base, isOpen_range_base.mem_nhds ⟨x, rfl⟩, ?_⟩
    rintro p ⟨y, hy⟩
    cases hy
  | hub q =>
    refine ⟨patch q, (isOpen_patch' q).mem_nhds (mem_insert _ _), fun p hp ↦ ?_⟩
    exact congrArg hub (hub_mem_patch_iff.mp hp)

theorem no_accPt (s : Set Space) (hs : s ⊆ range hub) (x : Space) : ¬ AccPt x (𝓟 s) := by
  intro h
  obtain ⟨N, hN, hx⟩ := exists_nhds_hub x
  obtain ⟨y, ⟨hyN, hys⟩, hyx⟩ := accPt_iff_nhds.mp h N hN
  obtain ⟨p, rfl⟩ := hs hys
  exact hyx (hx p hyN)

/-- The added points form an infinite set without accumulation points. -/
theorem not_limitPointCompact : ¬ ∀ s : Set Space, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have := infinite_label
  obtain ⟨x, hx⟩ := h (range hub) (infinite_range_of_injective hub_injective)
  exact no_accPt _ Subset.rfl x hx

/-- The added points form an uncountable set without accumulation points. -/
theorem not_countableExtent : ¬ ∀ s : Set Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hc : ¬ (range hub).Countable := fun hc ↦ not_countable_label (by
    simpa [preimage_range] using hc.preimage hub_injective)
  obtain ⟨x, hx⟩ := h (range hub) hc
  exact no_accPt _ Subset.rfl x hx

theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro h
  let U : Option Label → Set Space := fun o ↦ o.elim (range base) patch
  have hU : ∀ o, IsOpen (U o) := by
    intro o
    cases o with
    | none => exact isOpen_range_base
    | some p => exact isOpen_patch' p
  have hcov : (univ : Set Space) ⊆ ⋃ o, U o := by
    rintro (x | p) -
    · exact mem_iUnion.mpr ⟨none, x, rfl⟩
    · exact mem_iUnion.mpr ⟨some p, mem_insert _ _⟩
  obtain ⟨r, hr, hsub⟩ := (isLindelof_univ (X := Space)).elim_countable_subcover U hU hcov
  apply not_countable_label
  refine (hr.preimage_of_injOn (Option.some_injective Label).injOn).mono ?_
  intro p _
  obtain ⟨o, ho, hmem⟩ := mem_iUnion₂.mp (hsub (mem_univ (hub p)))
  cases o with
  | none => obtain ⟨y, hy⟩ := hmem; cases hy
  | some q =>
    have : p = q := hub_mem_patch_iff.mp hmem
    exact this ▸ ho

theorem weaklyLindelofSpace : WeaklyLindelofSpace Space := by
  refine ⟨fun U hU hcov ↦ ?_⟩
  have hc : IsCompact (range base : Set Space) := isCompact_range continuous_base
  obtain ⟨b, hbU, hbf, hsub⟩ := hc.elim_finite_subcover_image (b := U) (c := id) hU
    (fun x _ ↦ by
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃₀ U)
      exact mem_iUnion₂.mpr ⟨u, hu, hx⟩)
  exact ⟨b, hbU, hbf.countable, dense_range_base.mono (by rw [sUnion_eq_biUnion]; simpa using hsub)⟩

theorem pseudocompactSpace : PseudocompactSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  have hc : IsCompact (f '' range base) := (isCompact_range continuous_base).image f.continuous
  have hsub : range f ⊆ f '' range base := by
    rintro _ ⟨x, rfl⟩
    have h1 : f x ∈ closure (f '' range base) :=
      image_closure_subset_closure_image f.continuous
        ⟨x, by rw [dense_range_base.closure_eq]; trivial, rfl⟩
    rwa [hc.isClosed.closure_eq] at h1
  exact ⟨hc.bddAbove.mono hsub, hc.bddBelow.mono hsub⟩

/-- A sequence of distinct points of the cube converging to the constant vector. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  classical
  obtain ⟨⟨a, k⟩⟩ := label_nonempty
  let x : ℕ → Cube := fun n i ↦ decide (i = freeCoord ((a, n) : Label))
  have hx : Tendsto x atTop (𝓝 zero) := by
    refine tendsto_pi_nhds.mpr fun i ↦ ?_
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i.2.2] with n hn
    have : i ≠ freeCoord ((a, n) : Label) := fun e ↦ by
      have := congrArg (fun j : Coord ↦ j.2.2) e
      simp [freeCoord] at this
      omega
    simp [x, this, zero]
  refine ⟨⟨fun n ↦ base (x n), base zero, fun n m h ↦ ?_,
    (continuous_base.tendsto zero).comp hx⟩⟩
  have h1 := congrFun (base.inj h) (freeCoord ((a, n) : Label))
  by_contra hne
  have : freeCoord ((a, n) : Label) ≠ freeCoord ((a, m) : Label) := fun e ↦ hne (by
    have := congrArg (fun j : Coord ↦ j.2.2) e
    simpa [freeCoord] using this)
  simp [x, this] at h1

theorem not_sequentiallyDiscreteSpace : ¬ SequentiallyDiscreteSpace Space := by
  rintro ⟨h⟩
  obtain ⟨⟨u, x, hu, ht⟩⟩ := hasNontrivialConvergentSequence
  obtain ⟨N, hN⟩ := eventually_atTop.mp (h u x ht)
  have := hu ((hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm)
  omega

/-- A nonempty open subset of the cube is not contained in a face. -/
theorem exists_not_mem_face {O : Set Cube} (ho : IsOpen O) {w : Cube} (hw : w ∈ O) (p : Label) :
    ∃ y ∈ O, y ∉ face p := by
  classical
  obtain ⟨F, hF⟩ := exists_finset_of_isOpen ho hw
  have hu : (Prod.snd '' (↑F : Set Coord))ᶜ ∈ ultra :=
    ultra.compl_mem_iff_notMem.mpr (notMem_ultra_of_countable (F.finite_toSet.image _).countable)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hu
  let j : Coord := (⟨{p}, notMem_ultra_of_countable (countable_singleton p)⟩, q)
  have hjF : j ∉ F := fun h ↦ hq ⟨j, h, rfl⟩
  refine ⟨Function.update w j (!vertex p j), hF _ fun i hi ↦ Function.update_of_ne
    (show i ≠ j from fun e ↦ hjF (e ▸ hi)) _ _, fun h ↦ ?_⟩
  have := h j (mem_singleton p)
  simp at this

/-- A regular open set containing an added point contains every point of its face. -/
theorem base_mem_of_isRegularOpen {U : Set Space} (hU : interior (closure U) = U) {p : Label}
    (hp : hub p ∈ U) {z : Cube} (hz : z ∈ face p) : base z ∈ U := by
  have ho : IsOpen U := hU ▸ isOpen_interior
  let V : Set Cube := face p ∪ base ⁻¹' U
  have hV : IsOpen V := ho.2 p hp
  have hsub : base '' V ⊆ closure U := by
    rintro _ ⟨w, hw, rfl⟩
    rw [mem_closure_iff]
    intro O hO hwO
    obtain ⟨y, ⟨hyV, hyO⟩, hyf⟩ := exists_not_mem_face (hV.inter hO.1) ⟨hw, hwO⟩ p
    exact ⟨base y, hyO, hyV.resolve_left hyf⟩
  have : base z ∈ interior (closure U) :=
    interior_maximal hsub (isOpen_image_base hV) ⟨z, Or.inl hz, rfl⟩
  rwa [hU] at this

theorem not_semiHausdorffSpace : ¬ SemiHausdorffSpace Space := by
  rintro ⟨h⟩
  obtain ⟨p⟩ := label_nonempty
  have hm : vertex p ∈ face p := fun _ _ ↦ rfl
  obtain ⟨U, hU, hp, hz⟩ := h (show hub p ≠ base (vertex p) by simp)
  exact hz (base_mem_of_isRegularOpen (isRegularOpen_iff.mp hU) hp hm)

theorem not_semiregularSpace : ¬ SemiregularSpace Space := by
  rintro ⟨h⟩
  obtain ⟨p⟩ := label_nonempty
  have hm : vertex p ∈ face p := fun _ _ ↦ rfl
  obtain ⟨v, hv, hpv, hvN⟩ := h.exists_subset_of_mem_open (mem_insert (hub p) _)
    (isOpen_patch' p)
  have := hvN (base_mem_of_isRegularOpen hv hpv hm)
  rcases this with h1 | ⟨y, hy, h2⟩
  · cases h1
  · exact hy.2 (base_injective h2 ▸ hm)

end TopologyByExample.UltrafilterCubeExtension
