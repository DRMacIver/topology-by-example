/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.Split
import Mathlib.Topology.Sequences

/-!
# From splitting convergent binary sequences to open splitting on the line

Two disjoint countable dense sets of cuts suffice. Away from its cuts the
corresponding binary map is continuous, so taking interiors of preimages
does not change membership there. Pass to a convergent subsequence in the
Cantor space before choosing an open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Filter Function Set Topology

namespace TopologyByExample.OpenProblems.CondensedTopology.OpenSplit

open Sapirovskii

variable {ι : Type} [LinearOrder ι]

private def cuts (r : ℕ → ℚ) (d x : ℝ) (n : ℕ) : Bool :=
  decide ((r n : ℝ) + d < x)

private theorem cuts_inj {r : ℕ → ℚ} (hr : Surjective r) (d : ℝ) :
    Injective (cuts r d) := by
  have le {x y : ℝ} (h : cuts r d x = cuts r d y) : x ≤ y := by
    by_contra! hlt
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (sub_lt_sub_right hlt d)
    obtain ⟨k, rfl⟩ := hr q
    have hi := congrFun h k
    simp only [cuts, decide_eq_decide] at hi
    exact ((sub_lt_iff_lt_add.mp hq).not_gt (hi.mp (lt_sub_iff_add_lt.mp hq')))
  exact fun _ _ h ↦ le_antisymm (le h) (le h.symm)

private theorem cuts_cont {r : ℕ → ℚ} {d x : ℝ}
    (hx : x ∉ range fun n ↦ (r n : ℝ) + d) : ContinuousAt (cuts r d) x := by
  refine continuousAt_pi.mpr fun n ↦ ?_
  have h : (r n : ℝ) + d ≠ x := fun he ↦ hx ⟨n, he⟩
  refine (tendsto_const_nhds (x := cuts r d x n)).congr' ?_
  rcases lt_or_gt_of_ne h with hlt | hgt
  · filter_upwards [Ioi_mem_nhds hlt] with y hy
    simp [cuts, hlt, show (r n : ℝ) + d < y from hy]
  · filter_upwards [Iio_mem_nhds hgt] with y hy
    simp [cuts, hgt.not_gt, (show y < (r n : ℝ) + d from hy).not_gt]

private theorem two_maps :
    ∃ e : Bool → ℝ → ℕ → Bool, (∀ b, Injective (e b)) ∧
      ∀ A : Set ℝ, A.Infinite → ∃ b, {x ∈ A | ContinuousAt (e b) x}.Infinite := by
  obtain ⟨r, hr⟩ := exists_surjective_nat ℚ
  obtain ⟨d, hd⟩ : ∃ d : ℝ, d ∉ range (fun p : ℚ × ℚ ↦ (p.1 : ℝ) - p.2) := by
    by_contra! h
    exact not_countable_univ ((countable_range _).mono fun x _ ↦ h x)
  let D (b : Bool) := if b then d else (0 : ℝ)
  refine ⟨fun b ↦ cuts r (D b), fun b ↦ cuts_inj hr _, fun A hA ↦ ?_⟩
  let B := range fun n ↦ (r n : ℝ) + D false
  by_cases h : (A \ B).Infinite
  · refine ⟨false, h.mono ?_⟩
    rintro x ⟨hx, hx'⟩
    exact ⟨hx, cuts_cont hx'⟩
  refine ⟨true, (hA.inter_of_finite_sdiff (not_infinite.mp h)).mono ?_⟩
  rintro x ⟨hx, n, rfl⟩
  refine ⟨hx, cuts_cont ?_⟩
  rintro ⟨m, he⟩
  simp [D] at he
  exact hd ⟨(r n, r m), sub_eq_of_eq_add' he.symm⟩

/-- Splitting just the injective convergent sequences in the Cantor space. -/
def CantorSplit (ι : Type) : Prop :=
  ∃ U : ι → ℕ → Set (ℕ → Bool), (∀ i n, IsOpen (U i n)) ∧
    ∀ (f : ℕ → ℕ → Bool) (x : ℕ → Bool), Injective f → Tendsto f atTop (𝓝 x) →
      ∃ i n, (∃ᶠ k in atTop, f k ∈ U i n) ∧ ∃ᶠ k in atTop, f k ∉ U i n

/-- A family splitting convergent sequences gives a family of the same
infinite cardinality splitting arbitrary infinite subsets of the line. -/
theorem CantorSplit.family (hs : CantorSplit ι) (hi : IsRegularIndex ι) :
    ∃ B : Set (Set ℝ), IsOpenSplittingFamily B ∧ #B ≤ #ι := by
  obtain ⟨U, hU, hu⟩ := hs
  obtain ⟨e, he, hc⟩ := two_maps
  let V : ι × Bool × ℕ → Set ℝ := fun p ↦ interior (e p.2.1 ⁻¹' U p.1 p.2.2)
  refine ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_interior
  · intro A hA
    obtain ⟨b, hb⟩ := hc A hA
    let g := hb.natEmbedding _
    let t (k : ℕ) := (g k).val
    have ht : Injective t := Subtype.val_injective.comp g.injective
    obtain ⟨x, φ, hφ, hx⟩ := CompactSpace.tendsto_subseq (e b ∘ t)
    obtain ⟨i, n, h₁, h₂⟩ := hu _ x ((he b).comp (ht.comp hφ.injective)) hx
    have hinj := ht.comp hφ.injective
    refine ⟨V (i, b, n), ⟨_, rfl⟩, ?_, ?_⟩
    · refine ((Nat.frequently_atTop_iff_infinite.mp h₁).image hinj.injOn).mono ?_
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨(g (φ k)).property.1, mem_interior_iff_mem_nhds.mpr
        ((g (φ k)).property.2.preimage_mem_nhds ((hU i n).mem_nhds hk))⟩
    · refine ((Nat.frequently_atTop_iff_infinite.mp h₂).image hinj.injOn).mono ?_
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨(g (φ k)).property.1,
        fun h ↦ hk (interior_subset (s := e b ⁻¹' U i n) h)⟩
  · rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' le_rfl (mk_le_aleph0.trans hi.aleph0_lt.le)).trans_eq
      (mul_eq_self hi.aleph0_lt.le)

/-- The tower still gives the matching lower bound. -/
theorem CantorSplit.eq (hs : CantorSplit ι) (T : Tower ι) (hi : IsRegularIndex ι) :
    openSplittingNumber = #ι := by
  obtain ⟨B, hb, hcard⟩ := hs.family hi
  have hn : {κ | ∃ C : Set (Set ℝ), IsOpenSplittingFamily C ∧ #C = κ}.Nonempty :=
    ⟨_, B, hb, rfl⟩
  refine le_antisymm (le_trans (b := #B) ?_ hcard) ?_
  · exact csInf_le' ⟨B, hb, rfl⟩
  obtain ⟨C, hc, he⟩ := csInf_mem hn
  exact (T.le_family hi hc).trans_eq he

/-- The catalogue implication with the Cantor version of open splitting. -/
theorem of_cantor [WellFoundedLT ι] {Λ : ℕ → Type} [∀ n, LinearOrder (Λ n)]
    [∀ n, WellFoundedLT (Λ n)] (T : Tower ι) (hi : IsRegularIndex ι)
    (P : ProductBound (#ι) Λ) (hs : CantorSplit ι) : OpenSplittingLtMinNoConvSeqWeight :=
  (hs.eq T hi).trans_lt (T.lt_minWeight hi P)

end TopologyByExample.OpenProblems.CondensedTopology.OpenSplit
