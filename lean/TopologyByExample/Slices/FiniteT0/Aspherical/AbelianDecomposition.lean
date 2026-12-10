/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import TopologyByExample.Slices.FiniteT0.Homology

/-!
# Free and finite factors of a finitely generated abelian group

The classification of finitely generated abelian groups gives a product of
a finite power of the integers with a finite group. We lift both factors to
the universe of the original group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

universe u

/-- A finitely generated commutative group splits as a finite power of the integers
times a finite commutative group. Both factors can be taken in the original universe. -/
theorem exists_mulEquiv_prod_integer_finite (G : Type u) [CommGroup G] [Group.FG G] :
    ∃ (r : ℕ) (F : Type u) (_ : CommGroup F) (_ : Finite F),
      Nonempty (G ≃* ULift.{u} (Fin r → Multiplicative ℤ) × F) := by
  classical
  obtain ⟨ι, j, hι, hj, p, hp, e, ⟨g⟩⟩ := CommGroup.equiv_free_prod_prod_multiplicative_zmod G
  let (i : ι) : NeZero (p i ^ e i) := ⟨pow_ne_zero _ (hp i).ne_zero⟩
  let F := ULift.{u} ((i : ι) → Multiplicative (ZMod (p i ^ e i)))
  refine ⟨Fintype.card j, F, inferInstance, inferInstance, ⟨g.trans ?_⟩⟩
  exact ((MulEquiv.arrowCongr (Fintype.equivFin j) (MulEquiv.refl _)).trans
    MulEquiv.ulift.symm).prodCongr MulEquiv.ulift.symm


namespace FiniteT0

variable {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
variable [hAb : AbelianFundamentalGroupSpace X]

/-- The abelian fundamental group of a path-connected finite T₀ space is
finitely generated. -/
theorem groupFG_fundamentalGroup_of_abelian (x : X) : Group.FG (FundamentalGroup X x) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let H := SingularHomology ℤ X 1
  have hm : H.isModule = AddCommGroup.toIntModule (↑H : Type u) := Subsingleton.elim _ _
  have hf : @Module.Finite ℤ H _ _ H.isModule := moduleFinite_firstHomology
  have hf' : @Module.Finite ℤ H _ _ (AddCommGroup.toIntModule _) := hm ▸ hf
  let : Group.FG (Multiplicative H) :=
    AddGroup.fg_iff_mul_fg.mp (Module.Finite.iff_addGroup_fg.mp hf')
  let e := Group.Abelianization.equivOfComm.trans (hurewiczH1 x)
  exact Group.fg_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective

/-- The abelian fundamental group of a path-connected finite T₀ space is a
finite-rank integer lattice times a finite commutative group. -/
theorem exists_fundamentalGroup_mulEquiv_prod_integer_finite (x : X) :
    ∃ (r : ℕ) (F : Type u) (_ : CommGroup F) (_ : Finite F),
      Nonempty (FundamentalGroup X x ≃* ULift.{u} (Fin r → Multiplicative ℤ) × F) := by
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let : Group.FG (FundamentalGroup X x) := groupFG_fundamentalGroup_of_abelian x
  exact exists_mulEquiv_prod_integer_finite (FundamentalGroup X x)

end FiniteT0

end TopologyByExample
