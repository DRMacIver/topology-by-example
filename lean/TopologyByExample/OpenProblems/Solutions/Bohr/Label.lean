/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bohr.Levels
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Abel

/-!
# Levels on finite products

We implement Section 6.2 of *A Bohr recurrent set of integers with a finitely
colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss, submitting
contributor). Rather than computing graph distances, we record two natural
numbers for each witness, the length of its walk and the integer part of
the scaled magnitude. Spending one extra unit on either number compensates
for moving one edge. The largest witnessed level therefore changes by at
most one. Positive levels lie near centres in the prefix graph.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)]
variable {B : ∀ i, Finset (V i)} {a b r : ℕ} {v w : ((i : Fin n) → V i)}

private theorem shift_edge (h : IntervalEdge B a b v w) (d : ((i : Fin n) → V i)) :
    IntervalEdge B a b (v + d) (w + d) := by
  obtain ⟨i,ha,hb,s,hs,rfl⟩ := h
  exact ⟨i,ha,hb,s,hs,add_right_comm _ _ _⟩

private theorem shift_reach (h : Reach (IntervalEdge B a b) r v w) (d : ((i : Fin n) → V i)) :
    Reach (IntervalEdge B a b) r (v + d) (w + d) := by
  induction r generalizing w with
  | zero => exact congrArg (· + d) (show v = w from h)
  | succ r ih =>
    obtain ⟨x,hx,he⟩ := h
    refine ⟨_,ih hx,?_⟩
    rcases he with rfl | e | e
    · exact Or.inl rfl
    · exact Or.inr (Or.inl (shift_edge e d))
    · exact Or.inr (Or.inr (shift_edge e d))

private theorem split_edge (k : ℕ) (h : IntervalEdge B 0 b v w) :
    IntervalEdge B 0 k v w ∨ IntervalEdge B k b v w := by
  obtain ⟨i,h0,hb,hs⟩ := h
  rcases lt_or_ge i.val k with h | h
  · exact Or.inl ⟨i,h0,h,hs⟩
  · exact Or.inr ⟨i,h,hb,hs⟩

private theorem split_reach (k : ℕ) (h : Reach (IntervalEdge B 0 b) r v w) :
    ∃ u, Reach (IntervalEdge B 0 k) r v u ∧ Reach (IntervalEdge B k b) r u w := by
  induction r generalizing w with
  | zero =>
    obtain rfl : v = w := h
    exact ⟨v,rfl,rfl⟩
  | succ r ih =>
    obtain ⟨x,hx,he⟩ := h
    obtain ⟨u,hu,hux⟩ := ih hx
    have first (e : Adj (IntervalEdge B 0 k) x w) :
        ∃ z, Reach (IntervalEdge B 0 k) (r + 1) v z ∧
          Reach (IntervalEdge B k b) (r + 1) z w := by
      refine ⟨u + (w - x), ⟨u,hu,?_⟩, ?_⟩
      · rcases e with rfl | e | e
        · exact Or.inl (by abel)
        · exact Or.inr (Or.inl (by convert shift_edge e (u - x) using 1 <;> abel))
        · exact Or.inr (Or.inr (by convert shift_edge e (u - x) using 1 <;> abel))
      · have h' := shift_reach hux (w - x)
        rw [show x + (w - x) = w by abel] at h'
        exact h'.mono (by omega)
    rcases he with rfl | e | e
    · exact first (Or.inl rfl)
    · rcases split_edge k e with e | e
      · exact first (Or.inr (Or.inl e))
      · exact ⟨u,hu.mono (by omega),x,hux,Or.inr (Or.inl e)⟩
    · rcases split_edge k e with e | e
      · exact first (Or.inr (Or.inr e))
      · exact ⟨u,hu.mono (by omega),x,hux,Or.inr (Or.inr e)⟩

variable {F : Fin n → ((i : Fin n) → V i) → ℝ} {R : ℝ}

private def witness (B : ∀ i, Finset (V i)) (F : Fin n → ((i : Fin n) → V i) → ℝ) (R : ℝ)
    (v : ((i : Fin n) → V i)) (k : Fin n) : Prop :=
  k.val = 0 ∨ ∃ (i : Fin n) (r l : ℕ) (z : ((i : Fin n) → V i)), k.val + r + l = i.val + 1 ∧
    Reach (IntervalEdge B 0 (i.val + 1)) r v z ∧ |F i z| < ((l : ℝ) + 1) * R

private theorem move (hs : ∀ i : Fin n, ∀ v w, IntervalEdge B (i.val + 1) n v w →
    |F i v + F i w| < R) (e : Adj (IntervalEdge B 0 n) v w)
    {k : Fin n} (h : witness B F R v k) (hk : 0 < k.val) :
    witness B F R w ⟨k.val - 1, by omega⟩ := by
  obtain ⟨i,r,l,z,hk',hz,hf⟩ := h.resolve_left hk.ne'
  have hd : Adj (IntervalEdge B 0 (i.val + 1)) w v ∨
      Adj (IntervalEdge B (i.val + 1) n) v w := by
    rcases e with rfl | e | e
    · exact Or.inl (Or.inl rfl)
    · rcases split_edge (i.val + 1) e with h | h
      · exact Or.inl (Or.inr (Or.inr h))
      · exact Or.inr (Or.inr (Or.inl h))
    · rcases split_edge (i.val + 1) e with h | h
      · exact Or.inl (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h))
  right
  rcases hd with ha | ha
  · have h1 : Reach (IntervalEdge B 0 (i.val + 1)) 1 w v := ⟨w,rfl,ha⟩
    exact ⟨i,1 + r,l,z,by simp only; omega,h1.trans hz,hf⟩
  rcases ha with rfl | e | e
  · exact ⟨i,r + 1,l,z,by simp only; omega,hz.mono (by omega),hf⟩
  · have h1 := hs i _ _ (shift_edge e (z - v))
    rw [show v + (z - v) = z by abel, show w + (z - v) = z + (w - v) by abel] at h1
    have h2 := shift_reach hz (w - v)
    rw [show v + (w - v) = w by abel] at h2
    refine ⟨i,r,l + 1,_,by simp only; omega,h2,?_⟩
    push_cast
    rw [abs_lt] at h1 hf ⊢
    constructor <;> linarith
  · have h1 := hs i _ _ (shift_edge e (z - v))
    rw [show v + (z - v) = z by abel, show w + (z - v) = z + (w - v) by abel] at h1
    have h2 := shift_reach hz (w - v)
    rw [show v + (w - v) = w by abel] at h2
    refine ⟨i,r,l + 1,_,by simp only; omega,h2,?_⟩
    push_cast
    rw [abs_lt] at h1 hf ⊢
    constructor <;> linarith




/-- A level changes by at most one. On a constant level k an edge past k
switches the sign of F k. Every positive level lies near a centre. -/
public theorem levels (hn : 0 < n) (hr : 0 < R)
    (hs : ∀ i : Fin n, ∀ v w, IntervalEdge B (i.val + 1) n v w → |F i v + F i w| < R) :
    ∃ t : ((i : Fin n) → V i) → Fin n,
      (∀ v w, IntervalEdge B 0 n v w →
        (t v).val ≤ (t w).val + 1 ∧ (t w).val ≤ (t v).val + 1) ∧
      (∀ v w, t v = t w → IntervalEdge B ((t v).val + 1) n v w →
        ¬ (0 ≤ F (t v) v ↔ 0 ≤ F (t v) w)) ∧
      ∀ v, 0 < (t v).val →
        ∃ u, Center B F R (t v) u ∧ Reach (IntervalEdge B 0 (t v).val) n v u := by
  classical
  have ex (x : (i : Fin n) → V i) :
      ∃ k, witness B F R x k ∧ ∀ j, witness B F R x j → j.val ≤ k.val := by
    let S := Finset.univ.filter (witness B F R x)
    have hS : S.Nonempty :=
      ⟨⟨0,hn⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, Or.inl rfl⟩⟩
    simpa [S] using S.exists_max_image Fin.val hS
  choose t ht hm using ex
  have big (x : (i : Fin n) → V i) (i : Fin n) (he : t x = i) (hi : i.val + 1 < n) :
      R ≤ |F i x| := by
    by_contra! h
    have ha : witness B F R x ⟨i.val + 1,hi⟩ :=
      Or.inr ⟨i,0,0,x,by simp,rfl,by simpa using h⟩
    have hmax : i.val + 1 ≤ (t x).val := hm x _ ha
    rw [he] at hmax
    omega
  have next_level (x y : (i : Fin n) → V i) (h : Adj (IntervalEdge B 0 n) x y) :
      (t x).val ≤ (t y).val + 1 := by
    by_cases he : 0 < (t x).val
    · have h' : (t x).val - 1 ≤ (t y).val := hm y _ (move hs h (ht x) he)
      omega
    omega
  refine ⟨t, fun x y h ↦ ⟨next_level x y (.inr (.inl h)),next_level y x (.inr (.inr h))⟩,
    ?_,?_⟩
  · intro x y he edge heq
    have h := hs _ _ _ edge
    obtain ⟨i,hi,hi',_⟩ := edge
    have hx := big x _ rfl (by omega)
    have hy := big y _ he.symm (by omega)
    rw [abs_lt] at h
    rcases le_total 0 (F (t x) x) with hp | hp
    · rw [abs_of_nonneg hp] at hx
      linarith [heq.mp hp]
    · have hy' : F (t x) y < 0 := lt_of_not_ge (fun h' ↦ by
        have := heq.mpr h'
        rw [abs_of_nonneg this] at hx
        linarith)
      rw [abs_of_nonpos hy'.le] at hy
      linarith
  · intro x hx
    obtain ⟨i,r,l,z,hl,hz,hf⟩ := (show witness B F R x (t x) from ht x).resolve_left hx.ne'
    obtain ⟨u,h1,h2⟩ := split_reach (t x).val hz
    refine ⟨u,⟨i,by omega,z,h2.mono (by omega),hf.trans_le ?_⟩,h1.mono (by omega)⟩
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast (show l + 1 ≤ n by omega)) hr.le


end
end TopologyByExample.OpenProblems.Solutions.Bohr
