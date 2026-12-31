/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Widths.Supply
public import TopologyByExample.OpenProblems.Resolved.WideGroups.Criterion

/-!
# Counting equations by order

For an independent family of cyclic generators of order m in the sequence
quotient, multiplying each representative by a proper divisor d of m gives
distinct sequences in (dG)[m/d]. None is constant along the ultrafilter.
Consequently this subgroup is infinite and its countable power bounds
the number of generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Widths

open WideGroups

variable {G : Type} [AddCommGroup G] {p : Ultrafilter ℕ} {S : Set (Reduced p G)}

local notation "π" => cls (G := G)

theorem stratum (hD : Direct S) (j : S) {d k : ℕ}
    (he : d * k = addOrderOf j.val) (hd : d < addOrderOf j.val) :
    Infinite (Piece G d k) ∧
      #{x : S | addOrderOf x.val = addOrderOf j.val} ≤ #(ℕ → Piece G d k) := by
  let D := {x : S | addOrderOf x.val = addOrderOf j.val}
  choose s hs hk using fun x : S ↦ representative x.val
  let f (x : D) (n : ℕ) : Piece G d k :=
    piece (s x.val n) (by rw [he, ← show addOrderOf x.val.val = _ from x.property, hk])
  have hd' : 0 < d := Nat.pos_of_ne_zero (by intro hh; rw [hh, zero_mul] at he; omega)
  have hne (x : D) : d • x.val.val ≠ 0 := by
    intro h
    have hle := Nat.le_of_dvd hd' (addOrderOf_dvd_iff_nsmul_eq_zero.mpr h)
    rw [show addOrderOf x.val.val = _ from x.property] at hle
    exact hd.not_ge hle
  constructor
  · refine ⟨fun hf ↦ ?_⟩
    let i : D := ⟨j, rfl⟩
    have hc : ∀ᶠ n in (p : Filter ℕ), ∃ z : Piece G d k, f i n = z :=
      .of_forall fun _ ↦ ⟨_, rfl⟩
    obtain ⟨z, hz⟩ := Ultrafilter.eventually_exists_iff.mp hc
    have h : π p (d • s i.val) = 0 := class_zero.mpr
      ⟨z.val.val, hz.mono fun n hn ↦ congrArg (fun z : Piece G d k ↦ z.val.val) hn⟩
    rw [map_nsmul, hs] at h
    exact hne i h
  refine mk_le_of_injective (f := f) ?_
  intro x y heq
  have he' : d • s x.val = d • s y.val :=
    funext fun n ↦ congrArg (fun z : Piece G d k ↦ z.val.val) (congrFun heq n)
  have hl := congrArg (π p) he'
  rw [map_nsmul, hs, map_nsmul, hs] at hl
  by_contra hxy
  have hz : (d : ℤ) • x.val.val = 0 := by
    apply hD.independent _ x.val.property
    rw [natCast_zsmul, hl, ← natCast_zsmul]
    refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨y.val.property, ?_⟩)
    intro hh
    exact hxy (Subtype.ext (Subtype.ext (mem_singleton_iff.mp hh).symm))
  rw [natCast_zsmul] at hz
  exact hne x hz

variable [TopologicalSpace G] [IsTopologicalAddGroup G] [T2Space G] [PseudocompactSpace G]

theorem supply (hg : Cardinals.GCH.{0}) {N : ℕ} (hn : 0 < N)
    (hb : ∀ x : G, N • x = 0) (hD : Direct S) (j : S) :
    MixedGroups.Supply G (width (fun i : S ↦ addOrderOf i.val) j) (addOrderOf j.val) := by
  have hn' : 0 < addOrderOf j.val := by
    obtain ⟨s, hs, -⟩ := representative j.val
    have he : N • j.val = 0 := by
      rw [← hs, ← map_nsmul, show N • s = 0 from funext fun n ↦ hb (s n), map_zero]
    exact Nat.pos_of_dvd_of_pos (addOrderOf_dvd_iff_nsmul_eq_zero.mpr he) hn
  have ho : addOrderOf j.val ≠ 1 := by
    intro h
    have hz := addOrderOf_nsmul_eq_zero j.val
    rw [h, one_smul] at hz
    exact hD.nz (hz ▸ j.property)
  refine supply_of_pieces hn' ho fun d k he hd ↦ ?_
  obtain ⟨hi, hle⟩ := stratum hD j he hd
  have hκ := piece_power hg hn hb d k hi
  rw [mk_arrow, lift_id, lift_id, mk_nat] at hle
  apply max_le _ (hle.trans hκ)
  rw [← two_power_aleph0]
  exact (power_le_power_right ((show 2 ≤ ℵ₀ by simp).trans (aleph0_le_mk _))).trans hκ

end TopologyByExample.OpenProblems.Resolved.Widths
