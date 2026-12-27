/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerCuts
public import TopologyByExample.Theorems.CantorCubeSequences

/-!
# Two extractions below the splitting number

First settle the base digits. Each limiting base determines at
most one further cut. Settle those cuts by a second extraction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal CardinalCharacteristics PiNat OpenProblems.Solutions.TbeOp0149

namespace SplitSet

variable (A : SplitSet) (I : Type)

open Classical in
/-- At a prescribed base, read a split side when available. -/
noncomputable def atBase (x : Cantor) (p : A.Point) : Bool :=
  if h : x ∈ A.Y then coord p ⟨x, h⟩ else false

theorem converge {u : ℕ → A.Point} {x : Cantor} {t : Bool}
    (hb : ∀ k, ∀ᶠ n in atTop, base (u n) k = x k)
    (ht : ∀ᶠ n in atTop, A.atBase x (u n) = t) :
    Tendsto u atTop (𝓝 (OpenProblems.Solutions.TbeOp0149.mk (Y := A.Y) x t)) := by
  refine (nhds_basis_N _).tendsto_right_iff.mpr fun k _ ↦ ?_
  have h : ∀ᶠ n in atTop, ∀ j ∈ Finset.range k, base (u n) j = x j :=
    (eventually_all_finset _).mpr fun j _ ↦ hb j
  filter_upwards [h, ht] with n hn he
  refine ⟨mem_cylinder_iff.mpr (fun j hj ↦ hn j (Finset.mem_range.mpr hj)), fun h ↦ ?_⟩
  refine Eq.trans ?_ (coord_mk_of_eq (x := x) (t := t) rfl).symm
  change x ∈ A.Y at h
  change coord (u n) ⟨x, h⟩ = t
  simpa only [atBase, dite_eq_left h] using he

theorem seq_compact (h : #I < splittingNumber) : SeqCompactSpace (I → A.Point) := by
  refine ⟨fun u _ ↦ ?_⟩
  have hl : #(I × ℕ) < splittingNumber := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact Cardinal.mul_lt_of_lt aleph0_lt_splittingNumber.le h aleph0_lt_splittingNumber
  obtain ⟨x, -, φ, hφ, hx⟩ := ((seqCompactSpace_cantorCube_iff _).mpr hl).isSeqCompact_univ
    (x := fun n p ↦ base (u n p.1) p.2) fun _ ↦ mem_univ _
  let y (i : I) : Cantor := fun k ↦ x (i, k)
  obtain ⟨t, -, ψ, hψ, ht⟩ := ((seqCompactSpace_cantorCube_iff _).mpr h).isSeqCompact_univ
    (x := fun n i ↦ A.atBase (y i) (u (φ n) i)) fun _ ↦ mem_univ _
  refine ⟨fun i ↦ OpenProblems.Solutions.TbeOp0149.mk (Y := A.Y) (y i) (t i),
    mem_univ _, φ ∘ ψ, hφ.comp hψ,
    tendsto_pi_nhds.mpr fun i ↦ A.converge ?_ ?_⟩
  · exact fun k ↦ (tendsto_pi_nhds.mp (hx.comp hψ.tendsto_atTop) (i, k)).eventually
      (isOpen_discrete {x (i, k)} |>.mem_nhds rfl)
  exact (tendsto_pi_nhds.mp ht i).eventually ((isOpen_discrete {t i}).mem_nhds rfl)

theorem seq_iff : SeqCompactSpace (I → A.Point) ↔ #I < splittingNumber := by
  refine ⟨fun h ↦ (seqCompactSpace_cantorCube_iff I).mp ?_, A.seq_compact I⟩
  obtain ⟨y, hy⟩ := A.nonempty
  let v : A.Y := ⟨y, hy⟩
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨p, -, φ, hφ, hp⟩ := h.isSeqCompact_univ
    (x := fun n i ↦ twin v (u n i)) fun _ ↦ mem_univ _
  refine ⟨fun i ↦ coord (p i) v, mem_univ _, φ, hφ, tendsto_pi_nhds.mpr fun i ↦ ?_⟩
  exact ((continuous_coord v).continuousAt.tendsto.comp
    (tendsto_pi_nhds.mp hp i)).congr' (Eventually.of_forall fun _ ↦ twin_self _ _)

end SplitSet

end TopologyByExample.SplitPower
