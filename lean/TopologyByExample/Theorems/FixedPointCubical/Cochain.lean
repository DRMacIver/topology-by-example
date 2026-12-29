/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Entries

/-!
# Incidence maps of a finite wall

The first difference is computed from the two endpoints and the
second from the ambient curl after extension by zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

/-- Extend an edge or face function by zero on unmarked entries. -/
def enlarge (q : Marks α) (p : Chosen q → Bit) : VectorBits α := by
  classical
  exact fun i x ↦ if h : q i x then p ⟨(i, x), h⟩ else 0

theorem enlarge_here (p : Chosen q → Bit) {i : Axis} {x : α} (h : q i x) :
    enlarge q p i x = p ⟨(i, x), h⟩ := by
  simp only [enlarge, h, ↓reduceDIte]

theorem enlarge_add (p r : Chosen q → Bit) :
    enlarge q (p + r) = enlarge q p + enlarge q r := by
  ext i x
  by_cases h : q i x <;> simp only [enlarge, h, ↓reduceDIte, Pi.add_apply, add_zero]

theorem enlarge_smul (a : Bit) (p : Chosen q → Bit) :
    enlarge q (a • p) = a • enlarge q p := by
  ext i x
  by_cases h : q i x <;> simp only [enlarge, h, ↓reduceDIte, Pi.smul_apply, smul_zero]

theorem curl_local {f g : VectorBits α} {i : Axis} {x : α}
    (h : ∀ j y, s.onEdge (j, y) (i, x) → f j y = g j y) :
    s.curl f i x = s.curl g i x := by
  unfold curl diff
  rw [h _ _ (.inl rfl), h _ _ (.inr (.inl rfl)), h _ _ (.inr (.inr (.inl rfl))),
    h _ _ (.inr (.inr (.inr rfl)))]

/-- Edge differences of a vertex potential. -/
def d₀ (s : Steps α) (q : Marks α) :
    (Node s q → Bit) →ₗ[Bit] (Seg s q → Bit) where
  toFun p e := p (s.start q e) + p (s.stop q e)
  map_add' p r := by ext e; simp only [Pi.add_apply]; ac_rfl
  map_smul' _ _ := by ext e; simp only [RingHom.id_apply, Pi.smul_apply, smul_add]

/-- Sums around the marked faces of the wall. -/
def d₁ (s : Steps α) (q : Marks α) :
    (Seg s q → Bit) →ₗ[Bit] (Chosen q → Bit) where
  toFun f b := s.curl (enlarge _ f) b.val.1 b.val.2
  map_add' f g := by ext b; simp only [enlarge_add, curl_add, Pi.add_apply]
  map_smul' a f := by
    ext b
    simp only [enlarge_smul, RingHom.id_apply, Pi.smul_apply, curl, diff, smul_add]

theorem d₀_apply (p : α → Bit) (e : Seg s q) :
    s.d₀ q (fun x ↦ p x.val) e = s.grad p e.val.1 e.val.2 := rfl

theorem d₁_apply (f : Seg s q → Bit) (b : Chosen q) :
    s.d₁ q f b = s.curl (enlarge _ f) b.val.1 b.val.2 := rfl

theorem d₁_restrict (f : VectorBits α) (b : Chosen q) :
    s.d₁ q (fun e ↦ f e.val.1 e.val.2) b = s.curl f b.val.1 b.val.2 := by
  rw [d₁_apply]
  exact curl_local fun j y he ↦ enlarge_here _ (edge_iff.mpr ⟨b, he⟩)

end TopologyByExample.FixedPointIndex.Cubical.Steps
