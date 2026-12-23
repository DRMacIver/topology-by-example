/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidLineSpace
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.IsolatedLayers
public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.PointwiseCountableType
import all TopologyByExample.Theorems.CoverGames

/-!
# The line extension of a countable T₁ space

A countable `T₁` space `S` is placed in the first level of the set of points of
`CountableLineFamily`. A proper subset is closed if its trace on `S` is closed, it contains every
line that it meets in an infinite set, and each of its infinite subsets outside `S` meets some
line in an infinite set. Then `S` is a closed subspace, every set of points outside `S` is compact,
and proper closed sets are countable. All retracts are closed, and the second player wins the
strong Choquet game. Compactness and core-compactness of `S` pass to the extension, and failures of
local compactness, coherence and the games on compact sets are inherited from `S`.

For the cofinite-point extension of the coded cylinder space this gives a compact, core-compact,
`T₁` space with closed retracts which is strongly Choquet but not locally compact. The coded
cylinder space itself gives a σ-compact example that is not compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open Cardinal (mk_univ mk_set_le mk_iUnion_le_sum_mk sum_le_sum sum_const lift_id mul_lt_of_lt)
open scoped Cardinal

namespace TopologyByExample

open CountableLines
open RigidLineSpace (lines isLineFamily)

/-- The points of the line extension of `S`. -/
def LineExtension (_S : Type*) := Point

namespace LineExtension

variable {S : Type*}

/-- The lines of the family used for `RigidLineSpace`. -/
def IsLine (L : Set (LineExtension S)) : Prop := L ∈ (lines : Set (Set Point))

theorem IsLine.finite_inter {L M : Set (LineExtension S)} (hL : IsLine L) (hM : IsLine M)
    (h : L ≠ M) : (L ∩ M).Finite := isLineFamily.finite_inter L hL M hM h

theorem IsLine.finite_level {L : Set (LineExtension S)} (hL : IsLine L) (n : ℕ) :
    {x ∈ L | x.1 = n}.Finite := isLineFamily.finite_level L hL n

instance : Uncountable (LineExtension S) := inferInstanceAs (Uncountable Point)

instance : Nonempty (LineExtension S) := inferInstanceAs (Nonempty Point)

section Base

variable [Countable S]

/-- The inclusion of the countable space into the first level. -/
noncomputable def base (s : S) : LineExtension S :=
  (⟨0, ((exists_injective_nat S).choose s : ℕ)⟩ : Point)

theorem base_injective : Function.Injective (base (S := S)) := fun _ _ h ↦
  (exists_injective_nat S).choose_spec (sigma_mk_injective (β := Level) (i := 0) h)

/-- The points outside the original space. -/
noncomputable def outer (S : Type*) [Countable S] : Set (LineExtension S) :=
  (range (base (S := S)))ᶜ

theorem finite_line_inter {L : Set (LineExtension S)} (hL : IsLine L) :
    (L ∩ range (base (S := S))).Finite := by
  refine (hL.finite_level 0).subset ?_
  rintro _ ⟨h, s, rfl⟩
  exact ⟨h, rfl⟩

variable [TopologicalSpace S]

/-- The condition on proper closed sets. -/
structure Thin (C : Set (LineExtension S)) : Prop where
  /-- The trace on the original space is closed. -/
  isClosed : IsClosed (base ⁻¹' C)
  /-- A line that meets the set in an infinite set is contained in it. -/
  subset : ∀ L, IsLine L → (L ∩ C).Infinite → L ⊆ C
  /-- An infinite subset outside the original space meets some line in an infinite set. -/
  exists_line : ∀ T ⊆ C, T ⊆ outer S → T.Infinite → ∃ L, IsLine L ∧ (T ∩ L).Infinite

theorem Thin.union {C D : Set (LineExtension S)} (hC : Thin C) (hD : Thin D) : Thin (C ∪ D) where
  isClosed := hC.isClosed.union hD.isClosed
  subset L hL hi := by
    rw [inter_union_distrib_left, infinite_union] at hi
    exact hi.elim (fun h ↦ (hC.subset L hL h).trans subset_union_left)
      fun h ↦ (hD.subset L hL h).trans subset_union_right
  exists_line T hT ho hi := by
    rw [← inter_eq_left.mpr hT, inter_union_distrib_left, infinite_union] at hi
    rcases hi with h | h
    · obtain ⟨L, hL, hLi⟩ := hC.exists_line _ inter_subset_right (inter_subset_left.trans ho) h
      exact ⟨L, hL, hLi.mono (inter_subset_inter_left _ inter_subset_left)⟩
    · obtain ⟨L, hL, hLi⟩ := hD.exists_line _ inter_subset_right (inter_subset_left.trans ho) h
      exact ⟨L, hL, hLi.mono (inter_subset_inter_left _ inter_subset_left)⟩

theorem Thin.countable {C : Set (LineExtension S)} (hC : Thin C) : C.Countable := by
  have h (n : ℕ) : {x ∈ C ∩ outer S | x.1 = n}.Finite := by
    by_contra hi
    obtain ⟨L, hL, hLi⟩ := hC.exists_line {x ∈ C ∩ outer S | x.1 = n} (fun x hx ↦ hx.1.1)
      (fun x hx ↦ hx.1.2) hi
    exact hLi ((hL.finite_level n).subset fun x hx ↦ ⟨hx.2, hx.1.2⟩)
  refine ((countable_iUnion fun n ↦ (h n).countable).union
    (countable_range (base (S := S)))).mono fun x hx ↦ ?_
  by_cases hr : x ∈ range (base (S := S))
  · exact .inr hr
  · exact .inl (mem_iUnion.mpr ⟨x.1, ⟨hx, hr⟩, rfl⟩)

/-- A set whose trace is closed is thin if it has finitely many points outside the original
space. -/
theorem Thin.of_finite {C : Set (LineExtension S)} (hC : IsClosed (base ⁻¹' C))
    (h : (C ∩ outer S).Finite) : Thin C where
  isClosed := hC
  subset L hL hi := (hi (((finite_line_inter hL).union h).subset fun x hx ↦ by
    by_cases hr : x ∈ range (base (S := S))
    · exact .inl ⟨hx.1, hr⟩
    · exact .inr ⟨hx.2, hr⟩)).elim
  exists_line _ hT ho hi := (hi (h.subset (subset_inter hT ho))).elim

instance : TopologicalSpace (LineExtension S) :=
  .ofClosed {C | C = univ ∨ Thin C}
    (.inr (.of_finite (by simp) (by simp)))
    (fun A hA ↦ by
      by_cases h : ∀ C ∈ A, C = univ
      · exact .inl (sInter_eq_univ.mpr h)
      · push Not at h
        obtain ⟨C, hC, hne⟩ := h
        refine .inr ⟨?_, fun L hL hi ↦ subset_sInter fun D hD ↦ ?_, fun T hT ↦ ?_⟩
        · rw [preimage_sInter]
          refine isClosed_biInter fun D hD ↦ ?_
          rcases hA hD with rfl | hD'
          · exact isClosed_univ
          · exact hD'.isClosed
        · rcases hA hD with rfl | hD'
          · exact subset_univ _
          · exact hD'.subset L hL (hi.mono (inter_subset_inter_right _ (sInter_subset_of_mem hD)))
        · exact ((hA hC).resolve_left hne).exists_line T (hT.trans (sInter_subset_of_mem hC)))
    fun C hC D hD ↦ by
      rcases hC with rfl | hC
      · exact .inl (univ_union _)
      · rcases hD with rfl | hD
        · exact .inl (union_univ _)
        · exact .inr (hC.union hD)

theorem isClosed_iff {C : Set (LineExtension S)} : IsClosed C ↔ C = univ ∨ Thin C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ {C : Set (LineExtension S) | C = univ ∨ Thin C} ↔ _
  rw [compl_compl]
  rfl

theorem thin_of_isClosed {C : Set (LineExtension S)} (hC : IsClosed C) (h : C ≠ univ) : Thin C :=
  (isClosed_iff.mp hC).resolve_left h

/-- The complement of an open set containing a point is thin. -/
theorem thin_compl {U : Set (LineExtension S)} (hU : IsOpen U) {x : LineExtension S} (hx : x ∈ U) :
    Thin Uᶜ :=
  thin_of_isClosed hU.isClosed_compl fun hc ↦ (hc ▸ mem_univ x : x ∈ Uᶜ) hx

theorem countable_compl {U : Set (LineExtension S)} (hU : IsOpen U) (h : U.Nonempty) :
    Uᶜ.Countable := (thin_compl hU h.some_mem).countable

/-- The original space is a closed subspace. -/
theorem isClosedEmbedding : IsClosedEmbedding (base (S := S)) := by
  refine .of_continuous_injective_isClosedMap (continuous_iff_isClosed.mpr fun C hC ↦ ?_)
    base_injective fun C hC ↦ isClosed_iff.mpr (.inr (.of_finite ?_ ?_))
  · rcases isClosed_iff.mp hC with rfl | h
    · exact isClosed_univ
    · exact h.isClosed
  · rwa [preimage_image_eq _ base_injective]
  · convert finite_empty
    refine eq_empty_of_forall_notMem fun x hx ↦ hx.2 (image_subset_range _ _ hx.1)

instance noetherianSpace_outer : TopologicalSpace.NoetherianSpace (outer S) := by
  suffices h : WellFoundedLT (TopologicalSpace.Closeds (outer S)) from
    ((TopologicalSpace.noetherianSpace_tfae (outer S)).out 1 2).mpr h
  refine wellFounded_iff_isEmpty_descending_chain.mpr ⟨fun ⟨f, hf⟩ ↦ ?_⟩
  have ha : StrictAnti f := strictAnti_nat_of_succ_lt hf
  choose x hx hx' using fun n ↦ exists_of_ssubset (SetLike.coe_ssubset_coe.mpr (hf n))
  choose D hD hDf using fun n ↦ isClosed_induced_iff.mp (f n).isClosed
  have hmem (n : ℕ) (y : outer S) : y.val ∈ D n ↔ y ∈ (f n : Set (outer S)) := by
    rw [← hDf n, mem_preimage]
  have hxm {n m : ℕ} (h : n ≤ m) : x m ∈ (f n : Set (outer S)) := ha.antitone h (hx m)
  have hinj : Function.Injective x := by
    have key {n m : ℕ} (h : n < m) (he : x n = x m) : False :=
      hx' n (he ▸ hxm (Nat.succ_le_of_lt h))
    exact fun n m he ↦ (lt_trichotomy n m).elim (fun h ↦ (key h he).elim)
      fun h ↦ h.elim id fun h ↦ (key h he.symm).elim
  have hthin (n : ℕ) : Thin (D (n + 1)) := thin_of_isClosed (hD _) fun h ↦
    hx' n ((hmem _ _).mp (h ▸ mem_univ (x n).val))
  obtain ⟨L, hL, hi⟩ := (hthin 0).exists_line (range fun n ↦ (x (n + 1)).val)
    (range_subset_iff.mpr fun n ↦ (hmem _ _).mpr (hxm (Nat.le_add_left 1 n)))
    (range_subset_iff.mpr fun n ↦ (x (n + 1)).property)
    (infinite_range_of_injective fun n m h ↦ Nat.succ_injective (hinj (Subtype.ext h)))
  have hsub (n : ℕ) : L ⊆ D (n + 1) := by
    refine (hthin n).subset L hL
      ((hi.sdiff ((finite_lt_nat (n + 1)).image fun k ↦ (x k).val)).mono ?_)
    rintro _ ⟨⟨⟨k, rfl⟩, hkL⟩, hk⟩
    exact ⟨hkL, (hmem _ _).mpr (hxm (not_lt.mp fun h ↦ hk ⟨k + 1, h, rfl⟩))⟩
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hi.nonempty
  exact hx' (k + 1) ((hmem _ _).mp (hsub (k + 1) hk))

/-- Every set of points outside the original space is compact. -/
theorem isCompact_of_subset {K : Set (LineExtension S)} (hK : K ⊆ outer S) : IsCompact K := by
  have := (TopologicalSpace.NoetherianSpace.isCompact
    (Subtype.val ⁻¹' K : Set (outer S))).image continuous_subtypeVal
  rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hK] at this

/-- Compactness of a set depends only on its trace on the original space. -/
theorem isCompact_iff {K : Set (LineExtension S)} : IsCompact K ↔ IsCompact (base ⁻¹' K) := by
  refine ⟨isClosedEmbedding.isCompact_preimage, fun h ↦ ?_⟩
  have := (h.image isClosedEmbedding.continuous).union
    (isCompact_of_subset (S := S) (K := K ∩ outer S) inter_subset_right)
  rwa [image_preimage_eq_inter_range, outer, ← inter_union_distrib_left, union_compl_self,
    inter_univ] at this

theorem compactSpace_iff : CompactSpace (LineExtension S) ↔ CompactSpace S := by
  rw [← isCompact_univ_iff, isCompact_iff, preimage_univ, isCompact_univ_iff]

theorem sigmaCompactSpace : SigmaCompactSpace (LineExtension S) := by
  have h := isSigmaCompact_iUnion_of_isCompact
    (fun o : Option S ↦ o.elim (outer S) fun s ↦ {base s}) fun o ↦ ?_
  · refine isSigmaCompact_univ_iff.mp (eq_univ_of_forall (fun x ↦ ?_) ▸ h)
    by_cases hx : x ∈ range (base (S := S))
    · obtain ⟨s, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨some s, rfl⟩
    · exact mem_iUnion.mpr ⟨none, hx⟩
  · cases o
    · exact isCompact_of_subset Subset.rfl
    · exact isCompact_singleton

theorem not_locallyCompactSpace (h : ¬LocallyCompactSpace S) :
    ¬LocallyCompactSpace (LineExtension S) :=
  fun _ ↦ h isClosedEmbedding.locallyCompactSpace

instance coreCompactSpace [CoreCompactSpace S] : CoreCompactSpace (LineExtension S) := by
  refine ⟨fun U hU x hx ↦ ?_⟩
  have hO : IsOpen (base (S := S) ⁻¹' U) := hU.preimage isClosedEmbedding.continuous
  obtain ⟨O, hOo, hOx, hOU⟩ : ∃ O : Set S, IsOpen O ∧ (∀ s, base s = x → s ∈ O) ∧
      WayBelowOpen O (base ⁻¹' U) := by
    by_cases hr : x ∈ range (base (S := S))
    · obtain ⟨s, rfl⟩ := hr
      obtain ⟨O, hO', hs, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ hO s hx
      exact ⟨O, hO', fun t ht ↦ base_injective ht ▸ hs, hw⟩
    · exact ⟨∅, isOpen_empty, fun s hs ↦ (hr ⟨s, hs⟩).elim, empty_subset _,
        fun _ _ _ ↦ ⟨∅, empty_subset _, finite_empty, empty_subset _⟩⟩
  refine ⟨(Uᶜ ∪ base '' Oᶜ)ᶜ, ?_, ?_, ?_, fun 𝒰 h𝒰 hc ↦ ?_⟩
  · exact (hU.isClosed_compl.union
      (isClosedEmbedding.isClosedMap _ hOo.isClosed_compl)).isOpen_compl
  · rintro (h | ⟨s, hs, rfl⟩)
    · exact h hx
    · exact hs (hOx s rfl)
  · exact fun y hy ↦ by_contra fun h ↦ hy (.inl h)
  · obtain ⟨F, hF, hFf, hOF⟩ := hOU.2 (preimage base '' 𝒰)
      (forall_mem_image.mpr fun W hW ↦ (h𝒰 W hW).preimage isClosedEmbedding.continuous)
      (fun s hs ↦ by
        obtain ⟨W, hW, hsW⟩ := hc hs
        exact ⟨_, mem_image_of_mem _ hW, hsW⟩)
    obtain ⟨G, hG, hGf, rfl⟩ := exists_subset_image_finite_and.mp ⟨F, hF, hFf, rfl⟩
    obtain ⟨H, hH, hHf, hUH⟩ := (isCompact_of_subset (S := S) (K := U ∩ outer S)
      inter_subset_right).elim_finite_subcover_image (c := id) h𝒰
      (inter_subset_left.trans (hc.trans sUnion_eq_biUnion.subset))
    refine ⟨G ∪ H, union_subset hG hH, hGf.union hHf, fun y hy ↦ ?_⟩
    have hyU : y ∈ U := by_contra fun h ↦ hy (.inl h)
    by_cases hr : y ∈ range (base (S := S))
    · obtain ⟨s, rfl⟩ := hr
      obtain ⟨_, ⟨W, hW, rfl⟩, hs⟩ := hOF (show s ∈ O from
        by_contra fun h ↦ hy (.inr ⟨s, h, rfl⟩))
      exact ⟨W, .inl hW, hs⟩
    · obtain ⟨W, hW, hy⟩ := mem_iUnion₂.mp (hUH ⟨hyU, hr⟩)
      exact ⟨W, .inr hW, hy⟩

instance preirreducibleSpace : PreirreducibleSpace (LineExtension S) := by
  refine ⟨fun U V hU hV ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
  by_contra h
  refine not_countable_univ (((countable_compl hU ⟨x, hx⟩).union
    (countable_compl hV ⟨y, hy⟩)).mono fun z _ ↦ ?_)
  by_contra hz
  simp only [mem_union, mem_compl_iff, not_or, not_not] at hz
  exact h ⟨z, mem_univ z, hz⟩

theorem stronglyChoquetSpace : StronglyChoquetSpace (LineExtension S) := by
  refine StronglyChoquetSpace.tactic (fun _ _ _ _ ↦ True) ?_ ?_
  · intro _ x U hU
    exact ⟨U, hU, Subset.rfl, trivial⟩
  · intro x U hU _ _
    have hc (n : ℕ) : (U n)ᶜ.Countable := by
      obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp (hU n)
      exact (countable_compl hW ⟨_, hxW⟩).mono (compl_subset_compl.mpr hWU)
    by_contra! h
    refine not_countable_univ ((countable_iUnion hc).mono fun z _ ↦ ?_)
    obtain ⟨n, hn⟩ := h z
    exact mem_iUnion.mpr ⟨n, hn⟩

theorem omegaRothberger : CoverGames.Wins .omega .one .sequence (LineExtension S) := by
  obtain ⟨a⟩ : Nonempty (LineExtension S) := inferInstance
  exact omegaRothberger_of_countable_compl (finite_singleton a) fun U hU h ↦
    countable_compl hU ⟨a, h rfl⟩

/-- An injective sequence outside the original space converges to `a` if it runs through a line
containing `a`, or if it meets every line in a finite set. -/
theorem tendsto {u : ℕ → LineExtension S} (hu : Function.Injective u) (hr : range u ⊆ outer S)
    {a : LineExtension S} (h : ∀ L, IsLine L → (range u ∩ L).Infinite → a ∈ L)
    (h' : (∃ L, IsLine L ∧ range u ⊆ L) ∨ ∀ L, IsLine L → (range u ∩ L).Finite) :
    Tendsto u atTop (𝓝 a) := by
  rw [tendsto_nhds]
  intro U hU haU
  have hC := thin_compl hU haU
  have hfin : (range u ∩ Uᶜ).Finite := by
    by_contra hi
    rcases h' with ⟨L, hL, hs⟩ | hf
    · have hLi : (L ∩ Uᶜ).Infinite := Infinite.mono (inter_subset_inter_left _ hs) hi
      exact hC.subset L hL hLi (h L hL (by
        rw [inter_eq_left.mpr hs]
        exact infinite_range_of_injective hu)) haU
    · obtain ⟨L, hL, hLi⟩ := hC.exists_line _ inter_subset_right (inter_subset_left.trans hr) hi
      exact hLi ((hf L hL).subset (inter_subset_inter_left _ inter_subset_left))
  have := hu.tendsto_cofinite.eventually hfin.compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at this
  filter_upwards [this] with n hn
  by_contra hnU
  exact hn ⟨mem_range_self n, hnU⟩

omit [TopologicalSpace S] in
/-- An infinite trace on a line is infinite outside the original space. -/
theorem infinite_outer {L : Set (LineExtension S)} (hL : IsLine L) {A : Set (LineExtension S)}
    (h : (L ∩ A).Infinite) : (L ∩ A ∩ outer S).Infinite := by
  refine (h.sdiff (finite_line_inter hL)).mono ?_
  exact fun x hx ↦ ⟨hx.1, fun hr ↦ hx.2 ⟨hx.1.1, hr⟩⟩

theorem sequentialSpace [SequentialSpace S] : SequentialSpace (LineExtension S) := by
  refine ⟨fun A hA ↦ isClosed_iff.mpr (or_iff_not_imp_left.mpr fun hne ↦
    ⟨?_, fun L hL hi a ha ↦ ?_, fun T hT ho hi ↦ ?_⟩)⟩
  · refine IsSeqClosed.isClosed fun u s hu hs ↦ ?_
    exact hA (x := fun n ↦ base (u n)) hu ((isClosedEmbedding.continuous.tendsto s).comp hs)
  · let e := (infinite_outer hL hi).natEmbedding
    have hr : (range fun n ↦ (e n).val) ⊆ L :=
      range_subset_iff.mpr fun n ↦ (e n).property.1.1
    refine hA (x := fun n ↦ (e n).val) (fun n ↦ (e n).property.1.2)
      (tendsto (Subtype.val_injective.comp e.injective)
        (range_subset_iff.mpr fun n ↦ (e n).property.2) (fun M hM hMi ↦ ?_) (.inl ⟨L, hL, hr⟩))
    by_cases h : L = M
    · exact h ▸ ha
    · exact (hMi ((hL.finite_inter hM h).subset
        (inter_subset_inter_left _ hr))).elim
  · by_contra! hc
    let e := hi.natEmbedding
    have hr : (range fun n ↦ (e n).val) ⊆ T := range_subset_iff.mpr fun n ↦ (e n).property
    have hf (L) (hL : L ∈ lines) : ((range fun n ↦ (e n).val) ∩ L).Finite :=
      (hc L hL).subset (inter_subset_inter_left _ hr)
    refine hne (eq_univ_of_forall fun a ↦ hA (x := fun n ↦ (e n).val)
      (fun n ↦ hT (e n).property) (tendsto (Subtype.val_injective.comp e.injective)
        (hr.trans ho) (fun M hM hMi ↦ (hMi (hf M hM)).elim) (.inr hf)))

theorem isOpen_outer : IsOpen (outer S) := isClosedEmbedding.isClosed_range.isOpen_compl

omit [TopologicalSpace S] in
theorem outer_nonempty : (outer S).Nonempty := by
  by_contra h
  refine not_countable_univ (α := LineExtension S) ?_
  rw [not_nonempty_iff_eq_empty, outer, compl_empty_iff] at h
  exact h ▸ countable_range _

theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace (LineExtension S) := by
  intro h
  have := h.out _ (isCompact_of_subset (Subset.refl (outer S)))
  rw [isOpen_outer.interior_eq] at this
  exact outer_nonempty.ne_empty this

/-- The union of an open set of the original space and all other points. -/
noncomputable def lift (u : Set S) : Set (LineExtension S) := (base '' uᶜ)ᶜ

omit [TopologicalSpace S] in
theorem preimage_lift (u : Set S) : base ⁻¹' lift u = u := by
  rw [lift, preimage_compl, preimage_image_eq _ base_injective, compl_compl]

open CoverGames in
theorem legal_lift {U : Set (Set S)} (hU : Legal .compact U) : Legal .compact (lift '' U) := by
  refine ⟨hU.1.image _, ?_, ?_, fun K hK ↦ ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (isClosedEmbedding.isClosedMap _ (hU.2.1 u hu).isClosed_compl).isOpen_compl
  · rintro hk ⟨u, hu, he⟩
    refine hU.2.2.1 hk ?_
    rwa [← preimage_lift u, he, preimage_univ] at hu
  · obtain ⟨u, hu, hKu⟩ := hU.2.2.2 _ (show IsCompact _ from isCompact_iff.mp hK)
    refine ⟨lift u, mem_image_of_mem _ hu, ?_⟩
    rintro _ hx ⟨s, hs, rfl⟩
    exact hs (hKu hx)

open CoverGames in
/-- The games on compact sets on the original space can be played inside the extension. -/
theorem wins_compact {r : Size} {m : Memory} (h : Wins .compact r m (LineExtension S)) :
    Wins .compact r m S := by
  obtain ⟨F, hF, hw⟩ := h.out
  refine ⟨fun U n ↦ preimage base '' F (fun i ↦ lift '' U i) n, fun U V n hUV ↦ ?_, fun U hU ↦ ?_⟩
  · exact congrArg _ (hF _ _ n fun i hi ↦ congrArg _ (hUV i hi))
  · obtain ⟨hs, hc⟩ := hw _ fun n ↦ legal_lift (hU n)
    refine ⟨fun n ↦ ⟨?_, ?_⟩, fun K hK ↦ ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨u, hu, rfl⟩ := (hs n).1 hv
      exact (preimage_lift u).symm ▸ hu
    · have := (hs n).2
      cases r with
      | one =>
        obtain ⟨a, ha⟩ := this
        exact ⟨base ⁻¹' a, (congrArg _ ha).trans image_singleton⟩
      | fin => exact Set.Finite.image _ this
    · obtain ⟨v, hv, hKv⟩ := hc (base '' K)
        (show IsCompact _ from IsCompact.image hK isClosedEmbedding.continuous)
      obtain ⟨n, hn⟩ := mem_iUnion.mp hv
      exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, image_subset_iff.mp hKv⟩

open CoverGames in
/-- The extension of a `k`-Lindelöf space is `k`-Lindelöf. -/
theorem countableSubcover_compact [CountableSubcover .compact S] :
    CountableSubcover .compact (LineExtension S) := by
  refine ⟨fun U hU ↦ ?_⟩
  let W := {u ∈ U | outer S ⊆ u}
  have hbig (K : Set S) (hK : IsCompact K) : ∃ u ∈ W, K ⊆ base ⁻¹' u := by
    obtain ⟨u, hu, hs⟩ := hU.2.2.2 (base '' K ∪ outer S)
      (show IsCompact _ from (hK.image isClosedEmbedding.continuous).union
        (isCompact_of_subset Subset.rfl))
    exact ⟨u, ⟨hu, subset_union_right.trans hs⟩,
      image_subset_iff.mp (subset_union_left.trans hs)⟩
  have hl : Legal .compact (preimage base '' W) := by
    refine ⟨?_, ?_, ?_, fun K hK ↦ ?_⟩
    · obtain ⟨u, hu, -⟩ := hbig ∅ isCompact_empty
      exact ⟨_, mem_image_of_mem _ hu⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact (hU.2.1 u hu.1).preimage isClosedEmbedding.continuous
    · rintro hk ⟨u, hu, he⟩
      refine hU.2.2.1 hk ((eq_univ_of_forall fun x ↦ ?_) ▸ hu.1)
      by_cases hx : x ∈ range (base (S := S))
      · obtain ⟨s, rfl⟩ := hx
        exact (he ▸ mem_univ s : s ∈ base ⁻¹' u)
      · exact hu.2 hx
    · obtain ⟨u, hu, h⟩ := hbig K hK
      exact ⟨_, mem_image_of_mem _ hu, h⟩
  obtain ⟨V, hV, hVc, hc⟩ := CountableSubcover.out _ hl
  obtain ⟨T, hT, hb⟩ := SurjOn.exists_bijOn_subset hV
  obtain rfl := hb.image_eq
  have hTc := countable_of_injective_of_countable_image hb.injOn hVc
  refine ⟨T, fun u hu ↦ (hT hu).1, hTc, fun K hK ↦ ?_⟩
  obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hc _ (show IsCompact _ from isCompact_iff.mp hK)
  refine ⟨u, hu, fun x hx ↦ ?_⟩
  by_cases hr : x ∈ range (base (S := S))
  · obtain ⟨s, rfl⟩ := hr
    exact h hx
  · exact (hT hu).2 hr

section T1

variable [T1Space S]

theorem isClosed_line {L : Set (LineExtension S)} (hL : IsLine L) : IsClosed L := by
  refine isClosed_iff.mpr (.inr ⟨?_, fun M hM hi ↦ ?_, fun T hT _ hi ↦ ⟨L, hL, ?_⟩⟩)
  · refine Set.Finite.isClosed (((finite_line_inter hL).preimage
      base_injective.injOn).subset fun s hs ↦ ⟨hs, s, rfl⟩)
  · by_cases h : M = L
    · exact h.subset
    · exact (hi (hM.finite_inter hL h)).elim
  · rwa [inter_eq_left.mpr hT]

instance t1Space : T1Space (LineExtension S) := by
  refine ⟨fun x ↦ isClosed_iff.mpr (.inr (.of_finite ?_ ?_))⟩
  · exact (subsingleton_singleton.preimage base_injective).isClosed
  · exact (finite_singleton x).subset inter_subset_left

theorem closedRetracts : ClosedRetracts (LineExtension S) := by
  refine ⟨fun A f hf hA he ↦ ?_⟩
  by_cases hy : ∃ y ∈ A, f ⁻¹' {y} = univ
  · obtain ⟨y, hyA, hy⟩ := hy
    have : A = {y} := by
      refine Subset.antisymm (fun x hx ↦ ?_) (singleton_subset_iff.mpr hyA)
      exact (he hx).symm.trans (hy.symm ▸ mem_univ x : x ∈ f ⁻¹' {y})
    exact this ▸ isClosed_singleton
  · push Not at hy
    have hc (y : A) : (f ⁻¹' {y.val}).Countable :=
      (thin_of_isClosed (isClosed_singleton.preimage hf) (hy y y.property)).countable
    have hle : #Point ≤ #A * ℵ₀ := by
      have hU : (⋃ y : A, f ⁻¹' {y.val}) = (univ : Set Point) :=
        eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨⟨f x, hA x⟩, rfl⟩
      rw [← mk_univ, ← hU]
      refine (mk_iUnion_le_sum_mk.trans (sum_le_sum _ (fun _ ↦ ℵ₀) fun y ↦
        (hc y).le_aleph0)).trans ?_
      rw [sum_const, lift_id, lift_id]
    have hcard : #A = #Point := by
      refine (mk_set_le _).antisymm ?_
      by_contra! hlt
      exact (hle.trans_lt (mul_lt_of_lt aleph0_lt.le hlt aleph0_lt)).false
    have : A = univ := by
      refine eq_univ_of_forall fun a ↦ ?_
      obtain ⟨L, hL, M, hM, hLM, hLi, hMi⟩ := isLineFamily.exists_pair A hcard a
      have key {N : Set (LineExtension S)} (hN : IsLine N) (hi : (N ∩ A).Infinite) (haN : a ∈ N) :
          f a ∈ N := by
        rcases isClosed_iff.mp ((isClosed_line (S := S) hN).preimage hf) with h | h
        · exact (h.symm ▸ mem_univ a : a ∈ f ⁻¹' N)
        · refine h.subset N hN (hi.mono ?_) haN
          rintro x ⟨hxN, hxA⟩
          have hfx : f x = x := he hxA
          exact ⟨hxN, show f x ∈ N from hfx.symm ▸ hxN⟩
      have ha : a ∈ L ∩ M := hLM ▸ mem_singleton a
      have : f a ∈ ({a} : Set Point) := hLM ▸ ⟨key hL hLi ha.1, key hM hMi ha.2⟩
      exact mem_singleton_iff.mp this ▸ hA a
    exact this ▸ isClosed_univ

theorem not_coherentSpace (h : ¬CoherentSpace S) : ¬CoherentSpace (LineExtension S) := by
  refine fun hX ↦ h ⟨fun K₁ K₂ h₁ _ h₂ _ ↦ ?_⟩
  have := hX.isCompact_inter (base '' K₁) (base '' K₂) (h₁.image isClosedEmbedding.continuous)
    (CoherentTotallyDisconnected.isSaturated_of_t1 _) (h₂.image isClosedEmbedding.continuous)
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  rwa [isCompact_iff, preimage_inter, preimage_image_eq _ base_injective,
    preimage_image_eq _ base_injective] at this

end T1

end Base

end LineExtension

/-- The line extension of the cofinite-point extension of the coded cylinder space. -/
abbrev LineCodedCylinder := LineExtension (CofinitePoint CodedCylinderSpace.Point)

namespace LineCodedCylinder

instance : T1Space (CofinitePoint CodedCylinderSpace.Point) :=
  CofinitePoint.t1Space_iff.mpr inferInstance

theorem compactSpace : CompactSpace LineCodedCylinder :=
  LineExtension.compactSpace_iff.mpr CofinitePoint.compactSpace

theorem coreCompactSpace : CoreCompactSpace LineCodedCylinder :=
  have := CofinitePoint.coreCompactSpace_iff.mpr
    (inferInstance : CoreCompactSpace CodedCylinderSpace.Point)
  LineExtension.coreCompactSpace

theorem sequentialSpace : SequentialSpace LineCodedCylinder :=
  have := CofinitePoint.firstCountable (X := CodedCylinderSpace.Point)
  LineExtension.sequentialSpace

theorem not_locallyCompactSpace : ¬LocallyCompactSpace LineCodedCylinder :=
  LineExtension.not_locallyCompactSpace fun h ↦
    have := CofinitePoint.locallyCompactSpace_iff.mp h
    CodedCylinderSpace.not_weaklyLocallyCompactSpace inferInstance

theorem not_coherentSpace : ¬CoherentSpace LineCodedCylinder :=
  LineExtension.not_coherentSpace fun h ↦
    CodedCylinderSpace.not_coherentSpace (CofinitePoint.reflectCoherentSpace h)

end LineCodedCylinder

/-- The line extension of the coded cylinder space. -/
abbrev LineCodedCylinderBase := LineExtension CodedCylinderSpace.Point

namespace LineCodedCylinderBase

theorem not_compactSpace : ¬CompactSpace LineCodedCylinderBase := fun h ↦
  have := LineExtension.compactSpace_iff.mp h
  CodedCylinderSpace.not_weaklyLocallyCompactSpace inferInstance

theorem not_locallyCompactSpace : ¬LocallyCompactSpace LineCodedCylinderBase :=
  LineExtension.not_locallyCompactSpace fun _ ↦
    CodedCylinderSpace.not_weaklyLocallyCompactSpace inferInstance

theorem not_coherentSpace : ¬CoherentSpace LineCodedCylinderBase :=
  LineExtension.not_coherentSpace CodedCylinderSpace.not_coherentSpace

theorem sigmaCompactSpace : SigmaCompactSpace LineCodedCylinderBase :=
  LineExtension.sigmaCompactSpace

theorem not_kMenger : ¬CoverGames.Wins .compact .fin .sequence LineCodedCylinderBase := by
  intro h
  have := CoverGames.firstCountable_kMenger_iff.mp (LineExtension.wins_compact h)
  exact CodedCylinderSpace.not_weaklyLocallyCompactSpace CompactTests.first_hemi

theorem kLindelof : CoverGames.CountableSubcover .compact LineCodedCylinderBase :=
  have := CountableKNetwork.of_secondCountable (X := CodedCylinderSpace.Point)
  have := NetworkPairs.kLindelof (X := CodedCylinderSpace.Point)
  LineExtension.countableSubcover_compact

end LineCodedCylinderBase

end TopologyByExample
