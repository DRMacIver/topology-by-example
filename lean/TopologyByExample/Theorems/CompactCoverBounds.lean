/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGameBounds
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.FiniteClosedSpecialisations
public import TopologyByExample.Theorems.FiniteDimensionalFilterLimits
import TopologyByExample.Theorems.GDeltaProperties
import all TopologyByExample.Theorems.ParameterizedHL.CompactEscape
import all TopologyByExample.ForbiddenTriples.Games

/-!
# Compact bounds from compact sets of limits

If every nontrivial filter has a compact set of limits with Lindelöf complement,
positive selection for compact traces in a k-Menger space forces compact bounds
on relatively compact sets. In finite dimension we apply this to spaces with
Gδ points and to hereditarily Lindelöf spaces with compact point closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoverGames.CompactBounds

open ParameterizedHL TailDimension

variable {X : Type*} [TopologicalSpace X]

private theorem countable_complement {F : Filter X} [F.NeBot]
    (hl : IsLindelof {x : X | ¬ F ≤ 𝓝 x}) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ V n ∉ F) ∧
      {x : X | ¬ F ≤ 𝓝 x} ⊆ ⋃ n, V n := by
  let W := {V : Set X | IsOpen V ∧ V ∉ F}
  have hc : {x : X | ¬ F ≤ 𝓝 x} ⊆ ⋃ V ∈ W, V := by
    intro x hx
    by_contra hn
    apply hx
    intro A ha
    obtain ⟨V, hs, ho, hv⟩ := mem_nhds_iff.mp ha
    exact mem_of_superset (show V ∈ F from by_contra fun h ↦
      hn (mem_biUnion ⟨ho, h⟩ hv)) hs
  obtain ⟨S, hs, hsc, hcov⟩ := hl.elim_countable_subcover_image
    (b := W) (c := id) (fun _ h ↦ h.1) hc
  have hem : ∅ ∈ W := by
    refine ⟨isOpen_empty, fun he ↦ ?_⟩
    exact Filter.empty_notMem F he
  obtain ⟨V, he⟩ := (hsc.insert ∅).exists_eq_range (insert_nonempty ..)
  refine ⟨V, fun n ↦ insert_subset hem hs ?_, fun x hx ↦ ?_⟩
  · rw [he]
    exact mem_range_self n
  obtain ⟨U, hu, hux⟩ := mem_iUnion₂.mp (hcov hx)
  obtain ⟨n, rfl⟩ : U ∈ range V := he ▸ mem_insert_of_mem _ hu
  exact mem_iUnion.mpr ⟨n, hux⟩

/-- Compact sets of limits with Lindelöf complements suffice for compact bounds
on relatively compact subsets of a k-Menger space. -/
theorem of_compact_limits (h : Wins .compact .fin .sequence X)
    (hl : ∀ F : Filter X, F.NeBot → IsCompact {x : X | F ≤ 𝓝 x} ∧
      IsLindelof {x : X | ¬ F ≤ 𝓝 x}) : CompactBounds X := by
  intro B hb
  refine compact_of_sequence_bounds h.countable fun f hf ↦ ?_
  by_contra hn
  have hp : univ ∉ compactTraces f := by
    rintro ⟨K, hk, hs⟩
    exact hn ⟨K, hk, by rwa [image_univ] at hs⟩
  obtain ⟨p, -, -, hpos⟩ := (diagonal_of_compact_traces f h).support hp
  let F := Filter.map f (p : Filter ℕ)
  obtain ⟨hk, hc⟩ := hl F (by unfold F; infer_instance)
  obtain ⟨V, hv, hcov⟩ := countable_complement hc
  let P (n : ℕ) := ⋂ i ∈ Iic n, (f ⁻¹' V i)ᶜ
  have hP (n) : P n ∈ p := (biInter_mem (finite_Iic n)).mpr
    fun i _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hv i).2
  obtain ⟨g, hg, hbad⟩ := compactTraces.select_of_kMenger h P fun n ↦ hpos _ (hP n)
  obtain ⟨U, hu, hsub, hi⟩ := miss_compact hbad hk
  let D := {n ∈ range g | f n ∉ U}
  let W := insert U (range V)
  have ho (A) (ha : A ∈ W) : IsOpen A := by
    rcases ha with rfl | ⟨i, rfl⟩
    · exact hu
    exact (hv i).1
  have hW : univ ⊆ ⋃₀ W := by
    intro x _
    by_cases hx : F ≤ 𝓝 x
    · exact mem_sUnion.mpr ⟨U, mem_insert .., hsub hx⟩
    obtain ⟨i, hxi⟩ := mem_iUnion.mp (hcov hx)
    exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_range_self i), hxi⟩
  have hfin (A) (ha : A ∈ W) : {n ∈ D | f n ∈ A}.Finite := by
    rcases ha with rfl | ⟨i, rfl⟩
    · exact finite_empty.subset fun _ hh ↦ (hh.1.2 hh.2).elim
    refine ((finite_Iic i).image g).subset ?_
    rintro _ ⟨⟨⟨n, rfl⟩, -⟩, hn⟩
    exact mem_image_of_mem _ (mem_Iic.mpr (le_of_not_gt fun hlt ↦
      mem_iInter₂.mp (hg n) i (mem_Iic.mpr hlt.le) hn))
  obtain ⟨S, hs, hsfin, hsB⟩ := hb.2 W ho hW
  apply hi
  refine (hsfin.biUnion (t := fun A ↦ {n ∈ D | f n ∈ A}) fun A ha ↦
    hfin A (hs ha)).subset fun n hnd ↦ ?_
  obtain ⟨A, ha, hna⟩ := mem_sUnion.mp (hsB (hf n))
  exact mem_biUnion ha ⟨hnd, hna⟩

variable [FiniteDimensionalSpace X]

/-- Finite-dimensional k-Menger spaces with Gδ points have compact bounds. -/
theorem finiteDimensional_gdelta (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : CompactBounds X := by
  have : T1Space X := t1Space_of_gdeltaPoints hg
  have : LindelofSpace X := menger_lindelof h.point_finite
  apply of_compact_limits h
  intro F hF
  let L := {x : X | F ≤ 𝓝 x}
  have hf : L.Finite := finite_limits F
  have he : IsGδ L := by
    simpa using IsGδ.biUnion hf (f := fun x ↦ ({x} : Set X)) (fun x _ ↦ hg x)
  refine ⟨hf.isCompact, ?_⟩
  change IsLindelof Lᶜ
  obtain ⟨V, ho, hv⟩ := he.eq_iInter_nat
  rw [hv, compl_iInter]
  exact isLindelof_iUnion fun i ↦ (ho i).isClosed_compl.isLindelof

/-- Compact bounds give a compact cover from a relatively compact cover. -/
theorem sigma_finiteDimensional_gdelta [SigmaRelative X] (h : Wins .compact .fin .sequence X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : SigmaCompactSpace X :=
  (finiteDimensional_gdelta h hg).sigma

variable [HereditarilyLindelofSpace X]

/-- Compact point closures and hereditary Lindelöfness suffice in finite dimension. -/
theorem finiteDimensional_hereditarilyLindelof (h : Wins .compact .fin .sequence X)
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) : CompactBounds X :=
  of_compact_limits h fun F _ ↦
    ⟨compact_limits hp F, HereditarilyLindelofSpace.isLindelof _⟩

variable [SigmaRelative X]

/-- Countable metacompactness makes each point closure countably compact. -/
theorem sigma_finiteDimensional_countablyMetacompact [CountablyMetacompactSpace X]
    (h : Wins .compact .fin .sequence X) : SigmaCompactSpace X :=
  (finiteDimensional_hereditarilyLindelof h fun x ↦
    (isCountablyCompact_closure_singleton_of_countablyMetacompact x).isCompact).sigma

/-- In an R₀ space all points of a point closure are indistinguishable. -/
theorem sigma_finiteDimensional_r0 [R0Space X]
    (h : Wins .compact .fin .sequence X) : SigmaCompactSpace X :=
  (finiteDimensional_hereditarilyLindelof h fun _ ↦ isCompact_closure_singleton).sigma

/-- The closed specialisations in a D-space give compact point closures. -/
theorem sigma_finiteDimensional_dSpace (hd : VanDouwenDSpace X)
    (h : Wins .compact .fin .sequence X) : SigmaCompactSpace X := by
  obtain ⟨d, hdim⟩ := FiniteDimensionalSpace.out (X := X)
  exact (finiteDimensional_hereditarilyLindelof h
    (compact_singleton_of_closed_specializations hdim
      (ForbiddenTriples.closed_specialization X hd))).sigma

end TopologyByExample.CoverGames.CompactBounds
