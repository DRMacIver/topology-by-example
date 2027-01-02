/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Parameters
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Uniform cutoffs for membership tests

Every row of a matrix of sets contains each parameter only finitely
often. A single choice of cutoffs must ensure that each parameter
is absent from all the tails of all but finitely many rows. This is
exactly the uniform α₁ test for the allowed class of sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Orthogonal

variable {X : Type*} {P : Set X → Prop}

/-- Uniform α₁ for membership sets in P gives uniform tails for
matrices of members of P with point-finite rows. -/
theorem OnFamilies.cutoffs (h : OnFamilies .one P)
    (V : ℕ → ℕ → Set X) (hv : ∀ i k, P (V i k))
    (he : ∀ x i, ∀ᶠ k in atTop, x ∉ V i k) :
    ∃ d : ℕ → ℕ, ∀ x, ∀ᶠ i in atTop, ∀ k ≥ d i, x ∉ V i k := by
  let A (x : X) := {p : ℕ | x ∈ V p.unpair.1 p.unpair.2}
  let := topology (range A)
  have ha := space_iff_zero.mp (h A fun _ ↦ hv _ _)
  let s (i : ℕ) := range (Nat.pair i)
  have hi (i : ℕ) : (s i).Infinite :=
    infinite_range_of_injective (fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2)
  have hs (i) : Avoids (range A) (s i) := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (he x i)
    refine ((finite_Iio N).image (Nat.pair i)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hx⟩
    simp only [A, mem_ofPred, Nat.unpair_pair] at hx
    exact ⟨m, lt_of_not_ge fun h' ↦ hN m h' hx, rfl⟩
  obtain ⟨B, -, -, -, hb, hc⟩ := ha s (fun i ↦
    ⟨to_countable _, hi i, (converges_iff _ _).mpr (hs i)⟩) nofun
  change ∀ i, (s i \ B).Finite at hc
  choose d hd using fun i ↦ (hc i).bddAbove
  refine ⟨fun i ↦ d i + 1, fun x ↦ ?_⟩
  obtain ⟨M, hM⟩ := ((converges_iff _ _).mp hb _ (mem_range_self x)).bddAbove
  filter_upwards [eventually_gt_atTop M] with i hi k hk hx
  have hm : Nat.pair i k ∈ B := by
    by_contra hn
    exact hk.not_gt (Nat.lt_succ_of_le
      ((Nat.right_le_pair i k).trans (hd i ⟨mem_range_self _, hn⟩)))
  exact hi.not_ge ((Nat.left_le_pair i k).trans (hM ⟨hm,
    by simpa only [A, mem_ofPred, Nat.unpair_pair] using hx⟩))

/-- Uniform tails suffice for cofinite capture. -/
theorem one_of_cutoffs
    (h : ∀ V : ℕ → ℕ → Set X, (∀ i k, P (V i k)) →
      (∀ x i, ∀ᶠ k in atTop, x ∉ V i k) →
      ∃ d : ℕ → ℕ, ∀ x, ∀ᶠ i in atTop, ∀ k ≥ d i, x ∉ V i k) :
    OnFamilies .one P := by
  intro A ha
  let := topology (range A)
  apply space_iff_zero.mpr
  intro s hs _
  have hfin (i) : Avoids (range A) (s i) := (converges_iff _ _).mp (hs i).2.2
  have hf (i) : Nonempty (ℕ ≃ s i) := by
    have : Infinite (s i) := (hs i).2.1.to_subtype
    exact nonempty_equiv_of_countable
  let e (i) := Classical.choice (hf i)
  let a (i k) := (e i k).val
  have hi (i) : Injective (a i) := Subtype.val_injective.comp (e i).injective
  have he (x i) : ∀ᶠ k in atTop, a i k ∉ A x := by
    rw [← Nat.cofinite_eq_atTop]
    exact ((hfin i _ (mem_range_self x)).preimage (hi i).injOn).subset
      fun k hk ↦ ⟨(e i k).property, not_not.mp hk⟩
  obtain ⟨d, hd⟩ := h (fun i k ↦ {x | a i k ∈ A x}) (fun _ _ ↦ ha _) he
  let B := ⋃ i, a i '' Ici (d i)
  have hc (i) : (s i \ B).Finite := by
    refine ((finite_Iio (d i)).image (a i)).subset ?_
    rintro m ⟨hm, hn⟩
    obtain ⟨k, hk⟩ := (e i).surjective ⟨m, hm⟩
    have heq : a i k = m := congrArg Subtype.val hk
    exact ⟨k, mem_Iio.mpr (lt_of_not_ge fun h' ↦
      hn (mem_iUnion.mpr ⟨i, k, mem_Ici.mpr h', heq⟩)), heq⟩
  refine ⟨B, iUnion_mono fun i ↦ image_subset_iff.mpr (fun k _ ↦ (e i k).property),
    to_countable _, fun h' ↦ (hs 0).2.1 (.of_sdiff (hc 0) h'),
    (converges_iff _ _).mpr ?_, hc⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hd x)
  refine ((finite_Iio N).biUnion fun i _ ↦ hfin i _ (mem_range_self x)).subset ?_
  rintro m ⟨hm, hx⟩
  obtain ⟨i, k, hk, rfl⟩ := mem_iUnion.mp hm
  exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun hi ↦ hN i hi _ hk hx, (e i k).property, hx⟩

end TopologyByExample.Alpha.Orthogonal
