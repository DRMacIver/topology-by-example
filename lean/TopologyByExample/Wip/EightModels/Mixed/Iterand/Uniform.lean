/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Definable
public import TopologyByExample.Wip.EightModels.Mixed.Poset

/-!
# A uniform definition of the poset of targets

One first-order formula defines the order of the poset which adds an uncountable antichain to every
target, in every transitive model and for every poset `Q`. The parameters of the formula are the
set of conditions, the order and the top element of `Q`.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset

/-- The parameters of the poset `Q`, followed by the terms of `ρ`. -/
@[expose] def joinQ {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (ρ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => Q.P
  | 1 => Q.le
  | 2 => Q.one
  | i + 3 => ρ i

/-- A predicate on transitive models with a poset, defined by one formula. -/
@[expose]
def UniformQ (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ForcingPoset V →
    (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ φ : ZFFormula, ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) → (Realize V φ (joinQ Q ρ) ↔ R V Q ρ)

/-- The terms of `joinQ` are in the model. -/
theorem joinQ_mem {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ V) : ∀ i, joinQ Q ρ i ∈ V
  | 0 => Q.P_mem
  | 1 => Q.le_mem
  | 2 => Q.one_mem
  | i + 3 => hρ i

namespace UniformQ

variable {R S : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ForcingPoset V →
  (ℕ → ZFSet.{u}) → Prop}

/-- A predicate equivalent to a uniform one on tuples of the model is uniform. -/
theorem of_iff (hR : UniformQ R) (h : ∀ (V : Set ZFSet.{u}) [TransitiveModel V]
    (Q : ForcingPoset V) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) → (R V Q ρ ↔ S V Q ρ)) :
    UniformQ S :=
  hR.imp fun _ hφ V _ Q ρ hρ ↦ (hφ V Q ρ hρ).trans (h V Q ρ hρ)

/-- Uniform predicates which do not mention the poset. -/
theorem of_uniform {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (hP : Uniform P) : UniformQ fun V _ _ ρ ↦ P V ρ := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨φ.reindex (· + 3), fun V _ Q ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  exact hφ V ρ hρ

/-- Bounded predicates of the parameters of the poset are uniform. -/
theorem bounded {B : (ℕ → ZFSet.{u}) → Prop} (hB : PureDelta0 B) :
    UniformQ fun _ _ Q ρ ↦ B (joinQ Q ρ) := by
  obtain ⟨φ, -, hφ⟩ := hB
  exact ⟨φ, fun V _ Q ρ hρ ↦ hφ V trans _ (joinQ_mem Q hρ)⟩

/-- Uniform predicates are closed under conjunction. -/
theorem and (hR : UniformQ R) (hS : UniformQ S) : UniformQ fun V _ Q ρ ↦ R V Q ρ ∧ S V Q ρ := by
  obtain ⟨φ, hφ⟩ := hR
  obtain ⟨ψ, hψ⟩ := hS
  exact ⟨.and φ ψ, fun V _ Q ρ hρ ↦ and_congr (hφ V Q ρ hρ) (hψ V Q ρ hρ)⟩

/-- Uniform predicates are closed under negation. -/
theorem not (hR : UniformQ R) : UniformQ fun V _ Q ρ ↦ ¬ R V Q ρ := by
  obtain ⟨φ, hφ⟩ := hR
  exact ⟨.not φ, fun V _ Q ρ hρ ↦ not_congr (hφ V Q ρ hρ)⟩

/-- Uniform predicates are closed under disjunction. -/
theorem or (hR : UniformQ R) (hS : UniformQ S) : UniformQ fun V _ Q ρ ↦ R V Q ρ ∨ S V Q ρ :=
  (hR.not.and hS.not).not.of_iff fun _ _ _ _ _ ↦ by rw [not_and_or, not_not, not_not]

/-- Uniform predicates are closed under implication. -/
theorem imp (hR : UniformQ R) (hS : UniformQ S) : UniformQ fun V _ Q ρ ↦ R V Q ρ → S V Q ρ :=
  (hR.not.or hS).of_iff fun _ _ _ _ _ ↦ imp_iff_not_or.symm

/-- Uniform predicates are closed under equivalence. -/
theorem iff (hR : UniformQ R) (hS : UniformQ S) : UniformQ fun V _ Q ρ ↦ (R V Q ρ ↔ S V Q ρ) :=
  ((hR.imp hS).and (hS.imp hR)).of_iff fun _ _ _ _ _ ↦ iff_def.symm

/-- Uniform predicates are closed under quantification over the model. -/
theorem ex (hR : UniformQ R) : UniformQ fun V _ Q ρ ↦ ∃ x ∈ V, R V Q (envCons x ρ) := by
  obtain ⟨φ, hφ⟩ := hR
  refine ⟨.ex (φ.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | i + 4 => i + 4)),
    fun V _ Q ρ hρ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦ ?_⟩
  rw [realize_reindex, ← hφ V Q (envCons x ρ) (by rintro (_ | i); exacts [hx, hρ i])]
  refine iff_of_eq (congrArg (Realize V φ) ?_)
  funext i
  rcases i with _ | _ | _ | _ | i <;> rfl

/-- Uniform predicates are closed under universal quantification over the model. -/
theorem all (hR : UniformQ R) : UniformQ fun V _ Q ρ ↦ ∀ x ∈ V, R V Q (envCons x ρ) :=
  hR.not.ex.not.of_iff fun _ _ _ _ _ ↦ by push Not; rfl

/-- Uniform predicates are closed under renaming of variables. -/
theorem reindex (hR : UniformQ R) (σ : ℕ → ℕ) : UniformQ fun V _ Q ρ ↦ R V Q (ρ ∘ σ) := by
  obtain ⟨φ, hφ⟩ := hR
  refine ⟨φ.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | i + 3 => σ i + 3), fun V _ Q ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  refine Iff.trans ?_ (hφ V Q (ρ ∘ σ) fun i ↦ hρ (σ i))
  refine iff_of_eq (congrArg (Realize V φ) ?_)
  funext i
  rcases i with _ | _ | _ | i <;> rfl

variable {F : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ForcingPoset V → ZFSet.{u}}

/-- A set is uniformly definable if membership in it is. -/
theorem eq_value (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V), F V Q ∈ V)
    (h : UniformQ fun V _ Q ρ ↦ ρ 0 ∈ F V Q) : UniformQ fun V _ Q ρ ↦ ρ 0 = F V Q := by
  refine ((of_uniform (.bounded (PureDelta0.mem 0 1))).iff h).all.of_iff fun V _ Q ρ hρ ↦ ?_
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 0) hx)).mp hx,
      fun hx ↦ (h x (trans (hm V Q) hx)).mpr hx⟩
  · intro h x _
    change x ∈ ρ 0 ↔ x ∈ F V Q
    rw [h]

/-- Substitution of a uniformly definable set for the first variable. -/
theorem subst (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V), F V Q ∈ V)
    (hF : UniformQ fun V _ Q ρ ↦ ρ 0 = F V Q) (hR : UniformQ R) :
    UniformQ fun V _ Q ρ ↦ R V Q (envCons (F V Q) ρ) :=
  (hF.and hR).ex.of_iff fun V _ Q _ _ ↦
    ⟨fun ⟨_, _, h, hp⟩ ↦ (show _ = F V Q from h) ▸ hp, fun h ↦ ⟨F V Q, hm V Q, rfl, h⟩⟩

end UniformQ

/-- The first uncountable cardinal is uniformly definable. -/
theorem uniformQ_aleph1 : UniformQ.{u} fun V _ _ ρ ↦ ρ 0 = aleph1In V := .of_uniform uniform_aleph1

/-- The set of targets is uniformly definable. -/
theorem uniform_targets : UniformQ.{u} fun V _ Q ρ ↦ ρ 0 = targets V Q := by
  have h₁ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ z ∈ ρ 3, ∃ x ∈ ρ 4, ∃ p ∈ ρ 0,
      z = ZFSet.pair x p) ∧ ∀ z ∈ ρ 3, ∀ w ∈ ρ 3, Clash (ρ 0) (ρ 1) z w → z = w) :=
    (PureDelta0.ball 3 (.bex 5 (.bex 2 (PureDelta0.isPair 1 0 2)))).and
      (.ball 3 (.ball 4 ((pureDelta0_clash 2 3 1 0).imp (PureDelta0.eq 1 0))))
  refine .eq_value (fun _ _ _ ↦ targets_mem) (((UniformQ.of_uniform uniform_tree).and
    ((UniformQ.bounded h₁).imp (UniformQ.of_uniform uniform_countable)).all).of_iff
      fun V _ Q ρ hρ ↦ ?_)
  rw [targets, ZFSet.mem_sep, mem_trees, and_iff_right (hρ 0)]
  refine and_congr_right fun hT ↦ ⟨fun h A hA hs hc ↦ ?_, fun h A hA hs ↦ ?_⟩
  · obtain ⟨hAV, hAs⟩ := (mem_powersetIn pairs_mem).mp hA
    refine h A hAV ⟨fun z hz ↦ ?_, hc⟩
    obtain ⟨x, p, rfl, hx⟩ := hs z hz
    exact ⟨x, hx, p, (ZFSet.pair_mem_prod.mp (hAs hz)).2, rfl⟩
  · refine h A ((mem_powersetIn pairs_mem).mpr ⟨hA, fun z hz ↦ ?_⟩) (fun z hz ↦ ?_) hs.2
    · obtain ⟨x, hx, p, hp, rfl⟩ := hs.1 z hz
      exact ZFSet.pair_mem_prod.mpr
        ⟨(pair_mem_sep.mp (pair_mem_nodes.mpr ⟨mem_trees.mpr ⟨hρ 0, hT⟩, hx⟩)).2.1, hp⟩
    · obtain ⟨x, hx, p, hp, rfl⟩ := hs.1 z hz
      exact ⟨x, p, rfl, hx⟩

/-- The set of nodes of targets is uniformly definable. -/
theorem uniform_tnodes : UniformQ.{u} fun V _ Q ρ ↦ ρ 0 = tnodes V Q := by
  refine .eq_value (fun _ _ _ ↦ tnodes_mem) ((UniformQ.subst (fun _ _ _ ↦ targets_mem)
    uniform_targets (.bounded (B := fun ρ ↦ ∃ T ∈ ρ 3, ∃ x ∈ T, ρ 4 = ZFSet.pair T x)
      (.bex 3 (.bex 0 (PureDelta0.isPair 1 0 6))))).of_iff fun V _ Q ρ _ ↦ ?_)
  constructor
  · rintro ⟨T, hT, x, hx, he⟩
    exact (show ρ 0 = _ from he) ▸ pair_mem_tnodes.mpr ⟨hT, hx⟩
  · intro h
    obtain ⟨T, x, he, hT⟩ := (ZFSet.mem_sep.mp h).2
    exact ⟨T, hT, x, (pair_mem_tnodes.mp (he ▸ h)).2, he⟩

/-- The set of finite sets of nodes of targets is uniformly definable. -/
theorem uniform_tfins : UniformQ.{u} fun V _ Q ρ ↦ ρ 0 = tfins V Q := by
  refine .eq_value (fun _ _ _ ↦ tfins_mem) ((UniformQ.subst (fun _ _ _ ↦ tnodes_mem) uniform_tnodes
    ((UniformQ.of_uniform (.bounded (PureDelta0.subset 1 0))).and
      (.of_uniform (uniform_finite.reindex (fun _ ↦ 1))))).of_iff fun V _ Q ρ hρ ↦ ?_)
  rw [tfins, mem_b3FinSubsetsIn tnodes_mem]
  exact ⟨fun h ↦ ⟨hρ 0, h⟩, fun h ↦ h.2⟩

/-- The set of conditional promises is uniformly definable. -/
theorem uniform_proms : UniformQ.{u} fun V _ Q ρ ↦ ρ 0 = proms V Q := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ z ∈ ρ 5, ∃ v ∈ ρ 0, ∃ β ∈ ρ 3, ∃ s ∈ ρ 4,
      ∃ a w, z = ZFSet.pair a w ∧ a = v ∧ w = ZFSet.pair β s) ∧
        IsProm (ρ 0) (ρ 1) (ρ 3) (ρ 4) (ρ 5)) :=
    (PureDelta0.ball 5 (.bex 1 (.bex 5 (.bex 7 (.bex_pair 3 ((PureDelta0.eq 1 4).and
      (PureDelta0.isPair 3 2 0))))))).and (pureDelta0_isProm 0 1 3 4 5)
  refine .eq_value (fun _ _ _ ↦ proms_mem) ((UniformQ.subst (fun _ _ _ ↦ tfins_mem) uniform_tfins
    (UniformQ.subst (fun _ _ _ ↦ aleph1In_mem) uniformQ_aleph1 (.bounded h))).of_iff
      fun V _ Q ρ hρ ↦ ?_)
  rw [mem_proms]
  refine ⟨fun ⟨h₁, h₂⟩ ↦ ⟨hρ 0, fun z hz ↦ ?_, h₂⟩, fun ⟨_, h₁, h₂⟩ ↦ ⟨fun z hz ↦ ?_, h₂⟩⟩
  · obtain ⟨v, hv, β, hβ, s, hs, _, _, rfl, rfl, rfl⟩ := h₁ z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hv, ZFSet.pair_mem_prod.mpr ⟨hβ, hs⟩⟩
  · obtain ⟨v, hv, w, hw, rfl⟩ := ZFSet.mem_prod.mp (h₁ hz)
    obtain ⟨β, hβ, s, hs, rfl⟩ := ZFSet.mem_prod.mp hw
    exact ⟨v, hv, β, hβ, s, hs, _, _, rfl, rfl, rfl⟩

/-- The set of conditions is uniformly definable. -/
theorem uniform_conds : UniformQ.{u} fun V _ Q ρ ↦ ρ 0 = conds V Q := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 9 = ZFSet.pair (ρ 4) (ρ 3) ∧
      ρ 4 ⊆ ρ 8 ∧ ρ 3 ⊆ ρ 7 ∧ Good (ρ 0) (ρ 1) (ρ 2) (ρ 5) (ρ 6) (ρ 4) (ρ 3)) :=
    (PureDelta0.isPair 4 3 9).and ((PureDelta0.subset 4 8).and ((PureDelta0.subset 3 7).and
      (pureDelta0_good 0 1 2 5 6 4 3)))
  refine .eq_value (fun _ _ _ ↦ conds_mem) ((UniformQ.subst (fun _ _ _ ↦ tnodes_mem) uniform_tnodes
    (UniformQ.subst (fun _ _ _ ↦ proms_mem) uniform_proms (UniformQ.subst (fun _ _ _ ↦ tfins_mem)
      uniform_tfins (UniformQ.subst (fun _ _ _ ↦ aleph1In_mem) uniformQ_aleph1
        (((UniformQ.of_uniform (uniform_countable.reindex (fun _ ↦ 1))).and
          ((UniformQ.of_uniform uniform_countable).and (.bounded h))).ex.ex))))).of_iff
            fun V _ Q ρ _ ↦ ?_)
  constructor
  · rintro ⟨a, ha, F, hF, hac, hFc, he, han, hFp, h⟩
    rw [show ρ 0 = ZFSet.pair a F from he]
    exact pair_mem_conds.mpr ⟨⟨ha, han, hac⟩, ⟨hF, hFp, hFc⟩, h⟩
  · intro hp
    obtain ⟨a, F, he⟩ := exists_of_mem_conds hp
    obtain ⟨⟨ha, han, hac⟩, ⟨hF, hFp, hFc⟩, h⟩ := pair_mem_conds.mp (he ▸ hp)
    exact ⟨a, ha, F, hF, hac, hFc, he, han, hFp, h⟩

/-- **Uniform definability.** One formula defines the order of the poset of targets for every
poset in every transitive model. -/
theorem uniform_le : UniformQ.{u} fun V _ Q ρ ↦ (targetPoset V Q).Le (ρ 0) (ρ 1) :=
  (UniformQ.subst (fun _ _ _ ↦ conds_mem) uniform_conds (.of_uniform (.bounded
    ((PureDelta0.mem 1 0).and ((PureDelta0.mem 2 0).and (pureDelta0_condLe 1 2)))))).of_iff
      fun _ _ _ _ _ ↦ le_iff.symm

end TopologyByExample.Forcing.EightModels.Mixed

end
