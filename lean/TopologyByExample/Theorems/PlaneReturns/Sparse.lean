/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Exclude
public import TopologyByExample.Theorems.FixedPointCrossing.Free
import TopologyByExample.Crosswalk.AssertDecl

/-!
# At most three visits to a compact planar set

The supporting open set need only contain the targets of actual
returns. Finitely many compact sets suffice to choose one patch
whose closure is contained in the allowed region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
open Crossing

variable {X : Type} [MetricSpace X] {D U : Set X} {f : X ≃ₜ X} {N : ℕ}

/-- Four distinct times in the time window cannot all be visits. -/
theorem Sparse.no_four (h : Sparse f D N) {x : X} {a b c d : ℕ}
    (h₁ : a < b) (h₂ : b < c) (h₃ : c < d) (h₄ : d ≤ N)
    (ha : (f ^ a) x ∈ D) (hb : (f ^ b) x ∈ D) (hc : (f ^ c) x ∈ D) :
    (f ^ d) x ∉ D := by
  have he (e : ℕ) (h : a ≤ e) : (f ^ (e - a)) ((f ^ a) x) = (f ^ e) x := by
    rw [← Homeomorph.mul_apply, ← pow_add, Nat.sub_add_cancel h]
  have hh := h.2 (b - a) (c - a) (d - a) (by omega) (by omega) (by omega) (by omega) _ ha
  unfold Miss at hh
  rw [he b (by omega), he c (by omega), he d (by omega)] at hh
  exact (hh.resolve_left (not_not.mpr hb)).resolve_left (not_not.mpr hc)

variable [CompactSpace X]

private theorem shrink (hd : IsCompact D) (ho : IsOpen U) (hh : ReturnsIn f D U N) :
    ∃ W, IsOpen W ∧ closure W ⊆ U ∧ ReturnsIn f D W N := by
  let K := ⋃ n ∈ Ioc 0 N, ((f ^ n) '' D ∩ D)
  have hc : IsCompact K := (finite_Ioc 0 N).isCompact_biUnion fun n _ ↦
    (hd.image (f ^ n).continuous).inter_right hd.isClosed
  have hs : K ⊆ U := by
    intro y hy
    obtain ⟨n, hn, ⟨x, hx, rfl⟩, hy'⟩ := mem_iUnion₂.mp hy
    exact hh n hn.1 hn.2 x hx hy'
  obtain ⟨W, hw, hW, hw', -⟩ := exists_open_between_and_isCompact_closure hc ho hs
  exact ⟨W, hw, hw', fun n hn hN x hx hy ↦
    hW (mem_iUnion₂.mpr ⟨n, ⟨hn, hN⟩, mem_image_of_mem _ hx, hy⟩)⟩

/-- By an arbitrarily small compactly supported correction arrange that
every orbit visits a compact planar set at most three times during a
given finite window. The support can be restricted to a neighbourhood
of the actual return targets of the original homeomorphism. -/
theorem sparse_returns (hd : IsCompact D) (hp : Planar D) (ho : IsOpen U)
    (hh : ReturnsIn f D U N) {ε : ℝ} (hε : 0 < ε) :
    ∃ J : Isotopy X, Supported J U ∧ (∀ t x, dist (J.map t x) x < ε) ∧
      Sparse (f.trans (J.map 1)) D N := by
  obtain ⟨W, hw, hw', h⟩ := shrink hd ho hh
  let F : Isotopy.supportedIn W := ⟨_, Isotopy.refl_mem_supportedIn _⟩
  obtain ⟨G, hg, hdg⟩ := Metric.mem_closure_iff.mp
    (exclude (f := f) (F := F) (N := N) hd hp hw h) ε hε
  rw [dist_comm] at hdg
  have hk : Supported G.val U :=
    ⟨closure W, isClosed_closure.isCompact, hw', fun t x hx ↦
      G.property t x (fun h ↦ hx (subset_closure h))⟩
  exact ⟨G.val, hk, ((Isotopy.dist_lt_iff (F := G.val) (G := F.val) hε).mp hdg).1, hg⟩

assert_standard_axioms sparse_returns
assert_standard_axioms Sparse.no_four

end TopologyByExample.FixedPointIndex.PlaneReturns
