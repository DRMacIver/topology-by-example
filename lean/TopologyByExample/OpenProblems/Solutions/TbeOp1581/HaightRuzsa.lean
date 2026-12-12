/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.ZMod.QuotientRing
public import Mathlib.NumberTheory.PrimeCounting
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

/-!
# The Haight–Ruzsa lemma for fourfold sums

For every `K` there are a modulus `q` and a set `D ⊆ ZMod q` with `D - D = ZMod q` while the set of
sums `a + b + c + d` of four elements of `D` has fewer than `q / K` elements. This is the
Haight–Ruzsa construction (J. A. Haight, Mathematika 20 (1973); I. Z. Ruzsa, arXiv:1601.04146), in
the form described by M. B. Nathanson (arXiv:1604.03015, §§2–6, Example 1); Nathanson's note was
read, Haight's and Ruzsa's papers were not. The set is `{w + f w} ∪ {f w}` for a suitable map `f`,
built by induction on the number of distinct arguments occurring in a sum.

Departures from Nathanson's write-up: the new coordinates of each inductive step are indexed by all
tuples of terms rather than by admissible pairs of the next level (this only adds coordinates);
the induction starts from the trivial group at level `0`; and at every step the group is kept
cyclic, `ZMod q`, by transporting along the Chinese remainder isomorphism, the new moduli being
distinct primes larger than `q`, the number `4` of summands and the required bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1581

open Finset

section General

variable {W : Type*} [AddCommGroup W]

/-- The sum of the terms `w + f w` (flag `true`) or `f w` (flag `false`) listed by a tuple. -/
def tupleSum {h : ℕ} (f : W → W) (t : Fin h → W × Bool) : W :=
  ∑ i, ((if (t i).2 then (t i).1 else 0) + f (t i).1)

/-- The number of distinct arguments `w` occurring in a tuple. -/
def tupleLevel [DecidableEq W] {h : ℕ} (t : Fin h → W × Bool) : ℕ :=
  #(univ.image fun i ↦ (t i).1)

/-- The sums of `h` terms of `{w + f w} ∪ {f w}` that use at most `k` distinct arguments. -/
def levelSet [DecidableEq W] [Fintype W] (h k : ℕ) (f : W → W) : Finset W :=
  (univ.filter fun t : Fin h → W × Bool ↦ tupleLevel t ≤ k).image (tupleSum f)

lemma mem_levelSet [DecidableEq W] [Fintype W] {h k : ℕ} {f : W → W} {z : W} :
    z ∈ levelSet h k f ↔ ∃ t : Fin h → W × Bool, tupleLevel t ≤ k ∧ tupleSum f t = z := by
  simp [levelSet]

/-- Transport of the level sets along an additive equivalence. -/
lemma card_levelSet_transport {V : Type*} [AddCommGroup V] [DecidableEq W] [Fintype W]
    [DecidableEq V] [Fintype V] (e : W ≃+ V) (h k : ℕ) (f : W → W) :
    #(levelSet h k (fun v ↦ e (f (e.symm v)))) ≤ #(levelSet h k f) := by
  refine (card_le_card ?_).trans (card_image_le (f := e))
  intro z hz
  obtain ⟨s, hs, rfl⟩ := mem_levelSet.1 hz
  refine mem_image.2 ⟨tupleSum f fun i ↦ (e.symm (s i).1, (s i).2), mem_levelSet.2
    ⟨fun i ↦ (e.symm (s i).1, (s i).2), ?_, rfl⟩, ?_⟩
  · refine le_trans ?_ hs
    unfold tupleLevel
    have : (univ.image fun i ↦ e.symm (s i).1) = (univ.image fun i ↦ (s i).1).image e.symm := by
      rw [image_image]; rfl
    rw [this]
    exact card_image_le
  · simp only [tupleSum, map_sum, map_add]
    refine sum_congr rfl fun i _ ↦ ?_
    split_ifs <;> simp

end General

section Step

variable {W : Type} [AddCommGroup W] [DecidableEq W]

/-- Count of the occurrences of the pair `(v, b)` in a tuple. -/
def pairCount {h : ℕ} (τ : Fin h → W × Bool) (v : W) (b : Bool) : ℕ :=
  #{i | τ i = (v, b)}

/-- The new coordinate of the inductive step indexed by the tuple `τ`. -/
def stepCoord {h : ℕ} (p : (Fin h → W × Bool) → ℕ) (τ : Fin h → W × Bool) (v : W)
    (y : ZMod (p τ)) : ZMod (p τ) :=
  -((pairCount τ v true : ℕ) : ZMod (p τ)) *
    (((pairCount τ v true + pairCount τ v false : ℕ) : ZMod (p τ)))⁻¹ * y

/-- The map of the inductive step on `W × ∏_τ ZMod (p τ)`. -/
def stepMap {h : ℕ} (p : (Fin h → W × Bool) → ℕ) (f : W → W)
    (z : W × ((τ : Fin h → W × Bool) → ZMod (p τ))) :
    W × ((τ : Fin h → W × Bool) → ZMod (p τ)) :=
  (f z.1, fun τ ↦ stepCoord p τ z.1 (z.2 τ))

variable {h : ℕ} (p : (Fin h → W × Bool) → ℕ) (f : W → W)

/-- The coordinates added in the inductive step. -/
abbrev StepCoords : Type := (τ : Fin h → W × Bool) → ZMod (p τ)

local notation "M" => StepCoords p

lemma stepMap_fst (t : Fin h → (W × M) × Bool) :
    (tupleSum (stepMap p f) t).1 = tupleSum f (fun i ↦ ((t i).1.1, (t i).2)) := by
  simp only [tupleSum, Prod.fst_sum, Prod.fst_add, stepMap]
  refine sum_congr rfl fun i _ ↦ ?_
  split_ifs <;> simp

/-- The key computation: if distinct arguments of the tuple have distinct first coordinates, then
the coordinate indexed by the projected tuple vanishes. -/
lemma stepMap_snd_eq_zero (hp : ∀ τ, (p τ).Prime ∧ h < p τ) (t : Fin h → (W × M) × Bool)
    (hinj : ∀ i j, (t i).1.1 = (t j).1.1 → (t i).1 = (t j).1) :
    (tupleSum (stepMap p f) t).2 (fun i ↦ ((t i).1.1, (t i).2)) = 0 := by
  set τ : Fin h → W × Bool := fun i ↦ ((t i).1.1, (t i).2) with hτ
  have hsum : (tupleSum (stepMap p f) t).2 τ =
      ∑ i, ((if (t i).2 then (t i).1.2 τ else 0) + stepCoord p τ (t i).1.1 ((t i).1.2 τ)) := by
    simp only [tupleSum, Prod.snd_sum, Finset.sum_apply, Prod.snd_add, Pi.add_apply, stepMap]
    refine sum_congr rfl fun i _ ↦ ?_
    split_ifs <;> simp
  rw [hsum, ← Finset.sum_fiberwise_of_maps_to (g := fun i ↦ (t i).1.1)
    (t := univ.image fun i ↦ (t i).1.1) (fun i _ ↦ mem_image_of_mem _ (mem_univ i))]
  refine sum_eq_zero fun v _ ↦ ?_
  set s : Finset (Fin h) := {i | (t i).1.1 = v} with hs
  rcases s.eq_empty_or_nonempty with he | ⟨i₀, hi₀⟩
  · rw [he, sum_empty]
  have hx : ∀ i ∈ s, (t i).1.2 τ = (t i₀).1.2 τ := by
    intro i hi
    have h1 : (t i).1.1 = v := (mem_filter.1 hi).2
    have h2 : (t i₀).1.1 = v := (mem_filter.1 hi₀).2
    rw [hinj i i₀ (h1.trans h2.symm)]
  have hv : ∀ i ∈ s, (t i).1.1 = v := fun i hi ↦ (mem_filter.1 hi).2
  have hterm : ∀ i ∈ s, ((if (t i).2 then (t i).1.2 τ else 0) +
      stepCoord p τ (t i).1.1 ((t i).1.2 τ)) =
      ((if (t i).2 then (1 : ZMod (p τ)) else 0) +
        -((pairCount τ v true : ℕ) : ZMod (p τ)) *
          (((pairCount τ v true + pairCount τ v false : ℕ) : ZMod (p τ)))⁻¹) *
        (t i₀).1.2 τ := by
    intro i hi
    rw [hx i hi, hv i hi, stepCoord]
    split_ifs <;> ring
  rw [sum_congr rfl hterm, ← sum_mul, sum_add_distrib, sum_const, sum_boole]
  -- counts
  have hα : #{i ∈ s | (t i).2 = true} = pairCount τ v true := by
    unfold pairCount
    congr 1
    ext i
    simp [hs, τ, Prod.ext_iff]
  have hαβ : #s = pairCount τ v true + pairCount τ v false := by
    unfold pairCount
    rw [← card_union_of_disjoint]
    · congr 1
      ext i
      simp only [hs, mem_filter, mem_univ, true_and, mem_union, τ, Prod.ext_iff]
      cases (t i).2 <;> simp
    · rw [disjoint_filter]
      intro i _ h1 h2
      rw [h1] at h2
      simp at h2
  have hpos : 0 < #s := card_pos.2 ⟨i₀, hi₀⟩
  have hle : #s ≤ h := (card_le_univ s).trans (by simp)
  have hcop : Nat.Coprime (#s) (p τ) :=
    (Nat.coprime_of_lt_prime hpos.ne' (lt_of_le_of_lt hle (hp τ).2) (hp τ).1).symm
  have hinv := ZMod.coe_mul_inv_eq_one (#s) hcop
  rw [hαβ] at hinv
  simp only [nsmul_eq_mul] at *
  rw [hα, hαβ]
  have : ((pairCount τ v true : ℕ) : ZMod (p τ)) +
      ((pairCount τ v true + pairCount τ v false : ℕ) : ZMod (p τ)) *
        (-((pairCount τ v true : ℕ) : ZMod (p τ)) *
          (((pairCount τ v true + pairCount τ v false : ℕ) : ZMod (p τ)))⁻¹) = 0 := by
    rw [mul_comm (-_ : ZMod (p τ)), ← mul_assoc, hinv]
    ring
  rw [this, zero_mul]

omit [AddCommGroup W] in
lemma tupleLevel_proj_le [DecidableEq M] (t : Fin h → (W × M) × Bool) :
    tupleLevel (fun i ↦ ((t i).1.1, (t i).2)) ≤ tupleLevel t := by
  classical
  unfold tupleLevel
  have : (univ.image fun i ↦ (t i).1.1) = (univ.image fun i ↦ (t i).1).image Prod.fst := by
    rw [image_image]; rfl
  rw [this]
  exact card_image_le

/-- Every element of the next level set either projects into the previous level set or has a
vanishing new coordinate. -/
lemma mem_levelSet_step [Fintype W] [∀ τ, NeZero (p τ)] [DecidableEq M]
    (hp : ∀ τ, (p τ).Prime ∧ h < p τ) {k : ℕ} {z : W × M}
    (hz : z ∈ levelSet h (k + 1) (stepMap p f)) :
    z.1 ∈ levelSet h k f ∨ ∃ τ, z.2 τ = 0 := by
  obtain ⟨t, ht, rfl⟩ := mem_levelSet.1 hz
  set τ : Fin h → W × Bool := fun i ↦ ((t i).1.1, (t i).2) with hτ
  by_cases hlev : tupleLevel τ ≤ k
  · exact Or.inl (mem_levelSet.2 ⟨τ, hlev, (stepMap_fst p f t).symm⟩)
  · right
    refine ⟨τ, stepMap_snd_eq_zero p f hp t ?_⟩
    have heq : tupleLevel τ = tupleLevel t :=
      le_antisymm (tupleLevel_proj_le p t) (by omega)
    have hinjOn : Set.InjOn Prod.fst (↑(univ.image fun i ↦ (t i).1) : Set (W × M)) := by
      rw [← card_image_iff]
      unfold tupleLevel at heq
      rw [← heq, image_image]
      rfl
    intro i j hij
    exact hinjOn (by simp) (by simp) hij

omit [AddCommGroup W] in
lemma card_coord_eq_zero [Fintype W] [∀ σ, NeZero (p σ)] (τ : Fin h → W × Bool) :
    #(univ.filter fun m : M ↦ m τ = 0) * p τ = Fintype.card M := by
  classical
  have e : {m : M // m τ = 0} × ZMod (p τ) ≃ M :=
    { toFun := fun x ↦ Function.update x.1.val τ x.2
      invFun := fun m ↦ (⟨Function.update m τ 0, by simp⟩, m τ)
      left_inv := by
        rintro ⟨⟨m, hm⟩, c⟩
        ext1
        · ext1
          simp only [Function.update_idem]
          ext σ
          by_cases hσ : σ = τ
          · subst hσ; simp [hm]
          · simp [Function.update_of_ne hσ]
        · simp
      right_inv := by
        intro m
        simp }
  have := Fintype.card_congr e
  rw [Fintype.card_prod, ZMod.card, Fintype.card_subtype] at this
  exact this

end Step

/-- The inductive statement: for every `K`, a cyclic group `ZMod q` and a map whose level-`k` set is
smaller than `q / K`. -/
theorem exists_small_levelSet (h : ℕ) (hh : 0 < h) (k : ℕ) :
    ∀ K : ℕ, ∃ (q : ℕ) (_ : NeZero q) (f : ZMod q → ZMod q),
      #(levelSet h k f) * K < q := by
  induction k with
  | zero =>
    intro K
    refine ⟨1, inferInstance, id, ?_⟩
    have : levelSet h 0 (id : ZMod 1 → ZMod 1) = ∅ := by
      ext z
      simp only [mem_levelSet, notMem_empty, iff_false, not_exists, not_and]
      intro t ht
      exfalso
      unfold tupleLevel at ht
      have : (univ.image fun i ↦ (t i).1).Nonempty := (univ_nonempty_iff.2 ⟨⟨0, hh⟩⟩).image _
      have := this.card_pos
      omega
    simp [this]
  | succ k ih =>
    intro K
    obtain ⟨q, hq, f, hf⟩ := ih (2 * K)
    classical
    set ι := Fin h → ZMod q × Bool
    set N := Fintype.card ι
    let en : ι ≃ Fin N := Fintype.equivFin ι
    let B := 2 * K * N + q + h
    let p : ι → ℕ := fun τ ↦ Nat.nth Nat.Prime (B + en τ)
    have hpprime : ∀ τ, (p τ).Prime := fun τ ↦ Nat.prime_nth_prime _
    have hpge : ∀ τ, B + 2 ≤ p τ := fun τ ↦
      le_trans (by omega) (Nat.add_two_le_nth_prime (B + en τ))
    have hpinj : Function.Injective p := by
      intro σ τ hστ
      have := (Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective hστ
      exact en.injective (Fin.ext (by omega))
    have hpair : Pairwise fun σ τ ↦ Nat.Coprime (p σ) (p τ) := fun σ τ hne ↦
      (Nat.coprime_primes (hpprime σ) (hpprime τ)).2 (fun h ↦ hne (hpinj h))
    have hqcop : Nat.Coprime q (∏ τ, p τ) := by
      refine Nat.Coprime.prod_right fun τ _ ↦ ?_
      have hqpos : 0 < q := Nat.pos_of_ne_zero (NeZero.ne q)
      exact (Nat.coprime_of_lt_prime hqpos.ne' (by have := hpge τ; omega) (hpprime τ)).symm
    have : ∀ τ, NeZero (p τ) := fun τ ↦ ⟨(hpprime τ).ne_zero⟩
    have hpos : 0 < ∏ τ, p τ := Finset.prod_pos fun τ _ ↦ (hpprime τ).pos
    have : NeZero (q * ∏ τ, p τ) :=
      ⟨Nat.mul_ne_zero (NeZero.ne q) hpos.ne'⟩
    let e : ZMod (q * ∏ τ, p τ) ≃+ ZMod q × ((τ : ι) → ZMod (p τ)) :=
      ((ZMod.chineseRemainder hqcop).trans
        (RingEquiv.prodCongr (RingEquiv.refl _) (ZMod.prodEquivPi p hpair))).toAddEquiv
    refine ⟨q * ∏ τ, p τ, inferInstance, fun v ↦ e.symm (stepMap p f (e v)), ?_⟩
    have htrans := card_levelSet_transport e.symm h (k + 1) (stepMap p f)
    simp only [AddEquiv.symm_symm] at htrans
    refine lt_of_le_of_lt (Nat.mul_le_mul_right K htrans) ?_
    -- counting in the product group
    set Mt := (τ : ι) → ZMod (p τ)
    have hsub : levelSet h (k + 1) (stepMap p f) ⊆
        (levelSet h k f ×ˢ (univ : Finset Mt)) ∪
          univ.biUnion (fun τ : ι ↦
            (univ : Finset (ZMod q)) ×ˢ (univ.filter fun m : Mt ↦ m τ = 0)) := by
      intro z hz
      rcases mem_levelSet_step p f (fun τ ↦ ⟨hpprime τ, by have := hpge τ; omega⟩) hz with
        h1 | ⟨τ, h2⟩
      · exact mem_union_left _ (mem_product.2 ⟨h1, mem_univ _⟩)
      · exact mem_union_right _ (mem_biUnion.2 ⟨τ, mem_univ _, mem_product.2
          ⟨mem_univ _, mem_filter.2 ⟨mem_univ _, h2⟩⟩⟩)
    have hcard := card_le_card hsub
    have hu := card_union_le (levelSet h k f ×ˢ (univ : Finset Mt))
      (univ.biUnion (fun τ : ι ↦ (univ : Finset (ZMod q)) ×ˢ (univ.filter fun m : Mt ↦ m τ = 0)))
    have hb := card_biUnion_le (s := (univ : Finset ι))
      (t := fun τ : ι ↦ (univ : Finset (ZMod q)) ×ˢ (univ.filter fun m : Mt ↦ m τ = 0))
    simp only [card_product, card_univ, ZMod.card] at hcard hu hb
    have hMcard : Fintype.card Mt = ∏ τ, p τ := by
      simp [Mt, Fintype.card_pi, ZMod.card]
    -- each coordinate hyperplane is small
    have hsmall : ∀ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0) * (2 * K * N) < Fintype.card Mt := by
      intro τ
      have h1 := card_coord_eq_zero p τ
      have h2 : 2 * K * N < p τ := by have := hpge τ; omega
      have h3 : 0 < #(univ.filter fun m : Mt ↦ m τ = 0) :=
        card_pos.2 ⟨0, mem_filter.2 ⟨mem_univ _, rfl⟩⟩
      calc #(univ.filter fun m : Mt ↦ m τ = 0) * (2 * K * N)
          < #(univ.filter fun m : Mt ↦ m τ = 0) * p τ :=
            Nat.mul_lt_mul_of_pos_left h2 h3
        _ = _ := h1
    have hsumsmall :
        (∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0)) * (2 * K) ≤ Fintype.card Mt := by
      by_cases hK : K = 0
      · simp [hK]
      have hNpos : 0 < N := Fintype.card_pos
      have : (∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0)) * (2 * K) * N ≤
          Fintype.card Mt * N := by
        rw [sum_mul, sum_mul]
        calc ∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0) * (2 * K) * N
            ≤ ∑ _τ : ι, Fintype.card Mt := sum_le_sum fun τ _ ↦ by
              have := hsmall τ; rw [mul_assoc]; omega
          _ = Fintype.card Mt * N := by simp [N, mul_comm]
      exact Nat.le_of_mul_le_mul_right this hNpos
    rw [hMcard] at hsumsmall
    have hprod : Fintype.card Mt = ∏ τ, p τ := hMcard
    -- assemble
    have key : #(levelSet h (k + 1) (stepMap p f)) * (2 * K) <
        2 * (q * ∏ τ, p τ) := by
      have hA : #(levelSet h k f) * (2 * K) * ∏ τ, p τ < q * ∏ τ, p τ :=
        Nat.mul_lt_mul_of_pos_right hf hpos
      have hB : q * (∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0)) * (2 * K) ≤ q * ∏ τ, p τ := by
        rw [mul_assoc]; exact Nat.mul_le_mul_left q hsumsmall
      have hC : #(levelSet h (k + 1) (stepMap p f)) ≤
          #(levelSet h k f) * ∏ τ, p τ + q * ∑ τ : ι, #(univ.filter fun m : Mt ↦ m τ = 0) := by
        rw [← hprod]
        have := sum_const_nat (s := (univ : Finset ι)) (m := q) (f := fun _ ↦ q)
          (fun _ _ ↦ rfl)
        calc _ ≤ _ := hcard.trans hu
          _ ≤ _ := Nat.add_le_add_left (hb.trans (by rw [mul_sum])) _
      nlinarith
    nlinarith

/-- **The Haight–Ruzsa lemma for fourfold sums.** For every `K` there are `q` and `D ⊆ ZMod q`
with `D - D = ZMod q` and fewer than `q / K` sums of four elements of `D`. -/
theorem exists_diffCover_small_fourSums (K : ℕ) :
    ∃ (q : ℕ) (_ : NeZero q) (D : Finset (ZMod q)), (∀ z, ∃ a ∈ D, ∃ b ∈ D, a - b = z) ∧
      #((D ×ˢ D ×ˢ D ×ˢ D).image fun x ↦ x.1 + x.2.1 + x.2.2.1 + x.2.2.2) * K < q := by
  obtain ⟨q, hq, f, hf⟩ := exists_small_levelSet 4 (by norm_num) 4 K
  classical
  refine ⟨q, hq, univ.image (fun w ↦ w + f w) ∪ univ.image f, ?_, ?_⟩
  · intro z
    exact ⟨z + f z, by simp, f z, by simp, by abel⟩
  · refine lt_of_le_of_lt (Nat.mul_le_mul_right K (card_le_card ?_)) hf
    intro z hz
    obtain ⟨⟨a, b, c, d⟩, hx, rfl⟩ := mem_image.1 hz
    simp only [mem_product, mem_union, mem_image, mem_univ, true_and] at hx
    have key : ∀ x, ((∃ w, w + f w = x) ∨ ∃ w, f w = x) →
        ∃ y : ZMod q × Bool, (if y.2 then y.1 else 0) + f y.1 = x := by
      rintro x (⟨w, rfl⟩ | ⟨w, rfl⟩)
      · exact ⟨(w, true), by simp⟩
      · exact ⟨(w, false), by simp⟩
    obtain ⟨ya, hya⟩ := key a hx.1
    obtain ⟨yb, hyb⟩ := key b hx.2.1
    obtain ⟨yc, hyc⟩ := key c hx.2.2.1
    obtain ⟨yd, hyd⟩ := key d hx.2.2.2
    refine mem_levelSet.2 ⟨![ya, yb, yc, yd], ?_, ?_⟩
    · exact card_image_le.trans (by simp)
    · subst hya hyb hyc hyd
      simp only [tupleSum, Fin.sum_univ_four]
      rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1581
