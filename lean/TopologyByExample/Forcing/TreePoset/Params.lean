/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.TreePoset.Poset
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Recovering the parameters from the set of conditions

An elementary submodel which contains the set of conditions contains the set of nodes and the set
of finite sets of nodes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T x y c s A B θ K : ZFSet.{u}}

/-- The submodel is closed under products. -/
theorem model_prod_mem (h : Model V θ K) (hA : A ∈ K) (hB : B ∈ K) : ZFSet.prod A B ∈ K := by
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ z ∈ ρ 0, ∃ x ∈ ρ 1, ∃ y ∈ ρ 2,
      z = ZFSet.pair x y) ∧ ∀ x ∈ ρ 1, ∀ y ∈ ρ 2, ZFSet.pair x y ∈ ρ 0) :=
    (PureDelta0.ball 0 (.bex 2 (.bex 4 (PureDelta0.isPair 1 0 2)))).and
      (.ball 1 (.ball 3 (PureDelta0.pair_mem 1 0 2)))
  refine h.of_unique (prod_mem_heredCardLtIn h.mem h.regular h.omega (h.hered hA) (h.hered hB))
    hR [A, B] (by simp [hA, hB]) ⟨A, hA⟩ fun P _ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ?_, ?_⟩
  · ext z
    rw [ZFSet.mem_prod]
    exact ⟨h₁ z, fun ⟨x, hx, y, hy, he⟩ ↦ he ▸ h₂ x hx y hy⟩
  · rintro rfl
    exact ⟨fun z hz ↦ ZFSet.mem_prod.mp hz, fun x hx y hy ↦ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩

/-- The nodes are the elements of the members of the promises of the conditions. -/
theorem mem_nodes_iff : c ∈ nodes V ↔ ∃ p ∈ conds V, ∃ a F, p = ZFSet.pair a F ∧
    ∃ Z ∈ F, ∃ z ∈ Z, ∃ β s, z = ZFSet.pair β s ∧ c ∈ s := by
  constructor
  · intro hc
    obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp hc
    have hz : ZFSet.pair (dom x) {ZFSet.pair T x} ∈ single V T :=
      (mem_single hT).mpr ⟨x, hx, rfl, rfl⟩
    have hp := insert_promise one_mem_conds (single_mem hT) ⟨_, hz⟩ omega_mem_aleph1In
      fun _ _ _ _ _ _ _ _ _ he ↦ (ZFSet.notMem_empty _ he).elim
    exact ⟨_, hp, _, _, rfl, _, ZFSet.mem_insert _ _, _, hz, _, _, rfl,
      ZFSet.mem_singleton.mpr rfl⟩
  · rintro ⟨p, hp, a, F, rfl, Z, hZ, z, hz, β, s, rfl, hc⟩
    have hZp := (mem_proms.mp ((pair_mem_conds.mp hp).2.1.2.1 hZ)).2.1
    exact (mem_fins.mp (ZFSet.pair_mem_prod.mp (hZp hz)).2).1 hc

/-- A bounded description of the nodes from the set of conditions. -/
theorem pureDelta0_nodes (i j : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ j, ∃ a F,
    p = ZFSet.pair a F ∧ ∃ Z ∈ F, ∃ z ∈ Z, ∃ β s, z = ZFSet.pair β s ∧ ρ i ∈ s) :=
  .bex j (.bex_pair 0 (.bex 0 (.bex 0 (.bex_pair 0 (PureDelta0.mem (i + 7) 0)))))

/-- A submodel which contains a set of conditions containing every node contains the set of
nodes. -/
theorem model_nodes_mem_of_iff {C : ZFSet.{u}} (h : Model V θ K) (hP : C ∈ K)
    (hC : ∀ c, c ∈ nodes V ↔ ∃ p ∈ C, ∃ a F, p = ZFSet.pair a F ∧
      ∃ Z ∈ F, ∃ z ∈ Z, ∃ β s, z = ZFSet.pair β s ∧ c ∈ s) : nodes V ∈ K := by
  let U (x : ZFSet.{u}) := ZFSet.sUnion x
  have hU {x} (hx : x ∈ K) : U x ∈ K := h.sUnion_mem hx
  have hm := h.sep (hU (hU (hU (hU (hU (hU (hU hP))))))) (P := (· ∈ nodes V)) (pureDelta0_nodes 0 1)
    [C] (by simpa using hP) fun c _ ↦ (hC c).symm
  convert hm using 1
  ext c
  rw [ZFSet.mem_sep]
  refine ⟨fun h ↦ ⟨?_, h⟩, fun h ↦ h.2⟩
  obtain ⟨p, hp, a, F, rfl, Z, hF, z, hz, β, s, rfl, hc⟩ := (hC c).mp h
  have hr (a b : ZFSet.{u}) : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by
    rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inr rfl)
  have h2 (a b : ZFSet.{u}) : b ∈ ({a, b} : ZFSet.{u}) := ZFSet.mem_pair.mpr (.inr rfl)
  exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_,
    ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_,
      ZFSet.mem_sUnion.mpr ⟨_, hp, hr _ _⟩, h2 _ _⟩, hF⟩, hz⟩, hr _ _⟩, h2 _ _⟩, hc⟩

/-- A submodel containing the poset contains the set of nodes. -/
theorem model_nodes_mem (h : Model V θ K) (hP : conds V ∈ K) : nodes V ∈ K :=
  model_nodes_mem_of_iff h hP fun _ ↦ mem_nodes_iff

/-- A submodel containing a set contains the set of its finite subsets. -/
theorem model_finSubsets_mem (h : Model V θ K) (hA : A ∈ K) : finSubsetsIn V A ∈ K := by
  have hAV := h.trans hA
  have hAH := h.hered hA
  have hH := heredCardLtIn_isTransitive h.mem h.regular.1
  have hS := finSeqs_mem_heredCardLtIn h.mem h.regular h.omega hAH
  have hw := h.omega_mem hA
  have hSK : finSeqs A ∈ K := by
    refine h.of_unique hS (pureDelta0_isFinSeqs 1 2 0) [ZFSet.omega, A] (by simp [hw, hA]) ⟨A, hA⟩
      fun x _ ↦ ?_
    exact isFinSeqs_iff
  have hsur := hasSurjectionIn_finSeqs_finSubsetsIn hAV
  have hFV : finSubsetsIn V A ∈ V := finSubsetsIn_mem hAV
  have hmem {E} : E ∈ finSubsetsIn V A ↔ ∃ t ∈ finSeqs A, E = ran t := by
    constructor
    · intro hE
      obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hAV).mp hE
      obtain ⟨t, ht, he⟩ := exists_finSeq_ran (A := A) hf.toFinset fun x hx ↦
        hs (hf.mem_toFinset.mp hx)
      exact ⟨t, ht, ZFSet.ext fun x ↦ by rw [he]; exact hf.mem_toFinset.symm⟩
    · rintro ⟨t, ht, rfl⟩
      refine (mem_finSubsetsIn_iff hAV).mpr ⟨fun x hx ↦ ?_, finite_ran_of_mem_finSeqs ht⟩
      obtain ⟨n, -, hf⟩ := mem_finSeqs.mp ht
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
  have hFH : finSubsetsIn V A ∈ heredCardLtIn V θ := by
    refine mem_heredCardLtIn_of_subset h.mem h.regular h.omega hFV (fun E hE ↦ ?_) ?_
    · exact subset_mem_heredCardLtIn_of_mem h.mem h.regular.1 (trans hFV hE) hAH
        ((mem_finSubsetsIn_iff hAV).mp hE).1
    · obtain ⟨hSV, κ, hκ, hi⟩ := (mem_heredCardLtIn h.mem h.regular.1).mp hS
      have hκV := trans h.mem hκ
      exact ⟨κ, hκ, hasInjectionIn_trans hFV hSV hκV
        (hasInjectionIn_of_hasSurjectionIn hFV hSV hsur)
        (hasInjectionIn_trans hSV (tc_mem hSV) hκV
          (hasInjectionIn_of_subset hSV (subset_tc _)) hi)⟩
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∀ E ∈ ρ 0, ∃ t ∈ ρ 1, (∀ x ∈ E, x ∈ ran t) ∧ ∀ x ∈ ran t, x ∈ E) ∧
      ∀ t ∈ ρ 1, ∃ E ∈ ρ 0, (∀ x ∈ E, x ∈ ran t) ∧ ∀ x ∈ ran t, x ∈ E) :=
    (PureDelta0.ball 0 (.bex 2 ((PureDelta0.ball 1 (PureDelta0.mem_ran 0 1)).and
      (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2))))).and
    (PureDelta0.ball 1 (.bex 1 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
      (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
  refine h.of_unique hFH hR [finSeqs A] (by simpa using hSK) ⟨A, hA⟩ fun x _ ↦
    ⟨fun ⟨h₁, h₂⟩ ↦ ?_, ?_⟩
  · ext E
    rw [hmem]
    constructor
    · intro hE
      obtain ⟨t, ht, h₃, h₄⟩ := h₁ E hE
      exact ⟨t, ht, ZFSet.ext fun x ↦ ⟨h₃ x, h₄ x⟩⟩
    · rintro ⟨t, ht, rfl⟩
      obtain ⟨E, hE, h₃, h₄⟩ := h₂ t ht
      exact (show E = ran t from ZFSet.ext fun x ↦ ⟨h₃ x, h₄ x⟩) ▸ hE
  · rintro rfl
    refine ⟨fun E hE ↦ ?_, fun t ht ↦ ⟨ran t, hmem.mpr ⟨t, ht, rfl⟩, fun _ h ↦ h, fun _ h ↦ h⟩⟩
    obtain ⟨t, ht, rfl⟩ := hmem.mp hE
    exact ⟨t, ht, fun _ h ↦ h, fun _ h ↦ h⟩

/-- A submodel containing the poset contains the set of finite sets of nodes. -/
theorem model_fins_mem (h : Model V θ K) (hP : conds V ∈ K) : fins V ∈ K :=
  model_finSubsets_mem h (model_nodes_mem h hP)

end TopologyByExample.Forcing.TreePoset
