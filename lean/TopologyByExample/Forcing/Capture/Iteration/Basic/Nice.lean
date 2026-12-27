/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula
public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Examples.LaverModel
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

open TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {P : ForcingPoset V} {a b c X : ZFSet.{u}}

/-- A nice tree name is an internal name. -/
theorem nice_name (ho : P.one = ∅) (ha : a ∈ laverNiceB V P.P P.le) : Name P a :=
  ⟨((mem_laverNiceB P.P_mem).mp ha).1, isName_of_mem_laverNiceB P ho ha⟩

/-- Canonical names of subsets of the set of nodes are nice. -/
theorem nice_check (ho : P.one = ∅) (hX : X ∈ V) (h : X ⊆ finSeqs ZFSet.omega) :
    check ∅ X ∈ laverNiceB V P.P P.le := by
  refine (mem_laverNiceB P.P_mem).mpr ⟨check_mem (empty_mem _) hX, ?_, ?_⟩
  · intro z hz
    obtain ⟨s, hs, rfl⟩ := mem_check.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_finSeqsCkImg.mpr ⟨s, h hs, rfl⟩, ho ▸ P.one_mem_P⟩
  intro c _ p _ q _ hp hq hn
  obtain ⟨_, -, he⟩ := mem_check.mp hp
  obtain ⟨_, -, he'⟩ := mem_check.mp hq
  exact (hn ((ZFSet.pair_inj.mp he).2.trans (ZFSet.pair_inj.mp he').2.symm)).elim

/-- The set of nice names as a definable term. -/
theorem nice_def : Definable3 V (fun X P l ↦ X = laverNiceB V P l) :=
  ((definable_laverNiceB V).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- The set of nice names is internal as a function of the order. -/
theorem nice_internal : ∀ P ∈ V, ∀ l ∈ V, laverNiceB V P l ∈ V :=
  fun _ hp _ hl ↦ laverNiceB_mem hp hl

/-- The canonical names of nodes are countable. -/
theorem node_names_countable : IsCountableIn V (finSeqsCkImg V) := by
  have hN := finSeqs_mem_of_mem (omega_mem (M := V))
  have hck : Definable2 V (fun c s ↦ c = check ∅ s) :=
    ((definable2_check (M := V) (empty_mem V)).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  exact SouslinPair.countable_of_relation (finSeqsCkImg_mem V) hN
    isCountableIn_finSeqs_omega hck (fun _ h ↦ mem_finSeqsCkImg.mp h)
    (fun _ _ _ _ _ _ h h' ↦ h.trans h'.symm)

/-- Nice names for trees are countable over ccc forcings. -/
theorem nice_countable (hc : HasCCC V P) (ha : a ∈ laverNiceB V P.P P.le) :
    IsCountableIn V a := by
  obtain ⟨ham, has, hanti⟩ := (mem_laverNiceB P.P_mem).mp ha
  have hC := finSeqsCkImg_mem V
  have hP := P.P_mem
  let R (c A : ZFSet.{u}) := ∀ p ∈ P.P, p ∈ A ↔ ZFSet.pair c p ∈ a
  have hR : Definable2 V R := by unfold R; zfdef
  have he : ∀ c ∈ finSeqsCkImg V, ∃ A ∈ antichainsIn V P, R c A := by
    intro c h
    have hcm := trans hC h
    let A := ZFSet.sep (fun p ↦ ZFSet.pair c p ∈ a) P.P
    have hm : A ∈ V := sep_mem_of_definable (by zfdef) hP
    refine ⟨A, (mem_antichainsIn P).mpr ⟨hm, ZFSet.sep_subset, ?_⟩, fun p hp ↦
      ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hp, h⟩⟩⟩
    exact fun p hp q hq ↦ hanti c h p (ZFSet.sep_subset hp) q (ZFSet.sep_subset hq)
      (ZFSet.mem_sep.mp hp).2 (ZFSet.mem_sep.mp hq).2
  obtain ⟨f, hfm, hf, hf'⟩ := exists_selector_of_definable hC (antichainsIn_mem P) hR he
  have hr := ran_mem hfm
  have hrc := hasInjectionIn_trans hr hC omega_mem (hasInjectionIn_ran_of_func hC hfm hf)
    node_names_countable
  have hu : IsCountableIn V (ZFSet.sUnion (ran f)) := by
    refine isCountableIn_sUnion_of_isCountableIn hr hrc fun A hA ↦ ?_
    have h := (mem_antichainsIn P).mp
      (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hA).choose_spec)).2
    exact hc A h.1 h.2
  have hum := sUnion_mem hr
  refine isCountableIn_of_subset ham (prod_mem hC hum) ?_
    (isCountableIn_prod hC hum node_names_countable hu)
  intro z hz
  obtain ⟨c, h, p, hp, rfl⟩ := ZFSet.mem_prod.mp (has hz)
  have hfc := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ h)
  exact ZFSet.pair_mem_prod.mpr ⟨h, ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨_, hfc⟩, (hf' c h p hp).mpr hz⟩⟩

/-- At most `ℵ₁` nice names suffice at a proper cut. -/
theorem nice_size (hCH : CHIn V) (hc : HasCCC V P) (hs : HasInjectionIn V P.P (aleph1In V)) :
    HasInjectionIn V (laverNiceB V P.P P.le) (aleph1In V) := by
  have hC := finSeqsCkImg_mem V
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
  obtain ⟨b, hb, he⟩ := exists_laverNiceB_equiv M P ho ha.mem ha.isName
  refine ⟨b, hb, fun G hG ↦ ?_⟩
  rw [he G hG]
  exact ZFSet.ext fun x ↦ ZFSet.mem_inter.trans ⟨And.left, fun hx ↦ ⟨hx, h G hG hx⟩⟩

end TopologyByExample.Forcing.CaptureIteration
