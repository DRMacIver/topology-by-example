/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Compare

/-!
# Choosing representatives of a contracted edge

A representative of a contracted vertex need not preserve edges at that stage.
Projecting to any stage at which the marked star has shrunk avoids this difficulty.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Tower.Mark

variable {T : Tower} {x : T.seq.Point} (M : Mark (S := T) x)

theorem pair (n : ℕ) (a b c : (T.obj n).V) (ha : M.On n a) (hb : M.On n b)
    (hc : M.On n c) : a = b ∨ c = b ∨ a = c := by
  unfold On at *
  grind

theorem on_transfer {n : ℕ} {p q : (T.obj n).V}
    (he : M.q n p = M.q n q) (hp : M.On n p) : M.On n q :=
  (M.on_iff q).mpr (he.symm.trans ((M.on_iff p).mp hp))

theorem representatives (n : ℕ) :
    ∃ s : (M.tower.obj n).V → (T.obj n).V, (∀ a, M.q n (s a) = a) ∧
      s (M.center.val n) = x.val n := by
  classical
  refine ⟨fun a => if a = M.center.val n then x.val n else (M.q n).sectionMap a, ?_, ?_⟩
  · intro a
    dsimp only
    by_cases h : a = M.center.val n
    · erw [ite_eq_left h]
      exact h.symm
    erw [ite_eq_right h]
    exact (M.q n).apply_sectionMap _
  exact ite_eq_left rfl

theorem safe_hom {n k : ℕ} (h : n ≤ k) (hs : M.Safe n k h)
    {a b : (T.obj k).V} (he : (M.tower.obj k).adj (M.q k a) (M.q k b)) :
    (T.obj n).adj (T.π h a) (T.π h b) := by
  obtain ⟨i, j, hi, hj, hij⟩ := (M.q k).lift _ _ he
  rcases (Graph.collapse_eq (M.adj k) _ _).mp hi with rfl | ⟨hi', ha⟩
  · rcases (Graph.collapse_eq (M.adj k) _ _).mp hj with rfl | ⟨hj', hb⟩
    · exact (T.π h).hom hij
    exact M.on_adj (hs _ _ hj' ((T.obj k).symm hij)) (M.on_map h hb)
  exact M.on_adj (M.on_map h ha) (M.on_transfer (by
    exact (M.comm h _).symm.trans ((congrArg (M.tower.π h).f hj).trans (M.comm h _)))
      (hs _ _ hi' hij))

/-- A vertex obtained by selecting a representative at level k and projecting to n. -/
def Represents {n k : ℕ} (i : n ≤ k) (a : M.tower.seq.Point) (b : (T.obj n).V) : Prop :=
  ∃ u : (T.obj k).V, M.q k u = a.val k ∧ T.π i u = b

theorem projected {n k : ℕ} {i : n ≤ k} {a : M.tower.seq.Point} {b : (T.obj n).V}
    (h : M.Represents i a b) : M.q n b = a.val n := by
  obtain ⟨u, hu, rfl⟩ := h
  exact (M.comm i u).symm.trans
    ((congrArg (M.tower.π i).f hu).trans (a.property i))

theorem lower {n m k : ℕ} {i : m ≤ k} (j : n ≤ m)
    {a : M.tower.seq.Point} {b : (T.obj m).V} (h : M.Represents i a b) :
    M.Represents (j.trans i) a (T.π j b) := by
  obtain ⟨u, hu, rfl⟩ := h
  exact ⟨u, hu, by rw [T.comp j i]; rfl⟩

theorem earlier {n m k : ℕ} {i : n ≤ k} (j : n ≤ m) (l : m ≤ k)
    {a : M.tower.seq.Point} {b : (T.obj n).V} (h : M.Represents i a b) :
    M.Represents j a b := by
  obtain ⟨u, hu, rfl⟩ := h
  refine ⟨T.π l u, (M.comm l u).symm.trans
    ((congrArg (M.tower.π l).f hu).trans (a.property l)), ?_⟩
  rw [T.comp j l]
  rfl

theorem safe_lower {n m k : ℕ} {i : m ≤ k} (j : n ≤ m) (h : M.Safe m k i) :
    M.Safe n k (j.trans i) := by
  intro a b ha hb
  have he := M.on_map j (h a b ha hb)
  rw [T.comp j i]
  exact he

theorem on_neighbors {n k : ℕ} {i : n ≤ k} {a b : M.tower.seq.Point}
    {u v w : (T.obj n).V} (hs : M.Safe n k i) (h : M.tower.seq.Adj a b)
    (hu : M.Represents i a u) (hv : M.Represents i a v) (hne : u ≠ v)
    (hw : M.Represents i b w) : M.On n w := by
  obtain ⟨r, hr, rfl⟩ := hu
  obtain ⟨s, hs', rfl⟩ := hv
  obtain ⟨t, ht, rfl⟩ := hw
  have har : M.On k r := by
    rcases (Graph.collapse_eq (M.adj k) _ _).mp (hr.trans hs'.symm) with h' | hp
    · exact (hne (congrArg (T.π i).f h')).elim
    exact hp.1
  obtain ⟨c, d, hc, hd, hcd⟩ := (M.q k).lift _ _ (h k)
  have hac := M.on_transfer (hr.trans hc.symm) har
  exact M.on_transfer ((M.comm i d).symm.trans
    ((congrArg (M.tower.π i).f (hd.trans ht.symm)).trans (M.comm i t))) (hs _ _ hac hcd)

theorem all_neighbors {n k l : ℕ} {i : n ≤ k} {j : n ≤ l} {a b : M.tower.seq.Point}
    {u v w z : (T.obj n).V} (hi : M.Safe n k i) (hj : M.Safe n l j)
    (h : M.tower.seq.Adj a b)
    (hu : M.Represents i a u) (hv : M.Represents j a v)
    (hw : M.Represents i b w) (hz : M.Represents j b z) (hne : u ≠ v) :
    M.On n w ∧ M.On n z := by
  rcases le_total k l with hkl | hlk
  · have hg {r : (T.obj n).V} := M.on_neighbors (w := r) hi h hu (M.earlier i hkl hv) hne
    exact ⟨hg hw, hg (M.earlier i hkl hz)⟩
  have hg {r : (T.obj n).V} := M.on_neighbors (w := r) hj h (M.earlier j hlk hu) hv hne
  exact ⟨hg (M.earlier j hlk hw), hg hz⟩

end Tower.Mark

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
