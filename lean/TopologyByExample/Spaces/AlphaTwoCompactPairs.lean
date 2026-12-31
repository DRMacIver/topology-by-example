/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactTriangle
public import Mathlib.Topology.Bases
import Mathlib.Order.Filter.Cofinite

/-!
# Limits on triangles

The filter on a triangle discards finitely many pairs. A triangle converges
in this filter precisely when it converges by column. In a first countable
space a diagonal choice puts any null array in this form.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)


/-- The filter of all but finitely many pairs from the triangle. -/
def corners (M : Set ℕ) : Filter D := cofinite ⊓ 𝓟 (pairs M)

theorem corners_mono {M N : Set ℕ} (h : M ⊆ N) : corners M ≤ corners N :=
  inf_le_inf_left _ (principal_mono.mpr (pairs_mono h))

theorem snd_tends (M : Set ℕ) : Tendsto Prod.snd (corners M) atTop := by
  apply tendsto_atTop.mpr
  intro b
  apply mem_inf_principal.mpr
  filter_upwards [((finite_Iic b).prod (finite_Iic b)).compl_mem_cofinite] with p hp
  exact fun h ↦ le_of_not_gt fun hb ↦ hp ⟨(h.2.2.trans hb).le, hb.le⟩

theorem pair_mem {M : Set ℕ} {P : D → Prop} (h : ∀ᶠ p in corners M, P p) :
    ∃ k : ℕ, ∀ i ∈ M, ∀ j ∈ M, k < j → i < j → P (i, j) := by
  have hf := mem_cofinite.mp (mem_inf_principal.mp h)
  obtain ⟨k, hk⟩ := (hf.image Prod.snd).bddAbove
  refine ⟨k, fun i hi j hj hkj hij ↦ ?_⟩
  by_contra hn
  exact hkj.not_ge (hk ⟨(i, j), fun h ↦ hn (h ⟨hi, hj, hij⟩), rfl⟩)

theorem tendsto_corners {X : Type} [TopologicalSpace X] [FirstCountableTopology X]
    (a : D → X) (z : X) (h : ∀ i, Tendsto (fun j ↦ a (i, j)) atTop (𝓝 z)) :
    ∃ M : Set ℕ, M.Infinite ∧ Tendsto a (corners M) (𝓝 z) := by
  obtain ⟨U, hu⟩ := (𝓝 z).exists_antitone_basis
  have hstep (n k : ℕ) : ∃ j, k < j ∧ ∀ i ∈ Iic k, a (i, j) ∈ U n :=
    ((eventually_gt_atTop k).and ((eventually_all_finite (finite_Iic k)).mpr
      fun i _ ↦ (h i).eventually (hu.mem n))).exists
  choose next hn using hstep
  let f : ℕ → ℕ := Nat.rec 0 next
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ (hn n (f n)).1
  refine ⟨range f, infinite_range_of_injective hf.injective, fun V hv ↦ ?_⟩
  obtain ⟨n, hV⟩ := hu.mem_iff.mp hv
  apply mem_inf_principal.mpr
  have hh : ∀ᶠ p in corners (range f), f n < p.2 :=
    (snd_tends _).eventually (eventually_gt_atTop _)
  filter_upwards [mem_inf_principal.mp hh] with p hp
  rintro hpair
  have hlt : f n < p.2 := hp hpair
  obtain ⟨i, hi⟩ := hpair.1
  obtain ⟨j, hj⟩ := hpair.2.1
  have hij : i < j := hf.lt_iff_lt.mp (hi.trans_lt (hpair.2.2.trans_eq hj.symm))
  have hnj : n < j := hf.lt_iff_lt.mp (hlt.trans_eq hj.symm)
  cases j with
  | zero => exact (Nat.not_lt_zero _ hij).elim
  | succ j =>
    have he : p = (f i, f (j + 1)) := Prod.ext hi.symm hj.symm
    rw [he]
    exact hV (hu.antitone (Nat.le_of_lt_succ hnj)
      ((hn j (f j)).2 _ (hf.monotone (Nat.le_of_lt_succ hij))))

theorem Free.thin_on {P : Set K} (hp : Free P) {x : D → K} {S : Set ℕ}
    (hx : Tendsto x (corners S) (𝓝 0)) (hs : S.Infinite) :
    ∃ M ⊆ S, M.Infinite ∧ Free (P ∪ x '' pairs M) := by
  classical
  let y (p : D) := if p ∈ pairs S then x p else 0
  have hy : Tendsto y cofinite (𝓝 0) := by
    intro U hu
    have hm : x ⁻¹' U ∈ corners S := hx hu
    change y ⁻¹' U ∈ (cofinite : Filter D)
    filter_upwards [mem_inf_principal.mp hm] with p hp
    change y p ∈ U
    unfold y
    split
    next h => exact hp h
    exact mem_of_mem_nhds hu
  obtain ⟨M, hm, hi, hf⟩ := hp.thin hy hs
  refine ⟨M, hm, hi, hf.mono (union_subset_union_right _ ?_)⟩
  rintro _ ⟨p, h, rfl⟩
  exact ⟨p, h, ite_eq_left (pairs_mono hm h)⟩

end TopologyByExample.Alpha.CompactRamsey
