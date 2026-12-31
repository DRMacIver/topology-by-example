/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CommutingPairs.Paths
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Transport of paths with identified endpoints

We keep track of the images of path classes without fixing a particular
choice of casts at their endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Path.Homotopic.Quotient

namespace TopologyByExample.PolygonCover

variable {X Y Z W : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [TopologicalSpace W]
  {a b c : X} {u v w : Y} {f : C(X, Y)}

/-- The path class has the stated image after identifying the endpoints. -/
def Sent (f : C(X, Y)) (p : Arc a b) (q : Arc u v) : Prop :=
  ∃ h : f a = u, ∃ k : f b = v, p.map f = q.cast h k

namespace Sent

variable {p : Arc a b} {q : Arc u v}

theorem direct (f : C(X, Y)) (p : Arc a b) : Sent f p (p.map f) :=
  ⟨rfl, rfl, (cast_rfl_rfl _).symm⟩

theorem symm (h : Sent f p q) : Sent f p.symm q.symm := by
  obtain ⟨rfl, rfl, e⟩ := h
  rw [cast_rfl_rfl] at e
  subst q
  obtain ⟨p, rfl⟩ := mk_surjective p
  exact direct f _

theorem trans {r : Arc b c} {s : Arc v w} (hp : Sent f p q) (hr : Sent f r s) :
    Sent f (p.trans r) (q.trans s) := by
  obtain ⟨rfl, rfl, e⟩ := hp
  obtain ⟨_, rfl, e'⟩ := hr
  rw [cast_rfl_rfl] at e e'
  rw [← e, ← e', ← map_trans]
  exact direct f _

theorem image {r : Arc u v} (hp : Sent f p q) (hr : Sent f p r) : q = r := by
  obtain ⟨rfl, rfl, e⟩ := hp
  obtain ⟨_, _, e'⟩ := hr
  rw [cast_rfl_rfl] at e e'
  exact e.symm.trans e'

theorem diagram (hp : Sent f p q) {g : C(Z, W)} (k : C(X, Z)) (l : C(Y, W))
    (he : g.comp k = l.comp f) : Sent g (p.map k) (q.map l) := by
  obtain ⟨rfl, rfl, e⟩ := hp
  rw [cast_rfl_rfl] at e
  have h : Sent (g.comp k) p (q.map l) := by
    rw [he, ← e, ← map_comp]
    exact direct _ _
  obtain ⟨h₀, h₁, H⟩ := h
  rw [map_comp] at H
  exact ⟨h₀, h₁, H⟩

theorem pre (hp : Sent f p q) {g : C(Z, Y)} (k : C(X, Z)) (he : g.comp k = f) :
    Sent g (p.map k) q := by
  have h := hp.diagram (g := g) k (ContinuousMap.id _) he
  rw [map_id] at h
  exact h

theorem lift (cov : IsCoveringMap f) (q : Arc u v) (a : X) (ha : f a = u) :
    ∃ b : X, ∃ p : Arc a b, Sent f p q := by
  let e : f ⁻¹' {u} := ⟨a, ha⟩
  exact ⟨_, cov.liftPathQuotient q e, ha, (cov.monodromy q e).property,
    cov.map_liftPathQuotient q e⟩

theorem terminal (hp : Sent f p q) (cov : IsCoveringMap f) {e : f ⁻¹' {u}}
    (ha : e.val = a) : (cov.monodromy q e).val = b := by
  subst a
  obtain ⟨hu, hv, h⟩ := hp
  exact congrArg Subtype.val (cov.monodromy_eq_of_map_eq (ey := ⟨b, hv⟩) p h)

theorem endpoint {r : Arc a c} (hp : Sent f p q) (hr : Sent f r q) (cov : IsCoveringMap f) :
    b = c := by
  let e : f ⁻¹' {u} := ⟨a, hp.choose⟩
  exact (hp.terminal cov (e := e) rfl).symm.trans (hr.terminal cov rfl)

theorem injective {r : Arc a b} (hp : Sent f p q) (hr : Sent f r q) (cov : IsCoveringMap f) :
    p = r := by
  obtain ⟨h, k, e⟩ := hp
  obtain ⟨_, _, e'⟩ := hr
  exact cov.injective_path_homotopic_map _ _ (e.trans e'.symm)

end Sent

end TopologyByExample.PolygonCover
