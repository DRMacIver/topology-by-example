/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch09.S_ramsey_homogeneous_set

/-!
# Halbeisen 9.11: the larger of the reaping and dominating numbers is at most the homogeneity number

The item states that the maximum of the reaping number `𝔯` and the dominating number `𝔡` is at most the
homogeneity number `𝔥𝔬𝔪`. All three are the glossary's least-cardinality definitions (`reapingNumber`,
`dominatingNumber`, `homogeneityNumber`), so the statement is a single inequality between `Cardinal.{0}`
values. The homogeneity number's glossary definition already requires its witnessing families to lie in
`[ω]^ω`, which is the book's restriction, so no condition is restored by hand here.

The proof takes a family `F ⊆ [ω]^ω` that is homogeneous for every two-colouring of pairs (it exists by
Ramsey's theorem for pairs, Chapter 9 item 9.S.ramsey_homogeneous_set), and shows that `F` is a reaping
family and that the enumerations of its members form a dominating family. Both witnesses have cardinality
at most `#F`, which is the value `𝔥𝔬𝔪` by the attainment of the least cardinality.

* Reaping: for an infinite set `x`, colour a pair by whether it lies wholly inside or wholly outside `x`.
  A homogeneous member `y` of `F` is then not split by `x`, because a homogeneous colour cannot mix
  the two sides for three points.
* Domination: for a function `f`, build a strictly increasing `h` with `h 0 = 0` and
  `f k < h (k + 1)`. Colour a pair by whether it lies in one block `[h (2k), h (2k + 2))`. A homogeneous
  member `x` of `F` has no two points in a common block, which forces `h (2k) ≤ nth k` for the
  enumeration `nth` of `x`, and therefore `f k < nth k` for `k ≥ 1`.

No degenerate-case hypothesis is added, and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### Auxiliary colourings and their evaluation -/

open Classical in
/-- The colouring of pairs for the domination part: colour `0` on a finite set that lies in one block
`[h (2k), h (2k + 2))`, and colour `1` otherwise. -/
private noncomputable def blockColouring (h : ℕ → ℕ) (s : Finset ℕ) : Fin 2 :=
  if ∃ k : ℕ, ∀ a ∈ s, h (2 * k) ≤ a ∧ a < h (2 * k + 2) then 0 else 1

open Classical in
/-- The colouring of pairs for the reaping part: colour `0` when the finite set lies wholly inside `x` or
wholly outside `x`, and colour `1` otherwise. -/
private noncomputable def splitColouringOf (x : Set ℕ) (s : Finset ℕ) : Fin 2 :=
  if (∀ a ∈ s, a ∈ x) ∨ (∀ a ∈ s, a ∉ x) then 0 else 1

private theorem blockColouring_eq_zero_iff (h : ℕ → ℕ) (s : Finset ℕ) :
    blockColouring h s = 0 ↔ ∃ k : ℕ, ∀ a ∈ s, h (2 * k) ≤ a ∧ a < h (2 * k + 2) := by
  unfold blockColouring
  split_ifs with hk
  · exact ⟨fun _ => hk, fun _ => rfl⟩
  · exact ⟨fun h' => absurd h' (by decide), fun h' => absurd h' hk⟩

private theorem splitColouringOf_pair_eq_zero {x : Set ℕ} {p q : ℕ} (h : splitColouringOf x {p, q} = 0) :
    p ∈ x ↔ q ∈ x := by
  unfold splitColouringOf at h
  split_ifs at h with hs
  · by_cases hp : p ∈ x <;> by_cases hq : q ∈ x <;> simp_all
  · exact absurd h (by decide)

private theorem splitColouringOf_pair_eq_one {x : Set ℕ} {p q : ℕ} (h : splitColouringOf x {p, q} = 1) :
    p ∈ x ↔ q ∉ x := by
  unfold splitColouringOf at h
  split_ifs at h with hs
  · exact absurd h (by decide)
  · by_cases hp : p ∈ x <;> by_cases hq : q ∈ x <;> simp_all

/-- A two-element finite set `{a, b}` with `a, b ∈ x` and `a ≠ b` is a member of `[x]^2`. -/
private theorem pair_mem_finSubsets {x : Set ℕ} {a b : ℕ} (ha : a ∈ x) (hb : b ∈ x) (hab : a ≠ b) :
    ({a, b} : Finset ℕ) ∈ finSubsets x 2 := by
  simp only [finSubsets, Set.mem_ofPred_eq]
  refine ⟨?_, Finset.card_pair hab⟩
  intro z hz
  rcases Finset.mem_insert.1 (Finset.mem_coe.1 hz) with rfl | hz'
  · exact ha
  · rw [Finset.mem_singleton.1 hz']
    exact hb

private theorem fin_two_eq_zero_of_ne_one : ∀ c : Fin 2, c ≠ 1 → c = 0 := by decide

private theorem fin_two_eq_one_of_ne_zero : ∀ c : Fin 2, c ≠ 0 → c = 1 := by decide

/-! ### The reaping part -/

/-- If the infinite set `y` is homogeneous for the colouring of `x`, then `x` does not split `y`. -/
private theorem not_splits_of_homogeneous {x y : Set ℕ} (hy : y.Infinite)
    (hc : ∃ c, ∀ s ∈ finSubsets y 2, splitColouringOf x s = c) : ¬ Splits x y := by
  obtain ⟨c, hc⟩ := hc
  have hpair : ∀ p ∈ y, ∀ q ∈ y, p ≠ q → splitColouringOf x {p, q} = c :=
    fun p hp q hq hpq => hc _ (pair_mem_finSubsets hp hq hpq)
  have hc0 : c = 0 := by
    by_contra hne
    have hc1 : c = 1 := fin_two_eq_one_of_ne_zero c hne
    obtain ⟨a, ha⟩ := hy.nonempty
    obtain ⟨b, hb, hab⟩ := hy.exists_gt a
    obtain ⟨d, hd, hbd⟩ := hy.exists_gt b
    have e1 := splitColouringOf_pair_eq_one (p := a) (q := b)
      (by rw [hpair a ha b hb (ne_of_lt hab), hc1])
    have e2 := splitColouringOf_pair_eq_one (p := a) (q := d)
      (by rw [hpair a ha d hd (ne_of_lt (hab.trans hbd)), hc1])
    have e3 := splitColouringOf_pair_eq_one (p := b) (q := d)
      (by rw [hpair b hb d hd (ne_of_lt hbd), hc1])
    tauto
  have hiff : ∀ p ∈ y, ∀ q ∈ y, p ≠ q → (p ∈ x ↔ q ∈ x) := fun p hp q hq hpq =>
    splitColouringOf_pair_eq_zero (p := p) (q := q) (by rw [hpair p hp q hq hpq, hc0])
  rintro ⟨h1, h2⟩
  by_cases hex : ∃ a ∈ y, a ∈ x
  · obtain ⟨a, ha, hax⟩ := hex
    have hsub : y \ x ⊆ ∅ := by
      intro b hb
      by_cases hba : b = a
      · exact absurd (hba ▸ hax) hb.2
      · exact absurd ((hiff a ha b hb.1 (Ne.symm hba)).1 hax) hb.2
    exact h2 (Set.Finite.subset Set.finite_empty hsub)
  · have hex' : ∀ a ∈ y, a ∉ x := fun a ha hax => hex ⟨a, ha, hax⟩
    have hsub : y ∩ x ⊆ ∅ := by
      intro b hb
      obtain ⟨a, ha, hba⟩ := hy.exists_gt b
      exact absurd ((hiff b hb.1 a ha (ne_of_lt hba)).1 hb.2) (hex' a ha)
    exact h1 (Set.Finite.subset Set.finite_empty hsub)

/-- The family `F` is reaping when every pair-colouring of the reaping kind has a homogeneous member. -/
private theorem reapingNumber_le_of_hom {F : Set (Set ℕ)} (hF : F ⊆ infSubsets (Set.univ : Set ℕ))
    (hH : ∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) : reapingNumber ≤ #F := by
  have hR : IsReapingFamily F := by
    unfold IsReapingFamily
    refine ⟨hF, ?_⟩
    rintro ⟨x, hx, hall⟩
    obtain ⟨y, hyF, hyhom⟩ := hH (splitColouringOf x)
    have hyinf : y.Infinite := ((mem_infSubsets_nat _ _).1 (hF hyF)).2
    exact not_splits_of_homogeneous hyinf hyhom (hall y hyF)
  exact reapingNumber_le_of_witness hR

/-! ### The domination part -/

/-- The strictly increasing sequence of block boundaries `h k = ∑_{i<k} (f i + 1)` used for the function `f`. -/
private noncomputable def blockBound (f : ℕ → ℕ) (k : ℕ) : ℕ :=
  ∑ i ∈ Finset.range k, (f i + 1)

private theorem blockBound_strictMono (f : ℕ → ℕ) : StrictMono (blockBound f) := by
  apply strictMono_nat_of_lt_succ
  intro k
  unfold blockBound
  rw [Finset.sum_range_succ]
  omega

private theorem blockBound_zero (f : ℕ → ℕ) : blockBound f 0 = 0 := by
  simp [blockBound]

private theorem lt_blockBound_succ (f : ℕ → ℕ) (k : ℕ) : f k < blockBound f (k + 1) := by
  unfold blockBound
  rw [Finset.sum_range_succ]
  omega

/-- If no two points of the infinite set `x` lie in a common block, then the blocks are not fully
inhabited: a pair of points of `x` in one block is impossible for the colour `1`-homogeneous set. -/
private theorem blockColouring_pair_eq_one {h : ℕ → ℕ} (hh : StrictMono h) {x : Set ℕ} (hx : x.Infinite)
    (hc : ∃ c, ∀ s ∈ finSubsets x 2, blockColouring h s = c) :
    ∀ p ∈ x, ∀ q ∈ x, p ≠ q → blockColouring h {p, q} = 1 := by
  obtain ⟨c, hc⟩ := hc
  have hpair : ∀ p ∈ x, ∀ q ∈ x, p ≠ q → blockColouring h {p, q} = c :=
    fun p hp q hq hpq => hc _ (pair_mem_finSubsets hp hq hpq)
  have hc1 : c = 1 := by
    by_contra hne
    have hc0 : c = 0 := fin_two_eq_zero_of_ne_one c hne
    obtain ⟨a, ha⟩ := hx.nonempty
    have hbound : ∀ b ∈ x, b < h (a + 2) := by
      intro b hb
      have hA : a < h (a + 2) := lt_of_le_of_lt (hh.id_le a) (hh (by omega))
      by_cases hba : b = a
      · rw [hba]
        exact hA
      · obtain ⟨k, hk⟩ := (blockColouring_eq_zero_iff h _).1
          (by rw [hpair a ha b hb (Ne.symm hba), hc0])
        have hbk := hk b (by simp)
        have hak := hk a (by simp)
        have hle : 2 * k ≤ a := (hh.id_le _).trans hak.1
        have hmono : h (2 * k + 2) ≤ h (a + 2) := hh.monotone (by omega)
        exact lt_of_lt_of_le hbk.2 hmono
    exact hx (Set.Finite.subset (Set.finite_Iio (h (a + 2))) (fun b hb => hbound b hb))
  intro p hp q hq hpq
  rw [hpair p hp q hq hpq, hc1]

/-- The enumeration `nth k` of an infinite set `x` satisfies `h (2k) ≤ nth k` whenever every pair of
distinct points of `x` has the colour `1` for the block colouring of `h`. -/
private theorem nth_block_bound {h : ℕ → ℕ} (h0 : h 0 = 0) {x : Set ℕ}
    (hx : x.Infinite) (hpair : ∀ p ∈ x, ∀ q ∈ x, p ≠ q → blockColouring h {p, q} = 1) (k : ℕ) :
    h (2 * k) ≤ Nat.nth (fun n => n ∈ x) k := by
  induction k with
  | zero => simp [h0]
  | succ k ih =>
    have hlt : Nat.nth (fun n => n ∈ x) k < Nat.nth (fun n => n ∈ x) (k + 1) :=
      Nat.nth_strictMono hx (Nat.lt_succ_self k)
    have ha : Nat.nth (fun n => n ∈ x) k ∈ x := Nat.nth_mem_of_infinite hx k
    have hb : Nat.nth (fun n => n ∈ x) (k + 1) ∈ x := Nat.nth_mem_of_infinite hx (k + 1)
    rw [show 2 * (k + 1) = 2 * k + 2 by omega]
    by_contra hcon
    have hcon : Nat.nth (fun n => n ∈ x) (k + 1) < h (2 * k + 2) := not_le.1 hcon
    have hblock : blockColouring h {Nat.nth (fun n => n ∈ x) k, Nat.nth (fun n => n ∈ x) (k + 1)} = 0 := by
      refine (blockColouring_eq_zero_iff h _).2 ⟨k, fun z hz => ?_⟩
      rcases Finset.mem_insert.1 hz with rfl | hz'
      · exact ⟨ih, hlt.trans hcon⟩
      · rw [Finset.mem_singleton.1 hz']
        exact ⟨ih.trans hlt.le, hcon⟩
    have := hpair _ ha _ hb (ne_of_lt hlt)
    rw [hblock] at this
    exact absurd this (by decide)

/-- For every `f : ℕ → ℕ`, the enumerations of the members of a homogeneous family dominate `f`. -/
private theorem dominatingNumber_le_of_hom {F : Set (Set ℕ)} (hF : F ⊆ infSubsets (Set.univ : Set ℕ))
    (hH : ∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) : dominatingNumber ≤ #F := by
  have hD : IsDominatingFamily ((fun x : Set ℕ => fun k : ℕ => Nat.nth (fun n => n ∈ x) k) '' F) := by
    intro f
    obtain ⟨x, hxF, hxhom⟩ := hH (blockColouring (blockBound f))
    have hxinf : x.Infinite := ((mem_infSubsets_nat _ _).1 (hF hxF)).2
    have hpair := blockColouring_pair_eq_one (blockBound_strictMono f) hxinf hxhom
    have hb := nth_block_bound (blockBound_zero f) hxinf hpair
    refine ⟨fun k => Nat.nth (fun n => n ∈ x) k, ⟨x, hxF, rfl⟩, ?_⟩
    unfold EventuallyLT
    refine ⟨1, fun k hk => ?_⟩
    have hmono : blockBound f (k + 1) ≤ blockBound f (2 * k) :=
      (blockBound_strictMono f).monotone (by omega)
    exact lt_of_lt_of_le (lt_blockBound_succ f k) (hmono.trans (hb k))
  exact (dominatingNumber_le_of_witness hD).trans Cardinal.mk_image_le

/-! ### The theorem -/

/-- Halbeisen 9.11. The maximum of the reaping number and the dominating number is at most the homogeneity
number. -/
theorem max_reapingNumber_dominatingNumber_le_homogeneityNumber :
    max reapingNumber dominatingNumber ≤ homogeneityNumber := by
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧
      (∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) ∧ #F = κ} :=
    ⟨_, infSubsets (Set.univ : Set ℕ), subset_rfl, exists_infinite_homogeneous_pairs, rfl⟩
  have hmem := csInf_mem hne
  unfold homogeneityNumber
  obtain ⟨F, hF, hH, hFc⟩ := hmem
  rw [← hFc]
  exact max_le (reapingNumber_le_of_hom hF hH) (dominatingNumber_le_of_hom hF hH)

end Halbeisen
