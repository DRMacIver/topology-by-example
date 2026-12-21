/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitePathOrbits
public import TopologyByExample.Slices.FiniteT0.BundlePart03
import TopologyByExample.Theorems.FinitePathOrbitsTrans
import Mathlib.Topology.Subpath
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# Lifting essential loops through edges of an order complex

Subdivide a loop in a finite order into paths in principal upper sets.
Joining the endpoints of each piece via the least vertex of the
corresponding upper set gives a loop in the realization whose projection
to the finite order is homotopic to the original loop.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology unitInterval WithUpperSet

namespace TopologyByExample.McCord.Realization

variable {α : Type} [PartialOrder α] [Fintype α]

private noncomputable def project {x y : WithUpperSet α}
    (q : Path (vertex (ofUpperSet x)) (vertex (ofUpperSet y))) : Path x y :=
  (q.map comparison.continuous).cast (by simp) (by simp)

private theorem project_trans {x y z : WithUpperSet α}
    (q : Path (vertex (ofUpperSet x)) (vertex (ofUpperSet y)))
    (r : Path (vertex (ofUpperSet y)) (vertex (ofUpperSet z))) :
    project (q.trans r) = (project q).trans (project r) := by
  unfold project
  rw [Path.map_trans]
  rfl

private theorem project_refl (x : WithUpperSet α) :
    project (Path.refl (vertex (ofUpperSet x))) = Path.refl x :=
  Path.ext (funext fun _ ↦ comparison_vertex _)

omit [Fintype α] in
private theorem homotopic_in_upper {x y c : WithUpperSet α} (p q : Path x y)
    (hp : range p ⊆ Ici c) (hq : range q ⊆ Ici c) : p.Homotopic q := by
  have : ContractibleSpace (Ici c) := FinitePoset.contractibleSpace_Ici c
  let lift (r : Path x y) (hr : range r ⊆ Ici c) :
      Path (⟨x, hp ⟨0, p.source⟩⟩ : Ici c) ⟨y, hp ⟨1, p.target⟩⟩ :=
    ⟨⟨fun t ↦ ⟨r t, hr (mem_range_self t)⟩, r.continuous.subtype_mk _⟩,
      Subtype.ext r.source, Subtype.ext r.target⟩
  exact (SimplyConnectedSpace.paths_homotopic (lift p hp) (lift q hq)).map
    ⟨Subtype.val, continuous_subtypeVal⟩

private def Liftable (G : (Realization α ≃ₜ Realization α) → Prop) {x y : WithUpperSet α}
    (p : Path x y) : Prop :=
  ∃ q : Path (vertex (ofUpperSet x)) (vertex (ofUpperSet y)),
    FinitePathOrbits G q ∧ p.Homotopic (project q)

private theorem liftable_cast {G : (Realization α ≃ₜ Realization α) → Prop}
    {x y x' y' : WithUpperSet α} (p : Path x y) (hx : x' = x) (hy : y' = y) :
    Liftable G (p.cast hx hy) ↔ Liftable G p := by
  subst x' y'
  rfl

/-- If comparable vertices admit paths with finitely many parameter orbits
which project above every common lower bound, the realization admits an
essential loop with finitely many parameter orbits whenever the finite order
admits an essential loop. -/
public theorem essential_of_edges (G : (Realization α ≃ₜ Realization α) → Prop)
    (hedge : ∀ a b : α, a ≤ b ∨ b ≤ a →
      ∃ p : Path (vertex a) (vertex b), FinitePathOrbits G p ∧
        ∀ t c, c ≤ a → c ≤ b → c ≤ (p t).greatestVertex)
    (h : ∃ x : WithUpperSet α, ∃ p : Path x x, ¬p.Homotopic (Path.refl x)) :
    ∃ x : Realization α, ∃ p : Path x x,
      ¬p.Homotopic (Path.refl x) ∧ FinitePathOrbits G p := by
  have piece {x y c : WithUpperSet α} (p : Path x y) (hp : range p ⊆ Ici c) :
      Liftable G p := by
    have hx : c ≤ x := hp ⟨0, p.source⟩
    have hy : c ≤ y := hp ⟨1, p.target⟩
    obtain ⟨q, hq, hq'⟩ := hedge (ofUpperSet x) (ofUpperSet c) (Or.inr hx)
    obtain ⟨r, hr, hr'⟩ := hedge (ofUpperSet c) (ofUpperSet y) (Or.inl hy)
    refine ⟨q.trans r, hq.trans hr, homotopic_in_upper p _ hp ?_⟩
    rw [project_trans, Path.trans_range]
    refine union_subset (range_subset_iff.mpr fun t ↦ ?_) (range_subset_iff.mpr fun t ↦ ?_)
    · exact hq' t (ofUpperSet c) hx le_rfl
    · exact hr' t (ofUpperSet c) le_rfl hy
  obtain ⟨x, p, hn⟩ := h
  obtain ⟨t, ht, hm, ⟨m, hm'⟩, hs⟩ :=
    exists_monotone_Icc_subset_open_cover_unitInterval
      (c := fun c : WithUpperSet α ↦ p ⁻¹' Ici c)
      (fun c ↦ (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici c)).preimage
        p.continuous)
      (fun u _ ↦ mem_iUnion.mpr ⟨p u, le_refl (p u)⟩)
  have part (n : ℕ) : Liftable G (p.subpath 0 (t n)) := by
    induction n with
    | zero =>
      rw [ht, p.subpath_self]
      exact piece (c := p 0) _ (by simp)
    | succ n ih =>
      obtain ⟨c, hc⟩ := hs n
      have hr : range (p.subpath (t n) (t (n + 1))) ⊆ Ici c := by
        rw [p.range_subpath_of_le _ _ (hm (Nat.le_succ n))]
        exact image_subset_iff.mpr hc
      obtain ⟨q, hq, hq'⟩ := ih
      obtain ⟨r, hr, hr'⟩ := piece _ hr
      refine ⟨q.trans r, hq.trans hr, ?_⟩
      rw [project_trans]
      exact (Path.Homotopic.subpath_trans_subpath p _ _ _).symm.trans (hq'.hcomp hr')
  have hp := part m
  rw [hm' m le_rfl, p.subpath_zero_one, liftable_cast] at hp
  obtain ⟨q, hq, hpq⟩ := hp
  refine ⟨_, q, fun hnull ↦ hn (hpq.trans ?_), hq⟩
  rw [← project_refl x]
  exact (hnull.map comparison).pathCast (by simp) (by simp)

end TopologyByExample.McCord.Realization
