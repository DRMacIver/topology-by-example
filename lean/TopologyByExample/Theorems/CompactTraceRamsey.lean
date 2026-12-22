/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTraceChoices
public import TopologyByExample.Vendor.TallIdealPart01
import Mathlib.Tactic.TypeStar

/-!
# Ramsey selections for compact traces

For a sequence in a k-Menger space, single choices from positive sets
and thinning of finite blocks give positive homogeneous sets for every
colouring of pairs. The obstruction to tall analytic Ramsey ideals then
produces compact-finite subsequences inside every positive set of indices
when the family of compact traces is analytic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.compactTraces

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X}

private theorem positive_part {s : Set ℕ} (hs : s ∉ compactTraces f)
    (p : ℕ → Prop) : ∃ t ⊆ s, t ∉ compactTraces f ∧ ((∀ n ∈ t, p n) ∨ (∀ n ∈ t, ¬ p n)) := by
  by_cases h : {n ∈ s | p n} ∈ compactTraces f
  · refine ⟨{n ∈ s | ¬ p n}, fun _ hn ↦ hn.1, ?_, Or.inr fun _ hn ↦ hn.2⟩
    intro h'
    apply hs
    refine mono ?_ (union h h')
    intro x hx
    exact (em (p x)).imp (And.intro hx) (And.intro hx)
  exact ⟨{n ∈ s | p n}, fun _ hn ↦ hn.1, h, Or.inl fun _ hn ↦ hn.2⟩

private theorem cuts (g : ℕ → ℕ) :
    ∃ b : ℕ → ℕ, StrictMono b ∧ (∀ n, ∃ i, n ∈ Ico (b i) (b (i + 1))) ∧
      ∀ i n, n < b i → g n < b (i + 1) := by
  have next (m : ℕ) : ∃ l, m < l ∧ ∀ n < m, g n < l := by
    obtain ⟨k, hk⟩ := (((finite_Iio m).image g).insert m).bddAbove
    refine ⟨k + 1, Nat.lt_succ_of_le (hk (mem_insert m _)), ?_⟩
    exact fun n hn ↦ Nat.lt_succ_of_le (hk (mem_insert_of_mem _ (mem_image_of_mem _ hn)))
  choose step hstep hg using next
  let b : ℕ → ℕ := Nat.rec 0 fun _ m ↦ step m
  have hb : StrictMono b := strictMono_nat_of_lt_succ fun i ↦ hstep (b i)
  refine ⟨b, hb, ?_, fun i ↦ hg (b i)⟩
  intro n
  induction n with
  | zero => exact ⟨0, le_rfl, hstep 0⟩
  | succ n ih =>
    obtain ⟨i, h₁, h₂⟩ := ih
    rcases (Nat.succ_le_of_lt h₂).eq_or_lt with h | h
    · exact ⟨i + 1, h.ge, h.le.trans_lt (hstep (b (i + 1)))⟩
    exact ⟨i, h₁.trans (Nat.le_succ _), h⟩

/-- Every decreasing sequence of positive sets of indices has a positive
diagonal whose points after each `x` lie in the set at stage `x + 1`. -/
theorem diagonal (h : Wins .compact .fin .sequence X) (P : ℕ → Set ℕ) (hm : Antitone P)
    (hp : ∀ n, P n ∉ compactTraces f) :
    ∃ C ⊆ P 0, C ∉ compactTraces f ∧ ∀ x ∈ C, ∀ y ∈ C, x < y → y ∈ P (x + 1) := by
  have pos (n : ℕ) : {x ∈ P n | n ≤ x} ∉ compactTraces f := by
    intro hx
    apply hp n
    refine mono ?_ (union (finite _ (finite_Iio n)) hx)
    exact fun x hxp ↦ (lt_or_ge x n).imp_right (And.intro hxp)
  obtain ⟨g, hg, hu⟩ := select_of_kMenger h _ pos
  obtain ⟨b, hb, hcov, hcut⟩ := cuts g
  let F (i : ℕ) := g '' Ico (b i) (b (i + 1))
  have hf (i : ℕ) : (F i).Finite := (finite_Ico _ _).image g
  have hf' (i : ℕ) : (F i).Nonempty :=
    ⟨_, mem_image_of_mem _ (left_mem_Ico.mpr (hb (Nat.lt_succ_self i)))⟩
  have hpos : (⋃ i, F i) ∉ compactTraces f := by
    intro h'
    apply hu
    refine mono ?_ h'
    rintro _ ⟨n, rfl⟩
    obtain ⟨i, hi⟩ := hcov n
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hi⟩
  obtain ⟨a, ha, hna⟩ := select_of_blocks h.countable hf hpos F (fun _ ↦ Subset.rfl) hf'
  choose u hu' hau using ha
  have step (i j : ℕ) (hij : i + 2 ≤ j) : a i < u j := by
    rw [← hau i]
    exact (hcut _ _ (hu' i).2).trans_le ((hb.monotone hij).trans (hu' j).1)
  have col : ∃ p : ℕ, a '' {i | i % 2 = p} ∉ compactTraces f := by
    by_contra! hn
    apply hna
    refine mono ?_ (union (hn 0) (hn 1))
    rintro _ ⟨i, rfl⟩
    rcases Nat.mod_two_eq_zero_or_one i with hi | hi
    · exact Or.inl ⟨i, hi, rfl⟩
    exact Or.inr ⟨i, hi, rfl⟩
  obtain ⟨p, hcol⟩ := col
  refine ⟨_, ?_, hcol, ?_⟩
  · rintro _ ⟨i, _, rfl⟩
    rw [← hau i]
    exact hm (Nat.zero_le _) (hg (u i)).1
  rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ hij
  change i % 2 = p at hi
  change j % 2 = p at hj
  have hle : i + 2 ≤ j := by
    have hne : i ≠ j := fun he ↦ hij.ne (congrArg a he)
    have hn : ¬ j + 2 ≤ i := by
      intro hji
      apply hij.not_ge
      exact (step _ _ hji).le.trans ((hg (u i)).2.trans_eq (hau i))
    omega
  rw [← hau j]
  exact hm (step i j hle) (hg (u j)).1

/-- Compact traces in a k-Menger space have positive homogeneous subsets
for every colouring of pairs on a positive set. -/
theorem ramsey (h : Wins .compact .fin .sequence X) :
    TallIdeal.Ramsey (compactTraces f) := by
  intro s hs c
  let Pos := {t : Set ℕ // t ∉ compactTraces f}
  have thin (i : ℕ) (A : Pos) :
      ∃ B : Pos, B.val ⊆ A.val ∧ ∃ b, ∀ j ∈ B.val, c i j = b := by
    obtain ⟨B, hb, hp, hc⟩ := positive_part A.property (fun j ↦ c i j = true)
    refine ⟨⟨B, hp⟩, hb, ?_⟩
    rcases hc with hc | hc
    · exact ⟨true, hc⟩
    exact ⟨false, fun j hj ↦ Bool.eq_false_iff.mpr (hc j hj)⟩
  choose step hstep b hb using thin
  let P : ℕ → Pos := Nat.rec ⟨s, hs⟩ step
  have hm : Antitone fun i ↦ (P i).val := antitone_nat_of_succ_le fun i ↦ hstep i (P i)
  obtain ⟨C, hc, hp, hd⟩ := diagonal h _ hm (fun i ↦ (P i).property)
  obtain ⟨T, ht, ht', hc'⟩ := positive_part hp (fun i ↦ b i (P i) = true)
  refine ⟨T, ht.trans hc, ht', ?_⟩
  rcases hc' with hc' | hc'
  · exact ⟨true, fun i hi j hj hij ↦
      (hb i (P i) _ (hd i (ht hi) j (ht hj) hij)).trans (hc' i hi)⟩
  exact ⟨false, fun i hi j hj hij ↦
    (hb i (P i) _ (hd i (ht hi) j (ht hj) hij)).trans (Bool.eq_false_iff.mpr (hc' i hi))⟩

private theorem analytic_restriction
    (ha : MeasureTheory.AnalyticSet (TallIdeal.codes (compactTraces f))) (s : Set ℕ) :
    MeasureTheory.AnalyticSet (TallIdeal.codes {t | t ∩ s ∈ compactTraces f}) := by
  classical
  let mask (x : ℕ → Bool) (i : ℕ) := if i ∈ s then x i else false
  have hc : Continuous mask := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ s
    · simp only [mask, ite_eq_left hi]
      exact continuous_apply i
    simp only [mask, ite_eq_right hi]
    exact continuous_const
  have heq (x : ℕ → Bool) : TallIdeal.decode (mask x) = TallIdeal.decode x ∩ s := by
    ext i
    change (if i ∈ s then x i else false) = true ↔ x i = true ∧ i ∈ s
    by_cases hi : i ∈ s
    · rw [ite_eq_left hi, and_iff_left hi]
    rw [ite_eq_right hi]
    exact iff_of_false Bool.false_ne_true (fun h ↦ hi h.2)
  have he : TallIdeal.codes {t | t ∩ s ∈ compactTraces f} =
      mask ⁻¹' TallIdeal.codes (compactTraces f) := by
    ext x
    change TallIdeal.decode x ∩ s ∈ compactTraces f ↔ TallIdeal.decode (mask x) ∈ compactTraces f
    rw [heq]
  rw [he]
  have : PolishSpace (ℕ → Bool) := {}
  exact ha.preimage hc

/-- If the family of compact traces of a sequence in a k-Menger space is analytic,
every set of indices without a compact bound admits a sequence meeting each
compact set only finitely often. -/
theorem exists_escaping_subset (h : Wins .compact .fin .sequence X)
    (ha : MeasureTheory.AnalyticSet (TallIdeal.codes (compactTraces f)))
    {s : Set ℕ} (hs : s ∉ compactTraces f) :
    ∃ a : ℕ → ℕ, (∀ i, a i ∈ s) ∧
      ∀ K : Set X, IsCompact K → {i | f (a i) ∈ K}.Finite := by
  let I : Set (Set ℕ) := {t | t ∩ s ∈ compactTraces f}
  have law : TallIdeal.Law I := by
    refine ⟨?_, fun hst ht ↦ mono (inter_subset_inter_left s hst) ht,
      ?_, fun hf ↦ finite _ (hf.subset inter_subset_left)⟩
    · change univ ∩ s ∉ compactTraces f
      rwa [univ_inter]
    intro t u ht hu
    change (t ∪ u) ∩ s ∈ compactTraces f
    rw [union_inter_distrib_right]
    exact union ht hu
  have hr : TallIdeal.Ramsey I := by
    intro t ht c
    obtain ⟨u, hu, hup, hc⟩ := ramsey (f := f) h (t ∩ s) ht c
    refine ⟨u, hu.trans inter_subset_left, ?_, hc⟩
    change u ∩ s ∉ compactTraces f
    rwa [inter_eq_self_of_subset_left (hu.trans inter_subset_right)]
  have hn : ¬ TallIdeal.Tall I :=
    fun ht ↦ TallIdeal.noTallAnalyticRamsey ⟨I, law, ht, analytic_restriction ha s, hr⟩
  unfold TallIdeal.Tall at hn
  push Not at hn
  obtain ⟨t, ht, hbad⟩ := hn
  have hi : (t ∩ s).Infinite := fun hf ↦ hbad t Subset.rfl ht (finite _ hf)
  let e := hi.natEmbedding (t ∩ s)
  let a (i : ℕ) := (e i).val
  have hi' : Function.Injective a := Subtype.val_injective.comp e.injective
  refine ⟨a, fun i ↦ (e i).property.2, fun K hk ↦ ?_⟩
  by_contra hinf
  let A := {i | f (a i) ∈ K}
  have hA : A.Infinite := hinf
  apply hbad (a '' A) (image_subset_iff.mpr fun i _ ↦ (e i).property.1) (hA.image hi'.injOn)
  refine ⟨K, hk, image_subset_iff.mpr ?_⟩
  rintro _ ⟨⟨i, hiK, rfl⟩, _⟩
  exact hiK

end TopologyByExample.CoverGames.compactTraces
