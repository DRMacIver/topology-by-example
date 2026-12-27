/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CrossingDescent
public import TopologyByExample.Theorems.CellLike.CrossingExistence

/-!
# Iteration of principal extensions compatible with a resolution

For two successive maps v and u exact at the intermediate
term, the principal extension corresponding to a realization
of u supports a realization of the loop of v. This new
realization restricts over the sphere product to the classes
specified by that map.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {S B E : SSet.{0}} {P Q R : Generators} {k : S ⟶ B} {f : E ⟶ B}
  {A : P.Values B} {I : Type*} {W : Family B I} {u : P.Map Q} {v : R.Map P}

theorem Crossing.base_next (C : Crossing f A k) (hw : (W.pull k).Basis) :
    ((W.pull f).pull C.nextMap).Basis := by
  have he : (W.pull f).pull C.nextMap = W.pull k := by
    refine Family.ext (fun _ ↦ rfl) fun i ↦ ?_
    change act C.nextMap (act f (W.val i)) = act k (W.val i)
    rw [← act_comp, C.next_proj]
  rwa [he]

theorem Crossing.next (C : Crossing f A k) (hp : P.Starts 2) (hu : A.Kernel u)
    (hc : ∀ n x, u.atDegree n (v.atDegree n x) = 0) (hx : ∀ n, Fills v u n)
    (ha : A.FreeOver W) (hw : (W.pull k).Basis) (hf : W.LocallyFinite) (s : Simplex 0 ⟶ S) :
    ∃ D : R.loop.Values E, D.Kernel v.loop ∧ D.FreeOver (W.pull f) ∧
      ∀ n x, act C.rho (D.val n x) =
        act (snd S P.loop.space) (P.loop.universal.val n (v.loop.atDegree n x)) :=
  C.descent hp hu.reduced ha hw hf s (hu.surviving hc hx)

end Generators

end TopologyByExample.CellLike
