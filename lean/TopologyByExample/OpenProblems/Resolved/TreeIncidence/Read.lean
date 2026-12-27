/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CoherentTree.Truth
public import TopologyByExample.Forcing.SouslinExtension.Sequences
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Decisions
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Lift

/-!
# Reading the lifted relation in every generic through the root

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


open CoherentTree

variable (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)

local notation "κ" => aleph1In N.carrier
local notation "P" => b3SouslinTreePoset S hS hT
local notation "w" => ZFSet.omega

/-- Ground data for a column name. Along any branch through the root a
comparable pair reads the entire column at the second site, even when the
first site does not belong to the branch. -/
structure System (σ r f R : Z) : Prop where
  /-- The name is in the ground model. -/
  name_mem : σ ∈ N.carrier
  /-- A name for the tree forcing. -/
  name : IsName S σ
  /-- The truth node. -/
  root : r ∈ S
  /-- Admissibility is forced on the cone. -/
  adm : ∀ G (hg : IsGeneric P G), r ∈ G → Admissible (N.extend _ hg).carrier w κ (val G σ)
  /-- The reading function is in the ground model. -/
  levels_mem : f ∈ N.carrier
  /-- A reading level for each index. -/
  levels : ZFSet.IsFunc κ κ f
  /-- Every level is strictly above its index. -/
  above : ∀ b δ, ZFSet.pair b δ ∈ f → b ∈ δ
  /-- The relation is in the ground model. -/
  rel_mem : R ∈ N.carrier
  /-- Reading rule on a generic containing the column node. -/
  hits : ∀ G, IsGeneric P G → ∀ s a t b,
    ZFSet.pair s a ∈ Sites S κ f r → ZFSet.pair t b ∈ Sites S κ f r → t ∈ G →
    ∀ A, ZFSet.pair b A ∈ val G σ →
    (ZFSet.pair (ZFSet.pair s a) (ZFSet.pair t b) ∈ R ↔ (s ⊆ t ∨ t ⊆ s) ∧ a ∈ A)

private theorem decide_admissible {G : Set Z} (hg : IsGeneric P G)
    {σ : Z} (hσ : σ ∈ N.carrier) (hn : IsName S σ)
    (ha : Admissible (N.extend _ hg).carrier w κ (val G σ)) :
    ∃ r ∈ G, ∀ H (hh : IsGeneric P H), r ∈ H →
      Admissible (N.extend _ hh).carrier w κ (val H σ) := by
  let ρ : ℕ → Z
    | 0 => σ
    | 1 => check (P).one κ
    | _ => check (P).one w
  obtain ⟨r, hr, hd⟩ := (admissible_def 2 1 0).exists_forcing N P hg (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [hσ, check_mem (P).one_mem aleph1In_mem, check_mem (P).one_mem omega_mem])
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [hn, isName_check (P).one_mem_P _, isName_check (P).one_mem_P _])
    (by simpa only [ρ, Function.comp_apply, val_check hg.one_mem] using ha)
  refine ⟨r, hr, fun H hh h ↦ ?_⟩
  simpa only [ρ, Function.comp_apply, val_check hh.one_mem] using hd H hh h

/-- Obtain the ground data for an admissible column name. No new countable
sets are needed to decide the values at individual columns. -/
theorem exists_system {G : Set Z} (hg : IsGeneric P G)
    {σ : Z} (hσ : σ ∈ N.carrier) (hn : IsName S σ)
    (ha : Admissible (N.extend _ hg).carrier w κ (val G σ)) :
    ∃ r ∈ G, ∃ f R, System N hS hT σ r f R := by
  let C := powersetIn N.carrier κ
  have hc : C ∈ N.carrier := powersetIn_mem aleph1In_mem
  obtain ⟨r, hr, hadm⟩ := decide_admissible N hS hT hg hσ hn ha
  obtain ⟨f, hf, hff, hd⟩ := exists_reading_levels N hS hT hσ hn hc
  let X := Sites S κ f r
  have hx : X ∈ N.carrier := sites_mem hS aleph1In_mem hf (trans hS (hg.subset hr))
  obtain ⟨E, he, hmono, hread⟩ := decisions_all_generics N P hσ hn (prod_mem aleph1In_mem hc)
  refine ⟨r, hr, f, Lift S C E X, hσ, hn, hg.subset hr, hadm, hf, hff, fun b δ h ↦
    (hd b δ h).1, lift_mem hS hc he hx, ?_⟩
  intro H hh s a t b hsa htb ht A hA
  obtain ⟨hts, hb, hrt, δ, -, hbδ, hδt, -⟩ := site.mp htb
  have hh' := isBranch_of_isGeneric hS hT hh
  have ht' := hadm _ hh (hh'.down _ ht _ (hg.subset hr) hrt)
  obtain ⟨A', ha', hba', hsub, hct⟩ := ht'.2.1 b hb
  obtain rfl := ht'.1.2 b A A' hA hba'
  have hac : A ∈ C := (mem_powersetIn aleph1In_mem).mpr
    ⟨(souslinTree_countable_mem N hS hT hh aleph1In_mem ha' hct hsub).1, hsub⟩
  have hmem := ZFSet.pair_mem_prod.mpr ⟨hb, hac⟩
  rw [lift_iff]
  constructor
  · rintro ⟨-, -, s', a', hs', t', b', ht'', hcomp, p, hp, htp, B, hB, he', haB⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hs'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ht''
    obtain ⟨J, hj, hpj, -⟩ := exists_generic_bit N hS hT hp True
    have hj' := isBranch_of_isGeneric hS hT hj
    have htj := hj'.down _ hpj _ hts htp
    have hbj := (hread _ hj _ (ZFSet.pair_mem_prod.mpr ⟨hb, hB⟩)).mpr ⟨p, hpj, he'⟩
    have haj := (hd b δ hbδ).2 _ _ hh hj ht'.1 _ ht htj hδt _ hac hA
    have eq := (hadm J hj (hj'.down _ htj _ (hg.subset hr) hrt)).1.2 _ _ _ hbj haj
    exact ⟨hcomp, eq ▸ haB⟩
  rintro ⟨hcomp, haA⟩
  obtain ⟨p, hp, hpe⟩ := (hread _ hh _ hmem).mp hA
  obtain ⟨q, hq, hqt, hqp⟩ := hh.directed ht hp
  exact ⟨hsa, htb, _, _, rfl, _, _, rfl, hcomp, q, hh.subset hq,
    ((souslinTreePoset_le_iff N hS hT).mp hqt).2.2, A, hac, hmono p q _ hqp hpe, haA⟩

end TopologyByExample.Forcing.Incidence
