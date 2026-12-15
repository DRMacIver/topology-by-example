/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Topology.DiscreteSubset
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.KCSquare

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
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.Clouds

open FrontierMined

private inductive Y (X : Type)
  | old (x : X)
  | point (x : X) (r : ℝ)

open Y

variable {X : Type} [TopologicalSpace X]

private instance : TopologicalSpace (Y X) where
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

private instance [T1Space X] : T1Space (Y X) where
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

private instance : SemiregularSpace (Y X) := by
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

private instance [SequentiallyDiscreteSpace X] : SequentiallyDiscreteSpace (Y X) where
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

private instance [SequentiallyDiscreteSpace X] : UniqueSequentialLimitsSpace (Y X) where
  eq_of_tendsto ha hb := by
    obtain ⟨_, h, k⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ha).and
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hb)).exists
    exact h.symm.trans k

private instance [AnticompactSpace X] : AnticompactSpace (Y X) where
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

private abbrev C := Y (CocountableTopology ℝ)
private abbrev D := Y DoubleUltrafilter.Space

private instance : SequentiallyDiscreteSpace (CocountableTopology ℝ) :=
  AnticompactSpace.sequentiallyDiscreteSpace

private instance : KCSquare C := kcSquare_of_t1Space_of_anticompactSpace
private instance : KCSpace C := kcSpace_of_kcSquare
private instance : DSpace C := dSpace_of_t1Space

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

/-- TBE-OP-8634. Semiregular, sequentially discrete, not coherent. -/
theorem op8634 : Curated100Frontier8634 :=
  ⟨D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9176. Semiregular, sequentially discrete, not KC. -/
theorem op9176 : Curated100Frontier9176 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9614. A $d$-space, semiregular, not sober. -/
theorem op9614 : Curated100Frontier9614 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9655. Semiregular, $T_1$, not sober. -/
theorem op9655 : Curated100Frontier9655 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-9700. Semiregular, sequentially discrete, not Hausdorff. -/
theorem op9700 : Curated100Frontier9700 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_t2⟩

/-- TBE-OP-9745. Semiregular, sequentially discrete, not KC square. -/
theorem op9745 : Curated100Frontier9745 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_square⟩

/-- TBE-OP-9985. Semiregular, sequentially discrete, not sober. -/
theorem op9985 : Curated100Frontier9985 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10029. KC, semiregular, not sober. -/
theorem op10029 : Curated100Frontier10029 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10114. Semiregular, unique sequential limits, not sober. -/
theorem op10114 : Curated100Frontier10114 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10227. KC square, semiregular, not sober. -/
theorem op10227 : Curated100Frontier10227 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10346. Semiregular, totally path disconnected, not sober. -/
theorem op10346 : Curated100Frontier10346 :=
  ⟨C, inferInstance, inferInstance, inferInstance, not_sober⟩

/-- TBE-OP-10530. Semiregular, unique sequential limits, not coherent. -/
theorem op10530 : Curated100Frontier10530 :=
  ⟨D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10885. Semiregular, not coherent, not admitting a nontrivial convergent sequence. -/
theorem op10885 : Curated100Frontier10885 :=
  ⟨D, inferInstance, inferInstance, incoherent,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

open Cardinal in
/-- TBE-OP-10868. A regular open set is determined by its trace on a dense subset. -/
theorem op10868 : ¬Curated100Frontier10868 := by
  rintro ⟨Z, _, h, _, hn⟩
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense Z
  let B := {U : Set Z | IsRegularOpen U}
  let trace (U : B) := (Subtype.val : D → Z) ⁻¹' U.val
  have he (U : B) : interior (closure (Subtype.val '' trace U)) = U.val := by
    have hp : IsRegularOpen U.val := U.property
    have hs : Subtype.val '' trace U = D ∩ U.val := by
      ext z
      exact ⟨by rintro ⟨d, hd, rfl⟩; exact ⟨d.property, hd⟩,
        fun hz ↦ ⟨⟨z, hz.1⟩, hz.2, rfl⟩⟩
    rw [hs, show closure (D ∩ U.val) = closure U.val from
      Subset.antisymm (closure_mono inter_subset_right)
        (closure_minimal (fun z hz ↦ hp.isOpen.closure_inter ⟨hdense z, hz⟩) isClosed_closure)]
    exact hp
  have hi : Function.Injective trace := by
    intro U V h
    exact Subtype.ext (by rw [← he U, ← he V, h])
  refine hn ⟨B, h.isTopologicalBasis, (mk_le_of_injective hi).trans ?_⟩
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hd)

end

end TopologyByExample.OpenProblems.Solutions.Clouds
