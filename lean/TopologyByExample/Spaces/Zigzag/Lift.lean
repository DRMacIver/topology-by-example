/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
public import TopologyByExample.Theorems.SingularHomologyBase
import TopologyByExample.Spaces.PointStar
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Lifting classes to vertex copies in a zigzag

A compact support for a homology class meets only boundedly many levels.
Successively folding a vertex copy onto its outgoing edge and then onto
the next vertex copy moves the class to any sufficiently late level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function CategoryTheory

namespace TopologyByExample.Zigzag

variable {X : Type} [TopologicalSpace X] (f : C(X, X))

private def height : Zigzag f → ℤ
  | v i _ | e i _ => i

private def star (a : ℤ) : Set (Zigzag f) := {z | match z with
  | v i _ => i = a
  | e i _ => i = a ∨ i + 1 = a}

private theorem star_open (a : ℤ) : IsOpen (star f a) := by
  refine ⟨fun i ↦ ?_, fun i ↦ ?_, fun _ _ h ↦ .inl h, fun _ _ h ↦ .inr h⟩
  · by_cases h : i = a <;> simp [star, preimage, h]
  · by_cases h : i = a ∨ i + 1 = a <;> simp [star, preimage, h]

private theorem compact_bounds (K : Set (Zigzag f)) (hk : IsCompact K) :
    ∃ n : ℕ, ∀ z ∈ K, -(n : ℤ) < height f z ∧ height f z < n := by
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover (star f) (star_open f) (by
    rintro (⟨i, x⟩ | ⟨i, x⟩) _
    · exact mem_iUnion.mpr ⟨i, rfl⟩
    · exact mem_iUnion.mpr ⟨i, Or.inl rfl⟩)
  obtain ⟨a, ha⟩ := F.finite_toSet.bddBelow
  obtain ⟨b, hb⟩ := F.finite_toSet.bddAbove
  refine ⟨(-a).toNat + b.toNat + 2, fun z hz ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hF hz)
  have hlo : a ≤ i := ha hi
  have hhi : i ≤ b := hb hi
  cases z <;> simp only [star, mem_ofPred_eq, height] at h ⊢ <;> omega

private def target (a : ℤ) : Bool → C(X, Zigzag f)
  | false => level f a
  | true => ⟨e a, continuous_e f a⟩

private def foldMap (a : ℤ) (b : Bool) : Zigzag f → Zigzag f
  | v i x => if i ≤ a then target f a b (f^[(a - i).toNat] x) else v i x
  | e i x => if i < a then target f a b (f^[(a - i).toNat] x) else e i x

private theorem fold_continuous (a : ℤ) (b : Bool) : Continuous (foldMap f a b) := by
  refine continuous_def.mpr fun U hu ↦ ⟨fun i ↦ ?_, fun i ↦ ?_, fun i x ↦ ?_, fun i x ↦ ?_⟩
  · change IsOpen {x | foldMap f a b (v i x) ∈ U}
    by_cases h : i ≤ a
    · simp only [foldMap, h, ite_true]
      exact hu.preimage ((target f a b).continuous.comp (f.continuous.iterate (a - i).toNat))
    · simp only [foldMap, h, ite_false]
      exact hu.1 i
  · change IsOpen {x | foldMap f a b (e i x) ∈ U}
    by_cases h : i < a
    · simp only [foldMap, h, ite_true]
      exact hu.preimage ((target f a b).continuous.comp (f.continuous.iterate (a - i).toNat))
    · simp only [foldMap, h, ite_false]
      exact hu.2.1 i
  · simp only [mem_preimage, foldMap]
    rcases lt_trichotomy i a with h | rfl | h
    · simp only [h, h.le, ite_true, imp_self]
    · simp only [le_refl, lt_self_iff_false, ite_true, ite_false, sub_self, Int.toNat_zero,
        iterate_zero_apply]
      cases b
      · exact hu.2.2.1 i x
      · exact id
    · rw [ite_eq_right h.not_ge, ite_eq_right h.not_gt]
      exact hu.2.2.1 i x
  · simp only [mem_preimage, foldMap]
    by_cases h : i < a
    · rw [ite_eq_left (show i + 1 ≤ a by omega), ite_eq_left h,
        show (a - i).toNat = (a - (i + 1)).toNat + 1 by omega, iterate_succ_apply]
      exact id
    · rw [ite_eq_right (show ¬i + 1 ≤ a by omega), ite_eq_right h]
      exact hu.2.2.2 i x

private def foldAt (a : ℤ) (b : Bool) : C(Zigzag f, Zigzag f) :=
  ⟨foldMap f a b, fold_continuous f a b⟩

private theorem fold_left (a : ℤ) : (foldAt f a true).Homotopic (foldAt f a false) := by
  apply SpecializationContractions.homotopic_of_specializes
  intro z
  change foldMap f a true z ⤳ foldMap f a false z
  cases z <;> simp only [foldMap] <;> split <;> first | exact left f _ _ | exact specializes_rfl

private theorem fold_right (a : ℤ) : (foldAt f a true).Homotopic (foldAt f (a + 1) false) := by
  apply SpecializationContractions.homotopic_of_specializes
  intro z
  change foldMap f a true z ⤳ foldMap f (a + 1) false z
  have step (i : ℤ) (x : X) (h : i ≤ a) :
      target f a true (f^[(a - i).toNat] x) ⤳
        target f (a + 1) false (f^[(a + 1 - i).toNat] x) := by
    rw [show (a + 1 - i).toNat = (a - i).toNat + 1 by omega, iterate_succ_apply']
    exact right f _ _
  cases z with
  | v i x =>
    by_cases h : i ≤ a
    · rw [foldMap, foldMap, ite_eq_left h, ite_eq_left (show i ≤ a + 1 by omega)]
      exact step i x h
    by_cases he : i = a + 1
    · subst i
      simpa [foldMap, target, level] using specializes_refl (v (a + 1) x : Zigzag f)
    rw [foldMap, foldMap, ite_eq_right h, ite_eq_right (show ¬i ≤ a + 1 by omega)]
  | e i x =>
    by_cases h : i < a
    · rw [foldMap, foldMap, ite_eq_left h, ite_eq_left (show i < a + 1 by omega)]
      exact step i x h.le
    by_cases he : i = a
    · subst i
      simpa [foldMap, target] using step a x le_rfl
    rw [foldMap, foldMap, ite_eq_right h, ite_eq_right (show ¬i < a + 1 by omega)]

private theorem fold_homotopic {a k : ℤ} (h : a ≤ k) :
    (foldAt f a false).Homotopic (foldAt f k false) := by
  induction k, h using Int.leInduction with
  | base => exact .refl _
  | succ i _ ih => exact ih.trans ((fold_left f i).symm.trans (fold_right f i))

private theorem through_vertex {K : Set (Zigzag f)} (g : C(K, Zigzag f)) (k : ℤ)
    (h : ∀ z, ∃ x, g z = v k x) : ∃ r : C(K, X), g = (level f k).comp r := by
  choose r hr using h
  have hc : Continuous r := by
    refine continuous_def.mpr fun U hu ↦ ?_
    let V : Set (Zigzag f) := {z | match z with
      | v _ x => x ∈ U
      | e _ _ => True}
    have hv : IsOpen V :=
      ⟨fun _ ↦ hu, fun _ ↦ isOpen_univ, fun _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
    have he : r ⁻¹' U = g ⁻¹' V := by
      ext z
      rw [mem_preimage, mem_preimage, hr]
      rfl
    rw [he]
    exact hv.preimage g.continuous
  exact ⟨⟨r, hc⟩, ContinuousMap.ext hr⟩

private theorem factor {K : Set (Zigzag f)} {a k : ℤ} (hak : a ≤ k)
    (h : ∀ z ∈ K, a < height f z ∧ height f z < k) :
    ∃ r : C(K, X), (ContinuousMap.subtypeVal K).Homotopic ((level f k).comp r) := by
  let i := ContinuousMap.subtypeVal K
  have he : (foldAt f a false).comp i = i := by
    refine ContinuousMap.ext fun z ↦ ?_
    obtain ⟨z, hz⟩ := z
    have ha := (h z hz).1
    change foldMap f a false z = z
    cases z <;> simp only [foldMap, height] at ha ⊢ <;> split <;> first | rfl | omega
  have hs (z : K) : ∃ x, ((foldAt f k false).comp i) z = v k x := by
    obtain ⟨z, hz⟩ := z
    have hk := (h z hz).2
    change ∃ x, foldMap f k false z = v k x
    cases z <;> simp only [height] at hk <;> simp only [foldMap, hk, hk.le, ite_true] <;>
      exact ⟨_, rfl⟩
  obtain ⟨r, hr⟩ := through_vertex f _ k hs
  have hh := (fold_homotopic f hak).comp (ContinuousMap.Homotopic.refl i)
  rw [he, hr] at hh
  exact ⟨r, hh⟩

/-- Every singular homology class of a zigzag comes from each sufficiently
late vertex copy of the original space. -/
theorem lift_of_selfMap (R : Type) [CommRing R] (d : ℕ) (x : SingularHomology R (Zigzag f) d) :
    ∃ n : ℕ, ∀ k : ℕ, n ≤ k → ∃ y, singularHomologyMap R (level f k) d y = x := by
  obtain ⟨K, hk, z, rfl⟩ := compact_support_singularHomology R d x
  obtain ⟨n, hn⟩ := compact_bounds f K hk
  refine ⟨n, fun k h ↦ ?_⟩
  obtain ⟨r, hr⟩ := factor f (K := K) (a := -(n : ℤ)) (k := k) (by omega)
    (fun w hw ↦ ⟨(hn w hw).1, (hn w hw).2.trans_le (Int.ofNat_le.mpr h)⟩)
  refine ⟨singularHomologyMap R r d z, ?_⟩
  change (singularHomologyMap R r d ≫ singularHomologyMap R (level f k) d) z = _
  rw [← singularHomologyMap_comp, ← singularHomologyMap_congr_homotopic R hr]
  rfl

/-- Every singular homology class of the squaring zigzag comes from
each sufficiently late vertex circle. -/
theorem lift (R : Type) [CommRing R] (d : ℕ) (x : SingularHomology R (Zigzag sq) d) :
    ∃ n : ℕ, ∀ k : ℕ, n ≤ k → ∃ y, singularHomologyMap R (level sq k) d y = x :=
  lift_of_selfMap sq R d x

end TopologyByExample.Zigzag
