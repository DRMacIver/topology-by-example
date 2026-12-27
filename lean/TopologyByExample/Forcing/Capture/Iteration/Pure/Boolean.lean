/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Composition

/-!
# Finite operations on projected columns

Compatibility of two matching witnesses allows the premises of a binary
implication to be forced simultaneously. The columns need not have the
same parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c T' T'' t' t'' : ZFSet.{u}}

open CaptureEvents CapturePatterns

namespace Iter

variable {G : Set ZFSet.{u}} (I : C.Iter f i) (J : C.Iter f j)

/-- At a fixed cut the pure truth operation is the identity on interpretations. -/
theorem rho_self (hG : IsGeneric I.augmented G) (hT : T ∈ M.carrier)
    (ht : t ∈ T) (hE : Code I.augmented T E) :
    Happens (C.rho f i i T E) G t ↔ Happens E G t := by
  obtain ⟨K, H, hK, hH, rfl⟩ := split_generic hG
  rw [I.happens_rho I (fun _ h ↦ h) hK hH ht, I.witness_self hK,
    I.seen_generic hH hG (trans hT ht) hE]

include I J

/-- Projected columns preserve implications between arbitrary parameters. -/
theorem rho_imp (h : i ⊆ j) (hG : IsGeneric I.augmented G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E)
    (hT' : T' ∈ M.carrier) (ht' : t' ∈ T') (hF : Code J.augmented T' F)
    (hi : ∀ H, IsGeneric J.augmented H → Happens E H t → Happens F H t') :
    Happens (C.rho f i j T E) G t → Happens (C.rho f i j T' F) G t' := by
  obtain ⟨K, H, hK, hH, rfl⟩ := split_generic hG
  rw [I.happens_rho J h hK hH ht, I.happens_rho J h hK hH ht']
  rintro ⟨a, ha, hg, hm, b, hb, hbs, hf⟩
  exact ⟨a, ha, hg, hm, b, hb, hbs, (CaptureEvents.forces_iff hF (trans hT' ht')).mpr
    fun L hL hp ↦ hi _ hL (hf.truth hE.mem (trans hT ht) hL hp)⟩

/-- Projected columns preserve equivalences between arbitrary parameters. -/
theorem rho_iff (h : i ⊆ j) (hG : IsGeneric I.augmented G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E)
    (hT' : T' ∈ M.carrier) (ht' : t' ∈ T') (hF : Code J.augmented T' F)
    (hi : ∀ H, IsGeneric J.augmented H → (Happens E H t ↔ Happens F H t')) :
    Happens (C.rho f i j T E) G t ↔ Happens (C.rho f i j T' F) G t' :=
  ⟨I.rho_imp J h hG hT ht hE hT' ht' hF (fun _ hg ↦ (hi _ hg).mp),
    I.rho_imp J h hG hT' ht' hF hT ht hE (fun _ hg ↦ (hi _ hg).mpr)⟩

/-- Two answers and their joint consequence can be realised on one matching condition. -/
theorem rho_binary (h : i ⊆ j) (hG : IsGeneric I.augmented G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E)
    (hT' : T' ∈ M.carrier) (ht' : t' ∈ T') (hF : Code J.augmented T' F)
    (hT'' : T'' ∈ M.carrier) (ht'' : t'' ∈ T'') (hA : Code J.augmented T'' A)
    (hi : ∀ H, IsGeneric J.augmented H → Happens E H t → Happens F H t' → Happens A H t'') :
    Happens (C.rho f i j T E) G t → Happens (C.rho f i j T' F) G t' →
      Happens (C.rho f i j T'' A) G t'' := by
  rintro ⟨p, hp, he⟩ hf
  obtain ⟨q, hq, hqp, ha⟩ := (I.rho_code J hT' hF.mem).meet hG.toIsFilter hp hf
  have hq' := hG.subset hq
  obtain ⟨u, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp hq'
  obtain ⟨a, ha', b, hb, h₁, h₁', hb', hm₁⟩ :=
    (I.at_rho J hq' ht).mp ((I.rho_code J hT hE.mem).down hqp he)
  obtain ⟨c, hc, z, hz, h₂, h₂', hz', hm₂⟩ := (I.at_rho J hq' ht').mp ha
  have hs := C.sys.function (System.mem_poset.mp hw).1
  obtain ⟨r, hra, hrc, hr, heq⟩ := J.meet_over I h (J.mem_iff.mp ha') (J.mem_iff.mp hc)
    h₁' h₂' (Matches.agree hm₁ hm₂ hs)
  have hv := System.restriction (sdiff_mem C.sys.coords J.mem) hw
  have hl {x} (hx : x ∈ (C.sys.tail J.mem).P) (h : x ⊆ w) :
      (C.sys.tail J.mem).Le (restrict w (C.κ \ j)) x := by
    refine System.le_iff.mpr ⟨hv, hx, fun y hy ↦ ?_⟩
    obtain ⟨k, n, rfl⟩ := (C.sys.function (System.mem_poset.mp hx).1).1 y hy
    exact pair_mem_restrict.mpr ⟨h hy, (System.mem_poset.mp hx).2 (mem_dom.mpr ⟨_, hy⟩)⟩
  refine ⟨_, hq, (I.at_rho J hq' ht'').mpr ⟨r, hra.mem_left, _, hv, ?_, ?_,
    fun _ h ↦ (mem_restrict.mp h).1, ?_⟩⟩
  · refine (CaptureEvents.forces_iff hA (trans hT'' ht'')).mpr fun L hL hrl ↦ hi L hL ?_ ?_
    · exact (h₁.mono (prodPoset_le_iff.mpr ⟨hra, hl hb hb'⟩)).truth hE.mem (trans hT ht) hL hrl
    exact (h₂.mono (prodPoset_le_iff.mpr ⟨hrc, hl hz hz'⟩)).truth hF.mem (trans hT' ht') hL hrl
  · rw [hr]
    exact .refl h₁'.mem_left
  rw [heq]
  exact fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hm₁ h) (fun h ↦ hm₂ h)

/-- Intersection of columns commutes with projection. -/
theorem rho_and (h : i ⊆ j) (hG : IsGeneric I.augmented G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E)
    (hT' : T' ∈ M.carrier) (ht' : t' ∈ T') (hF : Code J.augmented T' F)
    (hT'' : T'' ∈ M.carrier) (ht'' : t'' ∈ T'') (hA : Code J.augmented T'' A)
    (hi : ∀ H, IsGeneric J.augmented H → (Happens A H t'' ↔ Happens E H t ∧ Happens F H t')) :
    Happens (C.rho f i j T'' A) G t'' ↔
      Happens (C.rho f i j T E) G t ∧ Happens (C.rho f i j T' F) G t' := by
  refine ⟨fun ha ↦ ⟨I.rho_imp J h hG hT'' ht'' hA hT ht hE
    (fun _ hg ha ↦ ((hi _ hg).mp ha).1) ha, I.rho_imp J h hG hT'' ht'' hA hT' ht' hF
      (fun _ hg ha ↦ ((hi _ hg).mp ha).2) ha⟩, ?_⟩
  exact fun h' ↦ I.rho_binary J h hG hT ht hE hT' ht' hF hT'' ht'' hA
    (fun _ hg he hf ↦ (hi _ hg).mpr ⟨he, hf⟩) h'.1 h'.2

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
