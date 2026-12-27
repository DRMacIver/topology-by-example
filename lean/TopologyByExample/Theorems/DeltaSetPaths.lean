/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Operators.PairSelection
import TopologyByExample.Theorems.ForcingBaseTwin092
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Maps from completely Baire spaces into Δ-spaces

The image of a second countable completely Baire space under a continuous
map to a Δ-space is countable. No separation hypothesis is needed for this
bound. Adding the T₁ axiom makes every path constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace DeltaSetSpace

private theorem finite_image_on_open [SecondCountableTopology X] [BaireSpace X]
    [Nonempty X] (h : DeltaSetSpace Y) {f : X → Y} (hf : Continuous f) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ (f '' U).Finite := by
  classical
  by_contra! hn
  let J := countableBasis X × ℕ
  obtain ⟨p, hi, hp⟩ := exists_injective_mem_of_infinite
    (A := fun i : J ↦ f '' i.1.val) fun i ↦ hn _ (isOpen_of_mem_countableBasis i.1.property)
      (nonempty_of_mem_countableBasis i.1.property)
  let g := Function.extend p Prod.snd (fun _ ↦ 0)
  obtain ⟨b, hb, hc⟩ := iff_majorants.mp h g
  have he : (⋃ n, f ⁻¹' {y | b y ≤ n}) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨b (f x), le_refl (b (f x))⟩
  obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ (hc n).preimage hf) he
  obtain ⟨U, hu, -, hs⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp
    (mem_interior_iff_mem_nhds.mp hx)
  let i : J := (⟨U, hu⟩, n + 1)
  obtain ⟨z, hz, heq⟩ := hp i
  have hle : b (p i) ≤ n := heq ▸ (show b (f z) ≤ n from hs hz)
  have hi' : n + 1 = g (p i) := (hi.extend_apply Prod.snd (fun _ ↦ 0) i).symm
  exact Nat.not_succ_le_self n (hi'.le.trans ((hb _).trans hle))

/-- Countable images of second countable completely Baire spaces in Δ-spaces. -/
theorem countable_range [SecondCountableTopology X] (hb : CompletelyBaire X)
    (h : DeltaSetSpace Y) {f : X → Y} (hf : Continuous f) : (range f).Countable := by
  let B := {U ∈ countableBasis X | (f '' U).Countable}
  let G := ⋃₀ B
  have hG : IsOpen G := isOpen_sUnion fun _ hu ↦ isOpen_of_mem_countableBasis hu.1
  have hc : (f '' G).Countable := by
    have hB : B.Countable := (countable_countableBasis X).mono fun _ h ↦ h.1
    refine (hB.biUnion (t := fun U _ ↦ f '' U) fun _ hu ↦ hu.2).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    exact mem_iUnion₂.mpr ⟨U, hu, mem_image_of_mem _ hxu⟩
  refine hc.mono ?_
  rintro _ ⟨x, rfl⟩
  refine mem_image_of_mem _ (show x ∈ G from ?_)
  by_contra hx
  have : Nonempty (Gᶜ : Set X) := ⟨⟨x, hx⟩⟩
  have := hb _ hG.isClosed_compl
  obtain ⟨V, hv, ⟨z, hz⟩, hfin⟩ := finite_image_on_open h
    (hf.comp (show Continuous (Subtype.val : (Gᶜ : Set X) → X) from continuous_subtypeVal))
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨U, hu, hzu, hs⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp
    (hw.mem_nhds (show z.val ∈ W from hz))
  refine z.property (mem_sUnion.mpr ⟨U, ⟨hu, (hc.union hfin.countable).mono ?_⟩, hzu⟩)
  rintro _ ⟨y, hy, rfl⟩
  by_cases hg : y ∈ G
  · exact Or.inl (mem_image_of_mem _ hg)
  exact Or.inr ⟨⟨y, hg⟩, hs hy, rfl⟩

end DeltaSetSpace

private theorem constantPath [T1Space X] {x y : X} (p : Path x y)
    (hc : (range p).Countable) : x = y := by
  have := hc.to_subtype
  have he : p 0 = p 1 := congrArg Subtype.val
    (PreconnectedSpace.constant_of_countable (X := unitInterval)
      inferInstance p.continuous.rangeFactorization (x := 0) (y := 1))
  exact p.source.symm.trans (he.trans p.target)

/-- A path has countable range in any Δ-space and is constant under T₁. -/
theorem DeltaSetSpace.totallyPathDisconnected [T1Space X] (h : DeltaSetSpace X) :
    TotallyPathDisconnectedSpace X := by
  constructor
  rintro x y ⟨p⟩
  exact constantPath p (countable_range CompletelyBaire.of_complete h p.continuous)

/-- The same conclusion follows if every compact subset is countable. -/
theorem CompactSetsCountable.totallyPathDisconnected [T1Space X] (h : CompactSetsCountable X) :
    TotallyPathDisconnectedSpace X := by
  constructor
  rintro x y ⟨p⟩
  exact constantPath p (h _ (isCompact_range p.continuous))

end TopologyByExample
