/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.FormulaMeta.Expresses

/-!
# Formulas for finite binary words and closed codes

Cantor reals and finite binary words are graphs of functions into two.
The binary words form a fixed set in every transitive model. This gives
formulas for membership in a tree body and for the nowhere density test
used by the two category characteristics.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.Expresses

universe u

open TransitiveModel

/-- An internal set is a Cantor real exactly when it is a function from ω to two. -/
theorem cantorReal (i : ℕ) :
    Expresses.{u} (fun _ ρ => ZFSet.IsFunc ZFSet.omega (zfNat 2) (ρ i)) := by
  have h : Expresses.{u} (fun N ρ => ∃ w ∈ N, w = ZFSet.omega ∧ ∃ b ∈ N,
      b = zfNat 2 ∧ ZFSet.IsFunc w b (ρ i)) :=
    ((of_delta (PureDelta0.isOmega 0)).and
      (of_delta ((PureDelta0.isNat 2 0).and (.isFunc 1 0 (i + 2)))).exists_set).exists_set
  refine h.of_iff fun _ _ _ _ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, _, _, rfl, hx⟩
    exact hx
  · exact fun hx => ⟨_, omega_mem, rfl, _, trans omega_mem (zfNat_mem_omega 2), rfl, hx⟩

/-- A binary word has finite ordinal domain and takes values in two. -/
theorem binaryWord (i : ℕ) : Expresses.{u} (fun _ ρ => ρ i ∈ rndBinSeqs) := by
  have h : Expresses.{u} (fun N ρ => ∃ b ∈ N, b = zfNat 2 ∧
      ∃ n ∈ ZFSet.omega, ZFSet.IsFunc n b (ρ i)) :=
    ((of_delta (PureDelta0.isNat 2 0)).and
      (of_delta (PureDelta0.isFunc 0 1 (i + 2))).exists_nat).exists_set
  refine h.of_iff fun _ _ _ _ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, hx⟩
    exact mem_finSeqs.mpr hx
  · exact fun hx => ⟨_, trans omega_mem (zfNat_mem_omega 2), rfl, mem_finSeqs.mp hx⟩

variable {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- Existential quantification over the fixed set of binary words. -/
theorem exists_binary (h : Expresses P) :
    Expresses (fun N ρ => ∃ s ∈ rndBinSeqs, P N (envCons s ρ)) := by
  refine ((binaryWord 0).and h).exists_set.of_iff fun _ _ _ _ _ => exists_congr fun _ => ?_
  exact ⟨And.right, fun hs => ⟨trans rndBinSeqs_mem hs.1, hs⟩⟩

/-- Universal quantification over the fixed set of binary words. -/
theorem forall_binary (h : Expresses P) :
    Expresses (fun N ρ => ∀ s ∈ rndBinSeqs, P N (envCons s ρ)) := by
  refine ((binaryWord 0).imp h).forall_set.of_iff fun _ _ _ _ _ => forall_congr' fun _ => ?_
  exact ⟨fun hf hs => hf (trans rndBinSeqs_mem hs) hs, fun hf _ => hf⟩

/-- Membership in the closed set coded by a set of binary words. -/
theorem inTreeBody (x T : ℕ) :
    Expresses.{u} (fun _ ρ => InTreeBody (ρ x) (ρ T)) :=
  (of_delta ((PureDelta0.subset 0 (x + 1)).imp (.mem 0 (T + 1)))).forall_binary

/-- The test for a nowhere dense tree used in the universe properties. -/
theorem nowhereDenseTree (T : ℕ) :
    Expresses.{u} (fun _ ρ => IsNowhereDenseTree (ρ T)) :=
  (forall_mem T (binaryWord 0)).and
    (of_delta ((PureDelta0.subset 1 0).and
      (PureDelta0.mem 0 (T + 2)).not)).exists_binary.forall_binary

end TopologyByExample.Forcing.Reflection.Expresses
