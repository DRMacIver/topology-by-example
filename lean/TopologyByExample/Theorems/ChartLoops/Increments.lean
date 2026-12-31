/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Paths
public import TopologyByExample.Theorems.VanKampen.Primitive
import Mathlib.Tactic.Group

/-!
# Extending path increments across a new chart

On either side of a new chart the earlier increments have a
primitive since the side is simply connected. A left translation
gives a prescribed value at the anchor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

open FreeCharts
open scoped unitInterval

variable {X G : Type} [TopologicalSpace X] [Group G]

/-- Two labellings give matching increments along paths in the overlap. -/
def Match (U V : Set X) (g h : X → G) : Prop :=
  ∀ {x y : X} (p : Path x y), (∀ t, p t ∈ U) → (∀ t, p t ∈ V) →
    (g y)⁻¹ * g x = (h y)⁻¹ * h x

/-- Pairwise consistency of the increments on an indexed family. -/
def Coherent {κ : Type} (U : κ → Set X) (k : κ → X → G) : Prop :=
  ∀ i j, Match (U i) (U j) (k i) (k j)

/-- It suffices to check increments against the earlier charts. -/
theorem coherent_of_lt {κ : Type} [LinearOrder κ] {U : κ → Set X} {k : κ → X → G}
    (h : ∀ i j, j < i → Match (U i) (U j) (k i) (k j)) : Coherent U k := by
  intro i j x y p hi hj
  rcases lt_trichotomy j i with hj' | rfl | hi'
  · exact h i j hj' p hi hj
  · rfl
  exact (h j i hi' p hj hi).symm

/-- Restriction of the increment condition to a path. -/
theorem Coherent.agree {κ : Type} {U : κ → Set X} {k : κ → X → G}
    (h : Coherent U k) (p : I → X) (hp : Continuous p) : Agree U k p := by
  let q : Path (p 0) (p 1) := ⟨⟨p, hp⟩, rfl, rfl⟩
  intro i j a b hab hi hj
  exact h i j (q.subpath a b) (subpath_mem q hab hi) (subpath_mem q hab hj)

/-- Extend coherent increments over a contractible subspace, normalising
the resulting labelling at one chosen point. -/
theorem extend_over {κ : Type} {U : κ → Set X} {k : κ → X → G}
    (h : Coherent U k) (ho : ∀ i, IsOpen (U i)) (S : Set X) [ContractibleSpace S]
    (hc : ∀ x ∈ S, ∃ i, x ∈ U i) (z : X) (hz : z ∈ S) (g : G) :
    ∃ f : X → G, f z = g ∧ ∀ i, Match S (U i) f (k i) := by
  classical
  let V (i : κ) : Set S := Subtype.val ⁻¹' U i
  let l (i : κ) (x : S) := k i x.val
  have hV : Coherent V l := by
    intro i j x y p hi hj
    exact h i j (p.map continuous_subtypeVal) hi hj
  obtain ⟨a, ha⟩ := exists_primitive
    (fun i ↦ (ho i).preimage (continuous_subtypeVal (p := fun x ↦ x ∈ S)))
    (fun x ↦ hc x.val x.property) l hV.agree
  let f (x : X) := if hx : x ∈ S then g * (a ⟨z, hz⟩)⁻¹ * a ⟨x, hx⟩ else 1
  refine ⟨f, by simp [f, hz], ?_⟩
  intro i x y p hs hi
  have hxy : JoinedIn S x y := ⟨p, hs⟩
  have he := ha i (restrictPath p hs) hi
  simp only [f, hxy.source_mem, hxy.target_mem, ↓reduceDIte]
  rw [← he]
  group

namespace Cover

variable {ι : Type} [LinearOrder ι] (C : Cover X ι)

/-- Charts before a given stage. -/
def earlier (i : WithBot ι) (j : Iio i) := C.U j.val

/-- Prescribe the values at the two anchors while agreeing in increments
with the prescribed labels in every earlier chart. -/
theorem extend_chart (i : ι) (k : Iio (i : WithBot ι) → X → G)
    (h : Coherent (C.earlier i) k) (d : Bool → G) :
    ∃ f : X → G, (∀ b, f (C.anchor i b) = d b) ∧
      ∀ j : Iio (i : WithBot ι), Match (C.U i) (C.U j.val) f (k j) := by
  classical
  have stage (b : Bool) :
      ∃ f : X → G, f (C.anchor i b) = d b ∧
        ∀ j : Iio (i : WithBot ι), Match (C.side i b) (C.U j.val) f (k j) := by
    have := C.contractible_side i b
    refine extend_over h (fun j ↦ C.isOpen j.val) _ ?_ _ (C.anchor_side i b) _
    intro x hx
    obtain ⟨j, hj, he⟩ := (C.of_side hx).2
    exact ⟨⟨j, hj⟩, he⟩
  choose a ha he using stage
  let f (x : X) := if x ∈ C.side i false then a false x else a true x
  have hf (b : Bool) (x : X) (hx : x ∈ C.side i b) : f x = a b x := by
    cases b
    · exact ite_eq_left hx
    exact ite_eq_right fun h ↦ disjoint_left.mp (C.disjoint i) h hx
  refine ⟨f, fun b ↦ (hf b _ (C.anchor_side i b)).trans (ha b), ?_⟩
  intro j x y p hi hj
  obtain ⟨b, hb⟩ := C.one_side j.property p hi hj
  have hm : JoinedIn (C.side i b) x y := ⟨p, hb⟩
  rw [hf b _ hm.source_mem, hf b _ hm.target_mem]
  exact he b j p hb hj

end Cover

end TopologyByExample.ChartLoops
