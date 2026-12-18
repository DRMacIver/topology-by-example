/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTagTopology
public import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Operators.AlphaTransfers
import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.PiBases

/-!
# Spoke tests in the weak star

One positive radius per selected spoke suffices to exclude any
proposed diagonal. The same neighbourhood argument rules out a base
of size at most the number of spokes. Each point nevertheless has
a countable local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set hiding center
open Topology Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.Star

open CWStar

variable {ι : Type}

/-- The standard contraction is stationary at the centre. -/
def contraction : Tag.Contraction (center : CWStar ι) where
  toFun z := scale z.1 z.2
  continuous_toFun := continuous_scale
  map_zero_left y := by cases y <;> simp [scale, spoke]
  map_one_left y := by
    cases y with
    | center => rfl
    | pt i r => simp only [scale, spoke, Icc.coe_one, one_mul, r.property.1.ne', ↓reduceDIte,
        Subtype.coe_eta, ContinuousMap.id_apply]
  prop' := by
    intro t y hy
    change y = center at hy
    subst y
    rfl

private theorem spoke_open (i : ι) {U : Set I} (hu : IsOpen U) (h : 0 ∉ U) :
    IsOpen (spoke i '' U) := by
  have eq : spoke i '' U = retract i ⁻¹' U := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      rwa [mem_preimage, retract_spoke_self]
    intro hy
    cases y with
    | center => exact (h hy).elim
    | pt j r =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2⟩
      have he : spoke j t = pt j r := spoke_of_pos j r.property.1
      rw [← he, mem_preimage] at hy
      by_cases hj : j = i
      · subst j
        rw [retract_spoke_self] at hy
        exact ⟨t, hy, he⟩
      rw [retract_spoke_ne hj] at hy
      exact (h hy).elim
  rw [eq]
  exact hu.preimage (continuous_retract i)

private theorem covered [Nonempty ι] (z : CWStar ι) : ∃ i t, spoke i t = z := by
  cases z with
  | center => exact ⟨Classical.arbitrary ι, 0, spoke_zero _⟩
  | pt i r => exact ⟨i, ⟨r.val, r.property.1.le, r.property.2⟩, spoke_of_pos i r.property.1⟩

/-- Use just one spoke even for a local π-base at the centre. -/
theorem pi [Nonempty ι] : CountablePiCharacter (CWStar ι) := by
  have := CountablePiCharacter.of_first (X := I)
  constructor
  intro z
  obtain ⟨i, t, rfl⟩ := covered z
  exact Tag.pi_at (continuous_spoke i) 0 (dense_compl_singleton 0) (fun _ ↦ spoke_open i) t

private theorem diagonal {A : Type} (e : A ↪ ι) (r : A → I) (hr : ∀ a, r a ≠ 0) :
    ∃ U ∈ 𝓝 (center : CWStar ι), ∀ a, spoke (e a) (r a) ∉ U := by
  classical
  let δ (i) := if h : ∃ a, e a = i then (r h.choose).val else (1 : ℝ)
  have pos (a) : 0 < (r a).val := (r a).property.1.lt_of_ne fun h ↦ hr a (Subtype.ext h.symm)
  have hδ (i) : 0 < δ i := by
    unfold δ
    split
    · exact pos _
    exact zero_lt_one
  refine ⟨starNbhd δ, (isOpen_starNbhd hδ).mem_nhds trivial, fun a ↦ ?_⟩
  rw [spoke_of_pos _ (pos a)]
  change ¬(r a).val < δ (e a)
  have h : ∃ b, e b = e a := ⟨a, rfl⟩
  simp only [δ, dite_eq_left h, e.injective h.choose_spec, lt_self_iff_false, not_false_eq_true]


/-- A convergent selection cannot visit infinitely many spokes. -/
theorem not_alpha [Infinite ι] : ¬ Alpha.Space .three (CWStar ι) := by
  let e := Infinite.natEmbedding ι
  let r (k : ℕ) : ℝ := ((k : ℝ) + 1)⁻¹
  have pos (k) : 0 < r k := by unfold r; positivity
  let t (k : ℕ) : I := ⟨r k, (pos k).le, inv_le_one_of_one_le₀ (by simp)⟩
  have hi : Function.Injective t := by
    intro i j h
    simpa [r, t] using congrArg Subtype.val h
  intro h
  refine Alpha.not_four_of_fan center (fun i k ↦ spoke (e i) (t k)) ?_ ?_ ?_
    (Alpha.three_four h)
  · intro i j m n he
    rw [spoke_of_pos _ (show 0 < (t m).val from pos m),
      spoke_of_pos _ (show 0 < (t n).val from pos n)] at he
    exact ⟨e.injective (pt.inj he).1, hi (Subtype.ext
      (congrArg (fun y : Ioc (0 : ℝ) 1 ↦ y.val) (pt.inj he).2))⟩
  · intro i
    have ht : Tendsto t atTop (𝓝 0) := tendsto_subtype_rng.mpr
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).congr'
        (Eventually.of_forall fun _ ↦ one_div _))
    have hs := ((continuous_spoke (e i)).tendsto _).comp ht
    rwa [spoke_zero] at hs
  intro d
  exact diagonal e (fun i ↦ t (d i)) fun i he ↦ (pos _).ne' (congrArg Subtype.val he)

/-- A basis for the real-indexed star would need more than continuum many radii lists. -/
theorem not_weight : ¬ WeightAtMostContinuum (CWStar ℝ) := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out
  let D := {U : Set (CWStar ℝ) | U ∈ B ∧ center ∈ U}
  have hD : #D ≤ #ℝ := (mk_le_mk_of_subset (show D ⊆ B from fun _ hu ↦ hu.1)).trans
    (hc.trans_eq mk_real.symm)
  obtain ⟨e⟩ := hD
  have aux (U : D) : ∃ t : I, t ≠ 0 ∧ spoke (e U) t ∈ U.val := by
    have ho := (hb.isOpen U.prop.1).preimage (continuous_spoke (e U))
    have hz : (0 : I) ∈ spoke (e U) ⁻¹' U.val := by
      rw [mem_preimage, spoke_zero]
      exact U.prop.2
    obtain ⟨t, ht, hn⟩ := (dense_compl_singleton (0 : I)).inter_open_nonempty _ ho ⟨0, hz⟩
    exact ⟨t, hn, ht⟩
  choose t hn ht using aux
  obtain ⟨U, hu, he⟩ := diagonal e t hn
  obtain ⟨V, hv, hc', hs⟩ := hb.mem_nhds_iff.mp hu
  exact he ⟨V, hv, hc'⟩ (hs (ht ⟨V, hv, hc'⟩))

end TopologyByExample.IndependentProjection.Star
