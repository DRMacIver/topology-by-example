/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeExtend
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.UrysohnsLemma

/-!
# The Ivanovskiĭ–Kuz'minov theorem

A compact Hausdorff group has a separating family of maps into metric spaces
whose partial projections are open. The preceding extension argument gives a
Cantor cube presentation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set

namespace TopologyByExample.Alpha.CompactGroup

universe u

variable {ι G : Type u} [TopologicalSpace G] [CompactSpace G] [T2Space G]

/-- A separating family of metric coordinates with open partial projections
presents a compact Hausdorff space as a dyadic compactum. -/
theorem dyadic_of_open_projections [Nonempty G] {Y : Type*} [MetricSpace Y] [CompleteSpace Y]
    (v : ι → C(G, Y)) (hv : OpenProjections v)
    (hsep : ∀ x y, (∀ i, v i x = v i y) → x = y) : DyadicSpace G := by
  obtain ⟨A, ha, hmax⟩ := maximal_presentation v
  have hall (i : ι) : i ∈ Prod.fst '' A := by
    by_contra hi
    obtain ⟨f, hf⟩ := extend hv ha i hi
    exact hi ⟨(i, f), hmax _ hf (subset_insert _ _) (mem_insert _ _), rfl⟩
  choose f hf using ha.valid
  have uniq (z) (x) (h : Matches v A z x) : f z = x := by
    apply hsep
    intro i
    obtain ⟨p, hp, rfl⟩ := hall i
    exact (hf z p hp).symm.trans (h p hp)
  have hc : Continuous f := by
    refine continuous_iff_isClosed.mpr fun U hu ↦ ?_
    let S := {p : Cube ι × G | Matches v A p.1 p.2} ∩ Prod.snd ⁻¹' U
    have hs : IsClosed S := (matches_closed v A).inter (hu.preimage continuous_snd)
    convert isClosedMap_fst_of_compactSpace _ hs using 1
    ext z
    constructor
    · exact fun h ↦ ⟨(z, f z), ⟨hf z, h⟩, rfl⟩
    · rintro ⟨⟨_, x⟩, ⟨hx, hu⟩, rfl⟩
      rw [mem_preimage, uniq _ x hx]
      exact hu
  refine ⟨inferInstance, inferInstance, .inr ⟨ι × ℕ,
    fun z ↦ f (fun i n ↦ z (i, n)), hc.comp ?_, ?_⟩⟩
  · exact continuous_pi fun i ↦ continuous_pi fun n ↦ continuous_apply (i, n)
  · intro x
    obtain ⟨z, hz⟩ := ha.onto x
    exact ⟨fun p ↦ z p.1 p.2, uniq z x hz⟩

variable [Group G] [IsTopologicalGroup G]

private def translates (i : C(G, ℝ)) : C(G, C(G, ℝ)) :=
  (⟨fun p : G × G ↦ i (p.2 * p.1),
    i.continuous.comp (continuous_snd.mul continuous_fst)⟩ : C(G × G, ℝ)).curry

omit [T2Space G] in
private theorem translates_open : OpenProjections (translates (G := G)) := by
  intro I U hu
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro x ⟨y, hy, hxy⟩
  have hc : Continuous fun z : G ↦ z * x⁻¹ * y :=
    (continuous_id.mul continuous_const).mul continuous_const
  filter_upwards [hc.continuousAt.preimage_mem_nhds
    (hu.mem_nhds (show x * x⁻¹ * y ∈ U by simpa using hy))] with z hz
  refine ⟨_, hz, fun i hi ↦ ?_⟩
  ext w
  have he := DFunLike.congr_fun (hxy i hi) (w * z * x⁻¹)
  change i (w * z * x⁻¹ * x) = i (w * z * x⁻¹ * y) at he
  change i (w * z) = i (w * (z * x⁻¹ * y))
  simpa [mul_assoc] using he

/-- The Ivanovskiĭ–Kuz'minov theorem. Every compact Hausdorff topological group is dyadic. -/
theorem dyadic : DyadicSpace G := by
  apply dyadic_of_open_projections translates translates_open
  intro x y hxy
  by_contra hne
  obtain ⟨f, hx, hy, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
    (disjoint_singleton.mpr hne)
  have hf := DFunLike.congr_fun (hxy f) (1 : G)
  change f (1 * x) = f (1 * y) at hf
  simp only [one_mul, hx (mem_singleton x), hy (mem_singleton y)] at hf
  exact zero_ne_one hf

/-- A compact Hausdorff space admitting a topological group structure is dyadic. -/
theorem dyadic_of_admits {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [AdmitsTopologicalGroupStructure X] : DyadicSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact dyadic

end TopologyByExample.Alpha.CompactGroup
