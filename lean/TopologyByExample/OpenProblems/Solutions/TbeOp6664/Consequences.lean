/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Construction
public import TopologyByExample.Spaces.BiconnectedGroups.ParabolaSeed
public import TopologyByExample.OpenProblems.Solutions.TbeOp6664.Seed
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Dense rational subgroups of an uncountable product of planes

The rational multiples of a nonzero point give a nontrivial convergent
sequence. An unbounded projection witnesses failure of pseudocompactness,
and countably many neighbourhoods can constrain only countably many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

open Filter

/-- A seed in the plane product. -/
theorem parabola_seed_exists :
    ∃ (d : ℕ → Coordinate → ℝ × ℝ) (m : Coordinate → ℕ), DenseRange d ∧
      Trace parabola d (Submodule.span ℚ (range d)) ∧ WallDense parabola d m := by
  have h : SeedLaw parabola := fun E U ho hne ↦
    parabola_seed (Y := Coordinate → ℝ × ℝ) E U ho hne
  exact h.exists_dense

/-- Real coordinates separate points of the plane. -/
theorem plane_separates (x y : ℝ × ℝ) (hne : x ≠ y) :
    ∃ g : ℝ × ℝ → ℝ, Continuous g ∧ g x ≠ g y := by
  by_cases h : x.1 = y.1
  · exact ⟨Prod.snd, continuous_snd, fun e ↦ hne (Prod.ext h e)⟩
  exact ⟨Prod.fst, continuous_fst, h⟩

variable (G : Space (ℝ × ℝ))

/-- The seed remains dense in the subgroup. -/
theorem subgroup_separable {d : ℕ → Coordinate → ℝ × ℝ}
    (hd : DenseRange d) (hs : range d ⊆ (G : Set (Coordinate → ℝ × ℝ))) :
    SeparableSpace G := by
  let g : ℕ → G := fun n ↦ ⟨d n, hs (mem_range_self _)⟩
  have hg : DenseRange g := by
    rw [DenseRange, dense_iff_inter_open]
    rintro U hu ⟨x, hx⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨n, hn⟩ := hd.exists_mem_open hv ⟨x.val, hx⟩
    exact ⟨g n, hn, mem_range_self _⟩
  exact hg.separableSpace continuous_of_discreteTopology

/-- An unbounded projection witnesses failure of pseudocompactness. -/
theorem subgroup_not_pseudocompact (hd : Dense (G : Set (Coordinate → ℝ × ℝ))) :
    ¬PseudocompactSpace G := by
  intro hp
  obtain ⟨i⟩ : Nonempty Coordinate :=
    mk_ne_zero_iff.mp (cardinal_coordinate.symm ▸ continuum_pos.ne')
  let f : (Coordinate → ℝ × ℝ) → ℝ := fun x ↦ (x i).1
  have hf : Continuous f := continuous_fst.comp (continuous_apply i)
  let g : C(G, ℝ) := ⟨fun x ↦ f x.val, hf.comp continuous_subtypeVal⟩
  obtain ⟨b, hb⟩ := (hp.bddAbove_and_bddBelow_range g).1
  obtain ⟨x, hx, hx'⟩ := hd.exists_mem_open (isOpen_lt (continuous_const (y := b)) hf)
    ⟨fun _ ↦ (b+1, 0), show b < b+1 by simp⟩
  exact (show b < f x from hx').not_ge (hb (mem_range_self (⟨x, hx⟩ : G)))

/-- Rational multiples of a nonzero point give a nontrivial sequence. -/
theorem subgroup_convergent (hd : Dense (G : Set (Coordinate → ℝ × ℝ))) :
    HasNontrivialConvergentSequence G := by
  obtain ⟨i⟩ : Nonempty Coordinate :=
    mk_ne_zero_iff.mp (cardinal_coordinate.symm ▸ continuum_pos.ne')
  obtain ⟨x, hx, hx'⟩ := hd.exists_mem_open
    (isOpen_ne_fun (continuous_apply i) (continuous_const (y := (0 : ℝ × ℝ))))
    ⟨fun _ ↦ (1, 1), by simp⟩
  let y : G := ⟨x, hx⟩
  have hy : y ≠ 0 := fun he ↦ hx' (congrArg (fun z : G ↦ z.val i) he)
  let r (n : ℕ) : ℚ := 1 / (n + 1 : ℚ)
  have hr : Injective r := by
    intro n m h
    simpa [r] using h
  refine ⟨fun n ↦ r n • y, 0, (smul_left_injective ℚ hy).comp hr, ?_⟩
  apply tendsto_subtype_rng.mpr
  have ht : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  change Tendsto (fun n ↦ r n • x) atTop (𝓝 0)
  simpa only [zero_smul] using ht.smul_const x

/-- Countably many local neighbourhoods miss some coordinate. -/
theorem subgroup_not_firstCountable (hd : Dense (G : Set (Coordinate → ℝ × ℝ))) :
    ¬FirstCountableTopology G := by
  classical
  intro h
  obtain ⟨U, hU, hb⟩ := (nhds_basis_opens (0 : G)).exists_antitone_subbasis
  choose V hv he using fun n ↦ isOpen_induced_iff.mp (hU n).2
  choose F W hw hsub using fun n ↦ isOpen_pi_iff.mp (hv n) (0 : G).val
    (show (0 : G) ∈ Subtype.val ⁻¹' V n from (he n).symm ▸ (hU n).1)
  have hc := countable_iUnion fun n ↦ (F n).finite_toSet.countable
  have hn : ¬(univ : Set Coordinate).Countable := by
    intro hs
    have hle := mk_le_aleph0_iff.mpr hs.to_subtype
    rw [mk_univ, cardinal_coordinate] at hle
    exact aleph0_lt_continuum.not_ge hle
  obtain ⟨i, _, hi⟩ := not_subset.mp (show ¬(univ : Set Coordinate) ⊆ ⋃ n, ↑(F n)
    from fun he' ↦ hn (hc.mono he'))
  let f : (Coordinate → ℝ × ℝ) → ℝ := fun x ↦ (x i).1
  have hf : Continuous f := continuous_fst.comp (continuous_apply i)
  have hm : {x : G | f x.val < 1} ∈ 𝓝 (0 : G) :=
    ((isOpen_lt hf continuous_const).preimage continuous_subtypeVal).mem_nhds
      (show (0 : ℝ) < 1 from zero_lt_one)
  obtain ⟨n, _, hu⟩ := hb.toHasBasis.mem_iff.mp hm
  have ho : IsOpen ((↑(F n) : Set Coordinate).pi (W n)) :=
    isOpen_set_pi (F n).finite_toSet fun j hj ↦ (hw n j hj).1
  obtain ⟨x, hx, hxW, hx'⟩ := hd.exists_mem_open
    (ho.inter (isOpen_lt (continuous_const (y := (1 : ℝ))) hf)) (by
      refine ⟨fun j ↦ if j = i then (2, 0) else 0, fun j hj ↦ ?_, by simp [f]⟩
      have hji : j ≠ i := by rintro rfl; exact hi (mem_iUnion.mpr ⟨n, hj⟩)
      simpa [hji] using (hw n j hj).2)
  have hxU : (⟨x, hx⟩ : G) ∈ U n := by rw [← he]; exact hsub n hxW
  exact (show 1 < f x from hx').not_ge (le_of_lt (hu hxU))

end TopologyByExample.BiconnectedGroups
