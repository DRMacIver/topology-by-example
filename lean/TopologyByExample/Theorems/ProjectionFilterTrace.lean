/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFilterTopology
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.ProjectionTagTopology
import TopologyByExample.Theorems.ProjectionRadial
import all TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Spaces.Sphere

/-!
# Convergence in the star with bands

Sets supported on countably many arms see a countably generated trace
filter. A set occupying uncountably many spines supplies a transfinite
sequence directly. If arbitrarily low positive heights occur on uncountably
many arms, a diagonal choice using a single scale gives a convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.Bands

open Space WedgeAt

variable {X : Type} [TopologicalSpace X] {a : OmegaOne → Arm X} {s : Tag.S}

private theorem trace_at_hub {A : Set (Space a)} {D : Set OmegaOne}
    (hd : D.Countable) (ha : ∀ i y, pt i y ∈ A → i ∈ D) :
    (𝓝[A] hub).IsCountablyGenerated := by
  classical
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hd
  obtain ⟨c, hc⟩ := exists_gt b
  have : Countable (Iio c) := (OmegaOne.countable_Iio c).to_subtype
  let V (p : ℕ × Finset (Iio c)) : Set (Space a) :=
    ball (width p.1) c (Subtype.val '' (p.2 : Set (Iio c))) ∩ A
  refine HasBasis.isCountablyGenerated (p := fun _ ↦ True) (s := V) ⟨fun U ↦ ?_⟩
  rw [mem_nhdsWithin_iff_exists_mem_nhds_inter]
  constructor
  · rintro ⟨B, hm, hs⟩
    obtain ⟨d, h, k, E, he, ht⟩ := at_hub hm
    obtain ⟨n, hn⟩ := (width_small h).exists
    let G := E ∪ bad k c
    have hg : ((Subtype.val : Iio c → OmegaOne) ⁻¹' G).Finite :=
      (he.union (coherent k c)).preimage Subtype.val_injective.injOn
    refine ⟨(n, hg.toFinset), trivial, ?_⟩
    rintro (_ | ⟨i, y⟩) ⟨hy, hy'⟩
    · exact hs ⟨ht trivial, hy'⟩
    have hi : i < c := (hb (ha _ _ hy')).trans_lt hc
    refine hs ⟨ht (smaller (D := G) (c := c) ?_ hn.le subset_union_left
      subset_union_right (.inr hi)), hy'⟩
    rcases hy with hr | ⟨hh, he', hh'⟩
    · exact .inl hr
    exact .inr ⟨hh, fun h ↦ he' ⟨⟨i, hi⟩, hg.mem_toFinset.mpr h, rfl⟩, hh'⟩
  rintro ⟨⟨n, F⟩, _, hs⟩
  exact ⟨_, (ball_open (width_pos n) c (F.finite_toSet.image Subtype.val)).mem_nhds trivial, hs⟩

variable [T1Space X] [FirstCountableTopology X]

theorem small_trace (z : Space a) (A : Set (Space a)) (ha : A.Countable) :
    (𝓝[A] z).IsCountablyGenerated := by
  cases z with
  | pt i y =>
    rw [nhdsWithin, nhds_pt]
    infer_instance
  | hub =>
    let index : Space a → OmegaOne
      | hub => Classical.arbitrary OmegaOne
      | pt i _ => i
    exact trace_at_hub (ha.image index) fun i y h ↦ ⟨pt i y, h, rfl⟩

theorem alpha [T2Space (Space a)] : Alpha.Space .one (Tagged a s) := by
  have : Alpha.Space .one (Tag.S × Space a) := Alpha.of_countably_generated
    (Alpha.small_prod (fun _ _ _ ↦ inferInstance) small_trace)
  exact Alpha.of_embedding Tag.axes.isEmbedding

omit [T1Space X] [FirstCountableTopology X] in
private theorem positive_sequence {A : Set (Space a)}
    (ha : ∀ d > 0, ¬ {i | ∃ x, arm i x ∈ A ∧ 0 < (a i).h x ∧ (a i).h x < d}.Countable) :
    ∃ u : ℕ → Space a, (∀ n, u n ∈ A) ∧ Tendsto u atTop (𝓝 hub) := by
  obtain ⟨c, f, x, hx, ht⟩ := diagonal_height (fun i ↦ (a i).h)
    (fun i x ↦ arm i x ∈ A) ha
  refine ⟨fun n ↦ arm (f n) (x n), hx, ?_⟩
  refine tendsto_nhds.mpr fun U ho hh ↦ ?_
  obtain ⟨d, hd, b, E, he, hs⟩ := ho.2 hh
  filter_upwards [ht d hd (E ∪ bad b c) (he.union (coherent b c))] with n hn
  exact hs ((arm_ball hd _ _ _ _).mpr (smaller (D := E ∪ bad b c) (c := c)
    (.inr ⟨hn.2.2.1, hn.2.1, .inr hn.2.2.2⟩) le_rfl
    subset_union_left subset_union_right (.inr hn.1)))

theorem radial_space : RadialSpace (Space a) := by
  constructor
  intro A z hz
  cases z with
  | pt i y =>
    have : (𝓝 (pt i y : Space a)).IsCountablyGenerated := by
      rw [nhds_pt]
      infer_instance
    obtain ⟨u, hu, ha⟩ := exists_seq_forall_of_frequently (mem_closure_iff_frequently.mp hz)
    exact exists_wellOrdered_subset_of_net ha hu
  | hub =>
    let D := {i | ∃ x, arm i x ∈ A ∧ (a i).h x = 0}
    by_cases hD : D.Countable
    case neg =>
      obtain ⟨e, he, he'⟩ := IndependentProjection.escape hD
      choose y hy ht using (show ∀ i, ∃ x, arm (e i) x ∈ A ∧ (a (e i)).h x = 0 from he)
      apply exists_wellOrdered_subset_of_net (f := fun i ↦ arm (e i) (y i)) hy
      refine tendsto_nhds.mpr fun U hu hh ↦ ?_
      obtain ⟨d, hd, b, E, he, hs⟩ := hu.2 hh
      filter_upwards [he' (Iio b ∪ E) ((OmegaOne.countable_Iio b).union he.countable)] with i hi
      exact hs ((arm_ball hd b E _ _).mpr (.inr ⟨(ht i).trans_lt hd, fun hm ↦ hi (.inr hm),
        .inl (le_of_not_gt fun h ↦ hi (.inl h))⟩))
    by_cases h : ∀ d > 0, ¬ {i | ∃ x, arm i x ∈ A ∧ 0 < (a i).h x ∧ (a i).h x < d}.Countable
    · obtain ⟨u, ha, hu⟩ := positive_sequence h
      exact exists_wellOrdered_subset_of_net ha hu
    push Not at h
    obtain ⟨d, hd, hc⟩ := h
    let B := A ∩ (ball d (Classical.arbitrary OmegaOne) ∅ : Set (Space a))
    have hB : hub ∈ closure B := by
      refine mem_closure_iff.mpr fun U hu hh ↦ ?_
      obtain ⟨z, ⟨hz, h⟩, ha⟩ := mem_closure_iff.mp hz _
        (hu.inter (ball_open hd (Classical.arbitrary OmegaOne) finite_empty)) ⟨hh, trivial⟩
      exact ⟨z, hz, ha, h⟩
    have : (𝓝[B] hub).IsCountablyGenerated := by
      refine trace_at_hub (hD.union hc) fun i x hx ↦ ?_
      have hax : arm i x.val ∈ A := by rw [arm_ne i x.prop]; exact hx.1
      rcases ((a i).hn x.val).eq_or_lt with he | he
      · exact .inl ⟨_, hax, he.symm⟩
      exact .inr ⟨_, hax, he, Or.elim hx.2 (((a i).hr _).trans_lt) And.left⟩
    have := mem_closure_iff_nhdsWithin_neBot.mp hB
    obtain ⟨u, hu, ha⟩ := exists_seq_forall_of_frequently
      (show ∃ᶠ z in 𝓝[B] hub, z ∈ B from (eventually_mem_set.mpr self_mem_nhdsWithin).frequently)
    exact exists_wellOrdered_subset_of_net (fun n ↦ (ha n).1) (hu.mono_right nhdsWithin_le_nhds)

theorem radial [T1Space (Space a)] : RadialSpace (Tagged a s) := by
  constructor
  intro A z hz
  rw [CompactHausdorff.wedgeAt_closure_eq isClosed_singleton isClosed_singleton] at hz
  rcases hz with ⟨x, hx, rfl⟩ | ⟨b, hb, rfl⟩
  · obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
    exact exists_wellOrdered_subset_of_net (f := inl ∘ u) hu
      ((WedgeAt.continuous_inl.tendsto _).comp ht)
  obtain ⟨S, hne, ho, hw, hs, ht⟩ := radial_space.out _ _ hb
  exact exists_wellOrdered_subset_of_net (f := inr ∘ Subtype.val)
    (fun z : S ↦ hs z.prop) ((WedgeAt.continuous_inr.tendsto _).comp ht)

end TopologyByExample.IndependentProjection.Bands
