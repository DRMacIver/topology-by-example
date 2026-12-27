/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Projection
public import TopologyByExample.Theorems.WhitneyVariation.Graph
public import TopologyByExample.Theorems.FibreInterpolation.Splice

/-!
# Narrow open neighbourhoods of graphs

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable {X : Type*} [MetricSpace X] {H R U V : Set (X × X)} {ε : ℝ}

/-- All vertical sections of a relation have pairwise distances strictly below the bound. -/
def Narrow (U : Set (X × X)) (ε : ℝ) : Prop :=
  ∀ x y z, (x, y) ∈ U → (x, z) ∈ U → dist y z < ε

/-- An open relation refining a prescribed neighbourhood with controlled vertical width. -/
structure Thin (H R : Set (X × X)) (ε : ℝ) (U : Set (X × X)) : Prop where
  /-- The relation is open. -/
  opened : IsOpen U
  /-- Even the closure lies inside the prescribed relation. -/
  smaller : closure U ⊆ R
  /-- A bound on the width of vertical sections. -/
  width : Narrow U ε
  /-- The prescribed graph is retained. -/
  keeps : H ⊆ U

theorem Thin.joined (hu : Thin H R ε U) (hv : Thin H R ε V) {P Q : Set X}
    (hp : IsClosed P) (hq : IsClosed Q) (hpq : ∀ x, x ∈ P ∨ x ∈ Q) :
    Thin H R ε (join P Q U V) := by
  refine ⟨isOpen_join hp hq hu.opened hv.opened, ?_, ?_,
    fun _ h ↦ ⟨fun _ ↦ hu.keeps h, fun _ ↦ hv.keeps h⟩⟩
  · have hsub : join P Q U V ⊆ U ∪ V := fun p h ↦ (hpq p.1).imp h.1 h.2
    apply (closure_mono hsub).trans
    rw [closure_union]
    exact union_subset hu.smaller hv.smaller
  · intro x y z hy hz
    rcases hpq x with p | q
    · exact hu.width _ _ _ (hy.1 p) (hz.1 p)
    · exact hv.width _ _ _ (hy.2 q) (hz.2 q)

variable {B : Type*} [MetricSpace B] {d e : Projection X B} {b : B}

/-- Optionally require a homeomorphism on a single prescribed part. -/
def Prescribed (d e : Projection X B) (H : Set (X × X)) : Prop :=
  H = ∅ ∨ ∃ (b : B) (u : (d.part b : Set X) ≃ₜ (e.part b : Set X)), H = traceGraph u

theorem Prescribed.swap (h : Prescribed d e H) : Prescribed e d (Prod.swap ⁻¹' H) := by
  rcases h with rfl | ⟨a, u, rfl⟩
  · exact Or.inl rfl
  refine Or.inr ⟨a, u.symm, ?_⟩
  ext ⟨x, y⟩
  constructor
  · rintro ⟨z, hz⟩
    change (z.val, (u z).val) = (y, x) at hz
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hz
    exact ⟨u z, by simp⟩
  · rintro ⟨z, hz⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj hz
    exact ⟨u.symm z, by simp⟩

theorem graph_inj {A C : Set X} (u : A ≃ₜ C) : InjOn Prod.fst (traceGraph u) := by
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ h
  obtain rfl : x = y := Subtype.ext h
  rfl

/-- Adjoin the prescribed graph to the chosen local graph before making the
open set narrow. The two domains are disjoint unless they are the same part. -/
theorem Prescribed.thin (h : Prescribed d e H) (ht : H ⊆ R)
    (ha : Admits (d.part b) (e.part b) R) (hr : IsOpen R) (hε : 0 < ε) :
    ∃ U, Thin H R ε U ∧ Admits (d.part b) (e.part b) U := by
  have aux {G : Set (X × X)} (hc : IsCompact G) (hi : InjOn Prod.fst G) (hs : G ⊆ R)
      (hh : H ⊆ G) (hg : Admits (d.part b) (e.part b) G) :
      ∃ U, Thin H R ε U ∧ Admits (d.part b) (e.part b) U := by
    obtain ⟨U, ho, hu, hn, hgu⟩ := narrow_graph hc hi hr hs hε
    obtain ⟨v, hv⟩ := hg
    exact ⟨U, ⟨ho, hu, hn, hh.trans hgu⟩, v, fun x ↦ hgu (hv x)⟩
  obtain ⟨v, hv⟩ := ha
  have hvc := compact_graph (d.part b).isCompact v
  have hsv : traceGraph v ⊆ R := range_subset_iff.mpr hv
  rcases h with rfl | ⟨a, u, rfl⟩
  · exact aux hvc (graph_inj v) hsv (empty_subset _) ⟨v, fun x ↦ mem_range_self x⟩
  have huc := compact_graph (d.part a).isCompact u
  by_cases hab : a = b
  · subst a
    exact aux huc (graph_inj u) ht Subset.rfl ⟨u, fun x ↦ mem_range_self x⟩
  refine aux (huc.union hvc) ?_ (union_subset ht hsv) subset_union_left
    ⟨v, fun x ↦ Or.inr (mem_range_self x)⟩
  have sep {p q} (hp : p ∈ traceGraph u) (hq : q ∈ traceGraph v) (he : p.1 = q.1) : False := by
    obtain ⟨x, rfl⟩ := hp
    obtain ⟨y, rfl⟩ := hq
    exact hab (((d.mem _ _).mp x.property).symm.trans
      ((congrArg d.q he).trans ((d.mem _ _).mp y.property)))
  rintro p (hp | hp) q (hq | hq) he
  · exact graph_inj u hp hq he
  · exact (sep hp hq he).elim
  · exact (sep hq hp he.symm).elim
  · exact graph_inj v hp hq he

end TopologyByExample.FibreInterpolation
