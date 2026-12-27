/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Union
public import TopologyByExample.Theorems.MaltsevCompact.K.Restriction

/-!
# Excision on a tube with a compactified fibre

Suppose a compact piece is parametrized by the product of a disk bundle
and a pointed space. If its boundary is contained in the two faces
over the sphere bundle and at the base point, classes vanishing on
these two faces can be extended over the exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Cover

variable {U W A : Base G} {o : U} (ho : ∀ g, U.act g o = o)
  (p : Base.Map Y X) (i : Base.Map Z Y)

theorem faces_zero (hi : Injective i) {b : K₀ (X.prod U)}
    (h₀ : pull (Base.sectionAt (Y := U) X ho) b = 0) (h₁ : pull ((p.comp i).across U) b = 0) :
    pull (Base.Piece.union (Base.sectionAt (Y := U) Y ho) (i.across U)).incl
      (pull (p.across U) b) = 0 := by
  let s := i.comp (Z.fst U)
  let t := (Base.sectionAt (Y := U) Z ho).comp (Z.fst U)
  refine Base.Piece.vanish_union _ _ ?_ ?_ s t (fun _ ↦ rfl) ?_ ?_ ?_
  · exact fun _ _ e ↦ congrArg Prod.fst e
  · exact fun _ _ e ↦ Prod.ext (hi (congrArg Prod.fst e))
      (congrArg (fun q : Y.prod U ↦ q.2) e)
  · exact fun _ _ e ↦ Prod.ext rfl (congrArg (fun q : Y.prod U ↦ q.2) e)
  · rw [← pull_comp, show (p.across U).comp (Base.sectionAt (Y := U) Y ho) =
      (Base.sectionAt (Y := U) X ho).comp p from rfl, pull_comp, h₀, map_zero]
  · rw [← pull_comp]
    exact h₁

theorem tube_excision [Finite G] (hi : Injective i) (r : Base.Map X Y)
    (hp : p.comp r = Base.ident X)
    {f : Base.Map (Y.prod U) W} {g : Base.Map A W} (h : Cover f g)
    (hf : ∀ x x', f x = f x' → x = x' ∨ ∃ y, f x = g y)
    (he : ∀ x y, f x = g y → ∃ a,
      (Base.Piece.union (Base.sectionAt (Y := U) Y ho) (i.across U)).incl a = x)
    {b : K₀ (X.prod U)} (h₀ : pull (Base.sectionAt (Y := U) X ho) b = 0)
    (h₁ : pull ((p.comp i).across U) b = 0) :
    ∃ c, pull (f.comp (r.across U)) c = b := by
  obtain ⟨c,hc,-⟩ := h.excision hf
    (Base.Piece.union (Base.sectionAt (Y := U) Y ho) (i.across U)).incl Subtype.val_injective he
    (faces_zero ho p i hi h₀ h₁)
  refine ⟨c,?_⟩
  rw [pull_comp, hc, ← pull_comp,
    show (p.across U).comp (r.across U) = (p.comp r).across U from rfl,
    hp, show (Base.ident X).across U = Base.ident (X.prod U) from rfl, pull_ident]

end Cover

end TopologyByExample.MaltsevCompact.K
