/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Poset749.Order

/-!
# Normalized labels of the height-two order

The labels on the edges of the vertex graph determine all comparable
pairs. Comparing around the eight faces gives nine equations and leaves
three parameters, one commuting with both the others.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel.Case749cf4fa

/-! ## Normalized labels on the auxiliary order

The normalized labels are determined by those on incidences from
vertices to edges. For each face, progress from vertex 4 through its
vertex graph. Every edge-to-face label is then known as well.
-/

section

open Function

open FinitePoset EdgePath

variable {G H : Type*} [Group G] [Group H]

/-- The triangle equations and the normalization on the tree. -/
structure Chart (L : Q → Q → G) : Prop where
  cocycle : ∀ i e f, i < e → e < f → L i e * L e f = L i f
  normal : ∀ i j, Marked i j → L i j = 1

/-- Lower endpoint label. -/
def value (L : Q → Q → G) (e : Q) : G := L (lo e) e

namespace Chart

variable {L M : Q → Q → G} (h : Chart L)

include h

theorem map (f : G →* H) : Chart (fun i j ↦ f (L i j)) where
  cocycle i e z hi he := by rw [← map_mul, h.cocycle _ _ _ hi he]
  normal i j hm := by rw [h.normal i j hm, map_one]

theorem larger (e : Q) (he : level e = 1) : L (hi e) e = 1 :=
  h.normal _ _ (.inl ⟨he, .inl rfl⟩)

theorem atRoot (z : Q) (hz : level z = 2) : L (q 4) z = 1 :=
  h.normal _ _ (.inr ⟨hz, rfl⟩)

theorem chosen (e : Q) (he : level e = 1) (hc : Chosen e) : value L e = 1 :=
  h.normal _ _ (.inl ⟨he, .inr ⟨hc, rfl⟩⟩)

/-- The endpoint rule on the boundary of a face. -/
theorem link (e z : Q) (he : level e = 1) (hz : e < z) :
    L (lo e) z = value L e * L (hi e) z := by
  obtain ⟨h₁, h₂, -⟩ := endpoints e he
  rw [← h.cocycle _ _ _ h₁ hz, ← h.cocycle _ _ _ h₂ hz, h.larger e he, one_mul]
  rfl

variable (g : Chart M) (hv : ∀ e, level e = 1 → value L e = value M e)

include g hv

private theorem eq_bottom (x e : Q) (hx : x < e) (he : level e = 1) : L x e = M x e := by
  rcases (endpoints e he).2.2 x hx with rfl | rfl
  · exact hv e he
  · rw [h.larger e he, g.larger e he]

private theorem eq_top (e z i : Q) (hz : e < z) (hi : i < e)
    (he : L i z = M i z) : L e z = M e z := by
  have hl : level e = 1 := by
    have := level_lt i e hi
    have := level_lt e z hz
    have := level_le z
    omega
  apply mul_left_cancel (a := L i e)
  rw [h.cocycle _ _ _ hi hz, h.eq_bottom g hv _ _ hi hl, g.cocycle _ _ _ hi hz, he]

private theorem eq_long (x z : Q) (hx : x < z) (h₀ : level x = 0) (hz : level z = 2) :
    L x z = M x z := by
  induction x using (measure fun x : Q ↦ x.val).wf.induction with
  | h x ih =>
    by_cases he : x = q 4
    · rw [he, h.atRoot z hz, g.atRoot z hz]
    obtain ⟨e, he₁, he₂, i, hi, hprev⟩ := earlier x z hx h₀ hz he
    have := level_lt x e he₁
    have := level_lt i e hi
    have := level_lt e z he₂
    have hi' : L i z = M i z := by
      rcases hprev with rfl | ht
      · rw [h.atRoot z hz, g.atRoot z hz]
      exact ih i ht (hi.trans he₂) (by omega)
    rw [← h.cocycle _ _ _ he₁ he₂, ← g.cocycle _ _ _ he₁ he₂, h.eq_top g hv _ _ _ he₂ hi hi',
      h.eq_bottom g hv _ _ he₁ (by omega)]

theorem eq (x z : Q) (hx : x < z) : L x z = M x z := by
  have := level_lt x z hx
  have := level_le z
  by_cases h₁ : level z = 1
  · exact h.eq_bottom g hv _ _ hx h₁
  by_cases h₀ : level x = 0
  · exact h.eq_long g hv _ _ hx h₀ (by omega)
  have he := (endpoints x (by omega)).1
  have := level_lt _ _ he
  exact h.eq_top g hv _ _ _ hx he (h.eq_long g hv _ _ (he.trans hx) (by omega) (by omega))

omit g hv in
private theorem tree_label (v : Q) (hne : v ≠ q 4) :
    L (tree.edge v hne).val.1 (tree.edge v hne).val.2 = 1 := by
  apply h.normal
  rw [marked_iff]
  exact ⟨(tree.edge v hne).property, by unfold RootedTree.edge; split <;> simp⟩

omit g hv in
/-- Evaluate the edge-path group by any normalized labelling. -/
def eval : EdgePathGroup tree →* G :=
  PresentedGroup.toGroup (f := fun e : Edge Q ↦ L e.val.1 e.val.2) (by
    rintro _ ⟨(⟨⟨x, y, z⟩, hxy, hyz⟩ | ⟨v, hv⟩), rfl⟩
    · simp only [RootedTree.relator, triangleRelator, map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [h.cocycle _ _ _ hxy hyz, mul_inv_cancel]
    · rw [RootedTree.relator, FreeGroup.lift_apply_of]
      exact h.tree_label v hv)

end Chart

/-- Universal edge labels, extended by one off the strict pairs. -/
def universal : Q → Q → EdgePathGroup tree := eps (gen tree)

theorem chart : Chart universal where
  cocycle _ _ _ h g := eps_mul (isCocycle_gen tree) h.le g.le
  normal x y h := by
    obtain ⟨hxy, e⟩ := (marked_iff _ _).mp h
    rw [universal, eps_of_lt _ hxy]
    rcases e with e | e
    · have hx : x ≠ q 4 := by
        rintro rfl
        rw [← e] at hxy
        exact lt_irrefl (q 4) hxy
      subst y
      have he := gen_edge tree x hx
      rwa [RootedTree.edge, dite_eq_right hxy.not_gt] at he
    · have hy : y ≠ q 4 := by
        rintro rfl
        rw [← e] at hxy
        exact lt_irrefl (q 4) hxy
      subst x
      have he := gen_edge tree y hy
      rwa [RootedTree.edge, dite_eq_left hxy] at he

theorem Chart.eval_apply {L : Q → Q → G} (h : Chart L) (x y : Q) (he : x < y) :
    h.eval (universal x y) = L x y := by
  rw [universal, eps_of_lt _ he]
  exact PresentedGroup.toGroup.of _

end

/-! ## Nine equations on eight faces

Comparing endpoint labels on each face leaves three free labels,
of which the middle one must commute with the other two. The nine
relations below account for the eight faces because face 21 has
two independent circuits.
-/

section

open Function

variable {G : Type*} [Group G] {L M : Q → Q → G}

/-- Vertex-to-edge labels in the original numbering. -/
def t (L : Q → Q → G) (e : ℕ) := value L (q e)

/-- Relations from the cycles in the vertex graph of each face. -/
structure Equations (u : ℕ → G) : Prop where
  face17 : u 14 * u 8 = 1
  face18 : u 16 = 1
  face19 : u 13 * u 11 = 1
  face20 : u 15 * u 6 = u 13
  face21a : u 6 * u 11 = u 8
  face21b : u 13 * (u 14 * u 11) = u 15
  face24 : u 22 = u 23
  face25 : u 22 * u 12 = 1
  face26 : u 23 * (u 14 * u 12) = u 15

namespace Chart

variable (h : Chart L)

private def ray (L : Q → Q → G) (x z : ℕ) : G := L (q x) (q z)

include h

private theorem step (x e y z : ℕ)
    (ok : level (q e) = 1 ∧ q e < q z ∧ lo (q e) = q x ∧ hi (q e) = q y := by decide) :
    ray L x z = t L e * ray L y z := by
  have a := h.link _ _ ok.1 ok.2.1
  rw [ok.2.2.1, ok.2.2.2] at a
  exact a

private theorem flat (x e y z : ℕ)
    (ok : level (q e) = 1 ∧ q e < q z ∧ lo (q e) = q x ∧ hi (q e) = q y := by decide)
    (hc : Chosen (q e) := by decide) : ray L x z = ray L y z := by
  rw [h.step x e y z ok, t, h.chosen _ ok.1 hc, one_mul]

private theorem tip (z : ℕ) (hz : level (q z) = 2 := by decide) : ray L 4 z = 1 :=
  h.atRoot _ hz

theorem equations : Equations (t L) := by
  have h17 := (h.step 2 14 3 17).symm
  rw [h.flat 2 10 4 17, ← h.flat 0 5 3 17, h.step 0 8 4 17, h.tip 17, mul_one] at h17
  have h18 := (h.step 2 16 3 18).symm
  rw [h.flat 2 10 4 18, ← h.flat 0 5 3 18, h.flat 0 7 4 18, h.tip 18, mul_one] at h18
  have h19 := (h.step 1 13 2 19).symm
  rw [h.flat 1 9 4 19, h.step 2 16 3 19, h.step 3 11 4 19, h.tip 19, h18, one_mul,
    mul_one] at h19
  have h20a := h.step 1 13 2 20
  rw [h.step 1 15 4 20, h.step 2 16 3 20, h.tip 20, h18, one_mul, mul_one] at h20a
  have h20b := h.step 0 6 3 20
  rw [h.flat 0 7 4 20, h.tip 20] at h20b
  have h20 : t L 15 * t L 6 = t L 13 := by
    apply mul_right_cancel (b := ray L 3 20)
    rw [mul_assoc, ← h20b, mul_one, h20a]
  have h21a := (h.step 0 6 3 21).symm
  rw [h.step 0 8 4 21, h.step 3 11 4 21, h.tip 21, mul_one, mul_one] at h21a
  have h21b := (h.step 1 13 2 21).symm
  rw [h.step 1 15 4 21, h.step 2 14 3 21, h.step 3 11 4 21, h.tip 21, mul_one,
    mul_one] at h21b
  have h24 := mul_right_cancel ((h.step 1 22 2 24).symm.trans (h.step 1 23 2 24))
  have h25 := (h.step 1 22 2 25).symm
  rw [h.flat 1 9 4 25, h.step 2 16 3 25, h.step 3 12 4 25, h.tip 25, h18, one_mul,
    mul_one] at h25
  have h26 := (h.step 1 23 2 26).symm
  rw [h.step 1 15 4 26, h.step 2 14 3 26, h.step 3 12 4 26, h.tip 26, mul_one, mul_one] at h26
  exact ⟨h17, h18, h19, h20, h21a, h21b, h24, h25, h26⟩

end Chart

namespace Equations

variable {u : ℕ → G} (h : Equations u)

include h

theorem v11 : u 11 = (u 6)⁻¹ * u 8 := by rw [← h.face21a, inv_mul_cancel_left]

theorem v13 : u 13 = (u 8)⁻¹ * u 6 := by
  rw [← h.face21a, mul_inv_rev, inv_mul_cancel_right]
  exact eq_inv_of_mul_eq_one_left h.face19

theorem v14 : u 14 = (u 8)⁻¹ := eq_inv_of_mul_eq_one_left h.face17

theorem v15 : u 15 = (u 8)⁻¹ := mul_right_cancel (h.face20.trans h.v13)

theorem v22 : u 22 = (u 12)⁻¹ := eq_inv_of_mul_eq_one_left h.face25

theorem v23 : u 23 = (u 12)⁻¹ := h.face24.symm.trans h.v22

theorem commute_left : Commute (u 8) (u 6) := by
  have he : u 14 * (u 11 * u 6) = 1 := by
    apply mul_left_cancel (a := u 13)
    rw [← mul_assoc (u 14), ← mul_assoc, h.face21b, h.face20, mul_one]
  have h' : u 11 * u 6 = u 8 := mul_left_cancel (he.trans h.face17.symm)
  rw [← h']
  exact (show Commute (u 6) (u 11) from h.face21a.trans h'.symm).symm.mul_left
    (Commute.refl _)

theorem commute_right : Commute (u 8) (u 12) := by
  have he := h.face26
  rw [h.v23, h.v14, h.v15] at he
  have h' : Commute (u 8)⁻¹ (u 12) := (inv_mul_eq_iff_eq_mul.mp he)
  simpa using h'.inv_left

end Equations

private theorem edge_cases : ∀ e : Q, level e = 1 →
    Chosen e ∨ e = q 6 ∨ e = q 8 ∨ e = q 11 ∨ e = q 12 ∨ e = q 13 ∨ e = q 14 ∨
      e = q 15 ∨ e = q 16 ∨ e = q 22 ∨ e = q 23 := by decide +kernel

/-- Three labels determine the values on all comparable pairs. -/
theorem Chart.ext (h : Chart L) (g : Chart M) (h₆ : t L 6 = t M 6) (h₈ : t L 8 = t M 8)
    (h₁₂ : t L 12 = t M 12) (x y : Q) (hxy : x < y) : L x y = M x y := by
  refine h.eq g ?_ x y hxy
  intro e he
  have a := h.equations
  have b := g.equations
  rcases edge_cases e he with hc | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · rw [h.chosen e he hc, g.chosen e he hc]
  · exact h₆
  · exact h₈
  · exact a.v11.trans ((congrArg₂ (· * ·) (congrArg Inv.inv h₆) h₈).trans b.v11.symm)
  · exact h₁₂
  · exact a.v13.trans ((congrArg₂ (· * ·) (congrArg Inv.inv h₈) h₆).trans b.v13.symm)
  · exact a.v14.trans ((congrArg Inv.inv h₈).trans b.v14.symm)
  · exact a.v15.trans ((congrArg Inv.inv h₈).trans b.v15.symm)
  · exact a.face18.trans b.face18.symm
  · exact a.v22.trans ((congrArg Inv.inv h₁₂).trans b.v22.symm)
  · exact a.v23.trans ((congrArg Inv.inv h₁₂).trans b.v23.symm)

end

/-! ## Constructing labels from a commuting pair of pairs

A central generator B and two further elements A and D determine a
table of incidences. There are only nine nontrivial multiplications
to check for the triangle equations.
-/

section

open Function

variable {G : Type*} [Group G]

/-- The ten possible entries of the table. -/
inductive Entry
  | one | a | b | d | ai | bi | di | c | e | h
  deriving DecidableEq

namespace Entry

/-- Evaluate an entry using three elements of a group. -/
def eval (A B D : G) : Entry → G
  | one => 1
  | a => A
  | b => B
  | d => D
  | ai => A⁻¹
  | bi => B⁻¹
  | di => D⁻¹
  | c => A⁻¹ * B
  | e => B⁻¹ * A
  | h => D * B⁻¹

/-- Products appearing at triangles. -/
def Product (x y z : Entry) : Prop :=
  (x = one ∧ y = z) ∨ (y = one ∧ x = z) ∨
  (x = bi ∧ y = b ∧ z = one) ∨ (x = e ∧ y = c ∧ z = one) ∨
  (x = a ∧ y = ai ∧ z = one) ∨ (x = e ∧ y = ai ∧ z = bi) ∨
  (x = a ∧ y = c ∧ z = b) ∨ (x = bi ∧ y = c ∧ z = ai) ∨
  (x = di ∧ y = h ∧ z = bi) ∨ (x = di ∧ y = d ∧ z = one) ∨
  (x = bi ∧ y = d ∧ z = h)

instance (x y z : Entry) : Decidable (Product x y z) := by unfold Product; infer_instance

theorem eval_product {A B D : G} (ha : Commute B A) (hd : Commute B D) {x y z : Entry}
    (e : Product x y z) : eval A B D x * eval A B D y = eval A B D z := by
  rcases e with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · exact one_mul _
  · exact mul_one _
  · exact inv_mul_cancel _
  · simp [eval, mul_assoc]
  · exact mul_inv_cancel _
  · exact mul_inv_cancel_right _ _
  · exact mul_inv_cancel_left _ _
  · rw [eval, eval, eval, ← ha.inv_right.eq, inv_mul_cancel_left]
  · exact inv_mul_cancel_left _ _
  · exact inv_mul_cancel _
  · exact hd.inv_left.eq

/-- Rows indexed by the five minimal points. -/
def row : ℕ → ℕ → Entry
  | 0, 6 => a
  | 0, 8 | 0, 17 | 0, 21 => b
  | 1, 13 => e
  | 1, 15 | 1, 20 | 1, 21 | 1, 24 | 1, 26 => bi
  | 1, 22 | 1, 23 => di
  | 2, 14 => bi
  | 2, 19 => c
  | 2, 20 | 2, 21 => ai
  | 2, 24 | 2, 26 => h
  | 2, 25 => d
  | 3, 11 | 3, 19 | 3, 21 => c
  | 3, 12 | 3, 25 | 3, 26 => d
  | 3, 17 => b
  | 3, 20 => ai
  | 3, 24 => h
  | _, _ => one

/-- For an edge-to-face incidence use the row of the larger endpoint. -/
def table (x y : Q) : Entry :=
  row (if level x = 1 then (hi x).val else x.val) y.val

theorem triangles : ∀ x y : Q, x < y → ∀ z : Q, y < z →
    Product (table x y) (table y z) (table x z) := by decide +kernel

theorem normalized : ∀ x y : Q, Marked x y → table x y = one := by decide +kernel

end Entry

/-- The labelling determined by three parameters. -/
def label (A B D : G) (x y : Q) : G := Entry.eval A B D (Entry.table x y)

theorem label_chart {A B D : G} (ha : Commute B A) (hd : Commute B D) : Chart (label A B D) where
  cocycle x y z h g := Entry.eval_product ha hd (Entry.triangles x y h z g)
  normal x y h := by rw [label, Entry.normalized x y h]; rfl

end

end TopologyByExample.PresentationModel.Case749cf4fa
