/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Cardinals.StandardSequentialFan
public import TopologyByExample.Spaces.ForkPower
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cardinal invariants of the fork power

Although the fork power has uncountable cellularity and π-character, it is
Lindelöf. Iteratively closing a countable set of coordinates under the
restrictions used by a chosen family of cylinders gives a countable cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Fork

open ForkPower

private def support (x : ForkPower) := {i | x.val i ≠ some false}

private def graph (x : ForkPower) : Set (OmegaOne × Option Bool) :=
  (fun i ↦ (i, x.val i)) '' support x

private theorem graph_finite (x : ForkPower) : (graph x).Finite :=
  x.finite_support.image _

private theorem graph_injective : Function.Injective graph := by
  have h {x y : ForkPower} (he : graph x = graph y) (i : OmegaOne)
      (hi : x.val i ≠ some false) : x.val i = y.val i := by
    have hm : (i, x.val i) ∈ graph y := he ▸ mem_image_of_mem _ hi
    obtain ⟨j, _, hj⟩ := hm
    obtain rfl := congrArg Prod.fst hj
    exact (congrArg Prod.snd hj).symm
  intro x y he
  apply ForkPower.ext
  funext i
  by_cases hx : x.val i = some false
  · by_cases hy : y.val i = some false
    · exact hx.trans hy.symm
    exact (h he.symm i hy).symm
  exact h he i hx

theorem size : #ForkPower ≤ ℵ₁ := by
  let f (x : ForkPower) := (graph_finite x).toFinset
  have hi : Function.Injective f := by
    intro x y he
    apply graph_injective
    simpa [f] using congrArg
      (fun s : Finset (OmegaOne × Option Bool) ↦ (s : Set (OmegaOne × Option Bool))) he
  apply (mk_le_of_injective hi).trans
  rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_omegaOne]
  exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
    (mul_eq_self aleph0_lt_aleph_one.le)

theorem character_bound : character ForkPower ≤ ℵ₁ := by
  rw [character_le_iff aleph0_lt_aleph_one.le]
  intro x
  let b (i : OmegaOne) := cylinder x (Iic i)
  refine ⟨range b, ?_, ?_, mk_range_le.trans_eq mk_omegaOne⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨isOpen_cylinder _ (OmegaOne.countable_Iic _), fun _ _ _ ↦ rfl⟩
  intro U hu hx
  obtain ⟨D, hd, hs⟩ := ForkPower.isOpen_iff.mp hu x hx
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable hd
  exact ⟨_, mem_range_self i, fun _ h ↦ hs fun j hj ↦ h j (hi hj)⟩

theorem weight_bound : weight ForkPower ≤ ℵ₁ :=
  (weight_le_max_card_character _).trans
    (max_le ((card_le_iff aleph0_lt_aleph_one.le).mpr size) character_bound)

private def overwrite (x : ForkPower) (i : OmegaOne) : ForkPower where
  val j := if j = i then some true else x.val j
  finite_support := by
    refine (x.finite_support.insert i).subset fun j h ↦ ?_
    by_cases he : j = i
    · exact Or.inl he
    exact Or.inr (show x.val j ≠ some false by simpa [he] using h)

theorem size_eq : #ForkPower = ℵ₁ := by
  apply le_antisymm size
  rw [← mk_omegaOne]
  apply mk_le_of_injective (f := overwrite origin)
  intro i j h
  by_contra he
  have hn := congrArg (fun x : ForkPower ↦ x.val i) h
  simp [overwrite, origin, he] at hn

theorem piCharacter_lower : ℵ₁ ≤ piCharacter ForkPower := by
  rw [aleph_one_le_iff, lt_iff_not_ge]
  intro hn
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff le_rfl).mp hn origin
  let _ : Countable B := (le_aleph0_iff_set_countable.mp hb).to_subtype
  choose x hx using fun b : B ↦ (ho _ b.property).2
  choose D hd hs using fun b : B ↦ ForkPower.isOpen_iff.mp (ho _ b.property).1 _ (hx b)
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion hd)
  obtain ⟨i, hi⟩ := exists_gt a
  obtain ⟨U, hu, hU⟩ := hr _ (isOpen_cylinder origin (countable_singleton i)) (fun _ _ _ ↦ rfl)
  let b : B := ⟨U, hu⟩
  have hm : overwrite (x b) i ∈ U := by
    apply hs b
    intro j hj _
    have hji : j ≠ i := ((ha (mem_iUnion.mpr ⟨b, hj⟩)).trans_lt hi).ne
    simp [overwrite, hji]
  have h := hU hm i (mem_singleton _) (by simp [origin])
  simp [overwrite, origin] at h

private def based (C : Set OmegaOne) := {x | support x ⊆ C}

private theorem countable_based {C : Set OmegaOne} (hc : C.Countable) :
    (based C).Countable := by
  have hf := countable_ofPred_finite_subset (hc.prod (countable_univ (α := Option Bool)))
  apply (hf.preimage graph_injective).mono
  intro x hx
  refine ⟨graph_finite x, ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  exact ⟨hx hi, mem_univ _⟩

private theorem stable (D : ForkPower → Set OmegaOne) (hd : ∀ x, (D x).Countable) :
    ∃ C : Set OmegaOne, C.Countable ∧ ∀ x ∈ based C, D x ⊆ C := by
  let E : ℕ → Set OmegaOne := Nat.rec ∅ fun _ S ↦ S ∪ ⋃ x ∈ based S, D x
  have hE (n : ℕ) : (E n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((countable_based ih).biUnion fun x _ ↦ hd x)
  have hm : Monotone E := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨⋃ n, E n, countable_iUnion hE, ?_⟩
  intro x hx
  let _ : Finite (support x) := x.finite_support.to_subtype
  choose m hm' using fun i : support x ↦ mem_iUnion.mp (hx i.property)
  obtain ⟨n, hn⟩ := (finite_range m).bddAbove
  have hb : x ∈ based (E n) := fun i hi ↦
    hm (hn (mem_range_self (⟨i, hi⟩ : support x))) (hm' ⟨i, hi⟩)
  exact fun i hi ↦ mem_iUnion.mpr ⟨n + 1, Or.inr (mem_iUnion₂.mpr ⟨x, hb, hi⟩)⟩

theorem lindelof : lindelofDegree ForkPower ≤ ℵ₀ := by
  classical
  rw [lindelofDegree_le_iff le_rfl]
  intro U ho hc
  choose V hv hu using fun x : ForkPower ↦ mem_sUnion.mp (hc.symm ▸ mem_univ x)
  choose D hd hs using fun x ↦ ForkPower.isOpen_iff.mp (ho _ (hv x)) _ (hu x)
  obtain ⟨C, hC, h⟩ := stable D hd
  refine ⟨V '' based C, image_subset_iff.mpr (fun x _ ↦ hv x),
    le_aleph0_iff_set_countable.mpr ((countable_based hC).image _), eq_univ_of_forall ?_⟩
  intro y
  let x : ForkPower :=
    ⟨fun i ↦ if i ∈ C then y.val i else some false, y.finite_support.subset fun i hi ↦
      fun he ↦ hi (by change y.val i = some false at he; simp [he])⟩
  have hx : x ∈ based C := by
    intro i hi
    by_contra hn
    exact hi (by simp [x, hn])
  refine mem_sUnion.mpr ⟨V x, mem_image_of_mem _ hx, hs x ?_⟩
  intro i hi _
  simp [x, h _ hx hi]

assert_standard_axioms lindelof
assert_standard_axioms piCharacter_lower

end Fork

end TopologyByExample.Cardinals.Standard
