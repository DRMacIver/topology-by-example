/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitHulls.Parameters
public import TopologyByExample.Forcing.OrbitHulls.Family
public import TopologyByExample.Forcing.OrbitHulls.Local
public import TopologyByExample.Forcing.OrbitList.Schedule
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Simultaneous fixed conditions for the finite changes

A single ground sequence of sets of heights serves three purposes. Each
countable set of conditions in the full iteration is fixed by some singleton
change. At a proper prefix every sufficiently high change from the designated
set fixes a given countable family. Finally, the changes above any given level
from that set fix the conditions in all scheduled entries through that level,
including the tests of common upper bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitHulls

open TransitiveModel

/-- The fixed conditions required of the action determined by the sets of heights. -/
structure Fixed (M : CTM.{u}) (F U c C A : ZFSet.{u}) : Prop where
  /-- Every countable family of conditions is fixed by some singleton change. -/
  all : ∀ E ∈ M.carrier, E ⊆ fsDomain M.carrier (aleph2In M.carrier) →
    IsCountableIn M.carrier E →
      ∃ δ ∈ aleph1In M.carrier, ∀ p ∈ E, apply (apply A {δ}) p = p
  /-- Each countable family in a proper prefix is fixed eventually. -/
  «prefix» : ∀ α ∈ aleph2In M.carrier, ∀ E ∈ M.carrier, E ⊆ fsDomain M.carrier α →
    IsCountableIn M.carrier E → ∃ ξ ∈ aleph1In M.carrier, ∀ δ ∈ apply C α, ξ ∈ δ →
      ∀ p ∈ E, apply (apply A {δ}) p = p
  /-- The changes fix the conditions testing each edge through the given level. -/
  edge : ∀ α ∈ aleph2In M.carrier, ∀ ξ ∈ aleph1In M.carrier, ∀ δ ∈ apply C α, ξ ∈ δ →
    ∀ i ∈ insert ξ ξ, ∀ j ∈ insert ξ ξ,
      ∀ p ∈ apply (apply F α) (ZFSet.pair i j), apply (apply A {δ}) p = p
  /-- They fix the tests of finite sets with common strict upper bounds as well. -/
  upper : ∀ α ∈ aleph2In M.carrier, ∀ ξ ∈ aleph1In M.carrier, ∀ δ ∈ apply C α, ξ ∈ δ →
    ∀ t ∈ finSubsetsIn M.carrier (aleph1In M.carrier), t ⊆ insert ξ ξ →
      ∀ p ∈ apply (apply U α) (ZFSet.pair (apply c t) (apply c t)), apply (apply A {δ}) p = p

variable {M : CTM.{u}} {F U k c R D π N z j : ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

private theorem through {δ ξ : ZFSet.{u}} (hδ : δ ∈ W) (hξ : ξ ∈ δ) : insert ξ ξ ⊆ δ :=
  fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (fun he ↦ he ▸ hξ)
    ((isOrdinal_aleph1In.mem hδ).isTransitive _ hξ ·)

/-- Choose all the sets of heights before specifying the action table or
the enumeration of product conditions. -/
theorem exists_sets_for {b : ZFSet.{u}} (hb' : b ∈ M.carrier) (h : OrbitList.Lists M F U k c)
    (hs : OrbitTree.Start M.carrier R D π N z j) :
    ∃ C ∈ M.carrier, ZFSet.IsFunc κ (powersetIn M.carrier W) C ∧
      ∀ {e Y A}, Orbit.Layout M.carrier R D π N z j e C Y → Orbit.BoundedAt M.carrier Y C b →
        Orbit.Table M.carrier π e C Y A → Fixed M F U c C A := by
  obtain ⟨f, hf, hb⟩ := exists_bounds hs
  obtain ⟨d, hd, hl⟩ := exists_codes (V := M.carrier)
  obtain ⟨H, hH, hK, hE⟩ := exists_family (fsDomain_mem (aleph2In_mem (M := M.carrier)))
    [F, U, c, d, f, b] (by simp [h.mem, h.upper_mem, h.code_mem, hd, hf, hb'])
  simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, forall_const, and_true] at hK
  obtain ⟨C, hc, hcf, hh⟩ := exists_heights hH
  refine ⟨C, hc, hcf, fun {e Y A} l hy a ↦ ?_⟩
  have fix (K) (hk : K ∈ H) (p) (hp : p ∈ fsDomain M.carrier κ) (hpk : p ∈ K) :
      apply (apply A {K ∩ W}) p = p := by
    obtain ⟨⟨θ, hm⟩, -, -, -, -, hf, hbK⟩ := hK K hk
    exact fixed_of_mem l a hm hf hbK hy hb (fun α hα hαK ↦
      (hh α hα _).mpr ⟨hm.height_mem, K, hk, hαK, rfl⟩) hp hpk
  refine ⟨fun E hm hs hc ↦ ?_, fun α hα E hm hs hc ↦ ?_,
    fun α hα ξ _ δ hδ hξ i hi r hr p hp ↦ ?_, fun α hα ξ _ δ hδ hξ t ht hs p hp ↦ ?_⟩
  · obtain ⟨K, hk, he⟩ := hE E hm hs hc
    obtain ⟨θ, hm⟩ := (hK K hk).1
    exact ⟨_, hm.height_mem, fun p hp ↦ fix K hk p (hs hp) (he hp)⟩
  · obtain ⟨ξ, hξ, hcov⟩ := hl α hα E hm hs hc
    refine ⟨ξ, hξ, fun δ hδ hξ p hp ↦ ?_⟩
    obtain ⟨hw, K, hk, hαK, rfl⟩ := (hh α hα δ).mp hδ
    obtain ⟨⟨θ, hm⟩, -, -, -, hd, -⟩ := hK K hk
    obtain ⟨i, hi, rfl⟩ := hcov p hp
    have he := elem hm hd
    have hiK := (ZFSet.mem_inter.mp ((isOrdinal_aleph1In.mem hw).isTransitive _ hξ hi)).1
    exact fix K hk _ (fsDomain_mono (trans aleph2In_mem hα) aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ hα) (hs hp)) (he.lookup (he.lookup hd hαK) hiK)
  · obtain ⟨hw, K, hk, hαK, rfl⟩ := (hh α hα δ).mp hδ
    obtain ⟨⟨θ, hm⟩, hf, -⟩ := hK K hk
    have he := entries hm (apply_mem_codomain h.func hα) ((elem hm hf).lookup hf hαK)
      (through hw hξ hi) (through hw hξ hr) hp
    exact fix K hk p he.1 he.2
  · obtain ⟨hw, K, hk, hαK, rfl⟩ := (hh α hα δ).mp hδ
    obtain ⟨⟨θ, hm⟩, -, hu, hc, -⟩ := hK K hk
    have he := elem hm hc
    have htK := hm.finite_mem hc ((mem_finSubsetsIn aleph1In_mem).mp ht).2.2.finite
      fun _ hx ↦ (ZFSet.mem_inter.mp (through hw hξ (hs hx))).1
    have hi := ZFSet.mem_inter.mpr ⟨he.lookup hc htK, apply_mem_codomain h.code.1 ht⟩
    have hw := entries hm (apply_mem_codomain h.upper hα) (he.lookup hu hαK) hi hi hp
    exact fix K hk p hw.1 hw.2

/-- The ordinary product actions suffice if there are no additional stages. -/
theorem exists_sets (h : OrbitList.Lists M F U k c)
    (hs : OrbitTree.Start M.carrier R D π N z j) :
    ∃ C ∈ M.carrier, ZFSet.IsFunc κ (powersetIn M.carrier W) C ∧
      ∀ {e A}, Orbit.Layout M.carrier R D π N z j e C ∅ → Orbit.Table M.carrier π e C ∅ A →
        Fixed M F U c C A := by
  obtain ⟨C, hc, hf, h⟩ := exists_sets_for (empty_mem M.carrier) h hs
  exact ⟨C, hc, hf, fun l a ↦ h l (Orbit.boundedAt_empty _ _) a⟩

assert_standard_axioms exists_sets

end TopologyByExample.Forcing.OrbitHulls
