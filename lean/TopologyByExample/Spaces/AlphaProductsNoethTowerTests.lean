/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethTowerBlocks

/-!
# Compact generation and nonsequentiality of the ordinal rows

The sequential tests force a set with infinite support to contain all
rows by transfinite induction. Only the endpoint remains, and the
compact ordinal interval detects it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.NoethTower

/-- If all earlier rows are present, some positive stage can name
every point of the next row. -/
theorem positive_before {S : Set Node} {a : OmegaOne} (ha : a ≠ ⊥)
    (h : ∀ b < a, row b ⊆ S) :
    ∃ p : Stage, a ≤ Order.succ p.1 ∧ PositiveAt p S := by
  by_cases he : ∃ b < a, a ≤ Order.succ b
  · obtain ⟨b, hb, hba⟩ := he
    obtain ⟨p, hp, hpos⟩ := positive_row (h b hb)
    exact ⟨p, hp.symm ▸ hba, hpos⟩
  have hc : a ∈ closure (Iio a) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨b, hb, hbu⟩ := (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt
      ⟨⊥, bot_lt_iff_ne_bot.mpr ha⟩).mem_iff.mp hu
    have hlt : Order.succ b < a := lt_of_not_ge fun h' ↦ he ⟨b, hb, h'⟩
    exact ⟨Order.succ b, hbu ⟨Order.lt_succ b, hlt.le⟩, hlt⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hc
  let f (n : ℕ) := site (u n, {n})
  have hi : Injective f := fun _ _ e ↦
    Finset.singleton_injective (Prod.mk.inj (site_inj e)).2
  obtain ⟨v, c, hci, hv⟩ := SeqCompactSpace.tendsto_subseq (Prod.snd ∘ f)
  have hlim : Tendsto (id ∘ f ∘ c) atTop (𝓝 (a, v)) :=
    (ht.comp hci.tendsto_atTop).prodMk_nhds hv
  have hf : Thick id (range f) (a, v) :=
    thick_of_limit (hi.comp hci.injective) (fun n ↦ mem_range_self (c n)) hlim
  refine ⟨(a, v), Order.le_succ a, positive_of_rich hf ?_⟩
  rintro _ ⟨n, rfl⟩
  exact thick_row (h _ (hu n)) _

/-- Positivity at just one stage suffices for propagation through all
the rows of a set closed under the labels. -/
theorem all_rows {S : Set Node} (hf : ∀ p, PositiveAt p S → allowed p ⊆ S)
    (h : ∃ p, PositiveAt p S) (a : OmegaOne) : row a ⊆ S := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have hh : ∃ p : Stage, a ≤ Order.succ p.1 ∧ PositiveAt p S := by
      by_cases he : a = ⊥
      · obtain ⟨p, hp⟩ := h
        exact ⟨p, he ▸ bot_le, hp⟩
      exact positive_before he ih
    obtain ⟨p, hp, hpos⟩ := hh
    intro x hx
    exact hf p hpos (.inl ((show x.1 = a from hx).le.trans hp))

/-- The labels of a positive stage fill all its permitted nodes. -/
theorem filled {A : Set Point} (ha : IsSeqClosed A) (p : Stage)
    (hp : PositiveAt p (cell ⁻¹' A)) : allowed p ⊆ cell ⁻¹' A := by
  intro x hx
  obtain ⟨i, -, hm, hi⟩ := named_hit hp hx false
  exact presentation.fills ha (trace_infinite.mpr hi) (mem_image_of_mem cell hm)

/-- All sequentially closed sets except possibly the complement of
the endpoint are closed. -/
theorem dichotomy {A : Set Point} (ha : IsSeqClosed A) :
    IsClosed A ∨ ∀ x, cell x ∈ A := by
  let L := {i : Key | (cell ⁻¹' A ∩ body i).Infinite}
  by_cases hi : L.Finite
  · left
    refine presentation.closed_of_finite maximal ha
      ((hi.image (Sum.inl : Key → Index)).subset ?_)
    rintro (i | z) ⟨hm, hf⟩
    · refine ⟨i, trace_infinite.mp ?_, rfl⟩
      exact hf.mono (subset_inter hm Subset.rfl)
    exact (hf (finite_singleton z)).elim
  obtain ⟨p, hp, -⟩ := concentrate (S := cell ⁻¹' A) hi (fun _ h ↦ h)
  exact .inr fun x ↦ all_rows (filled ha) ⟨p, hp⟩ x.1 (show x ∈ row x.1 from rfl)

/-- The test on the ordinal interval. -/
def interval : OnePoint OmegaOne → Point := OnePoint.rec apex (cell ∘ anchor)

theorem interval_inj : Injective interval := by
  rintro (_ | a) (_ | b) he
  · rfl
  · exact (cell_ne _ he.symm).elim
  · exact (cell_ne _ he).elim
  exact congrArg OnePoint.some (anchor_inj (cell_inj he))

theorem interval_continuous : Continuous interval := by
  apply presentation.continuous
  rintro (i | z)
  · have he : interval ⁻¹' piece (.inl i) =
        ((↑) : OmegaOne → OnePoint OmegaOne) '' (anchor ⁻¹' body i) := by
      ext a
      constructor
      · rintro ⟨x, hx, he⟩
        rcases a with _ | b
        · exact (cell_ne x he).elim
        exact ⟨b, show anchor b ∈ body i from cell_inj he ▸ hx, rfl⟩
      rintro ⟨b, hb, rfl⟩
      exact ⟨anchor b, hb, rfl⟩
    rw [he]
    exact ((ordinal_compact i).image OnePoint.continuous_coe).isClosed
  exact ((finite_singleton z).preimage interval_inj.injOn).isClosed

private theorem endpoint {A : Set Point} (ha : ∀ x, cell x ∈ A)
    (hc : IsClosed (interval ⁻¹' A)) : apex ∈ A := by
  have hsub : range ((↑) : OmegaOne → OnePoint OmegaOne) ⊆ interval ⁻¹' A :=
    range_subset_iff.mpr fun a ↦ ha (anchor a)
  exact closure_minimal hsub hc (OnePoint.denseRange_coe OnePoint.infty)

/-- The endpoint escapes sequential detection. -/
theorem not_sequential : ¬SequentialSpace Point := by
  intro h
  exact endpoint (A := {apex}ᶜ) cell_ne
    (complement_seqClosed.isClosed.preimage interval_continuous) rfl

/-- The ordinal test and the sequential tests give compact generation. -/
theorem compactlyGenerated : CompactlyGeneratedSpace Point := by
  refine compactlyGeneratedSpace_of_isClosed fun A h ↦ ?_
  rcases dichotomy (ClosedBlocks.seqClosed_of_tests h) with ha | ha
  · exact ha
  have he : A = univ := by
    apply eq_univ_of_forall
    intro z
    rcases cases_point z with rfl | ⟨x, rfl⟩
    · exact endpoint ha (h _ _ interval_continuous)
    exact ha _
  rw [he]
  exact isClosed_univ

end TopologyByExample.Alpha.NoethTower
