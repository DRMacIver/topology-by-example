/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GlimmEffros.Cover
public import TopologyByExample.Theorems.GlimmEffros.Separation
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Nested levels for a binary orbit construction

Retain a finite list of all products of the group elements used so far.
Shrink a closed neighbourhood of the first point simultaneously for all
products. Its two branches stay inside the preceding neighbourhood and
avoid the next closed approximation of orbit equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GlimmEffros

open MulAction

variable {G X : Type*} [Group G] [MetricSpace X] [MulAction G X]

/-- Data needed at the start of one level. -/
structure Level (p : Pair G X) where
  /-- All products used so far. -/
  F : Set G
  /-- There are only finitely many tests. -/
  finite : F.Finite
  /-- The neighbourhood used before translation. -/
  U : Set X
  /-- A genuine neighbourhood of the first point. -/
  nh : U ∈ 𝓝 p.x
  /-- Closedness lets the nested construction pass to limits. -/
  closed : IsClosed U

/-- The conditions imposed when extending the construction by one level. -/
structure Extends {p : Pair G X} (C : Cover G X) (n : ℕ) (L M : Level p) (g : G) : Prop where
  /-- Both possible products are retained. -/
  products : ∀ a ∈ L.F, a ∈ M.F ∧ a * g ∈ M.F
  /-- Both subtrees refine the preceding one. -/
  nested : ∀ z ∈ M.U, z ∈ L.U ∧ g • z ∈ L.U
  /-- The next closed relation misses every pair of opposite branches. -/
  apart : ∀ z ∈ M.U, ∀ w ∈ M.U, (z, g • w) ∈ separated L.F (C.R n)
  /-- The diameters of the translated sets tend to zero. -/
  small : ∀ a ∈ M.F, ∀ z ∈ M.U, ∀ w ∈ M.U, dist (a • z) (a • w) < 1 / ((n : ℝ) + 1)

variable [ContinuousConstSMul G X]

/-- Any level can be extended. -/
theorem Level.extend {p : Pair G X} (C : Cover G X) (n : ℕ) (L : Level p) :
    ∃ (M : Level p) (g : G), Extends C n L M g := by
  obtain ⟨g, hg, hs⟩ := p.split L.nh L.finite (C.closed n) (C.subset n)
  let F := L.F ∪ (fun a ↦ a * g) '' L.F
  have hF : F.Finite := L.finite.union (L.finite.image _)
  let D : Set (X × X) := ⋂ a ∈ F,
    {v | dist (a • v.1) (a • v.2) < 1 / ((n : ℝ) + 1)}
  have hD : IsOpen D := by
    refine hF.isOpen_biInter fun a _ ↦ isOpen_lt ?_ continuous_const
    exact ((continuous_const_smul a).comp continuous_fst).dist
      ((continuous_const_smul a).comp continuous_snd)
  have hd : (p.x, p.x) ∈ D := by
    refine mem_iInter₂.mpr fun a _ ↦ ?_
    simp only [mem_ofPred_eq, dist_self]
    positivity
  let A := (fun v : X × X ↦ (v.1, g • v.2)) ⁻¹' separated L.F (C.R n)
  have hA : IsOpen A := (isOpen_separated L.finite (C.closed n)).preimage
    (continuous_fst.prodMk ((continuous_const_smul g).comp continuous_snd))
  have h : D ∩ A ∈ 𝓝 (p.x, p.x) := inter_mem (hD.mem_nhds hd) (hA.mem_nhds hs)
  obtain ⟨V, hV, W, hW, hvw⟩ := mem_nhds_prod_iff.mp h
  have h₀ : (fun z ↦ g • z) ⁻¹' interior L.U ∈ 𝓝 p.x :=
    (continuous_const_smul g).continuousAt (isOpen_interior.mem_nhds hg)
  obtain ⟨U, hu, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
    (inter_mem (inter_mem L.nh h₀) (inter_mem hV hW))
  have hpair {z w} (hz : z ∈ U) (hw : w ∈ U) : (z, w) ∈ D ∩ A :=
    hvw ⟨(hsub hz).2.1, (hsub hw).2.2⟩
  refine ⟨⟨F, hF, U, hu, hc⟩, g, ?_⟩
  exact ⟨fun a ha ↦ ⟨Or.inl ha, Or.inr ⟨a, ha, rfl⟩⟩,
    fun _ hz ↦ ⟨(hsub hz).1.1, interior_subset (hsub hz).1.2⟩,
    fun _ hz _ hw ↦ (hpair hz hw).2,
    fun a ha _ hz _ hw ↦ mem_iInter₂.mp (hpair hz hw).1 a ha⟩

end TopologyByExample.GlimmEffros
