/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LinkedTracksBasic
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.TypeStar

/-!
# Functions and cozero sets on linked tracks

Maps to T₁ spaces are functions on the labels whose restrictions along
all tracks are continuous. The F-space condition on the branch passes
to the whole linked space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LinkedTracks

open Space

variable {τ B X Y : Type*} [TopologicalSpace B] [TopologicalSpace Y] (t : τ → B → X)

/-- A function on labels gives a continuous map precisely when all tracks
give continuous composites. -/
theorem continuous_comp_value (f : X → Y) :
    Continuous (f ∘ value t) ↔ ∀ a, Continuous (f ∘ t a) := by
  constructor
  · exact fun h a ↦ h.comp (vertex_continuous t a)
  · exact fun h ↦ continuous_def.mpr fun _ ho ↦
      ⟨fun a ↦ ho.preimage (h a), fun _ _ hx ↦ hx.elim id id⟩

/-- A link and both its endpoints have the same value in a T₁ space. -/
theorem factor [T1Space Y] {g : Space t → Y} (hg : Continuous g) (z : Space t) :
    g z = g (root (value t z)) := by
  cases z with
  | root => rfl
  | vertex a b =>
    exact ((link_vertex t a b).map hg).eq.symm.trans ((link_root t a b).map hg).eq
  | link a b => exact ((link_root t a b).map hg).eq

/-- The track criterion for maps into a T₁ space. -/
theorem functions [T1Space Y] (g : Space t → Y) :
    Continuous g ↔ ∃ f : X → Y, (∀ a, Continuous (f ∘ t a)) ∧ g = f ∘ value t := by
  constructor
  · intro hg
    have he : g = (g ∘ root) ∘ value t := funext (factor t hg)
    exact ⟨g ∘ root, (continuous_comp_value t _).mp (he ▸ hg), he⟩
  · rintro ⟨f, hf, rfl⟩
    exact (continuous_comp_value t f).mpr hf

/-- Boolean functions detect preconnectedness. -/
theorem preconnected (h : ∀ f : X → Bool, (∀ a, Continuous (f ∘ t a)) →
    ∀ x y, f x = f y) : PreconnectedSpace (Space t) := by
  refine preconnectedSpace_of_forall_constant fun g hg a b ↦ ?_
  obtain ⟨f, hf, rfl⟩ := (functions t g).mp hg
  exact h f hf _ _

private theorem root_closure (f : C(Space t, ℝ)) {x : X}
    (h : root x ∈ closure {z | f z ≠ 0}) : f (root x) ≠ 0 := by
  obtain ⟨z, hz, hf⟩ := mem_closure_iff.mp h _ (isOpen_star t x) (Or.inl rfl)
  rcases hz with rfl | ⟨a, b, rfl, rfl⟩
  · exact hf
  · exact fun he ↦ hf (((link_root t a b).map f.continuous).eq.trans he)

private theorem link_closure (f : C(Space t, ℝ)) {a : τ} {b : B}
    (h : link a b ∈ closure {z | f z ≠ 0}) : f (link a b) ≠ 0 := by
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.mp h _ (isOpen_link t a b) rfl
  exact hx

private theorem vertex_closure (f : C(Space t, ℝ)) {a : τ} {b : B}
    (h : vertex a b ∈ closure {z | f z ≠ 0}) :
    b ∈ closure {y | f (vertex a y) ≠ 0} := by
  refine mem_closure_iff.mpr fun V ho hb ↦ ?_
  obtain ⟨z, hz, hf⟩ := mem_closure_iff.mp h _ (isOpen_patch t a ho) (.inl (mem_image_of_mem _ hb))
  rcases hz with ⟨c, hc, rfl⟩ | ⟨c, hc, rfl⟩
  · exact ⟨c, hc, hf⟩
  · exact ⟨c, hc, fun he ↦ hf (((link_vertex t a c).map f.continuous).eq.trans he)⟩

/-- The F-space condition can be tested on each copy of the branch. -/
theorem fSpace [h : FSpace B] : FSpace (Space t) := by
  refine ⟨fun f g hd ↦ disjoint_left.mpr fun {z} hf hg ↦ ?_⟩
  cases z with
  | root x => exact disjoint_left.mp hd (root_closure t f hf) (root_closure t g hg)
  | link a b => exact disjoint_left.mp hd (link_closure t f hf) (link_closure t g hg)
  | vertex a b =>
    let j : C(B, Space t) := ⟨vertex a, vertex_continuous t a⟩
    have h' := h.out (f.comp j) (g.comp j) (hd.preimage j)
    exact disjoint_left.mp h' (vertex_closure t f hf) (vertex_closure t g hg)

end TopologyByExample.LinkedTracks
