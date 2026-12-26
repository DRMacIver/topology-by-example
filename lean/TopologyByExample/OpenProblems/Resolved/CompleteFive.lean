/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GridChains
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Nat.Bitwise
import Mathlib.Algebra.CharP.Two

/-!
# Chains on the fourfold product of the complete graph with five vertices

We describe chains on the fourfold product of the complete graph `K₅` such that the boundary of each
one is the sum of the previous one and its mirror image. The first one consists of an odd number of
points, and in each cell `(x, x', y, y')` of the chains `x` is disjoint from `y`, or `x'` is
disjoint from `y'`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GraphProduct

section Lists

variable {G : Gr}

/-- The sum of the cells in a list. -/
def Gr.ch (G : Gr) : List G.Quad → G.Quad → ZMod 2
  | [], _ => 0
  | u :: l, t => (if u = t then 1 else 0) + G.ch l t

theorem Gr.ch_append (l l' : List G.Quad) : G.ch (l ++ l') = G.ch l + G.ch l' := by
  induction l with
  | nil => exact (zero_add _).symm
  | cons u l ih =>
    funext t
    change (if u = t then 1 else 0) + G.ch (l ++ l') t = (if u = t then 1 else 0) + G.ch l t + _
    rw [ih, add_assoc]
    rfl

theorem Gr.ch_ne_zero {l : List G.Quad} {t : G.Quad} (h : G.ch l t ≠ 0) : t ∈ l := by
  induction l with
  | nil => exact (h rfl).elim
  | cons u l ih =>
    by_cases h1 : u = t
    · exact List.mem_cons.2 (.inl h1.symm)
    · refine List.mem_cons_of_mem _ (ih fun h2 ↦ h ?_)
      change (if u = t then 1 else 0) + G.ch l t = 0
      rw [ite_eq_right h1, h2, add_zero]

/-- The faces of a cell of the graph. -/
def Gr.faces1 (G : Gr) : G.Cell → List G.Cell
  | .inl _ => []
  | .inr e => [.inl (G.s e), .inl (G.t e)]

/-- The faces of a cell of the product. -/
def Gr.faces (G : Gr) (u : G.Quad) : List G.Quad :=
  (G.faces1 u.1).map (fun a ↦ (a, u.2)) ++ ((G.faces1 u.2.1).map (fun a ↦ (u.1, a, u.2.2)) ++
    ((G.faces1 u.2.2.1).map (fun a ↦ (u.1, u.2.1, a, u.2.2.2)) ++
      (G.faces1 u.2.2.2).map fun a ↦ (u.1, u.2.1, u.2.2.1, a)))

theorem Gr.b_single (a x : G.Cell) (p : Prop) [Decidable p] :
    G.b (fun z ↦ if a = z ∧ p then 1 else 0) x =
      (((G.faces1 a).map fun y ↦ if y = x ∧ p then (1 : ZMod 2) else 0)).sum := by
  rcases a with v | e
  · rcases x with w | f
    · refine Finset.sum_eq_zero fun e _ ↦ ?_
      simp
    · rfl
  · rcases x with w | f
    · change ∑ e', _ = _
      rw [Finset.sum_eq_single e]
      · by_cases hp : p <;> simp [Gr.faces1, hp]
      · intro e' _ h
        simp [h.symm]
      · intro h
        exact (h (Finset.mem_univ _)).elim
    · simp [Gr.faces1, Gr.b]

theorem Gr.ch_map {α : Type} (f : α → G.Quad) (l : List α) (t : G.Quad) :
    G.ch (l.map f) t = (l.map fun a ↦ if f a = t then (1 : ZMod 2) else 0).sum := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.map_cons, List.map_cons, List.sum_cons, ← ih]
    rfl

theorem Gr.bd_single (u : G.Quad) : G.bd (fun t ↦ if u = t then 1 else 0) = G.ch (G.faces u) := by
  funext ⟨x, x', y, y'⟩
  obtain ⟨a, a', c, c'⟩ := u
  rw [Gr.faces, Gr.ch_append, Gr.ch_append, Gr.ch_append]
  change G.b (fun z ↦ if (a, a', c, c') = (z, x', y, y') then 1 else 0) x +
    G.b (fun z ↦ if (a, a', c, c') = (x, z, y, y') then 1 else 0) x' +
    G.b (fun z ↦ if (a, a', c, c') = (x, x', z, y') then 1 else 0) y +
    G.b (fun z ↦ if (a, a', c, c') = (x, x', y, z) then 1 else 0) y' =
    G.ch _ _ + (G.ch _ _ + (G.ch _ _ + G.ch _ _))
  rw [Gr.ch_map, Gr.ch_map, Gr.ch_map, Gr.ch_map, ← add_assoc, ← add_assoc]
  have h1 := Gr.b_single a x ((a', c, c') = (x', y, y'))
  have h2 := Gr.b_single a' x' (a = x ∧ (c, c') = (y, y'))
  have h3 := Gr.b_single c y (a = x ∧ a' = x' ∧ c' = y')
  have h4 := Gr.b_single c' y' (a = x ∧ a' = x' ∧ c = y)
  congr 1
  · congr 1
    · congr 1
      · simpa only [Prod.mk.injEq] using h1
      · simpa only [Prod.mk.injEq, and_left_comm] using h2
    · simpa only [Prod.mk.injEq, and_left_comm] using h3
  · simpa only [Prod.mk.injEq, and_left_comm, and_comm, and_assoc] using h4

theorem Gr.bd_ch (l : List G.Quad) : G.bd (G.ch l) = G.ch (l.flatMap G.faces) := by
  induction l with
  | nil => exact G.system.bd.map_zero
  | cons u l ih =>
    rw [List.flatMap_cons, Gr.ch_append, ← ih, ← Gr.bd_single, ← Gr.bd_add]
    rfl

theorem Gr.ch_nu (l : List G.Quad) : G.ch (l.map G.nu) = G.ch l ∘ G.nu := by
  induction l with
  | nil => rfl
  | cons u l ih =>
    funext t
    change (if G.nu u = t then 1 else 0) + G.ch (l.map G.nu) t =
      (if u = G.nu t then 1 else 0) + G.ch l (G.nu t)
    have h : G.nu u = t ↔ u = G.nu t := ⟨fun h ↦ by rw [← h]; rfl, fun h ↦ by rw [h]; rfl⟩
    rw [ih]
    simp only [h, Function.comp_apply]

/-- A list of cells as a set of numbers, encoded by a number; cells which occur twice cancel. -/
def Gr.num (code : G.Quad → ℕ) : List G.Quad → ℕ
  | [] => 0
  | u :: l => 2 ^ code u ^^^ Gr.num code l

theorem Gr.testBit_num {code : G.Quad → ℕ} (hc : Function.Injective code) (l : List G.Quad)
    (t : G.Quad) : G.ch l t = if (Gr.num code l).testBit (code t) then 1 else 0 := by
  induction l with
  | nil => simp [Gr.num, Gr.ch]
  | cons u l ih =>
    change (if u = t then 1 else 0) + G.ch l t = _
    rw [ih, Gr.num, Nat.testBit_xor, Nat.testBit_two_pow]
    by_cases h : u = t
    · subst h
      cases (Gr.num code l).testBit (code u)
      · simp
      · simpa using CharTwo.add_self_eq_zero (1 : ZMod 2)
    · have h' : ¬ code u = code t := fun h1 ↦ h (hc h1)
      simp [h, h']

theorem Gr.ch_eq {code : G.Quad → ℕ} (hc : Function.Injective code) {l l' : List G.Quad}
    (h : Gr.num code l = Gr.num code l') : G.ch l = G.ch l' := by
  funext t
  rw [Gr.testBit_num hc, Gr.testBit_num hc, h]

end Lists

/-! ### The complete graph -/

/-- The first vertices of the edges. -/
def fst5 : Fin 10 → Fin 5 := ![0, 0, 0, 0, 1, 1, 1, 2, 2, 3]

/-- The last vertices of the edges. -/
def snd5 : Fin 10 → Fin 5 := ![1, 2, 3, 4, 2, 3, 4, 3, 4, 4]

/-- The complete graph with five vertices. -/
abbrev K5 : Gr where
  V := Fin 5
  E := Fin 10
  s := fst5
  t := snd5

/-- The number of a cell. -/
def code1 : K5.Cell → ℕ
  | .inl v => v.val
  | .inr e => 5 + e.val

/-- The number of a cell of the product. -/
def code (u : K5.Quad) : ℕ :=
  15 * (15 * (15 * code1 u.1 + code1 u.2.1) + code1 u.2.2.1) + code1 u.2.2.2

theorem code1_lt (x : K5.Cell) : code1 x < 15 := by
  rcases x with v | e
  · exact v.isLt.trans (by decide)
  · exact Nat.add_lt_add_left e.isLt 5

theorem code1_injective : Function.Injective code1 := by
  rintro (⟨v, hv⟩ | ⟨e, he⟩) (⟨w, hw⟩ | ⟨f, hf⟩) h
  · change v = w at h
    subst h
    rfl
  · change v = 5 + f at h
    omega
  · change 5 + e = w at h
    omega
  · change 5 + e = 5 + f at h
    have : e = f := by omega
    subst this
    rfl

theorem code_injective : Function.Injective code := by
  rintro ⟨x, x', y, y'⟩ ⟨z, z', w, w'⟩ h
  change 15 * (15 * (15 * code1 x + code1 x') + code1 y) + code1 y' =
    15 * (15 * (15 * code1 z + code1 z') + code1 w) + code1 w' at h
  have h1 := code1_lt x'
  have h2 := code1_lt y
  have h3 := code1_lt y'
  have h4 := code1_lt z'
  have h5 := code1_lt w
  have h6 := code1_lt w'
  rw [code1_injective (show code1 x = code1 z by omega),
    code1_injective (show code1 x' = code1 z' by omega),
    code1_injective (show code1 y = code1 w by omega),
    code1_injective (show code1 y' = code1 w' by omega)]

/-- The smallest vertex of a cell. -/
def low : K5.Cell → ℕ
  | .inl v => v.val
  | .inr e => (fst5 e).val

/-- One of the two cells which are interchanged by the involution. -/
def firstHalf (u : K5.Quad) : Bool :=
  5 * low u.1 + low u.2.1 < 5 * low u.2.2.1 + low u.2.2.2

/-- The pairs of an edge of a triangle with vertices `2, 3, i` and an edge of the triangle whose
vertices are `2` and the two remaining ones; the pairs which occur twice are left out. -/
def pairs : List (Fin 10 × Fin 10) :=
  [(1, 4), (1, 6), (1, 8), (2, 4), (2, 6), (2, 8), (4, 1), (4, 3), (4, 8), (5, 1), (5, 3),
  (5, 8), (7, 0), (7, 3), (7, 6), (8, 0), (8, 1), (8, 4), (9, 0), (9, 1), (9, 4)]

/-- The cycle which is symmetric under the involution, as a list. -/
def cycle : List K5.Quad :=
  pairs.flatMap fun a ↦ pairs.flatMap fun b ↦
    [(.inr a.1, .inr b.2, .inr a.2, .inr b.1), (.inr a.2, .inr b.1, .inr a.1, .inr b.2)]

/-- The cells of the first half which occur an odd number of times. The first argument encodes the
cells which occur an odd number of times in the list. -/
def reduce : ℕ → List K5.Quad → List K5.Quad
  | _, [] => []
  | n, u :: l => if n.testBit (code u) && firstHalf u then u :: reduce (n ^^^ 2 ^ code u) l
    else reduce n l

/-- The first half of a list. -/
def halve (l : List K5.Quad) : List K5.Quad := reduce (Gr.num code l) l

/-- The chain of dimension four. -/
def chain4 : List K5.Quad := halve cycle

/-- The chain of dimension three. -/
def chain3 : List K5.Quad := halve (chain4.flatMap K5.faces)

/-- The chain of dimension two. -/
def chain2 : List K5.Quad := halve (chain3.flatMap K5.faces)

/-- The chain of dimension one. -/
def chain1 : List K5.Quad := halve (chain2.flatMap K5.faces)

/-- The chain of dimension zero. -/
def chain0 : List K5.Quad := halve (chain1.flatMap K5.faces)

/-- The vertices of a cell. -/
def verts : K5.Cell → List (Fin 5)
  | .inl v => [v]
  | .inr e => [fst5 e, snd5 e]

/-- The cells have no vertex in common. -/
def disj (x y : K5.Cell) : Bool := (verts x).all fun a ↦ (verts y).all fun b ↦ a != b

/-- The first and third or the second and last cells are disjoint. -/
def disjQuad (u : K5.Quad) : Bool := disj u.1 u.2.2.1 || disj u.2.1 u.2.2.2

/-- The chains. -/
def chain : ℕ → List K5.Quad
  | 0 => chain0
  | 1 => chain1
  | 2 => chain2
  | 3 => chain3
  | _ => chain4

theorem chain_num : ∀ k < 4, Gr.num code ((chain (k + 1)).flatMap K5.faces) =
    Gr.num code (chain k ++ (chain k).map K5.nu) := by decide +kernel

theorem chain_disj : ∀ k < 5, (chain k).all disjQuad = true := by decide +kernel

theorem chain_bd (k : ℕ) (hk : k < 4) :
    K5.bd (K5.ch (chain (k + 1))) = K5.ch (chain k) + K5.ch (chain k) ∘ K5.nu := by
  rw [Gr.bd_ch, Gr.ch_eq code_injective (chain_num k hk), Gr.ch_append, Gr.ch_nu]

theorem chain_disjQuad {k : ℕ} (hk : k ≤ 4) {t : K5.Quad} (h : K5.ch (chain k) t ≠ 0) :
    disjQuad t = true :=
  List.all_eq_true.1 (chain_disj k (Nat.lt_succ_of_le hk)) t (Gr.ch_ne_zero h)

theorem chain_eps : K5.eps (K5.ch (chain 0)) ≠ 0 := by decide +kernel

end TopologyByExample.OpenProblems.Resolved.GraphProduct
