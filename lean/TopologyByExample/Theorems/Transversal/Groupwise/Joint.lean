/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Ideals
public import TopologyByExample.Theorems.Transversal.Product.Joint
public import TopologyByExample.Theorems.Transversal.Product.AllRows
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Tests

/-!
# Joint convergence below the groupwise density number

Obtain an infinite set of row indices common to the proper cofinite
ideals. The bound 𝔟 then gives a joint witness on that set. In both
full dichotomies one can ignore the coordinates with cofinite capture
on every row when applying the bound 𝔤.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {I : Type} {X : Type*} [TopologicalSpace X] {x : X}
  {T : I → TopologicalSpace X} {s : ℕ → Set X}

/-- One row set common to fewer than 𝔤 groupwise dense families. -/
private theorem common_infinite {J : Type} (G : J → Set (Set ℕ))
    (hj : #J < groupwiseDensityNumber) (hg : ∀ i, GroupwiseDense (G i)) :
    ∃ K : Set ℕ, K.Infinite ∧ ∀ i, K ∈ G i := by
  rcases isEmpty_or_nonempty J with he | he
  · exact ⟨univ, infinite_univ, fun i ↦ isEmptyElim i⟩
  obtain ⟨j⟩ := he
  obtain ⟨K, hk⟩ := nonempty_sInter_of_lt_groupwiseDensityNumber
    (forall_mem_range.mpr hg) (mk_range_le.trans_lt hj)
  have hm (i) : K ∈ G i := hk _ (mem_range_self i)
  exact ⟨K, (hg j).1 _ (hm j), hm⟩

/-- For one matrix, count only the topologies whose cofinite-capture
ideal is proper towards 𝔤. All the topologies count towards 𝔟. -/
theorem JointConvergence.capture_of_groupwise (h : JointConvergence x T)
    (hb : #I < boundingNumber) (hs : Rows x s)
    (hg : #{i | @rowIdeal X (T i) .cofinite x s ≠ univ} < groupwiseDensityNumber)
    (hd : ∀ i, GroupwiseDense {K | K.Infinite ∧ K ∈ @rowIdeal X (T i) .cofinite x s}) :
    ∃ A, Converges x A ∧ Captures s A .half := by
  let J := {i | @rowIdeal X (T i) .cofinite x s ≠ univ}
  obtain ⟨K, hi, hm⟩ := common_infinite
    (fun i : J ↦ {K | K.Infinite ∧ K ∈ @rowIdeal X (T i) .cofinite x s}) hg fun i ↦ hd i
  have hk : K ∈ rowIdeal .cofinite x s := by
    rw [h.cofinite hb (fun n ↦ (hs n).1)]
    refine mem_iInter.mpr fun i ↦ ?_
    by_cases he : @rowIdeal X (T i) .cofinite x s = univ
    · exact he.symm ▸ mem_univ K
    exact (hm ⟨i, he⟩).2
  obtain ⟨A, ha, he⟩ := hk
  exact ⟨A, ha, hi.mono fun n hn ↦ he n hn⟩

private theorem count_proper (h : JointConvergence x T)
    (hg : #{i | ¬@AllRowsAt X (T i) x} < groupwiseDensityNumber)
    (hs : Rows x s) (ht : HasFull x s) :
    #{i | @rowIdeal X (T i) .cofinite x s ≠ univ} < groupwiseDensityNumber := by
  refine lt_of_le_of_lt (mk_le_mk_of_subset ?_) hg
  intro i hi hall
  obtain ⟨A, ha, hc⟩ := hall s (h.rows hs i) (h.hasFull ht i)
  exact hi (eq_univ_of_forall fun _ ↦ ⟨A, ha, fun n _ ↦ hc n⟩)

/-- The full dichotomy on disjoint rows survives joint convergence
below 𝔟 when fewer than 𝔤 topologies fail capture on every row. -/
theorem JointConvergence.fullAt_of_groupwise (h : JointConvergence x T)
    (hb : #I < boundingNumber)
    (hg : #{i | ¬@AllRowsAt X (T i) x} < groupwiseDensityNumber)
    (hf : ∀ i, @FullAt X (T i) x) : FullAt x := by
  intro s hs hd ht
  refine h.capture_of_groupwise hb hs (count_proper h hg hs ht) fun i ↦ ?_
  exact @FullAt.groupwiseDense X (T i) x s (hf i) (h.rows hs i) hd (h.hasFull ht i)

/-- The corresponding joint convergence theorem allowing arbitrary
overlaps, including repeated rows. -/
theorem JointConvergence.unrestrictedFullAt_of_groupwise (h : JointConvergence x T)
    (hb : #I < boundingNumber)
    (hg : #{i | ¬@AllRowsAt X (T i) x} < groupwiseDensityNumber)
    (hf : ∀ i, @UnrestrictedFullAt X (T i) x) : UnrestrictedFullAt x := by
  intro s hs ht
  refine h.capture_of_groupwise hb hs (count_proper h hg hs ht) fun i ↦ ?_
  exact @UnrestrictedFullAt.groupwiseDense X (T i) x s (hf i) (h.rows hs i) (h.hasFull ht i)

/-- Joint convergence preserves α₁.₅ below 𝔟 provided that fewer
than 𝔤 of the individual topologies fail α₁. -/
theorem JointConvergence.half_of_groupwise (h : JointConvergence x T)
    (hb : #I < boundingNumber)
    (hg : #{i | ¬@Selects X (T i) .one x} < groupwiseDensityNumber)
    (hh : ∀ i, @Selects X (T i) .half x) : Selects .half x := by
  apply selects_iff_disjoint.mpr
  intro s hs hd
  refine h.capture_of_groupwise hb hs (lt_of_le_of_lt (mk_le_mk_of_subset ?_) hg) ?_
  · exact fun i hi ho ↦ hi ((@one_iff_full X (T i) x).mp ho s (h.rows hs i) hd)
  intro i
  have hr := h.rows hs i
  let := T i
  exact (rowIdeal.groupwiseDense_iff hr).mpr (half_iff_nonmeagre.mp (hh i) s hr hd)

end TopologyByExample.Alpha
