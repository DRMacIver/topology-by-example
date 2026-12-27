/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Stabilize
public import TopologyByExample.Theorems.Accessible.Factor
public import TopologyByExample.Theorems.Accessible.Refinement

/-!
# Choosing each contour and drawing

At each step the speed requirement comes from the current drawing.
Choose a late enough stage with both traces stable, then apply the
common factorization to get an oriented walk between the contours.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

variable {X : Type*} [MetricSpace X] {p : X} {S : System p}

/-- The largest magnitude on a genuine contour. -/
def Pending.size (P : Pending S) := max P.l P.r

theorem Pending.advance (P : Pending S) (N : ℕ) :
    ∃ (Q : Pending S) (s : ℤ → ℤ), P.a < Q.a ∧ Slow s N 4 ∧
      (∀ i, (s i).natAbs ≤ P.size) ∧ (∀ i, P.t (s i) = S.bond P.a Q.a i) ∧
      Oriented (s ∘ Q.t) := by
  obtain ⟨c, hc, hbc, hN, J, hJ, hj⟩ := S.thin P.b N P.infinite
  obtain ⟨Q, rfl, hQ⟩ := pending_exists S c hJ
  obtain ⟨_, hcd, hb⟩ := hj Q.b hQ
  have ha := (P.stable _ hc).2
  rw [S.bond_comp P.lt.le hbc.le] at ha
  obtain ⟨s, hs, hi, he, ho⟩ := common_factor P.shape (S.walk P.a P.b) (S.walk P.b Q.a)
    P.parallel ha
  have hh : P.t ∘ s = S.bond P.a Q.a := by
    rw [S.bond_comp P.lt.le hbc.le]
    exact funext he
  have hslow : Slow (P.t ∘ s) N 1 := by
    rw [hh]
    exact (S.bond_slow (P.lt.trans hbc)).mono hN
  refine ⟨Q, s, P.lt.trans hbc, P.shape.slow hs hi hslow, fun i ↦ ?_,
    fun i ↦ congrFun hh i, ho Q.t Q.shape.walk ?_⟩
  · have := hi i
    rw [inside, mem_Icc] at this
    unfold size
    omega
  have hpar := Q.parallel.comp (S.bond P.b Q.a)
  rw [S.bond_comp hbc.le hcd.le] at hb
  exact ⟨hb.1.trans hpar.1.symm, hb.2.trans hpar.2.symm⟩

/-- A stage of the construction, comprising a stabilized contour and
the chart in which to draw its chain. -/
structure Stage (S : System p) where
  /-- A contour at an original frame. -/
  node : Pending S
  /-- Rectangles indexed by the contour's domain. -/
  layout : Layout

/-- Conditions linking one stage to its successor via an integer lift. -/
structure Next (A B : Stage S) (s : ℤ → ℤ) (ε : ℝ) : Prop where
  /-- The original frame index increases. -/
  lt : A.node.a < B.node.a
  /-- Lift to the previous contour. -/
  walk : Walk s
  /-- The lift only uses genuine contour labels. -/
  bound : ∀ i, (s i).natAbs ≤ A.node.size
  /-- Exact factorization of the original bond. -/
  value : ∀ i, A.node.t (s i) = S.bond A.node.a B.node.a i
  /-- Nesting of rectangles and control of their diameters. -/
  refines : Refines A.layout B.layout (s ∘ B.node.t) B.node.size ε

theorem Stage.next (A : Stage S) {ε : ℝ} (hε : 0 < ε) :
    ∃ (B : Stage S) (s : ℤ → ℤ), Next A B s ε := by
  obtain ⟨N, hn⟩ := A.layout.refine A.node.size hε
  obtain ⟨Q, s, hq, hs, hb, he, ho⟩ := A.node.advance N
  obtain ⟨F, hf⟩ := hn (s ∘ Q.t) (hs.precomp Q.shape.walk) ho (fun i ↦ hb (Q.t i)) Q.size
  exact ⟨⟨Q, F⟩, s, hq, hs.toWalk, hb, he, hf⟩

/-- A sequence of the required stages. -/
structure Tower (S : System p) where
  /-- A stabilized contour and drawing at each stage. -/
  stage : ℕ → Stage S
  /-- Each lift goes from the next original frame to this contour. -/
  lift : ℕ → ℤ → ℤ
  /-- The successive stages fit and their mesh tends to zero. -/
  next : ∀ n, Next (stage n) (stage (n + 1)) (lift n) (mesh (n + 1))

theorem tower_exists (S : System p) : Nonempty (Tower S) := by
  obtain ⟨P, _⟩ := pending_exists S 0 (Set.infinite_univ : (univ : Set ℕ).Infinite)
  let A : Stage S := ⟨P, Chart.ident, 1, zero_lt_one⟩
  choose f s h using fun (n : ℕ) (B : Stage S) ↦ B.next (mesh_pos (n + 1))
  let g (n : ℕ) : Stage S := Nat.rec A f n
  exact ⟨⟨g, fun n ↦ s n (g n), fun n ↦ h n (g n)⟩⟩

end TopologyByExample.Accessible
