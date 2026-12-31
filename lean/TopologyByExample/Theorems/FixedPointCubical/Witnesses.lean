/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Clearance
public import TopologyByExample.Theorems.FixedPointCubical.TwoFamilies
public import TopologyByExample.Theorems.FixedPointCubical.Untangle
import Mathlib.Tactic.Linarith

/-!
# Two compact witnesses to clearance

Group the contacts in two disjoint compact sets so that for each
group a compact connected subset of the wall joins the anchors
without meeting that group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

variable {B₀ B₁ K L : Set Pt}

/-- An obstruction has a bypass if some compact connected set avoids it. -/
structure Bypass (S B : Set Pt) (a b : Pt) (K : Set Pt) : Prop where
  compact : IsCompact K
  connected : IsPreconnected K
  subset : K ⊆ S
  left : a ∈ K
  right : b ∈ K
  avoids : Disjoint B K

/-- Contacts with the wall split into two separated sets with bypasses. -/
def TwoBypasses (S B : Set Pt) (a b : Pt) : Prop :=
  ∃ B₀ B₁ K L : Set Pt, IsCompact B₀ ∧ IsCompact B₁ ∧ Disjoint B₀ B₁ ∧
    B ∩ S ⊆ B₀ ∪ B₁ ∧ Bypass S B₀ a b K ∧ Bypass S B₁ a b L

namespace Tiling

variable (A : Tiling S h) {p q : A.N}

theorem split_sides (hd : Clearance h B₀ B₁) (f : A.F) :
    AllSides (A.missing B₀) f ∨ AllSides (A.missing B₁) f := by
  by_contra! hn
  obtain ⟨e, he, hn₀⟩ := not_forall.mp hn.1 |>.imp fun _ h ↦ not_imp.mp h
  obtain ⟨d, hd', hn₁⟩ := not_forall.mp hn.2 |>.imp fun _ h ↦ not_imp.mp h
  obtain ⟨x, hx, hx'⟩ := Set.not_subset.mp (show ¬A.bar e ⊆ B₀ᶜ from hn₀)
  obtain ⟨y, hy, hy'⟩ := Set.not_subset.mp (show ¬A.bar d ⊆ B₁ᶜ from hn₁)
  have hw := hd _ (not_not.mp hx') _ (not_not.mp hy')
  linarith [dist_triangle x (A.origin f) y, dist_comm (A.origin f) x,
    A.face_dist he hx, A.face_dist hd' hy]

theorem clear_two (ho : A.Room O p q) (hb : IsCompact B)
    (hsub : B ∩ S ⊆ B₀ ∪ B₁) (hk : Bypass S B₀ (A.pt p) (A.pt q) K)
    (hl : Bypass S B₁ (A.pt p) (A.pt q) L)
    (hd : Clearance h B₀ B₁) (hd₀ : Clearance h B₀ K) (hd₁ : Clearance h B₁ L) :
    ∃ g : Pt ≃ₜ Pt, Slide O S g ∧ Disjoint (g '' B) (A.graph univ) := by
  have hx := A.through hk.connected hk.subset hk.left hk.right hd₀
  have hy := A.through hl.connected hl.subset hl.left hl.right hd₁
  apply A.clear_graph ho hb _ _
    (hx.inter hy A.genuine A.simple (A.split_sides hd))
  · intro he
    exact (hsub ⟨he, A.mem p⟩).elim (fun h ↦ disjoint_left.mp hk.avoids h hk.left)
      (fun h ↦ disjoint_left.mp hl.avoids h hl.left)
  intro e he x hx' h
  exact (hsub ⟨h, A.bar_subset e hx'⟩).elim (he.1 hx') (he.2 hx')

end Tiling

end TopologyByExample.FixedPointIndex.Cubical
