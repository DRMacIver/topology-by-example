/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Finite paths through a countable set of possible omissions

For a compact family of cuts, record the side of a point for some of
the parameters. Points whose records never disagree are neighbours.
Preconnectedness forces finite paths of neighbours between any two points.
Only points with partial records are needed as intermediate vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LiphamComplexity

open Filter

namespace Paths

variable {Z I : Type*}

/-- The parameters on the left and right of a vertex. -/
structure Record (Z : Type*) where
  /-- Left side. -/
  left : Set Z
  /-- Right side. -/
  right : Set Z

/-- No parameter in K assigns opposite sides to the two vertices. -/
def Agree (K : Set Z) (a b : Record Z) : Prop :=
  ∀ z ∈ K, (z ∈ a.left → z ∉ b.right) ∧ (z ∈ a.right → z ∉ b.left)

theorem Agree.symm {K : Set Z} {a b : Record Z} (h : Agree K a b) : Agree K b a :=
  fun z hz ↦ ⟨fun hl hr ↦ (h z hz).2 hr hl, fun hr hl ↦ (h z hz).1 hl hr⟩

theorem Agree.through {K : Set Z} {a b c : Record Z}
    (h : Agree K a b) (h' : Agree K b c) (hb : K ⊆ b.left ∪ b.right) : Agree K a c := by
  intro z hz
  obtain ⟨hl, hr⟩ := h z hz
  obtain ⟨hl', hr'⟩ := h' z hz
  exact ⟨fun ha ↦ hl' ((hb hz).resolve_right (hl ha)),
    fun ha ↦ hr' ((hb hz).resolve_left (hr ha))⟩

/-- A finite path starts at a and has intermediate vertices indexed by J. -/
inductive Walk (v : I → Record Z) (J : Set I) (K : Set Z) (a : Record Z) :
    Record Z → Prop
  /-- The endpoints already agree where both are defined. -/
  | edge {b} (h : Agree K a b) : Walk v J K a b
  /-- Append an edge from an allowed intermediate vertex. -/
  | step {b} (i : I) (hi : i ∈ J) (p : Walk v J K a (v i)) (h : Agree K (v i) b) :
      Walk v J K a b

variable {K : Set Z} {v : I → Record Z} {J : Set I} {a b c : Record Z}

theorem Walk.extend (p : Walk v J K a b) (h : Agree K b c)
    (hb : K ⊆ b.left ∪ b.right ∨ ∃ i ∈ J, v i = b) : Walk v J K a c := by
  rcases hb with hb | ⟨i, hi, rfl⟩
  · cases p with
    | edge e => exact .edge (e.through h hb)
    | step i hi q e => exact .step i hi q (e.through h hb)
  · exact .step i hi p h

variable {X : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- With open side relations and a closed set of recorded parameters for each
point, every point agrees with every point of a neighbourhood. -/
theorem neighbours (hk : IsCompact K) (w : X → Record Z)
    (hc : ∀ x, IsClosed ((w x).left ∪ (w x).right))
    {U V : Set (Z × X)} (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V)
    (hl : ∀ x z, z ∈ (w x).left → (z, x) ∈ U)
    (hr : ∀ x z, z ∈ (w x).right → (z, x) ∈ V) (x : X) :
    ∀ᶠ y in 𝓝 x, Agree K (w x) (w y) := by
  let C := K ∩ ((w x).left ∪ (w x).right)
  let E := {z | (z, x) ∈ U}
  let F := {z | (z, x) ∈ V}
  have he : IsOpen E := hu.preimage (continuous_id.prodMk continuous_const)
  have hf : IsOpen F := hv.preimage (continuous_id.prodMk continuous_const)
  have hsub : C ×ˢ {x} ⊆ (E ×ˢ univ ∩ U) ∪ (F ×ˢ univ ∩ V) := by
    rintro ⟨z, y⟩ ⟨⟨-, hz⟩, hy⟩
    obtain rfl := mem_singleton_iff.mp hy
    exact hz.imp (fun h ↦ ⟨⟨hl y z h, trivial⟩, hl y z h⟩)
      (fun h ↦ ⟨⟨hr y z h, trivial⟩, hr y z h⟩)
  obtain ⟨_, W, -, hw, hC, hx, hW⟩ := generalized_tube_lemma
    (hk.inter_right (hc x)) isCompact_singleton
    (((he.prod isOpen_univ).inter hu).union ((hf.prod isOpen_univ).inter hv)) hsub
  filter_upwards [hw.mem_nhds (hx (mem_singleton x))] with y hy
  intro z hz
  constructor
  · intro h h'
    rcases hW (a := (z, y)) ⟨hC ⟨hz, .inl h⟩, hy⟩ with e | e
    · exact disjoint_left.mp hd e.2 (hr y z h')
    · exact disjoint_left.mp hd (hl x z h) e.1.1
  · intro h h'
    rcases hW (a := (z, y)) ⟨hC ⟨hz, .inr h⟩, hy⟩ with e | e
    · exact disjoint_left.mp hd e.1.1 (hr x z h)
    · exact disjoint_left.mp hd (hl y z h') e.2

omit [TopologicalSpace Z] in
/-- Only marks with partial records are needed to join the endpoints. -/
theorem walk_of_preconnected {S : Set X} (hs : IsPreconnected S) (w : X → Record Z)
    (hw : ∀ x, ∀ᶠ y in 𝓝 x, Agree K (w x) (w y))
    (hm : ∀ x ∈ S, K ⊆ (w x).left ∪ (w x).right ∨ ∃ i ∈ J, v i = w x)
    {x y : X} (hx : x ∈ S) (hy : y ∈ S) : Walk v J K (w x) (w y) := by
  classical
  let f (z : X) := decide (Walk v J K (w x) (w z))
  have h : ContinuousOn f S := by
    intro z hz
    refine (continuousWithinAt_const (b := f z)).congr_of_eventuallyEq ?_ rfl
    filter_upwards [(hw z).filter_mono nhdsWithin_le_nhds,
      self_mem_nhdsWithin] with t he ht
    have hp : Walk v J K (w x) (w t) ↔ Walk v J K (w x) (w z) :=
      ⟨fun p ↦ p.extend he.symm (hm t ht), fun p ↦ p.extend he (hm z hz)⟩
    simp [f, hp]
  have he := hs.constant h hy hx
  exact of_decide_eq_true (he.trans (decide_eq_true (Walk.edge (hw x).self_of_nhds)))

end Paths
end TopologyByExample.LiphamComplexity
