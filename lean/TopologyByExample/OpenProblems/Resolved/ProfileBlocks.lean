/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileTests
public import TopologyByExample.OpenProblems.Resolved.CountableDiagonal
import Mathlib.Tactic

/-!
# Selecting compatible tests and sequences under CH

Each infinite set must contain blocks of a test, large enough to detect
a hypothetical limit with infinite support. To keep the Fréchet property,
choose the blocks so sparsely that each term of any one previously
protected sequence meets each sufficiently late block at most once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileTests

/-- A test detects the given infinite support. -/
def Detects (f : Test) (S : Set ℕ) : Prop :=
  ∀ n, n < (f n).card ∧ ∀ i ∈ f n, i ∈ S ∧ n ≤ i

/-- The resulting family has a test detecting any infinite support. -/
def Exhaustive (A : Set Test) : Prop :=
  ∀ S : Set ℕ, S.Infinite → ∃ f ∈ A, Detects f S

private abbrev Seq := {s : ℕ → G // Null s}

private theorem sparse (s : ℕ → Seq) {S : Set ℕ} (h : S.Infinite) (n m : ℕ) :
    ∃ B : Finset ℕ, B.card = m ∧ (∀ i ∈ B, i ∈ S ∧ n ≤ i) ∧
      ∀ j < n, ∀ k, (((s j).val k).support ∩ B).card ≤ 1 := by
  induction m with
  | zero => exact ⟨∅, by simp⟩
  | succ m ih =>
    obtain ⟨B, hc, hb, hp⟩ := ih
    have hz : ∀ᶠ k in atTop, ∀ j ∈ Finset.range n, ∀ i ∈ B, (s j).val k i = 0 :=
      (eventually_all_finset _).mpr fun j _ ↦
        (eventually_all_finset _).mpr fun i _ ↦ (s j).property i
    obtain ⟨K, hk⟩ := eventually_atTop.1 hz
    let E := Finset.range n ∪ B ∪ (Finset.range n).biUnion fun j ↦
      (Finset.range K).biUnion fun k ↦ ((s j).val k).support
    obtain ⟨a, ha, he⟩ := h.exists_notMem_finset E
    have hn : n ≤ a := not_lt.mp fun hh ↦ he (Finset.mem_union_left _
      (Finset.mem_union_left _ (Finset.mem_range.mpr hh)))
    have ha' : a ∉ B := fun hh ↦ he (Finset.mem_union_left _ (Finset.mem_union_right _ hh))
    refine ⟨insert a B, by rw [Finset.card_insert_of_notMem ha', hc], ?_, ?_⟩
    · simpa only [Finset.forall_mem_insert] using And.intro (And.intro ha hn) hb
    intro j hj k
    by_cases hka : a ∈ ((s j).val k).support
    · have hkn : K ≤ k := not_lt.mp fun hh ↦ he (Finset.mem_union_right _
        (Finset.mem_biUnion.mpr ⟨j, Finset.mem_range.mpr hj,
          Finset.mem_biUnion.mpr ⟨k, Finset.mem_range.mpr hh, hka⟩⟩))
      apply (Finset.card_le_card (t := {a}) ?_).trans_eq (Finset.card_singleton _)
      intro i hi
      obtain ⟨hki, hi⟩ := Finset.mem_inter.mp hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact Finset.mem_singleton_self _
      exact False.elim (Finsupp.mem_support_iff.mp hki (hk k hkn j (Finset.mem_range.mpr hj) i hi))
    apply (Finset.card_le_card ?_).trans (hp j hj k)
    intro i hi
    obtain ⟨hki, hi⟩ := Finset.mem_inter.mp hi
    exact Finset.mem_inter.mpr ⟨hki, (Finset.mem_insert.mp hi).resolve_left fun e ↦
      hka (e ▸ hki)⟩

private abbrev State := Test × Seq
private abbrev Task := Set G ⊕ Set ℕ

private def ok (x y : State) : Prop := Accept x.1 y.2.val ∧ Accept y.1 x.2.val

private def seed : Set State :=
  range (fun i ↦ (coord i, ⟨fun _ ↦ 0, fun _ ↦ Eventually.of_forall fun _ ↦ rfl⟩))

private def needed : Task → Set State → Prop
  | .inl D, A => Near (Prod.fst '' A) D
  | .inr S, _ => S.Infinite

private def solves : Task → State → Prop
  | .inl D, x => ∀ n, x.2.val n ∈ D
  | .inr S, x => Detects x.1 S

private theorem anti (t : Task) (A B : Set State) (h : A ⊆ B) :
    needed t B → needed t A := by
  cases t with
  | inl D => exact fun hn F hf ↦ hn F (hf.trans (image_mono h))
  | inr S => exact id

private theorem extend (t : Task) (A : Set State) (ha : seed ⊆ A)
    (hc : A.Countable) (ht : needed t A) : ∃ x, solves t x ∧ ok x x ∧ ∀ y ∈ A, ok x y := by
  classical
  have hne : A.Nonempty := (range_nonempty _).mono ha
  obtain ⟨u, hu⟩ := hc.exists_eq_range hne
  cases t with
  | inl D =>
    let E (n : ℕ) := (Finset.range n).image fun j ↦ (u j).1
    have he (n) : ↑(E n) ⊆ Prod.fst '' A := by
      intro f hf
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hf
      exact mem_image_of_mem _ (hu.symm ▸ mem_range_self i)
    choose s hs hp using fun n ↦ ht (E n) (he n) n
    have hpass (x : State) (hx : x ∈ A) : Accept x.1 s := by
      obtain ⟨j, rfl⟩ := mem_range.mp (hu ▸ hx)
      intro m
      filter_upwards [eventually_gt_atTop j, eventually_ge_atTop m] with n hj hm
      exact (hp n _ (Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hj, rfl⟩)).mono hm
    have hnull : Null s :=
      null_of_accept fun i ↦ hpass _ (ha (mem_range_self i))
    refine ⟨(coord 0, ⟨s, hnull⟩), hs, ⟨hnull.coord 0, hnull.coord 0⟩, ?_⟩
    exact fun y hy ↦ ⟨y.2.property.coord 0, hpass y hy⟩
  | inr S =>
    choose f hf using fun n ↦ sparse (fun j ↦ (u j).2) ht n (n + 1)
    have hs : Detects f S := fun n ↦ ⟨by rw [(hf n).1]; omega, (hf n).2.1⟩
    have hpass (x : State) (hx : x ∈ A) : Accept f x.2.val := by
      obtain ⟨j, rfl⟩ := mem_range.mp (hu ▸ hx)
      exact (u j).2.property.accept
        ((eventually_gt_atTop j).mono fun n hn ↦ (hf n).2.2 j hn)
    have zero (g : Test) : Accept g (fun _ ↦ 0) :=
      fun _ ↦ Eventually.of_forall fun _ _ ↦ by simp
    refine ⟨(f, ⟨fun _ ↦ 0, fun _ ↦ Eventually.of_forall fun _ ↦ rfl⟩),
      hs, ⟨zero f, zero f⟩, ?_⟩
    exact fun y hy ↦ ⟨hpass y hy, zero _⟩

/-- Under CH there is an exhaustive family yielding a Fréchet topology. -/
theorem select (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ A : Set Test, (∀ i, coord i ∈ A) ∧ Exhaustive A ∧
      @FrechetUrysohnSpace G (basis A).topology := by
  have ht : #Task ≤ 𝔠 := by
    rw [mk_sum, lift_id, lift_id, mk_set_nat, mk_set]
    exact (add_le_add_left (power_le_power_left two_ne_zero mk_le_aleph0) _).trans_eq
      continuum_add_self
  have hs : seed.Countable := countable_range _
  have hok : ∀ x ∈ seed, ∀ y ∈ seed, ok x y := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    constructor <;> intro m <;> exact Eventually.of_forall fun _ _ ↦ by simp
  obtain ⟨B, hb, hr, hd⟩ := CountableDiagonal.build ch ht hs ok
    (fun _ _ h ↦ h.symm) hok needed solves anti extend
  refine ⟨Prod.fst '' B, fun i ↦ mem_image_of_mem _ (hb (mem_range_self i)), ?_, frechet ?_⟩
  · intro S hS
    obtain ⟨x, hx, he⟩ := hd (.inr S) hS
    exact ⟨x.1, mem_image_of_mem _ hx, he⟩
  intro D hD
  obtain ⟨x, hx, he⟩ := hd (.inl D) hD
  refine ⟨x.2.val, he, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact (hr y hy x hx).1

end TopologyByExample.OpenProblems.Resolved.ProfileTests
