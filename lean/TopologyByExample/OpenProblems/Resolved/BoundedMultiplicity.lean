/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Opit2Ch57To70
import Mathlib.Topology.Separation.PerfectlyNormal
import Mathlib.Order.Interval.Set.Nat
import Mathlib.Data.Nat.Pairing

/-!
# From bounded multiplicity to weak infinite-dimensionality

Test `n` closed pairs simultaneously using a cover of size `n + 1`. A
partial refinement of multiplicity at most `n` gives weights supported on
the cover, with at least one vanishing weight at each point. Marking the
interval of total weight at `n` equally spaced interior points then gives
`n` binary refinements covering everything the partial refinement covered.

This identifies the question on consecutive finite cover bounds with the
question on the `(m, n)` hierarchy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.BoundedMultiplicity

open QagtPartQ1

variable {m n : ℕ} {X : Type} [TopologicalSpace X]

private noncomputable def mark (n i : ℕ) (t : ℝ) : ℝ := i * t / (n + 1)

/-- Among at most `n` consecutive intervals of positive length, at least one
contains an interior mark strictly between its endpoints. -/
private theorem exists_mark (s : ℕ → ℝ) (hs : Monotone s) (h0 : s 0 = 0)
    (ht : 0 < s (n + 1)) (hm : ∃ j ≤ n, s j = s (j + 1)) :
    ∃ i < n, ∃ j ≤ n, s j < mark n (i + 1) (s (n + 1)) ∧
      mark n (i + 1) (s (n + 1)) < s (j + 1) := by
  classical
  let r := fun i : Fin (n + 1) ↦ mark n i (s (n + 1))
  have hr : StrictMono r := by
    intro i j hij
    have h : (i.val : ℝ) < j.val := by exact_mod_cast hij
    exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_right h ht) (by positivity)
  have hb (i : Fin (n + 1)) : r i < s (n + 1) := by
    have h : (i.val : ℝ) < n + 1 := by exact_mod_cast i.isLt
    apply (div_lt_iff₀ (by positivity : (0 : ℝ) < n + 1)).mpr
    rw [mul_comm (s _)]
    exact mul_lt_mul_of_pos_right h ht
  have hcut (i : Fin (n + 1)) :
      ∃ j : Fin (n + 1), s j ≤ r i ∧ r i < s (j.val + 1) := by
    have he : ∃ j : ℕ, r i < s (j + 1) := ⟨n, hb i⟩
    refine ⟨⟨Nat.find he, Nat.lt_succ_of_le (Nat.find_min' he (hb i))⟩, ?_, Nat.find_spec he⟩
    change s (Nat.find he) ≤ r i
    cases hj : Nat.find he with
    | zero => rw [h0]; unfold r mark; positivity
    | succ j => exact not_lt.mp (Nat.find_min he (by omega : j < Nat.find he))
  choose j hj hnext using hcut
  by_contra! hn
  have heq (i : Fin (n + 1)) : s (j i) = r i := by
    refine (hj i).eq_or_lt.resolve_right fun h ↦ ?_
    rcases i with ⟨_ | a, hlt⟩
    · have hnonneg := hs (Nat.zero_le (j ⟨0, hlt⟩).val)
      rw [h0] at hnonneg
      exact hnonneg.not_gt (by simpa [r, mark] using h)
    · exact (hnext ⟨a + 1, hlt⟩).not_ge
        (hn a (by omega) _ (Nat.le_of_lt_succ (j ⟨a + 1, hlt⟩).isLt) h)
  have hinj : Injective j := fun i k h ↦ hr.injective (by rw [← heq, ← heq, h])
  obtain ⟨t, htn, ht'⟩ := hm
  obtain ⟨i, hi⟩ := Finite.injective_iff_surjective.mp hinj ⟨t, Nat.lt_succ_of_le htn⟩
  have h := (hj i).trans_lt (hnext i)
  rw [hi] at h
  exact h.ne ht'

/-- A block of `n` functions misses at least one of `n + 1` different levels. -/
private theorem tests_cover (f : ℕ → ℝ) (n : ℕ) :
    ∃ j ≤ n, ∀ i < n, f i ≠ (j : ℝ) + 1 := by
  by_contra! h
  have hp (j : Fin (n + 1)) : ∃ i : Fin n, f i = (j.val : ℝ) + 1 := by
    obtain ⟨i, hi, he⟩ := h j (Nat.le_of_lt_succ j.isLt)
    exact ⟨⟨i, hi⟩, he⟩
  choose i hi using hp
  have hinj : Injective i := by
    intro j k he
    have he' : (j.val : ℝ) + 1 = k.val + 1 := by rw [← hi, ← hi, he]
    exact Fin.ext (by exact_mod_cast add_right_cancel he')
  exact Nat.not_succ_le_self n (by simpa using Fintype.card_le_of_injective i hinj)

/-- Combine the members of a partial refinement assigned to the same test. -/
private theorem group_refinement {U : ℕ → Set X} {V : Set (Set X)}
    (hV : ∀ v ∈ V, IsOpen v ∧ ∃ u ∈ U '' Iic n, v ⊆ u)
    (hord : ∀ x, {v ∈ V | x ∈ v}.encard ≤ n) :
    ∃ P : ℕ → Set X, (∀ j, IsOpen (P j) ∧ P j ⊆ U j) ∧
      (∀ x ∈ ⋃₀ V, ∃ j ≤ n, x ∈ P j) ∧ ∀ x, ∃ j ≤ n, x ∉ P j := by
  classical
  have pick (v : V) : ∃ j ≤ n, v.val ⊆ U j := by
    obtain ⟨_, ⟨j, hj, rfl⟩, hv⟩ := (hV _ v.property).2
    exact ⟨j, hj, hv⟩
  choose label hl hs using pick
  let P (j : ℕ) := ⋃ v : V, ⋃ _ : label v = j, v.val
  refine ⟨P, fun j ↦ ⟨isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ (hV _ v.property).1, ?_⟩,
    ?_, ?_⟩
  · exact iUnion_subset fun v ↦ iUnion_subset fun he ↦ he ▸ hs v
  · rintro x ⟨v, hv, hx⟩
    exact ⟨_, hl ⟨v, hv⟩, mem_iUnion₂.mpr ⟨⟨v, hv⟩, rfl, hx⟩⟩
  · intro x
    by_contra! h
    have hp (j : Fin (n + 1)) : ∃ v : V, label v = j ∧ x ∈ v.val :=
      by simpa only [P, mem_iUnion, exists_prop] using h j (Nat.le_of_lt_succ j.isLt)
    choose v hv hx using hp
    have hi : Injective (fun j ↦ (v j).val) := by
      intro j k he
      exact Fin.ext (by rw [← hv, ← hv, Subtype.ext he])
    have hb := (le_encard_iff_exists_fin_injective {v ∈ V | x ∈ v} (n + 1)).mpr
      ⟨_, fun j ↦ ⟨(v j).property, hx j⟩, hi⟩
    exact Nat.not_succ_le_self n (by exact_mod_cast hb.trans (hord x))

private theorem positive_weights [MetrizableSpace X] (U : Set X) (hU : IsOpen U) :
    ∃ w : C(X, ℝ), (∀ x, 0 ≤ w x) ∧ ∀ x, 0 < w x ↔ x ∈ U := by
  obtain ⟨w, hw, h⟩ := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    (inferInstance : PerfectlyNormalSpace X) _ hU.isClosed_compl
  refine ⟨w, fun x ↦ (h x).1, fun x ↦ ?_⟩
  have he : x ∉ U ↔ w x = 0 := by rw [← mem_compl_iff, hw]; rfl
  exact ⟨fun hp ↦ by_contra fun hn ↦ hp.ne' (he.mp hn),
    fun hx ↦ lt_of_le_of_ne (h x).1 fun heq ↦ he.mpr heq.symm hx⟩

/-- Convert a single partial refinement into disjoint pairs of open sets. -/
private theorem split_block [MetrizableSpace X] (f : ℕ → C(X, ℝ)) {V : Set (Set X)}
    (hV : ∀ v ∈ V, IsOpen v ∧ ∃ u ∈ (fun j : ℕ ↦
      {x | ∀ i < n, f i x ≠ j + (1 : ℝ)}) '' Iic n, v ⊆ u)
    (hord : ∀ x, {v ∈ V | x ∈ v}.encard ≤ n) :
    ∃ L H : ℕ → Set X, (∀ i, IsOpen (L i) ∧ IsOpen (H i) ∧ Disjoint (L i) (H i) ∧
        (∀ x, f i x = 0 → x ∈ L i) ∧ (∀ x, f i x = n + 2 → x ∈ H i)) ∧
      ∀ x ∈ ⋃₀ V, ∃ i < n, x ∈ L i ∪ H i := by
  obtain ⟨P, hP, hcover, hmiss⟩ := group_refinement hV hord
  choose w hw hp using fun j ↦ positive_weights _ (hP j).1
  let S (j : ℕ) (x : X) := ∑ t ∈ Finset.range j, w t x
  have hs (j : ℕ) : Continuous (S j) := by unfold S; fun_prop
  have hstep (j : ℕ) (x : X) : S (j + 1) x = S j x + w j x := Finset.sum_range_succ _ _
  have h0 (x : X) : S 0 x = 0 := by simp [S]
  have hm (x : X) : Monotone (fun j ↦ S j x) := by
    refine monotone_nat_of_le_succ fun j ↦ ?_
    rw [hstep]
    exact le_add_of_nonneg_right (hw j x)
  let r (i : ℕ) (x : X) := mark n (i + 1) (S (n + 1) x)
  have hr (i : ℕ) : Continuous (r i) :=
    (continuous_const.mul (hs _)).div_const _
  let C (i j : ℕ) := {x | S j x < r i x} ∩ {x | r i x < S (j + 1) x}
  have hc (i j : ℕ) : IsOpen (C i j) :=
    (isOpen_lt (hs _) (hr i)).inter (isOpen_lt (hr i) (hs _))
  have unique (i j k : ℕ) (x : X) (hj : x ∈ C i j) (hk : x ∈ C i k) : j = k := by
    rcases lt_trichotomy j k with h | h | h
    · exact ((hk.1.trans hj.2).not_ge (hm x h)).elim
    · exact h
    · exact ((hj.1.trans hk.2).not_ge (hm x h)).elim
  let L (i : ℕ) := {x | f i x < 1} ∪
    ⋃ j ≤ n, C i j ∩ {x | f i x < j + (1 : ℝ)}
  let H (i : ℕ) := {x | n + (1 : ℝ) < f i x} ∪
    ⋃ j ≤ n, C i j ∩ {x | j + (1 : ℝ) < f i x}
  refine ⟨L, H, fun i ↦ ⟨?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · exact (isOpen_lt (f i).continuous continuous_const).union
      (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦
        (hc i j).inter (isOpen_lt (f i).continuous continuous_const))
  · exact (isOpen_lt continuous_const (f i).continuous).union
      (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦
        (hc i j).inter (isOpen_lt continuous_const (f i).continuous))
  · refine disjoint_left.mpr ?_
    intro x hx hy
    simp only [L, H, mem_union, mem_iUnion, mem_inter_iff, mem_ofPred_eq, exists_prop] at hx hy
    rcases hx with hx | ⟨j, hj, hjx, hx⟩ <;> rcases hy with hy | ⟨k, _, hkx, hy⟩
    · linarith [Nat.cast_nonneg (α := ℝ) n]
    · linarith [Nat.cast_nonneg (α := ℝ) k]
    · linarith [show (j : ℝ) ≤ n by exact_mod_cast hj]
    · obtain rfl := unique i j k x hjx hkx
      exact hx.not_ge hy.le
  · exact fun x he ↦ Or.inl (show f i x < 1 by rw [he]; norm_num)
  · exact fun x he ↦ Or.inl (show n + (1 : ℝ) < f i x by rw [he]; linarith)
  · intro x hx
    obtain ⟨j, hj, hjx⟩ := hcover x hx
    obtain ⟨k, hk, hkx⟩ := hmiss x
    have hpos : 0 < S (n + 1) x := by
      have h₁ : 0 ≤ S j x := (h0 x) ▸ hm x (Nat.zero_le j)
      have h₂ : 0 < S (j + 1) x := by
        rw [hstep]
        exact add_pos_of_nonneg_of_pos h₁ ((hp j x).mpr hjx)
      exact h₂.trans_le (hm x (Nat.succ_le_succ hj))
    have he : S k x = S (k + 1) x := by
      rw [hstep, le_antisymm (not_lt.mp (mt (hp k x).mp hkx)) (hw k x), add_zero]
    obtain ⟨i, hi, t, ht, h₁, h₂⟩ :=
      exists_mark (fun j ↦ S j x) (hm x) (h0 x) hpos ⟨k, hk, he⟩
    have htx : x ∈ P t := by
      apply (hp t x).mp
      have h := h₁.trans h₂
      rw [hstep] at h
      exact pos_of_lt_add_right h
    refine ⟨i, hi, ?_⟩
    rcases ((hP t).2 htx i hi).lt_or_gt with h | h
    · exact Or.inl (Or.inr (mem_iUnion₂.mpr ⟨t, ht, ⟨h₁, h₂⟩, h⟩))
    · exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨t, ht, ⟨h₁, h₂⟩, h⟩))

/-- The implication needs only `n < m`, including the binary case. -/
private theorem weak_of_mnc [MetrizableSpace X] (hn : n < m)
    (h : IsMNCSpace m n X) : IsWeaklyInfiniteDimensional X := by
  intro A B hAB
  choose f hf₀ hf₁ _ using fun k ↦ exists_continuous_zero_one_of_isClosed
    (hAB k).1 (hAB k).2.1 (hAB k).2.2
  let g (k i : ℕ) : C(X, ℝ) := ((n : ℝ) + 2) • f (Nat.pair k i)
  let U (k j : ℕ) := {x | ∀ i < n, g k i x ≠ j + (1 : ℝ)}
  have ho (k j : ℕ) : IsOpen (U k j) := by
    have he : U k j = ⋂ i ∈ Iio n, {x | g k i x ≠ j + (1 : ℝ)} := by
      ext x
      simp [U]
    rw [he]
    exact (finite_Iio _).isOpen_biInter fun i _ ↦ isOpen_ne_fun (g k i).continuous continuous_const
  have hc (k : ℕ) : ⋃₀ (U k '' Iic n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj, he⟩ := tests_cover (fun i ↦ g k i x) n
    exact mem_sUnion.mpr ⟨_, ⟨j, hj, rfl⟩, he⟩
  obtain ⟨V, hv, hcover⟩ := h.2.2 (fun k ↦ U k '' Iic n) (fun k ↦
    ⟨by rintro _ ⟨j, _, rfl⟩; exact ho k j, hc k, (finite_Iic _).image _,
      (ncard_image_le (finite_Iic _)).trans (by simpa using hn)⟩)
  choose L H hsep hLH using fun k ↦ split_block (g k) (hv k).1 (hv k).2
  refine ⟨fun a ↦ L (Nat.unpair a).1 (Nat.unpair a).2,
    fun a ↦ H (Nat.unpair a).1 (Nat.unpair a).2, fun a ↦ ?_, ?_⟩
  · obtain ⟨hl, hh, hd, hA, hB⟩ := hsep (Nat.unpair a).1 (Nat.unpair a).2
    refine ⟨hl, hh, hd, fun x hx ↦ hA x ?_, fun x hx ↦ hB x ?_⟩
    · simp [g, hf₀ a hx]
    · simp [g, hf₁ a hx]
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show x ∈ ⋃ k, ⋃₀ V k by rw [hcover]; trivial)
    obtain ⟨i, _, hi⟩ := hLH k x hk
    exact (mem_iInter.mp hx (Nat.pair k i)) (by simpa using hi)

/-- On compact metrizable spaces the Smirnov and Alexandroff versions agree. -/
private theorem smirnov_iff [CompactSpace X] [MetrizableSpace X] :
    IsSmirnovWid X ↔ IsWeaklyInfiniteDimensional X := by
  constructor
  · intro h A B hAB
    obtain ⟨k, idx, hi, U, V, huv, hcov⟩ := h.2.2 A B hAB
    choose P Q hpq using fun i ↦ normal_separation (hAB i).1 (hAB i).2.1 (hAB i).2.2
    refine ⟨extend idx U P, extend idx V Q, fun i ↦ ?_, ?_⟩
    · by_cases he : ∃ j, idx j = i
      · obtain ⟨j, rfl⟩ := he
        rw [hi.extend_apply, hi.extend_apply]
        exact huv j
      · rw [extend_apply' _ _ _ he, extend_apply' _ _ _ he]
        exact ⟨(hpq i).1, (hpq i).2.1, (hpq i).2.2.2.2, (hpq i).2.2.1, (hpq i).2.2.2.1⟩
    · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
      have hh : x ∈ ⋂ j, (U j ∪ V j)ᶜ := mem_iInter.mpr fun j ↦
        by simpa only [hi.extend_apply] using mem_iInter.mp hx (idx j)
      rw [hcov] at hh
      exact hh
  · intro h
    refine ⟨inferInstance, inferInstance, fun A B hAB ↦ ?_⟩
    obtain ⟨U, V, hUV, hc⟩ := h A B hAB
    obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun i ↦ U i ∪ V i)
      (fun i ↦ (hUV i).1.union (hUV i).2.1) (by
        rw [← compl_iUnion] at hc
        have he : (⋃ i, U i ∪ V i) = univ := by
          simpa only [compl_compl, compl_empty] using congrArg (fun s : Set X ↦ sᶜ) hc
        exact he.ge)
    let N := s.sup id + 1
    refine ⟨N, Fin.val, Fin.val_injective, fun i ↦ U i, fun i ↦ V i, fun i ↦ hUV i, ?_⟩
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact mem_iInter.mp hx ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)⟩ hxi

/-- Disjoint refinements have multiplicity at most one, and conversely. -/
private theorem multiplicity_one :
    Opit2Ch57To70.IsMCSpace m X ↔ IsMNCSpace m 1 X := by
  constructor
  · rintro ⟨h₁, h₂, h⟩
    refine ⟨h₁, h₂, fun U hu ↦ ?_⟩
    obtain ⟨V, hv, hc⟩ := not_not.mp (h U hu)
    refine ⟨V, fun k ↦ ⟨(hv k).1, fun x ↦ ?_⟩, hc⟩
    rw [Nat.cast_one, encard_le_one_iff]
    rintro a b ⟨ha, hxa⟩ ⟨hb, hxb⟩
    exact of_not_not fun hne ↦ disjoint_left.mp ((hv k).2 ha hb hne) hxa hxb
  · rintro ⟨h₁, h₂, h⟩
    refine ⟨h₁, h₂, fun U hu he ↦ ?_⟩
    obtain ⟨V, hv, hc⟩ := h U hu
    refine he ⟨V, fun k ↦ ⟨(hv k).1, ?_⟩, hc⟩
    intro a ha b hb hne
    exact disjoint_left.mpr fun x hxa hxb ↦
      hne (encard_le_one_iff.mp (by simpa only [Nat.cast_one] using (hv k).2 x :
        {v ∈ V k | x ∈ v}.encard ≤ 1) a b ⟨ha, hxa⟩ ⟨hb, hxb⟩)

/-- A binary open cover gives the disjoint closed pair of complements. -/
private theorem two_of_weak [MetrizableSpace X] (h : IsWeaklyInfiniteDimensional X) :
    IsMNCSpace 2 1 X := by
  refine ⟨inferInstance, inferInstance, fun U hu ↦ ?_⟩
  rcases isEmpty_or_nonempty X with he | hne
  · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, by simp⟩, eq_univ_of_forall isEmptyElim⟩
  obtain ⟨x⟩ := hne
  have hp (k : ℕ) : ∃ a b, U k = {a, b} := by
    obtain ⟨_, hc, hf, hn⟩ := hu k
    by_cases htwo : (U k).ncard = 2
    · obtain ⟨a, b, _, hab⟩ := ncard_eq_two.mp htwo
      exact ⟨a, b, hab⟩
    rcases (ncard_le_one_iff_eq hf).mp (by omega) with he | ⟨a, ha⟩
    · have hx : x ∈ ⋃₀ U k := by rw [hc]; trivial
      simp [he] at hx
    · exact ⟨a, a, by simp [ha]⟩
  choose A B hab using hp
  have hc (k : ℕ) : A k ∪ B k = univ := by rw [← sUnion_pair, ← hab, (hu k).2.1]
  have hopen (k : ℕ) : IsOpen (A k) ∧ IsOpen (B k) :=
    ⟨(hu k).1 _ (by simp [hab]), (hu k).1 _ (by simp [hab])⟩
  obtain ⟨L, H, hlh, hcov⟩ := h (fun k ↦ (A k)ᶜ) (fun k ↦ (B k)ᶜ)
    (fun k ↦ ⟨(hopen k).1.isClosed_compl, (hopen k).2.isClosed_compl,
      by rw [disjoint_iff_inter_eq_empty, ← compl_union, hc, compl_univ]⟩)
  refine ⟨fun k ↦ {L k, H k}, fun k ↦ ⟨?_, ?_⟩, ?_⟩
  · obtain ⟨hl, hh, hd, ha, hb⟩ := hlh k
    rintro v (rfl | hv)
    · exact ⟨hl, B k, by simp [hab], fun x hx ↦
        of_not_not fun hn ↦ disjoint_left.mp hd hx (hb hn)⟩
    · obtain rfl : v = H k := hv
      exact ⟨hh, A k, by simp [hab], fun x hx ↦
        of_not_not fun hn ↦ disjoint_left.mp hd (ha hn) hx⟩
  · intro y
    rw [Nat.cast_one, encard_le_one_iff]
    rintro a b ⟨ha, hya⟩ ⟨hb, hyb⟩
    simp only [mem_insert_iff, mem_singleton_iff] at ha hb
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    · rfl
    · exact (disjoint_left.mp (hlh k).2.2.1 hya hyb).elim
    · exact (disjoint_left.mp (hlh k).2.2.1 hyb hya).elim
    · rfl
  · have he : (⋃ k, L k ∪ H k)ᶜ = ∅ := by rw [compl_iUnion]; exact hcov
    simpa only [sUnion_pair, compl_compl, compl_empty] using congrArg (fun s : Set X ↦ sᶜ) he

/-- TBE-OP-4050 and TBE-OP-1644 are equivalent. Successive improvements
starting with binary covers give all finite bounds. The multiplicity-one
case of the other assertion gives each successive improvement. -/
public theorem op4050_iff_op1644 :
    FedorchukMNCClassEqualsSWid ↔ Opit2Ch57To70.FedorchukCompactMetricMCStability := by
  constructor
  · intro h m hm X _ hc ht hX
    have hw := weak_of_mnc (by omega : 1 < m) (multiplicity_one.mp hX)
    exact multiplicity_one.mpr ((h (m + 1) 1 X le_rfl (by omega) hc ht).mpr
      (smirnov_iff.mpr hw))
  · intro h m n X _ hn hm hc ht
    refine ⟨fun hX ↦ smirnov_iff.mpr (weak_of_mnc (by omega : n < m) hX), fun hw ↦ ?_⟩
    have hstep (b : ℕ) (hb : 2 ≤ b) : Opit2Ch57To70.IsMCSpace b X := by
      induction b, hb using Nat.le_induction with
      | base => exact multiplicity_one.mpr (two_of_weak (smirnov_iff.mp hw))
      | succ b hb ih => exact h b hb X hc ht ih
    obtain ⟨h₁, h₂, hs⟩ := multiplicity_one.mp (hstep m (by omega))
    refine ⟨h₁, h₂, fun U hu ↦ ?_⟩
    obtain ⟨V, hv, hcov⟩ := hs U hu
    exact ⟨V, fun k ↦ ⟨(hv k).1, fun x ↦ ((hv k).2 x).trans (Nat.cast_le.mpr hn)⟩, hcov⟩

end TopologyByExample.OpenProblems.Resolved.BoundedMultiplicity
