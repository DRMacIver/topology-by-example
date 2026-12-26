/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AttachedLineStructure
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Operators.PairedSpace

/-!
# The weight of a space with attached lines

At a root on an injective path, each neighbourhood contains continuum
many roots. A proposed basis of size at most the continuum allows us to
choose a different line for each basic neighbourhood. Shortening those
lines simultaneously gives the contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Function Set TopologicalSpace Topology

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

private theorem many_parameters {U : Set unitInterval} (hu : IsOpen U) (hz : 0 ∈ U) :
    #ℝ ≤ #U := by
  obtain ⟨ε, he, hs⟩ := Metric.mem_nhds_iff.mp (hu.mem_nhds hz)
  let g (t : Ioo 0 (min ε 1)) : unitInterval :=
    ⟨t, t.property.1.le, t.property.2.le.trans (min_le_right _ _)⟩
  have hg (t) : g t ∈ U := by
    apply hs
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist t.val (0 : ℝ) < ε
    rw [Real.dist_eq, sub_zero, abs_of_pos t.property.1]
    exact t.property.2.trans_le (min_le_left _ _)
  have hi : Injective (fun t ↦ (⟨g t, hg t⟩ : U)) := by
    intro s t h
    have he : g s = g t := congrArg Subtype.val h
    exact Subtype.ext (congrArg (fun x : unitInterval ↦ x.val) he)
  simpa only [mk_Ioo_real (lt_min he zero_lt_one), mk_real] using mk_le_of_injective hi

/-- If the base admits an injective path, attaching lines gives weight above the continuum. -/
theorem not_smallWeight (f : unitInterval → X) (hf : Continuous f) (hi : Injective f) :
    ¬WeightAtMostContinuum (AttachedLines X) := by
  classical
  rintro ⟨B, hb, hm⟩
  let p := zeroSection (f 0)
  let C := {U ∈ B | p ∈ U}
  have hc : #C ≤ 𝔠 := (mk_le_mk_of_subset (show C ⊆ B from fun _ h ↦ h.1)).trans hm
  obtain ⟨e⟩ : Nonempty (C ↪ ℝ) :=
    lift_mk_le'.mp (by simpa only [lift_uzero, mk_real, lift_continuum] using hc)
  obtain ⟨V, hv, hp, _⟩ := hb.exists_subset_of_mem_open (mem_univ p) isOpen_univ
  have : Nonempty C := ⟨V, hv, hp⟩
  let W (r : ℝ) : Set (AttachedLines X) := (invFun e r).val
  have hw (r) : IsOpen (W r) := hb.isOpen (invFun e r).property.1
  have hwp (r) : p ∈ W r := (invFun e r).property.2
  let S (r : ℝ) := (zeroSection ∘ f) ⁻¹' W r
  have hs (r) : #ℝ ≤ #(S r) :=
    many_parameters ((hw r).preimage (continuous_zeroSection.comp hf)) (hwp r)
  obtain ⟨t, hti, ht⟩ := exists_injective_choice S hs
  let y := f ∘ t
  have hy : Injective y := hi.comp hti
  have hpoint (r) : ∃ a : ℝ, a ≠ 0 ∧ line (y r) a ∈ W r := by
    by_contra! h
    have ho := (hw r).preimage (continuous_line (y r))
    have he : line (y r) ⁻¹' W r = {0} :=
      eq_singleton_iff_unique_mem.mpr
        ⟨ht r, fun a ha ↦ Classical.byContradiction fun hn ↦ h a hn ha⟩
    exact not_isOpen_singleton _ (he ▸ ho)
  choose a ha haw using hpoint
  let D := range (fun r ↦ line (y r) (a r))
  have hd : IsClosed D := by
    refine closed_off ?_ ?_
    · rintro _ ⟨r, hr⟩
      exact ha r (congrArg height hr)
    intro x
    have hsub : (line x ⁻¹' D).Subsingleton := by
      rintro u ⟨r, hr⟩ v ⟨s, hs⟩
      have : r = s := hy ((congrArg base hr).trans (congrArg base hs).symm)
      subst s
      exact congrArg height (hr.symm.trans hs)
    exact hsub.finite.isClosed
  have hp' : p ∈ Dᶜ := by
    rintro ⟨r, hr⟩
    exact ha r (congrArg height hr)
  obtain ⟨U, hu, hpU, hU⟩ := hb.exists_subset_of_mem_open hp' hd.isOpen_compl
  let c : C := ⟨U, hu, hpU⟩
  have htU := haw (e c)
  unfold W at htU
  rw [leftInverse_invFun e.injective c] at htU
  exact hU htU (mem_range_self _)

end TopologyByExample.AttachedLines
