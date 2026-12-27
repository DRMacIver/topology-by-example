/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OdExpansion.Diagram
public import TopologyByExample.Theorems.OdExpansion.Parity

/-!
# Recovering the old colours after expansion

At a safe colour all words pass straight. Equal target vertices there
force equality of the old arms by the radial inequality. Integrating
the indicator of one arm at a time along the target rays recovers every
old colour, including the distinction between origins and ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

variable {n : ℕ} {G H : Diagram n} {δ : ℝ}

namespace Expansion

variable (D : Expansion G H) (F : H.Cover δ)

/-- The walk induced by one expanded edge in a combinatorial cover. -/
def walk (e : G.E) (k : ℕ) : Vertex n := F.vertex (D.word e k)

/-- The position of each old vertex in the cover. -/
def image (x : G.V) : Vertex n := F.vertex (D.old x)

private noncomputable def lab (F : H.Cover δ) (v : Vertex n) : Option ℕ := by
  classical
  exact if h : ∃ x, F.vertex x = v then H.colour h.choose else none

private theorem lab_vertex (x : H.V) : lab F (F.vertex x) = H.colour x := by
  have h : ∃ y, F.vertex y = F.vertex x := ⟨x, rfl⟩
  rw [lab, dite_eq_left h]
  exact F.color_eq _ _ h.choose_spec

theorem walk_start (e : G.E) : D.walk F e 0 = D.image F (G.lo e) :=
  congrArg F.vertex (D.first e)

theorem walk_last (e : G.E) : D.walk F e (2 * n + 2) = D.image F (G.hi e) :=
  congrArg F.vertex (D.last e)

private theorem wrap (e : G.E) : Wrapping (lab F) (D.walk F e) where
  step k hk := F.adjacent _ _ (D.step e k hk)
  even j hj := by
    cases j with
    | zero => simp [walk, lab_vertex, Diagram.colour, D.first, D.kept]
    | succ j => simp [walk, lab_vertex, Diagram.colour, D.even e _ (by omega : 0 < j + 1) hj]
  odd j hj := by simp [walk, lab_vertex, Diagram.colour, D.odd e j hj]
  last := by simp [walk, lab_vertex, Diagram.colour, D.last, D.kept]

/-- Internal positions cannot coincide in the cover with old vertices. -/
theorem internal (e : G.E) {k : ℕ} (hk : 0 < k) (hk' : k < 2 * n + 2) (x : G.V) :
    D.walk F e k ≠ D.image F x := by
  intro h
  have he : lab F (D.walk F e k) = some 0 := by
    rw [h, image, lab_vertex, Diagram.colour, D.kept]
    rfl
  let j := k / 2
  have hj : j ≤ n := by omega
  rcases show k = 2 * j ∨ k = 2 * j + 1 by omega with h | h
  · rw [h, (D.wrap F e).even j hj] at he
    have := Option.some.inj he
    omega
  rw [h, (D.wrap F e).odd j hj] at he
  contradiction

private theorem peak_gap (hn : 2 ≤ n) {i j : Fin (n + 1)} (h : i < j) :
    1 / (n : ℝ) ≤ peak i - peak j := by
  have hs : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast Nat.succ_le_of_lt h
  have he : peak i - peak j = ((j.val : ℝ) - i.val) / n := by
    rw [peak, peak, sub_div]
    ring
  rw [he]
  exact div_le_div_of_nonneg_right (by linarith) (by positivity)

private theorem reads_arm (hn : 2 ≤ n) (hd : δ ≤ 1 / (n : ℝ))
    {q : ℕ} (h : Safe (lab F) q) {e d : G.E} (hlt : G.arm e < G.arm d) :
    D.walk F e (2 * q) ≠ D.walk F d (2 * q) := by
  intro he
  obtain ⟨hv, hne⟩ := h.passage (D.wrap F d) hn
  have hq := h.pos
  have hq' := h.bound
  have he₁ : H.edge (D.word d (2 * q - 1)) (D.word d (2 * q)) := by
    have := D.step d (2 * q - 1) (by omega)
    rwa [show 2 * q - 1 + 1 = 2 * q by omega] at this
  have hg := peak_gap hn hlt
  have hp : 0 < (1 : ℝ) / n := by positivity
  exact (hd.trans hg).not_gt (Diagram.radial_bound F he₁ (D.step d _ (by omega))
    hne he hv (D.even d q hq hq') (D.even e q hq hq') (by linarith))

private theorem reads_indicator (hn : 2 ≤ n) (hd : δ ≤ 1 / (n : ℝ))
    {x y : G.V} (he : D.image F x = D.image F y) (i : ℕ) :
    decide (G.colour x = some i) = decide (G.colour y = some i) := by
  classical
  obtain ⟨q, h⟩ := exists_safe hn (lab F)
  let tag (v : Vertex n) := decide (∃ e, D.walk F e (2 * q) = v ∧ (G.arm e).val = i)
  have ht (v) (hv : tag v = true) : lab F v = some q := by
    obtain ⟨e, rfl, _⟩ := of_decide_eq_true hv
    exact (D.wrap F e).even _ h.bound
  have htag (e : G.E) : tag (D.walk F e (2 * q)) = decide ((G.arm e).val = i) := by
    apply decide_eq_decide.mpr
    constructor
    · rintro ⟨d, hde, rfl⟩
      exact congrArg Fin.val (le_antisymm (le_of_not_gt
        fun hlt ↦ D.reads_arm F hn hd h hlt hde) (le_of_not_gt
        fun hlt ↦ D.reads_arm F hn hd h hlt hde.symm))
    exact fun h ↦ ⟨e, rfl, h⟩
  let g (a : G.V) := decide (G.colour a = some i) ^^ parity tag (D.image F a)
  have hg (e : G.E) : g (G.lo e) = g (G.hi e) := by
    have hr := h.read hn (D.wrap F e) ht
    rw [D.walk_start, D.walk_last, htag] at hr
    simp only [g, Diagram.colour, G.lower, G.upper, Option.map, reduceCtorEq, decide_false,
      Option.some.injEq, hr]
    cases parity tag (D.image F (G.lo e)) <;> cases decide ((G.arm e).val = i) <;> rfl
  have hs := G.connected g hg x y
  dsimp only [g] at hs
  rw [he] at hs
  cases hpar : parity tag (D.image F y) <;> simpa [hpar] using hs

/-- Old vertices identified by an expanded cover have equal original colours. -/
theorem recover (hn : 2 ≤ n) (hd : δ ≤ 1 / (n : ℝ))
    {x y : G.V} (he : D.image F x = D.image F y) : G.colour x = G.colour y := by
  have h (i : ℕ) := decide_eq_decide.mp (D.reads_indicator F hn hd he i)
  cases hx : G.colour x with
  | some i => exact ((h i).mp hx).symm
  | none =>
    cases hy : G.colour y with
    | none => rfl
    | some i => exact hx.symm.trans ((h i).mpr hy)

end Expansion

end TopologyByExample.OdExpansion
