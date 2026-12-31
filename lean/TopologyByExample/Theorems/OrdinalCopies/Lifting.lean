/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Small
public import TopologyByExample.Theorems.OrdinalCopies.Selection

/-!
# Lifting a failure of closedness to an ordinal sequence

When a preimage is not closed, points in the preimage can be selected
along the first uncountable ordinal. Their images are continuous from
below. Each image point has a closed preimage of its specialization
class, and the tails are put outside a neighbourhood of that preimage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

open Cardinal hiding univ

universe u

variable {K X : Type u} [TopologicalSpace K] [TopologicalSpace X]
variable {H : Set K} {g : K → X}

private theorem family_centered {Y : Type} [TopologicalSpace Y] (V : Y → Set Y)
    (h : ∀ t : Finset Y, ∃ z, ∀ i ∈ t, z ∈ V i) : Centered (range V) := by
  classical
  intro C hc hf
  have := hf.fintype
  choose i hi using fun a : C ↦ hc a.property
  obtain ⟨z, hz⟩ := h (Finset.univ.image i)
  refine ⟨z, mem_iInter₂.mpr fun A ha ↦ subset_omegaCl _ ?_⟩
  change z ∈ (⟨A, ha⟩ : C).val
  rw [← hi ⟨A, ha⟩]
  exact hz _ (Finset.mem_image_of_mem i (Finset.mem_univ (⟨A, ha⟩ : C)))

theorem ordinal_selection (hp : PFA) (hg : Continuous g)
    (ht : Within H (fun y z ↦ Inseparable (g y) (g z))) (V : K → Set K)
    (hv : ∀ y ∈ H, IsClosed (V y))
    (ha : ∀ y ∈ H, ∀ z ∈ V y, g z ∉ closure {g y})
    (hw : ∀ t : Finset K, ∃ z ∈ H, ∀ y ∈ t, y ∈ H → z ∈ V y) :
    ∃ E : Set OmegaOne, IsCofinal E ∧ ∃ u : E → K, (∀ i, u i ∈ H) ∧ FromBelow (g ∘ u) ∧
      ∀ i, ∀ j > i, u j ∈ V (u i) := by
  classical
  obtain ⟨S, hs, hsmall, hst, hsw⟩ := close_off ht V hw
  let i := (equivShrink S).symm
  let Y := Shrink.{0} S
  let e : Y → K := fun y ↦ (i y).val
  let : TopologicalSpace Y := TopologicalSpace.induced e inferInstance
  have he : IsEmbedding e := IsEmbedding.induced (Subtype.val_injective.comp i.injective)
  have hes : range e = S :=
    Subset.antisymm (range_subset_iff.mpr fun y ↦ (i y).property) (fun x hx ↦
      ⟨i.symm ⟨x, hx⟩, congrArg Subtype.val (i.apply_symm_apply ⟨x, hx⟩)⟩)
  have mem (y) := hs (hes.subset (mem_range_self y))
  let W (y : Y) := e ⁻¹' V (e y)
  have hW (y) : IsClosed (W y) := (hv _ (mem y)).preimage he.continuous
  have hbad (t : Finset Y) : ∃ z, ∀ y ∈ t, z ∈ W y := by
    obtain ⟨x, hx, hh⟩ := hsw (t.image e) (by
      intro a ha
      obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp (show a ∈ t.image e from ha)
      exact (i y).property)
    obtain ⟨z, rfl⟩ := hes.symm.subset hx
    exact ⟨z, fun y hy ↦ hh _ (Finset.mem_image_of_mem e hy)⟩
  have tests := hst.transfer he hes
  have := countablyCompact_of_tests tests
  have hn (y) : y ∉ closure (W y) := by
    rw [(hW y).closure_eq]
    exact fun h ↦ ha _ (mem y) _ h (subset_closure rfl)
  obtain ⟨D, _, hrel, haw⟩ := guide_exists tests (family_centered W hbad) W
    (fun _ ↦ mem_range_self _) hn
  obtain ⟨E, hE, v, hvf, hsep, _⟩ := D.selection hp (F := fun _ ↦ D.test ∅)
    (fun _ ↦ D.test_mem _) (hg.comp he.continuous) (by rw [hrel]; exact fun _ _ h ↦ h)
  refine ⟨E, hE, e ∘ v, fun _ ↦ mem _, hvf, fun i j hij ↦ ?_⟩
  have hm := hsep i j hij
  rw [haw, (hW _).closure_eq] at hm
  exact hm

/-- A selection when a closure point is separated from all the
individual point images. -/
theorem lifting_of_trace [RegularSpace K] (hp : PFA) (hg : Continuous g)
    (ht : Within H (fun y z ↦ Inseparable (g y) (g z))) {z : K} (hz : z ∈ closure H)
    (hzA : ∀ y ∈ H, g z ∉ closure {g y}) :
    ∃ E : Set OmegaOne, IsCofinal E ∧ ∃ u : E → K, (∀ i, u i ∈ H) ∧ FromBelow (g ∘ u) ∧
      ∀ z, MapClusterPt z atTop u → ∀ i, g z ∉ closure {g (u i)} := by
  classical
  have step (y : K) : ∃ V ∈ 𝓝 z, IsClosed V ∧ (y ∈ H → ∀ b ∈ V, g b ∉ closure {g y}) := by
    by_cases hy : y ∈ H
    · have hm : z ∈ g ⁻¹' (closure ({g y} : Set X))ᶜ := by
        exact hzA y hy
      obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset
        ((isClosed_closure.isOpen_compl.preimage hg).mem_nhds hm)
      exact ⟨V, hv, hc, fun _ _ h ↦ hs h⟩
    exact ⟨univ, univ_mem, isClosed_univ, fun h ↦ (hy h).elim⟩
  choose V hv hvc hs using step
  have hw (t : Finset K) : ∃ b ∈ H, ∀ y ∈ t, y ∈ H → b ∈ V y := by
    obtain ⟨b, hb, hm⟩ := mem_closure_iff_nhds.mp hz (⋂ i ∈ t, V i)
      ((biInter_mem t.finite_toSet).mpr fun i _ ↦ hv i)
    exact ⟨b, hm, fun y hy _ ↦ mem_iInter₂.mp hb y hy⟩
  obtain ⟨E, hE, u, hu, hbelow, hsep⟩ := ordinal_selection hp hg
    ht V (fun _ _ ↦ hvc _) hs hw
  have := hE.noMaxOrder
  refine ⟨E, hE, u, hu, hbelow, fun b hb i ↦ hs _ (hu i) b ?_⟩
  exact (hvc _).mem_of_mapClusterPt hb ((eventually_gt_atTop i).mono (hsep i))

/-- The preimage of a sequentially closed set, if not closed, yields
a continuous-from-below family with every image point avoided by the
images of the cluster points of the tails. -/
theorem lifting [CompactSpace K] [T2Space K] [CountablyTightSpace X] [R0Space X]
    (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (hg : Continuous g) {A : Set X} (ha : IsSeqClosed A) (hn : ¬IsClosed (g ⁻¹' A)) :
    ∃ E : Set OmegaOne, IsCofinal E ∧ ∃ u : E → K, (∀ i, g (u i) ∈ A) ∧ FromBelow (g ∘ u) ∧
      ∀ z, MapClusterPt z atTop u → ∀ i, g z ∉ closure {g (u i)} := by
  classical
  obtain ⟨z, hz, hzA⟩ := not_subset.mp (fun hs ↦ hn (isClosed_of_closure_subset hs))
  refine lifting_of_trace hp hg (fun _ ↦ selector hd hp hc hg ha) hz ?_
  intro y hy h
  exact hzA (ha (x := fun _ ↦ g y) (fun _ ↦ hy)
    (tendsto_const_nhds.mono_right (specializes_iff_mem_closure.mpr h)))

end TopologyByExample.OrdinalCopies
