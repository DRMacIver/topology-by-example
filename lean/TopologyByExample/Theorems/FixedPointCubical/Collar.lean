/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.OddTop

/-!
# One lift over the middle of the shell

Any two near labels become adjacent over their common points.
Propagating this fact from a sample to the rest of its block
ensures that all the lifts over the central surface agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

variable {B : Nerve ι} {D : ι → Set Pt} {W : Set Pt}

/-- A family of choices for sample labels near the test interface. -/
structure Collar (A : Nerve ι) (P : ι → Block) (D : ι → Set Pt) (W : Set Pt) : Prop where
  neighbourhood (i : ι) : IsOpen (D i)
  inside (i : ι) : D i ⊆ interior (P i).region
  joined ⦃a : Pt⦄ ⦃i j : ι⦄ : a ∈ D i → a ∈ D j → A.edge i j
  cover ⦃a : Pt⦄ : a ∈ frontier W → ∃ i, a ∈ D i
  reach ⦃a : Pt⦄ ⦃i : ι⦄ : a ∈ frontier W → a ∈ (P i).region →
    (D i).Nonempty ∧ (P i).region ⊆ ⋃ j, D j

namespace Collar

variable (h : Collar A P D W)

include h

theorem lift (he : A ≤ B) : Collar B P D W :=
  ⟨h.neighbourhood, h.inside, fun _ _ _ hx hy ↦ he (h.joined hx hy), h.cover, h.reach⟩

theorem edge (hc : Coherent U A) (hi : ∀ i, (P i).region ⊆ U i)
    (ha : a ∈ frontier W) (hai : a ∈ (P i).region) (haj : a ∈ D j) : A.edge i j := by
  let E := ⋃ k, ⋃ (_ : A.edge i k), D k
  have ho : IsOpen E := isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ h.neighbourhood k
  obtain ⟨⟨b, hb⟩, hu⟩ := h.reach ha hai
  have hex : ((P i).region ∩ E).Nonempty :=
    ⟨b, interior_subset (h.inside i hb), mem_iUnion₂.mpr ⟨i, A.refl i, hb⟩⟩
  have aux ⦃x : Pt⦄ (hx : x ∈ E) (hxi : x ∈ U i) ⦃k : ι⦄ (hxk : x ∈ D k) : A.edge i k := by
    obtain ⟨l, hl, hl'⟩ := mem_iUnion₂.mp hx
    exact hc.glue hxi (hi l (interior_subset (h.inside l hl')))
      (hi k (interior_subset (h.inside k hxk))) hl (h.joined hl' hxk)
  have hs : (P i).region ⊆ E := by
    have hp : IsPreconnected (P i).region := (convex_Icc (𝕜 := ℝ) _ _).isPreconnected
    apply hp.subset_of_closure_inter_subset ho hex
    rintro x ⟨hx, hx'⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hu hx')
    obtain ⟨y, ⟨hy, hy'⟩, hy''⟩ := mem_closure_iff.mp hx _
      ((hc.target i).inter (h.neighbourhood k)) ⟨hi i hx', hk⟩
    exact mem_iUnion₂.mpr ⟨k, aux hy'' hy hy', hk⟩
  exact aux (hs hai) (hi i hai) haj

theorem central (hc : Coherent U A) (hp : Packed π U A V P) :
    Central π (solid π V P) W := by
  intro a ha
  obtain ⟨i, hai⟩ := h.cover ha
  have hi := h.inside i hai
  obtain ⟨x, hx, he⟩ := hp.onto (hp.inside i (interior_subset hi))
  have hxi : x ∈ interior (solid π V P) := by
    rw [mem_interior_iff_mem_nhds]
    refine mem_of_superset (inter_mem ((hp.source i).mem_nhds hx)
      ((hp.sheet.continuous.isOpen_preimage _ isOpen_interior).mem_nhds
        (show x ∈ π ⁻¹' interior (P i).region by rw [mem_preimage, he]; exact hi))) ?_
    exact fun y hy ↦ in_solid (i := i) ⟨hy.1, show π y ∈ (P i).region from
      interior_subset (show π y ∈ interior (P i).region from hy.2)⟩
  refine ⟨x, hxi, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨interior_subset hxi, he⟩)⟩
  rintro y ⟨hy, he'⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  change π y = a at he'
  have ha' : a ∈ (P j).region := he' ▸ (show π y ∈ (P j).region from hj.2)
  exact (hp.toAtlas.eq hj.1 hx (he'.trans he.symm)).mpr (h.edge hc hp.inside ha ha' hai)

end Collar

end TopologyByExample.FixedPointIndex.Cubical
