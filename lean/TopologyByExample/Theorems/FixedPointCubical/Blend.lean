/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Offsets
public import TopologyByExample.Theorems.FixedPointCubical.Inner

/-!
# Capping along a clean seam

At a seam the wall of the intersection of two solid corners glues the
chosen half to its cap. Away from the seam the old models suffice.
Both halves have value eight and the common boundary has value zero.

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

/-- Local orientations of a closed wall taken from two older walls. -/
structure Blend (π : X → Pt) (S T : Set X) (τ σ : Signs) (Q : Set X) : Prop where
  compact : IsCompact Q
  connected : IsConnected Q
  value : Cubical.value π Q = 16
  models (x : X) : x ∈ Q → ∃ (f : Mask) (p : Bits), f.Inc p ∧ Model π Q x f.wall ∧
    ∀ i, f.uses i →
      (x ∈ locus π S i ∧ p i = τ i (π x i)) ∨ (x ∈ locus π T i ∧ p i = σ i (π x i))

theorem Model.locus (h : Model π S x f.wall) (hp : Sheet π) (hi : f.uses i) :
    x ∈ locus π S i := by
  rw [Cubical.locus, mem_ofPred_eq, h.test hp, Mask.active_wall]
  exact hi

theorem Sphere.blend (h : Sphere π T) (hp : Sheet π) (hd : Directed π T σ)
    (S : Set X) (τ : Signs) : Blend π S T τ σ T := by
  refine ⟨h.compact, h.connected, h.value, fun x hx ↦ ?_⟩
  obtain ⟨f, hf, hu⟩ := hd _ hx
  exact ⟨_, _, hf, hu, fun _ hi ↦ Or.inr ⟨hu.locus hp hi, rfl⟩⟩

theorem Cut.cap (h : Cut π S T C A B) (k : Cut π T S C D E)
    (hp : Sheet π) (he : D ∩ S = C)
    (hv : Side π T σ V) (hw : Side π S τ W)
    (ha : Beside S C V A) (hd : Beside T C W D) :
    Blend π S T τ σ (A ∪ D) := by
  have hi : A ∩ D = C := by
    refine subset_antisymm ?_ (subset_inter h.split.into k.split.into)
    exact fun x hx ↦ he ▸ ⟨hx.2, h.split.subset hx.1⟩
  have hn := h.crossing.component.connected.nonempty
  refine ⟨h.split.left.union k.split.left,
    h.split.left_connected.union (hi.symm ▸ hn) k.split.left_connected, ?_, fun x hx ↦ ?_⟩
  · have hu := (h.orthogonal hp).additive (k.orthogonal hp) hp
    rw [hi, h.crossing.value hp, h.value hp, k.value hp] at hu
    omega
  by_cases hc : x ∈ C
  · obtain ⟨f, hf, hf', hu⟩ := hw _ (h.crossing.subset hc)
    obtain ⟨g, hg, hg', ht⟩ := hv _ (k.crossing.subset hc)
    obtain ⟨p, _, _, h₁, h₂⟩ := (h.crossing.trans.apart hp hf' hg').change hf hg
    obtain ⟨hm, hh⟩ := hf.both_of hg h₁ h₂
    refine ⟨f.both g, p, hm, ?_, fun i h' ↦ ?_⟩
    · rw [hh]
      exact (ha.model hc hf' ht).union (hd.model hc hg' hu)
    rcases Mask.both_uses h' with h' | h'
    · exact Or.inl ⟨hf'.locus hp h', h₁ i h'⟩
    exact Or.inr ⟨hg'.locus hp h', h₂ i h'⟩
  rcases hx with hx | hx
  · obtain ⟨f, hf, hu, -⟩ := hw _ (h.split.subset hx)
    have hh : x ∉ D := fun hn ↦ hc (hi ▸ ⟨hx, hn⟩)
    refine ⟨_, _, hf, hu.congr ?_, fun _ h' ↦ Or.inl ⟨hu.locus hp h', rfl⟩⟩
    filter_upwards [h.split.away hx hc, k.split.left.isClosed.isOpen_compl.mem_nhds hh]
      with y hy hz
    rw [hy, mem_union, or_iff_left hz]
  obtain ⟨g, hg, hu, -⟩ := hv _ (k.split.subset hx)
  have hh : x ∉ A := fun hn ↦ hc (hi ▸ ⟨hn, hx⟩)
  refine ⟨_, _, hg, hu.congr ?_, fun _ h' ↦ Or.inr ⟨hu.locus hp h', rfl⟩⟩
  filter_upwards [k.split.away hx hc, h.split.left.isClosed.isOpen_compl.mem_nhds hh]
    with y hy hz
  rw [hy, mem_union, or_iff_right hz]

end TopologyByExample.FixedPointIndex.Cubical
