/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeChoice

/-!
# Definability of avoidance at a Laver node

Each decision is tagged with the level, deciding condition, successor
index and chosen list. On an internal family of functions the absence
of a value from its list can be checked directly on the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {X T S s t x B Z C : ZFSet.{u}}

/-- The subtree at an immediate successor is contained in a deciding
condition whose list misses the indicated graph value. -/
def Decides (M : Set ZFSet.{u}) [TransitiveModel M] (B Z V n u x k : ZFSet.{u}) : Prop :=
  ∃ W ∈ laverP M, laverSubtree V u ⊆ W ∧ ∃ a ∈ B,
    ZFSet.pair n (ZFSet.pair W (ZFSet.pair k a)) ∈ Z ∧
      ∀ i ∈ ZFSet.omega, ZFSet.pair k i ∈ x → i ∉ a

/-- At every sufficiently large immediate successor of `t` retained
in `V`, the graph of `x` misses the decided list there. -/
def Avoid (M : Set ZFSet.{u}) [TransitiveModel M] (B Z V t x : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k → ∀ u ∈ V, u = snoc t k →
    Decides M B Z V (dom t) u x k

/-- Inclusion of a subtree in a condition is a bounded relation. -/
theorem delta0_subtree (i j k : ℕ) :
    Delta0Pred M fun ρ ↦ laverSubtree (ρ i) (ρ j) ⊆ ρ k := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hd : Delta0Pred M (fun ρ ↦ ∀ v ∈ ρ i, v ⊆ ρ j ∨ ρ j ⊆ v → v ∈ ρ k) :=
    Delta0Pred.ball h i (((Delta0Pred.subset h hn 0 (j + 1)).or
      (Delta0Pred.subset h hn (j + 1) 0)).imp (Delta0Pred.mem hn 0 (k + 1)))
  exact hd.of_iff fun _ _ ↦
    ⟨fun hf _ hv ↦ (ZFSet.mem_sep.mp hv).elim (hf _),
     fun hf _ hv hc ↦ hf (ZFSet.mem_sep.mpr ⟨hv, hc⟩)⟩

/-- A decision tagged by its level is bounded-definable. -/
theorem delta0_decision (hZ : Z ∈ M) (n i j k : ℕ) :
    Delta0Pred M fun ρ ↦ ZFSet.pair (ρ n) (ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k))) ∈ Z := by
  have hd : Delta0Pred M (fun ρ ↦ ∃ p ∈ ran (ran Z), p = ZFSet.pair (ρ j) (ρ k) ∧
      ZFSet.pair (ρ n) (ZFSet.pair (ρ i) p) ∈ Z) :=
    Delta0Pred.bex_const trans (ran_mem (ran_mem hZ))
      ((Delta0Pred.isPair trans nonempty (j + 1) (k + 1) 0).and
        (delta0_label hZ (n + 1) (i + 1) 0))
  exact hd.of_iff fun _ _ ↦ ⟨fun ⟨_, _, e, hm⟩ ↦ e ▸ hm,
    fun hm ↦ ⟨_, mem_ran.mpr ⟨_, mem_ran.mpr ⟨_, hm⟩⟩, rfl, hm⟩⟩

/-- The graph of the operation of adjoining the next entry is definable,
including when the prefix is variable. -/
theorem definable_snoc (t k u : ℕ) :
    DefinablePred M fun ρ ↦ ρ u = snoc (ρ t) (ρ k) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hd : DefinablePred M (fun ρ ↦ ∃ d ∈ M, d = dom (ρ t) ∧
      (∀ v ∈ ρ u, v = ZFSet.pair d (ρ k) ∨ v ∈ ρ t) ∧
      ZFSet.pair d (ρ k) ∈ ρ u ∧ ρ t ⊆ ρ u) :=
    DefinablePred.ex ((Delta0Pred.isDom h hn (t + 1) 0).and
      ((Delta0Pred.ball h (u + 1) ((Delta0Pred.isPair h hn 1 (k + 2) 0).or
        (Delta0Pred.mem hn 0 (t + 2)))).and
        ((Delta0Pred.pair_mem h hn 0 (k + 1) (u + 1)).and
          (Delta0Pred.subset h hn (t + 1) (u + 1))))).toDefinable
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun he ↦ ?_⟩
  · rintro ⟨_, _, rfl, hv, hp, hs⟩
    exact ZFSet.ext fun v ↦ ⟨fun hm ↦ mem_snoc.mpr (hv _ hm),
      fun hm ↦ (mem_snoc.mp hm).elim (fun e ↦ e.symm ▸ hp) (fun ht ↦ hs ht)⟩
  rw [he]
  exact ⟨_, dom_mem (hρ t), rfl, fun _ hx ↦ mem_snoc.mp hx, mem_snoc.mpr (.inl rfl),
    subset_snoc _ _⟩

/-- Existence of a decision witnessing a miss at a specified successor. -/
theorem delta0_decides (hB : B ∈ M) (hZ : Z ∈ M) (V n u x k : ℕ) :
    Delta0Pred M fun ρ ↦ Decides M B Z (ρ V) (ρ n) (ρ u) (ρ x) (ρ k) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  exact Delta0Pred.bex_const h laverP_mem
    ((delta0_subtree (V + 1) (u + 1) 0).and (Delta0Pred.bex_const h hB
      ((delta0_decision hZ (n + 2) 1 (k + 2) 0).and (Delta0Pred.ball_const h hw
        ((Delta0Pred.pair_mem h hn (k + 3) 0 (x + 3)).imp (Delta0Pred.mem hn 0 1).not)))))

/-- Definability with the condition, node and branch all varying. -/
theorem definable_avoid (hB : B ∈ M) (hZ : Z ∈ M) (V t x : ℕ) :
    DefinablePred M fun ρ ↦ Avoid M B Z (ρ V) (ρ t) (ρ x) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : DefinablePred M (fun ρ ↦ ∃ d ∈ M, d = dom (ρ t) ∧
      ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k →
      ∀ u ∈ ρ V, u = snoc (ρ t) k → Decides M B Z (ρ V) d u (ρ x) k) :=
    DefinablePred.ex ((Delta0Pred.isDom h hn (t + 1) 0).toDefinable.and
      (DefinablePred.bex_const h hw (DefinablePred.ball_const h hw
        ((Delta0Pred.subset h hn 1 0).toDefinable.imp (DefinablePred.ball h (V + 3)
          ((definable_snoc (t + 4) 1 0).imp
            (delta0_decides hB hZ (V + 4) 3 0 (x + 4) 1).toDefinable))))))
  refine hd.of_iff fun _ hρ ↦ ⟨?_, fun he ↦ ⟨_, dom_mem (hρ t), rfl, he⟩⟩
  rintro ⟨_, _, rfl, he⟩
  exact he

/-- For graphs of functions, avoidance says exactly that the value at
each sufficiently large retained successor lies outside its list. -/
theorem avoid_iff (hx : x ∈ omegaFunsIn M) :
    Avoid M B Z T t x ↔
      ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ T →
        ∃ V ∈ laverP M, laverSubtree T (snoc t k) ⊆ V ∧ ∃ a ∈ B,
          ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z ∧ apply x k ∉ a := by
  have hf := (mem_omegaFunsIn.mp hx).2
  constructor
  · rintro ⟨N, hN, he⟩
    refine ⟨N, hN, fun k hk hnk hu ↦ ?_⟩
    obtain ⟨V, hv, hs, a, ha, hd, hi⟩ := he k hk hnk _ hu rfl
    exact ⟨V, hv, hs, a, ha, hd, hi _ (apply_mem_codomain hf hk)
      (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hk))⟩
  rintro ⟨N, hN, he⟩
  refine ⟨N, hN, fun k hk hnk u hu heq ↦ ?_⟩
  subst u
  obtain ⟨V, hv, hs, a, ha, hd, hi⟩ := he k hk hnk hu
  exact ⟨V, hv, hs, a, ha, hd, fun i _ hp ↦
    apply_eq_of_mem (isFunction_of_isFunc hf) hp ▸ hi⟩

end TopologyByExample.Forcing.AgreementNode
