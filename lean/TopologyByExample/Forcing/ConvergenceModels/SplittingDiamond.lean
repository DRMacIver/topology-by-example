/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.TinyBundle001
import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# A parametrised diamond for splitting

To every binary sequence `x` of countable length `δ` let a set `F δ x` of natural numbers be
assigned such that each statement `n ∈ F δ x` depends continuously on `x` in one direction: the set
of the `x` with `n ∈ F δ x` is open. The principle `SplittingDiamond` gives for each such `F` a
partition of `ℕ` into countably many pieces for each `δ`, such that for every binary sequence `f` of
length `ω₁` the pieces at `δ` all meet `F δ (f ↾ δ)` in an infinite set, if this set is infinite at
all, for stationarily many `δ`.

This follows from the parametrised diamond principle of Moore, Hrušák and Džamonja
(*Parametrized ◇ principles*, Trans. Amer. Math. Soc. 356 (2004), 2281–2306) for the invariant
`𝔰^ω`, in which `F δ` may be any Borel map into the infinite sets.

We show that the principle may be stated with finite sets instead of open sets, and that it implies
`𝔰 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample

open CardinalCharacteristics

/-- The pieces of the partition given by `c` all meet `A` in an infinite set. -/
@[expose] def SplitsAll (c : ℕ → ℕ) (A : Set ℕ) : Prop :=
  ∀ l, {n ∈ A | c n = l}.Infinite

/-- **The splitting diamond.** For each assignment of open sets of binary sequences of length `δ` to
the countable ordinals `δ` and the natural numbers, there are partitions of `ℕ` such that for each
binary sequence `f` of length `ω₁` the partition at `δ` splits the set of the numbers whose open set
contains `f ↾ δ`, if this set is infinite, for stationarily many `δ`. -/
@[expose] def SplittingDiamond : Prop :=
  ∀ F : ∀ δ : OmegaOne, (Iio δ → Bool) → Set ℕ, (∀ δ n, IsOpen {x | n ∈ F δ x}) →
    ∃ g : OmegaOne → ℕ → ℕ, ∀ f : OmegaOne → Bool, IsStationary {δ : OmegaOne |
      (F δ fun ξ ↦ f ξ).Infinite → SplitsAll (g δ) (F δ fun ξ ↦ f ξ)}

namespace OmegaOne

private theorem omega_eq : Ordinal.omega 1 = (ℵ_ 1 : Cardinal.{0}).ord :=
  (Cardinal.ord_aleph 1).symm

theorem cof_ne_aleph0 : Order.cof OmegaOne ≠ ℵ₀ := by
  have h : Order.cof OmegaOne = ℵ_ 1 := by
    change Order.cof (Ordinal.omega 1).ToType = _
    rw [omega_eq, Ordinal.cof_toType, isRegular_aleph_one.cof_ord]
  rw [h]
  exact aleph0_lt_aleph_one.ne'

theorem isRegularCardinalOrder : IsRegularCardinalOrder OmegaOne := by
  refine ⟨?_⟩
  change Ordinal.type (α := (Ordinal.omega 1).ToType) (· < ·) ≤
    (Order.cof (Ordinal.omega 1).ToType).ord
  rw [omega_eq, Ordinal.type_toType, Ordinal.cof_toType, isRegular_aleph_one.cof_ord]

/-- If a countable set belongs to each countable ordinal, then a club of ordinals is closed under
this operation. -/
theorem isClub_closed {S : OmegaOne → Set OmegaOne} (hS : ∀ β, (S β).Countable) :
    ∃ E, IsClub E ∧ ∀ δ ∈ E, ∀ β < δ, ∀ ξ ∈ S β, ξ < δ := by
  have := isRegularCardinalOrder
  choose b hb using fun β ↦ bddAbove_of_countable (hS β)
  exact ⟨_, IsClub.diag cof_ne_aleph0 fun β ↦ isClub_Ioi (b β),
    fun δ hδ β hβ ξ hξ ↦ (hb β hξ).trans_lt (hδ β hβ)⟩

end OmegaOne

/-! ### Finite sets -/

/-- The splitting diamond for families of finite sets: a number belongs to the set given by `A` at
`δ` if one of the finite sets assigned to it is contained in `A ∩ δ`. -/
@[expose] def SplittingDiamondFin : Prop :=
  ∀ C : OmegaOne → ℕ → Set (Finset OmegaOne), ∃ g : OmegaOne → ℕ → ℕ, ∀ A : Set OmegaOne,
    IsStationary {δ : OmegaOne | {n | ∃ s ∈ C δ n, ↑s ⊆ A ∩ Iio δ}.Infinite →
      SplitsAll (g δ) {n | ∃ s ∈ C δ n, ↑s ⊆ A ∩ Iio δ}}

private theorem exists_double : ∃ d : OmegaOne × Bool → OmegaOne, Function.Injective d := by
  have h : #(OmegaOne × Bool) = #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, OmegaOne, mk_toType, Ordinal.card_omega, mk_bool]
    exact Cardinal.mul_eq_left (aleph0_le_aleph 1)
      ((ofNat_lt_aleph0 (n := 2)).le.trans (aleph0_le_aleph 1)) two_ne_zero
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨e, e.injective⟩

/-- The two forms of the principle are equivalent. -/
theorem splittingDiamond_iff_fin : SplittingDiamond ↔ SplittingDiamondFin := by
  classical
  constructor
  · intro h C
    let F (δ : OmegaOne) (x : Iio δ → Bool) : Set ℕ :=
      {n | ∃ s ∈ C δ n, ∀ ξ ∈ s, ∃ h : ξ < δ, x ⟨ξ, h⟩ = true}
    have hF (δ n) : IsOpen {x | n ∈ F δ x} := by
      have he : {x | n ∈ F δ x} =
          ⋃ s ∈ C δ n, ⋂ ξ ∈ s, {x | ∃ h : ξ < δ, x ⟨ξ, h⟩ = true} := by
        ext x
        simp [F]
      rw [he]
      refine isOpen_biUnion fun s _ ↦ s.finite_toSet.isOpen_biInter fun ξ _ ↦ ?_
      by_cases h : ξ < δ
      · simp only [h, exists_true_left]
        exact IsOpen.preimage (continuous_apply (A := fun _ : Iio δ ↦ Bool) ⟨ξ, h⟩)
          (isOpen_discrete ({true} : Set Bool))
      · simp [h]
    obtain ⟨g, hg⟩ := h F hF
    refine ⟨g, fun A ↦ ?_⟩
    have he (δ : OmegaOne) : F δ (fun ξ ↦ decide ((ξ : OmegaOne) ∈ A)) =
        {n | ∃ s ∈ C δ n, ↑s ⊆ A ∩ Iio δ} := by
      ext n
      refine exists_congr fun s ↦ and_congr_right fun _ ↦ forall₂_congr fun ξ _ ↦ ?_
      simp [and_comm]
    simpa only [he] using hg fun ξ ↦ decide (ξ ∈ A)
  · intro h F hF
    obtain ⟨d, hd⟩ := exists_double
    obtain ⟨g, hg⟩ := h fun δ n ↦ {s | ∀ x : Iio δ → Bool,
      (∀ (ξ : Iio δ) (b : Bool), d (ξ, b) ∈ s → x ξ = b) → n ∈ F δ x}
    refine ⟨g, fun f ↦ ?_⟩
    obtain ⟨E, hE, hEd⟩ := OmegaOne.isClub_closed (S := fun β ↦ range fun b ↦ d (β, b))
      fun β ↦ countable_range _
    intro E' hE'
    obtain ⟨δ, hδ, hδE', hδE⟩ := hg (range fun ξ ↦ d (ξ, f ξ))
      (hE'.inter OmegaOne.cof_ne_aleph0 hE)
    refine ⟨δ, ?_, hδE'⟩
    have he : {n | ∃ s ∈ {s : Finset OmegaOne | ∀ x : Iio δ → Bool,
        (∀ (ξ : Iio δ) (b : Bool), d (ξ, b) ∈ s → x ξ = b) → n ∈ F δ x},
          ↑s ⊆ (range fun ξ ↦ d (ξ, f ξ)) ∩ Iio δ} = F δ fun ξ ↦ f ξ := by
      ext n
      constructor
      · rintro ⟨s, hs, hsA⟩
        refine hs _ fun ξ b hb ↦ ?_
        obtain ⟨ξ', h⟩ := (hsA hb).1
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj (hd h)
        rfl
      · intro hn
        obtain ⟨t, u, hu, hut⟩ := isOpen_pi_iff.mp (hF δ n) _ hn
        refine ⟨t.image fun ξ : Iio δ ↦ d (ξ, f ξ), fun x hx ↦ hut fun ξ hξ ↦ ?_, fun z hz ↦ ?_⟩
        · rw [hx ξ (f ξ) (Finset.mem_image_of_mem (fun ξ : Iio δ ↦ d (ξ, f ξ)) hξ)]
          exact (hu ξ hξ).2
        · obtain ⟨ξ, -, rfl⟩ := Finset.mem_image.mp hz
          exact ⟨⟨ξ, rfl⟩, hEd δ hδE ξ ξ.property _ ⟨f ξ, rfl⟩⟩
    rw [mem_ofPred_eq] at hδ ⊢
    rwa [he] at hδ

/-! ### The splitting number -/

/-- **The splitting diamond implies `𝔰 = ℵ₁`.** -/
theorem SplittingDiamond.splittingNumber_eq (h : SplittingDiamond) :
    splittingNumber = ℵ_ 1 := by
  classical
  refine le_antisymm ?_ aleph_one_le_splittingNumber
  have : Infinite OmegaOne := inferInstance
  let o : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  obtain ⟨g, hg⟩ := splittingDiamond_iff_fin.mp h fun _ n ↦ {{o n}}
  suffices hs : IsSplitting (range fun δ ↦ {n | g δ n = 0}) by
    refine hs.splittingNumber_le.trans (mk_range_le.trans ?_)
    rw [OmegaOne, mk_toType, Ordinal.card_omega]
  intro A hA
  obtain ⟨b, -, hb⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ o
  obtain ⟨δ, hδ, hbδ⟩ := hg (o '' A) (isClub_Ioi b)
  have he : {n | ∃ s ∈ ({{o n}} : Set (Finset OmegaOne)), ↑s ⊆ o '' A ∩ Iio δ} = A := by
    ext n
    simp [o.injective.eq_iff, (hb n).trans hbδ]
  rw [mem_ofPred_eq, he] at hδ
  refine ⟨_, ⟨δ, rfl⟩, hδ hA 0, (hδ hA 1).mono ?_⟩
  exact fun n ⟨hn, h₁⟩ ↦ ⟨hn, fun h₀ ↦ zero_ne_one (h₀.symm.trans h₁)⟩

end TopologyByExample
