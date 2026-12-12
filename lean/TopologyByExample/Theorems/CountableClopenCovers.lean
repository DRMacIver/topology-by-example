/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenFixedOrbit
import all TopologyByExample.Theorems.ClopenFixedOrbit
public import TopologyByExample.Theorems.CountableLocalOrder
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Clopen covers of homogeneous spaces with countable homeomorphism group

A clopen cover without a finite subcover yields a locally finite sequence of
disjoint clopen pieces. We can arrange for two points in each piece to be
separated by a clopen cut. Patching homeomorphisms that interchange such
points gives a diagonal contradiction. A finite clopen cover suffices for
the fixed-point removal argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Topology Filter Function OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [HomogeneousSpace X]

private theorem move_in_clopen {U B : Set X} (hu : IsClopen U) (hb : IsClopen B)
    {x y : X} (hx : x ∈ U) (hy : y ∈ U) (hxb : x ∈ B) (hyb : y ∉ B) :
    ∃ f : X ≃ₜ X, (∀ z ∉ U, f z = z) ∧ f x = y := by
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  let A := (U ∩ B) ∩ e ⁻¹' (U ∩ Bᶜ)
  have ha : IsClopen A := (hu.inter hb).inter ((hu.inter hb.compl).preimage e.continuous)
  have hxa : x ∈ A := ⟨⟨hx, hxb⟩, show e x ∈ U ∩ Bᶜ by rw [he]; exact ⟨hy, hyb⟩⟩
  have hd : ∀ z ∈ A, e z ∉ A := fun _ hz h ↦ hz.2.2 h.1.2
  refine ⟨clopenSwap e A ha hd, ?_, (clopenSwap_apply_of_mem _ _ _ _ hxa).trans he⟩
  intro z hz
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ hz h.1.1
  · exact fun h ↦ hz (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ U from h.2.1))

variable [CountableHomeomorphismGroup X]

/-- A choice of one clopen neighbourhood at each point has a finite subcover. -/
theorem finite_clopen_subcover (B : X → Set X) (hb : ∀ x, IsClopen (B x))
    (hm : ∀ x, x ∈ B x) : ∃ s : Finset X, univ ⊆ ⋃ i ∈ s, B i := by
  classical
  let W (s : Finset X) := ⋃ i ∈ s, B i
  have hw (s : Finset X) : IsClopen (W s) := by
    induction s using Finset.induction_on with
    | empty => simp [W, isClopen_empty]
    | @insert i s _ ih => simpa [W] using (hb i).union ih
  have hmono : Monotone W := fun _ _ h ↦ biUnion_subset_biUnion_left (fun _ hx ↦ h hx)
  by_contra! h
  have miss (s : Finset X) : ∃ x, x ∉ W s := by
    by_contra! hn
    exact h s (fun x _ ↦ hn x)
  obtain ⟨x₀, _⟩ := miss ∅
  have : Nonempty X := ⟨x₀⟩
  have := homogeneous_countableHomeo_countable (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨g, hg⟩ := exists_surjective_nat (X ≃ₜ X)
  have step (n : ℕ) (s : Finset X) : ∃ t : Finset X, s ⊆ t ∧ e n ∈ W t ∧
      ∃ f : X ≃ₜ X, (∀ z ∉ W t \ W s, f z = z) ∧ ∃ z ∈ W t \ W s, f z ≠ g n z := by
    obtain ⟨x, hx⟩ := miss s
    obtain ⟨y, hy⟩ := miss (insert x s)
    have hxy : y ∉ B x := fun h ↦ hy (mem_iUnion₂.mpr ⟨x, Finset.mem_insert_self _ _, h⟩)
    have hy' : y ∉ W s := fun h ↦ hy (hmono (Finset.subset_insert _ _) h)
    let t := insert (e n) (insert y (insert x s))
    have mem (a) (h : a ∈ t) : a ∈ W t := mem_iUnion₂.mpr ⟨a, h, hm a⟩
    have hxu : x ∈ W t \ W s := ⟨mem x (by simp [t]), hx⟩
    have hyu : y ∈ W t \ W s := ⟨mem y (by simp [t]), hy'⟩
    refine ⟨t, fun a ha ↦ by simp [t, ha], mem _ (by simp [t]), ?_⟩
    by_cases hfix : g n x = x
    · obtain ⟨f, hf, hf'⟩ := move_in_clopen ((hw t).inter (hw s).compl) (hb x) hxu hyu (hm x) hxy
      exact ⟨f, hf, x, hxu, fun h ↦ hxy ((hf'.symm.trans (h.trans hfix)).symm ▸ hm x)⟩
    exact ⟨Homeomorph.refl _, fun _ _ ↦ rfl, x, hxu, Ne.symm hfix⟩
  choose nextStep hsub hin f hf hdiff using step
  let S : ℕ → Finset X := Nat.rec ∅ nextStep
  have hs : Monotone S := monotone_nat_of_le_succ fun n ↦ hsub n (S n)
  let U (n : ℕ) := W (S (n + 1)) \ W (S n)
  have sep {i j : ℕ} (hij : i < j) : Disjoint (U i) (U j) :=
    disjoint_left.mpr fun _ hi hj ↦ hj.2 (hmono (hs hij) hi.1)
  have hd : Pairwise (Disjoint on U) :=
    fun _ _ h ↦ (lt_or_gt_of_ne h).elim sep (fun h ↦ (sep h).symm)
  have hl (x : X) : ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V := by
    obtain ⟨k, rfl⟩ := he x
    refine ⟨W (S (k + 1)), (hw _).isOpen.mem_nhds (hin k (S k)), ?_⟩
    exact (eventually_ge_atTop (k + 1)).mono fun _ h ↦
      disjoint_left.mpr fun _ hu hv ↦ hu.2 (hmono (hs h) hv)
  obtain ⟨k, hk⟩ := exists_locally_finite_patch U hd hl (fun n ↦ f n (S n)) (fun n ↦ hf n (S n))
  obtain ⟨n, rfl⟩ := hg k
  obtain ⟨x, hx, hne⟩ := hdiff n (S n)
  exact hne (hk n hx).symm

/-- A homogeneous space with countably many homeomorphisms and the homeomorphism
fixed-point property is connected. -/
theorem connected_of_countableHomeo_homogeneous_hfpp [HomeomorphismFixedPointProperty X] :
    PreconnectedSpace X := by
  classical
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_contra! h
  obtain ⟨a, ha⟩ := h.1
  obtain ⟨b, hb⟩ := nonempty_compl.mpr h.2
  have cover (x : X) : ∃ B : Set X, IsClopen B ∧ x ∈ B ∧
      ∃ g : X ≃ₜ X, ∀ y ∈ B, g y ∉ B := by
    obtain ⟨V, hv, hx, y, hy⟩ : ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ ∃ y, y ∉ V := by
      by_cases e : x ∈ U
      · exact ⟨U, hu, e, b, hb⟩
      exact ⟨Uᶜ, hu.compl, e, a, not_not.mpr ha⟩
    obtain ⟨g, rfl⟩ := HomogeneousSpace.out x y
    exact ⟨V ∩ g ⁻¹' Vᶜ, hv.inter (hv.compl.preimage g.continuous), ⟨hx, hy⟩,
      g, fun _ h₁ h₂ ↦ h₁.2 h₂.1⟩
  choose B hB hx g hg using cover
  obtain ⟨s, hs⟩ := finite_clopen_subcover B hB hx
  have aux (t : Finset X) : ∃ f : X ≃ₜ X, IsClopen {x | f x = x} ∧
      ∀ x, f x = x → ∀ i ∈ t, x ∉ B i := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Homeomorph.refl X, by simp [isClopen_univ], by simp⟩
    | @insert i t _ ih =>
      obtain ⟨f, hf, ht⟩ := ih
      obtain ⟨k, hk, hsub⟩ := remove_fixed_points f (g i) (B i) hf (hB i) (hg i)
      refine ⟨k, hk, fun x hfix j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (hsub x hfix).2
      · exact ht x (hsub x hfix).1 j hj
  obtain ⟨f, _, hf⟩ := aux s
  obtain ⟨x, hfix⟩ := HomeomorphismFixedPointProperty.out f
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact hf x hfix i hi hxi

end TopologyByExample.HomeoGroups
