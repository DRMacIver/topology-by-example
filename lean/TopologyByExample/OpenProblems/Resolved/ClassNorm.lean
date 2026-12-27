/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Separation.Regular

/-!
# Norms that describe regular paratopological group topologies

A norm in the sense of this file on an abelian group `A` assigns to every element a continuous
function on the one-point compactification of the natural numbers with values in the unit interval.
At a finite place the values at `x` and `-x` differ by a bounded factor. At the place `⊤` this is
not required, and the sets `{x | ν x ⊤ < r}` are a base of neighbourhoods of `0` for a topology with
continuous addition. The other places show that this topology is regular.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClassNorm

variable {A A' : Type*} [AddCommGroup A] [AddCommGroup A']

/-- Norms with values in the continuous functions on the one-point compactification of `ℕ`. -/
structure IsNorm (ν : A → C(ℕ∞, ℝ)) : Prop where
  nonneg : ∀ x t, 0 ≤ ν x t
  le_one : ∀ x t, ν x t ≤ 1
  zero : ν 0 = 0
  add : ∀ x y t, ν (x + y) t ≤ ν x t + ν y t
  neg : ∀ x, ∀ k : ℕ, ν (-x) k ≤ 2 ^ k * ν x k
  le_top : ∀ x t, ν x t ≤ ν x ⊤

/-- The symmetric length. -/
noncomputable def len (ν : A → C(ℕ∞, ℝ)) (x : A) : ℝ := max (ν x ⊤) (ν (-x) ⊤)

namespace IsNorm

variable {ν : A → C(ℕ∞, ℝ)} (hν : IsNorm ν)

include hν

theorem comp (h : A' →+ A) : IsNorm (ν ∘ h) where
  nonneg _ _ := hν.nonneg _ _
  le_one _ _ := hν.le_one _ _
  zero := by rw [Function.comp_apply, map_zero, hν.zero]
  add x y t := by
    simp only [Function.comp_apply, map_add]
    exact hν.add _ _ t
  neg x k := by
    simp only [Function.comp_apply, map_neg]
    exact hν.neg _ k
  le_top _ _ := hν.le_top _ _

theorem apply_zero (t : ℕ∞) : ν 0 t = 0 := by rw [hν.zero]; rfl

theorem len_nonneg (x : A) : 0 ≤ len ν x := (hν.nonneg x ⊤).trans (le_max_left _ _)

theorem len_zero : len ν 0 = 0 := by simp [len, hν.apply_zero]

omit hν in
theorem len_neg (x : A) : len ν (-x) = len ν x := by rw [len, len, neg_neg, max_comm]

theorem len_add (x y : A) : len ν (x + y) ≤ len ν x + len ν y := by
  refine max_le ((hν.add x y ⊤).trans (add_le_add (le_max_left _ _) (le_max_left _ _))) ?_
  rw [neg_add]
  exact (hν.add _ _ ⊤).trans (add_le_add (le_max_right _ _) (le_max_right _ _))

theorem le_len (x : A) (t : ℕ∞) : ν x t ≤ len ν x := (hν.le_top x t).trans (le_max_left _ _)

theorem abs_sub_le (x y : A) (t : ℕ∞) : |ν x t - ν y t| ≤ len ν (x - y) := by
  have h1 := hν.add (x - y) y t
  have h2 := hν.add (-(x - y)) x t
  rw [sub_add_cancel] at h1
  rw [show -(x - y) + x = y by abel] at h2
  have h3 := hν.le_len (x - y) t
  have h4 := hν.le_len (-(x - y)) t
  rw [len_neg] at h4
  rw [abs_le]
  constructor <;> linarith

theorem norm_sub_le (x y : A) : ‖ν x - ν y‖ ≤ len ν (x - y) :=
  (ContinuousMap.norm_le _ (hν.len_nonneg _)).2 fun t ↦ hν.abs_sub_le x y t

omit hν in
theorem exists_nat_lt {f : C(ℕ∞, ℝ)} {r : ℝ} (h : r < f ⊤) : ∃ k : ℕ, r < f k := by
  have h1 : Tendsto (fun k : ℕ ↦ f k) atTop (𝓝 (f ⊤)) :=
    (f.continuous.tendsto ⊤).comp ENat.tendsto_natCast_nhds_top
  exact (h1.eventually_const_lt h).exists

theorem eq_zero_of_top {x : A} (h : ν x ⊤ = 0) : len ν x = 0 := by
  refine le_antisymm (max_le h.le ?_) (hν.len_nonneg x)
  by_contra! hc
  obtain ⟨k, hk⟩ := exists_nat_lt hc
  have h1 := hν.neg x k
  have h2 := hν.le_top x k
  have h3 : ν x k = 0 := le_antisymm (h ▸ h2) (hν.nonneg _ _)
  rw [h3, mul_zero] at h1
  exact hk.not_ge h1

/-- The topology with the base `{y | ν (y - x) ⊤ < r}` is regular. -/
theorem exists_topology (h0 : ∀ x, len ν x = 0 → x = 0) {E : Set A} (hE : E.Countable)
    (hd : ∀ x, ∀ r > 0, ∃ q ∈ E, len ν (x - q) < r) :
    ∃ τ : TopologicalSpace A, @ContinuousAdd A τ _ ∧ @RegularSpace A τ ∧ @T1Space A τ ∧
      @SecondCountableTopology A τ ∧
      ∀ x, (@nhds A τ x).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ {y | ν (y - x) ⊤ < r} := by
  have htri (x y z : A) : ν (z - x) ⊤ ≤ ν (z - y) ⊤ + ν (y - x) ⊤ := by
    simpa using hν.add (z - y) (y - x) ⊤
  let τ : TopologicalSpace A :=
    { IsOpen := fun U ↦ ∀ x ∈ U, ∃ r > 0, ∀ y, ν (y - x) ⊤ < r → y ∈ U
      isOpen_univ := fun _ _ ↦ ⟨1, one_pos, fun _ _ ↦ mem_univ _⟩
      isOpen_inter := fun U U' h h' x hx ↦ by
        obtain ⟨r, hr, h1⟩ := h x hx.1
        obtain ⟨r', hr', h2⟩ := h' x hx.2
        exact ⟨min r r', lt_min hr hr', fun y hy ↦
          ⟨h1 y (hy.trans_le (min_le_left _ _)), h2 y (hy.trans_le (min_le_right _ _))⟩⟩
      isOpen_sUnion := fun 𝒰 h x ⟨U, hU, hx⟩ ↦ by
        obtain ⟨r, hr, h1⟩ := h U hU x hx
        exact ⟨r, hr, fun y hy ↦ ⟨U, hU, h1 y hy⟩⟩ }
  have hball (x : A) (r : ℝ) : IsOpen {y | ν (y - x) ⊤ < r} := fun y hy ↦
    ⟨r - ν (y - x) ⊤, sub_pos.2 hy, fun z hz ↦ by
      have := htri x y z
      simp only [mem_ofPred_eq] at hz ⊢
      linarith⟩
  have hself (x : A) : ν (x - x) ⊤ = 0 := by rw [sub_self, hν.apply_zero]
  have hbasis (x : A) : (𝓝 x).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ {y | ν (y - x) ⊤ < r} := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨r, hr, h⟩ ↦ ?_⟩⟩
    · obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.1 hU
      obtain ⟨r, hr, h⟩ := hV x hx
      exact ⟨r, hr, fun y hy ↦ hVU (h y hy)⟩
    · refine mem_of_superset ((hball x r).mem_nhds ?_) h
      rw [mem_ofPred_eq, hself]
      exact hr
  have hclosed (x : A) (r : ℝ) : IsClosed {y | ν (y - x) ⊤ ≤ r} := by
    refine ⟨fun y hy ↦ ?_⟩
    rw [mem_compl_iff, mem_ofPred_eq, not_le] at hy
    obtain ⟨k, hk⟩ := exists_nat_lt hy
    have h2 : (0 : ℝ) < 2 ^ k := by positivity
    refine ⟨(ν (y - x) k - r) / 2 ^ k, div_pos (sub_pos.2 hk) h2, fun z hz ↦ ?_⟩
    rw [mem_compl_iff, mem_ofPred_eq, not_le]
    have h3 := hν.add (-(z - y)) (z - x) k
    rw [show -(z - y) + (z - x) = y - x by abel] at h3
    have h4 := hν.neg (z - y) k
    have h5 := hν.le_top (z - x) k
    have h6 : 2 ^ k * ν (z - y) k < ν (y - x) k - r := by
      rw [lt_div_iff₀ h2] at hz
      calc 2 ^ k * ν (z - y) k ≤ 2 ^ k * ν (z - y) ⊤ :=
            mul_le_mul_of_nonneg_left (hν.le_top _ _) h2.le
        _ = ν (z - y) ⊤ * 2 ^ k := mul_comm _ _
        _ < _ := hz
    linarith
  refine ⟨τ, ⟨?_⟩, ?_, ?_, ?_, hbasis⟩
  · refine continuous_iff_continuousAt.2 fun ⟨x, y⟩ ↦ ?_
    refine (((hbasis x).prod_nhds (hbasis y)).tendsto_iff (hbasis (x + y))).2 fun r hr ↦
      ⟨(r / 2, r / 2), ⟨half_pos hr, half_pos hr⟩, ?_⟩
    rintro ⟨u, v⟩ ⟨hu, hv⟩
    have := hν.add (u - x) (v - y) ⊤
    rw [show u - x + (v - y) = u + v - (x + y) by abel] at this
    simp only [mem_ofPred_eq] at hu hv ⊢
    linarith
  · refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x U hU ↦ ?_
    obtain ⟨r, hr, h⟩ := (hbasis x).mem_iff.1 hU
    refine ⟨{y | ν (y - x) ⊤ ≤ r / 2}, (hbasis x).mem_iff.2 ⟨r / 2, half_pos hr, fun y hy ↦ ?_⟩,
      hclosed x _, fun y hy ↦ h ?_⟩
    · rw [mem_ofPred_eq] at hy ⊢
      exact hy.le
    · rw [mem_ofPred_eq] at hy ⊢
      exact hy.trans_lt (half_lt_self hr)
  · refine t1Space_iff_exists_open.2 fun x y hxy ↦ ⟨_, hball x (ν (y - x) ⊤), ?_, fun h ↦
      lt_irrefl _ (mem_ofPred_eq ▸ h)⟩
    rw [mem_ofPred_eq, hself]
    refine (hν.nonneg _ _).lt_of_ne' fun h ↦ hxy ?_
    exact (sub_eq_zero.1 (h0 _ (hν.eq_zero_of_top h))).symm
  · have hbase : IsTopologicalBasis
        ((fun p : A × ℕ ↦ {y | ν (y - p.1) ⊤ < 1 / (p.2 + 1 : ℝ)}) '' E ×ˢ univ) := by
      refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
      · rintro _ ⟨p, -, rfl⟩
        exact hball _ _
      · obtain ⟨r, hr, h⟩ := (hbasis x).mem_iff.1 (hU.mem_nhds hx)
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hr)
        obtain ⟨q, hq, hxq⟩ := hd x (1 / (n + 1 : ℝ)) Nat.one_div_pos_of_nat
        refine ⟨_, ⟨(q, n), ⟨hq, mem_univ _⟩, rfl⟩, (le_max_left _ _).trans_lt hxq, fun y hy ↦ h ?_⟩
        have h1 := htri x q y
        have h2 : ν (q - x) ⊤ < 1 / (n + 1 : ℝ) := by
          refine lt_of_le_of_lt ?_ hxq
          rw [← neg_sub]
          exact le_max_right _ _
        simp only [mem_ofPred_eq] at hy ⊢
        linarith
    exact hbase.secondCountableTopology ((hE.prod countable_univ).image _)

end IsNorm

end TopologyByExample.OpenProblems.Resolved.ClassNorm
