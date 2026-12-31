/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
import TopologyByExample.Theorems.SlhStabilizers
import Mathlib.Tactic.NormNum

/-!
# Local motions and stabilizers

In a strongly locally homogeneous space the indistinguishability class of
a point is open if its stabilizer fixes its whole orbit. This controls
both trivial point stabilizers and abelian homeomorphism groups.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.LocalMotions

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem isolated [StronglyLocallyHomogeneousSpace X] {x y : X}
    (h : ∀ g : X ≃ₜ X, g x = x → g y = y) {U : Set X} (hu : IsOpen U)
    (hy : y ∈ U) (hx : x ∉ U) : IsOpen ({y} : Set X) := by
  obtain ⟨V, hv, hyv, hs, ht⟩ := StronglyLocallyHomogeneousSpace.out y U hu hy
  have he : V = {y} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr hyv)
    obtain ⟨g, hg, hg'⟩ := ht y hyv z hz
    exact hg.symm.trans (h g (hg' x (fun hxv ↦ hx (hs hxv))))
  rwa [← he]

/-- If the point stabilizer fixes the orbit pointwise, the class of points
indistinguishable from the given point is open. -/
theorem open_class [StronglyLocallyHomogeneousSpace X] (x : X)
    (h : ∀ g : X ≃ₜ X, g x = x → ∀ e : X ≃ₜ X, g (e x) = e x) :
    IsOpen {y : X | Inseparable y x} := by
  by_cases hx : IsOpen ({x} : Set X)
  · have he : {y : X | Inseparable y x} = {x} := by
      refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr (.refl _))
      exact (Inseparable.mem_open_iff hy hx).mpr rfl
    rwa [he]
  have hs (e : X ≃ₜ X) : x ⤳ e x := by
    refine specializes_iff_forall_open.mpr fun U hu he ↦ ?_
    by_contra hn
    have ho := isolated (fun g hg ↦ h g hg e) hu he hn
    exact hx (by simpa only [image_singleton, e.symm_apply_apply] using e.symm.isOpenMap _ ho)
  let O := {y : X | ∃ e : X ≃ₜ X, e x = y}
  have ho : IsOpen O := HomeoGroups.slh_openOrbits.out x
  have he : O = {y : X | Inseparable y x} := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨e, rfl⟩
      have ht : e x ⤳ x := by simpa only [e.apply_symm_apply] using (hs e.symm).map e.continuous
      exact ht.antisymm (hs e)
    intro y hy
    exact (Inseparable.mem_open_iff hy ho).mpr ⟨Homeomorph.refl X, rfl⟩
  rwa [← he]

/-- A trivial stabilizer in a strongly locally homogeneous T₀ space forces discreteness,
where two other points could be exchanged. -/
theorem nontrivial_stabilizers (h3 : 3 ≤ #X) [StronglyLocallyHomogeneousSpace X] [T0Space X] :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  by_contra! h
  have hx : IsOpen ({x} : Set X) := by
    simpa only [inseparable_iff_eq, ofPred_eq_eq_singleton] using
      open_class x (fun g hg e ↦ by rw [h g hg]; rfl)
  have : DiscreteTopology X := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun y ↦ ?_
    obtain ⟨U, hu, hy, -, ht⟩ := StronglyLocallyHomogeneousSpace.out y univ isOpen_univ trivial
    by_cases hxu : x ∈ U
    · obtain ⟨e, he, -⟩ := ht x hxu y hy
      simpa only [image_singleton, he] using e.isOpenMap _ hx
    exact isolated (fun g hg ↦ by rw [h g hg]; rfl) hu hy hxu
  obtain ⟨e, he, hn⟩ := SlhStabilizers.nontrivial_point_stabilizers h3 x
  exact hn (h e he)

private theorem partition_bound {Y : Type u} [TopologicalSpace Y] [DiscreteTopology Y]
    [AbelianHomeomorphismGroup X] {m : Y → Cardinal.{u}} {p : X → Y}
    (h : IndiscreteFibres m p) : #X ≤ 4 := by
  classical
  obtain ⟨hc, hp⟩ := h.abelian_iff.mp inferInstance
  let swap (a b : Y) := HomeoGroups.discreteHomeomorph (Equiv.swap a b)
  have good {a b : Y} (he : m a = m b) (z : Y) : m z = m (swap a b z) :=
    (Equiv.apply_swap_eq_self he z).symm
  let S := {x : X | m (p x) = 1}
  have hs : #S ≤ 2 := by
    let f (a : S) := p a.val
    have hf (a : S) : m (f a) = 1 := a.property
    have hi : Function.Injective f := by
      intro a b he
      have := (h.singleton_iff (f b)).mp (hf b)
      have heq := Subsingleton.elim (⟨a.val, he⟩ : {x // p x = f b}) ⟨b.val, rfl⟩
      exact Subtype.ext (congrArg (fun z : {x // p x = f b} ↦ z.val) heq)
    rcases subsingleton_or_nontrivial S with hS | hS
    · exact (le_one_iff_subsingleton.mpr hS).trans (by norm_num)
    obtain ⟨a, b, hab⟩ := exists_pair_ne S
    refine ((mk_eq_two_iff' a).mpr ⟨b, hab.symm, fun c hca ↦ ?_⟩).le
    by_contra hcb
    have he := DFunLike.congr_fun (hc (swap (f a) (f b)) (swap (f a) (f c))
      (good ((hf a).trans (hf b).symm)) (good ((hf a).trans (hf c).symm))) (f a)
    change Equiv.swap (f a) (f c) (Equiv.swap (f a) (f b) (f a)) =
      Equiv.swap (f a) (f b) (Equiv.swap (f a) (f c) (f a)) at he
    simp only [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne (hi.ne hab.symm)
      (hi.ne (Ne.symm hcb)), Equiv.swap_apply_of_ne_of_ne (hi.ne hca) (hi.ne hcb)] at he
    exact hcb (hi he.symm)
  have ht : #(Sᶜ : Set X) ≤ 2 := by
    rcases eq_empty_or_nonempty Sᶜ with he | ⟨a, ha⟩
    · rw [he]
      simp
    obtain ⟨ha₂, hfix⟩ := hp (p a) ha
    have hs' : Sᶜ ⊆ {x | p x = p a} := by
      intro b hb
      have he := hfix (swap (p a) (p b)) (good (ha₂.trans (hp (p b) hb).1.symm))
      exact (Equiv.swap_apply_left (p a) (p b)).symm.trans he
    exact (mk_le_mk_of_subset hs').trans_eq ((h.size _).trans ha₂)
  calc
    #X = #(S ∪ Sᶜ : Set X) := by rw [union_compl_self, mk_univ]
    _ ≤ #S + #(Sᶜ : Set X) := mk_union_le _ _
    _ ≤ 2 + 2 := add_le_add hs ht
    _ = 4 := by norm_num

/-- There are at most two singleton fibres and at most one two-point fibre. -/
theorem cardinal_le_four [AbelianHomeomorphismGroup X] [StronglyLocallyHomogeneousSpace X] :
    #X ≤ 4 := by
  have : DiscreteTopology (SeparationQuotient X) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun a ↦ ?_
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk a
    apply SeparationQuotient.isQuotientMap_mk.isOpen_preimage.mp
    have he : SeparationQuotient.mk ⁻¹' {SeparationQuotient.mk x} =
        {y | Inseparable y x} := Set.ext fun _ ↦ SeparationQuotient.mk_eq_mk
    rw [he]
    refine open_class x fun g hg e ↦ ?_
    have hc : g (e x) = e (g x) := DFunLike.congr_fun (AbelianHomeomorphismGroup.out e g) x
    rwa [hg] at hc
  let m (a : SeparationQuotient X) := #{x : X // SeparationQuotient.mk x = a}
  exact partition_bound (p := SeparationQuotient.mk) (m := m)
    ⟨SeparationQuotient.isInducing_mk, SeparationQuotient.surjective_mk, fun _ ↦ rfl⟩

/-- A strongly locally homogeneous space with abelian homeomorphism group is finite. -/
theorem finite [AbelianHomeomorphismGroup X] [StronglyLocallyHomogeneousSpace X] : Finite X :=
  mk_lt_aleph0_iff.mp (cardinal_le_four.trans_lt ofNat_lt_aleph0)

end TopologyByExample.LocalMotions
