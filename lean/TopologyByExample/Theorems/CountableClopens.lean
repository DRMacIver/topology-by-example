/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenLocalHomogeneity
public import TopologyByExample.Theorems.CountableLocalOrder

/-!
# Countable homeomorphism groups of totally separated spaces

A diagonal argument on an infinite clopen partition rules out countably many
homeomorphisms acting transitively on an infinite totally separated space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Filter Topology Function OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

private theorem different_in_open (hn : ∀ x : X, ¬ IsOpen ({x} : Set X))
    {W : Set X} (ho : IsOpen W) (hw : W.Nonempty) (z : X) : ∃ x ∈ W, x ≠ z := by
  by_contra! h
  obtain ⟨x, hx⟩ := hw
  have e : W = {z} := Subset.antisymm (fun y hy ↦ h y hy)
    (singleton_subset_iff.mpr (h x hx ▸ hx))
  exact hn z (e ▸ ho)

private theorem pieces [TotallySeparatedSpace X] (hn : ∀ x : X, ¬ IsOpen ({x} : Set X)) (e : ℕ → X)
    (he : Surjective e) :
    ∃ U : ℕ → Set X, Pairwise (Disjoint on U) ∧ (∀ n, IsClopen (U n) ∧ (U n).Nonempty) ∧
      ∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V := by
  let C := {W : Set X // IsClopen W ∧ W.Nonempty}
  have step (n : ℕ) (W : C) :
      ∃ V : C, V.val ⊆ W.val ∧ e n ∉ V.val ∧ (W.val \ V.val).Nonempty := by
    obtain ⟨x, hx, hxe⟩ := different_in_open hn W.property.1.isOpen W.property.2 (e n)
    obtain ⟨y, hy, hyx⟩ := different_in_open hn W.property.1.isOpen W.property.2 x
    obtain ⟨A, ha, hxa, hea⟩ := exists_isClopen_of_totally_separated hxe
    obtain ⟨B, hb, hxb, hyb⟩ := exists_isClopen_of_totally_separated hyx.symm
    exact ⟨⟨W.val ∩ (A ∩ B), W.property.1.inter (ha.inter hb), x, hx, hxa, hxb⟩,
      inter_subset_left, fun h ↦ hea h.2.1, y, hy, fun h ↦ hyb h.2.2⟩
  choose shrink hsub hout hne using step
  let W : ℕ → C := Nat.rec ⟨univ, isClopen_univ, e 0, mem_univ _⟩ shrink
  have ha : Antitone (fun n ↦ (W n).val) := antitone_nat_of_succ_le fun n ↦ hsub n (W n)
  let U := fun n ↦ (W n).val \ (W (n+1)).val
  have sep {i j : ℕ} (h : i < j) : Disjoint (U i) (U j) :=
    disjoint_left.mpr fun _ hi hj ↦ hi.2 (ha (Nat.succ_le_of_lt h) hj.1)
  refine ⟨U, fun i j hij ↦ (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm),
    fun n ↦ ⟨(W n).property.1.inter (W (n+1)).property.1.compl, hne n (W n)⟩, ?_⟩
  intro x
  obtain ⟨n, rfl⟩ := he x
  refine ⟨(W (n+1)).valᶜ, (W (n+1)).property.1.compl.isOpen.mem_nhds (hout n (W n)), ?_⟩
  exact (eventually_ge_atTop (n+1)).mono fun i hi ↦
    disjoint_left.mpr fun _ hu hv ↦ hv (ha hi hu.1)

variable [TotallySeparatedSpace X] [HomogeneousSpace X]

private theorem disagree (hn : ∀ x : X, ¬ IsOpen ({x} : Set X))
    (U : Set X) (hU : IsClopen U) (hne : U.Nonempty) (g : X ≃ₜ X) :
    ∃ f : X ≃ₜ X, (∀ x, x ∉ U → f x = x) ∧ ∃ x ∈ U, f x ≠ g x := by
  obtain ⟨x, hx⟩ := hne
  by_cases he : g x = x
  · obtain ⟨y, hy, hyx⟩ := different_in_open hn hU.isOpen ⟨x, hx⟩ x
    obtain ⟨e, hxy⟩ := HomogeneousSpace.out x y
    obtain ⟨A, hA, hxA, hyA⟩ := exists_isClopen_of_totally_separated hyx.symm
    let B := U ∩ A ∩ e ⁻¹' (U ∩ Aᶜ)
    have hB : IsClopen B := (hU.inter hA).inter ((hU.inter hA.compl).preimage e.continuous)
    have hxB : x ∈ B := ⟨⟨hx, hxA⟩, show e x ∈ U ∩ Aᶜ by rw [hxy]; exact ⟨hy, hyA⟩⟩
    have dis : ∀ z ∈ B, e z ∉ B := fun _ hz hz' ↦ hz.2.2 hz'.1.2
    refine ⟨clopenSwap e B hB dis, ?_, x, hx, ?_⟩
    · intro z hz
      apply clopenSwap_apply_of_not_mem
      · exact fun h ↦ hz h.1.1
      · exact fun h ↦ hz (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ U from h.2.1))
    · rw [clopenSwap_apply_of_mem _ _ _ _ hxB, hxy, he]
      exact hyx
  · exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, x, hx, Ne.symm he⟩

/-- An infinite homogeneous totally separated space has uncountably many homeomorphisms. -/
theorem finite_of_totallySeparated_countableHomeo [CountableHomeomorphismGroup X] :
    Finite X := by
  by_contra hinf
  have : Infinite X := ⟨hinf⟩
  have hn (x : X) (ho : IsOpen ({x} : Set X)) : False := by
    have : DiscreteTopology X := by
      apply discreteTopology_iff_isOpen_singleton.mpr
      intro y
      obtain ⟨f, rfl⟩ := HomogeneousSpace.out x y
      simpa using f.isOpenMap _ ho
    exact hinf discrete_countableHomeo_finite
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat (X ≃ₜ X)
  have := homogeneous_countableHomeo_countable (X := X)
  obtain ⟨a, ha⟩ := exists_surjective_nat X
  obtain ⟨U, hd, hu, hl⟩ := pieces hn a ha
  choose f hf hdiff using fun n ↦ disagree hn (U n) (hu n).1 (hu n).2 (e n)
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd hl f hf
  obtain ⟨n, rfl⟩ := he g
  obtain ⟨x, hx, hne⟩ := hdiff n
  exact hne (hg n hx).symm

/-- Countable strongly locally homogeneous Hausdorff spaces with countably many
homeomorphisms are finite. -/
theorem finite_of_countable_slh_countableHomeo (X : Type*) [TopologicalSpace X]
    [T2Space X] [StronglyLocallyHomogeneousSpace X] [Countable X]
    [CountableHomeomorphismGroup X] : Finite X := by
  suffices DiscreteTopology X from discrete_countableHomeo_finite
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  by_contra hp
  obtain ⟨W, hw, hpw, -, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out p univ isOpen_univ (mem_univ _)
  have hn (x : X) (hx : x ∈ W) : ¬ IsOpen ({x} : Set X) := by
    obtain ⟨f, hf, -⟩ := hm p hpw x hx
    intro ho
    rw [← hf] at ho
    exact hp (by simpa [Set.preimage_singleton] using ho.preimage f.continuous)
  obtain ⟨U, hd, ht, hu⟩ := exists_locally_finite_pieces W hw ⟨p, hpw⟩ hn
  choose q hq using fun n ↦ (hu n).2.1
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat (X ≃ₜ X)
  have step (n : ℕ) : ∃ f : X ≃ₜ X, (∀ x, x ∉ U n → f x = x) ∧ f (q n) ≠ e n (q n) := by
    by_cases h : e n (q n) = q n
    · obtain ⟨f, hf, hr⟩ := exists_local_nonreturn (q n) (hn _ ((hu n).2.2 (hq n)))
        (U n) ((hu n).1.mem_nhds (hq n)) 1
      exact ⟨f, hf, by rw [h]; exact hr 1 Nat.zero_lt_one le_rfl⟩
    · exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, Ne.symm h⟩
  choose f hf hr using step
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd ht f hf
  obtain ⟨n, rfl⟩ := he g
  exact hr n (hg n (hq n)).symm

end TopologyByExample.HomeoGroups
