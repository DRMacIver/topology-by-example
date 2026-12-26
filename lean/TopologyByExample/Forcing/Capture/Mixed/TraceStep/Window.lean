/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Transfer
public import TopologyByExample.Forcing.NoNewReals.Tower
import all TopologyByExample.Forcing.NoNewReals.NameChain

/-!
# Segments of lifted towers

Lift a segment of the tower by the horizontal generic. The name for
the lifted segment belongs to any sufficiently equipped model
containing the original segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {D₀ : Layout M}

/-- The lift of a collection of models. -/
def family (P : ForcingPoset V) (G : Set ZFSet.{u}) (T : ZFSet.{u}) :=
  ZFSet.range fun N : T ↦ genericSubmodel P N.val G

/-- Each member is the lift of an original member. -/
theorem lifts_family (P : ForcingPoset V) (G : Set ZFSet.{u}) (T : ZFSet.{u}) :
    Lifts P G T (family P G T) := by
  intro x
  rw [family, ZFSet.mem_range]
  exact ⟨fun ⟨j, h⟩ ↦ ⟨_, j.property, h.symm⟩, fun ⟨_, hj, h⟩ ↦ ⟨⟨_, hj⟩, h.symm⟩⟩

/-- Lift each model on a half-open interval of indices. -/
abbrev window (P : ForcingPoset V) (G : Set ZFSet.{u}) (n a i : ZFSet.{u}) :=
  family P G (seg n a i)

/-- Lowering the first endpoint and raising the second enlarges the interval. -/
theorem window_mono (P : ForcingPoset V) (G : Set ZFSet.{u}) (n : ZFSet.{u})
    (h : a ⊆ b) (h' : i ⊆ j) : window P G n b i ⊆ window P G n a j := by
  intro x hx
  obtain ⟨N, hn, rfl⟩ := (lifts_family P G _ x).mp hx
  obtain ⟨k, hk, hs, he⟩ := mem_seg.mp hn
  exact (lifts_family P G _ _).mpr ⟨_, mem_seg.mpr ⟨_, h' hk, fun _ hv ↦ hs (h hv), he⟩, rfl⟩

/-- Lifts in the same universe preserve inclusion. -/
theorem view_mono (P : ForcingPoset V) (hg : P.one ∈ G) (hs : K ⊆ N) :
    genericSubmodel P K G ⊆ genericSubmodel P N G := by
  intro x hx
  obtain ⟨τ, ht, hn, rfl⟩ := (mem_genericSubmodel_iff P hg).mp hx
  exact (mem_genericSubmodel_iff P hg).mpr ⟨_, hs ht, hn, rfl⟩

/-- Lifts preserve membership inside an elementary model. -/
theorem view_mem (P : ForcingPoset V) (hg : P.one ∈ G) (hn : Model V θ N)
    (hp : P.P ∈ N) (ho : P.one ∈ N) (hk : K ∈ N) :
    genericSubmodel P K G ∈ genericSubmodel P N G := by
  have hs : ({K} : ZFSet.{u}) ∈ N :=
    hn.finite_mem hp (Set.finite_singleton K |>.subset fun _ h ↦ ZFSet.mem_singleton.mp h)
      fun _ h ↦ by rw [ZFSet.mem_singleton.mp h]; exact hk
  exact (mem_genericSubmodel_iff P hg).mpr ⟨_,
    NoNewReals.genericSubmodelName_mem_model P hn hp ho hs
      (isCountableIn_singleton (hn.trans hk)) (ZFSet.mem_singleton.mpr rfl),
    isName_genericSubmodelName P K, rfl⟩

/-- Transfer the whole countable collection as a member of the lifted model. -/
theorem family_mem {P : ForcingPoset M.carrier} (hg : IsGeneric P G)
    (hn : Model M.carrier θ N) (hp : P.P ∈ N) (ho : P.one ∈ N)
    (ht : T ∈ N) (hc : IsCountableIn M.carrier T) :
    family P G T ∈ genericSubmodel P N G := by
  obtain ⟨Y, hy, hs⟩ := NoNewReals.exists_canonSet P hn hp ho ht hc
  refine (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, hy, NoNewReals.isName_canonSet hs, ?_⟩
  ext x
  rw [NoNewReals.val_canonSet hg hs, lifts_family P G _ x]

/-- The ground segment belongs to the model at its endpoint. -/
theorem seg_mem (hn : Model V θ N) (ha : a ∈ N) (hi : restrict n i ∈ N) :
    seg n a i ∈ N := by
  have hU := hn.sUnion_mem (hn.sUnion_mem hi)
  have h := hn.sep hU ((PureDelta0.bex_pair_mem 2 ((PureDelta0.eq 0 2).and
    (PureDelta0.subset 3 1)))) [a, restrict n i] (by simp [ha, hi]) fun _ _ ↦ Iff.rfl
  convert h using 1
  ext L
  rw [mem_seg, ZFSet.mem_sep]
  constructor
  · rintro ⟨η, hη, hs, he⟩
    have hp : ZFSet.pair η L ∈ restrict n i := mem_restrict.mpr ⟨he, η, hη, _, rfl⟩
    exact ⟨ZFSet.mem_sUnion.mpr ⟨{η, L}, ZFSet.mem_sUnion.mpr ⟨_, hp, ZFSet.mem_pair.mpr
      (.inr rfl)⟩, ZFSet.mem_pair.mpr (.inr rfl)⟩, η, L, hp, rfl, hs⟩
  rintro ⟨-, η, L', hp, he, hs⟩
  obtain rfl : L' = L := he
  obtain ⟨hη, x, hx, y, he⟩ := mem_restrict.mp hp
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
  exact ⟨_, hx, hs, hη⟩

end TopologyByExample.Forcing.CaptureNoNew
