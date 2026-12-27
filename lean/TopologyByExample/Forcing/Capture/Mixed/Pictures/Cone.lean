/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Offers
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Guards

/-!
# Uniform reservations on a cone

Every pattern condition can be strengthened to one below which all
the choices made by a single table work simultaneously. This statement
about the table is bounded, so it can be reflected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C D E F H I K L N Q R T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureEvents
open CaptureVertices (def_app app_mem)

/-- A reservation works in every generic below a pattern condition. -/
def Covers (B L Z δ s q : ZFSet.{u}) : Prop :=
  ∀ r ∈ B, ZFSet.pair r q ∈ L → ∃ v ∈ B, ZFSet.pair v r ∈ L ∧ Gives Z v δ s

/-- Coverage is expressed by a bounded formula. -/
theorem pure_covers (B L Z δ s q : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Covers (ρ B) (ρ L) (ρ Z) (ρ δ) (ρ s) (ρ q) :=
  .ball B ((PureDelta0.pair_mem 0 (q + 1) (L + 1)).imp
    (.bex (B + 1) ((PureDelta0.pair_mem 0 1 (L + 2)).and
      (pure_gives (Z + 2) 0 (δ + 2) (s + 2)))))

/-- A generic containing the pattern condition realizes each of its reservations. -/
theorem Covers.realize (h : Covers P.P P.le Z δ s q) (hz : Z ∈ M.carrier)
    (hδ : δ ∈ M.carrier) (hs : s ∈ M.carrier) (hj : IsGeneric P J) (hq : q ∈ J) :
    ∃ v ∈ J, Gives Z v δ s := by
  have hd : Definable1 M.carrier (fun v ↦ Gives Z v δ s) := by zfdef [def_gives hz]
  obtain ⟨v, hv, he, -⟩ := hj.meets_definable_denseBelow hq hd h
  exact ⟨_, hv, he⟩

/-- One cone suffices for all the offers in a table. -/
theorem Offers.cone (h : Offers P A K N δ U) (hk : Pool P A K N δ) (hq : q ∈ P.P) :
    ∃ u ∈ P.P, P.Le u q ∧ ∃ f ∈ U, ∀ p ∈ N, ∀ Z ∈ K, Holds p Z →
      Covers P.P P.le Z δ (apply f (ZFSet.pair p Z)) u := by
  obtain ⟨J, hj, hqj⟩ := exists_generic M P hq
  obtain ⟨f, hf, h'⟩ := h.covers _ hj
  let T r := ∀ p ∈ N, ∀ Z ∈ K, Holds p Z →
    ∃ v ∈ P.P, P.Le v r ∧ Gives Z v δ (apply f (ZFSet.pair p Z))
  have hp := P.P_mem
  have hn := hk.mem
  have hm := hk.models
  have hd := trans (aleph1In_mem (M := M.carrier)) hk.height
  have hv := trans h.mem hf
  have ht : Definable1 M.carrier T := by
    unfold T Gives
    zfdef [def_holds, definable_le P, def_at, def_app, app_mem]
  obtain ⟨r, hr, hh⟩ := CapturePatterns.eventually_below hj ht fun r hr p hp Z hz hZ ↦ by
    obtain ⟨v, hv, he⟩ := h' _ hp _ hz hZ
    obtain ⟨w, hw, hwr, hwv⟩ := hj.directed hr hv
    obtain ⟨a, F, rfl⟩ := unpack (hk.sub hp)
    have hc := ((pack_mem hk.family).mp (hk.sub hp)).promise (holds_pack.mp hZ)
    exact ⟨_, hj.subset hw, hwr, hc.down hwv he⟩
  obtain ⟨u, hu, huq, hur⟩ := hj.directed hqj hr
  exact ⟨_, hj.subset hu, huq, _, hf, fun p hp Z hz hZ v hv hvu ↦
    hh _ hv (ForcingPoset.Le.trans hvu hur) _ hp _ hz hZ⟩

end TopologyByExample.Forcing.CaptureMarks
