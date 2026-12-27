/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricExtension.Symmetry

/-!
# Eliminating shortcuts one step at a time

A path shorter than the tested length has only active vertices once all shorter subpaths
respect edge lengths. In the cover, the bit is constant along such a path, preventing a shortcut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MetricExtension.Graph

variable {A V : Type} [MetricSpace A] {G : Graph A V} {x y : Cover A V}
    {m n : ℕ} {s r : ℝ}

/-- Projecting a walk preserves the number and lengths of its steps. -/
theorem Walk.project (p : G.lift.Walk x y m r) : G.Walk x.1 y.1 m r :=
  Walk.map (G := G.lift) (H := G) Prod.fst (fun h ↦ h.1) p

/-- A stationary walk has coinciding endpoints. -/
theorem Walk.eq_of_zero {u v : V} (p : G.Walk u v m r) (h : m = 0) : u = v := by
  subst m
  cases p
  rfl

/-- The vertex between two complementary subwalks of a shortcut is active. -/
theorem SoundTo.active (h : G.SoundTo n) {i : Test A V} {z : V} {k : ℕ}
    (p : G.Walk i.1 z k s) (q : G.Walk z i.2.1 m r) (hm : k + m ≤ n + 1)
    (hr : s + r < length i) : G.Active i z := by
  rintro ⟨a, b, ha, hb, hab⟩
  have hk : k ≠ 0 := fun h0 ↦ G.ne ha (p.eq_of_zero h0)
  have hl : m ≠ 0 := fun h0 ↦ G.ne hb (q.eq_of_zero h0)
  exact hr.not_ge (hab.trans (add_le_add (h ha p (by omega)) (h hb q (by omega))))

/-- The bit is constant along the remaining portion of a putative shortcut. The prefix
has already been projected, so this induction does not require any choice of lifts. -/
theorem SoundTo.constant (h : G.SoundTo n) (i : Test A V) (p : G.lift.Walk x y m r)
    (hy : y.1 = i.2.1) {k : ℕ} (q : G.Walk i.1 x.1 k s) (hm : k + m ≤ n + 1)
    (hr : s + r < length i) : x.2 i ↔ y.2 i := by
  induction p generalizing k s with
  | nil => exact Iff.rfl
  | @cons x z y a b j he p ih =>
    have q' := q.append (single he.1)
    have hm' : k + 1 + j ≤ n + 1 := by omega
    have hr' : s + a + b < length i := by rwa [add_assoc]
    have hx : G.Active i x.1 := h.active q (hy ▸ (Walk.cons he p).project) hm hr
    have hz : G.Active i z.1 := h.active q' (hy ▸ p.project) hm' hr'
    have hle : a ≤ s + a + b :=
      le_trans (le_add_of_nonneg_left q.nonneg) (le_add_of_nonneg_right p.nonneg)
    have hn : ¬ Mark i x.1 z.1 a := fun hma ↦ (hle.trans_lt hr').ne hma.2
    exact ((he.2 i hx hz).mpr hn).trans (ih hy q' hm' hr')

/-- Each lift increases by one the number of steps required to undercut an edge. -/
theorem SoundTo.lift (h : G.SoundTo n) : G.lift.SoundTo (n + 1) := by
  intro x y r he m s p hm
  by_contra! hs
  obtain ⟨a, b, _, rfl⟩ := G.spectrum he.1
  let i : Test A V := (x.1, y.1, a, b)
  have heq := h.constant i p rfl (Walk.nil i.1) (by rwa [zero_add]) (by rwa [zero_add])
  exact (he.2 i (G.active_fst i) (G.active_snd i)).mp heq ⟨Or.inl ⟨rfl, rfl⟩, rfl⟩

/-- Arbitrarily many steps of shortcut elimination, with all partial isometries still
extending on the resulting finite graph. -/
theorem exists_sound (A : Type) [MetricSpace A] [Finite A] (n : ℕ) :
    ∃ (V : Type) (_ : Finite V) (G : Graph A V) (e : A → V), G.Witness e ∧ G.SoundTo n := by
  induction n with
  | zero => exact ⟨A, inferInstance, initial A, id, initial_witness A, soundTo_zero _⟩
  | succ n ih =>
    obtain ⟨V, hV, G, e, he, hn⟩ := ih
    exact ⟨Cover A V, inferInstance, G.lift, copy e, he.lift, hn.lift⟩

end TopologyByExample.MetricExtension.Graph
