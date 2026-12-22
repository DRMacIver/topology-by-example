/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.KCSquare

/-!
# Semiregular extensions by isolated points

Give every point of a space its own uncountable set of isolated neighbours.
An open set must contain all but countably many of the neighbours of each
old point it contains. The old space embeds as a closed subspace.

Trim an open set by removing the neighbours of every old point outside
it. The result is regular open, since each excluded old point has
uncountably many isolated neighbours missing from the closure. This gives
a basis of regular open sets.

Countable subsets of the added points are closed and discrete. This
preserves sequential discreteness and anticompactness. We apply this to
the cocountable real line and the split ultrafilter space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
Extracted from `TopologyByExample.OpenProblems.Solutions.Clouds` by Gemini
(Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Clouds


/-- Semiregular cloud extension adjoining an uncountable discrete neighbourhood to `X`. -/
public inductive Y (X : Type)
  | old (x : X)
  | point (x : X) (r : ℝ)

open Y

variable {X : Type} [TopologicalSpace X]

public instance instTopologicalSpace : TopologicalSpace (Y X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ x, old x ∈ U → {r | point x r ∉ U}.Countable
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun x h ↦ ((hu.2 x h.1).union (hv.2 x h.2)).mono ?_⟩
    exact fun _ hn ↦ not_and_or.mp hn
  isOpen_sUnion A ha := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (ha U hu).1
    · rintro x ⟨U, hu, h⟩
      refine ((ha U hu).2 x h).mono ?_
      exact fun _ hn hx ↦ hn (mem_sUnion.mpr ⟨_, hu, hx⟩)

private theorem isolated {V : Set (Y X)} (h : ∀ x, old x ∉ V) : IsOpen V := by
  refine ⟨?_, fun x hx ↦ (h x hx).elim⟩
  rw [show old ⁻¹' V = ∅ from eq_empty_iff_forall_notMem.mpr h]
  exact isOpen_empty

private theorem closed_old : IsClosedEmbedding (old : X → Y X) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · exact continuous_def.mpr fun _ ho ↦ ho.1
  · exact fun _ _ h ↦ old.inj h
  · intro S hs
    apply isOpen_compl_iff.mp
    constructor
    · rw [preimage_compl, preimage_image_eq _ (show Function.Injective (@old X)
        from fun _ _ h ↦ old.inj h)]
      exact hs.isOpen_compl
    · intro x _
      simp

private theorem point_open (x : X) (r : ℝ) : IsOpen ({point x r} : Set (Y X)) :=
  isolated (by simp)

private theorem point_closed (x : X) (r : ℝ) : IsClosed ({point x r} : Set (Y X)) := by
  apply isOpen_compl_iff.mp
  constructor
  · simp [preimage]
  · intro y _
    exact (countable_singleton r).mono (by simp [subset_def])

public instance instT1Space [T1Space X] : T1Space (Y X) where
  t1 z := by
    cases z with
    | old x => rw [← image_singleton]; exact closed_old.isClosedMap _ isClosed_singleton
    | point x r => exact point_closed x r

private def proj : Y X → X
  | old x => x
  | point x _ => x

private theorem cont_proj : Continuous (proj : Y X → X) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu, fun x h ↦ ?_⟩
  change x ∈ U at h
  simp [proj, h]

public instance instSemiregularSpace : SemiregularSpace (Y X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  intro z U hz hu
  cases z with
  | point x r =>
    refine ⟨_, ?_, mem_singleton (point x r), singleton_subset_iff.mpr hz⟩
    exact isRegularOpen_iff.mpr
      (by rw [(point_closed x r).closure_eq, (point_open x r).interior_eq])
  | old x =>
    let V := U ∩ proj ⁻¹' (old ⁻¹' U)
    have hv : IsOpen V := hu.inter (hu.1.preimage cont_proj)
    refine ⟨V, ?_, ⟨hz, hz⟩, inter_subset_left⟩
    apply isRegularOpen_iff.mpr
    refine Subset.antisymm ?_ (hv.subset_interior_iff.mpr subset_closure)
    have hc (y : X) (r : ℝ) (h : point y r ∈ closure V) : point y r ∈ V := by
      obtain ⟨w, hw, hwv⟩ := mem_closure_iff.mp h _ (point_open y r) rfl
      exact (mem_singleton_iff.mp hw) ▸ hwv
    rintro (y | ⟨y, r⟩) h
    · have hcnt : {r | point y r ∉ interior (closure V)}.Countable :=
        (show IsOpen (interior (closure V)) from isOpen_interior).2 y h
      obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp
        (fun he ↦ not_countable_univ (he ▸ hcnt : (univ : Set ℝ).Countable))
      have hy := (hc y r (interior_subset (not_not.mp hr))).2
      exact ⟨hy, hy⟩
    · exact hc y r (interior_subset h)

private def label : Y X → ℝ
  | old _ => 0
  | point _ r => r

private theorem avoid {S : Set (Y X)} (hs : S.Countable) (h : ∀ x, old x ∉ S) :
    IsClosed S := by
  apply isOpen_compl_iff.mp
  constructor
  · convert isOpen_univ using 1
    exact eq_univ_of_forall h
  · intro x _
    refine (hs.image label).mono ?_
    exact fun r hr ↦ ⟨point x r, not_not.mp hr, rfl⟩

public instance instSequentiallyDiscreteSpace [SequentiallyDiscreteSpace X] :
    SequentiallyDiscreteSpace (Y X) where
  eventually_eq_of_tendsto u z h := by
    cases z with
    | point x r => exact h ((point_open x r).mem_nhds rfl)
    | old x =>
      let S := range u \ range old
      have hs : IsClosed S := avoid ((countable_range u).mono sdiff_subset)
        (fun y hy ↦ hy.2 (mem_range_self _))
      have hp : Tendsto (proj ∘ u) atTop (𝓝 x) := (cont_proj.tendsto _).comp h
      filter_upwards [h (hs.isOpen_compl.mem_nhds (show old x ∉ S from
        fun hy ↦ hy.2 (mem_range_self _))),
        SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hp] with n hn he
      obtain ⟨y, hy⟩ := by_contra (p := u n ∈ range old)
        fun h' ↦ hn ⟨mem_range_self n, h'⟩
      change proj (u n) = x at he
      rw [← hy] at he ⊢
      exact congrArg old he

public instance instUniqueSequentialLimitsSpace [SequentiallyDiscreteSpace X] :
    UniqueSequentialLimitsSpace (Y X) where
  eq_of_tendsto ha hb := by
    obtain ⟨_, h, k⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ha).and
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hb)).exists
    exact h.symm.trans k

public instance instAnticompactSpace [AnticompactSpace X] : AnticompactSpace (Y X) where
  finite_of_isCompact K hk := by
    have hbase := AnticompactSpace.finite_of_isCompact _ (hk.image cont_proj)
    have hfin : (K \ range old).Finite := by
      by_contra h
      obtain ⟨S, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite h
      have he (x : X) (hx : old x ∈ S) : False := (hs hx).2 (mem_range_self x)
      have hclosed := avoid hc he
      have hsub : S ⊆ K := hs.trans sdiff_subset
      refine hi ((hk.of_isClosed_subset hclosed hsub).finite ?_)
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rintro (x | ⟨x, r⟩) hx
      · exact (he _ hx).elim
      · exact ⟨_, point_open x r, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    refine (hfin.union (hbase.image old)).subset fun z hz ↦ ?_
    cases z with
    | old x => exact Or.inr ⟨x, ⟨_, hz, rfl⟩, rfl⟩
    | point x r => exact Or.inl ⟨hz, by simp⟩

/-- Cloud extension of the cocountable real line. -/
public abbrev C := Y (CocountableTopology ℝ)
/-- Cloud extension of the doubled ultrafilter space. -/
public abbrev D := Y DoubleUltrafilter.Space

private instance : SequentiallyDiscreteSpace (CocountableTopology ℝ) :=
  AnticompactSpace.sequentiallyDiscreteSpace

public instance instKCSquareC : KCSquare C := kcSquare_of_t1Space_of_anticompactSpace
public instance instKCSpaceC : KCSpace C := kcSpace_of_kcSquare
public instance instDSpaceC : DSpace C := dSpace_of_t1Space

private theorem not_sober : ¬SoberSpace C := by
  intro h
  exact DomainTheorySeedValues.cocountableReal_not_soberSpace
    { toQuasiSober := closed_old.quasiSober, toT0Space := inferInstance }

private instance : SequentiallyDiscreteSpace DoubleUltrafilter.Space :=
  DoubleUltrafilter.sequentiallyDiscreteSpace

private theorem incoherent : ¬CoherentSpace D := by
  intro h
  have hs (S : Set D) : IsSaturated S := by
    refine isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_
    have he : a = b := by simpa [SpecLE] using hab
    exact he ▸ ha
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun A B ha _ hb _ ↦ ?_⟩
  have hi := h.isCompact_inter _ _ (ha.image closed_old.continuous) (hs _)
    (hb.image closed_old.continuous) (hs _)
  rw [← image_inter closed_old.injective] at hi
  exact closed_old.isInducing.isCompact_iff.mpr hi

private theorem not_kc : ¬KCSpace D :=
  fun _ ↦ incoherent coherentSpace_of_kcSpace

private theorem not_square : ¬KCSquare D :=
  fun _ ↦ not_kc kcSpace_of_kcSquare

private theorem not_t2 : ¬T2Space D :=
  fun _ ↦ not_kc kcSpace_of_t2Space

public section

/-- `C` is anticompact. -/
theorem anticompactSpace_C : AnticompactSpace C := inferInstance

/-- `C` is not sober. -/
theorem not_soberSpace_C : ¬SoberSpace C := not_sober

/-- `D` is sequentially discrete. -/
theorem sequentiallyDiscreteSpace_D : SequentiallyDiscreteSpace D := inferInstance

/-- `D` is not coherent. -/
theorem not_coherentSpace_D : ¬CoherentSpace D := incoherent

/-- `D` is not Hausdorff. -/
theorem not_t2Space_D : ¬T2Space D := not_t2

end

end TopologyByExample.Clouds
