/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DoublePoints.Pointed

/-!
# Gluing compact homotopies along closed pieces

The disjoint union of the two cylinders maps onto the cylinder
of the union by a quotient map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

namespace Pointed

variable {A B W : Type*} [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace W]
  [CompactSpace A] [CompactSpace B] [T2Space W]

theorem glue {a : A → W} {b : B → W}
    (ha : Continuous a) (hb : Continuous b) (ia : Injective a) (ib : Injective b)
    (h : ∀ w, (∃ x, a x = w) ∨ ∃ y, b y = w)
    {F : A × I → Cube} {G : B × I → Cube} (hf : Continuous F) (hg : Continuous G)
    (he : ∀ x y t, a x = b y → F (x, t) = G (y, t)) :
    ∃ H : W × I → Cube, Continuous H ∧ (∀ x t, H (a x,t) = F (x, t)) ∧
      (∀ y t, H (b y,t) = G (y, t)) := by
  let r := Sum.elim (Prod.map a (id : I → I)) (Prod.map b (id : I → I))
  have hr : Continuous r :=
    (ha.prodMap continuous_id).sumElim (hb.prodMap continuous_id)
  have hs : Surjective r := by
    rintro ⟨w, t⟩
    rcases h w with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact ⟨.inl (x, t), rfl⟩
    · exact ⟨.inr (y, t), rfl⟩
  let g := Sum.elim F G
  have hk : FactorsThrough g r := by
    rintro (⟨x, s⟩ | ⟨x, s⟩) (⟨y, t⟩ | ⟨y, t⟩) e
    · have hst : s = t := congrArg Prod.snd e
      exact congrArg F (Prod.ext (ia (congrArg Prod.fst e)) hst)
    · have hst : s = t := congrArg Prod.snd e
      subst t
      exact he x y s (congrArg Prod.fst e)
    · have hst : s = t := congrArg Prod.snd e
      subst t
      exact (he y x s (congrArg Prod.fst e.symm)).symm
    · have hst : s = t := congrArg Prod.snd e
      exact congrArg G (Prod.ext (ib (congrArg Prod.fst e)) hst)
  obtain ⟨H, heq⟩ := (factorsThrough_iff g).mp hk
  refine ⟨H, (hr.isClosedMap.isQuotientMap hr hs).continuous_iff.mpr ?_,
    fun x t ↦ (congrFun heq (.inl (x, t))).symm, fun y t ↦ (congrFun heq (.inr (y, t))).symm⟩
  rw [← heq]
  exact hf.sumElim hg

end Pointed

end TopologyByExample.CellLike
