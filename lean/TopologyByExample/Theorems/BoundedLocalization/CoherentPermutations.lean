/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Combinatorics.Pigeonhole

/-!
# Coherent sequences of permutations from slaloms

A slalom of width `g` is a sequence of finite sets of integers whose `n`th member has at most `g n`
elements. Suppose that `ℵ₁` slaloms of width `g` catch every function below `b`, where `b` is large
compared with `f`, and `f` is large compared with `g`. Then there are sequences of permutations
`p ξ n` of `Fin (f n)`, `ξ < ω₁`, such that every sequence of subsets of the sets `Fin (f n)`
eventually has the same images and preimages, up to finitely many places, while no sequence of
self-maps agrees with the limit.

The proof adapts that of Lemma 4.1 of S. Shelah and J. Steprāns, *Non-trivial automorphisms of
`𝒫(ℕ)/[ℕ]^{<ℵ₀}` from variants of small dominating number* (2015). At stage `ξ` the permutation
`p ξ n` is required to have the same values as the earlier ones on the sets caught by the earlier
slaloms, and to differ from the maps caught by the slalom of index `ξ`, at a point whose value is
then fixed forever. This is possible, because at almost all `n` a set of more than `g n + 1`
points is not split by the finitely many sets taken care of.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample

namespace CoherentPermutations

open Equiv

/-- A permutation may be chosen to have prescribed images of a few sets, those of the last of
finitely many coherent permutations, and to avoid a few maps. -/
private theorem exists_perm {α J : Type*} [Fintype α] [LinearOrder J] {s : Finset J}
    {P : J → Perm α} {H : J → Finset (Set α)} {Q : Finset (α → α)}
    (hP : ∀ i ∈ s, ∀ j ∈ s, i < j → ∀ Y ∈ H i, P j '' Y = P i '' Y) {k m q : ℕ}
    (hs : s.card ≤ k) (hH : ∀ i ∈ s, (H i).card ≤ m) (hQ : Q.card ≤ q)
    (hα : 2 ^ (k * m) * (q + 1) < Fintype.card α) :
    ∃ p : Perm α, (p : α → α) ∉ Q ∧ ∀ i ∈ s, ∀ Y ∈ H i, p '' Y = P i '' Y := by
  classical
  let 𝒴 := s.biUnion H
  have h𝒴 : 𝒴.card ≤ k * m := (Finset.card_biUnion_le_card_mul _ _ _ hH).trans
    (Nat.mul_le_mul_right _ hs)
  obtain ⟨t, -, ht⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to
    (s := (Finset.univ : Finset α)) (t := 𝒴.powerset) (f := fun x ↦ 𝒴.filter fun Y ↦ x ∈ Y)
    (n := q + 1) (fun x _ ↦ Finset.mem_powerset.mpr (Finset.filter_subset _ _)) (by
      rw [Finset.card_powerset, Finset.card_univ]
      exact (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right two_pos h𝒴)).trans_lt hα)
  obtain ⟨a, ha⟩ := Finset.card_pos.mp ((Nat.zero_le _).trans_lt ht)
  -- The last permutation has the required images.
  obtain ⟨p, hp⟩ : ∃ p : Perm α, ∀ i ∈ s, ∀ Y ∈ H i, p '' Y = P i '' Y := by
    rcases s.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, by simp⟩
    · refine ⟨P (s.max' hne), fun i hi Y hY ↦ ?_⟩
      rcases (s.le_max' i hi).eq_or_lt with he | hlt
      · rw [← he]
      · exact hP i hi _ (s.max'_mem hne) hlt Y hY
  -- Composing it with a transposition of two points which are not split preserves this.
  have hinj : Function.Injective (fun b ↦ (p ∘ swap a b : α → α)) := by
    intro b c hbc
    have := congrFun hbc a
    simpa using this
  obtain ⟨_, hbI, hbQ⟩ := Finset.exists_mem_notMem_of_card_lt_card (s := Q)
    (t := ((Finset.univ.filter fun x ↦ (𝒴.filter fun Y ↦ x ∈ Y) = t).erase a).image
      fun b ↦ (p ∘ swap a b : α → α)) (by
      rw [Finset.card_image_of_injective _ hinj, Finset.card_erase_of_mem ha]
      omega)
  obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hbI
  refine ⟨(swap a b).trans p, hbQ, fun i hi Y hY ↦ ?_⟩
  have hab : a ∈ Y ↔ b ∈ Y := by
    have h₁ : (𝒴.filter fun Y ↦ a ∈ Y) = t := (Finset.mem_filter.mp ha).2
    have h₂ : (𝒴.filter fun Y ↦ b ∈ Y) = t :=
      (Finset.mem_filter.mp (Finset.mem_of_mem_erase hb)).2
    have hY' : Y ∈ 𝒴 := Finset.mem_biUnion.mpr ⟨i, hi, hY⟩
    simpa [hY'] using Finset.ext_iff.mp (h₁.trans h₂.symm) Y
  have hswap : swap a b '' Y = Y := by
    have hsub : swap a b '' Y ⊆ Y := by
      rintro _ ⟨x, hx, rfl⟩
      rw [swap_apply_def]
      split_ifs with h₁ h₂
      · exact hab.mp (h₁ ▸ hx)
      · exact hab.mpr (h₂ ▸ hx)
      · exact hx
    refine hsub.antisymm fun x hx ↦ ⟨swap a b x, hsub (mem_image_of_mem _ hx), by simp⟩
  rw [coe_trans, image_comp, hswap, hp i hi Y hY]

variable {f g m : ℕ → ℕ}

/-- The sequence `p` of permutations keeps the images of the sets in `H` under `P`. -/
private def Keeps (H : ∀ n, Finset (Set (Fin (f n)))) (P p : ∀ n, Perm (Fin (f n))) : Prop :=
  ∀ᶠ n in atTop, ∀ Y ∈ H n, p n '' Y = P n '' Y

/-- A countable coherent sequence can be continued so as to avoid a slalom. -/
private theorem exists_next {J : Type*} [LinearOrder J] [Countable J]
    {P : J → ∀ n, Perm (Fin (f n))} {H : J → ∀ n, Finset (Set (Fin (f n)))}
    {Q : ∀ n, Finset (Fin (f n) → Fin (f n))} (hP : ∀ i j, i < j → Keeps (H i) (P i) (P j))
    (hH : ∀ i n, (H i n).card ≤ m n) (hQ : ∀ n, (Q n).card ≤ g n)
    (hf : ∀ k, ∀ᶠ n in atTop, 2 ^ (k * m n) * (g n + 1) < f n) :
    ∃ p : ∀ n, Perm (Fin (f n)), (∀ᶠ n in atTop, (p n : Fin (f n) → Fin (f n)) ∉ Q n) ∧
      ∀ i, Keeps (H i) (P i) p := by
  classical
  obtain ⟨c, hc⟩ := exists_injective_nat J
  have hfin (k : ℕ) : {j | c j < k}.Finite := (finite_Iio k).preimage hc.injOn
  let s (k : ℕ) : Finset J := (hfin k).toFinset
  have hs (k : ℕ) : (s k).card ≤ k := by
    have := Finset.card_le_card_of_injOn (s := s k) (t := Finset.range k) c
      (fun j hj ↦ Finset.mem_coe.mpr (Finset.mem_range.mpr ((hfin k).mem_toFinset.mp hj)))
      hc.injOn
    simpa using this
  let good (n k : ℕ) : Prop :=
    (∀ i ∈ s k, ∀ j ∈ s k, i < j → ∀ Y ∈ H i n, P j n '' Y = P i n '' Y) ∧
      2 ^ (k * m n) * (g n + 1) < f n
  have hgood (k : ℕ) : ∀ᶠ n in atTop, good n k := by
    refine Eventually.and ?_ (hf k)
    simp only [Filter.eventually_all_finset]
    exact fun i _ j _ ↦ eventually_imp_distrib_left.mpr (hP i j)
  let K (n : ℕ) : ℕ := Nat.findGreatest (good n) n
  have hK (n : ℕ) (hn : good n (K n)) : ∃ p : Perm (Fin (f n)), (p : Fin (f n) → Fin (f n)) ∉ Q n ∧
      ∀ i ∈ s (K n), ∀ Y ∈ H i n, p '' Y = P i n '' Y :=
    exists_perm hn.1 (hs _) (fun i _ ↦ hH i n) (hQ n) (by simpa using hn.2)
  choose! p hpQ hp using hK
  have hKgood : ∀ᶠ n in atTop, good n (K n) :=
    (hgood 0).mono fun n hn ↦ Nat.findGreatest_spec (Nat.zero_le n) hn
  refine ⟨p, hKgood.mono hpQ, fun i ↦ ?_⟩
  filter_upwards [hKgood, hgood (c i + 1), eventually_ge_atTop (c i + 1)] with n hn hi hin
  exact hp n hn i ((hfin _).mem_toFinset.mpr (Nat.le_findGreatest hin hi))

/-- The sets whose images are kept after a permutation `p` has been chosen: some given sets, their
preimages, and for each of some given maps a point at which it differs from `p`. -/
private noncomputable def kept {α : Type*} [Fintype α] (p : Perm α) (T : Finset (Set α))
    (Q : Finset (α → α)) : Finset (Set α) := by
  classical
  exact T ∪ T.image (fun Y ↦ p ⁻¹' Y) ∪
    Q.image fun q ↦ if h : ∃ x, p x ≠ q x then {h.choose} else ∅

private theorem card_kept_le {α : Type*} [Fintype α] (p : Perm α) {T : Finset (Set α)}
    {Q : Finset (α → α)} {q : ℕ} (hT : T.card ≤ q) (hQ : Q.card ≤ q) :
    (kept p T Q).card ≤ 3 * q := by
  classical
  unfold kept
  refine (Finset.card_union_le _ _).trans ?_
  have h₁ := Finset.card_union_le T (T.image fun Y ↦ p ⁻¹' Y)
  have h₂ := Finset.card_image_le (s := T) (f := fun Y ↦ p ⁻¹' Y)
  have h₃ := Finset.card_image_le (s := Q)
    (f := fun q ↦ if h : ∃ x, p x ≠ q x then ({h.choose} : Set α) else ∅)
  omega

/-- **Coherent permutations.** If `ℵ₁` slaloms of width `g` catch all functions below `b`, then
there are sequences of permutations indexed by `ω₁` whose action on sequences of sets is eventually
constant modulo finite, and whose limit is not given by a sequence of maps. -/
theorem exists_coherent_permutations {b : ℕ → ℕ}
    (hf : ∀ k, ∀ᶠ n in atTop, 2 ^ (k * (g n + 1)) ≤ f n) (hb : ∀ᶠ n in atTop, 2 ^ f n ≤ b n)
    (hb' : ∀ᶠ n in atTop, f n ^ f n ≤ b n) {S : OmegaOne → ℕ → Finset ℕ}
    (hS : ∀ ξ n, (S ξ n).card ≤ g n)
    (hcatch : ∀ h : ℕ → ℕ, (∀ᶠ n in atTop, h n < b n) → ∃ ξ, ∀ᶠ n in atTop, h n ∈ S ξ n) :
    ∃ p : OmegaOne → ∀ n, Perm (Fin (f n)),
      (∀ Y : ∀ n, Set (Fin (f n)), ∃ ξ, ∀ η ≥ ξ, ∀ᶠ n in atTop,
        p η n '' Y n = p ξ n '' Y n ∧ p η n ⁻¹' Y n = p ξ n ⁻¹' Y n) ∧
      ∀ q : ∀ n, Fin (f n) → Fin (f n), ∃ ξ, ∃ Y : ∀ n, Set (Fin (f n)), ∀ η ≥ ξ,
        ∀ᶠ n in atTop, ∃ x, Y n = {x} ∧ p η n x = p ξ n x ∧ p ξ n x ≠ q n x := by
  classical
  let T (ξ : OmegaOne) (n : ℕ) : Finset (Set (Fin (f n))) :=
    Finset.univ.filter fun Y ↦ (Fintype.equivFin _ Y).val ∈ S ξ n
  let Q (ξ : OmegaOne) (n : ℕ) : Finset (Fin (f n) → Fin (f n)) :=
    Finset.univ.filter fun q ↦ (Fintype.equivFin _ q).val ∈ S ξ n
  have hcode {β : Type} [Fintype β] (s : Finset ℕ) :
      (Finset.univ.filter fun y : β ↦ (Fintype.equivFin β y).val ∈ s).card ≤ s.card :=
    Finset.card_le_card_of_injOn (fun y ↦ (Fintype.equivFin β y).val)
      (fun y hy ↦ (Finset.mem_filter.mp hy).2)
      (Fin.val_injective.comp (Equiv.injective _)).injOn
  let H (ξ : OmegaOne) (P : ∀ n, Perm (Fin (f n))) (n : ℕ) : Finset (Set (Fin (f n))) :=
    kept (P n) (T ξ n) (Q ξ n)
  let Good (ξ : OmegaOne) (old : ∀ η < ξ, ∀ n, Perm (Fin (f n))) (P : ∀ n, Perm (Fin (f n))) :
      Prop := (∀ᶠ n in atTop, (P n : Fin (f n) → Fin (f n)) ∉ Q ξ n) ∧
    ∀ η : Iio ξ, Keeps (H η (old η.val η.property)) (old η.val η.property) P
  let step (ξ : OmegaOne) (old : ∀ η < ξ, ∀ n, Perm (Fin (f n))) : ∀ n, Perm (Fin (f n)) :=
    if h : ∃ P, Good ξ old P then h.choose else 1
  let p : OmegaOne → ∀ n, Perm (Fin (f n)) := wellFounded_lt.fix step
  have hp (ξ : OmegaOne) : p ξ = step ξ fun η _ ↦ p η := WellFounded.fix_eq _ _ _
  have hsize (k : ℕ) : ∀ᶠ n in atTop, 2 ^ (k * (3 * g n)) * (g n + 1) < f n := by
    filter_upwards [hf (3 * k + 1)] with n hn
    refine lt_of_lt_of_le ?_ hn
    calc 2 ^ (k * (3 * g n)) * (g n + 1) ≤ 2 ^ (k * (3 * g n)) * 2 ^ g n :=
          Nat.mul_le_mul_left _ (Nat.lt_two_pow_self (n := g n))
      _ = 2 ^ (k * (3 * g n) + g n) := (pow_add _ _ _).symm
      _ < 2 ^ ((3 * k + 1) * (g n + 1)) := Nat.pow_lt_pow_right one_lt_two (by nlinarith)
  have hgood (ξ : OmegaOne) : Good ξ (fun η _ ↦ p η) (p ξ) := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
      have h : ∃ P, Good ξ (fun η _ ↦ p η) P :=
        exists_next (J := Iio ξ) (P := fun η ↦ p η) (H := fun η ↦ H η (p η))
          (fun i j hij ↦ (ih j j.property).2 ⟨i, hij⟩)
          (fun i n ↦ card_kept_le _ ((hcode _).trans (hS _ n)) ((hcode _).trans (hS _ n)))
          (fun n ↦ (hcode _).trans (hS ξ n)) hsize
      rw [hp ξ, show step ξ (fun η _ ↦ p η) = h.choose from dite_eq_left h]
      exact h.choose_spec
  have hkeep (ξ η : OmegaOne) (h : ξ ≤ η) : Keeps (H ξ (p ξ)) (p ξ) (p η) := by
    rcases h.eq_or_lt with rfl | h
    · exact Eventually.of_forall fun n Y _ ↦ rfl
    · exact (hgood η).2 ⟨ξ, h⟩
  refine ⟨p, fun Y ↦ ?_, fun q ↦ ?_⟩
  · obtain ⟨ξ, hξ⟩ := hcatch (fun n ↦ (Fintype.equivFin _ (Y n)).val) (hb.mono fun n hn ↦
      (Fin.is_lt _).trans_le (by simpa using hn))
    refine ⟨ξ, fun η hη ↦ ?_⟩
    filter_upwards [hξ, hkeep ξ η hη] with n hn hk
    have hY : Y n ∈ T ξ n := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hn⟩
    refine ⟨hk _ (Finset.mem_union_left _ (Finset.mem_union_left _ hY)), ?_⟩
    have := hk _ (Finset.mem_union_left _ (Finset.mem_union_right _
      (Finset.mem_image_of_mem (fun Y ↦ p ξ n ⁻¹' Y) hY)))
    rw [image_preimage_eq _ (p ξ n).surjective] at this
    rw [← this, preimage_image_eq _ (p η n).injective, this]
  · obtain ⟨ξ, hξ⟩ := hcatch (fun n ↦ (Fintype.equivFin _ (q n)).val) (hb'.mono fun n hn ↦
      (Fin.is_lt _).trans_le (by simpa using hn))
    refine ⟨ξ, fun n ↦ if h : ∃ x, p ξ n x ≠ q n x then {h.choose} else ∅, fun η hη ↦ ?_⟩
    filter_upwards [hξ, hkeep ξ η hη, (hgood ξ).1] with n hn hk hq
    have hqQ : q n ∈ Q ξ n := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hn⟩
    have h : ∃ x, p ξ n x ≠ q n x := by
      by_contra! hc
      exact hq (funext hc ▸ hqQ)
    refine ⟨h.choose, dite_eq_left h, ?_, h.choose_spec⟩
    have := hk {h.choose} (Finset.mem_union_right _ (Finset.mem_image.mpr
      ⟨q n, hqQ, dite_eq_left h⟩))
    simpa using this

end CoherentPermutations

end TopologyByExample
