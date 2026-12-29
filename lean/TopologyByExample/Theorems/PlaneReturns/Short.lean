/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Sparse
public import TopologyByExample.Theorems.PlaneReturns.Order
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ordering short returns

The return relation with travel time between one and m is compact.
If there are no four visits in a time interval of length 3m, it
has no three successive arrows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns

variable {X : Type} [MetricSpace X] {D L H : Set X} {f : X ≃ₜ X} {N m : ℕ}

/-- The graph of all positive returns in the specified window. -/
def arrows (f : X ≃ₜ X) (D : Set X) (m : ℕ) : Set (X × X) :=
  ⋃ n ∈ Ioc 0 m, (fun x ↦ (x, (f ^ n) x)) '' (D ∩ (f ^ n) ⁻¹' D)

theorem compact_arrows (hd : IsCompact D) : IsCompact (arrows f D m) :=
  (finite_Ioc 0 m).isCompact_biUnion fun n _ ↦
    (hd.inter_right (hd.isClosed.preimage (f ^ n).continuous)).image
      (continuous_id.prodMk (f ^ n).continuous)

theorem mem_arrows {x y : X} :
    (x, y) ∈ arrows f D m ↔ x ∈ D ∧ y ∈ D ∧ ∃ n ∈ Ioc 0 m, (f ^ n) x = y := by
  constructor
  · intro h
    obtain ⟨n, hn, z, ⟨hz, hz'⟩, heq⟩ := mem_iUnion₂.mp h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj heq
    exact ⟨hz, hz', n, hn, rfl⟩
  rintro ⟨hx, hy, n, hn, rfl⟩
  exact mem_iUnion₂.mpr ⟨n, hn, x, ⟨hx, hy⟩, rfl⟩

theorem Sparse.no_three (h : Sparse f D N) (hm : 3 * m ≤ N) (x y z w : X)
    (hxy : (x, y) ∈ arrows f D m) (hyz : (y, z) ∈ arrows f D m) :
    (z, w) ∉ arrows f D m := by
  intro hzw
  obtain ⟨hx, hy, i, ⟨hi, hi'⟩, rfl⟩ := mem_arrows.mp hxy
  obtain ⟨_, hz, j, ⟨hj, hj'⟩, rfl⟩ := mem_arrows.mp hyz
  obtain ⟨_, hw, k, ⟨hk, hk'⟩, rfl⟩ := mem_arrows.mp hzw
  have h' : (f ^ (j + i)) x = (f ^ j) ((f ^ i) x) := by
    rw [pow_add, Homeomorph.mul_apply]
  rw [← h'] at hz hw
  rw [← Homeomorph.mul_apply, ← pow_add] at hw
  exact h.no_four hi (by omega : i < j + i) (by omega : j + i < k + (j + i))
    (by omega) (by simpa using hx) hy hz hw

/-- A continuous order for short returns, with prescribed extreme
values on compacta missing all return targets or sources respectively. -/
theorem Sparse.order (h : Sparse f D N) (hd : IsCompact D) (hm : 3 * m ≤ N)
    (hl : IsCompact L) (hh : IsCompact H) (hd' : Disjoint L H)
    (hL : ∀ n ∈ Ioc 0 m, ∀ x ∈ D, (f ^ n) x ∈ D → (f ^ n) x ∉ L)
    (hH : ∀ n ∈ Ioc 0 m, ∀ x ∈ D, (f ^ n) x ∈ D → x ∉ H) :
    ∃ r : C(X, ℝ), (∀ x, r x ∈ Icc (0 : ℝ) 2) ∧ (∀ x ∈ L, r x = 0) ∧
      (∀ x ∈ H, r x = 2) ∧
      ∀ n ∈ Ioc 0 m, ∀ x ∈ D, (f ^ n) x ∈ D → r x + 1 ≤ r ((f ^ n) x) := by
  have hl' (x y) (h : (x, y) ∈ arrows f D m) : y ∉ L := by
    obtain ⟨hx, hy, n, hn, rfl⟩ := mem_arrows.mp h
    exact hL n hn x hx hy
  have hh' (x y) (h : (x, y) ∈ arrows f D m) : x ∉ H := by
    obtain ⟨hx, hy, n, hn, rfl⟩ := mem_arrows.mp h
    exact hH n hn x hx hy
  obtain ⟨r, hr, hr₀, hr₁, hlt⟩ := order_of_no_three (compact_arrows hd)
    (h.no_three hm) hl hh hd' hl' hh'
  exact ⟨r, hr, hr₀, hr₁, fun n hn x hx hy ↦ hlt x _
    (mem_arrows.mpr ⟨hx, hy, n, hn, rfl⟩)⟩

assert_standard_axioms Sparse.order

end TopologyByExample.FixedPointIndex.PlaneReturns
