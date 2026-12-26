/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Syntax
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Homogeneity
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Finite assignments with increasing restraint levels

For a relation on X, a condition is a finite set of pairs (x,n). A new pair
cannot hit an old column carrying a strictly larger label. Thus one token
serves both as a label and as a restraint on smaller labels.

The proof adapts the finite-set poset construction in CoherentTree.Poset written by Claude
(Anthropic's AI model) under the direction of David R. MacIver.
This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


open CoherentTree

variable {K : Set Z} [TransitiveModel K] {X R p q r : Z}

/-- Coloured points. -/
@[expose] def Tokens (X : Z) : Z := ZFSet.prod X ZFSet.omega

/-- A directed conflict between a new and an old token. -/
@[expose] def Conflict (X R a b : Z) : Prop :=
  ∃ x ∈ X, ∃ y ∈ X, ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
    a = ZFSet.pair x n ∧ b = ZFSet.pair y m ∧ n ∈ m ∧ ZFSet.pair x y ∈ R

/-- New tokens respect the old restraints. -/
@[expose] def Respects (X R p q : Z) : Prop :=
  ∀ a ∈ p, a ∉ q → ∀ b ∈ q, ¬ Conflict X R a b

/-- Extension of finite conditions. -/
@[expose] def Extends (X R p q : Z) : Prop := q ⊆ p ∧ Respects X R p q

private theorem extends_def (hx : X ∈ K) (hr : R ∈ K) : Definable2 K (Extends X R) := by
  have he (a b : ℕ) : Delta0Pred K (fun ρ ↦ Conflict X R (ρ a) (ρ b)) :=
    Delta0Pred.bex_const trans hx (Delta0Pred.bex_const trans hx
      (Delta0Pred.bex_const trans omega_mem (Delta0Pred.bex_const trans omega_mem
        ((Delta0Pred.isPair trans nonempty 3 1 (a+4)).and
          ((Delta0Pred.isPair trans nonempty 2 0 (b+4)).and
          ((Delta0Pred.mem nonempty 1 0).and (Delta0Pred.pair_mem_const trans nonempty hr 3 2)))))))
  exact ((PureDelta0.subset 1 0).toDefinablePred.and
    (DefinablePred.ball trans 0 ((DefinablePred.mem nonempty 0 2).not.imp
      (DefinablePred.ball trans 2 (he 1 0).toDefinable.not)))).of_iff fun _ _ ↦ Iff.rfl

private theorem mem_order {P : Z} :
    ZFSet.pair p q ∈ ZFSet.pairSep (Extends X R) P P ↔ p ∈ P ∧ q ∈ P ∧ Extends X R p q := by
  rw [ZFSet.mem_pairSep]
  exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨_, ha, _, hb, rfl, h⟩⟩

private theorem ext_trans (h : Extends X R p q) (h' : Extends X R q r) :
    Extends X R p r := by
  refine ⟨fun _ hx ↦ h.1 (h'.1 hx), fun a ha har b hb ↦ ?_⟩
  by_cases hq : a ∈ q
  · exact h'.2 a hq har b hb
  exact h.2 a ha hq b (h'.1 hb)

private theorem empty (hx : X ∈ K) : (∅ : Z) ∈ b3FinSubsetsIn K (Tokens X) :=
  (mem_b3FinSubsetsIn (prod_mem hx omega_mem)).mpr
    ⟨empty_mem K, ZFSet.empty_subset _, isFiniteIn_empty⟩

/-- The finite-assignment poset. -/
def poset (hx : X ∈ K) (hr : R ∈ K) : ForcingPoset K where
  P := b3FinSubsetsIn K (Tokens X)
  le := ZFSet.pairSep (Extends X R) (b3FinSubsetsIn K (Tokens X)) (b3FinSubsetsIn K (Tokens X))
  one := ∅
  P_mem := b3FinSubsetsIn_mem (prod_mem hx omega_mem)
  le_mem := pairSep_mem (extends_def hx hr) (b3FinSubsetsIn_mem (prod_mem hx omega_mem))
    (b3FinSubsetsIn_mem (prod_mem hx omega_mem))
  one_mem := empty_mem K
  one_mem_P := empty hx
  le_subset z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl p hp := mem_order.mpr ⟨hp, hp, fun _ h ↦ h, fun _ h hn ↦ (hn h).elim⟩
  le_trans _ _ _ h h' := mem_order.mpr ⟨(mem_order.mp h).1, (mem_order.mp h').2.1,
    ext_trans (mem_order.mp h).2.2 (mem_order.mp h').2.2⟩
  le_one _ hp := mem_order.mpr ⟨hp, empty hx, ZFSet.empty_subset _,
    fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

variable {hx : X ∈ K} {hr : R ∈ K}

/-- Membership in the poset. -/
theorem mem_poset : p ∈ (poset hx hr).P ↔ p ∈ K ∧ p ⊆ Tokens X ∧ IsFiniteIn K p :=
  mem_b3FinSubsetsIn (prod_mem hx omega_mem)
/-- The underlying set of the poset consists of all internal finite subsets. -/
theorem poset_carrier : (poset hx hr).P = b3FinSubsetsIn K (Tokens X) :=
  ZFSet.ext fun _ ↦ mem_poset.trans (mem_b3FinSubsetsIn (prod_mem hx omega_mem)).symm

/-- Extension in the poset. -/
theorem le_poset : (poset hx hr).Le p q ↔
    p ∈ (poset hx hr).P ∧ q ∈ (poset hx hr).P ∧ Extends X R p q := mem_order

/-- Products of two sets of size at most ℵ₁ have size at most ℵ₁. -/
theorem small_prod (hX : X ∈ K) (hR : R ∈ K) (hi : HasInjectionIn K X (aleph1In K))
    (hj : HasInjectionIn K R (aleph1In K)) : HasInjectionIn K (ZFSet.prod X R) (aleph1In K) :=
  hasInjectionIn_trans (prod_mem hX hR) (prod_mem aleph1In_mem aleph1In_mem) aleph1In_mem
    (hasInjectionIn_prod_map hX hR aleph1In_mem aleph1In_mem hi hj)
    (hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)

/-- If mutual respect can be found in any uncountable family, the poset
satisfies the chain condition in the extension. -/
theorem thin_of_respects {L : Set Z} (hkl : K ⊆ L)
    (h : ∀ A ∈ L, (∀ p ∈ A, p ⊆ Tokens X) → (∀ p ∈ A, IsFiniteIn L p) →
      ¬ IsCountableIn L A → ∃ p ∈ A, ∃ q ∈ A, p ≠ q ∧ Respects X R p q ∧ Respects X R q p) :
    ThinIn L (poset hx hr) := by
  intro A hA hs ha
  have hm (p) (hp : p ∈ A) := mem_poset.mp (hs hp)
  by_contra hn
  obtain ⟨p, hp, q, hq, hne, hpq, hqp⟩ := h A hA (fun p hp ↦ (hm p hp).2.1)
    (fun p hp ↦ by
      obtain ⟨n, f, hf, h⟩ := (hm p hp).2.2
      exact ⟨n, f, hkl hf, h⟩) hn
  obtain ⟨hpK, hpY, hpf⟩ := hm p hp
  obtain ⟨hqK, hqY, hqf⟩ := hm q hq
  have hu : p ∪ q ∈ (poset hx hr).P := mem_poset.mpr
    ⟨union_mem hpK hqK, fun _ h ↦ (ZFSet.mem_union.mp h).elim (hpY ·) (hqY ·),
      isFiniteIn_union hpK hqK hpf hqf⟩
  refine ha p hp q hq hne ⟨_, hu, le_poset.mpr ⟨hu, hs hp, fun _ h ↦ ZFSet.mem_union.mpr
    (.inl h), fun a h hn ↦ hqp a ?_ hn⟩, le_poset.mpr
      ⟨hu, hs hq, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun a h hn ↦ hpq a ?_ hn⟩⟩
  · exact (ZFSet.mem_union.mp h).resolve_left hn
  exact (ZFSet.mem_union.mp h).resolve_right hn

end TopologyByExample.Forcing.Incidence
