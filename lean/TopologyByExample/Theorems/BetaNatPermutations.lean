/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cofinite
public import TopologyByExample.Theorems.BetaNatRemainder
public import TopologyByExample.Theorems.StoneCechClosedCopies

/-!
# Maps of `ℕ` acting on the remainder `ℕ*`

A permutation `π` of `ℕ` induces the autohomeomorphism `U ↦ π(U)` of the remainder `ℕ*`
(`permHomeo`). Two maps `f, f' : ℕ → ℕ` that induce the same map on all free ultrafilters agree
off a finite set (`finite_ne_of_map_eq`); this rests on the fact that an infinite set on which
`f` and `f'` never agree contains an infinite subset on which their images are disjoint
(`exists_infinite_subset_image_disjoint`). A map `σ` that changes a three-colouring of `ℕ`
moves every ultrafilter (`map_ne_self_of_coloring`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.BetaNatPerm

open TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- The image of a free ultrafilter under a permutation of `ℕ` is free. -/
theorem isFree_map_perm (π : Equiv.Perm ℕ) {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) :
    IsFreeUltrafilter (U.map π) := by
  intro s hs
  rw [Ultrafilter.mem_coe, Ultrafilter.mem_map]
  refine hU ?_
  rw [Filter.mem_cofinite, ← Set.preimage_compl]
  exact (Filter.mem_cofinite.1 hs).preimage π.injective.injOn

/-- A permutation of `ℕ` induces an autohomeomorphism of `ℕ*`. -/
noncomputable def permHomeo (π : Equiv.Perm ℕ) : BetaNatRemainder ≃ₜ BetaNatRemainder where
  toFun U := ⟨U.val.map π, isFree_map_perm π U.property⟩
  invFun U := ⟨U.val.map π.symm, isFree_map_perm π.symm U.property⟩
  left_inv U := Subtype.ext (by
    change (U.val.map π).map π.symm = U.val
    rw [Ultrafilter.map_map, Equiv.symm_comp_self, Ultrafilter.map_id])
  right_inv U := Subtype.ext (by
    change (U.val.map π.symm).map π = U.val
    rw [Ultrafilter.map_map, Equiv.self_comp_symm, Ultrafilter.map_id])
  continuous_toFun :=
    ((StoneCechNaturals.continuous_map_nat π).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun :=
    ((StoneCechNaturals.continuous_map_nat π.symm).comp continuous_subtypeVal).subtype_mk _

@[simp] theorem permHomeo_val (π : Equiv.Perm ℕ) (U : BetaNatRemainder) :
    (permHomeo π U).val = U.val.map π := rfl

/-- Iterates of the autohomeomorphism induced by a permutation are induced by the iterates. -/
theorem permHomeo_iterate_val (π : Equiv.Perm ℕ) (k : ℕ) (U : BetaNatRemainder) :
    ((⇑(permHomeo π))^[k] U).val = U.val.map (⇑π)^[k] := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', permHomeo_val, ih, Ultrafilter.map_map,
      Function.iterate_succ']

/-- Every infinite set belongs to some free ultrafilter. -/
theorem exists_mem_of_infinite {D : Set ℕ} (hD : D.Infinite) :
    ∃ U : BetaNatRemainder, D ∈ U.val := by
  have := hD.cofinite_inf_principal_neBot
  refine ⟨⟨Ultrafilter.of (cofinite ⊓ 𝓟 D), ?_⟩, ?_⟩
  · exact (Ultrafilter.of_le _).trans inf_le_left
  · exact Ultrafilter.of_le _ (Filter.mem_inf_of_right (mem_principal_self D))

/-- Every infinite set has an infinite subset on which a given map is constant or injective. -/
theorem exists_infinite_const_or_injOn (g : ℕ → ℕ) {D : Set ℕ} (hD : D.Infinite) :
    ∃ D' ⊆ D, D'.Infinite ∧ ((∃ c, ∀ d ∈ D', g d = c) ∨ InjOn g D') := by
  by_cases hr : (g '' D).Finite
  · by_contra hcon
    refine hD (Set.Finite.subset (hr.biUnion fun c _ => ?_ : (⋃ c ∈ g '' D, D ∩ g ⁻¹' {c}).Finite)
      fun d hd => mem_iUnion₂.2 ⟨g d, mem_image_of_mem g hd, hd, rfl⟩)
    by_contra hinf
    exact hcon ⟨D ∩ g ⁻¹' {c}, inter_subset_left, hinf, Or.inl ⟨c, fun d hd => hd.2⟩⟩
  · obtain ⟨T, hTD, hinj, himg⟩ := (Set.surjOn_image g D).exists_subset_injOn_image_eq
    refine ⟨T, hTD, ?_, Or.inr hinj⟩
    intro hT
    exact hr (himg ▸ hT.image g)

/-- If `f` and `f'` disagree everywhere on an infinite set `D`, there is an infinite subset
`D' ⊆ D` with `f[D']` and `f'[D']` disjoint. -/
theorem exists_infinite_subset_image_disjoint {f f' : ℕ → ℕ} {D : Set ℕ} (hD : D.Infinite)
    (hne : ∀ d ∈ D, f d ≠ f' d) :
    ∃ D' ⊆ D, D'.Infinite ∧ Disjoint (f '' D') (f' '' D') := by
  obtain ⟨D₁, hD₁D, hD₁, hf⟩ := exists_infinite_const_or_injOn f hD
  obtain ⟨D₂, hD₂D₁, hD₂, hf'⟩ := exists_infinite_const_or_injOn f' hD₁
  have hD₂D : D₂ ⊆ D := hD₂D₁.trans hD₁D
  have hfD₂ : (∃ c, ∀ d ∈ D₂, f d = c) ∨ InjOn f D₂ := by
    rcases hf with ⟨c, hc⟩ | hi
    · exact Or.inl ⟨c, fun d hd => hc d (hD₂D₁ hd)⟩
    · exact Or.inr (hi.mono hD₂D₁)
  rcases hfD₂ with ⟨c, hc⟩ | hfi
  · rcases hf' with ⟨c', hc'⟩ | hfi'
    · obtain ⟨d, hd⟩ := hD₂.nonempty
      have hcc : c ≠ c' := by
        have := hne d (hD₂D hd)
        rwa [hc d hd, hc' d hd] at this
      refine ⟨D₂, hD₂D, hD₂, Set.disjoint_left.2 ?_⟩
      rintro y ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
      exact hcc ((hc a ha).symm.trans (hab.symm.trans (hc' b hb)))
    · -- `f` constant `c`, `f'` injective: remove the (at most one) point with `f' = c`.
      have hfin : {x ∈ D₂ | f' x = c}.Finite := by
        refine Set.Subsingleton.finite fun x hx y hy => hfi' hx.1 hy.1 (hx.2.trans hy.2.symm)
      refine ⟨D₂ \ {x ∈ D₂ | f' x = c}, sdiff_subset.trans hD₂D, hD₂.sdiff hfin,
        Set.disjoint_left.2 ?_⟩
      rintro y ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
      refine hb.2 ⟨hb.1, ?_⟩
      rw [hab, hc a ha.1]
  · rcases hf' with ⟨c', hc'⟩ | hfi'
    · have hfin : {x ∈ D₂ | f x = c'}.Finite := by
        refine Set.Subsingleton.finite fun x hx y hy => hfi hx.1 hy.1 (hx.2.trans hy.2.symm)
      refine ⟨D₂ \ {x ∈ D₂ | f x = c'}, sdiff_subset.trans hD₂D, hD₂.sdiff hfin,
        Set.disjoint_left.2 ?_⟩
      rintro y ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
      refine ha.2 ⟨ha.1, ?_⟩
      rw [← hab, hc' b hb.1]
    · -- both injective on `D₂`: choose the points one at a time.
      have key : ∀ s : Finset ℕ, (∀ x ∈ s, x ∈ D₂) →
          ∃ y, y ∈ D₂ ∧ ∀ x ∈ s, x ≠ y ∧ f x ≠ f' y ∧ f' x ≠ f y := by
        intro s hs
        have h1 : {y ∈ D₂ | f y ∈ f' '' (s : Set ℕ)}.Finite := by
          refine Set.Finite.of_finite_image ((s.finite_toSet.image f').subset ?_) (hfi.mono
            (fun y hy => hy.1))
          rintro _ ⟨y, hy, rfl⟩
          exact hy.2
        have h2 : {y ∈ D₂ | f' y ∈ f '' (s : Set ℕ)}.Finite := by
          refine Set.Finite.of_finite_image ((s.finite_toSet.image f).subset ?_) (hfi'.mono
            (fun y hy => hy.1))
          rintro _ ⟨y, hy, rfl⟩
          exact hy.2
        obtain ⟨y, hyD, hy⟩ := (hD₂.sdiff ((h1.union h2).union s.finite_toSet)).nonempty
        refine ⟨y, hyD, fun x hx => ⟨fun h => hy (Or.inr (h ▸ hx)), fun h => hy (Or.inl (Or.inr
          ⟨hyD, ⟨x, hx, h⟩⟩)), fun h => hy (Or.inl (Or.inl ⟨hyD, ⟨x, hx, h⟩⟩))⟩⟩
      obtain ⟨u, hu, hr⟩ := exists_seq_of_forall_finset_exists (fun x => x ∈ D₂)
        (fun x y => x ≠ y ∧ f x ≠ f' y ∧ f' x ≠ f y) key
      have hinj : Function.Injective u := by
        intro m n hmn
        by_contra hne'
        rcases lt_or_gt_of_ne hne' with h | h
        · exact (hr m n h).1 hmn
        · exact (hr n m h).1 hmn.symm
      refine ⟨range u, by rintro _ ⟨n, rfl⟩; exact hD₂D (hu n),
        Set.infinite_range_of_injective hinj, Set.disjoint_left.2 ?_⟩
      rintro y ⟨_, ⟨m, rfl⟩, rfl⟩ ⟨_, ⟨n, rfl⟩, hmn⟩
      rcases lt_trichotomy m n with h | rfl | h
      · exact (hr m n h).2.1 hmn.symm
      · exact hne _ (hD₂D (hu m)) hmn.symm
      · exact (hr n m h).2.2 hmn

/-- Two maps `ℕ → ℕ` that induce the same map on every free ultrafilter agree off a finite
set. -/
theorem finite_ne_of_map_eq {f f' : ℕ → ℕ}
    (h : ∀ U : BetaNatRemainder, U.val.map f = U.val.map f') : {n | f n ≠ f' n}.Finite := by
  by_contra hinf
  obtain ⟨D', hD'D, hD', hdisj⟩ := exists_infinite_subset_image_disjoint hinf (fun d hd => hd)
  obtain ⟨U, hU⟩ := exists_mem_of_infinite hD'
  have h1 : f '' D' ∈ U.val.map f := by
    rw [Ultrafilter.mem_map]
    exact mem_of_superset hU (subset_preimage_image f D')
  have h2 : f' '' D' ∈ U.val.map f' := by
    rw [Ultrafilter.mem_map]
    exact mem_of_superset hU (subset_preimage_image f' D')
  rw [h U] at h1
  exact (U.val.map f').empty_notMem
    (by simpa [disjoint_iff_inter_eq_empty.1 hdisj] using Filter.inter_mem h1 h2)

/-- If `σ` changes a three-colouring of `ℕ` at every point, it moves every ultrafilter. -/
theorem map_ne_self_of_coloring {σ : ℕ → ℕ} (c : ℕ → Fin 3) (hc : ∀ n, c (σ n) ≠ c n)
    (U : Ultrafilter ℕ) : U.map σ ≠ U := by
  intro hU
  obtain ⟨i, hi⟩ := Ultrafilter.eq_pure_of_finite (U.map c)
  have hA : c ⁻¹' {i} ∈ U := by
    have : ({i} : Set (Fin 3)) ∈ U.map c := by rw [hi]; exact mem_pure.2 rfl
    exact Ultrafilter.mem_map.1 this
  have hB : σ ⁻¹' (c ⁻¹' {i}) ∈ U := by
    have h' : c ⁻¹' {i} ∈ U.map σ := by rw [hU]; exact hA
    exact Ultrafilter.mem_map.1 h'
  obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hA hB)
  exact hc n (by simp only [mem_preimage, mem_singleton_iff] at hn1 hn2; rw [hn1, hn2])

end TopologyByExample.BetaNatPerm
