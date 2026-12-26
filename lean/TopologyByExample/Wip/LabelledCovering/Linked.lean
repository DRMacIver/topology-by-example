/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LabelledCovering.Property
public import TopologyByExample.Forcing.QSetIteration.Step
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The covering property with labels and linked posets

A poset is finitely linked if its conditions have countably many colours and labels with the
following property. Let `ζ` be a condition below a condition `η`. Then the label of `η` has a
neighbourhood such that `ζ` and any finitely many conditions with the colour of `η` and with labels
in this neighbourhood have a common lower bound. Such posets keep the covering property with
labels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel CccPrecaliber

/-- The colouring `c` and the labelling `l` witness that the preorder `R` on `W` is finitely
linked. The set `Fn` contains the finite subsets of `W`. -/
structure FinLinked (W Z U Fn R c l : ZFSet.{u}) : Prop where
  colour : ZFSet.IsFunc W ZFSet.omega c
  label : ZFSet.IsFunc W Z l
  compat : ∀ ζ ∈ W, ∀ η ∈ W, ZFSet.pair ζ η ∈ R → ∀ n ∈ ZFSet.omega, ZFSet.pair η n ∈ c →
    ∀ z ∈ Z, ZFSet.pair η z ∈ l → ∃ O ∈ U, Avoids O z ∧
      ∀ A ∈ Fn, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c ∧ ∃ z' ∈ Z, ZFSet.pair ξ z' ∈ l ∧ Avoids O z') →
        ∃ ρ ∈ W, ZFSet.pair ρ ζ ∈ R ∧ ∀ ξ ∈ A, ZFSet.pair ρ ξ ∈ R

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {d : EscapeData.{u}}
  {R Fn c l e h j : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- Finitely linked posets keep the covering property with labels. -/
theorem linked_labelledCoveringIn (hX : IsGenExt N N' (aleph1In N) R H)
    (hZ : IsLabels N d.Z d.F) (hj : j ∈ N) (hJ : IsJoin d j)
    (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N) (hc : c ∈ N) (hl : l ∈ N)
    (hFn : ∀ A ∈ b3FinSubsetsIn N (aleph1In N), A ∈ Fn)
    (hL : FinLinked (aleph1In N) d.Z d.F Fn R c l)
    (hLab : LabelledCoveringIn N d.Z d.F e h) : LabelledCoveringIn N' d.Z d.F e h := by
  refine labelledCoveringIn_of_dense hX hZ hi he hh fun Y hY hmono p hp hS ↦ ?_
  have hO := aleph1In_mem (M := N)
  have hR := hX.R_mem
  have hZN := hZ.mem
  have hw := omega_mem (M := N)
  have hZZ := prod_mem hZN hZN
  have hpN := trans hO hp
  -- one colour
  obtain ⟨n, hn, hSn⟩ := hS.press_countable (sep_mem_of_definable (by tvdef) hO) hw
    isCountableIn_omega (R := fun n γ ↦ ∃ q ∈ aleph1In N, ZFSet.pair q p ∈ R ∧ ZFSet.pair q n ∈ c ∧
      ∃ y ∈ d.Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y) (by tvdef) fun γ hγ ↦ by
      obtain ⟨-, q, hq, hqp, y, hy, hqY⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨n, hn, -⟩ := hL.colour.2 q hq
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hL.colour.1 hn)).2, q, hq, hqp, hn, y, hy, hqY⟩
  have hnN := trans hw hn
  -- the relation of the joined labels
  let L := ZFSet.pairSep (fun γ w ↦ ∃ q ∈ aleph1In N, ZFSet.pair q p ∈ R ∧ ZFSet.pair q n ∈ c ∧
    ∃ y ∈ d.Z, ZFSet.pair q (ZFSet.pair γ y) ∈ Y ∧ ∃ v ∈ d.Z, ZFSet.pair q v ∈ l ∧
      ZFSet.pair (ZFSet.pair y v) w ∈ j) (aleph1In N) d.Z
  have hLN : L ∈ N := pairSep_mem (by tvdef) hO hZN
  obtain ⟨F, hF, γ, w, hγ, hjo⟩ := hLab L hLN (fun z hz ↦ by
    obtain ⟨γ, hγ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hγ, hy⟩) (hSn.mono (fun γ hγ ↦ by
      obtain ⟨h1, q, hq, hqp, hqn, y, hy, hqY⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨v, hv, -⟩ := hL.label.2 q hq
      have hvZ := (ZFSet.pair_mem_prod.mp (hL.label.1 hv)).2
      obtain ⟨w, hw, -⟩ := hJ.func.2 _ (ZFSet.pair_mem_prod.mpr ⟨hy, hvZ⟩)
      have hwZ := (ZFSet.pair_mem_prod.mp (hJ.func.1 hw)).2
      have hγO := (ZFSet.mem_sep.mp h1).1
      exact mem_near.mpr ⟨hγO, w, hwZ, Filling.pair_mem_pairSep.mpr ⟨hγO, hwZ, q, hq, hqp, hqn, y,
        hy, hqY, v, hvZ, hv, hw⟩, avoids_empty⟩) near_subset)
  obtain ⟨hγO, hwZ, q, hq, hqp, hqn, y, hy, hqY, v, hvZ, hqv, hyv⟩ := Filling.pair_mem_pairSep.mp hγ
  refine ⟨q, hq, hqp, γ, hγO, y, hy, hqY, F, hF, fun O hOU ha D hD q' hq' hq'q ↦ ?_⟩
  obtain ⟨O', hO', ha', hcomp⟩ := hL.compat q' hq' q hq hq'q n hn hqn v hvZ hqv
  obtain ⟨V, hV, hVw, hVj⟩ := hJ.refine y v w hyv O hOU O' hO' ha ha'
  obtain ⟨T, hT, hTs, hTj⟩ := (hjo V hV hVw).exists_jointFor hi near_subset hD
  have hTm (δ : ZFSet.{u}) (hδ : δ ∈ T) : ∃ q ∈ aleph1In N, ZFSet.pair q n ∈ c ∧
      ∃ y ∈ d.Z, ZFSet.pair q (ZFSet.pair δ y) ∈ Y ∧ Avoids O y ∧
        ∃ v ∈ d.Z, ZFSet.pair q v ∈ l ∧ Avoids O' v := by
    obtain ⟨-, w', -, h1, h2⟩ := mem_near.mp (hTs hδ)
    obtain ⟨-, -, q, hq, -, h3, y, hy, h4, v, hv, h5, h6⟩ := Filling.pair_mem_pairSep.mp h1
    obtain ⟨h7, h8⟩ := hVj y v w' h6 h2
    exact ⟨q, hq, h3, y, hy, h4, h7, v, hv, h5, h8⟩
  choose! f hf hfn y' hy' hfY hOy v' hv' hfv hOv using hTm
  obtain ⟨A, hA, hAm⟩ := exists_fin (M := N) hO ((finite_of_mem_fin hO hT).image f) fun x hx ↦ by
    obtain ⟨δ, hδ, rfl⟩ := hx
    exact hf δ hδ
  obtain ⟨r, hr, hrq, hrA⟩ := hcomp A (hFn A hA) fun ξ hξ ↦ by
    obtain ⟨δ, hδ, rfl⟩ := (hAm ξ).mp hξ
    exact ⟨hfn δ hδ, v' δ, hv' δ hδ, hfv δ hδ, hOv δ hδ⟩
  exact ⟨r, hr, hrq, T, hT, fun δ hδ ↦ ⟨y' δ, hy' δ hδ, hOy δ hδ,
    hmono _ (hf δ hδ) r hr _ (hrA _ ((hAm _).mpr ⟨δ, hδ, rfl⟩)) (hfY δ hδ)⟩, hTj⟩

end TopologyByExample.IndependentSplitting.Labelled
