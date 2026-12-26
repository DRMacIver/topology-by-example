/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Thin

/-!
# Choosing many witnesses in a pattern extension

A countable family of requirements, each met densely, can be witnessed
simultaneously by one ground table. Countably many such tables cover all
the generic possibilities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

open CaptureVertices (app_mem def_app)

variable {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

private theorem selector (hf : Quiet P) (hi : I ∈ M.carrier) (hc : IsCountableIn M.carrier I)
    (hx : X ∈ M.carrier) (hd : Definable3 M.carrier R) (hg : IsGeneric P G)
    (he : ∀ i ∈ I, ∃ x ∈ X, ∃ p ∈ G, R i x p) :
    ∃ f ∈ funsIn M.carrier I X, ∀ i ∈ I, ∃ p ∈ G, R i (apply f i) p := by
  have hp := P.P_mem
  let H z p := ∃ i ∈ I, ∃ x ∈ X, z = ZFSet.pair i x ∧ R i x p
  have hh : Definable2 M.carrier H := by unfold H; zfdef [hd]
  let A := ZFSet.pairSep H (ZFSet.prod I X) P.P
  have ha : A ∈ M.carrier := pairSep_mem hh (prod_mem hi hx) hp
  let W := (M.extend _ hg).carrier
  let g := genericSet P G
  have hgw : g ∈ W := genericSet_mem_genericExtension _ hg.toIsFilter
  have hfix := hf _ hg
  have haw : A ∈ W := hfix.sub ha
  let D i x := ∃ p ∈ g, ZFSet.pair (ZFSet.pair i x) p ∈ A
  have hd' : Definable2 W D := by unfold D; zfdef
  obtain ⟨f, hfv, hff, hf'⟩ :=
    exists_selector_of_definable (hfix.sub hi) (hfix.sub hx) hd' fun i hi ↦ by
      obtain ⟨x, hx, p, hpg, hh⟩ := he _ hi
      exact ⟨x, hx, p, (mem_genericSet hg.subset).mpr hpg,
        pair_mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩, hg.subset hpg,
          i, hi, x, hx, rfl, hh⟩⟩
  have hv := hfix.func hi (hfix.up hc) hx hfv hff
  refine ⟨f, (mem_funsIn hi hx).mpr ⟨hv, hff⟩, fun i hi ↦ ?_⟩
  obtain ⟨p, hp, hm⟩ := hf' _ hi
  obtain ⟨-, -, _, -, _, -, h, hh⟩ := pair_mem_sep.mp hm
  obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp h
  exact ⟨p, (mem_genericSet hg.subset).mp hp, he.symm ▸ hh⟩

/-- Countably many tables of possible choices suffice. -/
theorem tables (hp : HasCCC M.carrier P) (hf : Quiet P)
    (hi : I ∈ M.carrier) (hc : IsCountableIn M.carrier I)
    (hx : X ∈ M.carrier) (hd : Definable3 M.carrier R)
    (hm : ∀ i ∈ I, ∀ x ∈ X, ∀ p q, P.Le q p → R i x p → R i x q)
    (he : ∀ i ∈ I, ∀ p ∈ P.P, ∃ q ∈ P.P, P.Le q p ∧ ∃ x ∈ X, R i x q) :
    ∃ U ∈ M.carrier, IsCountableIn M.carrier U ∧
      (∀ f ∈ U, ∀ i ∈ I, apply f i ∈ X ∧ ∃ p ∈ P.P, R i (apply f i) p) ∧
      ∀ G, IsGeneric P G → ∃ f ∈ U, ∀ i ∈ I, ∃ p ∈ G, R i (apply f i) p := by
  have hv := P.P_mem
  let T f p := ∀ i ∈ I, ∃ q ∈ P.P, P.Le q p ∧ R i (apply f i) q
  have ht : Definable2 M.carrier T := by
    unfold T
    zfdef [definable_le P, def_app, app_mem, hd]
  have hu : ∀ f p q, P.Le q p → T f q → T f p := by
    intro f p q hqp hh i hi
    obtain ⟨r, hr, hrq, h⟩ := hh _ hi
    exact ⟨_, hr, hrq.trans hqp, h⟩
  let Y := ZFSet.sep (fun f ↦ T f P.one) (funsIn M.carrier I X)
  have ht' : Definable1 M.carrier fun f ↦ T f P.one := by
    have ho := P.one_mem
    zfdef [ht]
  have hy : Y ∈ M.carrier := sep_mem_of_definable ht' (funsIn_mem hi hx)
  have hb (G) (hg : IsGeneric P G) : ∃ f ∈ Y, ∀ p ∈ G, T f p := by
    obtain ⟨f, hfy, hh⟩ := selector hf hi hc hx hd hg fun i hi' ↦ by
      have hiv := trans hi hi'
      have hd' : Definable1 M.carrier fun p ↦ ∃ x ∈ X, R i x p := by zfdef [hd]
      obtain ⟨p, hpg, ⟨x, hx, h⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem hd'
        fun p hp _ ↦ he i hi' p hp
      exact ⟨_, hx, _, hpg, h⟩
    have hff := ((mem_funsIn hi hx).mp hfy).2
    have hall (p) (hpg : p ∈ G) : T f p := by
      intro i hi'
      obtain ⟨q, hq, h⟩ := hh i hi'
      obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hpg hq
      exact ⟨_, hg.subset hr, hrp, hm _ hi' _ (apply_mem_codomain hff hi') _ _ hrq h⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hfy, hall _ hg.one_mem⟩, hall⟩
  obtain ⟨U, hu', hs, hc', hU⟩ := thin hp hy ht hu hb
  refine ⟨_, hu', hc', ?_, fun G hg ↦ ?_⟩
  · intro f hfu i hi'
    obtain ⟨hfy, ht⟩ := ZFSet.mem_sep.mp (hs hfu)
    obtain ⟨q, hq, -, h⟩ := ht i hi'
    exact ⟨apply_mem_codomain ((mem_funsIn hi hx).mp hfy).2 hi', _, hq, h⟩
  obtain ⟨f, hfu, hh⟩ := hU _ hg
  refine ⟨_, hfu, fun i hi' ↦ ?_⟩
  have hiv := trans hi hi'
  have hfv := trans hu' hfu
  have hd' : Definable1 M.carrier (R i (apply f i)) := by zfdef [def_app, app_mem, hd]
  have ht' : Definable1 M.carrier (T f) := by zfdef [ht]
  obtain ⟨p, hpg, ht⟩ := CapturePatterns.eventually_below hg ht' hh
  obtain ⟨q, hq, h, -⟩ := hg.meets_definable_denseBelow hpg hd' fun q hq hqp ↦ ht q hq hqp i hi'
  exact ⟨_, hq, h⟩

end TopologyByExample.Forcing.CaptureMarks
