/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProducts
import all TopologyByExample.Theorems.AlphaProducts
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Countable products of α₂ and α₃ spaces

At each step secure convergence in the next coordinate while retaining infinitely
many points in every row for α₂, or in infinitely many rows for α₃. For the
diagonal take a surviving row of index at least n at the nth step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)] {k : Kind}

/-- Each factor embeds in a nonempty product. -/
theorem of_pi [Nonempty (∀ i, Y i)] (h : Space k (∀ i, Y i)) (i : I) : Space k (Y i) := by
  classical
  let e := Homeomorph.piSplitAt i Y
  obtain ⟨z⟩ := ‹Nonempty (∀ i, Y i)›
  exact of_embedding (e.symm.isEmbedding.comp (isEmbedding_prodMkLeft (e z).2))

/-- Finite exceptions for each coordinate suffice for convergence in a product. -/
theorem converges_pi {A : Set (∀ i, Y i)} {x : ∀ i, Y i}
    (h : ∀ i, ∀ U ∈ 𝓝 (x i), (A \ eval i ⁻¹' U).Finite) : Converges x A := by
  intro V hv
  obtain ⟨F, C, hC, hF⟩ := isOpen_pi_iff.mp isOpen_interior x
    (mem_interior_iff_mem_nhds.mpr hv)
  refine (F.finite_toSet.biUnion (t := fun i ↦ A \ eval i ⁻¹' C i)
    fun i hi ↦ h i _ ((hC i hi).1.mem_nhds (hC i hi).2)).subset ?_
  intro y hy
  by_contra hn
  exact hy.2 (interior_subset (hF fun i hi ↦ by_contra fun he ↦
    hn (mem_iUnion₂.mpr ⟨i, hi, hy.1, he⟩)))

section

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
  {x : X} {s : ℕ → Set X}

/-- One step of the construction, retaining the required number of rows. -/
private theorem refine_rows (hk : k = .two ∨ k = .three) (hz : Space k Z) {f : X → Z}
    (hf : Continuous f) (hs : ∀ i, (s i).Countable ∧ (s i).Infinite ∧ Converges x (s i))
    (B : {B : Set X // Captures s B k}) :
    ∃ C : {C : Set X // Captures s C k}, C.val ⊆ B.val ∧
      ∀ U ∈ 𝓝 (f x), (C.val \ f ⁻¹' U).Finite := by
  have ex : ∃ e : ℕ → ℕ, Injective e ∧ (k = .two → e = id) ∧
      ∀ i, (s (e i) ∩ B.val).Infinite := by
    rcases hk with rfl | rfl
    · exact ⟨id, injective_id, fun _ ↦ rfl, B.property⟩
    have hb : {i | (s i ∩ B.val).Infinite}.Infinite := B.property
    let a := hb.natEmbedding _
    exact ⟨fun i ↦ (a i).val, Subtype.val_injective.comp a.injective,
      by simp, fun i ↦ (a i).property⟩
  obtain ⟨e, he, hid, hi⟩ := ex
  let t i := s (e i) ∩ B.val
  obtain ⟨C, hc, -, hu, hh⟩ := capture_projection (k := k)
    (hk.imp_right Or.inl) hz hf x t (fun i ↦
      ⟨(hs (e i)).1.mono inter_subset_left, hi i, fun U h ↦
        ((hs (e i)).2.2 U h).subset (sdiff_subset_sdiff inter_subset_left Subset.rfl)⟩)
  refine ⟨⟨C, ?_⟩, hc.trans (iUnion_subset fun _ ↦ inter_subset_right), hu⟩
  have sub (i) : t i ∩ C ⊆ s (e i) ∩ C := inter_subset_inter inter_subset_left Subset.rfl
  rcases hk with rfl | rfl
  · have := hid rfl
    subst e
    exact fun i ↦ (hh i).mono (sub i)
  change {i | (t i ∩ C).Infinite}.Infinite at hh
  refine (hh.image he.injOn).mono ?_
  rintro _ ⟨i, hi, rfl⟩
  exact Set.Infinite.mono (sub i) hi

end

/-- A decreasing sequence of cuts gives a single selection working for all factors. -/
theorem two_three_pi [Countable I] (hk : k = .two ∨ k = .three)
    (h : ∀ i, Space k (Y i)) : Space k (∀ i, Y i) := by
  constructor
  intro x s hs _
  rcases isEmpty_or_nonempty I with hi | hi
  · exact ((hs 0).2.1 (Set.toFinite _)).elim
  obtain ⟨a, ha⟩ := exists_surjective_nat I
  let Good := {B : Set (∀ i, Y i) // Captures s B k}
  have h0 : Captures s univ k := by
    rcases hk with rfl | rfl <;> simp only [Captures, inter_univ]
    · exact fun i ↦ (hs i).2.1
    exact all_infinite fun i ↦ (hs i).2.1
  choose step hstep hlim using fun n (B : Good) ↦
    refine_rows hk (h (a n)) (continuous_apply (a n)) hs B
  let b : ℕ → Good := Nat.rec ⟨univ, h0⟩ step
  let B (n) := (b n).val
  have hb : Antitone B := antitone_nat_of_succ_le fun n ↦ hstep n (b n)
  have rows (n : ℕ) : ∃ j ≥ n, (k = .two → j = n) ∧ (s j ∩ B (n+1)).Infinite := by
    have hcap : Captures s (B (n+1)) k := (b (n+1)).property
    rcases hk with h2 | h3
    · rw [h2] at hcap
      exact ⟨n, le_rfl, fun _ ↦ rfl, hcap n⟩
    rw [h3] at hcap
    change {i | (s i ∩ B (n+1)).Infinite}.Infinite at hcap
    obtain ⟨j, hj, hjn⟩ := hcap.exists_notMem_finite (finite_Iio n)
    exact ⟨j, not_lt.mp hjn, by simp [h3], hj⟩
  choose j hj hid hi using rows
  let A := ⋃ n, s (j n) ∩ B (n+1)
  have sub : A ⊆ ⋃ i, s i := iUnion_subset fun n ↦
    inter_subset_left.trans (subset_iUnion s _)
  have hit (n : ℕ) : (s (j n) ∩ A).Infinite :=
    (hi n).mono (subset_inter inter_subset_left
      (subset_iUnion (fun m ↦ s (j m) ∩ B (m+1)) n))
  refine ⟨A, sub, (countable_iUnion fun i ↦ (hs i).1).mono sub,
    (hit 0).mono inter_subset_right, converges_pi ?_, ?_⟩
  · intro i U hu
    obtain ⟨m, rfl⟩ := ha i
    have hf : (B (m+1) \ eval (a m) ⁻¹' U).Finite := hlim m (b m) U hu
    have hw := (continuous_apply (a m)).continuousAt.preimage_mem_nhds (x := x) hu
    refine (hf.union ((finite_Iio m).biUnion
      (t := fun n ↦ s (j n) \ eval (a m) ⁻¹' U) fun n _ ↦ (hs (j n)).2.2 _ hw)).subset ?_
    rintro y ⟨hy, hyu⟩
    obtain ⟨n, hn, hB⟩ := mem_iUnion.mp hy
    rcases lt_or_ge n m with hl | hl
    · exact .inr (mem_iUnion₂.mpr ⟨n, hl, hn, hyu⟩)
    exact .inl ⟨hb (Nat.succ_le_succ hl) hB, hyu⟩
  rcases hk with h2 | h3
  · rw [h2]
    exact fun n ↦ (hid n h2) ▸ hit n
  rw [h3]
  exact infinite_of_forall_exists_gt fun n ↦
    ⟨j (n+1), hit (n+1), lt_of_lt_of_le (Nat.lt_succ_self _) (hj _)⟩

/-- Countable products preserve α₂. -/
theorem two_pi [Countable I] (h : ∀ i, Space .two (Y i)) : Space .two (∀ i, Y i) :=
  two_three_pi (.inl rfl) h

/-- Countable products preserve α₃. -/
theorem three_pi [Countable I] (h : ∀ i, Space .three (Y i)) : Space .three (∀ i, Y i) :=
  two_three_pi (.inr rfl) h

/-- A single α₄ factor can be combined with countably many α₃ factors. -/
theorem three_pi_four_prod [Countable I] {X : Type*} [TopologicalSpace X]
    (h : ∀ i, Space .three (Y i)) (hx : Space .four X) :
    Space .four ((∀ i, Y i) × X) :=
  three_four_prod (three_pi h) hx

end TopologyByExample.Alpha
