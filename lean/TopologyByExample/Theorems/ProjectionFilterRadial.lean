/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanRigid
public import TopologyByExample.Theorems.ProjectionFanCofinite
import TopologyByExample.Theorems.ProjectionRadial
import all TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Spaces.Sphere

/-!
# Radiality and compact tests in filtered stars

One fixed point on every arm gives a nonclosed set with finite
intersection with every compact set. With countably many arms, radiality
would give a sequence through this set. With countable exceptions,
an accumulation point at the centre is witnessed either by ordinary
metric convergence or by a transfinite sequence escaping countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection.Fan

open WedgeAt Space

variable {ι X : Type} {F : Filter ι} {P : Set X} {o : X} {s : Tag.S}
  [TopologicalSpace X] [T1Space X]

local notation "W" => Tagged F P o s

variable (hsmall : ∀ D : Set ι, D.Infinite → ∃ B ∈ F, (D \ B).Infinite)

include hsmall in
private theorem tips [F.NeBot] {y : X} (hy : y ∈ P) (hne : y ≠ o) :
    ∃ A : Set W, inr hub ∉ A ∧ inr hub ∈ closure A ∧
      (∀ K, IsCompact K → (K ∩ A).Finite) ∧ #A ≤ #ι := by
  let g (i : ι) : W := inr (arm i y)
  refine ⟨range g, ?_, ?_, ?_, Cardinal.mk_range_le⟩
  · rintro ⟨i, hi⟩
    have h : (arm i y : Space F P o) = hub := inr_injective hi
    rw [arm_ne _ hne] at h
    contradiction
  · rw [mem_closure_iff_nhds]
    intro U hu
    obtain ⟨V, hv, ho, hh⟩ := mem_nhds_iff.mp hu
    obtain ⟨i, hi⟩ := (((ho.preimage WedgeAt.continuous_inr).2 hh).2).exists
    exact ⟨_, hv (hi hy), mem_range_self i⟩
  intro K hk
  have hf := finite_far hsmall (hk.image continuous_retractRight)
    (isOpen_compl_singleton (x := y)) (show o ≠ y from hne.symm)
  apply (hf.image g).subset
  rintro _ ⟨hz, i, rfl⟩
  refine ⟨i, ⟨⟨y, hne⟩, ⟨_, hz, ?_⟩, fun hn ↦ hn rfl⟩, rfl⟩
  simp [g, arm_ne _ hne]

include hsmall in
theorem not_k [F.NeBot] [T1Space W] {y : X} (hy : y ∈ P) (hne : y ≠ o) :
    ¬ CompactlyCoherentSpace W := by
  intro _
  obtain ⟨A, hn, ha, hk, _⟩ := tips (s := s) hsmall hy hne
  apply hn
  refine closure_minimal (Subset.rfl (s := A)) ((CompactlyCoherentSpace.isClosed_iff A).mpr ?_) ha
  intro K hK
  exact ((hk K hK).preimage Subtype.val_injective.injOn |>.subset
    (fun z hz ↦ ⟨z.prop, hz⟩)).isClosed

include hsmall in
theorem countable_not_radial [Countable ι] [F.NeBot] [T1Space W] {y : X}
    (hy : y ∈ P) (hne : y ≠ o) : ¬RadialSpace W := by
  intro hr
  obtain ⟨A, hn, ha, hk, hc⟩ := tips (s := s) hsmall hy hne
  obtain ⟨S, hneS, ho, hw, hs, ht⟩ := hr.out _ _ ha
  have : Countable S := (Cardinal.le_aleph0_iff_set_countable.mp
    ((Cardinal.mk_le_mk_of_subset hs).trans (hc.trans Cardinal.mk_le_aleph0))).to_subtype
  obtain ⟨u, hu⟩ := exists_seq_tendsto (atTop : Filter S)
  have h := ht.comp hu
  exact hn ((hk _ h.isCompact_insert_range).isClosed.mem_of_tendsto h
    (Eventually.of_forall fun n ↦ ⟨.inr (mem_range_self n), hs (u n).prop⟩)).2

variable [Nonempty ι] [FirstCountableTopology X]

theorem cocountable_radial :
    RadialSpace (Space (cocountable : Filter ι) univ o) := by
  constructor
  intro A z hz
  rw [mem_closure_iff_frequently] at hz
  cases z with
  | pt i y =>
    have : (𝓝 (pt i y : Space (cocountable : Filter ι) univ o)).IsCountablyGenerated := by
      rw [nhds_pt]
      infer_instance
    obtain ⟨u, hu, ha⟩ := exists_seq_forall_of_frequently hz
    exact exists_wellOrdered_subset_of_net ha hu
  | hub =>
    rw [nhds_hub isOpen_univ] at hz
    rcases frequently_sup.mp hz with h | h
    · obtain ⟨u, hu, ha⟩ := exists_seq_forall_of_frequently h
      apply exists_wellOrdered_subset_of_net ha
      rw [nhds_hub isOpen_univ]
      exact hu.mono_right le_sup_left
    let D := index '' (A ∩ patches)
    have hd : ¬ D.Countable := by
      intro hc
      have h₁ : ∀ᶠ z : Space (cocountable : Filter ι) univ o in
          comap index cocountable ⊓ 𝓟 patches,
          index z ∉ D ∧ z ∈ patches := by
        exact mem_inf_principal.mpr (mem_comap.mpr
          ⟨Dᶜ, mem_cocountable.mpr (by rwa [compl_compl]), fun _ h hp ↦ ⟨h, hp⟩⟩)
      obtain ⟨z, ha, hn, hp⟩ := (h.and_eventually h₁).exists
      exact hn (mem_image_of_mem _ ⟨ha, hp⟩)
    obtain ⟨e, he, he'⟩ := IndependentProjection.escape hd
    choose v hv hi using (show ∀ a, ∃ z ∈ A ∩ patches, index z = e a from he)
    apply exists_wellOrdered_subset_of_net (f := v) (fun a ↦ (hv a).1)
    rw [nhds_hub isOpen_univ]
    apply Tendsto.mono_right _ le_sup_right
    apply tendsto_inf.mpr
    refine ⟨tendsto_comap_iff.mpr ?_, tendsto_principal.mpr
      (Eventually.of_forall fun a ↦ (hv a).2)⟩
    intro U hu
    rw [mem_map]
    filter_upwards [he' _ (mem_cocountable.mp hu)] with a ha
    exact show index (v a) ∈ U by rw [hi]; exact not_not.mp ha

theorem cocountable_radial_tag [T1Space (Space (cocountable : Filter ι) univ o)] :
    RadialSpace (Tagged (cocountable : Filter ι) univ o s) := by
  constructor
  intro A z hz
  rw [CompactHausdorff.wedgeAt_closure_eq isClosed_singleton isClosed_singleton] at hz
  rcases hz with ⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩
  · obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ha
    exact exists_wellOrdered_subset_of_net (f := inl ∘ u) hu
      ((WedgeAt.continuous_inl.tendsto _).comp ht)
  obtain ⟨S, hne, ho, hw, hs, ht⟩ := cocountable_radial.out _ _ hb
  exact exists_wellOrdered_subset_of_net (f := inr ∘ Subtype.val)
    (fun z : S ↦ hs z.prop) ((WedgeAt.continuous_inr.tendsto _).comp ht)

end TopologyByExample.IndependentProjection.Fan
