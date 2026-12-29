/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Cap
public import TopologyByExample.Theorems.FixedPointCubical.Remain
public import TopologyByExample.Theorems.FixedPointCubical.Stationary

/-!
# Removing a seam

The shifted cap misses its supporting wall. The old half moves along
the stationary wall and any contacts that remain have the original
local wall germ, away from the chosen seam.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}
  {σ τ : Signs} {V W C A D : Set X} {i j : Axis} {f g : Mask}
  {B E Q : Set X} {ρ : Signs} {p : Bits}

/-- Contacts with the second wall retain the old first-wall germ and miss the seam. -/
def Trim (S T C Q : Set X) : Prop :=
  ∀ x ∈ Q ∩ T, x ∈ S ∧ x ∉ C ∧ ∀ᶠ y in 𝓝 x, y ∈ Q ↔ y ∈ S

theorem Push.off (h : Push π S T σ w) (hp : Sheet π) (ht : Orthogonal π T)
    (hv : Side π T σ V) :
    ∀ᶠ t in fine, Disjoint (move π w t '' T) T := by
  have hu := eventually_on ht.compact (fun t x ↦ move π w t x ∉ T) fun x hx ↦ by
    filter_upwards [h.enters hp hv hx tendsto_fst nearby, stays] with p he hh
    exact (he (hv.mem hh)).2
  filter_upwards [hu] with t he
  rw [disjoint_left]
  rintro _ ⟨x, hx, rfl⟩
  exact he x hx

theorem Push.misses (h : Push π S T σ w) (hp : Sheet π) (ht : Cut π S T C A B)
    (hv : Side π T σ V) (ha : Beside S C V A) :
    ∀ᶠ t in fine, ∀ x ∈ A, move π w t x ∉ C := by
  apply eventually_on ht.split.left
  intro x hx
  by_cases hc : x ∈ C
  · filter_upwards [h.enters hp hv (ht.crossing.swap.subset hc) tendsto_fst nearby,
      nearby.eventually (ha _ hc), stays] with p he hh hu h'
    exact (he (hh.mp hu).2).2 (ht.crossing.swap.subset h')
  exact (h.field.limit hp tendsto_fst nearby).eventually
    (ht.crossing.compact.isClosed.isOpen_compl.mem_nhds hc)

theorem Push.trim (h : Push π S T σ w) (hp : Sheet π) (ht : Cut π S T C A B)
    (hv : Side π T σ V) (ha : Beside S C V A) (hd : D ⊆ T) :
    ∀ᶠ t in fine, Trim S T C (move π w t '' (A ∪ D)) ∧
      move π w t '' (A ∪ D) ⊆ S ∪ move π w t '' D ∧ Disjoint (move π w t '' D) T := by
  obtain ⟨K, hk, hh⟩ := hp.padding (ht.split.left.union ht.crossing.right.compact)
  have hs := ht.crossing.left.orthogonal
  have hu := ht.crossing.right.orthogonal
  filter_upwards [h.off hp hu hv, h.same hp hs, h.misses hp ht hv ha, h.field.small hp hk]
    with t he hz hn hm
  rw [image_union]
  have hd' := he.mono_left (image_mono hd)
  have hsub : move π w t '' A ⊆ S := by
    rintro _ ⟨x, hx, rfl⟩
    exact (hz x (ht.split.subset hx)).self_of_nhds.mp (ht.split.subset hx)
  refine ⟨?_, union_subset_union_left _ hsub, hd'⟩
  rintro y ⟨hy, hy'⟩
  obtain ⟨x, hx, rfl⟩ := hy.resolve_right (disjoint_left.mp hd'.symm hy')
  have hx' : x ∉ C := fun he' ↦ disjoint_left.mp he
    ⟨_, ht.crossing.swap.subset he', rfl⟩ hy'
  have hm' := hm.passage (show A ⊆ interior K from subset_union_left.trans hh)
  have hk' := hm'.image_near hx (A := S) (by
    filter_upwards [ht.split.away hx hx', hz _ (ht.split.subset hx)] with z hh hz'
    exact hh.symm.trans hz') ht.split.left
  have ht' := (hm.passage (show T ⊆ interior K from subset_union_right.trans hh)).compact hu.compact
  have hh' := ht'.isClosed.isOpen_compl.mem_nhds (disjoint_left.mp he.symm hy')
  refine ⟨hsub ⟨_, hx, rfl⟩, hn x hx, ?_⟩
  filter_upwards [hk', hh'] with z hh hz'
  rw [mem_union, or_iff_left (fun h' ↦ hz' (image_mono hd h'))]
  exact hh

end TopologyByExample.FixedPointIndex.Cubical
