/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle020
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Countable covers of spaces with no nonconstant paths

Inside the image of a path one of the closed pieces has nonempty relative interior.
For countable dispersion sets we use a projection to the real line with countable
fibres away from countably many exceptional levels. Each exceptional level is covered
by one compact piece with a countable dispersion set and countably many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A Hausdorff space covered by countably many closed totally path disconnected sets
is totally path disconnected. -/
theorem pathless_of_countable_closed_cover {X : Type*} [TopologicalSpace X] [T2Space X]
    (K : ℕ → Set X) (hc : ∀ n, IsClosed (K n)) (hcover : ⋃ n, K n = univ)
    (ht : ∀ n, TotallyPathDisconnectedSpace (K n)) : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  have : ConnectedSpace (range p) := isConnected_iff_connectedSpace.mp
    (isConnected_range p.continuous)
  have := Path.compactSpace_range p
  have := Path.locallyPathConnectedSpace_range p
  let F (n : ℕ) : Set (range p) := Subtype.val ⁻¹' K n
  have hf : ∀ n, IsClosed (F n) := fun n ↦ (hc n).preimage continuous_subtypeVal
  have he : ⋃ n, F n = univ := by simp only [F, ← preimage_iUnion, hcover, preimage_univ]
  obtain ⟨n, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hf he
  obtain ⟨U, ⟨ho, hu, hp⟩, hU⟩ := (isOpen_isPathConnected_basis z).mem_iff.mp
    (mem_interior_iff_mem_nhds.mp hz)
  let f (w : U) : K n := ⟨w.val, hU w.property⟩
  have hcf : Continuous f := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  have heq : U = {z} := by
    refine Subset.antisymm (fun w hw ↦ ?_) (singleton_subset_iff.mpr hu)
    have j : Joined (⟨w, hw⟩ : U) ⟨z, hu⟩ :=
      (hp.joinedIn w hw z hu).joined_subtype
    exact Subtype.ext (congrArg (fun v : K n ↦ v.val) ((ht n).eq_of_joined _ _ (j.map hcf)))
  have : HasIsolatedPoint (range p) := ⟨z, heq ▸ ho⟩
  have : Subsingleton (range p) := PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton
  exact congrArg Subtype.val
    (Subsingleton.elim (⟨x, 0, p.source⟩ : range p) ⟨y, 1, p.target⟩)

namespace LocalPathless

variable {Y : Type*} [MetricSpace Y]

private theorem connected_of_countable_outside {S F : Set Y} (hc : IsPreconnected S)
    (hf : IsClosed F) (h : (S \ F).Countable) : S ⊆ F ∨ S.Subsingleton := by
  by_cases hs : (S ∩ F).Nonempty
  · left
    obtain ⟨x, hx, hxf⟩ := hs
    let g (y : Y) := Metric.infDist y F
    have hg : (g '' S).Countable := by
      refine ((h.image g).insert 0).mono ?_
      rintro _ ⟨y, hy, rfl⟩
      by_cases hfy : y ∈ F
      · exact Or.inl (Metric.infDist_zero_of_mem hfy)
      · exact Or.inr ⟨y, ⟨hy, hfy⟩, rfl⟩
    have hh := hg.isTotallyDisconnected _ subset_rfl
      (hc.image g (Metric.continuous_infDist_pt F).continuousOn)
    intro y hy
    exact (hf.mem_iff_infDist_zero ⟨x, hxf⟩).mpr
      ((hh (mem_image_of_mem g hy) (mem_image_of_mem g hx)).trans
        (Metric.infDist_zero_of_mem hxf))
  · right
    exact h.isTotallyDisconnected S (fun y hy ↦ ⟨hy, fun hf ↦ hs ⟨y, hy, hf⟩⟩) hc

/-- Countably many embedded compacta with a countable dispersion set suffice if, on
each real level, at most one compactum contributes uncountably many points
and there are countably many exceptional levels and countably many remaining
points on each level. -/
theorem dispersion_of_levels {K : Type*} [TopologicalSpace K] [CompactSpace K]
    (hK : HasCountableDispersionSet K) (f : ℕ → K → Y)
    (hf : ∀ n, IsEmbedding (f n)) (p : Y → ℝ) (hp : Continuous p)
    (hcover : ∀ t, {y | p y = t ∧ ¬ ∃ n, y ∈ range (f n)}.Countable) (E : ℕ → Set ℝ)
    (he : ∀ n, (E n).Countable)
    (hd : ∀ i j, i ≠ j → Disjoint (E i) (E j))
    (hs : ∀ n t, t ∉ E n → {z | p (f n z) = t}.Countable) :
    HasCountableDispersionSet Y := by
  obtain ⟨D, hD, htd⟩ := hK
  obtain ⟨T, ht, htc, htdense⟩ :=
    ((countable_iUnion he).dense_compl ℝ).exists_countable_dense_subset
  let L (t : ℝ) := {y | p y = t}
  have hc (t : ℝ) (h : t ∈ T) : (L t).Countable := by
    apply ((hcover t).union (countable_iUnion fun n ↦
      (hs n t (fun hm ↦ ht h (mem_iUnion.mpr ⟨n, hm⟩))).image (f n))).mono
    intro y hy
    by_cases hm : ∃ n, y ∈ range (f n)
    · right
      obtain ⟨n, z, rfl⟩ := hm
      exact mem_iUnion.mpr ⟨n, z, hy, rfl⟩
    · exact Or.inl ⟨hy, hm⟩
  let B := (⋃ n, f n '' D) ∪ (⋃ t ∈ T, L t)
  refine ⟨B, (countable_iUnion fun n ↦ hD.image (f n)).union
    (htc.biUnion hc), ?_⟩
  intro S hsub hconn x hx y hy
  have hn {v w} (hv : v ∈ S) (hw : w ∈ S) (hlt : p v < p w) : False := by
    obtain ⟨t, hT, h1, h2⟩ := htdense.exists_between hlt
    obtain ⟨z, hz, hzt⟩ := (hconn.image p hp.continuousOn).Icc_subset
      (mem_image_of_mem p hv) (mem_image_of_mem p hw) ⟨h1.le, h2.le⟩
    exact hsub hz (Or.inr (mem_biUnion hT hzt))
  have heq (z) (hz : z ∈ S) : p z = p x :=
    le_antisymm (not_lt.mp (hn hx hz)) (not_lt.mp (hn hz hx))
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ∀ m, m ≠ n → p x ∉ E m := by
    by_cases hu : ∃ n, p x ∈ E n
    · obtain ⟨n, hmem⟩ := hu
      exact ⟨n, fun m hm h ↦ disjoint_left.mp (hd m n hm) h hmem⟩
    · exact ⟨0, fun m _ h ↦ hu ⟨m, h⟩⟩
  have hout : (S \ range (f n)).Countable := by
    apply ((hcover (p x)).union ((to_countable ({n}ᶜ : Set ℕ)).biUnion fun m hm ↦
      (hs m (p x) (hn m hm)).image (f m))).mono
    rintro z ⟨hz, hz'⟩
    by_cases hm : ∃ m, z ∈ range (f m)
    · right
      obtain ⟨m, v, rfl⟩ := hm
      exact mem_biUnion (show m ∈ ({n}ᶜ : Set ℕ) from fun h ↦
        hz' (h ▸ mem_range_self v)) (show f m v ∈ f m '' {w | p (f m w) = p x} from
          ⟨v, heq _ hz, rfl⟩)
    · exact Or.inl ⟨heq _ hz, hm⟩
  rcases connected_of_countable_outside hconn (isCompact_range (hf n).continuous).isClosed
      hout with hi | hi
  · refine (hf n).isTotallyDisconnected_image.mpr htd S ?_ hconn hx hy
    intro z hz
    obtain ⟨v, rfl⟩ := hi hz
    exact ⟨v, fun hv ↦ hsub hz (Or.inl (mem_iUnion.mpr ⟨n, v, hv, rfl⟩)), rfl⟩
  · exact hi hx hy

end LocalPathless
end TopologyByExample
