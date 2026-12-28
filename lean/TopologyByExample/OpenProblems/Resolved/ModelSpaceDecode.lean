/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceCoding
public import TopologyByExample.OpenProblems.Resolved.ModelSpaceTopology

/-!
# Sets of points from the sentence

If the universe satisfies the sentence which says that there are sets of points of an ordinal with
the properties `GoodIn`, then a well-ordered type has sets of points with the properties `IsGood`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

open Forcing Set

variable {K : Type} [LinearOrder K] {c : K → ZFSet.{0}} {κ H : ZFSet.{0}}

/-- The sets of points coded by `H`. -/
def points (c : K → ZFSet.{0}) (H : ZFSet.{0}) (α : K) (n : ℕ) : Set K :=
  {x | InH H (c α) (zfNat n) (c x)}

variable (hc : IsCode c κ)

include hc

theorem fiber_subsingleton {f : ZFSet.{0}} (hs : Single ZFSet.omega κ f) (j : ℕ) :
    {a | ZFSet.pair (zfNat j) (c a) ∈ f}.Subsingleton := by
  simp only [Single, forall_mem_omega, hc.all] at hs
  exact fun a ha b hb ↦ hc.inj (hs j a b ha hb)

theorem covH_iff {k : ℕ} {f : ZFSet.{0}} {α x : K} :
    CovH ∅ (zfNat k) (c α) H f (c x) ↔
      ∃ a ∈ {a | a < α ∧ ∃ j < k, ZFSet.pair (zfNat j) (c a) ∈ f}, x ∈ points c H a 0 := by
  simp only [CovH, exists_mem_zfNat, hc.exBelow, mem_ofPred_eq]
  exact ⟨fun ⟨j, hj, a, ha, h₁, h₂⟩ ↦ ⟨a, ⟨ha, j, hj, h₁⟩, h₂⟩,
    fun ⟨a, ⟨ha, j, hj, h₁⟩, h₂⟩ ↦ ⟨j, hj, a, ha, h₁, h₂⟩⟩

theorem covHOmega_iff {f : ZFSet.{0}} {α x : K} :
    CovH ∅ ZFSet.omega (c α) H f (c x) ↔
      ∃ a ∈ {a | a < α ∧ ∃ j, ZFSet.pair (zfNat j) (c a) ∈ f}, x ∈ points c H a 0 := by
  simp only [CovH, exists_mem_omega, hc.exBelow, mem_ofPred_eq]
  exact ⟨fun ⟨j, a, ha, h₁, h₂⟩ ↦ ⟨a, ⟨ha, j, h₁⟩, h₂⟩,
    fun ⟨a, ⟨ha, j, h₁⟩, h₂⟩ ↦ ⟨j, a, ha, h₁, h₂⟩⟩

theorem exists_not_countable (h : UncH Set.univ ZFSet.omega κ) : ∃ ι : K, ¬(Iio ι).Countable := by
  simp only [UncH, hc.ex, hc.exBelow, forall_mem_omega] at h
  obtain ⟨ι, h⟩ := h
  refine ⟨ι, fun hι ↦ ?_⟩
  obtain ⟨φ, hφ⟩ := countable_iff_exists_injOn.mp hι
  obtain ⟨f, hf⟩ := exists_range fun y : Iio ι ↦ ZFSet.pair (zfNat (φ y)) (c y)
  have hf' (j y) : ZFSet.pair (zfNat j) (c y) ∈ f ↔ y < ι ∧ φ y = j := by
    simp only [hf, ZFSet.pair_inj, zfNat_injective.eq_iff, hc.inj.eq_iff]
    exact ⟨fun ⟨z, h₁, h₂⟩ ↦ h₂ ▸ ⟨z.property, h₁⟩, fun ⟨h₁, h₂⟩ ↦ ⟨⟨y, h₁⟩, h₂, rfl⟩⟩
  obtain ⟨y, hy, hno⟩ := h f (mem_univ f) (by
    simp only [Single, forall_mem_omega, hc.all, hf']
    exact fun j a b ha hb ↦ congrArg c (hφ ha.1 hb.1 (ha.2.trans hb.2.symm)))
  exact hno (φ y) ((hf' _ _).mpr ⟨hy, rfl⟩)

theorem isGood (h : GoodIn Set.univ ∅ ZFSet.omega κ H) : IsGood (points c H) := by
  obtain ⟨⟨-, htop⟩, hunc, hlow, hfin, hbase, hreach⟩ := h
  have h₀ : (∅ : ZFSet.{0}) = zfNat 0 := rfl
  simp only [hc.all, hc.ex, hc.lt] at htop
  simp only [LowH, hc.all, forall_mem_omega, hc.inj.eq_iff, hc.lt] at hlow
  refine ⟨htop, exists_not_countable hc hunc, fun α n ↦ (hlow α n).1,
    fun α n x hx ↦ ((hlow α n).2 x hx).2, fun α x hx ↦ ((hlow α 0).2 x hx).1.elim le_of_eq le_of_lt,
    fun α β n hα ↦ ?_, fun α R ↦ ?_, fun ι g ↦ ?_⟩
  · simp only [FinH, hc.all, hc.allBelow, forall_mem_omega, exists_mem_omega] at hfin
    obtain ⟨k, f, -, hs, h⟩ := hfin β α hα n
    simp only [covH_iff hc] at h
    refine ⟨{a | a < α ∧ ∃ j < k, ZFSet.pair (zfNat j) (c a) ∈ f}, ?_, fun a ha ↦ ha.1, h⟩
    refine ((finite_lt_nat k).biUnion fun j _ ↦ (fiber_subsingleton hc hs j).finite).subset ?_
    rintro a ⟨-, j, hj, h⟩
    exact mem_biUnion hj h
  · simp only [BaseH, hc.all, hc.allBelow, exists_mem_omega] at hbase
    obtain ⟨S, hS⟩ := exists_range fun n : R ↦ zfNat n
    have hS' (n : ℕ) : zfNat n ∈ S ↔ n ∈ R := by
      simp only [hS, zfNat_injective.eq_iff, Subtype.exists, exists_prop, exists_eq_right]
    obtain ⟨f, -, hs, h⟩ := hbase α S (mem_univ S)
    simp only [covHOmega_iff hc, hS'] at h
    refine ⟨{a | a < α ∧ ∃ j, ZFSet.pair (zfNat j) (c a) ∈ f}, ?_, fun a ha ↦ ha.1, h⟩
    refine (countable_iUnion fun j ↦ (fiber_subsingleton hc hs j).finite.countable).mono ?_
    rintro a ⟨-, j, h⟩
    exact mem_iUnion.mpr ⟨j, h⟩
  · simp only [ReachH, hc.all, hc.ex, hc.allBelow, hc.exBelow, hc.lt] at hreach
    obtain ⟨f, hf⟩ := exists_range fun ζ ↦ ZFSet.pair (c ζ) (c (g ζ))
    have hf' (ζ α) : ZFSet.pair (c ζ) (c α) ∈ f ↔ g ζ = α := by
      simp only [hf, ZFSet.pair_inj, hc.inj.eq_iff, exists_eq_left]
    have h := hreach ι f (mem_univ f)
    simp only [hf', exists_eq_left', not_lt, exists_eq', implies_true, forall_const] at h
    obtain ⟨β, h⟩ := h
    refine ⟨β, fun ζ hζ ↦ ?_⟩
    obtain ⟨ξ, hξ, hle, h⟩ := h ζ hζ
    exact ⟨ξ, hle, hξ, h⟩

omit hc

/-- The statement about the universe gives a well-ordered type with sets of points. -/
theorem exists_isGood (h : HasGood Set.univ) : ∃ (K : Type) (_ : LinearOrder K)
    (_ : WellFoundedLT K) (_ : Nonempty K) (H : K → ℕ → Set K), IsGood H := by
  obtain ⟨_, -, rfl, _, -, rfl, κ, -, H, -, h⟩ := h
  obtain ⟨K, _, _, c, hc⟩ := exists_type h.1.1
  exact ⟨K, inferInstance, inferInstance, (isGood hc h).unc.nonempty, _, isGood hc h⟩

end TopologyByExample.OpenProblems.Resolved.GenericSpace
