/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# A cardinal bound for symmetrizable spaces of weight at most aleph one

A well ordered sequence of points whose corresponding open sets miss later
points has closed range if each open set contains a ball of the same level.
Symmetry forces any point in the closure to belong to one of those open sets.
The first such open set then isolates at most one candidate for the point.

A point which cannot be singled out by countably many membership tests on
basic opens yields such a sequence converging to it in the sense of closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Develop

universe u

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem exists_undetermined {B : Set (Set X)} [Nonempty B] (hc : #B ≤ 𝔠)
    (hx : ¬#X ≤ 𝔠) :
    ∃ x : X, ∀ F : Set B, F.Countable →
      ∃ y ≠ x, ∀ u ∈ F, (x ∈ u.val ↔ y ∈ u.val) := by
  classical
  by_contra! hn
  choose F hF hsep using hn
  choose e he using fun x ↦ countable_iff_exists_subset_range.mp (hF x)
  let code (x : X) (n : ℕ) : B × Bool := (e x n, decide (x ∈ (e x n).val))
  have hi : Function.Injective code := by
    intro x y heq
    by_contra hne
    obtain ⟨u, hu, ha⟩ := hsep x y (Ne.symm hne)
    obtain ⟨n, rfl⟩ := he x hu
    have he : e x n = e y n := congrArg Prod.fst (congrFun heq n)
    have hb : decide (x ∈ (e x n).val) = decide (y ∈ (e y n).val) :=
      congrArg Prod.snd (congrFun heq n)
    rw [← he] at hb
    rcases ha with ⟨ha, hn⟩ | ⟨ha, hn⟩ <;> simp [ha, hn] at hb
  apply hx
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0, mk_prod, lift_uzero]
  have hb : lift.{u} #Bool ≤ 𝔠 := by
    rw [mk_bool, lift_ofNat]
    exact (natCast_le_aleph0 (n := 2)).trans aleph0_le_continuum
  exact (power_le_power_right ((mul_le_mul' hc hb).trans_eq continuum_mul_self)).trans_eq
    continuum_power_aleph0

private theorem closed_range_of_uniform_balls {I : Type} [LinearOrder I] [WellFoundedLT I]
    {D : ℕ → X → Set X}
    (hs : ∀ n x y, y ∈ D n x → x ∈ D n y) (hm : ∀ x, Antitone fun n ↦ D n x)
    (hd : ∀ x y, (∀ n, y ∈ D n x) → x = y)
    (ho : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, D n x ⊆ U)
    (n : ℕ) (f : I → X) (U : I → Set X) (hu : ∀ i, IsOpen (U i))
    (hf : ∀ i, D n (f i) ⊆ U i) (he : ∀ i j, i < j → f j ∉ U i) :
    IsClosed (range f) := by
  rw [← isOpen_compl_iff, ho]
  intro z hz
  let S := {i | z ∈ U i}
  by_cases h : S.Nonempty
  · let i := wellFounded_lt.min S h
    have hi : z ∈ U i := wellFounded_lt.min_mem S h
    obtain ⟨m, hmem⟩ := (ho _).mp (hu i) z hi
    obtain ⟨k, hk⟩ := not_forall.mp (mt (hd z (f i)) fun h ↦ hz ⟨i, h.symm⟩)
    refine ⟨max n (max m k), ?_⟩
    rintro _ hy ⟨j, rfl⟩
    have hj : j ∈ S := hf j (hs n z _ (hm z (le_max_left _ _) hy))
    have hij : i ≤ j := le_of_not_gt (wellFounded_lt.not_lt_min S hj)
    rcases hij.eq_or_lt with rfl | hij
    · exact hk (hm z ((le_max_right _ _).trans (le_max_right _ _)) hy)
    · exact he i j hij (hmem (hm z ((le_max_left _ _).trans (le_max_right _ _)) hy))
  · refine ⟨n, ?_⟩
    rintro _ hy ⟨j, rfl⟩
    exact h ⟨j, hf j (hs n z _ hy)⟩

/-- A symmetrizable space with a basis of size at most ℵ₁ has size at most continuum. -/
theorem cardinal_le_continuum_of_small_basis [Symmetrizable X] {B : Set (Set X)}
    (hb : IsTopologicalBasis B) (hc : #B ≤ aleph 1) : #X ≤ 𝔠 := by
  classical
  by_contra hlarge
  have hx : Nonempty X := mk_ne_zero_iff.mp fun h ↦ hlarge (h.trans_le zero_le)
  have : Nonempty B := by
    obtain ⟨u, hu, -⟩ := hb.exists_subset_of_mem_open (mem_univ hx.some) isOpen_univ
    exact ⟨⟨u, hu⟩⟩
  have : T1Space X := t1
  obtain ⟨x, hx⟩ := exists_undetermined (hc.trans aleph_one_le_continuum) hlarge
  obtain ⟨D, _, hs, hm, hd, ho⟩ := Symmetrizable.out (X := X)
  let Good (n : ℕ) (F : Set B) (p : X × B) :=
    (∀ u ∈ F, x ∈ u.val ↔ p.1 ∈ u.val) ∧ x ∉ p.2.val ∧
      p.1 ∈ p.2.val ∧ D n p.1 ⊆ p.2.val
  have huniform : ∃ n, ∀ F : Set B, F.Countable → ∃ p, Good n F p := by
    by_contra! hn
    choose F hF hbad using hn
    obtain ⟨y, hne, hy⟩ := hx _ (countable_iUnion hF)
    obtain ⟨U, hu, hmem, hsub⟩ := hb.exists_subset_of_mem_open
      (show y ∈ ({x} : Set X)ᶜ from hne) isClosed_singleton.isOpen_compl
    obtain ⟨n, hn⟩ := (ho U).mp (hb.isOpen hu) y hmem
    exact hbad n (y, ⟨U, hu⟩) ⟨fun u h ↦ hy u (mem_iUnion.mpr ⟨n, h⟩),
      fun h ↦ hsub h rfl, hmem, hn⟩
  obtain ⟨n, hn⟩ := huniform
  obtain ⟨b⟩ : Nonempty (B ↪ OmegaOne) := lift_mk_le'.mp (by
    rwa [lift_uzero, OrdinalCardinalities.omegaOne, lift_aleph, Ordinal.lift_one])
  let e := Function.invFun b
  have he : Function.Surjective e := Function.invFun_surjective b.injective
  let tests (a : OmegaOne) (old : ∀ i, i < a → X × B) :=
    insert (e a) (range (fun i : Iio a ↦ (old i.val i.property).2))
  have ht (a old) : (tests a old).Countable := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact (countable_range _).insert _
  let p : OmegaOne → X × B := wellFounded_lt.fix fun a old ↦ (hn _ (ht a old)).choose
  have hp (a : OmegaOne) : Good n (tests a (fun i _ ↦ p i)) (p a) := by
    have hfix : p a = (hn _ (ht a (fun i _ ↦ p i))).choose := WellFounded.fix_eq _ _ _
    rw [hfix]
    exact (hn _ (ht a (fun i _ ↦ p i))).choose_spec
  have hclosed : IsClosed (range (fun a ↦ (p a).1)) := by
    refine closed_range_of_uniform_balls hs hm hd ho n _ (fun a ↦ (p a).2.val)
      (fun a ↦ hb.isOpen (p a).2.property) (fun a ↦ (hp a).2.2.2) ?_
    intro i j hij hj
    exact (hp i).2.1 (((hp j).1 _ (Or.inr ⟨⟨i, hij⟩, rfl⟩)).mpr hj)
  have hout : x ∈ (range (fun a ↦ (p a).1))ᶜ := by
    rintro ⟨a, ha⟩
    exact (hp a).2.1 (ha ▸ (hp a).2.2.1)
  obtain ⟨U, hu, hxu, hs⟩ := hb.exists_subset_of_mem_open hout hclosed.isOpen_compl
  obtain ⟨a, ha⟩ := he ⟨U, hu⟩
  have hcur := (hp a).1 _ (mem_insert (e a) _)
  rw [ha] at hcur
  exact hs (hcur.mp hxu) (mem_range_self a)

/-- Under CH a symmetrizable space of weight at most continuum has size at most continuum. -/
theorem cardinal_le_continuum_of_weight_ch [Symmetrizable X] [hw : WeightAtMostContinuum X]
    (hCH : continuum.{0} = aleph 1) : #X ≤ 𝔠 := by
  obtain ⟨B, hb, hc⟩ := hw.out
  have he : continuum.{u} = aleph 1 := by
    simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using congrArg lift.{u, 0} hCH
  exact cardinal_le_continuum_of_small_basis hb (hc.trans_eq he)

end TopologyByExample.Develop
