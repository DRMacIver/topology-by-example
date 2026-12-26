/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Sober
public import Mathlib.Topology.Sets.Closeds

/-!
# The sobrification of a space

The points of the sobrification of a space `X` are the irreducible closed subsets of `X`, and its
open sets are the families of all irreducible closed sets that meet a given open set. It is a sober
space, and its lattice of open sets is that of `X`. So it is core-compact if `X` is core-compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Sobrification

variable (X : Type) [TopologicalSpace X]

/-- The irreducible closed subsets. -/
def Sob : Type := IrreducibleCloseds X

variable {X}

/-- The closed set of a point. -/
def Sob.toSet (C : Sob X) : Set X := IrreducibleCloseds.carrier C

theorem Sob.irred (C : Sob X) : IsIrreducible C.toSet := IrreducibleCloseds.isIrreducible' C

theorem Sob.closed (C : Sob X) : IsClosed C.toSet := IrreducibleCloseds.isClosed' C

theorem Sob.ext {C D : Sob X} (h : C.toSet = D.toSet) : C = D :=
  IrreducibleCloseds.ext h

/-- The irreducible closed sets that meet a set. -/
def hit (O : Set X) : Set (Sob X) := {C | (C.toSet ∩ O).Nonempty}

theorem hit_mono {O O' : Set X} (h : O ⊆ O') : hit O ⊆ hit O' := fun _ hC ↦
  hC.mono (inter_subset_inter_right _ h)

theorem hit_inter {O O' : Set X} (h : IsOpen O) (h' : IsOpen O') :
    hit (O ∩ O') = hit O ∩ hit O' :=
  Subset.antisymm (subset_inter (hit_mono inter_subset_left) (hit_mono inter_subset_right))
    fun C hC ↦ C.irred.isPreirreducible O O' h h' hC.1 hC.2

theorem hit_sUnion (S : Set (Set X)) : hit (⋃₀ S) = ⋃ O ∈ S, hit O := by
  ext C
  constructor
  · rintro ⟨x, hx, O, hO, hxO⟩
    exact mem_biUnion hO ⟨x, hx, hxO⟩
  · intro h
    obtain ⟨O, hO, x, hx, hxO⟩ := mem_iUnion₂.mp h
    exact ⟨x, hx, O, hO, hxO⟩

instance : TopologicalSpace (Sob X) where
  IsOpen W := ∃ O : Set X, IsOpen O ∧ W = hit O
  isOpen_univ := ⟨univ, isOpen_univ, (eq_univ_of_forall fun C ↦ by
    rw [hit, mem_ofPred_eq, inter_univ]; exact C.irred.nonempty).symm⟩
  isOpen_inter := by
    rintro _ _ ⟨O, hO, rfl⟩ ⟨O', hO', rfl⟩
    exact ⟨O ∩ O', hO.inter hO', (hit_inter hO hO').symm⟩
  isOpen_sUnion S hS := by
    refine ⟨⋃₀ {O | IsOpen O ∧ hit O ∈ S}, isOpen_sUnion fun O hO ↦ hO.1, ?_⟩
    rw [hit_sUnion]
    ext C
    constructor
    · rintro ⟨W, hW, hC⟩
      obtain ⟨O, hO, rfl⟩ := hS W hW
      exact mem_biUnion (show O ∈ {O | IsOpen O ∧ hit O ∈ S} from ⟨hO, hW⟩) hC
    · intro h
      obtain ⟨O, hO, hC⟩ := mem_iUnion₂.mp h
      exact ⟨_, hO.2, hC⟩

theorem isOpen_iff {W : Set (Sob X)} : IsOpen W ↔ ∃ O : Set X, IsOpen O ∧ W = hit O := Iff.rfl

theorem isOpen_hit {O : Set X} (h : IsOpen O) : IsOpen (hit O) := ⟨O, h, rfl⟩

/-- The closure of a point. -/
def unit (x : X) : Sob X := ⟨closure {x}, isIrreducible_singleton.closure, isClosed_closure⟩

theorem unit_mem_hit {O : Set X} (h : IsOpen O) {x : X} : unit x ∈ hit O ↔ x ∈ O := by
  constructor
  · rintro ⟨y, hy, hyO⟩
    obtain ⟨z, hzO, rfl⟩ := mem_closure_iff.mp hy O h hyO
    exact hzO
  · exact fun hx ↦ ⟨x, subset_closure rfl, hx⟩

theorem preimage_hit {O : Set X} (h : IsOpen O) : unit ⁻¹' hit O = O := by
  ext x
  exact unit_mem_hit h

theorem isInducing_unit : IsInducing (unit : X → Sob X) := by
  refine isInducing_iff_nhds.mpr fun x ↦ ?_
  ext s
  rw [Filter.mem_comap]
  constructor
  · intro hs
    obtain ⟨O, hOs, hO, hx⟩ := mem_nhds_iff.mp hs
    exact ⟨hit O, (isOpen_hit hO).mem_nhds ((unit_mem_hit hO).mpr hx),
      (preimage_hit hO).subset.trans hOs⟩
  · rintro ⟨W, hW, hs⟩
    obtain ⟨_, hOW, ⟨O, hO, rfl⟩, hx⟩ := mem_nhds_iff.mp hW
    refine Filter.mem_of_superset (hO.mem_nhds ((unit_mem_hit hO).mp hx)) ?_
    exact (preimage_hit hO).symm.subset.trans ((preimage_mono hOW).trans hs)

/-- Open sets with the same trace on the original space are equal. -/
theorem eq_of_trace {W W' : Set (Sob X)} (hW : IsOpen W) (hW' : IsOpen W')
    (h : unit ⁻¹' W = unit ⁻¹' W') : W = W' := by
  obtain ⟨O, hO, rfl⟩ := hW
  obtain ⟨O', hO', rfl⟩ := hW'
  rw [preimage_hit hO, preimage_hit hO'] at h
  rw [h]

theorem specializes_iff {C D : Sob X} : D ⤳ C ↔ C.toSet ⊆ D.toSet := by
  rw [specializes_iff_forall_open]
  constructor
  · intro h x hx
    by_contra hxD
    obtain ⟨y, hy, hy'⟩ := h _ (isOpen_hit D.closed.isOpen_compl) ⟨x, hx, hxD⟩
    exact hy' hy
  · rintro h _ ⟨O, hO, rfl⟩ hC
    exact hC.mono (inter_subset_inter_left _ h)

instance : T0Space (Sob X) :=
  ⟨fun _ _ h ↦ Sob.ext ((specializes_iff.mp h.specializes').antisymm
    (specializes_iff.mp h.specializes))⟩

instance : QuasiSober (Sob X) := by
  refine ⟨fun {S} hS hSc ↦ ?_⟩
  obtain ⟨O, hO, hSO⟩ := hSc.isOpen_compl
  have hmem (C : Sob X) : C ∈ S ↔ C.toSet ⊆ Oᶜ := by
    rw [← not_iff_not, ← mem_compl_iff, hSO, not_subset]
    simp only [hit, mem_ofPred_eq, notMem_compl_iff]
    rfl
  have hunit {x : X} (hx : x ∈ Oᶜ) : unit x ∈ S :=
    (hmem _).mpr (closure_minimal (singleton_subset_iff.mpr hx) hO.isClosed_compl)
  let D : Sob X := ⟨Oᶜ, ⟨?_, ?_⟩, hO.isClosed_compl⟩
  · refine ⟨D, ?_⟩
    ext C
    rw [← specializes_iff_mem_closure, specializes_iff, hmem]
    rfl
  · obtain ⟨C, hC⟩ := hS.nonempty
    exact C.irred.nonempty.mono ((hmem C).mp hC)
  · rintro O₁ O₂ h₁ h₂ ⟨x, hx, hx₁⟩ ⟨y, hy, hy₂⟩
    obtain ⟨C, hCS, hC₁, hC₂⟩ := hS.isPreirreducible _ _ (isOpen_hit h₁) (isOpen_hit h₂)
      ⟨_, hunit hx, (unit_mem_hit h₁).mpr hx₁⟩ ⟨_, hunit hy, (unit_mem_hit h₂).mpr hy₂⟩
    obtain ⟨z, hz, hz'⟩ := C.irred.isPreirreducible _ _ h₁ h₂ hC₁ hC₂
    exact ⟨z, (hmem C).mp hCS hz, hz'⟩

theorem coreCompactSpace [CoreCompactSpace X] : CoreCompactSpace (Sob X) := by
  refine ⟨?_⟩
  rintro _ ⟨O, hO, rfl⟩ C ⟨x, hxC, hxO⟩
  obtain ⟨V, hV, hxV, hVO, hw⟩ := CoreCompactSpace.exists_wayBelowOpen O hO x hxO
  refine ⟨hit V, isOpen_hit hV, ⟨x, hxC, hxV⟩, hit_mono hVO, fun 𝒰 h𝒰 hc ↦ ?_⟩
  obtain ⟨𝒢, h𝒢, hg, hV𝒢⟩ := exists_subset_image_finite_and.mp
    (hw ((fun W : Set (Sob X) ↦ unit ⁻¹' W) '' 𝒰)
      (by rintro _ ⟨W, hW, rfl⟩; exact (h𝒰 W hW).preimage isInducing_unit.continuous)
      (fun y hy ↦ by
        obtain ⟨W, hW, hyW⟩ := hc ((unit_mem_hit hO).mpr hy)
        exact ⟨_, ⟨W, hW, rfl⟩, hyW⟩))
  refine ⟨𝒢, h𝒢, hg, ?_⟩
  rintro D ⟨y, hyD, hyV⟩
  obtain ⟨_, ⟨W, hW, rfl⟩, hyW⟩ := hV𝒢 hyV
  refine ⟨W, hW, Specializes.mem_open ?_ (h𝒰 W (h𝒢 hW)) hyW⟩
  exact specializes_iff.mpr (closure_minimal (singleton_subset_iff.mpr hyD) D.closed)

end TopologyByExample.OpenProblems.Resolved.Sobrification
