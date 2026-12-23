/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Local
import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Functions which induce an automorphism on all sets orthogonal to a sequence

Let `Φ` be an automorphism of the sets of natural numbers in a transitive model `N` modulo finite
sets, let `A 0 ⊆ A 1 ⊆ …` be a sequence in `N` with union `ω`, and let the one-to-one partial
function `H` in `N` induce `Φ` on each set in `N` which has a finite intersection with each `A n`.
Then `H` induces `Φ` on all sets in `N` outside some `A n` (`AutIn.exists_tail`).

For each set `Y` in `N` there is `n` such that `p ∈ Y` if and only if `H p ∈ Φ Y`, for all `p`
outside `A n` (`AutIn.exists_uniform`); otherwise there would be infinitely many counterexamples
which form a set orthogonal to the sequence. If the conclusion fails, then there are infinite sets
`x i ⊆ A (n (i + 1)) \ A (n i)` such that `H p` belongs to `Φ (A (n (i + 1)))` but not to
`Φ (x i)` or `Φ (A (n i))` for infinitely many `p ∈ x i`, and their union contradicts this.

The theorem is a form of Lemma 2.4 of A. Dow, *Autohomeomorphisms of pre-images of `ℕ*`*,
arXiv:2207.10557, and the choice of the sets `x i` is similar.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.OCAZFC
  Forcing.FilterMiller

/-- The function `Φ` acts in `N` as an automorphism modulo finite sets, and it is definable. -/
structure AutIn (N : Set ZFSet.{u}) (Φ : Set ℕ → Set ℕ) : Prop where
  /-- It is an automorphism of the sets in the model. -/
  aut : PartialAut Φ {A | FilterMiller.Real N A}
  /-- Its values are in the model. -/
  mem : ∀ A, FilterMiller.Real N A → FilterMiller.Real N (Φ A)
  /-- It is onto. -/
  surj : ∀ A, FilterMiller.Real N A → ∃ B, FilterMiller.Real N B ∧ Φ B =* A
  /-- It is definable in the model. -/
  sterm : ∀ T : (ℕ → ZFSet.{u}) → Set ℕ, STerm N T → STerm N (fun ρ ↦ Φ (T ρ))

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Φ : Set ℕ → Set ℕ} {A : ℕ → Set ℕ}
  {H : Set (ℕ × ℕ)}

private theorem num (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)

/-- The set `b` has a finite intersection with each member of the sequence. -/
@[expose] def Orth (A : ℕ → Set ℕ) (b : Set ℕ) : Prop := ∀ k, (b ∩ A k).Finite

/-- A set which is contained in no member of the sequence has an infinite orthogonal subset. -/
theorem exists_orth (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1}) (hm : Monotone A)
    (hu : ∀ i, ∃ k, i ∈ A k) {Q : Set ℕ} (hQ : FilterMiller.Real N Q)
    (h : ∀ n, ∃ p ∈ Q, p ∉ A n) :
    ∃ b, FilterMiller.Real N b ∧ b ⊆ Q ∧ b.Infinite ∧ Orth A b := by
  classical
  have hAd (i j : ℕ) : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i) ∈ A (de ℕ (ρ j))) :=
    (Term.mem (.prodMk (num j) (num i)) (.const hA)).of_iff fun _ _ ↦ Iff.rfl
  let b : Set ℕ := {p | ∃ n : ℕ, p ∈ Q ∧ p ∉ A n ∧ ∀ q : ℕ, q ∈ Q → q ∉ A n → p ≤ q}
  have hb : FilterMiller.Real N b := STerm.real (.setOf (ex_coded
    (.and (Term.mem (num 1) (.const hQ)) (.and (hAd 1 0).not (all_coded
      (.imp (Term.mem (num 0) (.const hQ)) (.imp (hAd 0 1).not
        (Term.le (num 2) (num 0)))))))))
  have hbn (n : ℕ) : ∃ p ∈ b, p ∉ A n :=
    ⟨Nat.find (h n), ⟨n, (Nat.find_spec (h n)).1, (Nat.find_spec (h n)).2,
      fun q h1 h2 ↦ Nat.find_min' (h n) ⟨h1, h2⟩⟩, (Nat.find_spec (h n)).2⟩
  refine ⟨b, hb, fun p ⟨_, h, _⟩ ↦ h, fun hf ↦ ?_, fun k ↦ ?_⟩
  · choose e he using hu
    obtain ⟨m, hm'⟩ := (hf.image e).bddAbove
    obtain ⟨p, hp, h1⟩ := hbn m
    exact h1 (hm (hm' (mem_image_of_mem e hp)) (he p))
  · refine ((Set.finite_Iio k).image fun n ↦ Nat.find (h n)).subset ?_
    rintro p ⟨⟨n, h1, h2, h3⟩, h4⟩
    refine ⟨n, by_contra fun hn ↦ h2 (hm (not_lt.mp hn) h4), le_antisymm ?_ ?_⟩
    · exact Nat.find_min' (h n) ⟨h1, h2⟩
    · exact h3 _ (Nat.find_spec (h n)).1 (Nat.find_spec (h n)).2

theorem img_infinite (hi : PartialInj H) {x : Set ℕ} (hx : x.Infinite) (hd : x ⊆ domain H) :
    (img H x).Infinite := by
  choose! e he using hd
  refine (hx.image fun i h i' h' hii ↦ ?_).mono (s := e '' x) ?_
  · exact (hi _ (he h) _ (he h')).mpr hii
  · rintro _ ⟨i, h, rfl⟩
    exact mem_img.mpr ⟨i, h, he h⟩

namespace AutIn

variable (hΦ : AutIn N Φ) (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1}) (hm : Monotone A)
  (hu : ∀ i, ∃ k, i ∈ A k) (hH : FilterMiller.Real N H)
  (hK : ∀ b, FilterMiller.Real N b → Orth A b → img H b =* Φ b)

include hΦ hA hm hu hH hK

omit hH in
/-- Almost all points are in the domain. -/
private theorem exists_domain (hH : FilterMiller.Real N H) : ∃ n, ∀ p ∉ A n, p ∈ domain H := by
  by_contra! hno
  obtain ⟨b, hb, hs, hbi, ho⟩ := exists_orth hA hm hu
    (Q := {p | p ∉ domain H}) (STerm.real (STerm.const (real_domain hH)).compl)
      fun n ↦ let ⟨p, h, h'⟩ := hno n; ⟨p, h', h⟩
  refine hbi ((hΦ.aut.finite b hb).mp ((hK b hb ho).symm.finite_of_finite ?_))
  convert finite_empty
  exact Set.eq_empty_of_forall_notMem fun j hj ↦
    let ⟨l, hl, h⟩ := mem_img.mp hj; hs hl ⟨j, h⟩

/-- **Uniform agreement.** Outside some member of the sequence the function sends exactly the
members of `Y` to members of `Φ Y`. -/
theorem exists_uniform (hi : PartialInj H) {Y : Set ℕ} (hY : FilterMiller.Real N Y) :
    ∃ n, ∀ p ∉ A n, ∀ j, (p, j) ∈ H → (p ∈ Y ↔ j ∈ Φ Y) := by
  have hY' := hΦ.mem Y hY
  have hHd (i j : ℕ) : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ (de ℕ (ρ i), de ℕ (ρ j)) ∈ H) :=
    Term.mem (.prodMk (num i) (num j)) (.const hH)
  have h1 : ∃ n, ∀ p ∉ A n, ∀ j, (p, j) ∈ H → p ∈ Y → j ∈ Φ Y := by
    by_contra! hno
    obtain ⟨b, hb, hs, hbi, ho⟩ := exists_orth hA hm hu
      (Q := {p | p ∈ Y ∧ ∃ j : ℕ, (p, j) ∈ H ∧ j ∉ Φ Y})
      (STerm.real (.setOf (.and (Term.mem (num 0) (.const hY)) (ex_coded (.and (hHd 1 0)
        (.not (Term.mem (num 0) (.const hY')))))))) fun n ↦
          let ⟨p, h, j, h1, h2, h3⟩ := hno n; ⟨p, ⟨h2, j, h1, h3⟩, h⟩
    have h2 := hK b hb ho
    refine hbi ((hΦ.aut.finite b hb).mp (((almostEq_iff.mp h2).2.union
      (hΦ.aut.almost_subset hb hY fun p hp ↦ (hs hp).1)).subset fun j hj ↦ ?_))
    by_cases h : j ∈ img H b
    · obtain ⟨p, hp, h⟩ := mem_img.mp h
      obtain ⟨-, j', h3, h4⟩ := hs hp
      obtain rfl : j = j' := (hi _ h _ h3).mp rfl
      exact .inr ⟨hj, h4⟩
    · exact .inl ⟨hj, h⟩
  have h2 : ∃ n, ∀ p ∉ A n, ∀ j, (p, j) ∈ H → j ∈ Φ Y → p ∈ Y := by
    by_contra! hno
    obtain ⟨b, hb, hs, hbi, ho⟩ := exists_orth hA hm hu
      (Q := {p | p ∉ Y ∧ ∃ j : ℕ, (p, j) ∈ H ∧ j ∈ Φ Y})
      (STerm.real (.setOf (.and (.not (Term.mem (num 0) (.const hY))) (ex_coded (.and (hHd 1 0)
        (Term.mem (num 0) (.const hY'))))))) fun n ↦
          let ⟨p, h, j, h1, h2, h3⟩ := hno n; ⟨p, ⟨h3, j, h1, h2⟩, h⟩
    have h2 := hK b hb ho
    have h3 : (Φ b ∩ Φ Y).Finite := by
      refine (hΦ.aut.inter b hb Y hY).symm.finite_of_finite
        ((hΦ.aut.finite _ (hb.inter hY)).mpr ?_)
      convert finite_empty
      exact Set.eq_empty_of_forall_notMem fun p hp ↦ (hs hp.1).1 hp.2
    refine hbi ((hΦ.aut.finite b hb).mp (((almostEq_iff.mp h2).2.union h3).subset fun j hj ↦ ?_))
    by_cases h : j ∈ img H b
    · obtain ⟨p, hp, h⟩ := mem_img.mp h
      obtain ⟨-, j', h3, h4⟩ := hs hp
      obtain rfl : j = j' := (hi _ h _ h3).mp rfl
      exact .inr ⟨hj, h4⟩
    · exact .inl ⟨hj, h⟩
  obtain ⟨n, hn⟩ := h1
  obtain ⟨n', hn'⟩ := h2
  exact ⟨max n n', fun p hp j hj ↦ ⟨hn p (fun h ↦ hp (hm (le_max_left _ _) h)) j hj,
    hn' p (fun h ↦ hp (hm (le_max_right _ _) h)) j hj⟩⟩

omit [TransitiveModel N] hA hm hu hH hK in
private theorem real_inter_image {Δ : Set ℕ} [TransitiveModel N] (hH : FilterMiller.Real N H)
    (hΔ : FilterMiller.Real N Δ) :
    FilterMiller.Real N {p | p ∈ Δ ∧ ∃ j : ℕ, (p, j) ∈ H ∧ j ∉ Φ Δ} :=
  STerm.real (.setOf (.and (Term.mem (num 0) (.const hΔ)) (ex_coded
    (.and (Term.mem (.prodMk (num 1) (num 0)) (.const hH))
      (.not (Term.mem (num 0) (.const (hΦ.mem Δ hΔ))))))))

omit hA hm hu hK in
/-- If the function does not give the image of `Δ`, then the images of some infinite subset of `Δ`
under the function and under the automorphism have a finite intersection. -/
theorem exists_disjoint_image (hi : PartialInj H) {Δ : Set ℕ} (hΔ : FilterMiller.Real N Δ)
    (hn : ¬ img H Δ =* Φ Δ) :
    ∃ x, FilterMiller.Real N x ∧ x ⊆ Δ ∧ x.Infinite ∧ (img H x ∩ Φ x).Finite := by
  have hI := real_img hH hΔ
  by_cases h : (img H Δ \ Φ Δ).Finite
  · have h' : (Φ Δ \ img H Δ).Infinite := fun h' ↦ hn (almostEq_iff.mpr ⟨h, h'⟩)
    have hR := (hΦ.mem Δ hΔ).diff hI
    obtain ⟨z, hz, hz'⟩ := hΦ.surj _ hR
    have hx := hz.inter hΔ
    have h1 : Φ (z ∩ Δ) =* Φ Δ \ img H Δ := by
      have h2 := (hΦ.aut.inter z hz Δ hΔ).trans (hz'.inter (.refl _))
      rwa [inter_eq_self_of_subset_left Set.sdiff_subset] at h2
    refine ⟨z ∩ Δ, hx, inter_subset_right,
      fun hf ↦ h' (h1.symm.finite_of_finite ((hΦ.aut.finite _ hx).mpr hf)), ?_⟩
    refine (almostEq_iff.mp h1).1.subset fun j ⟨h2, h3⟩ ↦ ⟨h3, fun h4 ↦ h4.2 ?_⟩
    exact img_mono inter_subset_right h2
  · let x : Set ℕ := {p | p ∈ Δ ∧ ∃ j : ℕ, (p, j) ∈ H ∧ j ∉ Φ Δ}
    have hx : FilterMiller.Real N x := hΦ.real_inter_image hH hΔ
    refine ⟨x, hx, fun p hp ↦ hp.1, fun hf ↦ h ((hf.biUnion fun l _ ↦ hi.finite_rows l).subset
      fun j ⟨h1, h2⟩ ↦ ?_), (hΦ.aut.almost_subset hx hΔ fun p hp ↦ hp.1).subset
        fun j ⟨h1, h2⟩ ↦ ⟨h2, ?_⟩⟩
    · obtain ⟨l, hl, h3⟩ := mem_img.mp h1
      exact mem_biUnion (show l ∈ x from ⟨hl, j, h3, h2⟩) h3
    · obtain ⟨l, ⟨-, j', h3, h4⟩, h5⟩ := mem_img.mp h1
      obtain rfl : j = j' := (hi _ h5 _ h3).mp rfl
      exact h4

omit hA hm hu in
/-- If the images of an infinite set of points under the function and under the automorphism have
a finite intersection, then the first image meets the image of some `A k` in an infinite set. -/
private theorem exists_catch (hi : PartialInj H) (hA : ∀ k, FilterMiller.Real N (A k)) {x : Set ℕ}
    (hx : FilterMiller.Real N x) (hxi : x.Infinite) (hd : x ⊆ domain H)
    (hf : (img H x ∩ Φ x).Finite) : ∃ k, (img H x ∩ Φ (A k)).Infinite := by
  by_contra! hno
  obtain ⟨z, hz, hz'⟩ := hΦ.surj _ (real_img hH hx)
  have ho : Orth A z := fun k ↦ (hΦ.aut.finite _ (hz.inter (hA k))).mp
    (((hΦ.aut.inter z hz _ (hA k)).trans (hz'.inter (.refl _))).finite_of_finite (hno k))
  have h1 : (z ∩ x).Finite := (hΦ.aut.finite _ (hz.inter hx)).mp
    (((hΦ.aut.inter z hz x hx).trans (hz'.inter (.refl _))).finite_of_finite hf)
  have h2 := (hK z hz ho).trans hz'
  refine img_infinite hi hxi hd (((almostEq_iff.mp h2).2.union
    (h1.biUnion fun l _ ↦ hi.finite_rows l)).subset fun j hj ↦ ?_)
  by_cases h : j ∈ img H z
  · obtain ⟨l, hl, h3⟩ := mem_img.mp h
    obtain ⟨l', hl', h4⟩ := mem_img.mp hj
    obtain rfl : l = l' := (hi _ h3 _ h4).mpr rfl
    exact .inr (mem_biUnion ⟨hl, hl'⟩ h3)
  · exact .inl ⟨hj, h⟩

/-- The step of the construction. -/
private theorem exists_piece (hi : PartialInj H)
    (hn : ∀ n, ∃ Δ, FilterMiller.Real N Δ ∧ Disjoint Δ (A n) ∧ ¬ img H Δ =* Φ Δ) (n : ℕ) :
    ∃ k x, n < k ∧ FilterMiller.Real N x ∧ x ⊆ A k \ A n ∧
      {j | j ∈ img H x ∧ j ∉ Φ x ∧ j ∉ Φ (A n) ∧ j ∈ Φ (A k)}.Infinite := by
  have hAr (k : ℕ) : FilterMiller.Real N (A k) := STerm.real
    ((STerm.setOf (Term.mem (.prodMk (.const k) (num 0)) (.const hA))) :
      STerm N fun _ ↦ {i : ℕ | (k, i) ∈ {p : ℕ × ℕ | p.2 ∈ A p.1}})
  obtain ⟨n₁, h1⟩ := hΦ.exists_domain hA hm hu hK hH
  obtain ⟨n₂, h2⟩ := hΦ.exists_uniform hA hm hu hH hK hi (hAr n)
  let m := max n (max n₁ n₂)
  obtain ⟨Δ, hΔ, hd, hne⟩ := hn m
  obtain ⟨x, hx, hxΔ, hxi, hxf⟩ := hΦ.exists_disjoint_image hH hi hΔ hne
  have hxm {p : ℕ} (hp : p ∈ x) {k : ℕ} (hk : k ≤ m) : p ∉ A k := fun h ↦
    Set.disjoint_left.mp hd (hxΔ hp) (hm hk h)
  have hxd : x ⊆ domain H := fun p hp ↦
    h1 p (hxm hp ((le_max_left _ _).trans (le_max_right _ _)))
  obtain ⟨k₀, hk₀⟩ : ∃ k, (x ∩ A k).Infinite := by
    by_contra! hno
    refine img_infinite hi hxi hxd ?_
    refine ((almostEq_iff.mp (hK x hx hno)).1.union hxf).subset fun j hj ↦ ?_
    by_cases h : j ∈ Φ x
    exacts [.inr ⟨hj, h⟩, .inl ⟨hj, h⟩]
  have hx' := hx.inter (hAr k₀)
  have hf' : (img H (x ∩ A k₀) ∩ Φ (x ∩ A k₀)).Finite :=
    (hxf.union (hΦ.aut.almost_subset hx' hx inter_subset_left)).subset fun j ⟨h3, h4⟩ ↦ by
      by_cases h : j ∈ Φ x
      exacts [.inl ⟨img_mono inter_subset_left h3, h⟩, .inr ⟨h4, h⟩]
  obtain ⟨k₁, hk₁⟩ := hΦ.exists_catch hH hK hi hAr hx' hk₀ (inter_subset_left.trans hxd) hf'
  let k := max (n + 1) (max k₀ k₁)
  refine ⟨k, x ∩ A k₀, Nat.lt_of_succ_le (le_max_left _ _), hx', fun p hp ↦
    ⟨hm ((le_max_left _ _).trans (le_max_right _ _)) hp.2, hxm hp.1 (le_max_left _ _)⟩,
    fun hf ↦ hk₁ ?_⟩
  refine ((hf.union hf').union (hΦ.aut.almost_subset (hAr k₁) (hAr k)
    (hm ((le_max_right _ _).trans (le_max_right _ _))))).subset fun j ⟨h3, h4⟩ ↦ ?_
  by_cases h5 : j ∈ Φ (A k)
  · by_cases h6 : j ∈ Φ (x ∩ A k₀)
    · exact .inl (.inr ⟨h3, h6⟩)
    · refine .inl (.inl ⟨h3, h6, fun h7 ↦ ?_, h5⟩)
      obtain ⟨p, hp, h⟩ := mem_img.mp h3
      exact hxm hp.1 (le_max_left _ _) ((h2 p (hxm hp.1 ((le_max_right _ _).trans
        (le_max_right _ _))) j h).mpr h7)
  · exact .inr ⟨h4, h5⟩

/-- **Agreement outside a member of the sequence.** If a one-to-one partial function in `N` induces
`Φ` on each set orthogonal to an increasing sequence, then it induces `Φ` on all sets outside some
member of the sequence. -/
theorem exists_tail (hi : PartialInj H) :
    ∃ n, ∀ Δ, FilterMiller.Real N Δ → Disjoint Δ (A n) → img H Δ =* Φ Δ := by
  by_contra! hn
  have hpiece := hΦ.exists_piece hA hm hu hH hK hi hn
  have hω := omega_mem (M := N)
  have hP := powersetIn_mem hω
  have hAr (k : ℕ) : FilterMiller.Real N (A k) := STerm.real
    ((STerm.setOf (Term.mem (.prodMk (.const k) (num 0)) (.const hA))) :
      STerm N fun _ ↦ {i : ℕ | (k, i) ∈ {p : ℕ × ℕ | p.2 ∈ A p.1}})
  -- the states of the construction code a number and a set
  let IsNum (y : ZFSet.{u}) (n : ℕ) : Prop := ∀ m : ℕ, (0, m) ∈ rd (ℕ × ℕ) y ↔ m = n
  let pt (y : ZFSet.{u}) : Set ℕ := {p | (1, p) ∈ rd (ℕ × ℕ) y}
  let R (y y' : ZFSet.{u}) : Prop := ∀ n : ℕ, IsNum y n → ∃ k : ℕ, n < k ∧ IsNum y' k ∧
    (∀ p : ℕ, p ∈ pt y' → p ∈ A k ∧ p ∉ A n) ∧ ∀ m : ℕ, ∃ j : ℕ, m ≤ j ∧ j ∈ img H (pt y') ∧
      j ∉ Φ (pt y') ∧ j ∉ Φ (A n) ∧ j ∈ Φ (A k)
  have hAt (k : ℕ) : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ A (de ℕ (ρ k))) :=
    .setOf (P := fun i ρ ↦ i ∈ A (de ℕ (ρ k)))
      ((Term.mem (.prodMk (num (k + 1)) (num 0)) (.const hA)).of_iff fun _ _ ↦ Iff.rfl)
  have hrd (k : ℕ) : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ rd (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
  have hpt (k : ℕ) : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ pt (ρ k)) :=
    .setOf (P := fun p ρ ↦ (1, p) ∈ rd (ℕ × ℕ) (ρ k))
      (Term.mem (.prodMk (.const 1) (num 0)) (hrd (k + 1)))
  have hnum (i k : ℕ) : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ IsNum (ρ i) (de ℕ (ρ k))) :=
    all_coded (.iff (Term.mem (.prodMk (.const 0) (num 0)) (hrd (i + 1)))
      (Term.eq (num 0) (num (k + 1))))
  have hR : Definable2 N R := by
    have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∀ p : ℕ, p ∈ pt (ρ 3) →
        p ∈ A (de ℕ (ρ 0)) ∧ p ∉ A (de ℕ (ρ 1))) :=
      all_coded (.imp (Term.mem (num 0) (hpt 4)) (.and (Term.mem (num 0) (hAt 1))
        (.not (Term.mem (num 0) (hAt 2)))))
    have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∀ m : ℕ, ∃ j : ℕ, m ≤ j ∧
        j ∈ img H (pt (ρ 3)) ∧ j ∉ Φ (pt (ρ 3)) ∧ j ∉ Φ (A (de ℕ (ρ 1))) ∧
          j ∈ Φ (A (de ℕ (ρ 0)))) :=
      all_coded (ex_coded (.and (Term.le (num 1) (num 0))
        (.and (Term.mem (num 0) (img_sterm (.const hH) (hpt 5)))
          (.and (.not (Term.mem (num 0) (hΦ.sterm _ (hpt 5))))
            (.and (.not (Term.mem (num 0) (hΦ.sterm _ (hAt 3))))
              (Term.mem (num 0) (hΦ.sterm _ (hAt 2))))))))
    have h3 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ k : ℕ, de ℕ (ρ 0) < k ∧
        IsNum (ρ 2) k ∧ (∀ p : ℕ, p ∈ pt (ρ 2) → p ∈ A k ∧ p ∉ A (de ℕ (ρ 0))) ∧
          ∀ m : ℕ, ∃ j : ℕ, m ≤ j ∧ j ∈ img H (pt (ρ 2)) ∧ j ∉ Φ (pt (ρ 2)) ∧
            j ∉ Φ (A (de ℕ (ρ 0))) ∧ j ∈ Φ (A k)) :=
      ex_coded (.and (Term.lt (num 1) (num 0)) (.and (hnum 3 0) (.and h1 h2)))
    exact all_coded (.imp (hnum 1 0) h3)
  have hcode (k : ℕ) {x : Set ℕ} (hx : FilterMiller.Real N x) :
      ∃ y ∈ powersetIn N ZFSet.omega, IsNum y k ∧ pt y = x := by
    let c : Set (ℕ × ℕ) := {q | (q.1 = 0 ∧ q.2 = k) ∨ (q.1 = 1 ∧ q.2 ∈ x)}
    have hw : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have hc : FilterMiller.Real N c := STerm.real (.setOf (.or (.and (Term.eq hw.fst (.const 0))
      (Term.eq hw.snd (.const k))) (.and (Term.eq hw.fst (.const 1))
        (Term.mem hw.snd (.const hx)))))
    refine ⟨st c, (mem_powersetIn hω).mpr ⟨hc, st_subset c⟩, fun m ↦ ?_, ?_⟩
    · simp [rd_st, c]
    · ext p
      simp [pt, rd_st, c]
  obtain ⟨y₀, hy₀, h0, -⟩ := hcode 0 (hAr 0)
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable (R := fun _ y y' ↦ R y y') hP hy₀
    ((hR.reindex (fun | 0 => 1 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl) fun _ _ y _ ↦ by
      by_cases h : ∃ n, IsNum y n
      · obtain ⟨n, hn⟩ := h
        obtain ⟨k, x, hk, hx, hs, hinf⟩ := hpiece n
        obtain ⟨y', hy', h1, h2⟩ := hcode k hx
        refine ⟨y', hy', fun n' hn' ↦ ?_⟩
        obtain rfl : n = n' := (hn' n).mp ((hn n).mpr rfl)
        refine ⟨k, hk, h1, fun p hp ↦ hs (h2 ▸ hp), fun m ↦ ?_⟩
        obtain ⟨j, h3, h4⟩ := hinf.exists_gt m
        exact ⟨j, h4.le, h2.symm ▸ h3⟩
      · exact ⟨y₀, hy₀, fun n hn ↦ (h ⟨n, hn⟩).elim⟩
  let s (i : ℕ) : ZFSet.{u} := apply f (zfNat i)
  have hs (i : ℕ) : R (s i) (s (i + 1)) := hfs _ (zfNat_mem_omega i)
  have hnex (i : ℕ) : ∃ n, IsNum (s i) n := by
    induction i with
    | zero => exact ⟨0, by simpa [s, zfNat, hf0] using h0⟩
    | succ i ih =>
      obtain ⟨n, hn⟩ := ih
      obtain ⟨k, -, hk, -⟩ := hs i n hn
      exact ⟨k, hk⟩
  choose n hn using hnex
  have hstep (i : ℕ) : n i < n (i + 1) ∧ (∀ p ∈ pt (s (i + 1)), p ∈ A (n (i + 1)) ∧ p ∉ A (n i)) ∧
      ∀ m : ℕ, ∃ j : ℕ, m ≤ j ∧ j ∈ img H (pt (s (i + 1))) ∧ j ∉ Φ (pt (s (i + 1))) ∧
        j ∉ Φ (A (n i)) ∧ j ∈ Φ (A (n (i + 1))) := by
    obtain ⟨k, h1, h2, h3, h4⟩ := hs i _ (hn i)
    obtain rfl : k = n (i + 1) := (hn (i + 1) k).mp ((h2 k).mpr rfl)
    exact ⟨h1, h3, h4⟩
  have hnm : StrictMono n := strictMono_nat_of_lt_succ fun i ↦ (hstep i).1
  let Y : Set ℕ := {p | ∃ i, p ∈ pt (s (i + 1))}
  have hsN (i : ℕ) : s i ∈ N := trans hP (apply_mem_codomain hff (zfNat_mem_omega i))
  have hY : FilterMiller.Real N Y := by
    have h1 : FilterMiller.Real N {p : ℕ | ∃ i ∈ (ZFSet.omega : ZFSet.{u}),
        ∃ y ∈ powersetIn N ZFSet.omega, ZFSet.pair i y ∈ f ∧ i ≠ ∅ ∧ (1, p) ∈ rd (ℕ × ℕ) y} := by
      have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ (1, de ℕ (ρ 2)) ∈ rd (ℕ × ℕ) (ρ 0)) :=
        Term.mem (.prodMk (.const 1) (num 2)) (hrd 0)
      exact STerm.real (.setOf (by zfdef [h2]))
    convert h1 using 1
    ext p
    constructor
    · rintro ⟨i, h⟩
      have hi := zfNat_mem_omega.{u} (i + 1)
      refine ⟨_, hi, _, apply_mem_codomain hff hi, (pair_mem_iff_apply hff hi).mpr rfl, ?_, h⟩
      exact fun h ↦ ZFSet.notMem_empty (zfNat i) (h.subset (ZFSet.mem_insert (zfNat i) (zfNat i)))
    · rintro ⟨i, hi, y, -, h, hne, hp⟩
      obtain rfl := (pair_mem_iff_apply hff hi).mp h
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      cases i with
      | zero => exact (hne rfl).elim
      | succ i => exact ⟨i, hp⟩
  -- the union of the pieces contradicts the uniform agreement
  obtain ⟨m, hmY⟩ := hΦ.exists_uniform hA hm hu hH hK hi hY
  obtain ⟨-, h1, h2⟩ := hstep m
  have hx : FilterMiller.Real N (pt (s (m + 1))) := (hpt 0).real_of (ρ := fun _ ↦ s (m + 1))
    fun _ ↦ hsN _
  have hcut := hY.inter (hAr (n (m + 1)))
  have hsub : Y ∩ A (n (m + 1)) ⊆ pt (s (m + 1)) ∪ A (n m) := by
    rintro p ⟨⟨i, hp⟩, h⟩
    obtain ⟨-, h3, -⟩ := hstep i
    rcases lt_trichotomy i m with hlt | rfl | hgt
    · exact .inr (hm (hnm.monotone hlt) (h3 p hp).1)
    · exact .inl hp
    · exact ((h3 p hp).2 (hm (hnm.monotone hgt) h)).elim
  have hxA : FilterMiller.Real N (pt (s (m + 1)) ∪ A (n m)) :=
    STerm.real (.union (.const hx) (.const (hAr _)))
  have hfin := ((almostEq_iff.mp (hΦ.aut.inter Y hY _ (hAr (n (m + 1))))).2.union
    (hΦ.aut.almost_subset hcut hxA hsub)).union
      (almostEq_iff.mp (hΦ.aut.union _ hx _ (hAr (n m)))).1
  refine infinite_of_forall_exists_le (A := {j | j ∈ img H (pt (s (m + 1))) ∧
    j ∉ Φ (pt (s (m + 1))) ∧ j ∉ Φ (A (n m)) ∧ j ∈ Φ (A (n (m + 1)))}) (fun l ↦
      let ⟨j, h, h'⟩ := h2 l; ⟨j, h', h⟩) (hfin.subset fun j ⟨h3, h4, h5, h6⟩ ↦ ?_)
  obtain ⟨p, hp, h⟩ := mem_img.mp h3
  have hj : j ∈ Φ Y := (hmY p (fun h ↦ (h1 p hp).2 (hm (hnm.id_le m) h)) j h).mp ⟨m, hp⟩
  by_cases h7 : j ∈ Φ (Y ∩ A (n (m + 1)))
  · by_cases h8 : j ∈ Φ (pt (s (m + 1)) ∪ A (n m))
    · exact .inr ⟨h8, fun h ↦ h.elim h4 h5⟩
    · exact .inl (.inr ⟨h7, h8⟩)
  · exact .inl (.inl ⟨⟨hj, h6⟩, h7⟩)

end AutIn

end TopologyByExample.TrivialAutomorphisms
