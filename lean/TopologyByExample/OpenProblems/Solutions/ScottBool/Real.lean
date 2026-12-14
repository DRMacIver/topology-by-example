/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScottBool.Basic
public import TopologyByExample.OpenProblems.Solutions.ScottBool.Interval
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# The regular open algebra of the real line is isomorphic to a square

Let `C = RegOpen ℝ` be the complete Boolean algebra of regular open subsets of `ℝ` and
`H = (-∞, 0)`. This file shows:

* `regOpenRealOrderIso`: `C` is order isomorphic to `Iic H × Iic H`. The Boolean decomposition
  `W ↦ (W ⊓ H, W ⊓ Hᶜ)` identifies `C` with `Iic H × Iic Hᶜ`, where `Hᶜ = (0, ∞)` in `C`, and
  the reflection `x ↦ -x` of `ℝ` identifies `Iic Hᶜ` with `Iic H`.
* `hasCountableVanishingBase_iic`: the complete Boolean algebra `Iic H` has the countable
  vanishing-base property of Xi, Shen and Zhao, with the open intervals with rational endpoints
  inside `H` as the order-dense sequence and their initial subintervals as vanishing sequences.

Xi, Shen and Zhao (arXiv:2608.00408, preprint, Propositions 3.2 and 3.9) prove the
vanishing-base property for `C` itself and identify `C` with `C × C` by identifying the regular
open algebra of a half-line with its algebra of regular open subsets of `ℝ` contained in that
half-line (their Lemma 3.8) and using a homeomorphism of each half-line with `ℝ`. The route here
works with the relative algebra `Iic H` instead, so neither Lemma 3.8 nor that homeomorphism is
needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.RegOpen

/-- A nonempty open interval as a regular open subset of `ℝ`. -/
def ioo {r s : ℝ} (h : r < s) : RegOpen ℝ :=
  ⟨Ioo r s, by rw [closure_Ioo h.ne, interior_Icc]⟩

@[simp] theorem ioo_val {r s : ℝ} (h : r < s) : (ioo h).val = Ioo r s := rfl

/-- The open half-line `(-∞, 0)` as a regular open subset of `ℝ`. -/
def negHalf : RegOpen ℝ :=
  ⟨Iio 0, by rw [closure_Iio, interior_Iic]⟩

@[simp] theorem negHalf_val : negHalf.val = Iio (0 : ℝ) := rfl

theorem compl_negHalf_val : negHalfᶜ.val = Ioi (0 : ℝ) := by
  rw [val_compl, negHalf_val, compl_Iio, interior_Ici]

/-- Preimages under a self-homeomorphism of a regular open set are regular open. -/
theorem preimage_regular {X : Type*} [TopologicalSpace X] (h : X ≃ₜ X) (U : RegOpen X) :
    interior (closure (h ⁻¹' U.val)) = h ⁻¹' U.val := by
  rw [← h.preimage_closure, ← h.preimage_interior, U.property]

/-- The reflection `x ↦ -x` acting on regular open subsets of `ℝ`. -/
def reflect : RegOpen ℝ ≃o RegOpen ℝ where
  toFun U := ⟨Neg.neg ⁻¹' U.val, preimage_regular (Homeomorph.neg ℝ) U⟩
  invFun U := ⟨Neg.neg ⁻¹' U.val, preimage_regular (Homeomorph.neg ℝ) U⟩
  left_inv U := ext (by ext x; simp)
  right_inv U := ext (by ext x; simp)
  map_rel_iff' {U V} := by
    change Neg.neg ⁻¹' U.val ⊆ Neg.neg ⁻¹' V.val ↔ U.val ⊆ V.val
    refine ⟨fun h x hx ↦ ?_, fun h ↦ preimage_mono h⟩
    have : -x ∈ Neg.neg ⁻¹' U.val := by simpa using hx
    simpa using h this

theorem reflect_compl_negHalf : reflect negHalfᶜ = negHalf := by
  refine ext ?_
  change Neg.neg ⁻¹' negHalfᶜ.val = Iio 0
  rw [compl_negHalf_val]
  ext x; simp

end TopologyByExample.RegOpen

namespace TopologyByExample.OpenProblems.Solutions.ScottBool

open RegOpen TopologyByExample.OpenProblems

/-- The regular open algebra of `ℝ` is order isomorphic to the square of its relative algebra
below `(-∞, 0)`. -/
def regOpenRealOrderIso : RegOpen ℝ ≃o Iic negHalf × Iic negHalf :=
  (iicProdIicCompl negHalf).trans <| OrderIso.prodCongr (OrderIso.refl _) <|
    (reflect.Iic negHalfᶜ).trans (Set.orderIsoOfEq _ _ (by rw [reflect_compl_negHalf]))

/-- The rational intervals inside `(-∞, 0)`. -/
def ratIntervals : Set (ℚ × ℚ) := {q | q.fst < q.snd ∧ q.snd ≤ 0}

theorem ratIntervals_countable : ratIntervals.Countable := Set.to_countable _

theorem ratIntervals_nonempty : ratIntervals.Nonempty := ⟨(-1, 0), by norm_num [ratIntervals]⟩

/-- An element of `Iic negHalf` is `⊥` exactly when it is empty as a set. -/
theorem iic_eq_bot_iff {b : Iic negHalf} : b = ⊥ ↔ (b : RegOpen ℝ).val = ∅ := by
  constructor
  · rintro rfl; rfl
  · intro h; exact Subtype.ext (ext h)

/-- **Xi–Shen–Zhao, Proposition 3.2**, for the relative algebra `Iic (-∞, 0)` of the regular open
algebra of `ℝ`: it has the countable vanishing-base property. -/
theorem hasCountableVanishingBase_iic : HasCountableVanishingBase (Iic negHalf) := by
  obtain ⟨f, hf⟩ := ratIntervals_countable.exists_eq_range ratIntervals_nonempty
  have hmem : ∀ n, f n ∈ ratIntervals := fun n ↦ hf ▸ mem_range_self n
  have hlt : ∀ n, ((f n).fst : ℝ) < (f n).snd := fun n ↦ by exact_mod_cast (hmem n).1
  have hle0 : ∀ n, ((f n).snd : ℝ) ≤ 0 := fun n ↦ by exact_mod_cast (hmem n).2
  -- the interval `(r, s)` attached to `n`, inside `(-∞, 0)`
  let g : ℕ → Iic negHalf := fun n ↦ ⟨ioo (hlt n), fun x hx ↦ by
    change x < 0; exact lt_of_lt_of_le hx.2 (hle0 n)⟩
  -- the lengths `δ / (j + 2)` of the vanishing subintervals
  have hδ : ∀ n (j : ℕ), (0 : ℝ) < ((f n).snd - (f n).fst) / (j + 2) := fun n j ↦
    div_pos (sub_pos.2 (hlt n)) (by positivity)
  have hδle : ∀ n (j : ℕ), ((f n).snd - (f n).fst : ℝ) / (j + 2) ≤ (f n).snd - (f n).fst :=
    fun n j ↦ div_le_self (sub_pos.2 (hlt n)).le (by linarith [(j.cast_nonneg : (0 : ℝ) ≤ j)])
  let a : ℕ → ℕ → Iic negHalf := fun n j ↦
    ⟨ioo (lt_add_of_pos_right ((f n).fst : ℝ) (hδ n j)), fun x hx ↦ by
      change x < 0
      have := hx.2
      linarith [hle0 n, hδle n j]⟩
  refine ⟨g, fun n h ↦ ?_, fun b hb ↦ ?_, fun n ↦ ⟨a n, ?_, fun j h ↦ ?_, fun j ↦ ?_, ?_⟩⟩
  · -- `g n ≠ ⊥`
    rw [iic_eq_bot_iff] at h
    exact (nonempty_Ioo.2 (hlt n)).ne_empty h
  · -- order density
    rw [Ne, iic_eq_bot_iff, ← ne_eq, ne_empty_iff_nonempty] at hb
    obtain ⟨x, hx⟩ := hb
    have hx0 : x < 0 := b.property hx
    obtain ⟨l, u, ⟨hlx, hxu⟩, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset.1
      ((b : RegOpen ℝ).isOpen.mem_nhds hx))
    obtain ⟨r, hlr, hrx⟩ := exists_rat_btwn hlx
    obtain ⟨s, hxs, hsu⟩ := exists_rat_btwn (lt_min hxu hx0)
    have hrs : (r, s) ∈ ratIntervals :=
      ⟨by exact_mod_cast hrx.trans hxs, by exact_mod_cast (hsu.trans_le (min_le_right _ _)).le⟩
    rw [hf] at hrs
    obtain ⟨n, hn⟩ := hrs
    refine ⟨n, fun y hy ↦ hsub ⟨?_, ?_⟩⟩
    · have : (r : ℝ) < y := by have := hy.1; rw [hn] at this; exact this
      exact hlr.trans this
    · have : y < (s : ℝ) := by have := hy.2; rw [hn] at this; exact this
      exact this.trans (hsu.trans_le (min_le_left _ _))
  · -- antitone
    intro i j hij x hx
    refine ⟨hx.1, hx.2.trans_le (add_le_add_right ?_ _)⟩
    exact div_le_div_of_nonneg_left (sub_pos.2 (hlt n)).le (by positivity)
      (by exact_mod_cast Nat.add_le_add_right hij 2)
  · -- nonzero
    rw [iic_eq_bot_iff] at h
    exact (nonempty_Ioo.2 (lt_add_of_pos_right _ (hδ n j))).ne_empty h
  · -- below `g n`
    intro x hx
    exact ⟨hx.1, hx.2.trans_le (by linarith [hδle n j])⟩
  · -- the meet is `⊥`
    refine le_antisymm ?_ bot_le
    set c := ⨅ j, a n j
    have hc : ∀ j, (c : RegOpen ℝ).val ⊆ Ioo ((f n).fst : ℝ) ((f n).fst + _) := fun j ↦
      iInf_le (a n) j
    refine le_of_eq (iic_eq_bot_iff.2 (eq_empty_of_forall_notMem fun x hx ↦ ?_))
    have hrx : ((f n).fst : ℝ) < x := (hc 0 hx).1
    obtain ⟨j, hj⟩ := exists_nat_gt (((f n).snd - (f n).fst) / (x - (f n).fst))
    have hpos : (0 : ℝ) < x - (f n).fst := sub_pos.2 hrx
    have h1 := (hc j hx).2
    have h2 : ((f n).snd - (f n).fst : ℝ) / (j + 2) < x - (f n).fst := by
      rw [div_lt_iff₀ (by positivity)]
      rw [div_lt_iff₀ hpos] at hj
      nlinarith
    linarith

/-- The regular open algebra of `ℝ` satisfies the catalogue's definition of a complete Boolean
lattice. -/
theorem isCompleteBooleanLattice_regOpenReal :
    SpmAndArxivSurveys.IsCompleteBooleanLattice (RegOpen ℝ) :=
  ⟨fun a b c ↦ inf_sup_left a b c, fun a ↦ ⟨aᶜ, inf_compl_self a, sup_compl_eq_top⟩⟩

/-- No topology on the regular open algebra of `ℝ` satisfying the catalogue's definition of the
Scott topology is sober (Xi–Shen–Zhao, Theorem 3.10). -/
theorem not_isSoberSpace_regOpenReal {t : TopologicalSpace (RegOpen ℝ)}
    (ht : SpmAndArxivSurveys.IsScottTopology t) : ¬ @IsSoberSpace (RegOpen ℝ) t :=
  not_isSoberSpace_of_orderIso hasCountableVanishingBase_iic regOpenRealOrderIso ht

end TopologyByExample.OpenProblems.Solutions.ScottBool
