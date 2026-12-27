/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Model
public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Maps

/-!
# Small dense subsets on the horizontal axis

At every proper cut give the members of one dense subset distinct
countable ordinals. At a common model cut these ordinals are fixed
and the two model parts of the generic filter correspond.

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

/-- A dense presentation of size at most the first uncountable cardinal. -/
def Small (Λ : Layout M) :=
  ∀ i ∈ aleph2In M.carrier, ∀ hi : i ∈ Λ.δ, ∃ D ∈ M.carrier,
    D ⊆ (Λ.hor hi).P ∧ (Λ.hor hi).IsDense D ∧ HasInjectionIn M.carrier D (aleph1In M.carrier)

/-- One table of numbered dense subsets at all proper cuts. -/
def Numbered (Λ : Layout M) (F : ZFSet.{u}) :=
  ∀ i ∈ aleph2In M.carrier, ∀ hi : i ∈ Λ.δ,
    ∃ D f, apply F i = ZFSet.pair D f ∧ D ⊆ (Λ.hor hi).P ∧ (Λ.hor hi).IsDense D ∧
      IsInjection D (aleph1In M.carrier) f

/-- Choose all the presentations at once. -/
theorem Small.numbered (hd : Small Λ) (hκ : aleph2In M.carrier ∈ Λ.δ) :
    ∃ F ∈ M.carrier, Numbered Λ F := by
  let R (i x) := Read M.carrier (apply Λ.E i) fun B L _ ↦
    ∃ D ∈ M.carrier, ∃ f ∈ M.carrier, x = ZFSet.pair D f ∧ (∀ d ∈ D, d ∈ B) ∧
      (∀ b ∈ B, ∃ d ∈ D, ZFSet.pair d b ∈ L) ∧ IsInjection D (aleph1In M.carrier) f
  have hr : Definable2 M.carrier R := by
    have he := Λ.horizontal
    have h₁ := aleph1In_mem (M := M.carrier)
    have h : Definable3 M.carrier IsInjection :=
      (Delta0Pred.isInjection trans nonempty 0 1 2).toDefinable
    unfold R Read triple
    zfdef [h, apply_def (V := M.carrier), apply_internal (V := M.carrier)]
  obtain ⟨F, hf, hv⟩ := choose_table aleph2In_mem hr fun i hi ↦ by
    have hu := Λ.ord.mem_trans hi hκ
    obtain ⟨D, hD, hs, hd', f, hm, hi'⟩ := hd _ hi hu
    refine ⟨_, pair_mem hD hm, ?_⟩
    unfold R
    rw [Λ.read hu, read_record]
    exact ⟨_, hD, _, hm, rfl, fun _ h ↦ hs h, hd', hi'⟩
  refine ⟨_, hf, fun i hi hu ↦ ?_⟩
  have h := hv _ hi
  unfold R at h
  rw [Λ.read hu, read_record] at h
  obtain ⟨D, -, f, -, he, hs, hd', hi'⟩ := h
  exact ⟨_, _, he, fun _ h ↦ hs _ h, hd', hi'⟩

/-- A dense subset fixed on the model part determines membership in the generic. -/
theorem agrees {P : ForcingPoset M.carrier} (hg : IsGeneric P G) (hc : HasCCC M.carrier P)
    (H₀ : IsoPair M.carrier θ K N h) (hb : P.P ∈ K) (hl : P.le ∈ K)
    (hb' : apply h P.P = P.P) (hl' : apply h P.le = P.le)
    (hd : D ∈ K) (hs : D ⊆ P.P) (hD : P.IsDense D)
    (hf : ∀ d ∈ D, d ∈ K → apply h d = d)
    (hp : p ∈ P.P) (hk : p ∈ K) : p ∈ G ↔ apply h p ∈ G := by
  let E := ZFSet.sep (fun d ↦ P.Le d p ∨ ¬P.Compat d p) D
  have he : E ∈ K := H₀.model₁.sep hd
    ((PureDelta0.pair_mem 0 1 2).or (PureDelta0.bex 3
      ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3))).not)
    [p, P.le, P.P] (by simp [hk, hl, hb]) (fun _ _ ↦ Iff.rfl)
  have hv : P.IsDense E := by
    intro q hq
    by_cases hu : P.Compat q p
    · obtain ⟨r, hr, hrq, hrp⟩ := hu
      obtain ⟨d, hd', hdr⟩ := hD r hr
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hd', .inl (hdr.trans hrp)⟩, hdr.trans hrq⟩
    obtain ⟨d, hd', hdq⟩ := hD q hq
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hd', .inr fun ⟨x, hx, hxd, hxp⟩ ↦
      hu ⟨_, hx, hxd.trans hdq, hxp⟩⟩, hdq⟩
  obtain ⟨d, hdG, hdK⟩ := generic_meets_dense_inter_submodel P H₀.left.1
    (H₀.model₁.trans he) he (fun _ h ↦ hs (ZFSet.mem_sep.mp h).1) hv
    (ccc_master hc H₀.model₁ hb hl P.one_mem_P) hg hg.one_mem
  obtain ⟨hde, hdk⟩ := ZFSet.mem_inter.mp hdK
  have hfix := hf d (ZFSet.mem_sep.mp hde).1 hdk
  rcases (ZFSet.mem_sep.mp hde).2 with hlp | hn
  · have hh : ZFSet.pair (apply h d) (apply h p) ∈ apply h P.le :=
      (H₀.transfer_list (PureDelta0.pair_mem 0 1 2) [d, p, P.le]
        (by simp [hdk, hk, hl]) hdk).mp hlp
    rw [hfix, hl'] at hh
    exact iff_of_true (hg.upward hdG hp hlp) (hg.upward hdG
      (ForcingPoset.Le.mem_right (poset := P) hh) hh)
  have hh : ¬∃ x ∈ apply h P.P, ZFSet.pair x (apply h d) ∈ apply h P.le ∧
      ZFSet.pair x (apply h p) ∈ apply h P.le :=
    (H₀.transfer_list (PureDelta0.bex 2
      ((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 2 4))).not [d, p, P.P, P.le]
      (by simp [hdk, hk, hb, hl]) hdk).mp hn
  rw [hfix, hb', hl'] at hh
  exact iff_of_false (fun hx ↦ hn (hg.compat hdG hx)) (fun hx ↦ hh (hg.compat hdG hx))

end TopologyByExample.Forcing.CapturePairing
