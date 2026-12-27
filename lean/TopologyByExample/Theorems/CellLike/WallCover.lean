/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CellFace
public import TopologyByExample.Theorems.CellLike.CoverSquare

/-!
# Decomposing the relative boundary of a product

Cover the boundary by the relative horn and the full
product over the face opposite vertex zero. Their
intersection is the preceding relative boundary.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Cell

variable {X : SSet.{0}} {m p : ℕ} {A : X.Subcomplex}

theorem side_le_wall (p : ℕ) (A : X.Subcomplex) : side p A ≤ wall (p + 1) A := by
  rintro ⟨⟨m⟩⟩ x hx
  rw [side, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_horn_iff_notMem_range] at hx
  rw [wall, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_boundary_iff_notMem_range]
  exact hx.imp_right fun ⟨j, _, hj⟩ ↦ ⟨j, hj⟩

theorem opposite_mem (x : (Simplex p ⊗ X) _⦋m⦌) (A : X.Subcomplex) :
    (opposite p X).app _ x ∈ (wall (p + 1) A).obj _ := by
  rw [wall, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_boundary_iff_notMem_range]
  refine Or.inr ⟨0, ?_⟩
  rintro ⟨i, hi⟩
  exact Fin.succ_ne_zero _ ((opposite_apply x i).symm.trans hi)

/-- The inclusion of the opposite face times the space. -/
def facetIn (p : ℕ) (A : X.Subcomplex) : Simplex p ⊗ X ⟶ (wall (p + 1) A : SSet.{0}) where
  app _ := ↾fun x ↦ ⟨(opposite p X).app _ x, opposite_mem x A⟩
  naturality _ _ t := ConcreteCategory.hom_ext _ _ fun x ↦
    Subtype.ext (congr_hom ((opposite p X).naturality t) x)

theorem facetIn_ι (p : ℕ) (A : X.Subcomplex) :
    facetIn p A ≫ (wall (p + 1) A).ι = opposite p X := rfl

instance (p : ℕ) (A : X.Subcomplex) : Mono (facetIn p A) :=
  mono_of_mono_fac (facetIn_ι p A)

/-- The inclusion of the preceding boundary in the relative horn. -/
def edgeIn (p : ℕ) (A : X.Subcomplex) : (wall p A : SSet.{0}) ⟶ (side p A : SSet.{0}) where
  app _ := ↾fun x ↦ ⟨(opposite p X).app _ x.val, by
    change x.val ∈ ((side p A).preimage (opposite p X)).obj _
    rw [wall_side]
    exact x.property⟩
  naturality _ _ t := ConcreteCategory.hom_ext _ _ fun x ↦
    Subtype.ext (congr_hom ((opposite p X).naturality t) x.val)

theorem edgeIn_ι (p : ℕ) (A : X.Subcomplex) :
    edgeIn p A ≫ (side p A).ι = (wall p A).ι ≫ opposite p X := rfl

instance (p : ℕ) (A : X.Subcomplex) : Mono (edgeIn p A) :=
  mono_of_mono_fac (edgeIn_ι p A)

theorem wall_cover (p : ℕ) (A : X.Subcomplex) :
    CoverSquare (edgeIn p A) (wall p A).ι (SSet.Subcomplex.homOfLE (side_le_wall p A))
      (facetIn p A) := by
  refine ⟨rfl, ?_, ?_⟩
  · rintro m ⟨x, hx⟩
    rw [wall, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_boundary_iff_notMem_range] at hx
    by_cases h₀ : (0 : Fin (p + 2)) ∈ Set.range x.1
    · refine Or.inl ⟨⟨x, ?_⟩, rfl⟩
      rw [side, SSet.Subcomplex.mem_unionProd_iff, SSet.mem_horn_iff_notMem_range]
      exact hx.imp_right fun ⟨j, hj⟩ ↦ ⟨j, fun e ↦ hj (e.symm ▸ h₀), hj⟩
    · obtain ⟨y, hy⟩ := (missing_iff _ _).mp h₀
      exact Or.inr ⟨(y, x.2), Subtype.ext (Prod.ext hy rfl)⟩
  · rintro m ⟨u, hu⟩ v he
    have e : u = (opposite p X).app _ v := congrArg Subtype.val he
    refine ⟨⟨v, ?_⟩, Subtype.ext e.symm⟩
    rw [← wall_side]
    change (opposite p X).app _ v ∈ (side p A).obj _
    rwa [← e]

end Cell

end TopologyByExample.CellLike
