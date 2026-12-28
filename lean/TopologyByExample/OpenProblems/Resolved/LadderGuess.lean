/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.OpenProblems.Resolved.CptLadderSpace
public import TopologyByExample.OpenProblems.Resolved.Stationary

/-!
# Ladders of tuples from the diamond principle

Under `◇` there is a ladder of tuples on `ω₁ × ℕ` which is trivial at stationarily many levels and
which guesses families of tuples: if `w α`, `α ∈ S`, is an unbounded family of `q`-tuples of
distinct points with levels at least `α`, then at arbitrarily high levels all the tuples of the
ladder belong to the family.

The sets guessed by a diamond sequence are read as sets of codes of finite sequences of points. A
level is trivial if the guess does not contain tuples of a fixed length with all coordinates
arbitrarily close to the level; in particular if the guess is empty.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Order Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CptLadderSpace

open CountableStationary

/-- The diamond principle on the standard copy of `ω₁` used here. -/
theorem exists_guess (h : OrdinalCombinatorics.Diamond) : ∃ G : OmegaOne → Set OmegaOne,
    ∀ A : Set OmegaOne, IsStationary {a | G a = A ∩ Iio a} := by
  have key : ∀ {a b : Ordinal.{0}}, a = b → Nonempty (a.ToType ≃o b.ToType) := by
    rintro a _ rfl
    exact ⟨.refl _⟩
  obtain ⟨g⟩ : Nonempty (OmegaOne ≃o OrdinalCombinatorics.OmegaOne) :=
    key (a := Ordinal.omega 1) (b := Ordinal.omega ((0 : ℕ) + 1)) (by simp)
  obtain ⟨d⟩ := h
  refine ⟨fun a ↦ g ⁻¹' d.guess (g a), fun A C hC ↦ ?_⟩
  have hC' : IsClub (g.symm ⁻¹' C) := by
    refine ⟨fun t ht ht₀ _ x hx ↦ ?_, fun x ↦ ?_⟩
    · refine hC.isLUB_mem (t := g.symm '' t) (image_subset_iff.2 ht) (ht₀.image _) ?_
      exact (g.symm.isLUB_image').2 hx
    · obtain ⟨y, hy, hxy⟩ := hC.isCofinal (g.symm x)
      exact ⟨g y, by simpa using hy, by simpa using g.monotone hxy⟩
  obtain ⟨a, ha, haC⟩ := d.stationary (g.symm ⁻¹' A) hC'
  refine ⟨g.symm a, ?_, haC⟩
  change g ⁻¹' d.guess (g (g.symm a)) = _
  rw [g.apply_symm_apply, ha]
  ext x
  simp [g.lt_symm_apply]

/-- The finite sequences of points can be coded by countable ordinals. -/
theorem exists_code : ∃ c : List Pt → OmegaOne, Function.Injective c := by
  have h₁ : #OmegaOne = ℵ₁ := (Cardinal.mk_toType _).trans (Ordinal.card_omega 1)
  have h₂ : #(List Pt) ≤ #OmegaOne := by
    refine (mk_list_le_max Pt).trans (max_le (h₁ ▸ aleph0_le_aleph 1) ?_)
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_le_of_le (h₁ ▸ aleph0_le_aleph 1) le_rfl (h₁ ▸ aleph0_le_aleph 1)
  obtain ⟨e⟩ := h₂
  exact ⟨e, e.injective⟩

/-- A set of codes contains `q`-tuples with coordinates arbitrarily close to a level. -/
def Rich (c : List Pt → OmegaOne) (A : Set OmegaOne) (μ : OmegaOne) (q : ℕ) : Prop :=
  0 < q ∧ ∀ β < μ, ∃ z : ℕ → Pt, c (List.ofFn fun i : Fin q ↦ z i) ∈ A ∧ InjOn z (Iio q) ∧
    ∀ i < q, β < (z i).1 ∧ (z i).1 < μ

/-- A sequence of tuples converging to a level. -/
theorem exists_seq {c : List Pt → OmegaOne} {A : Set OmegaOne} {μ : OmegaOne} (hμ : ⊥ < μ) {q : ℕ}
    (h : Rich c A μ q) : ∃ (z : ℕ → ℕ → Pt) (g : ℕ → OmegaOne),
      (∀ k, c (List.ofFn fun i : Fin q ↦ z k i) ∈ A) ∧ (∀ k, InjOn (z k) (Iio q)) ∧
      (∀ k i, i < q → g k < (z k i).1 ∧ (z k i).1 < μ) ∧
      (∀ β < μ, ∀ᶠ k in atTop, β ≤ g k) ∧ ∀ j k i, i < q → j < k → (z j i).1 ≤ g k := by
  have : Nonempty (Iio μ) := ⟨⟨⊥, hμ⟩⟩
  have : Countable (Iio μ) := ((OmegaOne.countable_Iic μ).mono Iio_subset_Iic_self).to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio μ)
  choose Z hZA hZi hZ using fun β : Iio μ ↦ h.2 β β.property
  have hb (β : Iio μ) : ∃ b : Iio μ, ∀ i < q, (Z β i).1 ≤ b := by
    refine ⟨⟨(Finset.range q).sup fun i ↦ (Z β i).1, ?_⟩, fun i hi ↦
      Finset.le_sup (f := fun i ↦ (Z β i).1) (Finset.mem_range.2 hi)⟩
    exact (Finset.sup_lt_iff hμ).2 fun i hi ↦ (hZ β i (Finset.mem_range.1 hi)).2
  choose b hb using hb
  let g : ℕ → Iio μ := Nat.rec (e 0) fun k r ↦ max (e (k + 1)) (max r (b r))
  have hg (k) : g (k + 1) = max (e (k + 1)) (max (g k) (b (g k))) := rfl
  have hmono : Monotone g := monotone_nat_of_le_succ fun k ↦ by
    rw [hg]
    exact (le_max_left _ _).trans (le_max_right _ _)
  have heg (k) : e k ≤ g k := by
    cases k with
    | zero => exact le_rfl
    | succ k => rw [hg]; exact le_max_left _ _
  refine ⟨fun k ↦ Z (g k), fun k ↦ (g k).val, fun k ↦ hZA _, fun k ↦ hZi _,
    fun k i hi ↦ hZ (g k) i hi, fun β hβ ↦ ?_, fun j k i hi hjk ↦ ?_⟩
  · obtain ⟨k₀, hk₀⟩ := he ⟨β, hβ⟩
    filter_upwards [eventually_ge_atTop k₀] with k hk
    have := (heg k₀).trans (hmono hk)
    rw [hk₀] at this
    exact this
  · have h₁ : b (g j) ≤ g (j + 1) := by
      rw [hg]
      exact (le_max_right _ _).trans (le_max_right _ _)
    exact (hb (g j) i hi).trans (h₁.trans (hmono hjk))

/-- **A guessing ladder.** -/
theorem exists_ladder (h : OrdinalCombinatorics.Diamond) : ∃ L : Ladder,
    IsStationary {μ | L.q μ = 0} ∧
    ∀ (q : ℕ), 0 < q → ∀ (S : Set OmegaOne) (w : OmegaOne → Fin q → Pt), (∀ β, ∃ α ∈ S, β < α) →
      (∀ α ∈ S, Function.Injective (w α)) → (∀ α ∈ S, ∀ i, α ≤ (w α i).1) →
      ∀ β, ∃ μ, β < μ ∧ L.q μ = q ∧ ∀ k, ∃ α ∈ S, ∀ i : Fin q, L.z μ k i = w α i := by
  classical
  obtain ⟨G, hG⟩ := exists_guess h
  obtain ⟨c, hc⟩ := exists_code
  have hex (μ : OmegaOne) : ∃ (q : ℕ) (z : ℕ → ℕ → Pt) (g : ℕ → OmegaOne),
      (∀ k i, i < q → g k < (z k i).1 ∧ (z k i).1 < μ) ∧
      (0 < q → ∀ β < μ, ∀ᶠ k in atTop, β ≤ g k) ∧
      (∀ j k i, i < q → j < k → (z j i).1 ≤ g k) ∧
      (∀ k, InjOn (z k) (Iio q)) ∧
      (0 < q → ∀ k, c (List.ofFn fun i : Fin q ↦ z k i) ∈ G μ) ∧
      (⊥ < μ → ∀ q', Rich c (G μ) μ q' → 0 < q) := by
    by_cases hμ : ⊥ < μ ∧ ∃ q, Rich c (G μ) μ q
    · obtain ⟨hμ, q, hq⟩ := hμ
      obtain ⟨z, g, h₁, h₂, h₃, h₄, h₅⟩ := exists_seq hμ hq
      exact ⟨q, z, g, h₃, fun _ ↦ h₄, h₅, h₂, fun _ ↦ h₁, fun _ _ _ ↦ hq.1⟩
    · refine ⟨0, fun _ _ ↦ (⊥, 0), fun _ ↦ ⊥, by simp, by simp, by simp, by simp, by simp,
        fun h q' hq' ↦ (hμ ⟨h, q', hq'⟩).elim⟩
  choose q z g h₁ h₂ h₃ h₄ h₅ h₆ using hex
  let L : Ladder :=
    { q := q, z := z, g := g
      lt_z := fun μ k i hi ↦ (h₁ μ k i hi).1
      z_lt := fun μ k i hi ↦ (h₁ μ k i hi).2
      cof := h₂
      step := h₃
      inj := fun μ k i j hi hj h ↦ h₄ μ k hi hj h }
  refine ⟨L, (hG ∅).mono fun μ (hμ : G μ = ∅ ∩ Iio μ) ↦ ?_, fun n hn S w hS hinj hlev β ↦ ?_⟩
  · by_contra hq
    have := h₅ μ (Nat.pos_of_ne_zero hq) 0
    rw [hμ, empty_inter] at this
    exact this
  -- the closure conditions
  have hb (b : OmegaOne) : ∃ b', ∀ l, c l = b → ∀ x ∈ l, x.1 ≤ b' := by
    by_cases hb : ∃ l, c l = b
    · obtain ⟨l, rfl⟩ := hb
      obtain ⟨b', hb'⟩ := OmegaOne.bddAbove_of_countable
        ((l.finite_toSet.image Prod.fst).countable)
      refine ⟨b', fun l' hl' x hx ↦ hb' ⟨x, ?_, rfl⟩⟩
      rwa [hc hl'] at hx
    · exact ⟨⊥, fun l hl ↦ (hb ⟨l, hl⟩).elim⟩
  choose r hr using hb
  choose a haS ha using hS
  let code (α : OmegaOne) : OmegaOne := c (List.ofFn (w α))
  obtain ⟨μ, hμG, hμ, hβμ⟩ := hG (code '' S)
    ((isClub_closed fun β ↦ max (r β) (code (a β))).inter cof_ne (isClub_Ioi β))
  have hrich : Rich c (G μ) μ n := by
    refine ⟨hn, fun β hβ ↦ ?_⟩
    have hcode : code (a β) < μ := (le_max_right _ _).trans_lt (hμ.2 β hβ).2
    have hG' : code (a β) ∈ G μ := by
      rw [hμG]
      exact ⟨⟨_, haS β, rfl⟩, hcode⟩
    have hw : (fun i : Fin n ↦ (fun j ↦ if h : j < n then w (a β) ⟨j, h⟩ else (⊥, 0) : ℕ → Pt) i) =
        w (a β) := by
      funext i
      simp
    refine ⟨fun j ↦ if h : j < n then w (a β) ⟨j, h⟩ else (⊥, 0), by rw [hw]; exact hG',
      fun i hi j hj hij ↦ ?_, fun i hi ↦ ?_⟩
    · have hi : i < n := hi
      have hj : j < n := hj
      simp only [hi, hj, dite_true] at hij
      exact congrArg Fin.val (hinj _ (haS β) hij)
    · simp only [hi, dite_true]
      refine ⟨(ha β).trans_le (hlev _ (haS β) _), ?_⟩
      exact (hr _ _ rfl _ (List.mem_ofFn.2 ⟨⟨i, hi⟩, rfl⟩)).trans_lt
        ((le_max_left _ _).trans_lt (hμ.2 _ hcode).2)
  have hq : 0 < q μ := h₆ μ hμ.1 n hrich
  have hmem (k) : ∃ α ∈ S, List.ofFn (fun i : Fin (q μ) ↦ z μ k i) = List.ofFn (w α) := by
    have := h₅ μ hq k
    rw [hμG] at this
    obtain ⟨⟨α, hα, h⟩, -⟩ := this
    exact ⟨α, hα, (hc h).symm⟩
  have hqn : q μ = n := by
    obtain ⟨α, -, h⟩ := hmem 0
    simpa using congrArg List.length h
  refine ⟨μ, hβμ, hqn, fun k ↦ ?_⟩
  obtain ⟨α, hα, h⟩ := hmem k
  refine ⟨α, hα, fun i ↦ ?_⟩
  have h' := congrArg (fun l : List Pt ↦ l[(i : ℕ)]?) h
  have hi : (i : ℕ) < q μ := hqn ▸ i.isLt
  simpa [List.getElem?_ofFn, hi] using h'

end TopologyByExample.OpenProblems.Resolved.CptLadderSpace
