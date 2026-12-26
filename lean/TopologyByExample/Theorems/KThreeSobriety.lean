/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.HereditarilyParacompactSober
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.K3Pairs
import TopologyByExample.Theorems.WFiltered

/-!
# Sobriety in k₃-spaces

Every subset of a Noetherian subspace has compact traces on all compact
Hausdorff subspaces, so in a k₃-space the Noetherian subspace is discrete
and therefore finite. This controls irreducible sets via hereditary
paracompactness or simultaneous neighbourhood games.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactTests.KThree

variable {X : Type*} [TopologicalSpace X]

/-- Every Noetherian subspace of a k₃-space is finite. -/
theorem finite_of_noetherian_subspace [KThree X] (S : Set X) [h : NoetherianSpace S] :
    S.Finite := by
  have : DiscreteTopology S := discreteTopology_iff_forall_isClosed.mpr fun A ↦ by
    apply isClosed_induced_iff.mpr
    refine ⟨Subtype.val '' A, KThree.out _ (fun K _ _ ↦ ?_),
      preimage_image_eq _ Subtype.val_injective⟩
    apply IsCompact.isClosed
    rw [Subtype.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_coe]
    exact (noetherianSpace_set_iff S).mp h _ fun _ hx ↦
      Subtype.coe_image_subset S A hx.1
  exact finite_coe_iff.mp finite_of_compact_of_discrete

private theorem noetherian_range {s : ℕ → X} (hs : ∀ j, Tendsto s atTop (𝓝 (s j))) :
    NoetherianSpace (range s) := by
  apply (noetherianSpace_set_iff _).mpr
  intro A ha
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  obtain ⟨j, rfl⟩ := ha hx
  choose f hf using fun y : A ↦ ha y.property
  have hi : Function.Injective f := fun a b h ↦
    Subtype.ext ((hf a).symm.trans ((congrArg s h).trans (hf b)))
  have ht : Tendsto (Subtype.val : A → X) cofinite (𝓝 (s j)) := by
    rw [← show s ∘ f = (Subtype.val : A → X) from funext hf]
    exact (hs j).comp (by rw [← Nat.cofinite_eq_atTop]; exact hi.tendsto_cofinite)
  simpa only [Subtype.range_coe, insert_eq_of_mem hx] using ht.isCompact_insert_range_of_cofinite

/-- Every k₃-space that is a W-space is sober. -/
theorem sober_of_wSpace [KThree X] [WSpace X] : SoberSpace X := by
  have : T1Space X := t1_of_three
  refine { toQuasiSober := ⟨fun {S} hS _ ↦ ?_⟩, toT0Space := inferInstance }
  obtain ⟨x, hx⟩ := hS.nonempty
  refine ⟨x, isGenericPoint_def.mpr ?_⟩
  rw [closure_singleton]
  refine (eq_singleton_iff_unique_mem.mpr ⟨hx, fun y hy ↦ ?_⟩).symm
  obtain ⟨s, -, hy', hx', hs⟩ := WSpace.simultaneous_limits hS hy hx
  have := noetherian_range hs
  have hf := finite_of_noetherian_subspace (range s)
  have he {z : X} (hz : Tendsto s atTop (𝓝 z)) : ∀ᶠ n in atTop, s n = z := by
    have h := hz.eventually (hf.sdiff.isClosed.isOpen_compl.eventually_mem
      (show z ∈ (range s \ {z})ᶜ from fun h ↦ h.2 rfl))
    exact h.mono fun n hn ↦ by_contra fun hne ↦ hn ⟨mem_range_self n, hne⟩
  obtain ⟨_, h₁, h₂⟩ := ((he hy').and (he hx')).exists
  exact h₁.symm.trans h₂

open HereditarilyParacompactSober in
/-- Every hereditarily paracompact k₃-space is sober. -/
theorem sober_of_hereditarilyParacompact [KThree X] [HereditarilyParacompactSpace X] :
    SoberSpace X := by
  have : T1Space X := t1_of_three
  refine { toQuasiSober := ⟨fun {S} hS _ ↦ ?_⟩, toT0Space := inferInstance }
  have : IrreducibleSpace S := Subtype.irreducibleSpace hS
  have : NoetherianSpace S := by
    refine (noetherianSpace_iff_opens _).mpr fun U ↦ isCompact_iff_compactSpace.mpr ?_
    have : PreirreducibleSpace U := U.isOpen.isOpenEmbedding_subtypeVal.preirreducibleSpace
    have : ParacompactSpace U :=
      (IsEmbedding.subtypeVal.homeomorphImage (U : Set S)).paracompactSpace_iff.mpr
        (HereditarilyParacompactSpace.out _)
    exact compactSpace_of_paracompact_preirreducible
  have : Finite S := (finite_of_noetherian_subspace S).to_subtype
  have : Subsingleton S := subsingleton_of_preirreducibleSpace_of_t2Space
  obtain ⟨x, hx⟩ := hS.nonempty
  exact ⟨x, isGenericPoint_def.mpr (by
    rw [closure_singleton]
    exact ((subsingleton_coe _).mp ‹Subsingleton S› |>.eq_singleton_of_mem hx).symm)⟩

end TopologyByExample.CompactTests.KThree
