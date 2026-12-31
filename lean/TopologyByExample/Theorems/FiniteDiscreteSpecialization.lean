/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.FiniteDiscreteSubspaces
public import TopologyByExample.Theorems.WellFilteredGenericPoints
import Mathlib.Order.Filter.Finite
import Mathlib.Order.OrderIsoNat

/-!
# Chain conditions and generic points from finite discrete subspaces

When all discrete subspaces are finite, symmetry of specialisation forces the
ascending chain condition on opens and scatteredness forces the descending
chain condition. In a well-filtered space the first criterion applies to the
maximal points in a closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NoInfiniteDiscreteSubspace

variable {X : Type*} [TopologicalSpace X] [h : NoInfiniteDiscreteSubspace X]

/-- Symmetry of specialisation excludes the strict chain arising from a failure
of Noetherianity. -/
theorem noetherian_of_r0 [R0Space X] : NoetherianSpace X := by
  by_contra hn
  obtain ⟨g, hg⟩ := exists_specializes_chain hn
  obtain ⟨h₁, h₂⟩ := hg 0 1 Nat.zero_lt_one
  exact h₂ h₁.symm

/-- In a scattered space every nonempty open trace contains a relatively
isolated point. Finitely many such points suffice to detect all open traces. -/
theorem artinian_of_scattered [ScatteredSpace X] : ArtinianSpace X := by
  change WellFoundedLT (Opens X)
  rw [WellFoundedLT, RelEmbedding.wellFounded_iff_isEmpty]
  refine ⟨fun a ↦ ?_⟩
  let U : ℕ → Opens X := fun n ↦ a n
  have hu : StrictAnti U := fun _ _ hlt ↦ a.map_rel_iff.2 hlt
  choose f hf hnot using fun n ↦
    Set.not_subset.mp (show ¬ (U n : Set X) ⊆ U (n + 1) from (hu n.lt_succ_self).not_ge)
  let D := {x ∈ range f | ∃ V ∈ 𝓝 x, V ∩ range f ⊆ {x}}
  have hd : D.Finite := by
    apply h.out
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    obtain ⟨V, hv, hs⟩ := hx.2
    obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hv
    exact ⟨W, ho, Subset.antisymm (fun _ hy ↦ hs ⟨hw hy.1, hy.2.1⟩)
      (singleton_subset_iff.mpr ⟨hxw, hx⟩)⟩
  have hout : ∀ᶠ n in atTop, ∀ x ∈ D, x ∉ U n := by
    apply hd.eventually_all.mpr
    rintro _ ⟨⟨m, rfl⟩, _⟩
    exact (eventually_ge_atTop (m + 1)).mono fun n hn hx ↦ hnot m (hu.antitone hn hx)
  obtain ⟨n, hn⟩ := hout.exists
  have hne : (range f ∩ (U n : Set X)).Nonempty := ⟨f n, mem_range_self _, hf n⟩
  obtain ⟨x, ⟨hx, hx'⟩, V, hv, hs⟩ := ScatteredSpace.exists_isolated hne
  exact hn x ⟨hx, V ∩ (U n : Set X), inter_mem hv ((U n).isOpen.mem_nhds hx'),
    fun _ hy ↦ hs ⟨hy.1.1, hy.2, hy.1.2⟩⟩ hx'

/-- The maximal points in a closed set form a dense R₀ subspace, hence
a Noetherian one. Well-filteredness then gives a generic point. -/
theorem quasiSober_of_wellFiltered [WellFilteredSpace X] : QuasiSober X := by
  constructor
  intro F hirr hF
  let M := {x ∈ F | ∀ y ∈ F, y ⤳ x → x ⤳ y}
  have : R0Space M := by
    refine ⟨⟨fun x y hxy ↦ ?_⟩⟩
    exact (subtype_specializes_iff _ _).mpr
      (y.property.2 x x.property.1 ((subtype_specializes_iff _ _).mp hxy))
  have : NoInfiniteDiscreteSubspace M := of_embedding IsEmbedding.subtypeVal
  have : NoetherianSpace M := noetherian_of_r0
  refine WellFilteredSpace.genericPoint_of_dense_noetherian hirr hF
    (M := M) (fun _ hx ↦ hx.1) ?_
  intro x hx
  obtain ⟨y, hy, hyx, hmax⟩ := WellFilteredSpace.exists_maximal_above hF hx
  exact closure_mono (singleton_subset_iff.mpr (show y ∈ M from ⟨hy, hmax⟩))
    (specializes_iff_mem_closure.mp hyx)

end TopologyByExample.NoInfiniteDiscreteSubspace
