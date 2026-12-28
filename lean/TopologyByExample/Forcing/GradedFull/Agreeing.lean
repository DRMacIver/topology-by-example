/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.HitSets
public import TopologyByExample.Forcing.GradedFull.Row
public import TopologyByExample.Forcing.TightnessModels.IterateLines

/-!
# Guarded conditions for coding by towers agreeing on a club

Coding forcings used in constructing a uniformising tower preserve the guess for a fixed
ground model tower. Reflect the description of the forcing into the countable submodel
and use mutual refinement to work with the reflected tower.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PPointLimit BoundedQSet GradedFull ProperIteration
open PartitionForcing hiding stagePoset

namespace TowerCoding.Agrees

variable {W : Set ZFSet.{u}} {I B B' : ZFSet.{u}}

/-- Agreement on a club is symmetric. -/
theorem symm (h : Agrees W I B B') : Agrees W I B' B := by
  obtain ⟨C, hC, hc, he⟩ := h
  exact ⟨C, hC, hc, fun j hj k hk ↦ (he j hj k hk).symm⟩

/-- A tower agreeing with a decreasing tower on a club refines its rows. -/
theorem refinesRows (h : Agrees W I B B')
    (hd : ∀ i ∈ I, ∀ j ∈ i, Ev fun k ↦ ZFSet.pair i k ∈ B → ZFSet.pair j k ∈ B) :
    RefinesRows I B B' := by
  obtain ⟨C, -, hc, he⟩ := h
  intro i hi
  obtain ⟨j, hj, hij⟩ := hc.2.1 i hi
  obtain ⟨m, hm, hg⟩ := hd j (hc.1 hj) i hij
  exact ⟨j, hc.1 hj, hij, m, hm, fun k hk hmk hB ↦ hg k hk hmk ((he j hj k hk).mp hB)⟩

end TowerCoding.Agrees

namespace GradedFull

open TowerCoding

variable {M : CTM.{u}} {I B₀ B A e c g T θ N L : ZFSet.{u}} {hI : I ∈ M.carrier}
  {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier} {hc : c ∈ M.carrier}
  {hg : g ∈ M.carrier}

/-- A coding poset on a tower agreeing with `B₀` has guarded generic conditions for `B₀`.
The submodel need only contain the poset and the ground parameters. -/
theorem oneStep_mix_of_agrees (hi : IsIndex M.carrier I)
    (hBK : B ⊆ ZFSet.prod I ZFSet.omega) (hAK : A ⊆ ZFSet.prod I ZFSet.omega)
    (hag : BoundedQSet.IsTower M.carrier I B A → Agrees M.carrier I B₀ B)
    (hd : ∀ i ∈ aleph1In M.carrier, ∀ j ∈ i,
      Ev fun k ↦ ZFSet.pair i k ∈ B₀ → ZFSet.pair j k ∈ B₀)
    (hT : T ∈ M.carrier) (hBN : B₀ ∈ N) (heN : e ∈ N) (hr : rndBinSeqs ∈ N) :
    OneStep M.carrier (mixPoset M.carrier hI hB hA he hc hg) θ N
      (graded M.carrier) (rows M.carrier) (rel M.carrier T)
      (hitSet M.carrier T B₀ N (Model.height M.carrier N) L) := by
  by_cases h0 : ∅ ∈ c
  swap
  · rw [mixPoset_thin h0]
    exact oneStep_of_meetsDense (thinPoset_finitelyDecisive _ _).meeting
  by_cases ht : IsCode e ∧ BoundedQSet.IsTower M.carrier I B A
  swap
  · rw [mixPoset_code h0]
    exact oneStep_of_meetsDense (codePoset_single ht).meeting
  intro h hP hl
  obtain ⟨B', hB'N, A', hA'N, Y, hB', hA', hY, hQ, hc', hδ⟩ :=
    reflect_code_of_agrees hi h0 hBK hAK ht.2 (hag ht.2) h.model hl hBN heN hr
  rw [hQ] at hP hl ⊢
  by_cases ht' : IsCode e ∧ BoundedQSet.IsTower M.carrier (aleph1In M.carrier) B' A'
  · exact oneStep_of_refinesRows hT hBN hB'N (hc'.refinesRows hd) (hc'.symm.refinesRows ht'.2.1)
      hδ (fun _ _ ↦ oneStep_code ⟨hB', hA', he, hY, ht'.1, ht'.2⟩ hT hA'N hB'N heN hr) h hP hl
  · exact oneStep_of_meetsDense (codePoset_single ht').meeting h hP hl

/-- All the iterands coding with agreeing towers preserve lists. -/
theorem supplies_line_keepsLists (D : Ground M.carrier)
    (ht : BoundedQSet.IsTower M.carrier (aleph1In M.carrier) D.B D.A)
    {b w : ZFSet.{u}} (hb : b ∈ M.carrier) :
    Supplies (lineSpec M D.meme D.memB hb) (KeepsLists D w) := by
  refine (lineData D.meme D.memB).supplies_spec hb ?_
  intro W hW c g hc hg h1 hsub T hT _ θ N L _ hBN heN hr _ _ _
  refine oneStep_mix_of_agrees (hc := hc) (hg := hg) (isIndex_of_subset hW)
    ZFSet.sep_subset (fun _ hz ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hz).1).1)
    (fun h ↦ (fits_of_isTower h).resolve_left ht.ne_empty)
    (h1 ▸ ht.1) (hsub hT) hBN heN hr

end GradedFull

end TopologyByExample.Forcing
