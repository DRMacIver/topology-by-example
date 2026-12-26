/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.ArrayCode
public import TopologyByExample.Forcing.Capture.Signs.Models.BasisGraph

/-!
# Reading lists from the graphs of variables

Restrict a family on the configuration space to the parameter and
integer position pairs. This gives an array in the exact format of
a basis, allowing repetitions during projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Germ

open TransitiveModel ForcingPoset CaptureFrame Capture.Trace CaptureTraces CaptureEvents

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X S T A : ZFSet.{u}}

/-- The exact graph on the indicated product domain. -/
structure ListGraph (S : ZFSet.{u}) (v : ZFSet.{u} → P.ElementName T)
    (A : ZFSet.{u}) : Prop extends CaptureEvents.Code P S A where
  /-- The graph consists precisely of the parameter, index and value triples. -/
  iff : ∀ y : P.Generics, ∀ u ∈ S, Happens A y.val u ↔
    ∃ t ∈ S, ∃ n ∈ ZFSet.omega, ∃ z ∈ S,
      u = ZFSet.pair (ZFSet.pair t n) z ∧ (v (ZFSet.pair t n)).eval y = z

/-- A joint Borel graph on configurations gives a Borel array. -/
theorem ListGraph.array {v : ZFSet.{u} → P.ElementName T}
    (h : ListGraph S v A) (b : Base M.carrier X S)
    (hs : T ⊆ S) (hsec : ∀ y : P.Generics, Sections (M.extend _ y.property).carrier X)
    (hb : BorelGraph X S v) :
    ArrayCode P X S T A ∧ ∀ y : P.Generics, ∀ t ∈ S, ∀ n,
      seq (eval S A y.val) t n = (v (ZFSet.pair t (zfNat n))).eval y := by
  have hw (y : P.Generics) :
      Array S (tests (M.extend _ y.property).carrier X S) (eval S A y.val) ∧
        ∀ t ∈ S, ∀ n, seq (eval S A y.val) t n = (v (ZFSet.pair t (zfNat n))).eval y := by
    obtain ⟨g, hg, he⟩ := hb y
    have hy : M.carrier ⊆ (M.extend _ y.property).carrier :=
      subset_genericExtension _ y.property.one_mem
    have a := (b.lift hy).algebra (hsec y)
    let R t n z := row g (ZFSet.pair t n) z
    have hr : Listing S (tests (M.extend _ y.property).carrier X S) R := by
      refine ⟨?_, fun t ht n hn ↦ ?_⟩
      · unfold R
        trace_def a [binary_row a hg]
      have hp := a.pair ht (a.nat hn)
      have hz := hs ((v (ZFSet.pair t n)).mem y)
      exact ⟨_, ⟨hz, (he _ hp _ hz).mpr rfl⟩, fun z h ↦ ((he _ hp z h.1).mp h.2).symm⟩
    obtain ⟨ha, h'⟩ := array_of_relation (f := eval S A y.val) a (b.lift hy).naturals hr fun u ↦ by
      rw [eval, ZFSet.mem_sep]
      refine and_congr_right fun hu ↦ (h.iff y u hu).trans ?_
      exact exists_congr fun t ↦ and_congr_right fun ht ↦ exists_congr fun n ↦
        and_congr_right fun hn ↦ exists_congr fun z ↦ and_congr_right fun hz ↦
          and_congr Iff.rfl (he _ (a.pair ht (a.nat hn)) z hz).symm
    exact ⟨ha, fun t ht n ↦ ((he _ (a.pair ht (a.nat (zfNat_mem_omega n))) _
      (ha.seq_mem ht n)).mp (h' _ ht _ (zfNat_mem_omega n))).symm⟩
  refine ⟨⟨h.toCode, fun y ↦ (hw y).1, fun y t ht n ↦ ?_⟩, fun y ↦ (hw y).2⟩
  rw [(hw y).2 t ht n]
  exact (v _).mem y

end TopologyByExample.Forcing.CaptureSmall.Germ
