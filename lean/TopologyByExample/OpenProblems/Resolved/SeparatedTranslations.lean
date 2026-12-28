/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.GroupCoordinates
public import TopologyByExample.Theorems.SparseTwin021
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic.Abel

/-!
# Countable dense homogeneity by translations on open cosets

The kernel of a continuous integer homomorphism is open. Finite
intersections give cosets disjoint from a prescribed finite set.
Translate just one such coset to match a point to a nearby member
of a dense set, and use the uniform back-and-forth theorem from
`SparseTwin021`. This generalizes the move in `DyadicL2Group`.
We do not need open subgroups to form a neighbourhood basis.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CodedGroups

open PolishSpaces
open scoped Uniformity

/-- Integer-valued homomorphisms separate distinct points by clopen sets. -/
theorem IntegerSeparated.separated (H : IntegerSeparated) : TotallySeparatedSpace H.G := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hne
  obtain ⟨q, hq, hd⟩ := H.detect (y - x) (sub_ne_zero.mpr hne.symm)
  refine ⟨q ⁻¹' {q x}, (isClopen_discrete _).preimage hq, rfl, ?_⟩
  intro h
  exact hd ((map_sub q y x).trans (sub_eq_zero.mpr h))

private theorem avoid (H : IntegerSeparated) (a : H.G) (B : Finset H.G) (ha : a ∉ B) :
    ∃ P : AddSubgroup H.G, IsOpen (P : Set H.G) ∧ ∀ b ∈ B, b - a ∉ P := by
  classical
  induction B using Finset.induction_on with
  | empty => exact ⟨⊤, isOpen_univ, by simp⟩
  | @insert b B _ ih =>
    obtain ⟨P, hp, hx⟩ := ih (fun h ↦ ha (Finset.mem_insert_of_mem h))
    have hb : b ≠ a := by rintro rfl; exact ha (Finset.mem_insert_self _ _)
    obtain ⟨q, hq, hd⟩ := H.detect (b - a) (sub_ne_zero.mpr hb)
    refine ⟨P ⊓ q.ker, hp.inter ((isOpen_discrete {0}).preimage hq), ?_⟩
    intro z hz h
    rcases Finset.mem_insert.mp hz with rfl | ht
    · exact hd h.2
    exact hx _ ht h.1

section Metric

variable {G : Type} [AddCommGroup G] [MetricSpace G] [IsUniformAddGroup G]

private theorem small_moves {ε : ℝ} (he : 0 < ε) :
    ∃ W ∈ 𝓝 (0 : G), ∀ v ∈ W, ∀ x : G, dist (x + v) x < ε ∧ dist (x - v) x < ε := by
  have h := Metric.dist_mem_uniformity (α := G) he
  rw [uniformity_eq_comap_nhds_zero] at h
  obtain ⟨U, hu, hs⟩ := mem_comap.mp h
  have hu' : (fun v : G ↦ -v) ⁻¹' U ∈ 𝓝 0 := by
    apply (continuous_neg.tendsto (0 : G))
    simpa only [neg_zero] using hu
  refine ⟨U ∩ (fun v : G ↦ -v) ⁻¹' U, inter_mem hu hu', fun v hv x ↦ ?_⟩
  constructor
  · rw [dist_comm]
    apply hs (a := (x, x + v))
    change x + v - x ∈ U
    simpa using hv.1
  · rw [dist_comm]
    apply hs (a := (x, x - v))
    change x - v - x ∈ U
    rw [show x - v - x = -v by abel]
    exact hv.2

omit [IsUniformAddGroup G] [AddCommGroup G] in
private theorem patch {U : Set G} {δ : ℝ} (hd : 0 < δ)
    (hs : ∀ x y : G, dist x y < δ → (x ∈ U ↔ y ∈ U))
    (f : G → G) (hf : UniformContinuous f) [DecidablePred (· ∈ U)] :
    UniformContinuous (fun x ↦ if x ∈ U then f x else x) := by
  refine Metric.uniformContinuous_iff.mpr fun ε he ↦ ?_
  obtain ⟨η, hη, h⟩ := Metric.uniformContinuous_iff.mp hf ε he
  refine ⟨min δ (min η ε), lt_min hd (lt_min hη he), fun x y hxy ↦ ?_⟩
  obtain ⟨hd', hrest⟩ := lt_min_iff.mp hxy
  obtain ⟨hη', he'⟩ := lt_min_iff.mp hrest
  by_cases hx : x ∈ U
  · simp only [ite_eq_left hx, ite_eq_left ((hs x y hd').mp hx)]
    exact h hη'
  simp only [ite_eq_right hx, ite_eq_right (mt (hs x y hd').mpr hx)]
  exact he'

private theorem extensions
    (hav : ∀ a : G, ∀ B : Finset G, a ∉ B →
      ∃ P : AddSubgroup G, IsOpen (P : Set G) ∧ ∀ b ∈ B, b - a ∉ P) :
    UniformCDHExtensions G := by
  classical
  intro H hH hI A D hD a ha ε he
  let x := H a
  obtain ⟨P, hp, hB⟩ := hav x (A.image H) (by
    intro h
    obtain ⟨b, hb, hba⟩ := Finset.mem_image.mp h
    exact ha (H.injective hba ▸ hb))
  let U := {y | y - x ∈ P}
  have hx : x ∈ U := by change x - x ∈ P; simp
  have hU : IsOpen U := hp.preimage (continuous_id.sub continuous_const)
  have hent : {z : G × G | z.2 - z.1 ∈ P} ∈ 𝓤 G := by
    rw [uniformity_eq_comap_nhds_zero]
    exact mem_comap.mpr ⟨P, hp.mem_nhds P.zero_mem, Subset.rfl⟩
  obtain ⟨δ, hd, hs⟩ := Metric.mem_uniformity_dist.mp hent
  have hsep (y z : G) (h : dist y z < δ) : y ∈ U ↔ z ∈ U := by
    have hdif : z - y ∈ P := hs h
    constructor
    · intro hy
      have hmem := P.add_mem hdif (show y - x ∈ P from hy)
      rwa [sub_add_sub_cancel] at hmem
    intro hz
    have hmem := P.sub_mem (show z - x ∈ P from hz) hdif
    rwa [show z - x - (z - y) = y - x by abel] at hmem
  obtain ⟨r, hr, hr'⟩ := Metric.uniformContinuous_iff.mp hI ε he
  obtain ⟨W, hw, hsmall⟩ := small_moves (G := G) (lt_min he hr)
  have hw' : (fun y ↦ y - x) ⁻¹' W ∈ 𝓝 x := by
    apply ((continuous_id.sub (continuous_const (y := x))).tendsto x)
    simpa using hw
  obtain ⟨b, ⟨hbu, hbw⟩, hb⟩ := mem_closure_iff_nhds.mp (hD x) _ (inter_mem (hU.mem_nhds hx) hw')
  let v := b - x
  have hv : v ∈ P := hbu
  have hplus {z} (hz : z ∈ U) : z + v ∈ U := by
    change z + v - x ∈ P
    rw [show z + v - x = z - x + v by abel]
    exact P.add_mem hz hv
  have hminus {z} (hz : z ∈ U) : z - v ∈ U := by
    change z - v - x ∈ P
    rw [show z - v - x = z - x - v by abel]
    exact P.sub_mem hz hv
  let f (z : G) := if z ∈ U then z + v else z
  let g (z : G) := if z ∈ U then z - v else z
  have hf : UniformContinuous f :=
    patch hd hsep _ (uniformContinuous_id.add uniformContinuous_const)
  have hg : UniformContinuous g :=
    patch hd hsep _ (uniformContinuous_id.sub uniformContinuous_const)
  let T : G ≃ₜ G :=
    { toFun := f, invFun := g
      left_inv := by
        intro z
        by_cases hz : z ∈ U
        · simp [g, f, hz, hplus hz]
        simp [g, f, hz]
      right_inv := by
        intro z
        by_cases hz : z ∈ U
        · simp [g, f, hz, hminus hz]
        simp [g, f, hz]
      continuous_toFun := hf.continuous
      continuous_invFun := hg.continuous }
  refine ⟨H.trans T, b, hf.comp hH, hI.comp hg, hb, ?_, ?_, ?_, ?_⟩
  · change f x = b
    simp only [f, ite_eq_left hx, v]
    abel
  · intro y hy
    have h : H y ∉ U := hB _ (Finset.mem_image_of_mem H hy)
    exact ite_eq_right h
  · intro y
    change dist (f (H y)) (H y) < ε
    by_cases h : H y ∈ U
    · rw [show f (H y) = H y + v from ite_eq_left h]
      exact ((hsmall v hbw _).1).trans_le (min_le_left _ _)
    simp [f, h, he]
  · intro y
    change dist (H.symm (g y)) (H.symm y) < ε
    apply hr'
    by_cases h : y ∈ U
    · rw [show g y = y - v from ite_eq_left h]
      exact ((hsmall v hbw _).2).trans_le (min_le_right _ _)
    simp [g, h, hr]

end Metric

/-- Each integer-separated Polish abelian group is countable dense homogeneous. -/
theorem IntegerSeparated.cdh (H : IntegerSeparated) : CountableDenseHomogeneousSpace H.G := by
  have := IsUniformAddGroup.uniformity_countably_generated (α := H.G)
  let := UniformSpace.metricSpace H.G
  exact cdh_of_uniformExtensions (extensions (avoid H))

end TopologyByExample.OpenProblems.Resolved.CodedGroups
