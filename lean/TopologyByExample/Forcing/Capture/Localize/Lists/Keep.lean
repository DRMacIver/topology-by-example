/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Select

/-!
# Preserving answers before the local list applies

At each node the local slalom is contained in the common one
from some point on. For the finitely many initial coordinates
choose a large set of children with no change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLists

open TransitiveModel CaptureVertices CaptureTraces CaptureFrame
open PartitionForcing CaptureEvents
open Capture.Trace (Alphabet Budget Numbering Large)
open Filter (atTop)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X Y H S A B U J K L E T m n p q r z t x y a b i j k l s u v : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {c w d : ℕ → ℕ}

variable {P : ForcingPoset V.carrier} {F : CaptureFan.System V.carrier} {G : Set ZFSet.{u}}

namespace Names

variable (h : Names F.poset X m H E)
include h

/-- A finite set of columns can all keep their current values on a large set of children. -/
theorem keep (hmv : M ⊆ V.carrier) (ha : Alphabet M Y H) (hx : X ∈ V.carrier)
    (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V.carrier X m) (hs : s ∈ finSeqs ZFSet.omega)
    (N : ℕ) : Large (F.fan s) fun l ↦ ∀ n ∈ Finset.range N, ∀ y,
      ZFSet.pair (zfNat n) y ∈ H → Answer F E (snoc s l) (ZFSet.pair (zfNat n) y) t →
      Answer F E s (ZFSet.pair (zfNat n) y) t := by
  refine CaptureFan.common (F.ultra _ hs) (Finset.range N).finite_toSet ?_
  intro n _
  obtain ⟨x, -, hx', h₁⟩ := h.exists_answer hmv ha hx hm hs ht (zfNat_mem_omega n)
  obtain ⟨A, hA, h₂⟩ := h₁.large
  refine ⟨A, hA, fun l hl y hy hy' ↦ ?_⟩
  obtain rfl := h.unique hx hm ht (zfNat_mem_omega n) hx' hy (h₂ _ hl) hy'
  exact h₁

/-- For each tuple, changes at a node can be confined to the common list. -/
theorem safe (hmv : M ⊆ V.carrier) (ha : Alphabet M Y H) (hx : X ∈ V.carrier)
    (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V.carrier X m) (hs : s ∈ finSeqs ZFSet.omega)
    (hc : Changes F (tuples V.carrier X m) H E s B)
    (hl : ∀ᶠ n in atTop, slice B n ⊆ slice L n) :
    Large (F.fan s) (Safe F H E L t s) := by
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 hl
  obtain ⟨A, hA, h₁⟩ := hc _ ht
  obtain ⟨D, hD, h₂⟩ := h.keep hmv ha hx hm ht hs N
  refine ⟨_, (F.ultra _ hs).inter _ hA _ hD, fun l hl j hj y hy hy' h₃ ↦ ?_⟩
  obtain ⟨h₄, h₅⟩ := ZFSet.mem_inter.mp hl
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
  rcases lt_or_ge n N with hn | hn
  · exact .inr (h₂ _ h₅ _ (Finset.mem_range.mpr hn) _ hy' h₃)
  exact (h₁ _ h₄ _ hj _ hy hy' h₃).imp_left (fun he ↦ hN n hn he)

end Names

end TopologyByExample.Forcing.CaptureLists
