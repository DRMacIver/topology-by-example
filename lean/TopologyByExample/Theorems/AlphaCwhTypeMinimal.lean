/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCwhTypePoint
public import TopologyByExample.Theorems.MinimalCompact

/-!
# Pseudonormality and small minimal closed sets

If every point specialises into a countable closed indistinguishability
class, we can shrink at the class to address covers of the closure
of a compact set or of a Lindelöf space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MinimalCompact

variable {X : Type*} [TopologicalSpace X]

/-- Closed specialisations are the singleton case. -/
theorem small_closed_points
    (pts : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    SmallClasses X := by
  intro x
  obtain ⟨p, hp, hc⟩ := pts x
  refine ⟨p, hp, ?_, ?_⟩
  · rw [hc.closure_eq]
    exact countable_singleton p
  rw [hc.closure_eq]
  rintro _ rfl
  exact Inseparable.rfl

/-- With a dispersion point one may first specialise into a finite
singleton closure. The space need not be T₀. -/
theorem small_dispersion_point [HasDispersionPoint X] : SmallClasses X := by
  intro x
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  have hex : ∃ y ∈ closure ({x} : Set X), (closure ({y} : Set X)).Finite := by
    by_cases h : closure ({x} : Set X) ⊆ {p}
    · exact ⟨x, subset_closure rfl, (finite_singleton _).subset h⟩
    obtain ⟨y, hy, hn⟩ := not_subset.mp h
    exact ⟨y, hy, ((finite_singleton y).insert p).subset
      (closure_singleton_subset_pair_of_dispersion hp hn)⟩
  obtain ⟨y, hy, hfin⟩ := hex
  obtain ⟨z, F, hz, hc, hs, hi⟩ := MinimalSeparation.minimal y hfin.isCompact
  have hsub := closure_minimal (singleton_subset_iff.mpr hz) hc
  exact ⟨z, closure_minimal (singleton_subset_iff.mpr hy) isClosed_closure (hs hz),
    hfin.countable.mono (hsub.trans hs), fun w hw ↦ hi w (hsub hw)⟩

variable [PseudonormalSpace X]

/-- Shrink inside a member of an open cover of the singleton closure. -/
private theorem shrink_cover (h : SmallClasses X) {ι : Type*} {U : ι → Set X}
    (ho : ∀ i, IsOpen (U i)) (x : X) (hx : closure ({x} : Set X) ⊆ ⋃ i, U i) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∃ i, closure V ⊆ U i := by
  obtain ⟨y, hy, hc, hi⟩ := h x
  obtain ⟨i, hyi⟩ := mem_iUnion.mp (hx hy)
  have hs : closure ({y} : Set X) ⊆ U i := fun z hz ↦ ((hi z hz).mem_open_iff (ho i)).mpr hyi
  obtain ⟨V, W, hv, hw, hvy, hW, hd⟩ := PseudonormalSpace.out hc isClosed_closure
    (ho i).isClosed_compl (disjoint_compl_right.mono_left hs)
  exact ⟨V, hv, (specializes_iff_mem_closure.mpr hy).mem_open hv (hvy (subset_closure rfl)),
    i, fun _ hz ↦ by_contra fun hn ↦ disjoint_left.mp (hd.closure_left hw) hz (hW hn)⟩

/-- A finite subcover of the compact set by the smaller neighbourhoods
gives a finite subcover of its closure by the original sets. -/
theorem closure_compact (h : SmallClasses X) {K : Set X} (hk : IsCompact K) :
    IsCompact (closure K) := by
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  choose V hv hx f hs using fun x : K ↦ shrink_cover h ho x.val
    ((closure_mono (singleton_subset_iff.mpr x.property)).trans hc)
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover V hv fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩
  refine ⟨F.image f, ?_⟩
  have hcl := closure_mono hF
  rw [Finset.closure_biUnion] at hcl
  intro y hy
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hcl hy)
  exact mem_iUnion₂.mpr ⟨f i, Finset.mem_image_of_mem f hi, hs i hyi⟩

/-- In a Lindelöf space the smaller neighbourhoods yield a locally
finite open refinement. -/
theorem para [LindelofSpace X] (h : SmallClasses X) : ParacompactSpace X := by
  apply paracompactSpace_of_finite_local_cover
  intro U ho hc x
  have hs : closure ({x} : Set X) ⊆ ⋃ i : U, i.val := by
    rw [iUnion_subtype, ← sUnion_eq_biUnion, hc]
    exact subset_univ _
  obtain ⟨V, hv, hx, i, hi⟩ := shrink_cover h (fun i : U ↦ ho _ i.property) x hs
  exact ⟨V, hv, hx, {i.val}, finite_singleton _, singleton_subset_iff.mpr i.property,
    by rwa [sUnion_singleton]⟩

/-- Use the closed specialisations supplied by the T₁⁄₂ axiom. -/
theorem para_half [LindelofSpace X] (h : THalfSpace X) : ParacompactSpace X :=
  para (small_closed_points h.closedPoint)

/-- Use a minimal closed class below each point. -/
theorem para_dispersion_point [HasDispersionPoint X] [LindelofSpace X] : ParacompactSpace X :=
  para small_dispersion_point

/-- A weakly locally compact pseudonormal T₁⁄₂ space has closed compact neighbourhoods. -/
theorem weak_half [WeaklyLocallyCompactSpace X] (h : THalfSpace X) :
    LocallyRelativelyCompactSpace X :=
  weak (small_closed_points h.closedPoint)

/-- Shrink compact neighbourhoods at the minimal closed classes. -/
theorem weak_dispersion_point [HasDispersionPoint X] [WeaklyLocallyCompactSpace X] :
    LocallyRelativelyCompactSpace X :=
  weak small_dispersion_point

end TopologyByExample.MinimalCompact
