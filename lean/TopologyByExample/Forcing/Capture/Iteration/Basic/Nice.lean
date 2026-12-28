/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula
public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
public import TopologyByExample.Forcing.SouslinPair.Coherent
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# Bounding the set of nice tree names

Only countably many conditions are used in a nice name for a tree,
since each node has a countable antichain. At a proper cut of an
iteration of length `ω₂` this bounds the entire supply of names by
`ℵ₁` under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open Iterand (checkN checkN_mem)
open TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {P : ForcingPoset V} {a b c X : ZFSet.{u}}

/-- A nice tree name is an internal name. -/
theorem nice_name (ho : P.one = ∅) (ha : a ∈ laverNiceB V P.P P.le) : Name P a :=
  ⟨((mem_laverNiceB P.P_mem).mp ha).1, isName_of_mem_laverNiceB P ho ha⟩

/-- Canonical names of subsets of the set of nodes are nice. -/
theorem nice_check (ho : P.one = ∅) (hX : X ∈ V) (h : X ⊆ finSeqs ZFSet.omega) :
    check ∅ X ∈ laverNiceB V P.P P.le :=
  Iterand.check_mem_niceN (finSeqs_mem_of_mem omega_mem) P.P_mem (ho ▸ P.one_mem_P) hX h

/-- The set of nice names as a definable term. -/
theorem nice_def : Definable3 V (fun X P l ↦ X = laverNiceB V P l) :=
  ((definable_laverNiceB V).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- The set of nice names is internal as a function of the order. -/
theorem nice_internal : ∀ P ∈ V, ∀ l ∈ V, laverNiceB V P l ∈ V :=
  fun _ hp _ hl ↦ laverNiceB_mem hp hl

/-- The canonical names of nodes are countable. -/
theorem node_names_countable : IsCountableIn V (checkN (finSeqs ZFSet.omega)) :=
  have hN := finSeqs_mem_of_mem (omega_mem (M := V))
  hasInjectionIn_trans (checkN_mem hN) hN omega_mem (Iterand.hasInjectionIn_checkN hN)
    isCountableIn_finSeqs_omega

/-- Nice names for trees are countable over ccc forcings. -/
theorem nice_countable (hc : HasCCC V P) (ha : a ∈ laverNiceB V P.P P.le) :
    IsCountableIn V a := by
  have hC := checkN_mem (finSeqs_mem_of_mem (omega_mem (M := V)))
  obtain ⟨F, hF, hFf, hs⟩ := Iterand.exists_antichains hC ha
  have hr := ran_mem hF
  have hu : IsCountableIn V (ZFSet.sUnion (ran F)) := by
    refine isCountableIn_sUnion_of_isCountableIn hr (hasInjectionIn_trans hr hC omega_mem
      (hasInjectionIn_ran_of_func hC hF hFf) node_names_countable) fun A hA ↦ ?_
    have h := (mem_antichainsIn P).mp
      (ZFSet.pair_mem_prod.mp (hFf.1 (mem_ran.mp hA).choose_spec)).2
    exact hc A h.1 h.2
  have hum := sUnion_mem hr
  exact isCountableIn_of_subset (trans (laverNiceB_mem P.P_mem P.le_mem) ha) (prod_mem hC hum) hs
    (isCountableIn_prod hC hum node_names_countable hu)

/-- At most `ℵ₁` nice names suffice at a proper cut. -/
theorem nice_size (hCH : CHIn V) (hc : HasCCC V P) (hs : HasInjectionIn V P.P (aleph1In V)) :
    HasInjectionIn V (laverNiceB V P.P P.le) (aleph1In V) := by
  have hC := checkN_mem (finSeqs_mem_of_mem (omega_mem (M := V)))
  have h₁ := hasInjectionIn_trans hC omega_mem aleph1In_mem node_names_countable
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have h₂ := size_product 1 hC P.P_mem h₁ hs
  have hA := prod_mem hC P.P_mem
  have hB := laverNiceB_mem P.P_mem P.le_mem
  refine hasInjectionIn_trans hB (ctbl_mem hA) aleph1In_mem (hasInjectionIn_of_subset hB ?_)
    (size_countable_subsets 0 hCH hA h₂)
  intro a ha
  obtain ⟨hm, hs, -⟩ := (mem_laverNiceB P.P_mem).mp ha
  exact (mem_ctbl hA).mpr ⟨hm, hs, nice_countable hc ha⟩

/-- A name always evaluating to a set of nodes can be replaced by a single nice name,
simultaneously in all generic extensions. -/
theorem nice_equivalent {M : CTM.{u}} {P : ForcingPoset M.carrier} (ho : P.one = ∅)
    (ha : Name P a) (h : ∀ G, IsGeneric P G → val G a ⊆ finSeqs ZFSet.omega) :
    ∃ b ∈ laverNiceB M.carrier P.P P.le, ∀ G, IsGeneric P G → val G b = val G a := by
  obtain ⟨b, hb, he⟩ := Iterand.exists_niceN M P ho (finSeqs_mem_of_mem omega_mem) ha.mem ha.isName
  exact ⟨b, hb, fun G hG ↦ he G hG (h G hG)⟩

end TopologyByExample.Forcing.CaptureIteration
