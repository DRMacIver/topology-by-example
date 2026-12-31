/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Probe

/-!
# Orthogonal local models

The local figure is a condition on the signs of the coordinate
differences. It is uniquely determined as a germ at the reference
point, and at nearby points it is obtained by restricting signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {u v : Dir → Prop} {d e : Dir} {i j : Axis}

/-- A local description of a set by a pattern of directions. -/
def Model (π : X → Pt) (S : Set X) (x : X) (u : Dir → Prop) : Prop :=
  ∀ᶠ y in 𝓝 x, y ∈ S ↔ u (dir (π x) (π y))

/-- The directions occupied in a neighbourhood. -/
def figure (π : X → Pt) (S : Set X) (x : X) (d : Dir) : Prop :=
  ∀ᶠ y in 𝓝 x, dir (π x) (π y) = d → y ∈ S

theorem Model.here (h : Model π S x u) : x ∈ S ↔ u center := by
  have he := Eventually.self_of_nhds h
  rwa [dir_self] at he

theorem Model.test (h : Model π S x u) (hp : Sheet π) : figure π S x = u := by
  ext d
  constructor
  · intro hd
    obtain ⟨y, ⟨hy, hy'⟩, he⟩ := hp.test (Eventually.and h hd) d
    exact he ▸ hy.mp (hy' he)
  intro hd
  filter_upwards [h] with y hy he
  exact hy.mpr (he.symm ▸ hd)

theorem Model.unique (h : Model π S x u) (hp : Sheet π) (h' : Model π S x v) : u = v :=
  (h.test hp).symm.trans (h'.test hp)

theorem Model.restrict (h : Model π S x u) (hp : Sheet π) :
    ∀ᶠ y in 𝓝 x, Model π S y (fun d ↦ u (refineDir (dir (π x) (π y)) d)) := by
  filter_upwards [eventually_eventually_nhds.mpr h] with y hy
  have he := hp.continuous.continuousAt.eventually (dir_eventually (π x) (π y))
  filter_upwards [hy, he] with z hz hs
  exact hz.trans (iff_of_eq (congrArg u hs))

theorem Model.near (h : Model π S x u) (hp : Sheet π) :
    ∀ᶠ y in 𝓝 x, figure π S y = (fun d ↦ u (refineDir (dir (π x) (π y)) d)) :=
  (h.restrict hp).mono fun _ hy ↦ hy.test hp

theorem Model.inter (h : Model π S x u) (h' : Model π T x v) :
    Model π (S ∩ T) x (fun d ↦ u d ∧ v d) :=
  (Eventually.and h h').mono fun _ ht ↦ and_congr ht.1 ht.2

theorem Model.union (h : Model π S x u) (h' : Model π T x v) :
    Model π (S ∪ T) x (fun d ↦ u d ∨ v d) :=
  (Eventually.and h h').mono fun _ ht ↦ or_congr ht.1 ht.2

theorem Model.compl (h : Model π S x u) : Model π Sᶜ x (fun d ↦ ¬u d) :=
  (Eventually.mono h) fun _ ht ↦ not_congr ht

theorem Model.congr (h : Model π S x u) (he : ∀ᶠ y in 𝓝 x, y ∈ S ↔ y ∈ T) :
    Model π T x u := (Eventually.and h he).mono fun _ ht ↦ ht.2.symm.trans ht.1

theorem Model.absent (π : X → Pt) (hs : IsClosed S) (hx : x ∉ S) :
    Model π S x (fun _ ↦ False) :=
  (show ∀ᶠ y in 𝓝 x, y ∉ S from hs.isOpen_compl.mem_nhds hx).mono fun _ hy ↦ iff_false_intro hy

theorem Model.interior (π : X → Pt) (hs : S ∈ 𝓝 x) : Model π S x (fun _ ↦ True) :=
  (show ∀ᶠ y in 𝓝 x, y ∈ S from hs).mono fun _ hy ↦ iff_true_intro hy

end TopologyByExample.FixedPointIndex.Cubical
