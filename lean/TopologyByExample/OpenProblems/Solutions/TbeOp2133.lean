/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# TBE-OP-2133: `Θₙ ≥ ℵₙ`

We prove `MultipartiteInfiniteMonochromaticThresholdThetaNGeAlephN` (the lower-bound half of
Todorčević's Question 9.3.4 in *Walks on Ordinals and Their Characteristics*): for every `n ≥ 1`
and every set `I` of cardinality `ℵₙ₋₁` there is a colouring `f : Iⁿ → ℕ` that is not constant
on any product `A₀ × ⋯ × Aₙ₋₁` of infinite subsets of `I`.

**The argument** is C. Lambie-Hanson's (*Higher-dimensional Delta-systems*, Order 40 (2023)
173–197; arXiv:2006.01086 v2, Proposition 5.2 and Corollary 5.3, read directly in the arXiv
version; the published version was not read). Lambie-Hanson defines `Θₙ`, after Todorčević, as
the least `θ` such that every `f : θⁿ → ω` is constant on some product of `n` infinite subsets of
`θ`, so that `Θₙ ≥ ℵₙ` says exactly that `ℵₙ₋₁` carries a colouring as above. Todorčević's book
was not read directly: the wording of Question 9.3.4 is taken from the catalogue and from
Lambie-Hanson's paper, which states that Corollary 5.3 answers part of it.

By induction on `m`, every set of size at most `ℵₘ` carries such a colouring `D` of `(m +
1)`-tuples. For the step, well-order a set `I` of size at most `ℵₘ₊₁` so that every proper initial
segment has size at most `ℵₘ`, and fix for each `γ ∈ I` a map `e γ` into a fixed set of size `ℵₘ`,
injective below `γ`. Colour an `(m + 2)`-tuple `x` by the pair consisting of an index `i` at which
`x` is maximal and of the `D`-colour of the remaining coordinates mapped by `e (x i)`. If all tuples
of a box of infinite sets got the colour `(i₀, k)`, then every other factor would lie weakly below
every element of the `i₀`-th factor, hence strictly below some `γ` in it; the `D`-colouring of the
images of the other factors under `e γ` would then be constantly `k`, a contradiction.

The only departure from the published proof is in the colouring of tuples with repeated
coordinates: Lambie-Hanson gives them a separate colour, while here the maximal index is chosen
arbitrarily among the maximal coordinates, and the contradiction step picks `γ` above the least
of two elements of the `i₀`-th factor to get strict inequalities.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2133

/-- `Good d I`: some colouring of `d`-tuples from `I` by natural numbers is not constant on any
product of `d` infinite subsets of `I`. -/
def Good (d : ℕ) (I : Type) : Prop :=
  ∃ f : (Fin d → I) → ℕ, ∀ A : Fin d → Set I, (∀ i, (A i).Infinite) → ∀ c : ℕ,
    ∃ x : Fin d → I, (∀ i, x i ∈ A i) ∧ f x ≠ c

/-- `Good` passes to sets of smaller cardinality. -/
theorem Good.of_mk_le {d : ℕ} {I J : Type} (hJ : Good d J) (h : #I ≤ #J) : Good d I := by
  obtain ⟨g⟩ := (le_def I J).1 h
  obtain ⟨F, hF⟩ := hJ
  refine ⟨fun x => F (g ∘ x), fun A hA c => ?_⟩
  obtain ⟨y, hy, hyc⟩ := hF (fun i => g '' A i) (fun i => (hA i).image g.injective.injOn) c
  choose x hx hxy using hy
  refine ⟨x, hx, ?_⟩
  have : g ∘ x = y := funext hxy
  simpa only [this] using hyc

/-- The base case: `ℕ` itself colours `1`-tuples injectively. -/
theorem good_one_nat : Good 1 ℕ := by
  refine ⟨fun x => x 0, fun A hA c => ?_⟩
  obtain ⟨a, ha, hac⟩ := ((hA 0).sdiff (finite_singleton c)).nonempty
  exact ⟨fun _ => a, fun i => Subsingleton.elim 0 i ▸ ha, hac⟩

/-- The inductive step (Lambie-Hanson, Proposition 5.2). -/
theorem good_succ {m : ℕ} {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    (ih : ∀ J : Type, #J ≤ κ → Good (m + 1) J) (I : Type) (hI : #I ≤ Order.succ κ) :
    Good (m + 2) I := by
  obtain ⟨r, hr, htype⟩ := exists_ord_eq I
  let _ : LinearOrder I := IsWellOrder.linearOrder r
  have hseg : ∀ γ : I, #{y // y < γ} ≤ κ := by
    intro γ
    have h1 : #{y // r y γ} < #I := by
      rw [← Ordinal.card_typein, ← lt_ord, htype]; exact Ordinal.typein_lt_type r γ
    exact Order.lt_succ_iff.1 (h1.trans_le hI)
  let J := κ.ord.ToType
  have hJ : #J = κ := mk_ord_toType κ
  have : Nonempty J := mk_ne_zero_iff.1 (hJ ▸ (aleph0_pos.trans_le hκ).ne')
  obtain ⟨D, hD⟩ := ih J hJ.le
  have hemb : ∀ γ : I, Nonempty ({y // y < γ} ↪ J) := fun γ =>
    (le_def _ _).1 ((hseg γ).trans hJ.ge)
  let emb : ∀ γ : I, {y // y < γ} ↪ J := fun γ => Classical.choice (hemb γ)
  classical
  let e : I → I → J := fun γ y => if h : y < γ then emb γ ⟨y, h⟩ else Classical.arbitrary J
  have he : ∀ γ, InjOn (e γ) (Iio γ) := by
    intro γ a ha b hb hab
    simp only [e, show a < γ from ha, show b < γ from hb, ↓reduceDIte] at hab
    exact congrArg Subtype.val ((emb γ).injective hab)
  choose idx hidx using fun x : Fin (m + 2) → I => Finite.exists_max x
  refine ⟨fun x => Nat.pair (idx x) (D (e (x (idx x)) ∘ Fin.removeNth (idx x) x)),
    fun A hA c => ?_⟩
  by_cases hcase : ∃ x : Fin (m + 2) → I, (∀ i, x i ∈ A i) ∧ (idx x : ℕ) ≠ c.unpair.1
  · obtain ⟨x, hx, hne⟩ := hcase
    refine ⟨x, hx, fun h => hne ?_⟩
    rw [← h, Nat.unpair_pair]
  push Not at hcase
  choose a ha using fun i => (hA i).nonempty
  have hk : c.unpair.1 < m + 2 := hcase a ha ▸ (idx a).isLt
  set i0 : Fin (m + 2) := ⟨_, hk⟩ with hi0
  have hidx0 : ∀ x, (∀ i, x i ∈ A i) → idx x = i0 := fun x hx => Fin.ext (hcase x hx)
  -- every other factor lies weakly below every element of the `i0`-th factor
  have hle : ∀ j ≠ i0, ∀ y ∈ A j, ∀ b ∈ A i0, y ≤ b := by
    intro j hj y hy b hb
    let x := update (update a j y) i0 b
    have hx : ∀ i, x i ∈ A i := by
      intro i
      simp only [x, update_apply]
      split_ifs with h1 h2
      · exact h1 ▸ hb
      · exact h2 ▸ hy
      · exact ha i
    have := hidx x j
    rw [hidx0 x hx] at this
    simpa [x, update_apply, hj] using this
  obtain ⟨b1, hb1, b2, hb2, hb12⟩ := (hA i0).nontrivial
  set γ := max b1 b2 with hγ
  have hγA : γ ∈ A i0 := by rcases max_choice b1 b2 with h | h <;> rw [hγ, h] <;> assumption
  have hδA : min b1 b2 ∈ A i0 := by
    rcases min_choice b1 b2 with h | h <;> rw [h] <;> assumption
  have hδγ : min b1 b2 < γ := min_lt_max.2 hb12
  have hsmall : ∀ j : Fin (m + 1), A (i0.succAbove j) ⊆ Iio γ := fun j y hy =>
    (hle _ (Fin.succAbove_ne i0 j) y hy _ hδA).trans_lt hδγ
  obtain ⟨z, hz, hzc⟩ := hD (fun j => e γ '' A (i0.succAbove j))
    (fun j => (hA _).image ((he γ).mono (hsmall j))) c.unpair.2
  choose y' hy' hyz using hz
  let x : Fin (m + 2) → I := Fin.insertNth i0 γ y'
  have hx : ∀ i, x i ∈ A i := by
    intro i
    refine Fin.succAboveCases i0 ?_ (fun j => ?_) i
    · simpa [x] using hγA
    · simpa [x] using hy' j
  refine ⟨x, hx, fun h => hzc ?_⟩
  have hfx : Nat.pair (idx x) (D (e (x (idx x)) ∘ Fin.removeNth (idx x) x)) =
      Nat.pair i0 (D z) := by
    rw [hidx0 x hx]
    have h1 : x i0 = γ := Fin.insertNth_apply_same _ _ _
    have h2 : Fin.removeNth i0 x = y' := Fin.removeNth_insertNth _ _ _
    rw [h1, h2]
    congr 2
    exact funext hyz
  rw [show (fun x => Nat.pair (idx x) (D (e (x (idx x)) ∘ Fin.removeNth (idx x) x))) x =
    Nat.pair i0 (D z) from hfx] at h
  simpa using congrArg (fun n => (Nat.unpair n).2) h

/-- Every set of cardinality at most `ℵₘ` carries a colouring of `(m + 1)`-tuples with no
infinite monochromatic box. -/
theorem good_aleph (m : ℕ) : ∀ I : Type, #I ≤ ℵ_ (m : Ordinal) → Good (m + 1) I := by
  induction m with
  | zero =>
    intro I hI
    exact good_one_nat.of_mk_le (by simpa [aleph_zero] using hI)
  | succ m ih =>
    intro I hI
    refine good_succ (aleph0_le_aleph _) ih I ?_
    rwa [succ_aleph, ← Nat.cast_succ]

/-- **TBE-OP-2133** holds: `Θₙ ≥ ℵₙ` for every `n ≥ 2` (indeed for every `n ≥ 1`). -/
theorem proved :
    PorterWoodsMonkSetTheory.MultipartiteInfiniteMonochromaticThresholdThetaNGeAlephN := by
  intro n hn I hI
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [Nat.add_sub_cancel] at hI
  obtain ⟨f, hf⟩ := good_aleph m I hI.le
  exact ⟨f, fun A c hA => hf A hA c⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2133
