/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Crossing
public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Selection

/-!
# Location at a limit of uncountable cofinality

The reduction can be taken from the direct union at the given
index. Its name is taken over the smaller horizontal order at which
it was formed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- A terminal condition reduces to any earlier cut. -/
theorem earlier_cut {hκ : κ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hκ) G) (hi : i ∈ κ) :
    Cut (earlier hg hi) (Λ.order hg) :=
  (Λ.live hg).cut hi (Λ.old_live hg _ _).code

/-- Each pair of earlier cuts is a complete inclusion. -/
theorem inside {hκ : κ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hκ) G) (ha : a ∈ κ) (hi : i ∈ κ)
    (hai : a ∈ i) : Cut (earlier hg ha) (earlier hg hi) :=
  (Λ.old_live hg _ _).cut hai (Λ.old_live hg _ _).code

/-- Direct union at an earlier long limit, in the terminal universe. -/
theorem direct_old (hx : Λ.Context X) {hκ : κ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hκ) G)
    (hi : i ∈ κ) (hl : Limit i) (hn : ¬Short M.carrier i) (hv : v ∈ (earlier hg hi).P) :
    ∃ a, ∃ ha : a ∈ i, v ∈ (earlier hg ((Λ.ord.mem hκ).mem_trans ha hi)).P := by
  have hi' := Λ.ord.mem_trans hi hκ
  have hs := (Λ.ord.mem hκ).subset_of_mem hi
  have hg' := (Λ.cut hi' hκ hs).generic hg
  have hh := mt (short_iff (hx.ccc hi') hg' (trans Λ.mem hi') (Λ.ord.mem hi')).mp hn
  rw [earlier, Λ.old_eq] at hv
  obtain ⟨a, ha, hu⟩ := Layout.direct hg' hl hh hv
  refine ⟨_, ha, ?_⟩
  rw [earlier, CaptureNoNew.old_before hg _ hi' ((Λ.ord.mem hi').subset_of_mem ha) hs]
  exact hu

/-- Take a name for an earlier condition in the universe in which it was formed. -/
theorem old_name {hκ : κ ∈ Λ.δ} (hg : IsGeneric (Λ.hor hκ) G)
    (ha : a ∈ κ) (hv : v ∈ (earlier hg ha).P) :
    ∃ τ, Name (Λ.hor (Λ.ord.mem_trans ha hκ)) τ ∧ val G τ = v := by
  have c := Λ.cut (Λ.ord.mem_trans ha hκ) hκ ((Λ.ord.mem hκ).subset_of_mem ha)
  rw [earlier, Λ.old_eq] at hv
  obtain ⟨τ, ht, hn, he⟩ := trans (Λ.order (c.generic hg)).P_mem hv
  exact ⟨_, ⟨ht, hn⟩, (CaptureStages.lift c hn).2.symm.trans he⟩

/-- The needed witnesses exist at each index of uncountable cofinality. -/
theorem locate (hx : Λ.Context X) {hκ : aleph2In M.carrier ∈ Λ.δ}
    (hg : IsGeneric (Λ.hor hκ) G) (hi : i ∈ aleph2In M.carrier)
    (hl : Limit i) (hn : ¬Short M.carrier i)
    (hv : apply (val G f) i ∈ (Λ.order hg).P) :
    ∃ a, ∃ ha : a ∈ i, ∃ b, ∃ hb : b ∈ aleph2In M.carrier, ∃ τ,
      Located hg hi (isOrdinal_aleph2In.mem_trans ha hi) hb f τ := by
  have hh := mt (short_iff (hx.ccc hκ) hg aleph2In_mem isOrdinal_aleph2In).mp long_two
  obtain ⟨b, hb, htarget⟩ := Layout.direct hg limit_two hh hv
  obtain ⟨v, hv', hr⟩ := (earlier_cut hg hi).reduce _ hv
  obtain ⟨a, ha, hw⟩ := direct_old hx hg hi hl hn hv'
  obtain ⟨τ, ht, rfl⟩ := old_name hg _ hw
  exact ⟨_, ha, _, hb, _, ht, hw, htarget, hr⟩

/-- Strengthen a given condition in the generic so that it forces this location. -/
theorem entry_exists (hx : Λ.Context X) {hκ : aleph2In M.carrier ∈ Λ.δ}
    (hg : IsGeneric (Λ.hor hκ) G) (hi : i ∈ aleph2In M.carrier)
    (hl : Limit i) (hn : ¬Short M.carrier i) (hf : Name (Λ.hor hκ) f)
    (hv : apply (val G f) i ∈ (Λ.order hg).P) (hp : p ∈ G) :
    ∃ x ∈ M.carrier, Entry Λ hκ f p i x := by
  obtain ⟨a, ha, b, hb, τ, ht, hw, hu, hr⟩ := locate hx hg hi hl hn hv
  have ha' := isOrdinal_aleph2In.mem_trans ha hi
  have ha₀ := Λ.ord.mem_trans ha' hκ
  have c := Λ.cut ha₀ hκ (isOrdinal_aleph2In.subset_of_mem ha')
  have hm := aleph2In_mem (M := M.carrier)
  have h₁ := trans hm hi
  have h₂ := trans hm ha'
  have h₃ := trans hm hb
  have hτ : Name (Λ.hor hκ) τ := ⟨ht.mem, (CaptureStages.lift (G := G) c ht.isName).1⟩
  have hI := check_name (Λ.top hκ) (triple_mem h₁ h₂ h₃)
  obtain ⟨r, hrg, hfr⟩ := (location.truth hf (orders_name hκ) hτ hI hg).mp
    ((location_iff hg hi ha' hb).mpr ⟨hw, hu, hr⟩)
  obtain ⟨q, hq, hqp, hqr⟩ := hg.directed hp hrg
  have he := hqp.mem_left
  refine ⟨_, pair_mem (trans (Λ.hor hκ).P_mem he) (triple_mem h₂ h₃ ht.mem),
    _, he, _, ha, _, hb, _, ht.mem, rfl, hqp, ?_, ?_⟩
  · rw [Λ.read ha₀, read_record]
    exact ht.isName
  exact (location.forced_iff hf (orders_name hκ) hτ hI he).mpr fun J hj hqj ↦
    (location.forced_iff hf (orders_name hκ) hτ hI (hg.subset hrg)).mp hfr J hj
      (hj.upward hqj (hg.subset hrg) hqr)

end TopologyByExample.Forcing.CapturePairing
