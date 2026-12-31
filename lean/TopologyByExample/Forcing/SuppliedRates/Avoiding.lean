/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SuppliedRates.Base
import TopologyByExample.Forcing.Arithmetic.Submodel
import TopologyByExample.Forcing.MeasuredQSet.Free

/-!
# Avoidance of narrow slaloms from good submodels

Restrict a slalom in the extension to the possible values of the ground functions.
A good submodel containing the slalom supplies a countable stage whose slalom
eventually contains this restriction. All functions from that stage on therefore
avoid the original slalom. This argument only needs the value tests, so it also
applies to iterations without localization.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel PartitionTight RandomGuess MeasuredQSet MeasuredModel CreatureQSet Filter
open PartitionForcing (Slim)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-- A free point's slalom eventually contains the bounded part of a narrow slalom in the
submodel. -/
private theorem eventually_captured {θ N S : ZFSet.{u}} {d : ℕ → ℕ} {y : ℕ → Bool}
    {Q : ℕ → Set ℕ} (hm : ArithModel W θ N) (hf : Free (reals N) y Q)
    (hS : Slim W ZFSet.omega d S) (hSN : S ∈ N) (hd : Narrow d) :
    ∀ᶠ q in atTop, ∀ v < Num.P q, ZFSet.pair (zfNat q) (zfNat v) ∈ S → v ∈ Q q := by
  let H (q : ℕ) := {v | v < Num.P q ∧ ZFSet.pair (zfNat q) (zfNat v) ∈ S}
  have ha := hm.arithClosed
  have hH : Ar (reals N) fun p : ℕ × ℕ × Str × ℕ ↦ p.2.2.2 ∈ H p.2.1 := by
    have hP := Primrec.nat_iff.mpr Num.primrec_P
    simp only [H, Set.mem_ofPred_eq]
    refine Ar.and ha ?_ ?_
    · arith ha [hP]
    exact (ar_pair_mem hm hSN).comp ha
      (f := fun p : ℕ × ℕ × Str × ℕ ↦ (p.2.1, p.2.2.2)) (by arith ha)
  have hw (q : ℕ) : (H q).encard ≤ d q := by
    refine le_trans ?_ (hS.bound q)
    exact Set.encard_le_encard_of_injOn (f := zfNat) (fun _ hv ↦ hv.2) zfNat_injective.injOn
  obtain ⟨i, hi⟩ := (hf.eventually_subset ha (H := fun _ q _ ↦ H q) hH
    (fun _ _ _ _ hv ↦ hv.1) (fun _ _ _ _ _ ↦ Set.Subset.rfl)
    (fun _ _ ↦ ⟨0, fun _ ↦ Set.Subset.rfl⟩) hd (.of_forall fun q _ _ ↦ hw q)).exists
  exact eventually_atTop.mpr ⟨i, fun q hq _ hv hs ↦ hi q hq 0 ⟨hv, hs⟩⟩

/-- When both models agree on the first uncountable ordinal, good submodels for the base
systems suffice to preserve avoidance at every narrow width. -/
theorem avoiding_of_suppliedR (h : IsBase V ι r U) (h1 : aleph1In W = aleph1In V)
    (hs : SuppliedR W (baseSystems V U) rates) (d : ℕ → ℕ) (hd : Narrow d) :
    Avoiding W d (functions V U) := by
  intro S hS
  obtain ⟨θ, hθ, hθr, hθ1, N, hN, hxN, _, ⟨δ, hδ, rfl⟩, -, -, hg⟩ :=
    hs (ZFSet.pair S primSet) (pair_mem hS.mem primSet_mem)
  obtain ⟨hSN, hpN⟩ := elemSubmodel_pair_proj_mem hθ hθr hN.2.2 hxN
  have hm : ArithModel W θ N := ⟨⟨hθ, hθr, hθ1, hN⟩, hpN⟩
  have he : baseSystem V U δ = valueTests W (ptY (U δ)) (slalom (U δ)) δ := by
    unfold baseSystem valueTests
    rw [h1]
  rw [he] at hg
  have hc := eventually_captured hm (free_of_goodR hm hg) hS hSN hd
  rw [h1]
  refine ⟨δ, hδ, fun l hl hδl ↦ ?_⟩
  obtain ⟨_, -, hG, -⟩ := h.stage l hl
  filter_upwards [hc, h.misses_slalom hδ hl (fun hlδ ↦ ZFSet.mem_irrefl _ (hδl hlδ))]
    with q hq hmiss a ha haS
  obtain ⟨-, v, hv, rfl⟩ := mem_functions.mp ha
  obtain ⟨w, hw, hvw⟩ := hG.value q
  exact hmiss v hv (hq v (((hvw v).mp hv).le.trans_lt hw) haS)

end TopologyByExample.Forcing.SuppliedRates
