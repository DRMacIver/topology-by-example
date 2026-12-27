/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains
public import TopologyByExample.Forcing.Capture.Localize.Transport.Local
public import TopologyByExample.Forcing.Capture.Localize.Transport.Rows

/-!
# A common cone for all rows

Disjointness of the sequence and the availability of local Borel
representatives at each index are simultaneous first-order conditions.
Both hold on the given filter. Refine to a single condition below
which both conditions always hold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m n A B C T E F Y I J K L f g α β a p q r s t u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- At the given condition local Borel witnesses can be found for each
row, and the rows have disjoint direct witnesses. -/
def Good (P : ForcingPoset M.carrier) (X m J p : ZFSet.{u}) : Prop :=
  (∀ α ∈ aleph1In M.carrier, ∃ q ∈ P.P, P.Le q p ∧
    BorelOn P X m (row P (tuples M.carrier X m) J α) q) ∧
  ∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ t ∈ tuples M.carrier X m,
    At J p (ZFSet.pair α t) → At J p (ZFSet.pair β t) → α = β

/-- Goodness is definable. -/
theorem def_good (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier)
    (hm : m ∈ M.carrier) (hj : J ∈ M.carrier) : Definable1 M.carrier (Good P X m J) := by
  have hp := P.P_mem
  have h1 := aleph1In_mem (M := M.carrier)
  have ht := tuples_mem _ hx _ hm
  unfold Good
  zfdef [def_borelOn hc hx hm, def_row P ht hj, row_mem P ht hj, definable_le P, def_at]

/-- Obtain a cone of good conditions from the disjoint sequence in the extension. -/
theorem Separated.cone (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (hH : IsGeneric P H) (h : Separated (M.extend _ hH).carrier X m f)
    (hj : Code P (ZFSet.prod (aleph1In M.carrier) (tuples M.carrier X m)) J)
    (he : ∀ α ∈ aleph1In M.carrier,
      eval (tuples M.carrier X m) (row P (tuples M.carrier X m) J α) H = apply f α) :
    ∃ p ∈ H, ∀ q ∈ P.P, P.Le q p → Good P X m J q := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hv
  have h1 := ccc_aleph1In_eq M P hc hH
  refine CapturePatterns.eventually_below hH (def_good hc hx hv hj.mem) fun p hp ↦
    ⟨fun α hα ↦ ?_, fun α hα β hβ t htup h₁ h₂ ↦ ?_⟩
  · refine borel_on hc hx hm (row_code ht hj (trans aleph1In_mem hα)) hH ?_ hp
    rw [he _ hα]
    exact h.test _ (h1.symm ▸ hα)
  refine h.disjoint α (h1.symm ▸ hα) β (h1.symm ▸ hβ) t ?_ ?_
  · rw [← he _ hα]
    exact ZFSet.mem_sep.mpr ⟨htup, _, hp, (at_row hj).mpr h₁⟩
  rw [← he _ hβ]
  exact ZFSet.mem_sep.mpr ⟨htup, _, hp, (at_row hj).mpr h₂⟩

/-- The masked rows form an internal sequence. -/
theorem masked_rows {P : ForcingPoset V} (hi : I ∈ V) (ht : T ∈ V)
    (hj : Code P (ZFSet.prod I T) J) (hp : p ∈ P.P) :
    ∃ g ∈ V, ∀ α ∈ I, apply g α = mask (cone P p) T (row P T J α) := by
  have hd := region_cone hp
  have hdm := hd.mem
  have he : Definable2 V fun α E ↦ E = mask (cone P p) T (row P T J α) := by
    zfdef [def_mask ht, def_row P ht hj.mem, row_mem P ht hj.mem]
  have hm := prod_mem P.P_mem ht
  obtain ⟨g, hg, -, he⟩ := exists_selector_of_definable hi (powersetIn_mem hm) he
    fun α hα ↦ by
      have hc := mask_code ht hd (row_code ht hj (trans hi hα))
      exact ⟨_, (mem_powersetIn hm).mpr ⟨hc.mem, hc.sub⟩, rfl⟩
  exact ⟨_, hg, he⟩

end TopologyByExample.Forcing.CaptureTransport
