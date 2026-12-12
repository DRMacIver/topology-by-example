/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# The finite-support obstruction in Bing's examples

A point which forces uncountably many coordinates into the support cannot be
approached from points of finite support by any linearly ordered net.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BingSupport

private theorem obstruction {X I : Type} [TopologicalSpace X] (f : X → Set I)
    (x : X) (P : Set I) (hu : ¬ P.Countable)
    (hc : x ∈ closure {y | (f y).Finite})
    (h : ∀ i ∈ P, ∀ᶠ y in 𝓝 x, i ∈ f y) :
    ¬ CountablyTightSpace X ∧ ¬ RadialSpace X := by
  constructor
  · intro ht
    obtain ⟨C, hs, hn, hx⟩ := ht.out _ _ hc
    apply hu
    refine (hn.biUnion fun y hy ↦ (show (f y).Finite from hs hy).countable).mono ?_
    intro i hi
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hx _ (h i hi)
    exact mem_biUnion hy' hy
  intro hr
  obtain ⟨S, _, _, _, hs, ht⟩ := hr.out _ _ hc
  choose b hb using fun i : P ↦ eventually_atTop.mp (ht.eventually (h i i.property))
  have hi : P.Infinite := fun hf ↦ hu hf.countable
  let e := hi.natEmbedding
  have hj : (⋃ n, f (b (e n))).Countable :=
    countable_iUnion fun n ↦ (show (f (b (e n))).Finite from hs (b (e n)).property).countable
  obtain ⟨p,hp,hn⟩ := not_subset.mp (show ¬ P ⊆ ⋃ n, f (b (e n)) from fun h ↦ hu (hj.mono h))
  let a := b ⟨p,hp⟩
  have he : range (fun n ↦ (e n).val) ⊆ f a := by
    rintro _ ⟨n,rfl⟩
    exact hb (e n) a (le_of_not_ge fun h ↦ hn (mem_iUnion.mpr ⟨n,hb ⟨p,hp⟩ _ h⟩))
  exact (infinite_range_of_injective (Subtype.val_injective.comp e.injective))
    ((show (f a).Finite from hs a.property).subset he)

private theorem lift {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (he : IsEmbedding f) (h : ¬ CountablyTightSpace X ∧ ¬ RadialSpace X) :
    ¬ CountablyTightSpace Y ∧ ¬ RadialSpace Y :=
  ⟨fun _ ↦ h.1 (CompactHausdorff.countablyTightSpace_of_embedding he),
   fun _ ↦ h.2 (CompactHausdorff.radialSpace_of_embedding he)⟩

open BingExampleG in
private theorem michael : ¬ CountablyTightSpace Michael ∧ ¬ RadialSpace Michael := by
  apply obstruction (fun y ↦ y.val.support) (mPoint 0) _ (not_countable_support_point 0)
  · apply (mem_closure_iff_nhds_basis (nhds_mPoint 0)).mpr
    intro F _
    exact ⟨truncate (point 0) F, F.finite_toSet.subset inter_subset_right,
      truncate_mem_cyl _ (Finset.Subset.refl F)⟩
  intro q hq
  filter_upwards [(nhds_mPoint 0).mem_of_mem (i := {q}) trivial] with y hy
  exact (hy q (Finset.mem_singleton_self _)).mpr hq

open BingExampleH in
private theorem exampleH : ¬ CountablyTightSpace Space ∧ ¬ RadialSpace Space := by
  classical
  apply obstruction (fun y ↦ {q | y.value q % 2 = 1}) (point 0) _
    (BingExampleG.not_countable_support_point 0)
  · apply (mem_closure_iff_nhds_basis (nhds_point 0)).mpr
    rintro ⟨F,n⟩ _
    let y : Space := ⟨fun q ↦ 2 * (n+2) + if q ∈ F then (point 0).value q else 0⟩
    refine ⟨y,F.finite_toSet.subset ?_,Or.inr ⟨fun q ↦ ?_,fun q hq ↦ ?_⟩⟩
    · intro q hq
      by_contra hn
      change y.value q % 2 = 1 at hq
      change q ∉ F at hn
      simp [y,hn] at hq
    · dsimp [y]
      omega
    · change q ∈ F at hq
      simp [y,hq,Nat.add_mod]
  intro q hq
  change (0 : ℝ) ∈ q at hq
  filter_upwards [(nhds_point 0).mem_of_mem (i := ({q},0)) trivial] with y hy
  rcases hy with he | he
  · rw [show y = point 0 from he]
    simp [point,hq]
  rw [he.2 q (Finset.mem_singleton_self _)]
  simp [point,hq]

theorem michael_not_tight : ¬ CountablyTightSpace BingExampleG.Michael :=
  michael.1

theorem michael_not_radial : ¬ RadialSpace BingExampleG.Michael :=
  michael.2

theorem g_not_tight : ¬ CountablyTightSpace BingExampleG.Space :=
  (lift IsEmbedding.subtypeVal michael).1

theorem g_not_radial : ¬ RadialSpace BingExampleG.Space :=
  (lift IsEmbedding.subtypeVal michael).2

theorem h_not_tight : ¬ CountablyTightSpace BingExampleH.Space :=
  exampleH.1

theorem h_not_radial : ¬ RadialSpace BingExampleH.Space :=
  exampleH.2

theorem arc_not_tight : ¬ CountablyTightSpace BingHArcSpace :=
  (lift CompleteArcSpace.isClosedEmbedding_vertex.isEmbedding exampleH).1

theorem arc_not_radial : ¬ RadialSpace BingHArcSpace :=
  (lift CompleteArcSpace.isClosedEmbedding_vertex.isEmbedding exampleH).2

theorem bernstein_not_tight : ¬ CountablyTightSpace BingHBernsteinSpace :=
  (lift CompleteBernsteinSpace.isClosedEmbedding_vertex.isEmbedding exampleH).1

theorem bernstein_not_radial : ¬ RadialSpace BingHBernsteinSpace :=
  (lift CompleteBernsteinSpace.isClosedEmbedding_vertex.isEmbedding exampleH).2

theorem bouquet_not_tight : ¬ CountablyTightSpace KnasterBingHBouquet :=
  (lift KnasterDowkerBouquet.isClosedEmbedding_base.isEmbedding exampleH).1

theorem bouquet_not_radial : ¬ RadialSpace KnasterBingHBouquet :=
  (lift KnasterDowkerBouquet.isClosedEmbedding_base.isEmbedding exampleH).2

theorem bridge_not_tight : ¬ CountablyTightSpace BridgeProfiles.BingH :=
  (lift BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding exampleH).1

end TopologyByExample.BingSupport
