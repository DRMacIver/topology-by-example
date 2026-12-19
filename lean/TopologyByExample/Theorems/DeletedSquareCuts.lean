/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Set.Countable
import Mathlib.Data.Set.Pairwise.Lattice
import Mathlib.Order.OrderIsoNat
import Mathlib.Order.Zorn
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Rat.Denumerable

/-!
# An almost disjoint family separating matchings on the real line

Take a maximal almost disjoint family of countably infinite sets, each of which has only
finitely many points on one side of any cut. Since every infinite set contains a strictly
monotone sequence, the family meets every infinite set in an infinite set. In an uncountable
matching, a single rational cut separates infinitely many pairs. Apply maximality to each
coordinate in turn. The two resulting members are distinct by the cut condition.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
This file was extracted and adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function

namespace TopologyByExample.DeletedSquare

private def Thin (s : Set ℝ) : Prop :=
  s.Countable ∧ s.Infinite ∧ ∀ q : ℝ, (s ∩ Iio q).Finite ∨ (s ∩ Ioi q).Finite

private theorem thin_subset {s : Set ℝ} (hs : s.Infinite) :
    ∃ t ⊆ s, Thin t := by
  have := hs.to_subtype
  obtain ⟨u, hu⟩ := Infinite.exists_strictMono_or_strictAnti s
  let v : ℕ → ℝ := fun n ↦ u n
  have hv : StrictMono v ∨ StrictAnti v := hu.imp
    (fun h _ _ hlt ↦ h hlt) (fun h _ _ hlt ↦ h hlt)
  refine ⟨range v, range_subset_iff.mpr (fun n ↦ (u n).property), countable_range _,
    (infinite_range_iff (hv.elim StrictMono.injective StrictAnti.injective)).mpr inferInstance,
    fun q ↦ ?_⟩
  rcases hv with h | h
  · by_cases hq : ∃ n, q ≤ v n
    · obtain ⟨n, hn⟩ := hq
      left
      apply ((finite_Iic n).image v).subset
      rintro _ ⟨⟨m, rfl⟩, hm⟩
      exact ⟨m, le_of_not_gt fun he ↦ (not_lt_of_ge (hn.trans (h.monotone he.le))) hm, rfl⟩
    right
    apply finite_empty.subset
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact (hq ⟨m, le_of_lt hm⟩).elim
  · by_cases hq : ∃ n, v n ≤ q
    · obtain ⟨n, hn⟩ := hq
      right
      apply ((finite_Iic n).image v).subset
      rintro _ ⟨⟨m, rfl⟩, hm⟩
      exact ⟨m, le_of_not_gt fun he ↦ (not_lt_of_ge ((h.antitone he.le).trans hn)) hm, rfl⟩
    left
    apply finite_empty.subset
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact (hq ⟨m, le_of_lt hm⟩).elim

private def Good (A : Set (Set ℝ)) : Prop :=
  (∀ a ∈ A, Thin a) ∧ (∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a ∩ b).Finite)

private theorem exists_good : ∃ A, Maximal Good A := by
  apply zorn_subset {A | Good A}
  intro c hc hchain
  refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  · rintro a ⟨A, hA, ha⟩
    exact (show Good A from hc hA).1 _ ha
  · rintro a ⟨A, hA, ha⟩ b ⟨B, hB, hb⟩ hne
    obtain ⟨C, hC, h₁, h₂⟩ := hchain.directedOn A hA B hB
    exact (show Good C from hc hC).2 _ (h₁ ha) _ (h₂ hb) hne

private theorem meet {A : Set (Set ℝ)} (hm : Maximal Good A)
    {ι : Type} {s : Set ι} (hs : s.Infinite) {f : ι → ℝ} (hf : Injective f) :
    ∃ a : A, (s ∩ (f ⁻¹' a.val)).Infinite := by
  obtain ⟨t, ht, ht'⟩ := thin_subset (hs.image hf.injOn)
  by_contra hn
  have hfin (a : Set ℝ) (ha : a ∈ A) : (t ∩ a).Finite := by
    have h : (s ∩ (f ⁻¹' a)).Finite := not_not.mp (fun hi ↦ hn ⟨⟨a, ha⟩, hi⟩)
    apply (h.image f).subset
    rintro y ⟨hy, hya⟩
    obtain ⟨x, hx, rfl⟩ := ht hy
    exact ⟨x, ⟨hx, hya⟩, rfl⟩
  have hgood : Good (insert t A) := by
    constructor
    · rintro a (rfl | ha)
      · exact ht'
      · exact hm.1.1 a ha
    · rintro a (rfl | ha) b (rfl | hb) hne
      · exact (hne rfl).elim
      · exact hfin _ hb
      · rw [inter_comm]
        exact hfin _ ha
      · exact hm.1.2 _ ha _ hb hne
  have htA : t ∈ A := hm.2 hgood (subset_insert _ _) (mem_insert _ _)
  exact ht'.2.1 (by simpa using hfin _ htA)

/-- An almost disjoint family of countably infinite sets which separates an infinite part
of every uncountable matching into two different members. Every infinite set meets
some member infinitely often. -/
public theorem exists_family :
    ∃ A : Set (Set ℝ), (∀ a ∈ A, a.Countable ∧ a.Infinite) ∧
      (∀ a ∈ A, ∀ b ∈ A, a ≠ b → (a ∩ b).Finite) ∧
      (∀ s : Set ℝ, s.Infinite → ∃ a : A, (s ∩ a.val).Infinite) ∧
      (∀ (ι : Type) [Uncountable ι] (x y : ι → ℝ),
        Injective x → Injective y → (∀ i, x i ≠ y i) →
        ∃ a : A, ∃ b : A, a ≠ b ∧ {i | x i ∈ a.val ∧ y i ∈ b.val}.Infinite) := by
  obtain ⟨A, hA⟩ := exists_good
  refine ⟨A, fun a ha ↦ ⟨(hA.1.1 a ha).1, (hA.1.1 a ha).2.1⟩, hA.1.2,
    fun _ hs ↦ meet hA hs injective_id, ?_⟩
  intro ι _ x y hx hy hne
  let S (q : ℚ) := {i | x i < q ∧ (q : ℝ) < y i ∨ y i < q ∧ (q : ℝ) < x i}
  have : ∃ q, (S q).Infinite := by
    by_contra hn
    have h : ∀ q, (S q).Countable := fun q ↦
      (show (S q).Finite from not_not.mp fun hi ↦ hn ⟨q, hi⟩).countable
    apply (not_countable_univ (α := ι)) ((countable_iUnion h).mono ?_)
    intro i _
    rcases lt_or_gt_of_ne (hne i) with hi | hi
    · obtain ⟨q, hq⟩ := exists_rat_btwn hi
      exact mem_iUnion.mpr ⟨q, Or.inl hq⟩
    · obtain ⟨q, hq⟩ := exists_rat_btwn hi
      exact mem_iUnion.mpr ⟨q, Or.inr hq⟩
  obtain ⟨q, hq⟩ := this
  obtain ⟨a, ha⟩ := meet hA hq hx
  obtain ⟨b, hb⟩ := meet hA ha hy
  refine ⟨a, b, ?_, hb.mono (by rintro i ⟨⟨_, hi⟩, hj⟩; exact ⟨hi, hj⟩)⟩
  rintro rfl
  apply hb
  rcases (hA.1.1 a.val a.property).2.2 q with h | h
  · apply ((h.preimage hx.injOn).union (h.preimage hy.injOn)).subset
    rintro i ⟨⟨hi, hi'⟩, hi''⟩
    exact hi.elim (fun t ↦ Or.inl ⟨hi', t.1⟩) (fun t ↦ Or.inr ⟨hi'', t.1⟩)
  · apply ((h.preimage hx.injOn).union (h.preimage hy.injOn)).subset
    rintro i ⟨⟨hi, hi'⟩, hi''⟩
    exact hi.elim (fun t ↦ Or.inr ⟨hi'', t.2⟩) (fun t ↦ Or.inl ⟨hi', t.2⟩)

end TopologyByExample.DeletedSquare
