/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallCardinalityPathDisconnected
public import TopologyByExample.Theorems.ArcConnectedObstructions
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PiKSpaces
public import TopologyByExample.Theorems.SierpinskiContinuum

/-!
# Paths and sequences under local separation conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x y : X}

private theorem erase (p : Path x y) (hxy : x ≠ y)
    (hR : IsClosed {t : unitInterval × unitInterval | p t.1 = p t.2}) :
    ∃ r : Path x y, Function.Injective r := by
  let s := Setoid.ker (p : unitInterval → X)
  let Q := Quotient s
  let π : unitInterval → Q := Quotient.mk s
  let f : Q → X := Quotient.lift (p : unitInterval → X) fun _ _ h ↦ h
  have hf : Continuous f := Continuous.quotient_lift p.continuous _
  have hi : Function.Injective f := by
    intro a b hab
    refine Quotient.inductionOn₂ a b (fun _ _ h ↦ ?_) hab
    exact Quotient.sound h
  have : T2Space Q := SatH.t2Space_of_isClosed_coincidence hR
  let q : Path (π 0) (π 1) := ⟨⟨π, continuous_quotient_mk'⟩, rfl, rfl⟩
  have hne : π 0 ≠ π 1 := fun e ↦ hxy
    (p.source.symm.trans ((show p 0 = p 1 from Quotient.exact e).trans p.target))
  obtain ⟨r, hr, -⟩ := PathLoopErasure.path_contains_injective q hne
  exact ⟨(r.map hf).cast p.source.symm p.target.symm, hi.comp hr⟩

/-- Unique limits suffice to erase loops in paths. -/
theorem arc_of_us [PathPreconnectedSpace X] [UniqueSequentialLimitsSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  exact erase p hxy (SatH.isClosed_coincidence_of_uniqueSequentialLimits p.continuous)

private theorem erase_weak [WeakHausdorffSpace X] (p : Path x y) (hxy : x ≠ y) :
    ∃ r : Path x y, Function.Injective r := by
  have : T2Space (range p) := CompactTests.t2_range_of_weakHausdorff p.continuous
  have hc := p.continuous.rangeFactorization
  apply erase p hxy
  simpa only [Function.comp_apply, Set.rangeFactorization, Subtype.mk.injEq] using
    isClosed_eq (hc.comp continuous_fst) (hc.comp continuous_snd)

/-- In a weak Hausdorff space an injective path embeds its domain. -/
theorem embedded_of_weak [PathPreconnectedSpace X] [WeakHausdorffSpace X] :
    ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  obtain ⟨r, hr⟩ := erase_weak p hxy
  exact ⟨r, (IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨r.continuous, hr, WeakHausdorffSpace.isClosedMap r.continuous⟩).isEmbedding⟩

/-- A weak Hausdorff Rothberger space has only constant paths. -/
theorem no_paths_rothberger (h : CoverGames.Wins .point .one .sequence X)
    [WeakHausdorffSpace X] : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  by_contra hxy
  obtain ⟨r, hr⟩ := erase_weak p hxy
  exact SatI.no_injective_path r hr h

/-- Take path components inside Hausdorff neighbourhoods. -/
theorem local_embedded [LocallyPathConnectedSpace X] [LocallyHausdorffSpace X] :
    LocallyArcConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp hs
  let V := pathComponentIn (U ∩ W) x
  have hV : IsPathConnected V := isPathConnected_pathComponentIn ⟨hx, hxw⟩
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hV
  have hvs : V ⊆ s := pathComponentIn_subset.trans (inter_subset_right.trans hw)
  have : T2Space V := (IsEmbedding.inclusion hvs).t2Space
  have : InjectivelyPathConnectedSpace V := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact ⟨V, (hU.inter hwo).pathComponentIn x, mem_pathComponentIn_self ⟨hx, hxw⟩,
    pathComponentIn_subset.trans inter_subset_left, EmbeddedArcs.of_arc⟩

/-- Local Hausdorffness suffices to rule out nontrivial convergent sequences. -/
theorem seq_of_local_ed [ExtremallyDisconnected X] [LocallyHausdorffSpace X] :
    SequentiallyDiscreteSpace X := by
  refine ⟨fun u x hu ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp hs
  have : T2Space W := (IsEmbedding.inclusion hw).t2Space
  have : ExtremallyDisconnected W :=
    ExtremallyDisconnected.of_isOpenEmbedding hwo.isOpenEmbedding_subtypeVal
  have : SequentiallyDiscreteSpace W := SequentiallyDiscreteSpace.of_extremallyDisconnected
  by_contra hne
  rw [not_eventually] at hne
  obtain ⟨φ, hφ, ha⟩ := extraction_of_frequently_atTop
    (hne.and_eventually (hu.eventually (hwo.mem_nhds hxw)))
  let v : ℕ → W := fun n ↦ ⟨u (φ n), (ha n).2⟩
  have hv : Tendsto v atTop (𝓝 (⟨x, hxw⟩ : W)) :=
    tendsto_subtype_rng.mpr (hu.comp hφ.tendsto_atTop)
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto v _ hv).exists
  exact (ha n).1 (congrArg Subtype.val hn)

/-- A compact path image is countable in a locally countable space. -/
theorem no_paths_locally_countable [LocallyCountableSpace X] [T1Space X] :
    TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  choose N hN hc using (LocallyCountableSpace.out (X := X))
  obtain ⟨t, -, ht⟩ := (isCompact_range p.continuous).elim_nhds_subcover N fun x _ ↦ hN x
  have hcnt : (range p).Countable := (t.countable_toSet.biUnion fun x _ ↦ hc x).mono ht
  have := hcnt.to_subtype
  let f := Set.rangeFactorization p
  have hj : Joined (f 0) (f 1) := ⟨⟨⟨f, p.continuous.rangeFactorization⟩, rfl, rfl⟩⟩
  exact p.source.symm.trans ((congrArg Subtype.val (Joined.eq_of_countable hj)).trans p.target)

end TopologyByExample
