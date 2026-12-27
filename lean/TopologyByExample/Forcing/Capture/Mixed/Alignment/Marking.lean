/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Event
public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Tag
public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Hits
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Alignment

/-!
# Aligned master conditions at a marking step

Lift the isomorphism through an aligned prefix. The second order
has a fixed carrier, so the simultaneous marking construction gives
a master condition moving all model conditions of the second order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignment

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing

variable {Λ : Layout M} {κ : ZFSet.{u}}

open CaptureLift
open NoNewReals (names mem_names)

variable {P : ForcingPoset M.carrier} {R : ForcedPosetData M P} {t₀ : Presented R i}

/-- Paired membership of the model conditions in the second generic. -/
def Matches (P : ForcingPoset M.carrier) (K h : ZFSet.{u}) (G H : Set ZFSet.{u}) :=
  ∀ σ ∈ names P K, val G σ ∈ H → val G (apply h σ) ∈ H

/-- The marking lemma, with its actual generic filter conclusion. -/
theorem marking (hm : Marking R)
    (hg : IsGeneric P G)
    (hg' : IsoPair (M.extend P hg).carrier θ K N g)
    (hp : (R.eval hg).P ∈ K) (he : apply g (R.eval hg).P = (R.eval hg).P)
    (hx : x ∈ (R.eval hg).P) (hk : x ∈ K) :
    ∃ r, (R.eval hg).Le r x ∧
      ∀ H, IsGeneric (R.eval hg) H → r ∈ H → Meets (R.eval hg) K H ∧
        ∀ y ∈ K, y ∈ H → apply g y ∈ H := by
  obtain ⟨Q, A, hs, hq, hr⟩ := hm G hg
  rw [hr] at hp he hx ⊢
  obtain ⟨r, hu⟩ := hs.align hq hg' hp he hx hk
  refine ⟨_, hu.left, fun H hH hu' ↦ ⟨?_, ?_⟩⟩
  · exact (master_iff hg'.left.1 hu.left.mem_left).mp hu.first.basic H hH hu'
  exact fun y hy ↦ (hu.matches hg' hp he hH.toIsFilter hu' hy).mp

namespace Step

variable (s₀ : Step t₀ θ K N h)
include s₀

/-- A master in the interpreted order over any aligned generic. -/
theorem last (hg : IsGeneric P G) (hp : p ∈ G) (ha : p ∈ aligned P K h)
    (hσ : σ ∈ names P K) (hv : val G σ ∈ (R.eval hg).P) :
    ∃ r, (R.eval hg).Le r (val G σ) ∧
      ∀ H, IsGeneric (R.eval hg) H → r ∈ H →
        Meets (R.eval hg) (genericSubmodel P K G) H ∧ Matches P K h G H := by
  have hb := s₀.base
  obtain ⟨hm, hu⟩ := mem_aligned.mp ha
  have hθ : aleph1In (M.extend P hg).carrier ∈ θ :=
    (s₀.quiet _ hg).aleph1.symm ▸ hb.iso.large
  obtain ⟨g, hi, hval⟩ := hb.iso.lift M P hb.pow hb.points hb.order hb.fixed hb.relation
    hm hu hg hp hθ
  obtain ⟨C, hc, hn, he, hh⟩ := s₀.name
  have hx : (R.eval hg).P ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, hc, hn, hh _ hg⟩
  have hfix := hval _ hc hn
  rw [he, hh _ hg] at hfix
  have hs (τ) (ht : τ ∈ names P K) : val G τ ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff _ hg.one_mem).mpr
      ⟨_, (mem_names.mp ht).1, (mem_names.mp ht).2, rfl⟩
  obtain ⟨r, hr, hw⟩ := CaptureAlignment.marking s₀.marking hg hi hx hfix hv (hs _ hσ)
  refine ⟨_, hr, fun H hH hu' ↦ ⟨(hw _ hH hu').1, fun τ ht hv' ↦ ?_⟩⟩
  rw [← hval _ (mem_names.mp ht).1 (mem_names.mp ht).2]
  exact (hw _ hH hu').2 _ (hs _ ht) hv'

end Step

end TopologyByExample.Forcing.CaptureAlignment
