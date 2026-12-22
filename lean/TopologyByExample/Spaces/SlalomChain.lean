/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Finset.Max

/-!
# A well-ordered unbounded chain of small slaloms

Following the slalom construction described by Borodulin-Nadzieja and Inamdar in
*Measures and slaloms*, §3, we use the first cardinal at which localization fails.
Coding finite blocks permits arbitrarily slow growth of the width bound. This makes
every smaller collection of small slaloms bounded by a small slalom, so recursion
produces the desired chain. No identification of the cardinal with a measure
invariant is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.SlalomChain

/-- A slalom has at most n values at n. -/
def Narrow (A : ℕ → Finset ℕ) : Prop := ∀ n, (A n).card ≤ n

/-- The width divided by n tends to zero. -/
def Thin (A : ℕ → Finset ℕ) : Prop := ∀ k : ℕ, ∀ᶠ n in atTop, k * (A n).card ≤ n

/-- The small slaloms. -/
abbrev SmallSlalom := {A : ℕ → Finset ℕ // Narrow A ∧ Thin A}

/-- A single slalom eventually catches each member of the family. -/
def Captured (s : Set (ℕ → ℕ)) : Prop :=
  ∃ A, Narrow A ∧ ∀ f ∈ s, ∀ᶠ n in atTop, f n ∈ A n

/-- The localization number for linear widths. -/
def κ : Cardinal := sInf {c : Cardinal | ∃ s : Set (ℕ → ℕ), ¬Captured s ∧ #s = c}

private theorem exists_family : ∃ s : Set (ℕ → ℕ), ¬Captured s ∧ #s = κ := by
  refine csInf_mem (s := {c : Cardinal | ∃ s : Set (ℕ → ℕ), ¬Captured s ∧ #s = c}) ?_
  refine ⟨_, univ, ?_, rfl⟩
  rintro ⟨A, _, h⟩
  obtain ⟨n, hn⟩ := (h (fun n ↦ (A n).sup id + 1) (mem_univ _)).exists
  exact Nat.not_succ_le_self _ (Finset.le_sup (f := id) hn)

private theorem uncountable : ℵ₀ < κ := by
  obtain ⟨s, hs, he⟩ := exists_family
  by_contra! hn
  obtain ⟨e⟩ := Cardinal.le_def s ℕ |>.mp (he.le.trans (hn.trans mk_nat.ge))
  let g : ℕ → ℕ → ℕ := Function.extend e Subtype.val 0
  refine hs ⟨fun n ↦ (Finset.range n).image (fun i ↦ g i n), fun n ↦
    Finset.card_image_le.trans (Finset.card_range n).le, ?_⟩
  intro f hf
  let x : s := ⟨f, hf⟩
  filter_upwards [eventually_gt_atTop (e x)] with n hn
  exact Finset.mem_image.mpr ⟨e x, Finset.mem_range.mpr hn,
    by rw [show g (e x) = f from e.injective.extend_apply _ _ _]⟩

private theorem capture {ι : Type} (hi : #ι < κ) (f : ι → ℕ → ℕ) :
    ∃ A, Narrow A ∧ ∀ i, ∀ᶠ n in atTop, f i n ∈ A n := by
  have hc : Captured (range f) := by
    by_contra h
    exact ((show #(range f) ≤ #ι from mk_range_le).trans_lt hi).not_ge
      (csInf_le (OrderBot.bddBelow _)
      (show #(range f) ∈ {c : Cardinal | ∃ s : Set (ℕ → ℕ), ¬Captured s ∧ #s = c} from
        ⟨_, h, rfl⟩))
  obtain ⟨A, hA, ha⟩ := hc
  exact ⟨A, hA, fun i ↦ ha _ (mem_range_self i)⟩

private theorem slow_capture {ι : Type} (hi : #ι < κ) {h : ℕ → ℕ}
    (hh : Tendsto h atTop atTop) (f : ι → ℕ → Finset ℕ) :
    ∃ A : ℕ → Finset (Finset ℕ), (∀ n, (A n).card ≤ h n) ∧
      ∀ i, ∀ᶠ n in atTop, f i n ∈ A n := by
  let F (k : ℕ) := {n | h n = k}
  have hf (k : ℕ) : (F k).Finite := by
    obtain ⟨N, hn⟩ := eventually_atTop.1 (hh.eventually (eventually_gt_atTop k))
    refine (Finset.range N).finite_toSet.subset fun n hnk ↦ Finset.mem_range.mpr ?_
    exact lt_of_not_ge fun hg ↦ (hn n hg).ne' hnk
  have (k : ℕ) : Finite (F k) := (hf k).to_subtype
  let e (k : ℕ) := (Countable.exists_injective_nat (F k → Finset ℕ)).choose
  have he (k : ℕ) : Function.Injective (e k) :=
    (Countable.exists_injective_nat (F k → Finset ℕ)).choose_spec
  obtain ⟨A, hA, ha⟩ := capture hi fun i k ↦ e k fun n ↦ f i n
  let decode (n m : ℕ) := Function.invFun (e (h n)) m ⟨n, rfl⟩
  refine ⟨fun n ↦ (A (h n)).image (decode n), fun n ↦
    Finset.card_image_le.trans (hA _), fun i ↦ ?_⟩
  filter_upwards [hh.eventually (ha i)] with n hn
  exact Finset.mem_image.mpr ⟨_, hn, by
    unfold decode
    rw [Function.leftInverse_invFun (he (h n)) _]⟩

private theorem common_rate {ι : Type} (hi : #ι < κ) (A : ι → SmallSlalom) :
    ∃ h : ℕ → ℕ, Tendsto h atTop atTop ∧
      ∀ i, ∀ᶠ n in atTop, h n * h n * ((A i).val n).card ≤ n := by
  choose T ht using fun i k ↦ eventually_atTop.mp ((A i).property.2 (k * k))
  obtain ⟨F, _, hF⟩ := capture hi T
  let b (k : ℕ) := (F k).sup id
  let h (n : ℕ) := Nat.findGreatest (fun k ↦ b k ≤ n) n
  have hh : Tendsto h atTop atTop := by
    refine tendsto_atTop.2 fun k ↦ ?_
    filter_upwards [eventually_ge_atTop k, eventually_ge_atTop (b k)] with n hkn hb
    exact le_of_not_gt fun hn ↦ Nat.findGreatest_is_greatest hn hkn hb
  refine ⟨h, hh, fun i ↦ ?_⟩
  filter_upwards [hh.eventually (hF i), hh.eventually (eventually_gt_atTop 0)] with n hi hp
  have hb : b (h n) ≤ n := Nat.findGreatest_of_ne_zero
    (P := fun k ↦ b k ≤ n) (n := n) rfl hp.ne'
  exact ht i _ _ ((Finset.le_sup (f := id) hi).trans hb)

private theorem upper {ι : Type} (hi : #ι < κ) (A : ι → SmallSlalom) :
    ∃ B : SmallSlalom, ∀ i, ∀ᶠ n in atTop, (A i).val n ⊆ B.val n := by
  obtain ⟨h, hh, hs⟩ := common_rate hi A
  obtain ⟨D, hd, he⟩ := slow_capture hi hh fun i ↦ (A i).val
  let S (n : ℕ) := (D n).filter fun t ↦ h n * h n * t.card ≤ n
  let U (n : ℕ) := (S n).biUnion id
  have ht : Thin U := by
    intro k
    filter_upwards [hh.eventually (eventually_ge_atTop k)] with n hn
    by_cases hne : (S n).Nonempty
    · obtain ⟨s, hmem, hmax⟩ := Finset.exists_max_image (S n) Finset.card hne
      have h1 : (S n).card ≤ h n := (Finset.card_filter_le _ _).trans (hd n)
      have h2 := Finset.card_biUnion_le_card_mul (S n) id s.card hmax
      exact (Nat.mul_le_mul hn h2).trans (by
        rw [← mul_assoc]
        exact (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h1)).trans
          (Finset.mem_filter.mp hmem).2)
    · simp [U, Finset.not_nonempty_iff_eq_empty.mp hne]
  let B (n : ℕ) := if (U n).card ≤ n then U n else ∅
  have hb : ∀ᶠ n in atTop, B n = U n := by
    filter_upwards [ht 1] with n hn
    exact ite_eq_left (by simpa using hn)
  refine ⟨⟨B, fun n ↦ by unfold B; split <;> simp [*], fun k ↦ ?_⟩, fun i ↦ ?_⟩
  · filter_upwards [ht k, hb] with n hn hn' using hn' ▸ hn
  · filter_upwards [hb, he i, hs i] with n hn h1 h2
    rw [hn]
    exact fun m hm ↦ Finset.mem_biUnion.mpr ⟨_, Finset.mem_filter.mpr ⟨h1, h2⟩, hm⟩

/-- The ordinal indexing the chain. -/
abbrev Index := κ.ord.ToType

/-- The index embeds into Baire space. -/
theorem index_le : #Index ≤ #(ℕ → ℕ) := by
  obtain ⟨s, _, hs⟩ := exists_family
  rw [show #Index = κ from mk_ord_toType _, ← hs]
  exact mk_set_le _

private theorem next (a : Index) (old : Iio a → SmallSlalom) (f : ℕ → ℕ) :
    ∃ T : SmallSlalom, (∀ b, ∀ᶠ n in atTop, (old b).val n ⊆ T.val n) ∧
      ∀ᶠ n in atTop, f n ∈ T.val n := by
  have hi : #(Iio a) < κ := by
    have h := Cardinal.mk_Iio_lt a (by simp [Index])
    rwa [show #Index = κ from mk_ord_toType _] at h
  have ho : #(Option (Iio a)) < κ := by
    rw [mk_option]
    exact Cardinal.add_lt_of_lt uncountable.le hi (one_lt_aleph0.trans uncountable)
  let g (n : ℕ) := if n = 0 then (∅ : Finset ℕ) else {f n}
  have hg : Narrow g := by
    intro n
    by_cases hn : n = 0
    · simp [g, hn]
    simp [g, hn, Nat.one_le_iff_ne_zero]
  have ht : Thin g := by
    intro k
    filter_upwards [eventually_ge_atTop k, eventually_gt_atTop 0] with n hn hp
    simpa [g, hp.ne'] using hn
  obtain ⟨B, hb⟩ := upper ho (fun b ↦ b.elim ⟨g, hg, ht⟩ old)
  refine ⟨B, fun b ↦ hb (some b), ?_⟩
  filter_upwards [hb none, eventually_gt_atTop 0] with n hn hp
  exact hn (show f n ∈ g n by simp [g, hp.ne'])

/-- There is a well-ordered chain unbounded among all narrow slaloms. -/
theorem exists_chain :
    ∃ A : Index → SmallSlalom, (∀ i j, i < j → ∀ᶠ n in atTop, (A i).val n ⊆ (A j).val n) ∧
      ∀ B, Narrow B → ∃ i, ¬∀ᶠ n in atTop, (A i).val n ⊆ B n := by
  obtain ⟨s, hs, he⟩ := exists_family
  let e : Index ≃ s := Classical.choice (Cardinal.eq.mp
    ((show #Index = κ from mk_ord_toType _).trans he.symm))
  let A : Index → SmallSlalom := wellFounded_lt.fix
    (fun a old ↦ (next a (fun b ↦ old b.val b.property) (e a).val).choose)
  have hA (a : Index) : A a = (next a (fun b ↦ A b.val) (e a).val).choose := by
    unfold A
    rw [WellFounded.fix_eq]
  refine ⟨A, fun i j h ↦ ?_, fun B hb ↦ ?_⟩
  · rw [hA j]
    exact (next j (fun b ↦ A b.val) (e j).val).choose_spec.1 ⟨i, h⟩
  by_contra! h
  refine hs ⟨B, hb, fun f hf ↦ ?_⟩
  obtain ⟨i, hi⟩ := e.surjective ⟨f, hf⟩
  have hh : ∀ᶠ n in atTop, f n ∈ (A i).val n := by
    rw [hA i]
    simpa only [hi] using (next i (fun b ↦ A b.val) (e i).val).choose_spec.2
  filter_upwards [hh, h i] with n hn hn' using hn' hn

/-- A well-ordered eventually increasing chain of small slaloms. -/
def chain : Index → SmallSlalom := exists_chain.choose

/-- Earlier slaloms are eventually included in later ones. -/
theorem increasing {i j : Index} (h : i < j) :
    ∀ᶠ n in atTop, (chain i).val n ⊆ (chain j).val n :=
  exists_chain.choose_spec.1 i j h

/-- Some member of the chain escapes every member of a given countable list of slaloms. -/
theorem escape {ι : Type} [Countable ι] (B : ι → ℕ → Finset ℕ) (hb : ∀ i, Narrow (B i)) :
    ∃ a, ∀ i, ¬(chain a).val ≤ B i := by
  choose j hj using fun i ↦ exists_chain.choose_spec.2 (B i) (hb i)
  obtain ⟨U, hu⟩ := upper ((mk_le_aleph0 (α := ι)).trans_lt uncountable)
    (fun i ↦ chain (j i))
  obtain ⟨a, ha⟩ := exists_chain.choose_spec.2 _ U.property.1
  refine ⟨a, fun i hi ↦ ?_⟩
  rcases lt_trichotomy a (j i) with h | h | h
  · apply ha
    filter_upwards [increasing h, hu i] with n h1 h2 using h1.trans h2
  · exact ha (h.symm ▸ hu i)
  · apply hj i
    filter_upwards [increasing h] with n hn using hn.trans (hi n)

end TopologyByExample.SlalomChain
