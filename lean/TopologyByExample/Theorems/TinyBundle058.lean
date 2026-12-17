/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cofinite
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Theorems.ErdosInfinityFixed
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.TinyBundle023
public import TopologyByExample.Theorems.TinyBundle053
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# `TopologyByExample.Theorems.TinyBundle058`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BetaNatPermutations
section _Consolidated_001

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
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DispersionDoubleFixed
section _Consolidated_002

/-!
# Fixed-point property of the two-point double of the complete Erdős dispersion space

The two-point double `DispersionDouble.Space` is covered by two closed copies
`upper` and `lower` of the complete Erdős dispersion space `CompleteErdosInfinity`,
both sending its dispersion point `apex` to the common dispersion point `point`.
Since any continuous map from `CompleteErdosInfinity` into a `T₁` dispersion-point
space that moves the dispersion point must be constant, every continuous self-map
of `DispersionDouble.Space` has a fixed point.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.DispersionDouble

/-- Every continuous self-map of the two-point double of the complete Erdős dispersion
space has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty Space :=
  CompleteErdosInfinity.fixed_of_branches isTotallyDisconnected_compl_point
    (fun b : Bool ↦ if b then upper else lower)
    (fun b ↦ by cases b <;> [exact continuous_lower; exact continuous_upper])
    (fun b ↦ by cases b <;> [exact lower_apex; rfl])
    (fun z ↦ by
      rcases eq_upper_or_lower z with h | h
      · exact ⟨true, projection z, h.symm⟩
      · exact ⟨false, projection z, h.symm⟩)

end TopologyByExample.DispersionDouble
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SpaceProperties.ArclessDispersion
section _Consolidated_003

/-!
# TBE-OP-4923: a countable dispersion set in an arcless continuum

We prove `disproved : ¬ ImplicationPolishTotallyPathDiscCountableDispersionPunctiform`, with the
library's arcless sine-insertion continuum as witness: it is a nondegenerate compact metrizable
connected space with no nonconstant paths, so it is not punctiform. It has a countable dispersion
set. At each stage of the inverse system a countable set of unselected points separates every
connected set, first in the interval by a countable dense set of values and then inside each
inserted interval by a countable dense set of heights; unselected points have unique threads in
the inverse limit, so the union of these sets pulls back to a countable dispersion set.

The dispersion-set argument for the library's continuum, and its Lean proof, were written by
OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SpaceProperties.ArclessDispersion

open SineInsertion SineInsertionConstruction

private theorem real_cuts {X : Type*} [TopologicalSpace X] (F : Set X) (f : C(X, ℝ))
    (hi : InjOn f F) {A : Set X} (hA : A.Countable) :
    ∃ B : Set X, B.Countable ∧ B ⊆ Aᶜ ∧ IsTotallyDisconnected (F \ B) := by
  obtain ⟨T, hT, hTc, hTd⟩ :=
    ((hA.image f).dense_compl ℝ).exists_countable_dense_subset
  refine ⟨F ∩ f ⁻¹' T, ?_, ?_, ?_⟩
  · exact (show MapsTo f (F ∩ f ⁻¹' T) T from fun _ h ↦ h.2).countable_of_injOn
      (hi.mono inter_subset_left) hTc
  · exact fun x hx ha ↦ hT hx.2 (mem_image_of_mem f ha)
  · intro S hS hc x hx y hy
    have hno {a b : X} (ha : a ∈ S) (hb : b ∈ S) (hlt : f a < f b) : False := by
      obtain ⟨r, hr, har, hrb⟩ := hTd.exists_between hlt
      obtain ⟨z, hz, rfl⟩ := (hc.image f f.continuous.continuousOn).Icc_subset
        (mem_image_of_mem f ha) (mem_image_of_mem f hb) ⟨har.le, hrb.le⟩
      exact (hS hz).2 ⟨(hS hz).1, hr⟩
    exact hi (hS hx).1 (hS hy).1 <| le_antisymm
      (le_of_not_gt (hno hy hx)) (le_of_not_gt (hno hx hy))

private theorem unique_off_selected {X : Type*} [MetricSpace X] {D : Set X}
    {x y : Simultaneous D} (hx : simultaneousProjection D x ∉ D)
    (he : simultaneousProjection D x = simultaneousProjection D y) : x = y := by
  have hsub : (simultaneousProjection D ⁻¹' {simultaneousProjection D x}).Subsingleton := by
    rw [simultaneousFiber_eq_singleton D hx]
    exact subsingleton_singleton
  exact hsub (show x ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D x} from rfl)
    (show y ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D x} from he.symm)

private theorem selected_projects (n : ℕ) {x : (stage (n + 1)).carrier}
    (hx : x ∈ (stage (n + 1)).selected) : bonding n x ∈ (stage n).selected := by
  obtain ⟨d, t, _, rfl⟩ := mem_iUnion.mp hx
  exact d.property

private abbrev coord (n : ℕ) : C(Space, (stage n).carrier) :=
  SequentialInverseLimit.projection (X := fun n ↦ (stage n).carrier) bonding n

private theorem unique_thread {x y : Space} {n : ℕ} (hx : x.val n ∉ (stage n).selected)
    (he : x.val n = y.val n) : x = y := by
  have hup (m : ℕ) (hm : n ≤ m) : x.val m ∉ (stage m).selected ∧ x.val m = y.val m := by
    induction m, hm using Nat.le_induction with
    | base => exact ⟨hx, he⟩
    | succ m _ ih =>
      refine ⟨fun h ↦ ih.1 (x.property m ▸ selected_projects m h), ?_⟩
      apply unique_off_selected (D := (stage m).selected)
      · exact fun h ↦ ih.1 (x.property m ▸ h)
      · exact (x.property m).trans (ih.2.trans (y.property m).symm)
  have hdown (i k : ℕ) (h : x.val (i + k) = y.val (i + k)) : x.val i = y.val i := by
    induction k with
    | zero => exact h
    | succ k ih =>
      exact ih <| (x.property (i + k)).symm.trans
        ((congrArg (bonding (i + k)) h).trans (y.property (i + k)))
  apply Subtype.ext
  funext i
  rcases le_total n i with hi | hi
  · exact (hup i hi).2
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
    exact hdown i k he

private theorem stage_cuts (n : ℕ) :
    ∃ B : Set (stage n).carrier, B.Countable ∧ B ⊆ (stage n).selectedᶜ ∧
      IsTotallyDisconnected Bᶜ := by
  induction n with
  | zero =>
    obtain ⟨B, hBc, hB, hTd⟩ := real_cuts (X := unitInterval) univ
      ⟨Subtype.val, continuous_subtypeVal⟩ Subtype.val_injective.injOn (stage 0).countable
    refine ⟨B, hBc, hB, ?_⟩
    change IsTotallyDisconnected ((B : Set unitInterval)ᶜ)
    rw [Set.compl_eq_univ_sdiff]
    exact hTd
  | succ n ih =>
    obtain ⟨B, hBc, hB, hTd⟩ := ih
    let D := (stage n).selected
    let : Countable D := (stage n).countable.to_subtype
    let F (d : D) : Set (stage (n + 1)).carrier := bonding n ⁻¹' {d.val}
    let H (d : D) : C((stage (n + 1)).carrier, ℝ) :=
      ⟨fun z ↦ (z.val.2 d).val, continuous_subtypeVal.comp ((continuous_apply d).comp
        (continuous_snd.comp continuous_subtypeVal))⟩
    have hinj (d : D) : InjOn (H d) (F d) :=
      fun _ ha _ hb ↦ eq_of_selected_projection D ha hb
    choose E hEc hE hEt using fun d ↦ real_cuts (F d) (H d) (hinj d) (stage (n + 1)).countable
    let T := bonding n ⁻¹' B ∪ ⋃ d, E d
    refine ⟨T, ?_, ?_, ?_⟩
    · exact (hBc.preimage_of_injOn fun _ ha _ _ he ↦ unique_off_selected (hB ha) he).union
        (countable_iUnion hEc)
    · rintro z (hz | hz) hs
      · exact hB hz (selected_projects n hs)
      · obtain ⟨d, hd⟩ := mem_iUnion.mp hz
        exact hE d hd hs
    · intro S hS hc x hx y hy
      have hsingle := hTd (bonding n '' S)
        (show bonding n '' S ⊆ Bᶜ by
          rintro _ ⟨z, hz, rfl⟩ h
          exact hS hz (Or.inl h))
        (hc.image _ (bonding n).continuous.continuousOn)
      have hsame {z} (hz : z ∈ S) : bonding n z = bonding n x :=
        hsingle (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
      by_cases hsel : bonding n x ∈ D
      · let d : D := ⟨_, hsel⟩
        exact hEt d S (fun z hz ↦ ⟨hsame hz, fun he ↦
          hS hz (Or.inr (mem_iUnion.mpr ⟨d, he⟩))⟩) hc hx hy
      · exact unique_off_selected hsel (hsame hy).symm

private theorem dispersion : HasCountableDispersionSet Space := by
  choose B hBc hB hTd using stage_cuts
  refine ⟨⋃ n, coord n ⁻¹' B n, countable_iUnion fun n ↦
    (hBc n).preimage_of_injOn (fun _ ha _ _ he ↦ unique_thread (hB n ha) he), ?_⟩
  intro S hS hc x hx y hy
  apply Subtype.ext
  funext n
  apply hTd n (coord n '' S) _ (hc.image _ (coord n).continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  rintro _ ⟨z, hz, rfl⟩ h
  exact hS hz (mem_iUnion.mpr ⟨n, h⟩)

/-- The arcless hereditarily decomposable continuum has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Space :=
  dispersion

end TopologyByExample.SpaceProperties.ArclessDispersion
end

end _Consolidated_003
