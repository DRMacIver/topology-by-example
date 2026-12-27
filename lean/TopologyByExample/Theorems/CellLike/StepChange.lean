/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Adjustment
public import TopologyByExample.Theorems.CellLike.ExactLifting
public import TopologyByExample.Theorems.CellLike.OldGenerator

/-!
# Effect of an adjustment on the next obstruction

Use the restriction formula for the next defining classes
to compute the correction for each primitive. These restrictions
are the generator values of the realization after looping.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators.Coordinates

variable {P R : Generators} {E Z L B X : SSet.{0}} {f : E ⟶ Z} {g : L ⟶ E}
  {D : Coordinates f P} {J : Coordinates g R.loop} {A : R.Values E} {v : R.Map P}

/-- The restriction formula at one stage. -/
structure Restricts (D : Coordinates f P) (A : R.Values E) (v : R.Map P) : Prop where
  value : ∀ n x, act D.inc (A.val n x) = P.universal.val n (v.atDegree n x)

/-- Identification of the generators at the next stage. -/
structure Defines (J : Coordinates g R.loop) (A : R.Values E) : Prop where
  value : ∀ i, cl (J.ext.a i) = A.gen.val i.val

theorem Restricts.base (h : D.Restricts A v) (h' : J.Defines A) (i : R.loop.I) :
    act D.inc (cl (J.ext.a i)) = P.universal.val _ (v.atDegree _ (old i)) := by
  rw [h'.value, ← h.value, old_val]

variable {e : X ⟶ B} {t : B ⟶ E} {u : X ⟶ P.loop.space}

theorem Translation.effect (V : D.Translation t) (U : Connecting e u)
    (hp : P.Starts 2) (hb : Acyclic B) (h : D.Restricts A v) (h' : J.Defines A)
    (i : R.loop.I) :
    ∃ c, Normal (R.loop.deg i) c ∧ d c = pull t (J.ext.a i) + pull (V.adjust U) (J.ext.a i) ∧
      cl (pull e c) = act u (P.loop.universal.val _ (v.loop.atDegree _ (R.loop.gen i))) := by
  obtain ⟨c, hc, hd, he⟩ := V.change U hp hb
    (J.ext.closed.normal i) (J.ext.closed.cycle i) _ (h.base h' i)
  rw [← Map.loop_down, down_old] at he
  exact ⟨c, hc, hd, he⟩

theorem adjust [Mono e] (hp : P.Starts 2) (hb : Acyclic B)
    (h : D.Restricts A v) (h' : J.Defines A)
    {a : X ⟶ L} {w : B ⟶ L} (hw : a ≫ g = e ≫ w ≫ g)
    (G : P.loop.Values X)
    (he : ∀ n x, G.val n (v.loop.atDegree n x) = (J.obstruction hw).val n x) :
    ∃ w' : B ⟶ L, (w' ≫ g) ≫ f = (w ≫ g) ≫ f ∧ e ≫ w' = a := by
  obtain ⟨u, hu⟩ := G.classify
  obtain ⟨U⟩ := connecting (e := e) (P := P) (fun i ↦ le_trans (by decide : 1 ≤ 2) (hp i)) u
  obtain ⟨V⟩ := D.translation (w ≫ g)
  choose c hn hd hc using V.effect U hp hb h h'
  let z (i : R.loop.I) := pull w (J.ext.b i) + c i
  have hz (i) : Normal (R.loop.deg i) (z i) := ((J.ext.normal i).pull w).add (hn i)
  have hz' (i) : d (z i) = pull (V.adjust U) (J.ext.a i) := by
    unfold z
    rw [map_add, d_pull, J.ext.boundary, ← pull_comp, hd, cancel_left]
  have hz'' (i) : cl (pull e (z i) + pull a (J.ext.b i)) = 0 := by
    have h0 : cl (pull e (c i)) = (J.obstruction hw).gen.val i := by
      rw [hc, hu, he]
      rfl
    unfold z
    rw [map_add (pull e), add_right_comm, map_add, h0, J.generator]
    exact twice_zero _
  obtain ⟨w', hf, ha⟩ := J.fill (V.adjust U) a (hw.trans (V.adjust_boundary U).symm)
    z hz hz' hz''
  exact ⟨w', by rw [hf, V.adjust_over], ha⟩

end Generators.Coordinates

end TopologyByExample.CellLike
