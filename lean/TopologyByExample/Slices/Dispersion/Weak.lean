/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.StarBlock
public import TopologyByExample.Slices.Dispersion.Prism
import TopologyByExample.Theorems.FixedMore

/-!
# Fixed points on the product of the countable weak star with an interval

The image of the central interval meets only finitely many punctured spokes.
Retain these spokes and collapse the rest. A fixed point of the resulting map
is genuine since the collapse changes no image of the central interval.

The finite substar is a retract of a cube. At a largest coordinate we subtract
the sum of the other coordinates and take the positive part. Any tie yields
the centre, so the maps on the finitely many closed regions agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Topology Function
open Set hiding center
open scoped unitInterval

namespace TopologyByExample.PilotWeak

open CWStar

/-- The weak star thickened by a unit interval. -/
abbrev Space := CountableStar × I

/-- The marked point at the bottom of the central interval. -/
@[expose] def root : Space := (center, 0)

private abbrev Cube (s : Finset ℕ) := Option ↥s → I

variable {s : Finset ℕ}

private def encode (s : Finset ℕ) (x : Space) : Cube s
  | none => x.2
  | some i => retract i.val x.1

private theorem continuous_encode (s : Finset ℕ) : Continuous (encode s) := by
  apply continuous_pi
  rintro (_ | i)
  · exact continuous_snd
  · exact (continuous_retract i.val).comp continuous_fst

private def radius (i : s) (x : Cube s) : I :=
  ⟨max 0 ((x (some i)).val - ∑ j ∈ Finset.univ.erase i, (x (some j)).val),
    le_max_left _ _, max_le zero_le_one ((sub_le_self _ (Finset.sum_nonneg
      fun j _ ↦ (x (some j)).property.1)).trans (x (some i)).property.2)⟩

private theorem continuous_radius (i : s) : Continuous (radius i) :=
  (continuous_const.max ((continuous_subtypeVal.comp (continuous_apply (some i))).sub
    (continuous_finsetSum _ fun j _ ↦ continuous_subtypeVal.comp
      (continuous_apply (some j))))).subtype_mk _

private theorem radius_zero {x : Cube s} {i j : s} (hne : j ≠ i)
    (h : x (some i) ≤ x (some j)) : radius i x = 0 := by
  apply Subtype.ext
  exact max_eq_left (sub_nonpos.mpr (le_trans (show (x (some i)).val ≤ (x (some j)).val from h)
    (Finset.single_le_sum (f := fun k ↦ (x (some k)).val)
      (fun k _ ↦ (x (some k)).property.1) (Finset.mem_erase.mpr ⟨hne, Finset.mem_univ _⟩))))

private theorem radius_single {x : Cube s} (i : s) (h : ∀ j, j ≠ i → x (some j) = 0) :
    radius i x = x (some i) := by
  apply Subtype.ext
  simp only [radius]
  rw [Finset.sum_eq_zero (fun j hj ↦ by rw [h j (Finset.mem_erase.mp hj).1]; rfl),
    sub_zero, max_eq_right (x (some i)).property.1]

private def region (i : s) : Set (Cube s) := {x | ∀ j : s, x (some j) ≤ x (some i)}

private theorem closed_region (i : s) : IsClosed (region i) := by
  simp only [region, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_le (continuous_apply _) (continuous_apply _)

variable [Nonempty ↥s]

private theorem covers (x : Cube s) : ∃ i : s, x ∈ region i := by
  obtain ⟨i, _, hi⟩ := Finset.univ.exists_max_image (fun i ↦ x (some i)) Finset.univ_nonempty
  exact ⟨i, fun j ↦ hi j (Finset.mem_univ _)⟩

private def decode (x : Cube s) : CountableStar :=
  let i := (covers x).choose
  spoke i.val (radius i x)

private theorem decode_region {x : Cube s} {i : s} (h : x ∈ region i) :
    decode x = spoke i.val (radius i x) := by
  let j := (covers x).choose
  change spoke j.val (radius j x) = _
  rcases eq_or_ne j i with he | hn
  · rw [he]
  rw [radius_zero hn.symm (h j), radius_zero hn ((covers x).choose_spec i),
    spoke_zero, spoke_zero]

private theorem continuous_decode : Continuous (decode (s := s)) := by
  refine continuous_iff_isClosed.mpr fun A hA ↦ ?_
  have he : decode ⁻¹' A = ⋃ i : s, region i ∩ (spoke i.val ∘ radius i) ⁻¹' A := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, hi⟩ := covers x
      exact mem_iUnion.mpr ⟨i, hi, by
        simpa only [mem_preimage, comp_apply, decode_region hi] using hx⟩
    intro hx
    obtain ⟨i, hi, hj⟩ := mem_iUnion.mp hx
    rw [mem_preimage, decode_region hi]
    exact hj
  rw [he]
  exact isClosed_iUnion_of_finite fun i ↦ (closed_region i).inter
    (hA.preimage ((continuous_spoke i.val).comp (continuous_radius i)))

private theorem decode_single {x : Cube s} (i : s) (h : ∀ j, j ≠ i → x (some j) = 0) :
    decode x = spoke i.val (x (some i)) := by
  have hi : x ∈ region i := by
    intro j
    rcases eq_or_ne j i with rfl | hn
    · exact le_rfl
    rw [h j hn]
    exact (x (some i)).property.1
  rw [decode_region hi, radius_single i h]

private theorem decode_center (t : I) : decode (encode s (center, t)) = center := by
  obtain ⟨i⟩ := ‹Nonempty ↥s›
  rw [decode_single i (fun _ _ ↦ rfl)]
  exact spoke_zero _

private theorem decode_spoke (i : s) (u t : I) :
    decode (encode s (spoke i.val u, t)) = spoke i.val u := by
  rw [decode_single i (fun _ hn ↦ retract_spoke_ne (fun h ↦ hn (Subtype.ext h.symm)) _)]
  exact congrArg (spoke i.val) (retract_spoke_self i.val u)

private theorem decode_omitted {j : ℕ} (hj : j ∉ s) (u t : I) :
    decode (encode s (spoke j u, t)) = center := by
  have hz (i : s) : encode s (spoke j u, t) (some i) = 0 :=
    retract_spoke_ne (fun he : j = i.val ↦ hj (he.symm ▸ i.property)) _
  obtain ⟨i⟩ := ‹Nonempty ↥s›
  rw [decode_single i (fun k _ ↦ hz k), hz, spoke_zero]

/-- The finite-dimensional cube fixed point theorem suffices for the whole product. -/
theorem fixedPointProperty : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  let g (t : I) := (f (center, t)).1
  have hg : Continuous g := (hf.comp (continuous_const.prodMk continuous_id)).fst
  have hfin := isCompact_finite_spokes (isCompact_range hg)
  let S := insert 0 hfin.toFinset
  have : Nonempty ↥S := ⟨⟨0, Finset.mem_insert_self _ _⟩⟩
  let p (x : Cube S) : Space := (decode x, x none)
  have hp : Continuous p := continuous_decode.prodMk (continuous_apply none)
  obtain ⟨x, hx⟩ := (fixedPoint_cube (Option ↥S)).out (encode S ∘ f ∘ p)
    ((continuous_encode _).comp (hf.comp hp))
  have he : (p x).1 = decode (encode S (f (p x))) := congrArg decode hx.symm
  refine ⟨p x, Prod.ext ?_ (congrFun hx none)⟩
  generalize hy : f (p x) = y at *
  rcases y with ⟨(_ | ⟨j, r⟩), t⟩
  · exact (he.trans (decode_center t)).symm
  let u : I := ⟨r.val, r.property.1.le, r.property.2⟩
  have hu : spoke j u = pt j r := spoke_of_pos j r.property.1
  rw [← hu] at he ⊢
  by_cases hj : j ∈ S
  · exact (he.trans (decode_spoke ⟨j, hj⟩ u t)).symm
  have hc : (p x).1 = center := he.trans (decode_omitted hj u t)
  apply (hj (Finset.mem_insert_of_mem (hfin.mem_toFinset.mpr ⟨r, (p x).2, ?_⟩))).elim
  change (f (center, (p x).2)).1 = _
  rw [← hc, Prod.mk.eta, hy]

end TopologyByExample.PilotWeak
