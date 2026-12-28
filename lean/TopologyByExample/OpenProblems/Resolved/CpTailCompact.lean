/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTail
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Topology.Order.ProjIcc

/-!
# Compact interpolation on a countable subset

Given a dense countably compact family of interval-valued functions, form
continuous tests for each tail of an injective sequence and a cluster
function of those tests. The jump between consecutive tests picks out a
single term of the sequence. Requiring the cluster function to be small
makes the resulting open neighbourhoods locally finite. Bumps on these
neighbourhoods give a continuous interpolation operator on the Hilbert cube.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpTail

variable {X : Type} [TopologicalSpace X] [T35Space X]

private theorem neighbourhoods (D : Set (CpUnitInterval X)) (hd : Dense D)
    [CountablyCompactSpace D] (e : ℕ ↪ X) :
    ∃ U : ℕ → Set X, LocallyFinite U ∧ (∀ n, IsOpen (U n)) ∧
      (∀ n, e n ∈ U n) ∧ ∀ n m, n ≠ m → e m ∉ U n := by
  obtain ⟨u, v, hu, hv, h1, h0, he, hlim⟩ := CpConnected.tail D hd e e.injective
  let W (n : ℕ) := {z | 2 / 3 < u n z}
  let U (n : ℕ) := {z | v z < 1 / 3} ∩ {z | u (n+1) z < 1 / 3} ∩ ⋂ i ∈ Iic n, W i
  refine ⟨U, ?_, fun n ↦ ?_, fun n ↦ ?_, fun n m hnm h ↦ ?_⟩
  · intro z
    by_cases h : ∀ i, 2 / 3 ≤ u i z
    · have hz : z ∈ {x | 1 / 3 < v x} := lt_of_lt_of_le (by norm_num) (hlim z h)
      refine ⟨_, (isOpen_lt continuous_const hv).mem_nhds hz, finite_empty.subset ?_⟩
      rintro n ⟨w, hw, hw'⟩
      exact (not_lt_of_ge (le_of_lt (show v w < 1 / 3 from hw.1.1)) hw').elim
    push Not at h
    obtain ⟨i, hi⟩ := h
    have hz : z ∈ {x | u i x < 2 / 3} := hi
    refine ⟨_, (isOpen_lt (hu i) continuous_const).mem_nhds hz, (finite_Iio i).subset ?_⟩
    rintro n ⟨w, hw, hw'⟩
    change n < i
    apply lt_of_not_ge
    intro hin
    exact (not_lt_of_ge (show u i w ≤ 2 / 3 from le_of_lt hw'))
      (mem_iInter₂.mp hw.2 i (mem_Iic.mpr hin))
  · exact ((isOpen_lt hv continuous_const).inter (isOpen_lt (hu (n+1)) continuous_const)).inter
      ((finite_Iic n).isOpen_biInter fun i _ ↦ isOpen_lt continuous_const (hu i))
  · refine ⟨⟨?_, ?_⟩, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    · change v (e n) < 1 / 3
      rw [he]
      norm_num
    · change u (n+1) (e n) < 1 / 3
      rw [h0 _ _ (Nat.lt_succ_self n)]
      norm_num
    · change 2 / 3 < u i (e n)
      rw [h1 _ _ hi]
      norm_num
  · rcases lt_or_gt_of_ne hnm with hlt | hgt
    · have ht : u (n+1) (e m) < 1 / 3 := h.1.2
      rw [h1 _ _ hlt] at ht
      norm_num at ht
    · have ht : 2 / 3 < u n (e m) := mem_iInter₂.mp h.2 n (mem_Iic.mpr le_rfl)
      rw [h0 _ _ hgt] at ht
      norm_num at ht

/-- All assignments on a countably infinite subset lift to one compact family
of continuous functions. -/
public theorem compact_lift (h : ∃ D : Set (CpUnitInterval X), Dense D ∧ CountablyCompactSpace D)
    (e : ℕ ↪ X) : ∃ K : Set (CpUnitInterval X), IsCompact K ∧
      ∀ z : ℕ → unitInterval, ∃ g ∈ K, ∀ i, g.val (e i) = z i := by
  obtain ⟨D, hd, hc⟩ := h
  obtain ⟨U, hf, ho, hm, he⟩ := neighbourhoods D hd e
  choose b hb hz hone using fun n ↦
    CompletelyRegularSpace.completely_regular_isOpen (e n) (U n) (ho n) (hm n)
  let A := (ℕ → unitInterval) × X
  let term (n : ℕ) (p : A) := (p.1 n).val * (1 - (b n p.2).val)
  have ht (n : ℕ) : Continuous (term n) :=
    (continuous_subtypeVal.comp ((continuous_apply n).comp continuous_fst)).mul
      (continuous_const.sub (continuous_subtypeVal.comp ((hb n).comp continuous_snd)))
  have hs : LocallyFinite fun n ↦ Function.support (term n) := by
    refine (hf.preimage_continuous (continuous_snd (X := ℕ → unitInterval))).subset ?_
    intro n p hp
    by_contra hn
    have h1 : b n p.2 = 1 := hone n hn
    exact hp (by simp [term, h1])
  let L (p : A) := projIcc (0 : ℝ) 1 zero_le_one (∑ᶠ n, term n p)
  have hl : Continuous L := continuous_projIcc.comp (continuous_finsum ht hs)
  let G (z : ℕ → unitInterval) : CpUnitInterval X :=
    ⟨fun x ↦ L (z, x), hl.comp (continuous_const.prodMk continuous_id)⟩
  have hi : IsInducing (Subtype.val : CpUnitInterval X → X → unitInterval) := ⟨rfl⟩
  have hg : Continuous G := hi.continuous_iff.mpr
    (continuous_pi fun x ↦ hl.comp (continuous_id.prodMk continuous_const))
  refine ⟨range G, isCompact_range hg, fun z ↦ ⟨G z, mem_range_self _, fun i ↦ ?_⟩⟩
  change projIcc (0 : ℝ) 1 zero_le_one (∑ᶠ n, term n (z, e i)) = _
  rw [finsum_eq_single _ i]
  · simp [term, hz]
  · intro n hni
    have h1 : b n (e i) = 1 := hone n (he n i hni)
    simp [term, h1]

end TopologyByExample.OpenProblems.Resolved.CpTail
