/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphOrdered
public import TopologyByExample.Spaces.MooreGraphIsolation
public import TopologyByExample.Theorems.SquareSequence.FanTightness

/-!
# The walk graph of a square sequence

Use the coherence bound for the walk lengths as the common endpoint
level. It grows across unbounded sets but satisfies a triangle inequality
strong enough to isolate every bounded set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Walks

open Set Cardinal DowkerAlephTwo SquareSequence

variable {C : Omega2 → Set Omega2} (hC : IsSquareSeq C)

/-- Every increasing pair carries the maximum discrepancy of the two
walk lengths below the first member of the pair. -/
def graph : Data Omega2 := ordered (d C hC)

private theorem triangle {x y z : Omega2} (hxy : x ≤ y) (hxz : x ≤ z) :
    d C hC x y ≤ d C hC x z + d C hC y z := by
  refine d_le_of_coh hC fun t htx hty ↦ ?_
  have ht := htx.trans hxz
  have a := coh_d hC x z t htx ht
  have b := coh_d hC y z t (htx.trans hxy) ht
  omega

/-- All edges incident at the bounded family pass the cutoff test. -/
theorem isolates {S : Set Omega2} (hs : #S ≤ ℵ₁) :
    ∃ f, (graph hC).Isolates S f := by
  obtain ⟨z, hz⟩ := exists_gt_of_mk_le_aleph1 hs
  refine ⟨fun x ↦ 2 * d C hC x z + 1, fun e he ↦ ?_⟩
  obtain ⟨hxy, hl, hr⟩ := ordered_edge (d C hC) e
  have hxz : e.left ≤ z := he.elim (fun h ↦ (hz _ h).le) fun h ↦
    hxy.le.trans (hz _ h).le
  have h := triangle hC hxy.le hxz
  change e.l < 2 * d C hC e.left z + 1 ∨ e.r < 2 * d C hC e.right z + 1
  omega

theorem pseudonormal : PseudonormalSpace (graph hC).Space :=
  Data.pseudonormal_of_isolates fun _ h ↦ isolates hC (h.trans aleph0_lt_aleph_one.le)

private theorem unbounded {S : Set Omega2} (hs : ℵ₁ < #S) : Unb S := by
  intro x
  by_contra! h
  obtain ⟨y, hy⟩ := exists_gt x
  exact hs.not_ge ((mk_le_mk_of_subset (show S ⊆ Iio y from
    fun z hz ↦ (h z hz).trans_lt hy)).trans (mk_Iio_le y))

/-- Two unbounded sets exhibit arbitrarily high crossings. -/
theorem crossings : (graph hC).Crossings ℵ₁ := by
  apply ordered_crossings
  intro S T hs ht n
  choose x hx hxl using unbounded hs
  choose y hy hyl using unbounded ht
  let Z (i : Omega2) : Set Omega2 := {x i, y i}
  have hz (i : Omega2) (_ : i ∈ S) : (Z i).Countable ∧ Z i ⊆ Ici i := by
    refine ⟨(countable_singleton _).insert _, ?_⟩
    rintro _ (rfl | h)
    · exact (hxl i).le
    rw [mem_singleton_iff.mp h]
    exact (hyl i).le
  obtain ⟨B, _, hb, hB⟩ := unbounded_family hC n S Z (unbounded hs) hz
  obtain ⟨i, hi, _⟩ := hb (Classical.arbitrary Omega2)
  obtain ⟨j, hj, hij⟩ := hb i
  obtain ⟨hu, hh⟩ := hB i hi j hj hij
  have hxi : x i ∈ Z i := mem_insert _ _
  have hyj : y j ∈ Z j := mem_insert_of_mem _ rfl
  have he := (hu _ hxi).trans (hyl j)
  exact ⟨x i, hx i, y j, hy j, he, (hh _ hxi _ hyj).le.trans (rho2_le_d hC he.le)⟩

end TopologyByExample.MooreGraphs.Walks
