/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.MultipleLimits
import all TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Spaces.CompactCantorBiconnected
import all TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
import all TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
public import TopologyByExample.Spaces.OpcRationals

/-!
# Two limits from a binary expansion and other obstructions to KC

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CantorDoubleLimits

open MultipleLimits

/-- Every sequence of distinct real points converges to both added points. -/
theorem fort : ¬ UniqueSequentialLimitsSpace (ModifiedFort ℝ) := by
  refine cofinite_trace ModifiedFort.some
    (a := ModifiedFort.infty false) (b := ModifiedFort.infty true) (by nofun) ?_ ?_
  all_goals exact fun U ho hu ↦ ModifiedFort.isOpen_iff.mp ho _ hu

open Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- The sequence along the zero column converges to the apex and infinity. -/
theorem grid : ¬ UniqueSequentialLimitsSpace Point := by
  let f := fun n : ℕ ↦ Point.cell n 0
  have hi : Function.Injective f := fun _ _ h ↦ (Point.cell.inj h).1
  refine cofinite_trace f (a := Point.apex) (b := Point.infinity) (by nofun) ?_ ?_
  · intro U ho hu
    exact ((ho.2 hu).preimage hi.injOn).subset fun _ h ↦ ⟨by change (0 : ℤ) ≤ 0; exact le_rfl,h⟩
  · intro U ho hu
    exact (ho.1 hu).preimage hi.injOn

open CompactUltrafilterDoubledCantor in
/-- A punctured sequence in the base copy also tends to the twin point. -/
theorem doubled : ¬ UniqueSequentialLimitsSpace CompactUltrafilterDoubledCantor := by
  obtain ⟨u,ht⟩ := cantor_seq
  refine puncture base cantorBot (b := dup cantorBot) (by nofun) ht
    (fun _ ho ↦ (CompactUltrafilterDoubledCantor.isOpen_iff.mp ho).2.2.1) fun _ ho hu ↦ ?_
  obtain ⟨W,hw,hc,_,hh,_⟩ :=
    (CompactUltrafilterDoubledCantor.isOpen_iff.mp ho).2.2.2 cantorBot hu
  exact ⟨W,hw,hc,hh⟩

private def first (n : ℕ) := decide (n = 0)
private def rest (n : ℕ) := decide (n ≠ 0)

private theorem equal_height : cantorToUnit first = cantorToUnit rest := by
  have hf : cantorToUnit first = 1 / 2 := by
    unfold cantorToUnit
    rw [tsum_eq_single 0]
    · simp [first]
    · intro n hn
      simp [first,hn]
  have hall : cantorToUnit first + cantorToUnit rest = 1 := by
    unfold cantorToUnit
    rw [← (summable_cantorToUnit _).tsum_add (summable_cantorToUnit _)]
    refine Eq.trans ?_ hasSum_half_pow_succ.tsum_eq
    apply tsum_congr
    intro n
    by_cases hn : n = 0 <;> simp [first,rest,hn]
  linarith

private theorem limits : ∃ u : ℕ → CantorFiberSpace,
    Tendsto u atTop (𝓝 ⟨cantorBot,first⟩) ∧ Tendsto u atTop (𝓝 ⟨cantorBot,rest⟩) := by
  obtain ⟨u,ht⟩ := cantor_seq
  obtain ⟨ht,hn⟩ := tendsto_nhdsWithin_iff.mp ht
  have aux (y) (hy : cantorToUnit first = cantorToUnit y) :
      Tendsto (fun n ↦ (⟨u n,first⟩ : CantorFiberSpace)) atTop (𝓝 ⟨cantorBot,y⟩) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨A,B,J,ha,hx,_,_,_,hj,_,h⟩ := CantorFiberSpace.isOpen_iff.mp ho _ hu
    filter_upwards [ht (ha.mem_nhds hx),hn] with n h₁ h₂
    exact h _ h₁ h₂ _ (hy.symm ▸ hj)
  exact ⟨_,aux first rfl,aux rest equal_height⟩

private theorem different : (⟨cantorBot,first⟩ : CantorFiberSpace) ≠ ⟨cantorBot,rest⟩ := by
  intro h
  exact (by decide : true ≠ false) (congrArg (fun p : CantorFiberSpace ↦ p.snd 0) h)

open CompactDispersionCantor in
/-- The apex collapse does not identify the two points of height one half. -/
theorem dispersion : ¬ UniqueSequentialLimitsSpace CompactDispersionCantor := by
  intro h
  obtain ⟨u,hu,hv⟩ := limits
  have he := h.eq_of_tendsto ((continuous_mk.tendsto _).comp hu)
    ((continuous_mk.tendsto _).comp hv)
  exact different ((mk_eq_mk_of_ne_top
    (fun h ↦ Bool.false_ne_true (congrFun h 1))).mp he)

open CompactUltrafilterCantor in
/-- Both limits in the Cantor fibre space persist in the ultrafilter extension. -/
theorem ultra : ¬ UniqueSequentialLimitsSpace CompactUltrafilterCantor := by
  intro h
  obtain ⟨u,hu,hv⟩ := limits
  exact different (pt.inj (h.eq_of_tendsto ((continuous_pt.tendsto _).comp hu)
    ((continuous_pt.tendsto _).comp hv)))

/-- The compact non-Hausdorff factor has a nonclosed diagonal. -/
theorem rationalSquare : ¬ KCSpace (OnePoint ℚ × OnePoint ℚ) := by
  intro h
  have : KCSquare (OnePoint ℚ) := ⟨h⟩
  have := t2Space_of_compactSpace_of_kcSquare (X := OnePoint ℚ)
  exact OnePoint.coe_ne_infty (0 : ℚ) (OpcRationals.apply_eq_apply continuous_id _ _)

end CantorDoubleLimits

end TopologyByExample
