/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.Waerden.Square
public import Mathlib.Data.Fintype.Option

/-!
# Rich sets of words

A set is rich for a fixed alphabet of size k+1 if it contains the
values of affine grids of arbitrarily high finite dimension. Any finite
colouring has a rich monochromatic part. An arbitrary natural-valued
map can be thinned on any one grid so that its image avoids progressions
of length k+2, at the cost of finitely many dimensions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Waerden

open Set Filter

variable {k m n : ℕ}

/-- An n-dimensional cube with k + 1 possible values in each coordinate. -/
def Cube (k : ℕ) : ℕ → Type
  | 0 => Unit
  | n + 1 => Fin (k + 1) × Cube k n

instance : Finite (Cube k n) := by
  induction n with
  | zero => exact inferInstanceAs (Finite Unit)
  | succ n ih => exact inferInstanceAs (Finite (Fin (k + 1) × Cube k n))

instance : Nonempty (Cube k n) := by
  induction n with
  | zero => exact ⟨()⟩
  | succ n ih => exact ⟨(0, Classical.choice ih)⟩

/-- A parametrisation of the cube by positive arithmetic steps, one per coordinate. -/
def Grid (k : ℕ) : ∀ n, (Cube k n → ℕ) → Prop
  | 0, _ => True
  | n + 1, b => ∃ (d : ℕ) (a : Cube k n → ℕ), 0 < d ∧ Grid k n a ∧
      ∀ x i, b (x, i) = a i + x.val * d

private theorem shift {b : Cube k n → ℕ} (h : Grid k n b) (s : ℕ) :
    Grid k n (fun i ↦ b i + s) := by
  induction n with
  | zero => trivial
  | succ n ih =>
    obtain ⟨d, a, hd, ha, he⟩ := h
    exact ⟨d, _, hd, ih ha, fun x i ↦
      (congrArg (· + s) (he x i)).trans (add_right_comm ..)⟩

private def cost : List ℕ → Letters (Fin (k + 1)) → ℕ
  | d :: ds, t :: ts => (t.getD 0).val * d + cost ds ts
  | _, _ => 0

private theorem evaluate {ds : List ℕ} {w : Letters (Fin (k + 1))}
    (hp : ∀ d ∈ ds, 0 < d) (hl : w.length ≤ ds.length) :
    ∃ a d : ℕ, (none ∈ w → 0 < d) ∧
      ∀ x, cost ds (plug x w) = a + x.val * d := by
  induction w generalizing ds with
  | nil =>
    cases ds <;> exact ⟨0, 0, by simp, fun x ↦ by simp [cost, plug]⟩
  | cons t w ih =>
    cases ds with
    | nil => simp at hl
    | cons d ds =>
      obtain ⟨a, e, he, hv⟩ := ih (fun r hr ↦ hp r (List.mem_cons_of_mem _ hr))
        (Nat.le_of_succ_le_succ hl)
      cases t with
      | none =>
        refine ⟨a, d + e, fun _ ↦ Nat.add_pos_left (hp d (by simp)) _, fun x ↦ ?_⟩
        change x.val * d + cost ds (plug x w) = _
        rw [hv, Nat.mul_add]
        omega
      | some t =>
        refine ⟨t.val * d + a, e, fun ht ↦ he (by simpa using ht), fun x ↦ ?_⟩
        change t.val * d + cost ds (plug x w) = _
        rw [hv, add_assoc]

private theorem split_grid {b : Cube k (m + n) → ℕ} (hb : Grid k (m + n) b) :
    ∃ (a : Cube k m → ℕ) (ds : List ℕ), Grid k m a ∧ ds.length = n ∧
      (∀ d ∈ ds, 0 < d) ∧ ∀ w : Letters (Fin (k + 1)), w.length ≤ n →
        ∀ i, a i + cost ds w ∈ range b := by
  induction n with
  | zero => exact ⟨b, [], hb, rfl, by simp, fun _ _ i ↦ ⟨i, by simp [cost]⟩⟩
  | succ n ih =>
    obtain ⟨d, c, hd, hc, he⟩ := hb
    obtain ⟨a, ds, ha, hl, hp, hw⟩ := ih hc
    refine ⟨a, d :: ds, ha, by simp [hl], by simpa using And.intro hd hp, ?_⟩
    intro w h i
    cases w with
    | nil =>
      obtain ⟨j, hj⟩ := hw [] (by simp) i
      exact ⟨(0, j), by rw [he, hj]; cases ds <;> simp [cost]⟩
    | cons t ts =>
      obtain ⟨j, hj⟩ := hw ts (Nat.le_of_succ_le_succ h) i
      exact ⟨(t.getD 0, j), by rw [he, hj, cost]; omega⟩

private theorem thin_grid (k n : ℕ) (I C : Type) [Finite I] [Finite C] :
    ∃ m, ∀ (b : Cube k m → ℕ), Grid k m b → ∀ (f : I → ℕ → ℕ) (c : ℕ → C),
      ∃ g : Cube k n → ℕ, Grid k n g ∧ range g ⊆ range b ∧
        (∀ x y, c (g x) = c (g y)) ∧ ∀ i, Avoid (k + 2) (f i '' range g) := by
  induction n generalizing I with
  | zero =>
    refine ⟨0, fun b hb f c ↦ ⟨b, hb, Subset.rfl, fun x y ↦ ?_, ?_⟩⟩
    · cases x
      cases y
      rfl
    · rintro i u ⟨a, d, hd, hu⟩ h
      obtain ⟨_, ⟨x, rfl⟩, hx⟩ := h 0
      obtain ⟨_, ⟨y, rfl⟩, hy⟩ := h 1
      cases x
      cases y
      have he := hx.symm.trans hy
      rw [hu, hu] at he
      simp at he
      omega
  | succ n ih =>
    obtain ⟨m, hm⟩ := ih (Fin (k + 1) × I)
    obtain ⟨r, hr⟩ := shrinkAxis k (Cube k m) I C
    refine ⟨m + r, fun b hb f c ↦ ?_⟩
    obtain ⟨a, ds, ha, hl, hp, hw⟩ := split_grid hb
    obtain ⟨w, hvar, hwlen, hcol, hruns⟩ := hr
      (fun i w x ↦ f i (a x + cost ds w)) (fun w x ↦ c (a x + cost ds w))
    obtain ⟨s, d, hd, hsd⟩ := evaluate hp (hwlen.trans_eq hl.symm)
    let t := fun x ↦ cost ds (plug x w)
    obtain ⟨u, hu, hsub, hmono, havoid⟩ := hm a ha
      (fun p x ↦ f p.2 (x + t p.1)) (fun x ↦ c (x + t 0))
    choose v hv using fun i ↦ hsub (mem_range_self i)
    let g : Fin (k + 1) × Cube k n → ℕ := fun p ↦ u p.2 + t p.1
    refine ⟨g, ⟨d, _, hd hvar, shift hu s, fun x i ↦ ?_⟩, ?_, ?_, ?_⟩
    · simp only [g, t, hsd, add_assoc]
    · rintro _ ⟨⟨x, i⟩, rfl⟩
      change u i + t x ∈ _
      rw [← hv]
      exact hw (plug x w) (by simpa [plug] using hwlen) _
    · rintro ⟨x, i⟩ ⟨y, j⟩
      have he (z) (l) : c (g (z, l)) = c (u l + t 0) := by
        change c (u l + t z) = _
        rw [← hv]
        exact hcol z 0 _
      exact (he x i).trans ((hmono i j).trans (he y j).symm)
    · intro i l hl hlg
      have hex (j) : ∃ p : Fin (k + 1) × Cube k n, f i (g p) = l j := by
        obtain ⟨_, ⟨p, rfl⟩, he⟩ := hlg j
        exact ⟨p, he⟩
      choose p he using hex
      have h' (j) : f i (a (v (p j).2) + t (p j).1) = l j := by
        rw [hv]
        exact he j
      obtain ⟨x, hx⟩ := hruns i (fun j ↦ (p j).1) (fun j ↦ v (p j).2)
        ((funext h').symm ▸ hl)
      apply havoid (x, i) _ hl
      intro j
      refine ⟨_, mem_range_self (p j).2, ?_⟩
      change f i (u (p j).2 + t x) = l j
      rw [← hv]
      exact (hx j).symm.trans (h' j)

/-- The set contains the values of some grid. -/
def HasGrid (k n : ℕ) (A : Set ℕ) : Prop :=
  ∃ b, Grid k n b ∧ range b ⊆ A

/-- Arbitrarily many independent slots for letters. -/
def Rich (k : ℕ) (A : Set ℕ) : Prop :=
  ∀ n, HasGrid k n A

variable {A B : Set ℕ}

theorem HasGrid.mono (h : HasGrid k n A) (hs : A ⊆ B) : HasGrid k n B := by
  obtain ⟨b, hb, hs'⟩ := h
  exact ⟨b, hb, hs'.trans hs⟩

theorem HasGrid.le (h : HasGrid k n A) (hm : m ≤ n) : HasGrid k m A := by
  induction n, hm using Nat.le_induction with
  | base => exact h
  | succ n _ ih =>
    obtain ⟨b, ⟨d, a, _, ha, he⟩, hs⟩ := h
    apply ih
    refine ⟨a, ha, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact hs ⟨(0, x), by simpa using he 0 x⟩

theorem Rich.mono (h : Rich k A) (hs : A ⊆ B) : Rich k B := fun n ↦ (h n).mono hs

theorem Rich.nonempty (h : Rich k A) : A.Nonempty := by
  obtain ⟨b, _, hs⟩ := h 0
  exact ⟨_, hs (mem_range_self ())⟩

theorem Rich.progression (h : Rich k A) :
    ∃ a d : ℕ, 0 < d ∧ ∀ i : Fin (k + 1), a + i.val * d ∈ A := by
  obtain ⟨b, ⟨d, a, hd, _, he⟩, hs⟩ := h 1
  exact ⟨a (), d, hd, fun i ↦ hs ⟨(i, ()), he i ()⟩⟩

theorem rich_univ : Rich k univ := by
  intro n
  induction n with
  | zero => exact ⟨fun _ ↦ 0, trivial, subset_univ _⟩
  | succ n ih =>
    obtain ⟨b, hb, _⟩ := ih
    exact ⟨fun p : Fin (k + 1) × Cube k n ↦ b p.2 + p.1.val * 1,
      ⟨1, b, by decide, hb, fun _ _ ↦ rfl⟩, subset_univ _⟩

theorem Rich.monoColour {C : Type} [Finite C] (h : Rich k A) (c : ℕ → C) :
    ∃ x, Rich k {t ∈ A | c t = x} := by
  by_contra! he
  choose N hN using fun x ↦ not_forall.mp (he x : ¬ ∀ n, HasGrid _ n _)
  obtain ⟨n, hn⟩ := (finite_range N).bddAbove
  obtain ⟨m, hm⟩ := thin_grid k n Unit C
  obtain ⟨b, hb, hs⟩ := h m
  obtain ⟨g, hg, hsub, hmono, _⟩ := hm b hb (fun _ ↦ id) c
  let x := c (g (Classical.arbitrary _))
  apply hN x
  refine HasGrid.le (n := n) ⟨g, hg, ?_⟩ (hn (mem_range_self x))
  rintro _ ⟨i, rfl⟩
  exact ⟨hs (hsub (mem_range_self i)), hmono _ _⟩

theorem Rich.split (h : Rich k A) (f : ℕ → ℕ) :
    (∃ x, Rich k {i ∈ A | f i = x}) ∨ ∀ t, Rich k {i ∈ A | t < f i} := by
  classical
  refine or_iff_not_imp_left.mpr fun hn t ↦ ?_
  let c (i : ℕ) : Option (Fin (t + 1)) :=
    if h : f i ≤ t then some ⟨f i, Nat.lt_succ_of_le h⟩ else none
  obtain ⟨_ | x, hx⟩ := h.monoColour c
  · apply hx.mono
    rintro i ⟨hi, he⟩
    exact ⟨hi, by simpa [c] using he⟩
  · apply False.elim
    apply hn
    refine ⟨x.val, hx.mono ?_⟩
    rintro i ⟨hi, he⟩
    refine ⟨hi, ?_⟩
    unfold c at he
    split at he
    · exact congrArg Fin.val (Option.some.inj he)
    · contradiction

theorem Rich.thin (h : Rich k A) (f : ℕ → ℕ) (n : ℕ) :
    ∃ S ⊆ A, S.Finite ∧ HasGrid k n S ∧ Avoid (k + 2) (f '' S) := by
  obtain ⟨m, hm⟩ := thin_grid k n Unit Unit
  obtain ⟨b, hb, hs⟩ := h m
  obtain ⟨g, hg, hsub, _, havoid⟩ := hm b hb (fun _ ↦ f) (fun _ ↦ ())
  exact ⟨range g, hsub.trans hs, finite_range _, ⟨g, hg, Subset.rfl⟩, havoid ()⟩

end TopologyByExample.OpenProblems.Resolved.Waerden
