/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OmegaOneRandom.Fans
public import TopologyByExample.Forcing.SouslinFree.Countable.Family
import all TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionTight.Sets
import TopologyByExample.Forcing.PartitionTight.Switch

/-!
# Names of fans

A fan in a generic extension has a name, and some condition in the generic filter forces that this
name gives a fan. This holds since the definition of a fan is arithmetical.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel Encodable PartitionForcing

variable {C Ω τ : ZFSet.{u}}

/-- The numbers in a set. -/
@[expose] def nums (τ : ZFSet.{u}) : Set ℕ := {n | zfNat.{u} n ∈ τ}

/-- The entries of nodes from level `3` on, as codes of pairs. -/
private def entryRel : ZFSet.{u} :=
  nodeRel fun w m ↦ ∃ j c : ℕ, 3 ≤ j ∧ w[j]? = some c ∧ encode m = Nat.pair j c

/-- The relation between codes of strings and nodes. -/
private def hitRel : ZFSet.{u} :=
  nodeRel fun t w ↦ ∃ s : Str, encode s = encode t ∧ ∀ j c : ℕ, 3 ≤ j → w[j]? = some c →
    ∃ u : Str, encode u ∈ lst c ∧ u <+: s

/-- The pairs with a given first member. -/
private def levelRel : ZFSet.{u} :=
  nodeRel fun j m ↦ ∃ c : ℕ, encode m = Nat.pair (encode j) c

/-- The members of the list in a pair. -/
private def listRel : ZFSet.{u} :=
  nodeRel fun m s ↦ ∃ j c : ℕ, encode m = Nat.pair j c ∧ encode s ∈ lst c

/-- The definition of a fan as a formula. -/
private def FanF (w Ω C E H L S τ : ZFSet.{u}) : Prop :=
  (∀ b ∈ Ω, ∀ j ∈ w, ∃ m ∈ w, m ∈ τ ∧ ZFSet.pair j m ∈ L ∧
    ∀ s ∈ w, ZFSet.pair m s ∈ S → ZFSet.pair b s ∉ C) ∧
  ∀ v ∈ w, ∀ v' ∈ w, (∀ m ∈ w, ZFSet.pair v m ∈ E → m ∈ τ) →
    (∀ m ∈ w, ZFSet.pair v' m ∈ E → m ∈ τ) →
      ∃ t ∈ w, ZFSet.pair t v ∈ H ∧ ZFSet.pair t v' ∈ H

private theorem fanF_iff :
    FanF ZFSet.omega Ω C entryRel hitRel levelRel listRel τ ↔ IsFan C Ω (nums τ) := by
  have hE (v : Node) : (∀ m : Node, ZFSet.pair (nd.{u} v) (nd m) ∈ entryRel → nd m ∈ τ) ↔
      Fits (nums τ) v := by
    simp only [entryRel, mem_nodeRel]
    constructor
    · intro h j c hj hc
      obtain ⟨m, hm⟩ := exists_encode (Nat.pair j c)
      have := h m ⟨j, c, hj, hc, hm⟩
      rwa [nd, hm] at this
    · rintro h m ⟨j, c, hj, hc, hm⟩
      rw [nd, hm]
      exact h j c hj hc
  simp only [FanF, forall_node, exists_node, hE]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun b hb j ↦ ?_, fun w w' hw hw' ↦ ?_⟩
    · obtain ⟨j, rfl⟩ := exists_encode j
      obtain ⟨m, hm, hl, hs⟩ := h1 b hb j
      obtain ⟨c, hc⟩ := mem_nodeRel.mp hl
      refine ⟨c, by rw [← hc]; exact hm, fun s hs' ↦ ?_⟩
      obtain ⟨s, rfl⟩ := exists_encode s
      exact hs s (mem_nodeRel.mpr ⟨_, _, hc, hs'⟩)
    · obtain ⟨t, h, h'⟩ := h2 w w' hw hw'
      obtain ⟨s, hs, h⟩ := mem_nodeRel.mp h
      obtain ⟨s', hs', h'⟩ := mem_nodeRel.mp h'
      obtain rfl := encode_injective (hs.trans hs'.symm)
      exact ⟨s, h, h'⟩
  · rintro ⟨h1, h2⟩
    refine ⟨fun b hb j ↦ ?_, fun w w' hw hw' ↦ ?_⟩
    · obtain ⟨c, hc, hs⟩ := h1 b hb (encode j)
      obtain ⟨m, hm⟩ := exists_encode (Nat.pair (encode j) c)
      refine ⟨m, by rw [nd, hm]; exact hc, mem_nodeRel.mpr ⟨c, hm⟩, fun s hs' ↦ ?_⟩
      obtain ⟨j', c', he, hs'⟩ := mem_nodeRel.mp hs'
      obtain ⟨-, rfl⟩ := Nat.pair_eq_pair.mp (hm.symm.trans he)
      exact hs _ hs'
    · obtain ⟨s, h, h'⟩ := h2 w w' hw hw'
      obtain ⟨t, ht⟩ := exists_encode (encode s)
      exact ⟨t, mem_nodeRel.mpr ⟨s, ht.symm, h⟩, mem_nodeRel.mpr ⟨s, ht.symm, h'⟩⟩

/-- The numbers of a set of the model form a set of numbers of the model. -/
theorem nums_mem_reals {W : Set ZFSet.{u}} [TransitiveModel W] (h : τ ∈ W) : nums τ ∈ reals W :=
  mem_reals (P := fun x ↦ x ∈ τ) (by zfdef) fun _ ↦ Iff.rfl

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- **Names of fans.** Each fan of a generic extension has a name which some condition in the
generic filter forces to be a fan. -/
theorem exists_forces_isFan (hG : IsGeneric P G) (hC : C ∈ M.carrier) (hΩ : Ω ∈ M.carrier)
    {T : Set ℕ} (hT : T ∈ reals (M.extend P hG).carrier) (hf : IsFan C Ω T) :
    ∃ σ ∈ M.carrier, IsName P.P σ ∧ ∃ p ∈ G, ∀ K, IsGeneric P K → p ∈ K →
      IsFan C Ω (nums (val K σ)) := by
  have hA := arithClosed_reals (V := M.carrier)
  have hE : entryRel.{u} ∈ M.carrier := nodeRel_mem (by arith hA [Primrec₂.natPair])
  have hH : hitRel.{u} ∈ M.carrier := nodeRel_mem (by arith hA [primrec_lst])
  have hL : levelRel.{u} ∈ M.carrier := nodeRel_mem (by arith hA [Primrec₂.natPair])
  have hS : listRel.{u} ∈ M.carrier := nodeRel_mem (by arith hA [Primrec₂.natPair, primrec_lst])
  obtain ⟨σ, hσ, hσn, hv⟩ : natSet.{u} T ∈ (M.extend P hG).carrier := hT
  have h1 := P.one_mem
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => check P.one ZFSet.omega
    | 1 => check P.one Ω
    | 2 => check P.one C
    | 3 => check P.one entryRel
    | 4 => check P.one hitRel
    | 5 => check P.one levelRel
    | 6 => check P.one listRel
    | _ => σ
  have hR : PureFormula fun (_ : Set ZFSet.{u}) ρ ↦
      FanF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
    unfold FanF
    pure_terms
  have hρ {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
      FanF ((val K ∘ ρ) 0) ((val K ∘ ρ) 1) ((val K ∘ ρ) 2) ((val K ∘ ρ) 3) ((val K ∘ ρ) 4)
        ((val K ∘ ρ) 5) ((val K ∘ ρ) 6) ((val K ∘ ρ) 7) ↔ IsFan C Ω (nums (val K σ)) := by
    simp only [Function.comp_apply, ρ, val_check hK.one_mem]
    exact fanF_iff
  have hnum : nums (val G σ) = T := by
    ext n
    change zfNat n ∈ val G σ ↔ _
    rw [hv, zfNat_mem_natSet]
  obtain ⟨p, hpG, h⟩ := RowHitting.exists_forces hG hR (ρ := ρ)
    (by
      rintro (_ | _ | _ | _ | _ | _ | _ | _)
      exacts [check_mem h1 omega_mem, check_mem h1 hΩ, check_mem h1 hC, check_mem h1 hE,
        check_mem h1 hH, check_mem h1 hL, check_mem h1 hS, hσ])
    (by
      rintro (_ | _ | _ | _ | _ | _ | _ | _)
      exacts [isName_check P.one_mem_P _, isName_check P.one_mem_P _, isName_check P.one_mem_P _,
        isName_check P.one_mem_P _, isName_check P.one_mem_P _, isName_check P.one_mem_P _,
        isName_check P.one_mem_P _, hσn])
    ((hρ hG).mpr (hnum.symm ▸ hf))
  exact ⟨σ, hσ, hσn, p, hpG, fun K hK hp ↦ (hρ hK).mp (h K hK hp)⟩

end TopologyByExample.Forcing.PartitionTight
