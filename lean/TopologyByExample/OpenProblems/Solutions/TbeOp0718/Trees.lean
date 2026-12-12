/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0718.Prescribed
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Small retractions onto finite arc hulls through prescribed points

We adapt the Hull and Cover arguments of TBE-OP-0058, based on the method
of Cauty. Starting with a list of prescribed points, add one representative
of each connected core and take arcs to them from a common point. This hull
is already a tree, as any subtree through its generators contains every arc.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X : Type} [MetricSpace X]

/-- A retraction onto a finite tree with an explicit cover by rooted arcs.
Degenerate arcs are allowed. -/
structure TreeMap (X : Type) [MetricSpace X] where
  /-- The image tree. -/
  carrier : Set X
  /-- The image has only finitely many endpoints. -/
  tree : IsFiniteTree ↥carrier
  /-- The retraction as a self-map. -/
  map : C(X, X)
  /-- The map takes values in the tree. -/
  mem : ∀ x, map x ∈ carrier
  /-- The map fixes the tree. -/
  fixes : EqOn map id carrier
  /-- The common starting point. -/
  root : X
  /-- Indices of the arcs. -/
  index : Type
  /-- The arcs form a finite family. -/
  finite : Finite index
  /-- Parametrizations from the root. -/
  path : index → I → X
  /-- Each path is continuous. -/
  cont : ∀ i, Continuous (path i)
  /-- Each path starts at the root. -/
  source : ∀ i, path i 0 = root
  /-- Every path is an arc or constant. -/
  simple : ∀ i, IsEmbedding (path i) ∨ ∀ t, path i t = path i 0
  /-- The paths cover exactly the tree. -/
  cover : carrier = ⋃ i, range (path i)

/-- A continuum containing every endpoint of each of the given arcs
contains their entire union. -/
private theorem contains_arcs (hX : IsDendroid X) {ι : Type} (p : ι → I → X)
    (he : ∀ i, IsEmbedding (p i) ∨ ∀ t, p i t = p i 0)
    {D : Set X} (hD : IsCompact D) (hc : IsConnected D)
    (h₀ : ∀ i, p i 0 ∈ D) (h₁ : ∀ i, p i 1 ∈ D) : (⋃ i, range (p i)) ⊆ D := by
  refine iUnion_subset fun i ↦ ?_
  rcases he i with hi | hi
  · exact arc_subset (hereditary hX) hD hc hi (h₀ i) (h₁ i)
  rintro _ ⟨t, rfl⟩
  rw [hi t]
  exact h₀ i

/-- Any subcontinuum through a suitable finite set contains the whole tree. -/
theorem TreeMap.generators (T : TreeMap X) (hX : IsDendroid X) :
    ∃ A : Set X, A.Finite ∧ ∀ D : Set X, IsCompact D → IsConnected D → A ⊆ D →
      T.carrier ⊆ D := by
  let : Finite T.index := T.finite
  refine ⟨insert T.root (range fun i ↦ T.path i 1), (finite_range _).insert _, ?_⟩
  intro D hD hc ha
  rw [T.cover]
  exact contains_arcs hX T.path T.simple hD hc
    (fun i ↦ by rw [T.source i]; exact ha (.inl rfl)) (fun i ↦ ha (.inr ⟨i, rfl⟩))

/-- A finite union of arcs with a common initial point is its own finite hull. -/
private theorem hull_properties (hX : IsDendroid X) {ι : Type} [Finite ι] [Nonempty ι]
    (p : ι → I → X) (hp : ∀ i, Continuous (p i)) (a : X) (hp0 : ∀ i, p i 0 = a)
    (he : ∀ i, IsEmbedding (p i) ∨ ∀ t, p i t = p i 0) :
    IsCompact (⋃ i, range (p i)) ∧ IsFiniteTree ↥(⋃ i, range (p i)) ∧
      SubtreeExtension (⋃ i, range (p i)) := by
  let T := ⋃ i, range (p i)
  obtain ⟨i⟩ := ‹Nonempty ι›
  have ha : a ∈ T := mem_iUnion.mpr ⟨i, 0, hp0 i⟩
  have hconn : IsConnected T :=
    ⟨⟨a, ha⟩, isPreconnected_iUnion ⟨a, mem_iInter.mpr fun j ↦ ⟨0, hp0 j⟩⟩
      (fun j ↦ isPreconnected_range (hp j))⟩
  let b : Option ι → X := fun j ↦ j.elim a fun k ↦ p k 1
  have hb : ∀ j, b j ∈ T := by
    rintro (_ | j)
    · exact ha
    · exact mem_iUnion.mpr ⟨j, 1, rfl⟩
  obtain ⟨D, hd, hD, ht, hext, hmem⟩ :=
    finite_hull hX (isCompact_iUnion fun j ↦ isCompact_range (hp j)) hconn b hb
  have hc : IsConnected D := isConnected_iff_connectedSpace.mpr ht.1.2.2.1
  have hTD : T = D := Subset.antisymm
    (contains_arcs hX p he hD hc (fun j ↦ by rw [hp0 j]; exact hmem none)
      (fun j ↦ hmem (some j))) hd
  rw [← hTD] at hD ht hext
  exact ⟨hD, ht, hext⟩

/-- A dendroid admits arbitrarily small retractions onto finite arc hulls
through any prescribed finite subset. -/
theorem exists_tree (hX : IsDendroid X) {A : Set X} (ha : A.Finite)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ T : TreeMap X, A ⊆ T.carrier ∧ ∀ x, dist x (T.map x) < ε := by
  classical
  let : CompactSpace X := hX.1.1.2.1
  let : ConnectedSpace X := hX.1.1.2.2.1
  obtain ⟨ι, hι, P, D, c, hA⟩ := prescribed_cores hX ha (show 0 < ε / 2 by positivity)
  let : Nonempty ι := (c.cover (Classical.arbitrary X)).nonempty
  let : Fintype ι := Fintype.ofFinite ι
  choose b hb using fun i ↦ (c.connected i).nonempty
  let F := A ∪ range b
  let : Finite F := ha.union (finite_range b)
  let : Nonempty F := ⟨⟨b (Classical.arbitrary ι), .inr (mem_range_self _)⟩⟩
  have hf : F ⊆ ⋃ i, D i := union_subset hA (range_subset_iff.mpr fun i ↦
    mem_iUnion.mpr ⟨i, hb i⟩)
  have hD := isCompact_iUnion c.compact
  have hc := c.connected_union
  obtain ⟨a, ha'⟩ := hc.nonempty
  have paths : ∀ i : F, ∃ p : I → X, Continuous p ∧ p 0 = a ∧ p 1 = i.val ∧
      (IsEmbedding p ∨ ∀ t, p t = p 0) ∧ range p ⊆ ⋃ j, D j := by
    intro i
    by_cases h : a = i.val
    · exact ⟨fun _ ↦ a, continuous_const, rfl, h, .inr (fun _ ↦ rfl), by simpa using ha'⟩
    obtain ⟨p, hp⟩ := hX.2.1.exists_injective_path a i.val h
    have he := (p.continuous.isClosedEmbedding hp).isEmbedding
    exact ⟨p, p.continuous, p.source, p.target, .inl he, arc_subset (hereditary hX) hD hc he
      (p.source.symm ▸ ha') (p.target.symm ▸ hf i.property)⟩
  choose p hp hp0 hp1 he hsub using paths
  let T := ⋃ i, range (p i)
  have hFT : F ⊆ T := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, 1, hp1 _⟩
  obtain ⟨hT, ht, hext⟩ := hull_properties hX p hp a hp0 he
  have htc : IsConnected T := isConnected_iff_connectedSpace.mpr ht.1.2.2.1
  let K := CoreCover.star P D
  have hfk : ∀ i ∈ (Finset.univ : Finset ι), MapsTo id (T ∩ P i) (K i) := by
    intro i _ x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (iUnion_subset hsub hx.1)
    exact mem_iUnion₂.mpr ⟨j, ⟨x, hx.2, c.sub j hj⟩, hj⟩
  have hposs : ∀ x ∈ (univ : Set X), ∃ y ∈ T, ∀ i ∈ (Finset.univ : Finset ι),
      x ∈ P i → y ∈ K i := by
    intro x _
    obtain ⟨j, hj⟩ := c.cover x
    exact ⟨b j, hFT (.inr (mem_range_self j)), fun i _ hi ↦
      mem_iUnion₂.mpr ⟨j, ⟨x, hi, hj⟩, hb j⟩⟩
  obtain ⟨g, hg, hgt, hgf, hgk⟩ :=
    hext.constrained (hereditary hX) P K c.closed (fun i ↦ (c.star_continuum i).1)
      (fun i ↦ (c.star_continuum i).2) Finset.univ isClosed_univ (Subset.refl T)
      hT htc.isPreconnected hT.isClosed (subset_univ T) id continuous_id.continuousOn
      (mapsTo_id T) hfk hposs
  refine ⟨⟨T, ht, ⟨g, continuousOn_univ.mp hg⟩, fun x ↦ hgt (mem_univ x), hgf, a, F,
      inferInstance, p, hp, hp0, he, rfl⟩, fun _ hx ↦ hFT (.inl hx), ?_⟩
  intro x
  obtain ⟨i, hi⟩ := c.cover x
  exact (c.dist_star hi (hgk i (Finset.mem_univ i) ⟨mem_univ _, hi⟩)).trans_eq
    (mul_div_cancel₀ ε two_ne_zero)

end TopologyByExample.OpenProblems.Solutions.TbeOp0718
