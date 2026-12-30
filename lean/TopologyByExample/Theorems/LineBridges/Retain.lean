/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Remainder
public import TopologyByExample.Theorems.LineBridges.Constant

/-!
# Strong connectedness survives retention of one dense row

A single marked row together with its bridges is strongly connected,
as is every subspace containing it. The containing subspace need not
be open.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- Nondisjointness of neighbourhood filters reflects to dense subspaces. -/
theorem Adjacent.restrict {X : Type*} [TopologicalSpace X] {A : Set X}
    (ha : Dense A) {x y : A} (h : Adjacent (x : X) (y : X)) : Adjacent x y := by
  refine ⟨fun e ↦ h.1 (congrArg Subtype.val e), fun hd ↦ h.2 ?_⟩
  obtain ⟨U, hu, V, hv, huv⟩ := Filter.disjoint_iff.mp hd
  obtain ⟨S, hs, hs'⟩ := (mem_nhds_subtype _ _ _).mp hu
  obtain ⟨T, ht, ht'⟩ := (mem_nhds_subtype _ _ _).mp hv
  refine Filter.disjoint_iff.mpr
    ⟨_, interior_mem_nhds.mpr hs, _, interior_mem_nhds.mpr ht, disjoint_left.mpr ?_⟩
  intro z hz hz'
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp (ha z) _
    (isOpen_interior.inter isOpen_interior) ⟨hz, hz'⟩
  have hu' : (⟨w, hw'⟩ : A) ∈ U := hs' (show w ∈ S from interior_subset hw.1)
  exact disjoint_left.mp huv hu' (ht' (show w ∈ T from interior_subset hw.2))

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

/-- Retaining one dense row suffices even in a non-open subspace. -/
theorem contains_tail {i : I} {k : ℕ}
    (hd : DenseRange (fun n : ℕ ↦ D.mark (i, k + n))) {A : Set D.Space}
    (hp : ∀ n, D.point (i, k + n) ∈ A)
    (hb : ∀ n, D.joint (i, k + n) ∈ A) :
    Dense A ∧ StronglyConnectedSpace A := by
  let p (n : ℕ) : A := ⟨D.point (i, k + n), hp n⟩
  let b (n : ℕ) : A := ⟨D.joint (i, k + n), hb n⟩
  have h : DenseRange (fun n ↦ D.point (i, k + n)) :=
    D.dense.comp hd D.open_base.continuous
  have ha : Dense A := Dense.mono (range_subset_iff.mpr hp) h
  have ht : DenseRange p := by
    intro x
    rw [closure_subtype, ← range_comp]
    exact h x.val
  refine ⟨ha, ⟨fun f ↦ ?_⟩⟩
  have seq (n : ℕ) : f (p n) = f (p 0) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have hl : Adjacent (p n) (b n) := Adjacent.restrict ha (D.previous (i, k + n))
      have hr : Adjacent (p (n + 1)) (b n) := Adjacent.restrict ha (D.following (i, k + n))
      exact (hr.agree f.continuous).trans ((hl.symm.agree f.continuous).trans ih)
  have he : (f : A → ℝ) = fun _ ↦ f (p 0) :=
    ht.equalizer f.continuous continuous_const (funext seq)
  exact fun x y ↦ (congrFun he x).trans (congrFun he y).symm

end Rows

end TopologyByExample.LineBridges
