/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedDimension
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Baire.Lemmas

/-!
# Attaching a single isolated point at a marked set

Basic properties of the attachment come from separating the isolated
core point and restricting to the closed embedding of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.UltrafilterAttachment

variable {D : Type*} [TopologicalSpace D] {K : Set D}

/-- The attachment with a single core point. -/
abbrev One (K : Set D) := UltrafilterAttachment (pure () : Ultrafilter Unit) K

/-- The core point is isolated. -/
theorem isOpen_core_singleton : IsOpen ({core ()} : Set (One K)) := by
  refine isOpen_iff.mpr ⟨?_, fun _ _ _ ↦ show core () ∈ ({core ()} : Set (One K)) from rfl⟩
  rw [show base ⁻¹' ({core ()} : Set (One K)) = ∅ from
    eq_empty_iff_forall_notMem.mpr fun _ h ↦ Sum.inr_ne_inl h]
  exact isOpen_empty

/-- The closed base is compact by hypothesis and one point remains. -/
theorem compact_singleton [CompactSpace D] : CompactSpace (One K) := by
  have he : univ = ({core ()} : Set (One K)) ∪ range base := by
    refine (eq_univ_of_forall ?_).symm
    rintro (a | d)
    · exact Or.inl rfl
    exact Or.inr ⟨d, rfl⟩
  constructor
  rw [he]
  exact isCompact_singleton.union (isCompact_range isClosedEmbedding_base.continuous)

/-- The isolated core point is distinguishable from every point of the base. -/
theorem t0_singleton [T0Space D] : T0Space (One K) := by
  apply (t0Space_iff_inseparable _).mpr
  rintro (a | x) (b | y) h
  · rfl
  · exact False.elim (Sum.inr_ne_inl
      ((inseparable_iff_forall_isOpen.mp h _ isOpen_core_singleton).mp rfl))
  · exact False.elim (Sum.inr_ne_inl
      ((inseparable_iff_forall_isOpen.mp h _ isOpen_core_singleton).mpr rfl))
  exact congrArg base (isClosedEmbedding_base.isInducing.inseparable_iff.mp h).eq

/-- Lifts of basic open sets and the isolated singleton form a base. -/
theorem weightAtMostContinuum_singleton [h : WeightAtMostContinuum D] :
    WeightAtMostContinuum (One K) := by
  obtain ⟨B, hb, hc⟩ := h.out
  refine ⟨insert {core ()} (liftOpen K '' B), ?_, ?_⟩
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ (rfl | ⟨U, hu, rfl⟩)
      · exact isOpen_core_singleton
      exact isOpen_liftOpen _ (hb.isOpen hu)
    rintro (a | d) V hx hv
    · exact ⟨{core ()}, Or.inl rfl, rfl, singleton_subset_iff.mpr hx⟩
    obtain ⟨U, hu, hdu, hs⟩ := hb.isOpen_iff.mp (isOpen_iff.mp hv).1 d hx
    exact ⟨_, Or.inr ⟨U, hu, rfl⟩, hdu, liftOpen_subset hv hs⟩
  have hr := Cardinal.aleph0_lt_continuum.le
  exact Cardinal.mk_insert_le.trans ((add_le_add (Cardinal.mk_image_le.trans hc) le_rfl).trans
    (Cardinal.add_eq_left hr (Cardinal.one_le_aleph0.trans hr)).le)

/-- A singleton adds just one zero-dimensional set to any countable decomposition. -/
theorem countableDimensional_singleton [h : CountableDimensionalSpace D] :
    CountableDimensionalSpace (One K) := by
  obtain ⟨A, ha, hz⟩ := h.out
  let Z : ℕ → Set (One K)
    | 0 => {core ()}
    | n + 1 => base '' A n
  refine ⟨Z, eq_univ_of_forall ?_, ?_⟩
  · rintro (a | d)
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show d ∈ ⋃ n, A n by rw [ha]; trivial)
    exact mem_iUnion.mpr ⟨n + 1, d, hn, rfl⟩
  rintro (_ | n)
  · change ZeroDimensionalSpace ({core ()} : Set (One K))
    infer_instance
  exact (Homeomorph.zeroDimensionalSpace_iff
    (isClosedEmbedding_base.isEmbedding.homeomorphImage (A n))).mp (hz n)


/-- Any injective sequence eventually lies in the closed base, with the same limit. -/
theorem not_hasNontrivialConvergentSequence_singleton
    (h : ¬ HasNontrivialConvergentSequence D) :
    ¬ HasNontrivialConvergentSequence (One K) := by
  rintro ⟨⟨f, x, hi, ht⟩⟩
  have hev : ∀ᶠ n in atTop, f n ≠ core () := by
    by_cases hex : ∃ n, f n = core ()
    · obtain ⟨m, hm⟩ := hex
      exact (eventually_gt_atTop m).mono fun _ hn he ↦ hn.ne (hi (hm.trans he.symm))
    exact Eventually.of_forall (not_exists.mp hex)
  rcases x with a | d
  · obtain ⟨n, hn, he⟩ := (hev.and (ht.eventually
      (isOpen_core_singleton.eventually_mem (show core a ∈ ({core ()} : Set (One K)) from
        rfl)))).exists
    exact hn he
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  have hr (n : ℕ) : f (n + N) ∈ range base := by
    have hn := hN (n + N) (Nat.le_add_left N n)
    cases he : f (n + N) with
    | inl a => exact False.elim (hn he)
    | inr b => exact ⟨b, rfl⟩
  choose g hg using hr
  apply h
  refine ⟨⟨g, d, ?_, ?_⟩⟩
  · intro i j hij
    apply Nat.add_right_cancel (m := N)
    exact hi ((hg i).symm.trans ((congrArg base hij).trans (hg j)))
  have he := isClosedEmbedding_base (F := pure ()) (K := K)
  rw [he.isInducing.tendsto_nhds_iff]
  have hshift : Tendsto (fun n ↦ f (n + N)) atTop (𝓝 (base d)) :=
    ht.comp (tendsto_add_atTop_nat N)
  simpa only [Function.comp_def, hg] using hshift

/-- A closed set of marks leaves the Baire property intact. -/
theorem baire_singleton [BaireSpace D] (hk : IsClosed K) : BaireSpace (One K) := by
  refine ⟨fun U hu hd ↦ dense_iff_inter_open.mpr ?_⟩
  intro V hv hn
  by_cases h : core () ∈ V
  · refine ⟨core (), h, mem_iInter.mpr fun i ↦ ?_⟩
    obtain ⟨_, he, hi⟩ := (hd i).inter_open_nonempty _ isOpen_core_singleton
      (singleton_nonempty _)
    exact (mem_singleton_iff.mp he) ▸ hi
  let W (i : ℕ) := base ⁻¹' U i ∪ interior K
  have hw (i) : IsOpen (W i) := (isOpen_iff.mp (hu i)).1.union isOpen_interior
  have hdw (i) : Dense (W i) := by
    apply dense_iff_inter_open.mpr
    intro S hs hne
    by_cases hsk : S ⊆ K
    · obtain ⟨x, hx⟩ := hne
      exact ⟨x, hx, Or.inr (interior_maximal hsk hs hx)⟩
    obtain ⟨x, hx, hxk⟩ := not_subset.mp hsk
    obtain ⟨a | d, hm, hi⟩ := (hd i).inter_open_nonempty _ (isOpen_liftOpen K (hs.sdiff hk))
      ⟨base x, show x ∈ S \ K from ⟨hx, hxk⟩⟩
    · obtain ⟨_, hd', hdk⟩ := (show ((S \ K) ∩ K).Nonempty from hm)
      exact False.elim (hd'.2 hdk)
    exact ⟨d, (show d ∈ S \ K from hm).1, Or.inl hi⟩
  have hne : (base ⁻¹' V).Nonempty := by
    obtain ⟨a | d, hm⟩ := hn
    · exact False.elim (h hm)
    exact ⟨d, hm⟩
  obtain ⟨d, hdv, hd'⟩ := (dense_iInter_of_isOpen_nat hw hdw).inter_open_nonempty _
    (isOpen_iff.mp hv).1 hne
  refine ⟨base d, hdv, mem_iInter.mpr fun i ↦ ?_⟩
  exact (mem_iInter.mp hd' i).resolve_right fun hi ↦
    h ((isOpen_iff.mp hv).2 (base d) hdv (interior_subset hi))

end TopologyByExample.UltrafilterAttachment
