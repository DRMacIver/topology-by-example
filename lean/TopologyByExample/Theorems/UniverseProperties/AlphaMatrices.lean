/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.AlphaHittingFamilies
import Mathlib.Topology.Sequences

/-!
# Countable sets and the two α properties

Let X have cardinality less than 𝔟. If every countable α₂ space is α₁, any list of 𝔟
countable subsets of X has a countable set containing 𝔟 of the entries.

For the contrapositive, write the elements of X as binary sequences, and the lists
enumerating the countable subsets as infinite binary matrices. Number all finite square
matrices. For each infinite matrix take a graph whose values are indices of its finite
truncations, chosen high enough to make the graphs unbounded. The one-point space
associated to these graphs fails α₁.

In each of countably many sets almost disjoint from every graph, pass to a sequence on
which the matrices converge entrywise. Only countably many elements of X occur as rows
of the limits. For each remaining element and each row we can avoid agreement with that
element on that row up to finitely many exceptions. There are fewer than 𝔟 such tests,
and fewer than 𝔟 graphs whose rows all occur among those of the limits. By bounding,
we can meet all the tests and avoid all those exceptional graphs simultaneously. Any
other graph is excluded by one of the row tests. This gives α₂.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha

open Cardinal Filter Set Topology CardinalCharacteristics

namespace MatrixTest

private abbrev Square := Σ k, Fin k → Fin k → Bool

private instance : Infinite Square :=
  Infinite.of_injective (fun k ↦ (⟨k, fun _ _ ↦ false⟩ : Square)) fun _ _ h ↦ congrArg Sigma.fst h

private noncomputable def num : ℕ ≃ Square :=
  (nonempty_equiv_of_countable (α := ℕ) (β := Square)).some

private abbrev Bits := ℕ → ℕ → Bool

private noncomputable def side (k : ℕ) : ℕ := (num k).1

private noncomputable def read (k i j : ℕ) : Bool :=
  if hi : i < (num k).1 then
    if hj : j < (num k).1 then (num k).2 ⟨i, hi⟩ ⟨j, hj⟩ else false
  else false

private theorem finite_side (n : ℕ) : {k | side k ≤ n}.Finite := by
  refine ((finite_Iic n).biUnion fun m _ ↦
    (finite_range fun u : Fin m → Fin m → Bool ↦ num.symm ⟨m, u⟩)).subset fun k hk ↦ ?_
  exact mem_iUnion₂.mpr ⟨(num k).1, hk, (num k).2, by simp⟩

private def agrees (i : ℕ) (z : ℕ → Bool) : Set (ℕ × ℕ) :=
  {w | w.1 ≤ w.2 ∧ ∀ j, i < side w.2 → j < side w.2 → read w.2 i j = z j}

private theorem truncation (z : Bits) (n l : ℕ) :
    ∃ k > l, ∀ i, (n, k) ∈ agrees i (z i) := by
  let cut (m : ℕ) : ℕ := num.symm ⟨m, fun i j ↦ z i j⟩
  have hcut (m : ℕ) : side (cut m) = m := by simp [side, cut]
  have hi : Function.Injective cut := fun a b h ↦ by rw [← hcut a, h, hcut]
  obtain ⟨_, ⟨m, rfl⟩, h⟩ := (infinite_range_of_injective hi).exists_gt (max n l)
  refine ⟨cut m, (le_max_right _ _).trans_lt h, fun i ↦
    ⟨(le_max_left _ _).trans h.le, fun j hi hj ↦ ?_⟩⟩
  rw [hcut] at hi hj
  have key (s : Square) (hs : s = ⟨m, fun i j ↦ z i j⟩) :
      (if h : i < s.1 then
        if h' : j < s.1 then s.2 ⟨i, h⟩ ⟨j, h'⟩ else false
      else false) = z i j := by
    subst hs
    simp [hi, hj]
  exact key _ (by simp [cut])

private theorem select {A : Set (ℕ × ℕ)} (hA : A.Infinite) :
    ∃ (B : Set (ℕ × ℕ)) (z : Bits), B ⊆ A ∧ B.Infinite ∧
      ∀ i x, x ≠ z i → (B ∩ agrees i x).Finite := by
  let w (n : ℕ) := (hA.natEmbedding A n).val
  obtain ⟨z, -, φ, hφ, hz⟩ := isSeqCompact_univ (x := fun n ↦ read (w n).2) fun _ ↦ mem_univ _
  have hinj : Function.Injective w := Subtype.val_injective.comp (hA.natEmbedding A).injective
  refine ⟨range (w ∘ φ), z, ?_, infinite_range_of_injective (hinj.comp hφ.injective),
    fun i x hx ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hA.natEmbedding A (φ n)).property
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hx
  have he : ∀ᶠ n in atTop, read (w (φ n)).2 i j = z i j :=
    (tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hz i) j)
      ((isOpen_discrete ({z i j} : Set Bool)).mem_nhds rfl)
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  refine (((finite_Iio N).image (w ∘ φ)).union ((finite_side (max i j)).biUnion fun k _ ↦
    (finite_Iic k).image fun n ↦ (n, k))).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hle, ha⟩
  by_cases hn : n < N
  · exact .inl (mem_image_of_mem _ hn)
  refine .inr (mem_iUnion₂.mpr ⟨(w (φ n)).2, ?_, (w (φ n)).1, hle, rfl⟩)
  by_contra h
  have hlt : max i j < side (w (φ n)).2 := not_le.mp h
  exact hj ((ha j ((le_max_left _ _).trans_lt hlt)
    ((le_max_right _ _).trans_lt hlt)).symm.trans (hN n (le_of_not_gt hn)))

private theorem avoid {X : Type} (hX : #X < boundingNumber)
    (e : X → ℕ → Bool) (he : Function.Injective e) (A : ℕ → Set (ℕ × ℕ))
    (hA : ∀ n, (A n).Infinite) :
    ∃ (B : ℕ → Set (ℕ × ℕ)) (D : Set X), D.Countable ∧
      (∀ n, B n ⊆ A n) ∧ (∀ n, (B n).Infinite) ∧
      ∀ i x, x ∉ D → ((⋃ n, B n) ∩ agrees i (e x)).Finite := by
  choose S z hS hi hsep using fun n ↦ select (hA n)
  let D := e ⁻¹' ⋃ n, range (z n)
  have hD : D.Countable := (countable_iUnion fun n ↦ countable_range _).preimage he
  let J (p : ℕ × ↥(Dᶜ)) := agrees p.1 (e p.2)
  have hJ : #(ℕ × ↥(Dᶜ)) < boundingNumber := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt aleph0_lt_boundingNumber.le aleph0_lt_boundingNumber
      ((mk_set_le _).trans_lt hX)
  obtain ⟨F, hF, hu⟩ := exists_finite_iUnion_sdiff J hJ S fun n p ↦
    hsep n p.1 (e p.2) fun h ↦ p.2.property (mem_iUnion.mpr ⟨n, p.1, h.symm⟩)
  exact ⟨fun n ↦ S n \ F n, D, hD, fun n ↦ sdiff_subset.trans (hS n),
    fun n ↦ (hi n).sdiff (hF n), fun i x hx ↦ hu (i, ⟨x, hx⟩)⟩

end MatrixTest

open MatrixTest in
/-- Countable sets with no large sublist contained in one countable set give a countable
space with α₂ but not α₁. -/
theorem exists_two_not_one_of_countable_subsets {X : Type} (hX : #X < boundingNumber)
    (u : BoundingIndex → ℕ → X)
    (hu : ∀ D : Set X, D.Countable → #{a | range (u a) ⊆ D} < boundingNumber) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Countable Y ∧ Space .two Y ∧ ¬Space .one Y := by
  have hle : #X ≤ #(ℕ → Bool) := by simpa using hX.le.trans boundingNumber_le_continuum
  obtain ⟨e⟩ : Nonempty (X ↪ (ℕ → Bool)) := hle
  obtain ⟨f, hf⟩ := exists_indexed_unbounded
  choose k hk hk' using fun a n ↦ truncation (fun i ↦ e (u a i)) n (f a n)
  let J (a : BoundingIndex) := {w : ℕ × ℕ | w.2 = k a w.1}
  refine exists_two_not_one_of_family J (fun a n ↦ finite_singleton (k a n)) (fun g ↦ ?_)
    fun A hA hAJ ↦ ?_
  · by_contra! hb
    apply hf
    refine ⟨g, ?_⟩
    rintro _ ⟨a, rfl⟩
    obtain ⟨m, hm⟩ := hb a
    exact eventually_atTop.mpr ⟨m, fun n hn ↦
      (hk a n).le.trans (le_of_not_gt fun h ↦ hm n hn _ h rfl)⟩
  obtain ⟨B, D, hD, hB, hBi, ha⟩ := avoid hX e e.injective A hA
  obtain ⟨F, hF, hU⟩ := exists_finite_iUnion_sdiff (fun a : {a | range (u a) ⊆ D} ↦ J a)
    (hu D hD) B fun n a ↦ (hAJ n a).subset (inter_subset_inter_left _ (hB n))
  refine ⟨⋃ n, B n \ F n, iUnion_mono fun n ↦ sdiff_subset.trans (hB n), fun a ↦ ?_,
    fun n ↦ ((hBi n).sdiff (hF n)).mono fun w (hw : w ∈ B n \ F n) ↦
      ⟨hB n hw.1, mem_iUnion.mpr ⟨n, hw⟩⟩⟩
  by_cases h : range (u a) ⊆ D
  · exact hU ⟨a, h⟩
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := not_subset.mp h
  refine (ha i (u a i) hi).subset ?_
  rintro ⟨n, l⟩ ⟨hw, he⟩
  change l = k a n at he
  subst l
  exact ⟨iUnion_mono (fun n ↦ sdiff_subset (s := B n) (t := F n)) hw, hk' a n i⟩

end TopologyByExample.Alpha
