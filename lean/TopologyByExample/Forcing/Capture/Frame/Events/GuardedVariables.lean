/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.OpenVariables
public import TopologyByExample.Forcing.Capture.Frame.Configurations.PartialGraph
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame

/-!
# Filling in a partially measurable family

Suppose an internal family, restricted to an event on the arguments,
has a Borel graph in each extension. Fill in a fixed default value off
the event. This gives a total Borel family in the same alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureFrame Capture.Trace

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {S T X d E : ZFSet.{u}}
  {v : ZFSet.{u} → P.ElementName T}

/-- Modify a family on the complement of an open event on parameters. -/
theorem VariableFamily.modify (hv : VariableFamily S v) (hs : S ∈ M.carrier)
    (ht : T ∈ M.carrier) (hd : d ∈ T) (he : Code P S E) :
    ∃ w : ZFSet.{u} → P.ElementName T, VariableFamily S w ∧
      ∀ t ∈ S, ∀ x : P.Generics,
        (Happens E x.val t → (w t).eval x = (v t).eval x) ∧
        (¬ Happens E x.val t → (w t).eval x = d) := by
  classical
  obtain ⟨A, ha, hA⟩ := hv
  let F := opposite P S E
  have hf : Code P S F := opposite_code _ hs he.mem
  let R t p z := At E p t ∧ At (apply A t) p z ∨ At F p t ∧ d = z
  let u (t) (x : P.Generics) := if Happens E x.val t then (v t).eval x else d
  have hr : Definable3 M.carrier R := by
    have hv := trans ht hd
    have hm := he.mem
    have hn : F ∈ M.carrier := hf.mem
    unfold R
    zfdef [def_at, def_app, app_mem]
  have ho t (hu : t ∈ S) p (_ : p ∈ P.P) q (_ : q ∈ P.P) (h : P.Le q p)
      z (_ : z ∈ T) : R t p z → R t q z :=
    fun r ↦ r.imp (And.imp (he.down h) ((hA t hu).code.down h))
      (And.imp_left (hf.down h))
  have hw t (_ : t ∈ S) x : u t x ∈ T := by
    unfold u
    split
    · exact (v t).mem x
    exact hd
  have hh t (hu : t ∈ S) (x : P.Generics) z (_ : z ∈ T) :
      (∃ p ∈ x.val, R t p z) ↔ u t x = z := by
    by_cases h : Happens E x.val t
    · rw [show u t x = (v t).eval x from ite_eq_left h, ← (hA t hu).iff]
      constructor
      · rintro ⟨p, hp, ⟨-, h⟩ | ⟨hf', -⟩⟩
        · exact ⟨p, hp, h⟩
        exact ((happens_opposite hs he x.property hu).mp ⟨_, hp, hf'⟩ h).elim
      intro h'
      obtain ⟨p, hp, hp'⟩ := h
      obtain ⟨q, hq, hl, ha⟩ := (hA t hu).code.meet x.property.toIsFilter hp h'
      exact ⟨q, hq, Or.inl ⟨he.down hl hp', ha⟩⟩
    rw [show u t x = d from ite_eq_right h]
    obtain ⟨p, hp, hp'⟩ := (happens_opposite hs he x.property hu).mpr h
    exact ⟨fun ⟨q, hq, h'⟩ ↦ (h'.resolve_left fun r ↦ h ⟨q, hq, r.1⟩).2,
      fun e ↦ ⟨p, hp, Or.inr ⟨hp', e⟩⟩⟩
  obtain ⟨w, hw, he⟩ := of_pred (ElementName.const P ht hd) hs ht hr ho hw hh
  refine ⟨w, hw, fun t hu x ↦ ?_⟩
  rw [he t hu x]
  exact ⟨fun h ↦ ite_eq_left h, fun h ↦ ite_eq_right h⟩

/-- Extend a Borel partial graph by a single constant outside its domain. -/
theorem VariableFamily.totalize (hv : VariableFamily S v) (h : Base M.carrier X S)
    (ht : T ∈ M.carrier) (hts : T ⊆ S) (hd : d ∈ T) (he : Code P S E)
    (hs : ∀ x : P.Generics, Sections (M.extend _ x.property).carrier X)
    (hb : ∀ x : P.Generics, PartialGraph (M.extend _ x.property).carrier X S
      (fun t ↦ (v t).eval x) (Happens E x.val)) :
    ∃ w : ZFSet.{u} → P.ElementName T, VariableFamily S w ∧ BorelGraph X S w ∧
      ∀ t ∈ S, ∀ x : P.Generics, Happens E x.val t → (w t).eval x = (v t).eval x := by
  obtain ⟨w, hw, hwe⟩ := hv.modify h.mem_S ht hd he
  refine ⟨w, hw, fun x ↦ ?_, fun t hu x ↦ (hwe t hu x).1⟩
  have hi : M.carrier ⊆ (M.extend _ x.property).carrier :=
    subset_genericExtension _ x.property.one_mem
  have hx := h.lift hi
  have ha := hx.algebra (hs x)
  have hc := (hb x).domain hx (hs x) (fun t _ ↦ hts ((v t).mem x))
  obtain ⟨g, hg, he⟩ := hb x
  have hr : Binary S (tests (M.extend _ x.property).carrier X S) fun t z ↦
      row g t z ∨ ¬ Happens E x.val t ∧ d = z :=
    Read.or ha (binary_row ha hg) (Read.and ha (Read.not ha (hc.unary ha))
      (Read.eq ha (.const (hts hd)) (.var 1)))
  refine ⟨_, hr.test, fun t hu z hz ↦ (row_code (Γ := fun t z ↦
    row g t z ∨ ¬ Happens E x.val t ∧ d = z) h.domain hu hz).trans ?_⟩
  rw [he t hu z hz]
  by_cases h' : Happens E x.val t
  · simp only [h', (hwe t hu x).1 h', true_and, not_true_eq_false, false_and, or_false]
  simp only [h', (hwe t hu x).2 h', false_and, not_false_eq_true, true_and, false_or]

end TopologyByExample.Forcing.CaptureEvents
