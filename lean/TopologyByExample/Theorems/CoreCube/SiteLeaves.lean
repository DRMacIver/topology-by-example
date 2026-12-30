/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowLeaves
public import TopologyByExample.Theorems.CoreCube.SiteExtension
import TopologyByExample.Theorems.RefinementPullbacks

/-!
# Row obstructions after attachment at several sites

Finite-dimensional shrinkings and point-finite refinements descend along
the projection. Closed discrete sets of row terminals remain closed and
discrete, since no new point is mapped to a row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.CoreCube.SiteExtension

open Space

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

/-- The projection has no additional points over any set of row points. -/
theorem preimage_rows {D : Set (Bare A)} (hD : ∀ x ∈ D, ∃ r i, x = row r i) :
    L.r ⁻¹' D = L.i '' D := by
  ext y
  constructor
  · intro hy
    obtain ⟨r, i, he⟩ := hD (L.r y) hy
    exact ⟨L.r y, hy, (congrArg L.i he).trans (L.row_unique he).symm⟩
  · rintro ⟨x, hx, rfl⟩
    exact mem_preimage.mpr ((L.left x).symm ▸ hx)

/-- Bounded families of terminal points stay closed and discrete. -/
theorem closed_discrete_terminals {D : Set (Bare A)} (n : ℕ)
    (hD : ∀ x ∈ D, ∃ r : A.Index, (r.1 ∈ A.active → r.2 < n) ∧ x = row r none) :
    IsClosed (L.i '' D) ∧ IsDiscrete (L.i '' D) := by
  obtain ⟨hc, hd⟩ := Space.closed_discrete_terminals n hD
  refine ⟨?_, hd.image L.emb.isEmbedding.isInducing⟩
  rw [← L.preimage_rows]
  · exact hc.preimage L.cont
  · intro x hx
    obtain ⟨r, _, he⟩ := hD x hx
    exact ⟨r, none, he⟩

/-- One site has two distinct terminal specializations forming a closed discrete pair. -/
theorem terminal_pair :
    ∃ x y : Y, x ≠ y ∧ L.sectionMap A.p.val ⤳ x ∧ L.sectionMap A.p.val ⤳ y ∧
      IsClosed ({x, y} : Set Y) ∧ IsDiscrete ({x, y} : Set Y) := by
  let x : Bare A := row (A.p, 0) none
  let y : Bare A := row (A.p, 1) none
  have hne : x ≠ y := fun he ↦ Nat.zero_ne_one (congrArg Prod.snd (row.inj he).1)
  refine ⟨L.i x, L.i y, L.emb.injective.ne hne,
    (foot_specializes x).map L.emb.continuous, (foot_specializes y).map L.emb.continuous, ?_⟩
  rw [← image_singleton, ← image_insert_eq]
  refine L.closed_discrete_terminals 2 ?_
  intro z hz
  rcases mem_insert_iff.mp hz with hx | hy
  · exact ⟨(A.p, 0), fun _ ↦ Nat.zero_lt_succ _, hx⟩
  · exact ⟨(A.p, 1), fun _ ↦ Nat.lt_succ_self _, hy⟩

include L

/-- A finite bound on the multiplicity of shrinkings would apply on the retract. -/
theorem not_finiteDimensional : ¬FiniteDimensionalSpace Y := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  refine Space.not_finiteDimensional (A := A) (S := Empty) (T := Empty) ⟨n, ?_⟩
  intro m U ho hc
  obtain ⟨V, hv, hs, he, hm⟩ := hn m (fun j ↦ L.r ⁻¹' U j)
    (fun j ↦ (ho j).preimage L.cont) (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun j ↦ L.i ⁻¹' V j, fun j ↦ (hv j).preimage L.emb.continuous, ?_,
    by rw [← preimage_iUnion, he, preimage_univ], fun x ↦ hm (L.i x)⟩
  intro j x hx
  exact L.left x ▸ (show L.r (L.i x) ∈ U j from hs j hx)

/-- A single spine in the retract obstructs countable metacompactness. -/
theorem not_countablyMetacompact : ¬CountablyMetacompactSpace Y :=
  fun _ ↦ Space.not_countablyMetacompact
    (countablyMetacompactSpace_of_retract L.emb.continuous L.cont L.left)

/-- The zeroth-row terminals are closed and discrete even in the enlarged space. -/
theorem not_limitPointCompact (hd : A.D.Infinite) :
    ¬∀ D : Set Y, D.Infinite → ∃ x, AccPt x (𝓟 D) := by
  intro h
  let f : A.D → Bare A := fun d ↦ row (d, 0) none
  have hf : Injective f := fun _ _ e ↦ congrArg Prod.fst (row.inj e).1
  have : Infinite A.D := hd.to_subtype
  obtain ⟨x, hx⟩ := h _ ((infinite_range_of_injective hf).image L.emb.injective.injOn)
  have hc : IsClosed (L.i '' range f) ∧ IsDiscrete (L.i '' range f) := by
    refine L.closed_discrete_terminals 1 ?_
    rintro _ ⟨d, rfl⟩
    exact ⟨(d, 0), fun _ ↦ zero_lt_one, rfl⟩
  exact hx.ne (isClosed_and_discrete_iff.mp hc x).eq_bot

end TopologyByExample.CoreCube.SiteExtension
