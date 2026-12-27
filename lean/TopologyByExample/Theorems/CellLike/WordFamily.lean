/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Dyadic
public import TopologyByExample.Theorems.CellLike.IteratedCochain

/-!
# Families indexed by words of operations

On the fibre one evaluates the indicated words. On the base one
increases every lower index by one. The family of powers of two is
obtained by prepending zeroes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X Y : SSet.{0}} {f : E ⟶ B} {C : Charts f X} {I J : Type*}

namespace Family

theorem ext {U V : Family X I} (hd : ∀ i, U.deg i = V.deg i)
    (hv : ∀ i, U.val i = V.val i) : U = V := by
  obtain ⟨d, u, h⟩ := U
  obtain ⟨e, v, g⟩ := V
  have he : d = e := funext hd
  have hu : u = v := funext hv
  subst e v
  rfl

variable (U : Family X I) (e : J → I) (w : J → List ℕ)

/-- Indexed iterates of lower squares on a family. -/
def words : Family X J where
  deg j := Iterated.degree (U.deg (e j)) (w j)
  val j := Iterated.eval (w j) (U.val (e j))
  pure j := Iterated.pure (w j) (U.pure (e j))

theorem words_deg (j : J) : (U.words e w).deg j = Iterated.degree (U.deg (e j)) (w j) :=
  rfl

theorem words_val (j : J) : (U.words e w).val j = Iterated.eval (w j) (U.val (e j)) :=
  rfl

theorem words_dyadic : (U.words e w).dyadic =
    U.words (fun z : ℕ × J ↦ e z.2) (fun z ↦ Iterated.dyadic z.1 (w z.2)) :=
  ext (fun z ↦ (Iterated.degree_dyadic z.1 (w z.2) (U.deg (e z.2))).symm)
    (fun z ↦ (Iterated.eval_dyadic z.1 (w z.2) (U.val (e z.2))).symm)

theorem words_pull (f : Y ⟶ X) : (U.words e w).pull f = (U.pull f).words e w :=
  ext (fun _ ↦ rfl) (fun j ↦ (Iterated.eval_act (w j) f (U.val (e j))).symm)

end Family

namespace Transgressive

variable (T : Transgressive C I) (e : J → I) (w : J → List ℕ)
  (h : ∀ j, Iterated.Valid (T.deg (e j)) (w j))

theorem words_fibre : (T.words e w h).fibre = T.fibre.words e w :=
  Family.ext (fun _ ↦ rfl) (fun j ↦ Iterated.cl_total (w j) (T.cycle_v (e j)))

theorem words_base : (T.words e w h).base =
    T.base.words e (fun j ↦ Iterated.shift (w j)) :=
  Family.ext (fun j ↦ (h j).degree_shift.symm)
    (fun j ↦ Iterated.cl_total (Iterated.shift (w j)) (T.cycle_a (e j)))

end Transgressive

end TopologyByExample.CellLike
