/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTransfer.Generic

/-!
# Changing the order of a vertical forcing and a horizontal quotient

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

variable {P Q : ForcingPoset M.carrier}

/-- The lifted model contains the parameters of the remaining forcing. -/
theorem Knows.quotient_data (hp : Knows P θ K) (hq : Knows Q θ K) (c : Cut P Q)
    (hc : HasCCC M.carrier P) (hg : IsGeneric P G) :
    (quotient c hg).P ∈ genericSubmodel P K G ∧
      (quotient c hg).le ∈ genericSubmodel P K G := by
  have hk := hp.lift hc hg
  have hd : residual P Q G ∈ genericSubmodel P K G :=
    hk.sep (hp.sub hg hq.points)
      (PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and (PureDelta0.pair_mem 0 3 8))))))
      [genericSet P G, P.P, P.le, Q.P, Q.le]
      (by simp [hp.filter hg, hp.sub hg hp.points, hp.sub hg hp.order,
        hp.sub hg hq.points, hp.sub hg hq.order]) (fun _ _ ↦ Iff.rfl)
  refine ⟨hd, ?_⟩
  have he : (quotient c hg).le =
      ZFSet.sep (fun x ↦ x ∈ Q.le) (ZFSet.prod (residual P Q G) (residual P Q G)) := by
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · exact fun hz ↦ ⟨(quotient c hg).le_subset hz, by
        obtain ⟨_, -, _, -, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
        exact h⟩
    rintro ⟨hz, hv⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact Filling.pair_mem_pairSep.mpr ⟨hx, hy, hv⟩
  rw [he]
  exact hk.sep (model_prod_mem hk hd hd) (PureDelta0.mem 0 1) [Q.le]
    (by simp [hp.sub hg hq.order]) (fun _ _ ↦ Iff.rfl)

/-- The first forcing preserves the countable chain condition of the second. -/
def Keeps (P Q : ForcingPoset M.carrier) :=
  ∀ G, ∀ hg : IsGeneric P G, HasCCC (M.extend P hg).carrier
    (later Q (subset_genericExtension _ hg.one_mem))

/-- Preservation of the first uncountable ordinal. -/
def PreservesOne (P : ForcingPoset M.carrier) :=
  ∀ G, ∀ hg : IsGeneric P G, aleph1In (M.extend P hg).carrier = aleph1In M.carrier

/-- A generic over a larger universe is generic over the smaller one. -/
theorem generic_down {P : ForcingPoset V} (hs : V ⊆ W) (hg : IsGeneric (later P hs) G) :
    IsGeneric P G :=
  ⟨⟨hg.subset, hg.one_mem, hg.upward, hg.directed⟩, fun D hd hv ↦ hg.meets_dense D (hs hd) hv⟩

/-- Commute the vertical extension through the horizontal quotient. -/
theorem commute_quotient (c : Cut P Q) (hg : IsGeneric Q G)
    {R : ForcingPoset (M.extend P (c.generic hg)).carrier}
    (hj : IsGeneric (later R (W := (M.extend Q hg).carrier) (c.extension G)) J) :
    ∃ h : IsGeneric R J,
      IsGeneric (later (quotient c (c.generic hg))
        (W := ((M.extend P (c.generic hg)).extend R h).carrier)
        (subset_genericExtension R h.one_mem)) G := by
  let U := M.extend P (c.generic hg)
  let Z := quotient c (c.generic hg)
  have hz := quotient_generic c hg
  have hw : (U.extend Z hz).carrier ⊆ (M.extend Q hg).carrier := (quotient_world c hg).subset
  let R' : ForcingPoset (U.extend Z hz).carrier := later R (subset_genericExtension _ hz.one_mem)
  have h : IsGeneric R' J :=
    ⟨⟨hj.subset, hj.one_mem, hj.upward, hj.directed⟩, fun D hd hv ↦ hj.meets_dense D (hw hd) hv⟩
  obtain ⟨hf, hh⟩ := prod_generic_comm U Z R hz R' rfl rfl rfl h
  exact ⟨hf, (hh (later Z (subset_genericExtension _ hf.one_mem)) rfl rfl rfl).choose⟩

end TopologyByExample.Forcing.CaptureMixed

