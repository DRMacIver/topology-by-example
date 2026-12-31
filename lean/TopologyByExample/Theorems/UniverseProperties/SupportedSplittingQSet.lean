/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RothbergerQSet
public import TopologyByExample.Theorems.UniverseProperties.FirstDifferences

/-!
# Supported splitting obstructs Q-sets below the bounding number

Give each member of an uncountable Q-set a splitting real whose index
avoids the support of its row, with different indices at different points.
Choose one infinite side of each real. Below the bounding number, a single
sequence of prefix tests reads the chosen sides up to finite error. A real
outside the countable supports of the tests would have to split a set
almost contained in one of its own sides.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.SplittingCompacta

open Cardinal Filter Set PiNat CardinalCharacteristics OrdinalCombinatorics PrefixTest

local notation "Ω" => OrdinalCombinatorics.OmegaOne

/-- The same two countable tables read the given family up to finite errors. -/
private theorem read_sides {J : Type} {e : J ↪ (ℕ → Bool)} (hq : IsQSubset (range e))
    (hb : #J < boundingNumber) (f : J → Set ℕ) :
    ∃ (γ : Ω) (L Y : Set (Ω × Ω)), L.Countable ∧ Y.Countable ∧
      ∀ j, ∀ᶠ n in atTop, n ∈ firstDiffs (row (e j)) L Y (num 0) γ γ ↔ n ∈ f j := by
  classical
  obtain ⟨g, hg, he⟩ := hq.exists_continuous_reading hb
    (fun j n ↦ if n ∈ f j then 1 else 0)
  have loc (j : J) (n : ℕ) :
      ∃ k, ∀ y ∈ cylinder (e j) k, g n y = g n (e j) := by
    have ho := (isOpen_discrete {g n (e j)}).preimage (hg n)
    obtain ⟨k, hk⟩ := exists_disjoint_cylinder ho.isClosed_compl
      (notMem_compl_iff.mpr (show e j ∈ g n ⁻¹' {g n (e j)} from rfl))
    exact ⟨k, fun _ hy ↦ disjoint_compl_left_iff_subset.mp hk hy⟩
  choose l hl using loc
  obtain ⟨D, hD, -, h₀⟩ := OpenCells.exists_monotone_bound hb l
  let d (n : ℕ) := D n + n
  have hd : StrictMono d :=
    fun _ _ h ↦ Nat.add_lt_add_of_le_of_lt (hD h.le) h
  obtain ⟨y, hy⟩ := TopologicalSpace.exists_dense_seq (ℕ → Bool)
  obtain ⟨γ, L, Y, hL, hY, hh⟩ := exists_test hd y (fun n i ↦ g n (y i) = 1)
  refine ⟨γ, L, Y, hL, hY, fun j ↦ ?_⟩
  filter_upwards [he j, h₀ j] with n hn hl'
  have eq (i : ℕ) (hi : y i ∈ cylinder (e j) (d n)) :
      g n (y i) = 1 ↔ n ∈ f j := by
    rw [hl j n _ (cylinder_anti _ (show l j n ≤ d n by unfold d; omega) hi), hn]
    simp
  rw [hh]
  constructor
  · rintro ⟨i, hgi, hi⟩
    exact (eq i (mem_cylinder_iff.mpr hi)).mp hgi
  intro h
  obtain ⟨i, hi⟩ := hy.exists_mem_open (isOpen_cylinder _ (e j) (d n))
    ⟨_, self_mem_cylinder _ _⟩
  exact ⟨i, (eq i hi).mpr h, mem_cylinder_iff.mp hi⟩

private theorem mk_omega_one : #Ω = ℵ₁ := by
  change #(Ordinal.omega _).ToType = _
  rw [mk_toType, Ordinal.card_omega, Nat.cast_zero, zero_add]

private theorem outside {I : Type} {A : Set I} (ha : A.Countable) {i : Ω → I}
    (hi : Function.Injective i) : ∃ j, i j ∉ A := by
  by_contra! h
  have hc : (univ : Set Ω).Countable := countable_of_injective_of_countable_image
    hi.injOn (ha.mono (by rintro _ ⟨j, -, rfl⟩; exact h j))
  obtain ⟨b, hb⟩ := exists_forall_lt hc
  exact (hb b (mem_univ _)).false

private theorem infinite_side (r : Set ℕ) :
    ∃ a : Set ℕ, a.Infinite ∧ (a ⊆ r ∨ Disjoint a r) := by
  rcases r.finite_or_infinite with hf | hi
  · exact ⟨univ \ r, infinite_univ.sdiff hf, .inr (disjoint_left.mpr fun _ h ↦ h.2)⟩
  exact ⟨r, hi, .inl Subset.rfl⟩

/-- Only uncountably many indices are needed for the obstruction. -/
theorem HasSupports.countable_of_isQSubset {I : Type} {r : I → Set ℕ}
    {N : Set I → Set (Ω × Ω) → Prop} (h : HasSupports r N)
    (hi : ℵ₁ ≤ #I) (hb : ℵ₁ < boundingNumber)
    {Q : Set (ℕ → Bool)} (hq : IsQSubset Q) : Q.Countable := by
  by_contra hno
  have hone : ℵ₁ ≤ #Q := le_of_not_gt fun h' ↦
    hno (le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp h'))
  obtain ⟨e₀⟩ : #Ω ≤ #Q := mk_omega_one.trans_le hone
  let e : Ω ↪ (ℕ → Bool) := e₀.trans (Function.Embedding.subtype _)
  have he : IsQSubset (range e) := hq.mono (by rintro _ ⟨j, rfl⟩; exact (e₀ j).property)
  obtain ⟨hN, hr, -⟩ := h
  choose A hA hAX using fun j : Ω ↦ hN _ (countable_row (e j))
  obtain ⟨p⟩ : #(Ω × Ω) ≤ #I := by
    rw [mk_prod, lift_id, mk_omega_one, mul_eq_self aleph0_lt_aleph_one.le]
    exact hi
  choose k hk using fun j ↦ outside (hA j) (i := fun k ↦ p (j, k))
    (fun _ _ h ↦ (Prod.mk.inj (p.injective h)).2)
  let i (j : Ω) := p (j, k j)
  have hii : Function.Injective i := fun _ _ h ↦ (Prod.mk.inj (p.injective h)).1
  choose f hinf hs using fun j ↦ infinite_side (r (i j))
  obtain ⟨γ, L, Y, hL, hY, hh⟩ := read_sides he (mk_omega_one.trans_lt hb) f
  obtain ⟨B, hB, hBL⟩ := hN L hL
  obtain ⟨C, hC, hCY⟩ := hN Y hY
  obtain ⟨j, hj⟩ := outside (hB.union hC) hii
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hh j)
  have hd : (firstDiffs (row (e j)) L Y (num 0) γ γ).Infinite := by
    refine ((hinf j).sdiff (finite_Iio m)).mono ?_
    rintro n ⟨hn, hnm⟩
    exact (hm n (not_lt.mp hnm)).mpr hn
  obtain ⟨h₁, h₂⟩ := hr _ _ _ _ _ _ (hAX j) hBL hCY (i j) (hk j)
    (fun h ↦ hj (.inl h)) (fun h ↦ hj (.inr h)) _ _ _ hd
  rcases hs j with h | h
  · exact h₂ ((finite_Iio m).subset fun n hn ↦
      lt_of_not_ge fun hmn ↦ hn.2 (h ((hm n hmn).mp hn.1)))
  exact h₁ ((finite_Iio m).subset fun n hn ↦
    lt_of_not_ge fun hmn ↦ disjoint_left.mp h ((hm n hmn).mp hn.1) hn.2)

/-- When the bounding number is large, supported splitting rules out uncountable Q-sets. -/
theorem SupportedSplitting.countable_of_isQSubset (h : SupportedSplitting)
    (hb : ℵ₁ < boundingNumber) {Q : Set (ℕ → Bool)} (hq : IsQSubset Q) : Q.Countable := by
  obtain ⟨I, r, N, ⟨f, hf⟩, hs⟩ := h
  exact hs.countable_of_isQSubset
    (aleph_one_le_continuum.trans (by simpa using mk_le_of_injective hf)) hb hq

end TopologyByExample.SplittingCompacta
