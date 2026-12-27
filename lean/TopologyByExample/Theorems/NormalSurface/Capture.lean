/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Approach
public import TopologyByExample.Theorems.NormalSurface.Requests
public import Mathlib.Topology.Order.DenselyOrdered

/-!
# Capturing the new ray in the closure of old sets

There are only countably many basic open sets to meet. Arrange
simultaneous capture in the interior of the ray, then take the closure
once more to include the endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

open TopologicalSpace

variable {a : ℝ} {f : Chart} {A : Set (Set Point)}

/-- An old set and a basic open target admitting an interior point of the new ray. -/
def jobs (f : Chart) (a : ℝ) (A : Set (Set Point)) : Set (Set Point × Set (ℝ × ℝ)) :=
  {j | j.1 ∈ A ∧ j.2 ∈ countableBasis (ℝ × ℝ) ∧ Approaches f a j.1 ∧
    ∃ r : ℝ, 0 < r ∧ (a, tip r) ∈ j.2}

theorem solve (hb : f.Extends base) (h : Fresh f a) (hc : A.Countable) :
    ∃ w : Pin a, ∀ j ∈ jobs f a A, ∃ x, Lands f j.1 j.2 x (w.w x) := by
  have ht : (jobs f a A).Countable := by
    apply (hc.prod (countable_countableBasis (ℝ × ℝ))).mono
    intro j hj
    exact ⟨hj.1, hj.2.1⟩
  rcases (jobs f a A).eq_empty_or_nonempty with he | hn
  · refine ⟨⟨fun x ↦ dist x a, continuous_id.dist continuous_const, dist_self _, ?_⟩, ?_⟩
    · exact fun _ hx ↦ dist_pos.mpr hx
    simp only [he, notMem_empty, false_implies, implies_true]
  have := ht.to_subtype
  have := hn.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (jobs f a A)
  let R (n : ℕ) := Lands f (e n).val.1 (e n).val.2
  have hr (n) (ε : ℝ) (hε : 0 < ε) :
      ∃ x v, x ≠ a ∧ dist x a < ε ∧ 0 < v ∧ v ≤ ε ∧ R n x v := by
    obtain ⟨_, hv, hd, r, hr, hy⟩ := (e n).property
    exact hd.place hb h ((isBasis_countableBasis _).isOpen hv) hr hy ε hε
  obtain ⟨w, hw⟩ := realise a R hr
  refine ⟨w, fun j hj ↦ ?_⟩
  obtain ⟨n, hn⟩ := he ⟨j, hj⟩
  simpa only [R, hn] using hw n

/-- Ordinary plane coordinates, including the value one outside the domain. -/
def Chart.coord (g : Chart) (p : Point) : ℝ × ℝ := (p.x, g.z p)

/-- The entire vertical ray over a is in the closure, in the coordinates of g. -/
def Captures (g : Chart) (a : ℝ) (D : Set Point) : Prop :=
  ∀ r : ℝ, 0 ≤ r → g.coord ⟨a, r⟩ ∈ closure (g.coord '' D)

theorem capture (hb : f.Extends base) (h : Fresh f a) (hc : A.Countable) :
    ∃ w : Pin a, ∀ D ∈ A, Approaches f a D → Captures (w.extend hb.sub h) a D := by
  obtain ⟨w, hw⟩ := solve hb h hc
  let g := w.extend hb.sub h
  refine ⟨w, fun D hd he ↦ ?_⟩
  have hpos (r : ℝ) (hr : 0 < r) : (a, tip r) ∈ closure (g.coord '' D) := by
    apply (isBasis_countableBasis _).mem_closure_iff.mpr
    intro V hV hv
    obtain ⟨x, p, hp, hx, hxv⟩ := hw (D, V) ⟨hd, hV, he, r, hr, hv⟩
    refine ⟨_, hxv, p, hp, Prod.ext hx ?_⟩
    change w.height f p = scale (w.w x) (f.z p)
    rw [w.old (he.old hp), hx]
  intro r hr
  have ht : ContinuousAt (fun s ↦ (a, tip s)) r :=
    continuousAt_const.prodMk (ContinuousAt.div_const
      (continuousAt_const.add (continuousAt_id.div (continuousAt_id.add continuousAt_const)
        (by dsimp; linarith))) _)
  have hr' : r ∈ closure (Ioi (0 : ℝ)) := by rw [closure_Ioi]; exact hr
  have hm := mem_closure_image ht hr'
  have hi : (fun s ↦ (a, tip s)) '' Ioi 0 ⊆ closure (g.coord '' D) := by
    rintro _ ⟨s, hs, rfl⟩
    exact hpos s hs
  change (a, w.height f ⟨a, r⟩) ∈ closure (g.coord '' D)
  rw [w.added (h r hr) rfl]
  exact closure_minimal hi isClosed_closure hm

end TopologyByExample.NormalSurface
