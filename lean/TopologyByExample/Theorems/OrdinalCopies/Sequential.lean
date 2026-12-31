/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Coherent
public import TopologyByExample.Theorems.OrdinalCopies.Lifting

/-!
# Coherent countable-dimensional compactly generated spaces under PFA

Starting with an ordinal family selected from a nonclosed preimage, thin
to a club on which the images form a right-separated family. Its bounded
closed intervals have compact images with closed saturation. Countable
tightness therefore puts every adherent point in the saturation of the
family, contradicting the prescribed avoidance of earlier classes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory
open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X]

variable [CompactlyGeneratedSpace X] [CountablyTightSpace X] [R0Space X]
  [CoherentSpace X]

private theorem FromBelow.all_closed {E : Set OmegaOne} {S : Set E} (hs : IsClub S)
    {u : S → X} (h : FromBelow u) (hr : SeparatedToRight u) (he : IsCofinal E) :
    IsClosed (saturation (range u)) := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨B, hb, hc, hbx⟩ := CountablyTightSpace.out _ _ hx
  have := hc.to_subtype
  choose t ht he' using fun b : B ↦ mem_saturation_iff.mp (hb b.property)
  choose g hg using ht
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable
    (countable_range fun b ↦ (g b).val.val)
  obtain ⟨i, hi, hdi⟩ := he d
  obtain ⟨j, hj, hij⟩ := hs.isCofinal ⟨i, hi⟩
  let l : S := ⟨j, hj⟩
  have hsub : B ⊆ saturation (u '' Iic l) := by
    intro b h
    let b' : B := ⟨b, h⟩
    have hj' : g b' ≤ l := (hd (mem_range_self b')).trans (hdi.trans hij)
    exact mem_saturation_iff.mpr ⟨t b', ⟨g b', hj', hg b'⟩, he' b'⟩
  obtain ⟨t, ht, htx⟩ := mem_saturation_iff.mp
    (closure_minimal hsub (hr.closed_saturation (h.isCompact_image l)) hbx)
  exact mem_saturation_iff.mpr ⟨t, image_subset_range u _ ht, htx⟩

/-- Under PFA with continuum ℵ₂, coherent countable-dimensional
compactly generated R₀ spaces of countable tightness are sequential. -/
theorem sequential_coherent [CountableDimensionalSpace X]
    (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) :
    SequentialSpace X := by
  classical
  refine ⟨fun A ha ↦ CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦ ?_⟩
  by_contra hn
  obtain ⟨z, hz, hza⟩ := not_subset.mp (mt isClosed_of_closure_subset hn)
  let H := g ⁻¹' A
  have step (y : K) : ∃ V ∈ 𝓝 z, IsClosed V ∧ (y ∈ H → ∀ b ∈ V, g b ∉ closure {g y}) := by
    by_cases hy : y ∈ H
    · have hm : z ∈ g ⁻¹' (closure ({g y} : Set X))ᶜ := fun h ↦ hza
        (ha (x := fun _ ↦ g y) (fun _ ↦ hy)
          (tendsto_const_nhds.mono_right (specializes_iff_mem_closure.mpr h)))
      obtain ⟨V, hv, hv', hsub⟩ := exists_mem_nhds_isClosed_subset
        ((isClosed_closure.isOpen_compl.preimage hg).mem_nhds hm)
      exact ⟨V, hv, hv', fun _ _ h ↦ hsub h⟩
    exact ⟨univ, univ_mem, isClosed_univ, fun h ↦ (hy h).elim⟩
  choose V hv hvc ha' using step
  have hw (t : Finset K) : ∃ b ∈ H, ∀ y ∈ t, y ∈ H → b ∈ V y := by
    obtain ⟨b, hb, hm⟩ := mem_closure_iff_nhds.mp hz (⋂ i ∈ t, V i)
      ((biInter_mem t.finite_toSet).mpr fun i _ ↦ hv i)
    exact ⟨b, hm, fun y hy _ ↦ mem_iInter₂.mp hb y hy⟩
  have hd : DimensionBound X := Or.inr inferInstance
  obtain ⟨E, he, u, hu, hb, hv⟩ := ordinal_selection hp hg
    (fun _ ↦ selector hd hp hc hg ha) V (fun _ _ ↦ hvc _) ha' hw
  obtain ⟨S, hs, hbs, hr⟩ := hb.right_separated he fun i j hij he ↦
    ha' _ (hu i) _ (hv i j hij) (specializes_iff_mem_closure.mp he.specializes)
  have := he.nonempty.to_subtype
  have := he.noMaxOrder
  have := hs.nonempty.to_subtype
  have := hs.isCofinal.noMaxOrder
  let v (i : S) := u i.val
  obtain ⟨b, _, hcl⟩ := isCompact_univ.exists_mapClusterPt
    (u := v) (f := atTop) (le_principal_iff.mpr univ_mem)
  have hm : g b ∈ saturation (range (g ∘ v)) :=
    ((hbs.all_closed hs hr he).preimage hg).mem_of_mapClusterPt hcl
      (Eventually.of_forall fun i ↦ subset_saturation _ (mem_range_self i))
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_saturation_iff.mp hm
  have hbi : b ∈ V (v i) := (hvc _).mem_of_mapClusterPt hcl
    ((eventually_gt_atTop i).mono fun j hj ↦ hv _ _ hj)
  exact ha' _ (hu _) _ hbi (specLE_iff_specializes.mp hi).symm.mem_closure

end TopologyByExample.OrdinalCopies
