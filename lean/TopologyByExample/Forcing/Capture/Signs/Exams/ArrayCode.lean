/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Frame.Events.OpenVariables
public import TopologyByExample.Forcing.Capture.Signs.Names.MakeArray

/-!
# Variable arrays as families of names

The variables of an array are indexed by a parameter and a natural
number. Extend the indexing to all configurations by a fixed label.
The extended family has a Borel graph and a ground code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Germ

open TransitiveModel ForcingPoset CaptureFrame Capture.Trace CaptureVertices CaptureTraces
open CaptureEvents

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X S T A d : ZFSet.{u}}

/-- A Borel array of labels in a prescribed set, with repetitions allowed. -/
structure ArrayCode (P : ForcingPoset M.carrier) (X S T A : ZFSet.{u}) : Prop where
  /-- Ground code for the open assertions about the graph. -/
  code : CaptureEvents.Code P S A
  /-- In every extension it is a Borel array. -/
  array : ∀ y : P.Generics, Array S (tests (M.extend _ y.property).carrier X S) (eval S A y.val)
  /-- Every entry is an admissible label. -/
  pool : ∀ y : P.Generics, ∀ t ∈ S, ∀ n, seq (eval S A y.val) t n ∈ T

/-- Each entry is a name, simultaneously for every parameter and integer. -/
theorem ArrayCode.names (h : ArrayCode P X S T A) (b : Base M.carrier X S)
    (ht : T ∈ M.carrier) (hs : T ⊆ S)
    (hsec : ∀ y : P.Generics, Sections (M.extend _ y.property).carrier X) :
    ∃ v : ZFSet.{u} → P.ElementName T, VariableFamily S v ∧ BorelGraph X S v ∧
      ∀ y : P.Generics, ∀ t ∈ S, ∀ n,
        (v (ZFSet.pair t (zfNat n))).eval y = seq (eval S A y.val) t n := by
  classical
  obtain ⟨G, hg, -⟩ := exists_generic M P P.one_mem_P
  let d := seq (eval S A G) ∅ 0
  have hd : d ∈ T := h.pool ⟨G, hg⟩ ∅ b.domain.empty 0
  let w u (y : P.Generics) :=
    if (unpack u).2 ∈ ZFSet.omega then atLetter (eval S A y.val) (unpack u).1 (unpack u).2
    else d
  let R u p z := ((unpack u).2 ∈ ZFSet.omega ∧
    At A p (ZFSet.pair (ZFSet.pair (unpack u).1 (unpack u).2) z)) ∨
      ((unpack u).2 ∉ ZFSet.omega ∧ d = z)
  have hr : Definable3 M.carrier R := by
    have hv := trans ht hd
    have ha := h.code.mem
    have hl := internal_left (V := M.carrier)
    have hg := internal_right (V := M.carrier)
    unfold R
    zfdef [def_at, hl.defn, hl.mem, hg.defn, hg.mem]
  have ho u (_ : u ∈ S) p (_ : p ∈ P.P) q (_ : q ∈ P.P) (hqp : P.Le q p)
      z (_ : z ∈ T) : R u p z → R u q z :=
    fun r ↦ r.imp (And.imp_right (h.code.down hqp)) id
  have hw u (hu : u ∈ S) (y : P.Generics) : w u y ∈ T := by
    unfold w
    split
    · rename_i hn
      obtain ⟨n, he⟩ := mem_omega_iff.mp hn
      rw [he]
      exact h.pool y _ (b.domain.projections hu).1 n
    exact hd
  have hh u (hu : u ∈ S) (y : P.Generics) z (hz : z ∈ T) :
      (∃ p ∈ y.val, R u p z) ↔ w u y = z := by
    by_cases hn : (unpack u).2 ∈ ZFSet.omega
    · simp only [w, ite_eq_left hn, R, hn, true_and, not_true_eq_false, false_and, or_false]
      exact h.code.eval_iff.symm.trans ((h.array y).at_iff (b.domain.projections hu).1 hn)
    simp only [w, ite_eq_right hn, R, hn, false_and, not_false_eq_true, true_and, false_or]
    exact ⟨fun ⟨_, _, he⟩ ↦ he, fun he ↦ ⟨_, y.property.one_mem, he⟩⟩
  obtain ⟨v, hv, he⟩ := VariableFamily.of_pred (ElementName.const P ht hd) b.mem_S ht hr ho hw hh
  refine ⟨v, hv, fun y ↦ ?_, fun y t ht n ↦ ?_⟩
  · have hy : M.carrier ⊆ (M.extend _ y.property).carrier :=
      subset_genericExtension _ y.property.one_mem
    have a := (b.lift hy).algebra (hsec y)
    let R u z := ((unpack u).2 ∈ ZFSet.omega ∧
      row (eval S A y.val) (ZFSet.pair (unpack u).1 (unpack u).2) z) ∨
        ((unpack u).2 ∉ ZFSet.omega ∧ d = z)
    have hr : Binary S (tests (M.extend _ y.property).carrier X S) R := by
      have hω := (b.lift hy).naturals
      have hd' := hs hd
      unfold R
      trace_def a [binary_row a (h.array y).mem]
    refine ⟨_, hr.test, fun u hu z hz ↦ (row_code (Γ := R) b.domain hu hz).trans ?_⟩
    rw [he u hu y]
    by_cases hn : (unpack u).2 ∈ ZFSet.omega
    · simp only [R, w, hn, true_and, not_true_eq_false, false_and, or_false, ite_true]
      exact (h.array y).at_iff (b.domain.projections hu).1 hn
    simp only [R, w, hn, false_and, not_false_eq_true, true_and, false_or, ite_false]
  rw [he _ (b.domain.pair ht (b.domain.nat (zfNat_mem_omega n))) y]
  simp only [w, unpack_pair, zfNat_mem_omega, ite_true, seq]

end TopologyByExample.Forcing.CaptureSmall.Germ
