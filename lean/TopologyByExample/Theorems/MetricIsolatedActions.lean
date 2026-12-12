/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
import all TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Isolated points in spaces with few homeomorphisms

In a sequential Hausdorff space, either the isolated points are closed or
some sequence of them converges to a nonisolated point. In either case, an
infinite set of isolated points yields an infinite discrete subspace whose
permutations extend by the identity. Countability of the underlying space
also suffices, by diagonal selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

open HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X]

private theorem continuous_supported_perm {A : Set X} (ha : ∀ x ∈ A, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ A, ∀ U ∈ 𝓝 x, Aᶜ ∈ 𝓝 x ∨ (A \ U).Finite)
    (f : Equiv.Perm X) (hf : ∀ x ∉ A, f x = x) : Continuous f := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : x ∈ A
  · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp (ha _ hx), tendsto_pure_left]
    exact fun _ h ↦ mem_of_mem_nhds h
  rw [ContinuousAt, hf _ hx]
  intro U hu
  change f ⁻¹' U ∈ 𝓝 x
  rcases hb x hx U hu with h | h
  · filter_upwards [hu, h] with y hy hy'
    change f y ∈ U
    rwa [hf y hy']
  have hcl := (h.preimage f.injective.injOn).isClosed
  have hm : x ∈ (f ⁻¹' (A \ U))ᶜ := by simp [hf _ hx, hx]
  filter_upwards [hu, hcl.isOpen_compl.mem_nhds hm] with y hy hy'
  change f y ∈ U
  by_contra he
  have hn : f y ∉ A := fun h ↦ hy' ⟨h, he⟩
  apply he
  rwa [f.injective (hf _ hn)]

private theorem finite_piece [CountableHomeomorphismGroup X] {A : Set X}
    (ha : ∀ x ∈ A, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ A, ∀ U ∈ 𝓝 x, Aᶜ ∈ 𝓝 x ∨ (A \ U).Finite) : A.Finite := by
  have hd : DiscreteTopology A := by
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    have he : Subtype.val ⁻¹' {x.val} = ({x} : Set A) := by
      ext y
      exact Subtype.val_injective.eq_iff
    rw [← he]
    exact (ha x x.property).preimage continuous_subtypeVal
  let f := fun e : A ≃ₜ A ↦ extendPerm Subtype.val Subtype.val_injective e.toEquiv
  have hfix (e : A ≃ₜ A) (x : X) (hx : x ∉ A) : f e x = x := by
    simp [f, extendPerm, hx]
  let g (e : A ≃ₜ A) : X ≃ₜ X :=
    ⟨f e, continuous_supported_perm ha hb (f e) (hfix e),
      continuous_supported_perm ha hb (f e.symm) (hfix e.symm)⟩
  have hg : Function.Injective g := by
    intro e d h
    ext x
    have he := congrArg (fun u : X ≃ₜ X ↦ u x) h
    change f e x = f d x at he
    unfold f at he
    rw [extendPerm_apply, extendPerm_apply] at he
    exact he
  have := CountableHomeomorphismGroup.out (X := X)
  have : CountableHomeomorphismGroup A := ⟨hg.countable⟩
  exact Set.finite_coe_iff.mp discrete_countableHomeo_finite

/-- The isolated points form a finite set in any sequential Hausdorff space with
countably many homeomorphisms. -/
theorem finite_isolated_of_sequential_countableHomeomorphismGroup [SequentialSpace X]
    [CountableHomeomorphismGroup X] : {x : X | IsOpen ({x} : Set X)}.Finite := by
  let A := {x : X | IsOpen ({x} : Set X)}
  have hc : IsClosed A := by
    apply IsSeqClosed.isClosed
    intro u p hu ht
    by_contra hp
    have hpu : p ∉ range u := fun ⟨n, hn⟩ ↦ hp (hn ▸ hu n)
    have hr : (range u).Finite := by
      apply finite_piece
      · rintro _ ⟨n, rfl⟩
        exact hu n
      intro x hx U hU
      by_cases he : x = p
      · subst x
        right
        obtain ⟨N, hN⟩ := eventually_atTop.mp (ht hU)
        apply ((finite_lt_nat N).image u).subset
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact ⟨n, lt_of_not_ge fun h ↦ hn (hN n h), rfl⟩
      left
      have hm : x ∉ insert p (range u) := fun h ↦ h.elim he hx
      exact mem_of_superset (ht.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hm)
        (compl_subset_compl.mpr (subset_insert _ _))
    exact hpu (hr.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n))
  exact finite_piece (A := A) (fun _ h ↦ h) fun _ h _ _ ↦ .inl (hc.isOpen_compl.mem_nhds h)

/-- In particular this applies to first-countable Hausdorff spaces. -/
theorem finite_isolated_of_countableHomeomorphismGroup [FirstCountableTopology X]
    [CountableHomeomorphismGroup X] : {x : X | IsOpen ({x} : Set X)}.Finite :=
  finite_isolated_of_sequential_countableHomeomorphismGroup


/-- Every infinite set of isolated points can be thinned to miss a neighbourhood
of a prescribed point. Otherwise all its permutations extend by the identity. -/
private theorem can_thin [CountableHomeomorphismGroup X] {S : Set X}
    (hs : S.Infinite) (ho : ∀ y ∈ S, IsOpen ({y} : Set X)) (x : X) :
    ∃ U ∈ 𝓝 x, (S \ U).Infinite := by
  by_contra! h
  apply hs
  refine finite_piece ho fun y hy V hv ↦ ?_
  by_cases e : y = x
  · exact Or.inr (h _ (e ▸ hv))
  obtain ⟨A, B, ha, hb, hya, hxb, hd⟩ := t2_separation e
  left
  have hn : y ∉ S \ B := fun he ↦ hy he.1
  have hf : (S \ B).Finite := h B (hb.mem_nhds hxb)
  filter_upwards [ha.mem_nhds hya, hf.isClosed.isOpen_compl.mem_nhds hn] with z hz hn
  exact fun he ↦ hn ⟨he, fun hz' ↦ disjoint_left.mp hd hz hz'⟩

/-- In a countable Hausdorff space a diagonal sequence of isolated points can
avoid a neighbourhood of each point eventually. Its range is then closed and
discrete, so countability of the homeomorphism group rules this out. -/
theorem finite_isolated_of_countable_countableHomeomorphismGroup [Countable X]
    [CountableHomeomorphismGroup X] : {x : X | IsOpen ({x} : Set X)}.Finite := by
  let D := {x : X | IsOpen ({x} : Set X)}
  by_contra hi
  have hinf : D.Infinite := hi
  have : Nonempty X := hinf.nonempty.to_subtype.map Subtype.val
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let C := {S : Set X // S.Infinite ∧ S ⊆ D}
  have step (n : ℕ) (S : C) : ∃ T : C, T.val ⊆ S.val ∧ T.valᶜ ∈ 𝓝 (e n) := by
    obtain ⟨U, hu, h⟩ := can_thin S.property.1 (fun _ hy ↦ S.property.2 hy) (e n)
    exact ⟨⟨_, h, sdiff_subset.trans S.property.2⟩, sdiff_subset,
      mem_of_superset hu (fun _ hz h' ↦ h'.2 hz)⟩
  choose shrink hsub hout using step
  let S : ℕ → C := Nat.rec ⟨D, hinf, subset_rfl⟩ shrink
  have ha : Antitone fun n ↦ (S n).val := antitone_nat_of_succ_le fun n ↦ hsub n (S n)
  choose u hu using fun n ↦ (S n).property.1.nonempty
  have avoid (x : X) : ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, u n ∉ U := by
    obtain ⟨k, rfl⟩ := he x
    refine ⟨(S (k + 1)).valᶜ, hout k (S k), ?_⟩
    exact (eventually_ge_atTop (k + 1)).mono fun n hn h ↦ h (ha hn (hu n))
  have hr : (range u).Finite := by
    apply finite_piece
    · rintro _ ⟨n, rfl⟩
      exact (S n).property.2 (hu n)
    intro x hx _ _
    left
    obtain ⟨U, hU, ht⟩ := avoid x
    obtain ⟨N, hN⟩ := eventually_atTop.mp ht
    have hn : x ∉ u '' Iio N := fun ⟨n, _, he⟩ ↦ hx ⟨n, he⟩
    filter_upwards [hU, ((finite_lt_nat N).image u).isClosed.isOpen_compl.mem_nhds hn] with y hy hn
    rintro ⟨n, rfl⟩
    exact hn ⟨n, lt_of_not_ge fun h ↦ hN n h hy, rfl⟩
  have hh : ∀ᶠ n in atTop, ∀ x ∈ range u, u n ≠ x := by
    apply (eventually_all_finite hr).mpr
    intro x _
    obtain ⟨U, hU, ht⟩ := avoid x
    exact ht.mono fun _ hn he ↦ hn (he.symm ▸ mem_of_mem_nhds hU)
  obtain ⟨n, hn⟩ := hh.exists
  exact hn _ (mem_range_self n) rfl

end TopologyByExample
