/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedGraphCut

/-!
# Lifting avoiding walks to a fixed-point-free self-map

A walk connecting the images of the endpoints of each edge must avoid
that edge. The resulting finite criterion is sufficient, even for maps
whose restriction to the vertex set is prescribed. A doubled traversal of
a neighbouring edge replaces every empty walk so that the extension has
finite fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.MarkedGraph

open CWComplexes FinGraph MarkedCoarsening

variable {G : FinGraph}

private def Route (e : G.E) {x y : G.Space} (γ : Path x y) : Prop :=
  (∀ z, (γ ⁻¹' {z}).Finite) ∧ Disjoint (range γ) (G.openEdge e)

private theorem Route.symm {e : G.E} {x y : G.Space} {γ : Path x y} (h : Route e γ) :
    Route e γ.symm :=
  ⟨fun z ↦ show (unitInterval.symm ⁻¹' (γ ⁻¹' {z})).Finite from
    (h.1 z).preimage unitInterval.symm_involutive.injective.injOn,
    by rw [Path.symm_range]; exact h.2⟩

private theorem Route.trans {e : G.E} {x y z : G.Space} {γ : Path x y} {δ : Path y z}
    (h : Route e γ) (k : Route e δ) : Route e (γ.trans δ) := by
  refine ⟨fun w ↦ ?_, by rw [Path.trans_range]; exact disjoint_union_left.mpr ⟨h.2, k.2⟩⟩
  let l (t : I) := 2 * t.val
  let r (t : I) := 2 * t.val - 1
  have hl : Injective l := fun _ _ ht ↦ Subtype.ext (mul_left_cancel₀ two_ne_zero ht)
  have hr : Injective r := fun _ _ ht ↦
    Subtype.ext (mul_left_cancel₀ two_ne_zero (sub_left_inj.mp ht))
  refine ((((h.1 w).image Subtype.val).preimage hl.injOn).union
    (((k.1 w).image Subtype.val).preimage hr.injOn)).subset ?_
  intro t ht
  change (γ.trans δ) t = w at ht
  rw [Path.trans_apply] at ht
  split at ht
  · exact Or.inl ⟨_, ht, rfl⟩
  exact Or.inr ⟨_, ht, rfl⟩

private theorem route_edge {e d : G.E} (hd : d ≠ e) :
    ∃ γ : Path (Space.vtx (G.src d)) (Space.vtx (G.tgt d)), Route e γ := by
  refine ⟨⟨⟨G.edge d, continuous_edge d⟩, edge_zero d, edge_one d⟩, fun z ↦ ?_, ?_⟩
  · change (G.edge d ⁻¹' {z}).Finite
    cases z with
    | vtx v =>
      refine ((finite_singleton (1 : I)).insert 0).subset fun t ht ↦ ?_
      change G.edge d t = Space.vtx v at ht
      rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
      · exact Or.inl rfl
      · exact Or.inr rfl
      rw [edge_of_mem_Ioo d h₀ h₁] at ht
      cases ht
    | edgePt d' r =>
      exact (finite_singleton (coord r)).subset fun t ht ↦ (eq_coord_of_edge (e := d) ht).2
  · apply disjoint_left.mpr
    rintro _ ⟨t, rfl⟩ ⟨r, hr⟩
    exact hd (eq_coord_of_edge (e := d) hr).1

private theorem route_of_reach {e : G.E} {a b : G.V}
    (h : G.GraphReach (Finset.univ.erase e) a b) :
    a = b ∨ ∃ γ : Path (Space.vtx a) (Space.vtx b), Route e γ := by
  induction h with
  | refl => exact Or.inl rfl
  | @tail b c _ step ih =>
    right
    have hbc : ∃ γ : Path (Space.vtx b) (Space.vtx c), Route e γ := by
      obtain ⟨d, hd, h⟩ := step
      obtain ⟨γ, hγ⟩ := route_edge (Finset.mem_erase.mp hd).1
      rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact ⟨γ, hγ⟩
      exact ⟨γ.symm, hγ.symm⟩
    obtain ⟨δ, hδ⟩ := hbc
    rcases ih with rfl | ⟨γ, hγ⟩
    · exact ⟨δ, hδ⟩
    exact ⟨γ.trans δ, hγ.trans hδ⟩

private theorem routes (h : NoIsolates G) {f : G.V → G.V} (hf : AvoidsEdges G f) (e : G.E) :
    ∃ γ : Path (Space.vtx (f (G.src e))) (Space.vtx (f (G.tgt e))), Route e γ := by
  rcases route_of_reach (hf.2 e) with he | hr
  · obtain ⟨d, hd⟩ := h (f (G.src e))
    have hne : d ≠ e := by
      rintro rfl
      exact hd.elim (fun h ↦ hf.1 _ h.symm) (fun h ↦ hf.1 _ (h.trans he).symm)
    obtain ⟨γ, hγ⟩ := route_edge hne
    rw [← he]
    rcases hd with h | h
    · rw [← h]
      exact ⟨γ.trans γ.symm, hγ.trans hγ.symm⟩
    rw [← h]
    exact ⟨γ.symm.trans γ, hγ.symm.trans hγ⟩
  exact hr

/-- Any prescribed avoiding vertex map extends to a fixed-point-free
continuous self-map with finite fibres on the original graph. -/
theorem extension (h : NoIsolates G) {f : G.V → G.V} (hf : AvoidsEdges G f) :
    ∃ F : G.Space → G.Space, Continuous F ∧ (∀ v, F (Space.vtx v) = Space.vtx (f v)) ∧
      (∀ y, (F ⁻¹' {y}).Finite) ∧ ∀ x, F x ≠ x := by
  choose γ hγ using routes h hf
  let F : G.Space → G.Space
    | .vtx v => .vtx (f v)
    | .edgePt e r => γ e (coord r)
  have he (e : G.E) : F ∘ G.edge e = γ e := by
    funext t
    rw [comp_apply]
    rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
    · rw [edge_zero, Path.source]
    · rw [edge_one, Path.target]
    rw [edge_of_mem_Ioo e h₀ h₁]
    rfl
  refine ⟨F, (FinGraph.continuous_iff _).mpr (fun e ↦ by rw [he]; exact (γ e).continuous),
    fun _ ↦ rfl, fun y ↦ ?_, fun x hx ↦ ?_⟩
  · refine (finite_iUnion fun e ↦ ((hγ e).1 y).image (G.edge e)).subset fun x hx ↦ ?_
    obtain ⟨e, t, rfl⟩ : ∃ e t, G.edge e t = x := by
      cases x with
      | vtx v =>
        obtain ⟨e, he⟩ := h v
        exact ⟨e, mem_edge_iff.mpr he⟩
      | edgePt e r => exact ⟨e, coord r, edge_coord e r⟩
    exact mem_iUnion.mpr ⟨e, t, by rw [← he]; exact hx, rfl⟩
  · cases x with
    | vtx v => exact hf.1 _ (Space.vtx.inj hx)
    | edgePt e r =>
      exact disjoint_left.mp (hγ e).2 ⟨coord r, hx⟩ ⟨r, rfl⟩

/-- The avoiding walk criterion is necessary and sufficient even with a
prescribed vertex map. Every successful prescription has a finite-to-one
extension. -/
theorem extends_iff (h : NoIsolates G) (f : G.V → G.V) :
    (∃ F : Full G → Full G, Continuous F ∧ (∀ x, F x ≠ x) ∧
      ∀ v, F (mk (Space.vtx v)) = mk (Space.vtx (f v))) ↔ AvoidsEdges G f := by
  constructor
  · rintro ⟨F, hc, hn, he⟩
    obtain ⟨g, hg, hg'⟩ := avoidsEdges_of_map h F hc hn
    have : f = g := funext fun v ↦ Space.vtx.inj (congrArg val ((he v).symm.trans (hg' v)))
    exact this.symm ▸ hg
  intro hf
  obtain ⟨F, hc, he, hfin, hn⟩ := extension h hf
  have hm : MapsTo F (vertices G univ) (vertices G univ) := by
    rintro _ ⟨v, _, rfl⟩
    exact ⟨f v, trivial, (he v).symm⟩
  exact ⟨_, continuous_of_mapsTo hc hm (fun y ↦ (hfin y).countable),
    fun _ h ↦ hn _ (congrArg val h), fun v ↦ congrArg mk (he v)⟩

/-- Exact finite fixed point test for a fully marked graph. -/
theorem fixedPointProperty_iff (h : NoIsolates G) :
    FixedPointProperty (Full G) ↔ ¬ ∃ f, AvoidsEdges G f := by
  constructor
  · rintro hp ⟨f, hf⟩
    obtain ⟨F, hc, hn, _⟩ := (extends_iff h f).mpr hf
    obtain ⟨x, hx⟩ := hp.out F hc
    exact hn x hx
  intro hn
  refine ⟨fun F hc ↦ ?_⟩
  by_contra! hF
  obtain ⟨f, hf, _⟩ := avoidsEdges_of_map h F hc hF
  exact hn ⟨f, hf⟩

end TopologyByExample.MarkedGraph
