/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Principal
public import TopologyByExample.Forcing.Capture.Frame.Events.Boolean

/-!
# Internal tables for projections of single labels

An open code with exactly one true column at every point represents an
element name. A table of pairs of such codes can therefore describe a
map of germs. It suffices to include one code per input, possibly with
duplicates, as long as the output is always correct at every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel CaptureEvents

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
  {S T A B E t : ZFSet.{u}} {f : BoundedLatticeHom Q.completion P.completion}

namespace ElementName

/-- An open code for the graph of an element name. -/
structure Realizes (a : P.ElementName S) (A : ZFSet.{u}) : Prop where
  /-- The code is open and internal. -/
  code : Code P S A
  /-- In every generic exactly the column for the given value is true. -/
  iff : ∀ x : P.Generics, ∀ t, Happens A x.val t ↔ a.eval x = t

/-- Every element name in an internal alphabet has an open graph code. -/
theorem exists_realizes (a : P.ElementName S) (hs : S ∈ M.carrier) :
    ∃ A, a.Realizes A := by
  let R p t := ForcesEq P p a.name.code (check P.one t)
  have hd : Definable2 M.carrier R := by
    have ha := a.name.mem
    have h : Definable2 M.carrier fun p t ↦ ∃ b ∈ M.carrier,
        b = check P.one t ∧ ForcesEq P p a.name.code b := by
      zfdef [definable2_check P.one_mem, definable3_forcesEq P]
    exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, he, hh⟩ ↦ by rw [he] at hh; exact hh,
      fun h ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, h⟩⟩
  have hc := Code.of_pred (P := P) hs hd (fun _ _ _ _ h _ _ he ↦ ForcesEq.mono he h)
  refine ⟨_, hc, fun x t ↦ ?_⟩
  by_cases ht : t ∈ S
  · have he := truth_eq x.property a.name.mem (check_mem P.one_mem (trans hs ht))
      a.name.isName (isName_check P.one_mem_P t)
    rw [val_check x.property.one_mem] at he
    refine Iff.trans ?_ he.symm
    exact exists_congr fun p ↦ and_congr_right fun hp ↦ Filling.pair_mem_pairSep.trans
      ((and_iff_right (x.property.subset hp)).trans (and_iff_right ht))
  exact iff_of_false (fun ⟨_, _, hp⟩ ↦ ht (hc.parts hp).2) (fun h ↦ ht (h ▸ a.mem x))

/-- A code determines the interpreted name uniquely. -/
theorem Realizes.eq {a b : P.ElementName S} (h : a.Realizes A) (k : b.Realizes A)
    (x : P.Generics) : a.eval x = b.eval x :=
  (h.iff x _).mp ((k.iff x _).mpr rfl)

end ElementName

namespace GermMap

/-- An internal table giving an output graph for every input graph up to
equality in all generics. -/
structure Represents (K : GermMap f S T) (E : ZFSet.{u}) : Prop where
  /-- Every input occurs with the right output. -/
  complete : ∀ a, ∃ A B, ZFSet.pair A B ∈ E ∧ a.Realizes A ∧ (K.label a).Realizes B
  /-- Every pair of codes in the table describes this map. -/
  sound : ∀ A B, ZFSet.pair A B ∈ E → ∃ a, a.Realizes A ∧ (K.label a).Realizes B

/-- Replace an input by an equivalent name without changing the output at a point. -/
theorem label_congr (K : GermMap f S T) {a b : Q.ElementName S}
    (h : ∀ y, a.eval y = b.eval y) (x : P.Generics) :
    (K.label a).eval x = (K.label b).eval x :=
  (K.eq_iff a b x).mpr (.of_forall h)

end GermMap

end TopologyByExample.Forcing.ForcingPoset
