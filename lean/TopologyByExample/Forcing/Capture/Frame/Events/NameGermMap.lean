/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Principal
public import TopologyByExample.Forcing.Capture.Frame.Events.GraphCodes
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# A represented map of germs from a table of output names

For every possible graph of an input name, suppose the ground model stores
a name for the output variable. Agreement on comparisons and on constants
turns this into a map on germs. The table can be converted to an internal
relation of graph codes, so that further projections may use it directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel CaptureEvents ElementName Filter

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T R A B : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}

/-- All writes of the output graph are forced to agree with the selected name. -/
private def Agrees (P : ForcingPoset M.carrier) (T R A B : ZFSet.{u}) :=
  ∀ p ∈ P.P, ∀ t ∈ T, At B p t → ForcesEq P p (apply R A) (check P.one t)

private theorem agrees_def (P : ForcingPoset M.carrier) (ht : T ∈ M.carrier)
    (hr : R ∈ M.carrier) : Definable2 M.carrier (Agrees P T R) := by
  have hp := P.P_mem
  have ho := P.one_mem
  unfold Agrees At
  zfdef
  exact (definable3_forcesEq P).app (.var 1)
    (DefTerm.apply (.const hr) (.var 2)) (FormulaMeta.defTerm_check ho (.var 0))

private theorem agrees_iff (ht : T ∈ M.carrier) (hr : R ∈ M.carrier) (ha : A ∈ M.carrier)
    (hn : IsName P.P (apply R A)) {b : P.ElementName T} (hb : b.Realizes B) :
    Agrees P T R A B ↔ ∀ x : P.Generics, b.eval x = val x.val (apply R A) := by
  have hh (p) (hp : p ∈ P.P) (t) (h : t ∈ T) :=
    forcesEq_iff_forall_generic M P hp (apply_mem hr ha) (check_mem P.one_mem (trans ht h))
      hn (isName_check P.one_mem_P t)
  constructor
  · intro h x
    obtain ⟨p, hp, he⟩ := (hb.iff x _).mpr rfl
    have hp' := x.property.subset hp
    have e := (hh p hp' _ (b.mem x)).mp (h p hp' _ (b.mem x) he) _ x.property hp
    exact ((val_check x.property.one_mem _).symm.trans e.symm)
  intro h p hp t ht ha'
  refine (hh p hp t ht).mpr fun G hg hpg ↦ ?_
  rw [val_check hg.one_mem]
  exact (h ⟨G, hg⟩).symm.trans ((hb.iff ⟨G, hg⟩ _).mp ⟨_, hpg, ha'⟩)

namespace GermMap

/-- A ground table of output names for a germ map gives a representation
of that map by pairs of graph codes. -/
theorem represents_names (K : GermMap f S T) (hs : S ∈ M.carrier) (ht : T ∈ M.carrier)
    (hr : R ∈ M.carrier) (hn : ∀ A ∈ graphs Q S, IsName P.P (apply R A))
    (he : ∀ a A, a.Realizes A → ∀ x : P.Generics,
      (K.label a).eval x = val x.val (apply R A)) :
    ∃ D ∈ M.carrier, K.Represents D := by
  let D := ZFSet.pairSep (Agrees P T R) (graphs Q S) (graphs P T)
  have hd : D ∈ M.carrier :=
    pairSep_mem (agrees_def P ht hr) (graphs_mem Q hs) (graphs_mem P ht)
  refine ⟨D, hd, ?_, ?_⟩
  · intro a
    obtain ⟨A, ha⟩ := a.exists_realizes hs
    obtain ⟨B, hb⟩ := (K.label a).exists_realizes ht
    have hm := (mem_graphs hs).mpr ⟨a, ha⟩
    exact ⟨A, B, pair_mem_pairSep.mpr ⟨hm, (mem_graphs ht).mpr ⟨_, hb⟩,
      (agrees_iff ht hr ha.code.mem (hn _ hm) hb).mpr (he a A ha)⟩, ha, hb⟩
  intro A B hh
  obtain ⟨ha, hb, heq⟩ := pair_mem_pairSep.mp hh
  obtain ⟨a, ha'⟩ := (mem_graphs hs).mp ha
  obtain ⟨b, hb'⟩ := (mem_graphs ht).mp hb
  have h := (agrees_iff ht hr ha'.code.mem (hn _ ha) hb').mp heq
  refine ⟨a, ha', hb'.code, fun x t ↦ ?_⟩
  rw [hb'.iff, h, he a A ha']

/-- Build a represented projection from the table, retaining every entry
as an evaluation rule for the resulting map. -/
theorem of_names (hs : S ∈ M.carrier) (ht : T ∈ M.carrier)
    (hr : R ∈ M.carrier) (hn : ∀ A ∈ graphs Q S, IsName P.P (apply R A))
    (hm : ∀ A ∈ graphs Q S, ∀ x : P.Generics, val x.val (apply R A) ∈ T)
    (he : ∀ (a b : Q.ElementName S) A B, a.Realizes A → b.Realizes B → ∀ x : P.Generics,
      (val x.val (apply R A) = val x.val (apply R B) ↔
        ∀ᶠ y in germFilter f x, a.eval y = b.eval y))
    (hc : ∀ (a : Q.ElementName S) A, a.Realizes A → ∀ t, (∀ y, a.eval y = t) →
      ∀ x : P.Generics, val x.val (apply R A) = t) :
    ∃ K : GermMap f S T, (∃ D ∈ M.carrier, K.Represents D) ∧
      ∀ a A, a.Realizes A → ∀ x : P.Generics, (K.label a).eval x = val x.val (apply R A) := by
  choose F hF using (fun a : Q.ElementName S ↦ a.exists_realizes hs)
  have hv (a : Q.ElementName S) := (mem_graphs hs).mpr ⟨a, hF a⟩
  let L (a : Q.ElementName S) : P.ElementName T :=
    ⟨⟨_, apply_mem hr (hF a).code.mem, hn _ (hv a)⟩, hm _ (hv a)⟩
  let K : GermMap f S T := ofLabels hs L (fun a b ↦ he a b _ _ (hF a) (hF b))
    (fun t ht ↦ hc _ _ (hF _) t (ElementName.eval_const hs ht))
  have h (a : Q.ElementName S) A (ha : a.Realizes A) (x : P.Generics) :
      (K.label a).eval x = val x.val (apply R A) :=
    (he a a _ _ (hF a) ha x).mpr (Eventually.of_forall fun _ ↦ rfl)
  exact ⟨K, K.represents_names hs ht hr hn h, h⟩

end GermMap

end TopologyByExample.Forcing.ForcingPoset
