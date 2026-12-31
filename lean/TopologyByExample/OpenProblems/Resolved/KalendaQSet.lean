/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.StrongQSets
import TopologyByExample.OpenProblems.Resolved.TowerCH
import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216

/-!
# Maps from Baire spaces of weight ℵ₁ to Q-sets

If no fibre has interior, each nonempty open set has uncountable image.
Split the images of basic open sets into two colours. Both colour classes
have dense inverse images, which cannot both be Gδ in a Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.KalendaQSet

open Set TopologicalSpace Cardinal SetTheory SuslinLine SpmAndArxivSurveys

private theorem split {Y : Type} [Nonempty Y] (C : OmegaOne → Set Y)
    (hc : ∀ i, ¬ (C i).Countable) :
    ∃ D : Set Y, ∀ i, (C i ∩ D).Nonempty ∧ (C i ∩ Dᶜ).Nonempty := by
  obtain ⟨p, hp⟩ := TowerRecursion.exists_transfinite
    (fun (i : OmegaOne) (prev : Iio i → Y × Y) (q : Y × Y) ↦
      q.1 ∈ C i ∧ q.2 ∈ C i ∧ q.1 ≠ q.2 ∧
        ∀ j, q.1 ≠ (prev j).2 ∧ q.2 ≠ (prev j).1) fun i prev _ ↦ by
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    obtain ⟨x, hx, h⟩ := not_subset.mp
      (show ¬ C i ⊆ range (fun j ↦ (prev j).2) from
        fun hs ↦ hc i ((countable_range _).mono hs))
    obtain ⟨y, hy, h'⟩ := not_subset.mp
      (show ¬ C i ⊆ insert x (range (fun j ↦ (prev j).1)) from
        fun hs ↦ hc i (((countable_range _).insert x).mono hs))
    exact ⟨(x, y), hx, hy, fun he ↦ h' (.inl he.symm),
      fun j ↦ ⟨fun he ↦ h ⟨j, he.symm⟩, fun he ↦ h' (.inr ⟨j, he.symm⟩)⟩⟩
  refine ⟨range (fun i ↦ (p i).1), fun i ↦
    ⟨⟨_, (hp i).1, mem_range_self i⟩, ⟨_, (hp i).2.1, ?_⟩⟩⟩
  rintro ⟨j, hj⟩
  rcases lt_trichotomy i j with hij | rfl | hji
  · exact ((hp j).2.2.2 ⟨i, hij⟩).1 hj
  · exact (hp i).2.2.1 hj
  · exact ((hp i).2.2.2 ⟨j, hji⟩).2 hj.symm

private lemma large_image {M Y : Type} [TopologicalSpace M] [BaireSpace M]
    [TopologicalSpace Y] [T1Space Y] {f : M → Y} (hf : Continuous f)
    (h : ¬ ∃ (U : Set M) (a : Y), IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, f x = a)
    {U : Set M} (ho : IsOpen U) (hu : U.Nonempty) : ¬ (f '' U).Countable := by
  intro hc
  have hm (a : Y) : IsMeagre (f ⁻¹' {a}) := by
    have he : interior (f ⁻¹' {a}) = ∅ := by
      by_contra! hn
      exact h ⟨_, a, isOpen_interior, hn, fun _ hx ↦ interior_subset hx⟩
    exact (((isClosed_singleton.preimage hf).isNowhereDense_iff).mpr he).isMeagre
  exact not_isMeagre_of_isOpen ho hu
    ((isMeagre_biUnion hc (fun a _ ↦ hm a)).mono fun x hx ↦
      mem_iUnion₂.mpr ⟨f x, mem_image_of_mem f hx, rfl⟩)

private lemma inhabited {X : Type} [TopologicalSpace X] (hw : topWeight X = ℵ₁) :
    Nonempty X := by
  obtain ⟨B, _, hb⟩ := Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight X
  by_contra! he
  have : Countable B := inferInstance
  exact aleph0_lt_aleph_one.not_ge (by rw [← hw, ← hb]; exact mk_le_aleph0)

/-- Local constancy on an open set for maps into a Q-set. -/
public theorem constant {M Y : Type} [TopologicalSpace M] [BaireSpace M] [Nonempty M]
    [TopologicalSpace Y] [T1Space Y] (hw : topWeight M ≤ ℵ₁)
    (hg : ∀ A : Set Y, IsGδ A) {f : M → Y} (hf : Continuous f) :
    ∃ (U : Set M) (a : Y), IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, f x = a := by
  classical
  by_contra h
  obtain ⟨B, hb, hb'⟩ := Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight M
  obtain ⟨x⟩ := ‹Nonempty M›
  have : Nonempty Y := ⟨f x⟩
  obtain ⟨W, hW, -⟩ := hb.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  have : Nonempty B := ⟨⟨W, hW⟩⟩
  obtain ⟨g⟩ := show #B ≤ #OmegaOne by rw [hb']; simpa [OmegaOne] using hw
  let e := Function.invFun g
  let V (i : OmegaOne) := if (e i).val.Nonempty then (e i).val else univ
  have hv (i) : IsOpen (V i) ∧ (V i).Nonempty := by
    unfold V
    split
    · exact ⟨hb.isOpen (e i).property, by assumption⟩
    · exact ⟨isOpen_univ, univ_nonempty⟩
  obtain ⟨D, hd⟩ := split (fun i ↦ f '' V i) fun i ↦
    large_image hf h (hv i).1 (hv i).2
  have dense (S : Set Y) (hs : ∀ i, (f '' V i ∩ S).Nonempty) : Dense (f ⁻¹' S) := by
    apply dense_iff_inter_open.mpr
    rintro U ho ⟨x, hx⟩
    obtain ⟨W, hwB, hxw, hwU⟩ := hb.exists_subset_of_mem_open hx ho
    obtain ⟨i, hi⟩ := Function.invFun_surjective g.injective ⟨W, hwB⟩
    change e i = _ at hi
    obtain ⟨_, ⟨z, hz, rfl⟩, hs⟩ := hs i
    rw [show V i = W by simp [V, hi, show W.Nonempty from ⟨x, hxw⟩]] at hz
    exact ⟨z, hwU hz, hs⟩
  obtain ⟨x, hx, hx'⟩ := ((dense D fun i ↦ (hd i).1).inter_of_Gδ
    ((hg D).preimage hf) ((hg Dᶜ).preimage hf) (dense Dᶜ fun i ↦ (hd i).2)).nonempty
  exact hx' hx

/-- Model 7a gives the local constancy in TBE-OP-2630 even without perfect meagreness. -/
public theorem op2630
    (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
      ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    SpmKalendaBaireMetricToPerfectlyMeagerLocallyConstant := by
  intro M _ _ hw A ha _ f hf
  have := inhabited hw
  exact constant hw.le (StrongQSets.of_size h.2.1 h.2.2.1 ha).2.2.2 hf

private theorem measurable {X : Type} [TopologicalSpace X] {A : Set X}
    (h : HasBaireProperty A) : BaireMeasurableSet A := by
  obtain ⟨U, ho, he⟩ := h
  refine BaireMeasurableSet.iff_residualEq_isOpen.mpr
    ⟨U, ho, Filter.eventuallyEqSet_iff.mpr ?_⟩
  apply Filter.mem_of_superset he
  intro x hx
  simp only [mem_compl_iff, symmDiff_def, mem_union, Set.mem_sdiff] at hx
  change x ∈ A ↔ x ∈ U
  tauto

/-- In Model 7a there is no partition as in TBE-OP-1330. -/
public theorem op1330
    (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
      ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    ¬ SpmKalendaBaireMetricMeagerBairePartition := by
  classical
  rintro ⟨M, t, b, P, hw, hp, hd, hu, hm, hb⟩
  have := inhabited hw
  obtain ⟨⟨A, ha, hq⟩, -⟩ := StrongQSets.nonvacuous h
  obtain ⟨e⟩ := Cardinal.eq.mp (hp.trans ha.symm)
  choose p hs using fun x : M ↦ show ∃ U : P, x ∈ U.val from by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (hu.ge (mem_univ x))
    exact ⟨⟨U, hU⟩, hx⟩
  let f := e ∘ p
  have hmeas (V : Set A) (_ : IsOpen V) : BaireMeasurableSet (f ⁻¹' V) := by
    let Q : Set (Set M) := Subtype.val '' (e ⁻¹' V)
    have hQ : Q ⊆ P := image_subset_iff.mpr fun U _ ↦ U.property
    have he : f ⁻¹' V = ⋃₀ Q := by
      ext x
      constructor
      · exact fun h ↦ mem_sUnion.mpr ⟨_, ⟨p x, h, rfl⟩, hs x⟩
      · intro hx
        obtain ⟨_, ⟨U, hv, rfl⟩, hx⟩ := mem_sUnion.mp hx
        have heq : p x = U := by
          apply Subtype.ext
          exact of_not_not fun hn ↦ Set.disjoint_left.mp
            (hd _ (p x).property _ U.property hn) (hs x) hx
        exact show e (p x) ∈ V from heq.symm ▸ hv
    exact he.symm ▸ measurable (hb Q hQ)
  obtain ⟨R, hr, hc⟩ :=
    Solutions.OcaTrivial.continuousOn_residual_of_baireMeasurable hmeas
  obtain ⟨S, hsR, hg, hD⟩ := mem_residual.mp hr
  have : BaireSpace S := hg.baireSpace_of_dense hD
  have : Nonempty S := hD.nonempty.to_subtype
  have hwS : topWeight S ≤ ℵ₁ := by
    obtain ⟨B, hB, hB'⟩ := Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight M
    exact (Solutions.TbeOp3216.topWeight_le_of_isTopologicalBasis
      (hB.induced (Subtype.val : S → M))).trans (mk_image_le.trans (hB'.trans hw).le)
  obtain ⟨U, a, ho, ⟨x, hx⟩, hconst⟩ := constant hwS hq.2.2.2
    (continuousOn_iff_continuous_domRestrict.mp (hc.mono hsR))
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp ho
  have hsc : IsMeagre Sᶜ := by rw [IsMeagre, compl_compl]; exact residual_of_dense_Gδ hg hD
  apply not_isMeagre_of_isOpen hW ⟨x.val, hx⟩
  refine (hsc.union (hm _ (e.symm a).property)).mono fun y hy ↦ ?_
  by_cases hys : y ∈ S
  · have he : e (p y) = a := hconst ⟨y, hys⟩ hy
    rw [← he, e.symm_apply_apply]
    exact Or.inr (hs y)
  · exact Or.inl hys

end TopologyByExample.OpenProblems.Resolved.KalendaQSet
