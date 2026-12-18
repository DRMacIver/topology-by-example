/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Cardinality bound for locally path-connected spaces with a countable dispersion set

In a Hausdorff, separable, locally path-connected space `X` with a countable dispersion set `D`,
every point of `X` is the limit of a sequence in the countable set `D ∪ E`, where `E` is a
countable dense subset of `X`. Isolated points lie in `E`, while any non-isolated point `x`
can be joined by a path `γ : [0, 1] → X` from a distinct point `y`; letting `s > 0` be the first
time from which `γ` stays at `x`, each nondegenerate connected image `γ '' [max 0 (s - 1/(n+1)), s]`
meets `D` at some `γ(t_n)` with `t_n → s`. By Hausdorff uniqueness of sequential limits, `#X ≤ 𝔠`.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample

/-- Every Hausdorff, separable, locally path-connected space with a countable dispersion set has
cardinality at most the continuum. -/
theorem cardinalityAtMostContinuum_of_locallyPathConnected_countableDispersion
    {X : Type*} [TopologicalSpace X] [T2Space X] [SeparableSpace X]
    [LocallyPathConnectedSpace X] [HasCountableDispersionSet X] :
    #X ≤ 𝔠 := by
  classical
  obtain ⟨D, hDcnt, hDtd⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨E, hEcnt, hEdense⟩ := exists_countable_dense X
  let S : Set X := D ∪ E
  have hScnt : S.Countable := hDcnt.union hEcnt
  have hseq : ∀ x : X, ∃ u : ℕ → S, Tendsto (fun n ↦ (u n : X)) atTop (𝓝 x) := by
    intro x
    by_cases hiso : IsOpen ({x} : Set X)
    · obtain ⟨y, hyx, hyE⟩ := hEdense.inter_open_nonempty {x} hiso (singleton_nonempty x)
      have hxS : x ∈ S := Or.inr ((mem_singleton_iff.mp hyx) ▸ hyE)
      exact ⟨fun _ ↦ ⟨x, hxS⟩, tendsto_const_nhds⟩
    · obtain ⟨U, ⟨hUmem, hUpc⟩, _⟩ :=
        (LocallyPathConnectedSpace.path_connected_basis x).mem_iff.mp Filter.univ_mem
      have hne_U : ∃ y ∈ U, y ≠ x := by
        by_contra hall
        push Not at hall
        have hmem : ({x} : Set X) ∈ 𝓝 x := Filter.mem_of_superset hUmem fun y hy ↦ hall y hy
        exact hiso ((isOpen_singleton_iff_nhds_eq_pure x).mpr
          (le_antisymm (Filter.le_pure_iff.mpr hmem) (pure_le_nhds x)))
      obtain ⟨y, hyU, hyne⟩ := hne_U
      obtain ⟨γ⟩ := (hUpc.joinedIn y hyU x (mem_of_mem_nhds hUmem)).joined
      let T : Set ℝ := {t : ℝ | 0 ≤ t ∧ t ≤ 1 ∧ ∀ r : I, t ≤ (r : ℝ) → γ r = x}
      have hTne : T.Nonempty := ⟨1, zero_le_one, le_rfl, fun r hr ↦ by
        have hr1 : r = 1 := Subtype.ext (le_antisymm r.property.2 hr)
        rw [hr1, γ.target]⟩
      have hTbd : BddBelow T := ⟨0, fun t ht ↦ ht.1⟩
      let s : ℝ := sInf T
      have hs0 : 0 ≤ s := le_csInf hTne fun t ht ↦ ht.1
      have hs1 : s ≤ 1 := csInf_le hTbd ⟨zero_le_one, le_rfl, fun r hr ↦ by
        have hr1 : r = 1 := Subtype.ext (le_antisymm r.property.2 hr)
        rw [hr1, γ.target]⟩
      let sI : I := ⟨s, hs0, hs1⟩
      have hγs : γ sI = x := by
        by_contra hne
        obtain ⟨U, V, hUo, hVo, hsU, hxV, hdisj⟩ := t2_separation hne
        have hnhds : γ ⁻¹' U ∈ 𝓝 sI := (hUo.preimage γ.continuous).mem_nhds hsU
        rw [Metric.mem_nhds_iff] at hnhds
        obtain ⟨ε, hε, hball⟩ := hnhds
        obtain ⟨t, htT, hts⟩ := exists_lt_of_csInf_lt hTne (lt_add_of_pos_right s hε)
        let tI : I := ⟨t, htT.1, htT.2.1⟩
        have hst : s ≤ t := csInf_le hTbd htT
        have htball : tI ∈ Metric.ball sI ε := by
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_of_nonneg (by linarith)]
          linarith
        have hγtU : γ tI ∈ U := hball htball
        have hγtx : γ tI = x := htT.2.2 tI le_rfl
        rw [← hγtx] at hxV
        exact Set.disjoint_left.mp hdisj hγtU hxV
      have hs_pos : 0 < s := by
        refine lt_of_le_of_ne hs0 fun hs0' ↦ hyne ?_
        have hsI0 : sI = 0 := Subtype.ext hs0'.symm
        rw [← γ.source, ← hsI0, hγs]
      have hstep : ∀ n : ℕ, ∃ t : I, max 0 (s - 1 / ((n : ℝ) + 1)) ≤ (t : ℝ) ∧
          (t : ℝ) ≤ s ∧ γ t ∈ D := by
        intro n
        let a : ℝ := max 0 (s - 1 / ((n : ℝ) + 1))
        have ha0 : 0 ≤ a := le_max_left _ _
        have has : a < s :=
          max_lt hs_pos (by linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity])
        have ha1 : a ≤ 1 := has.le.trans hs1
        let aI : I := ⟨a, ha0, ha1⟩
        have ha_notT : a ∉ T := fun haT ↦ not_le_of_gt has (csInf_le hTbd haT)
        have hex_ne : ∃ r : I, a ≤ (r : ℝ) ∧ (r : ℝ) ≤ s ∧ γ r ≠ x := by
          by_contra hall
          push Not at hall
          apply ha_notT
          refine ⟨ha0, ha1, fun r hr ↦ ?_⟩
          by_cases hrs : (r : ℝ) ≤ s
          · exact hall r hr hrs
          · push Not at hrs
            obtain ⟨t, htT, htr⟩ := exists_lt_of_csInf_lt hTne hrs
            exact htT.2.2 r htr.le
        obtain ⟨r, har, hrs, hγrne⟩ := hex_ne
        let J : Set I := Icc aI sI
        have hJconn : IsPreconnected (γ '' J) :=
          isPreconnected_Icc.image γ γ.continuous.continuousOn
        have hJnt : ¬ (γ '' J).Subsingleton := fun hsub ↦
          hγrne (hsub (mem_image_of_mem γ ⟨har, hrs⟩) (mem_image_of_mem γ ⟨has.le, le_rfl⟩) ▸ hγs)
        by_contra hnone
        push Not at hnone
        have hsubDc : γ '' J ⊆ Dᶜ := by
          rintro _ ⟨t, ⟨hta, hts⟩, rfl⟩
          exact hnone t hta hts
        exact hJnt (hDtd (γ '' J) hsubDc hJconn)
      choose t hta hts htD using hstep
      have ht_tend : Tendsto t atTop (𝓝 sI) := by
        rw [tendsto_subtype_rng]
        refine tendsto_of_tendsto_of_tendsto_of_le_of_le
          (g := fun n : ℕ ↦ max (0 : ℝ) (s - 1 / ((n : ℝ) + 1))) (h := fun _ ↦ s) ?_
          tendsto_const_nhds hta hts
        have hsub : Tendsto (fun n : ℕ ↦ s - 1 / ((n : ℝ) + 1)) atTop (𝓝 (s - 0)) :=
          tendsto_const_nhds.sub tendsto_one_div_add_atTop_nhds_zero_nat
        have hmax : Tendsto (fun n : ℕ ↦ max (0 : ℝ) (s - 1 / ((n : ℝ) + 1))) atTop
            (𝓝 (max (0 : ℝ) (s - 0))) :=
          (tendsto_const_nhds (x := (0 : ℝ))).max hsub
        simpa only [sub_zero, max_eq_right hs0] using hmax
      refine ⟨fun n ↦ ⟨γ (t n), Or.inl (htD n)⟩, ?_⟩
      have h := (γ.continuous.tendsto sI).comp ht_tend
      rwa [hγs] at h
  choose u hu using hseq
  have hinj : Function.Injective u := fun x y heq ↦ by
    have hfun : (fun n ↦ (u x n : X)) = (fun n ↦ (u y n : X)) := by rw [heq]
    exact tendsto_nhds_unique (hu x) (hfun ▸ hu y)
  have hSle : #S ≤ ℵ₀ := mk_le_aleph0_iff.mpr hScnt.to_subtype
  calc #X ≤ #(ℕ → S) := mk_le_of_injective hinj
    _ = #S ^ (ℵ₀ : Cardinal) := by rw [mk_arrow, mk_nat, lift_aleph0, lift_id']
    _ ≤ ℵ₀ ^ (ℵ₀ : Cardinal) := power_le_power_right hSle
    _ = 𝔠 := aleph0_power_aleph0

end TopologyByExample
