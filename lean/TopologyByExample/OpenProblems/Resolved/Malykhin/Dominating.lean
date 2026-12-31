/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.TraceGuess
public import TopologyByExample.OpenProblems.Resolved.Malykhin.Schedule
public import TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# Hechler coordinates between the predicted ideals

The full family of subsets of the natural numbers can be predicted
arbitrarily late. The presence of the whole set witnesses failure of
properness at any such stage, so the choice rule uses Hechler forcing.
These stages supply the dominating reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {M : CTM.{u}} {B : Book M} {raw α D C f : ZFSet.{u}} {G : Set ZFSet.{u}}

open Book IndependentSplitting

open TrivialAutomorphisms OCAZFC MillerReflect PartitionForcing

/-- The prediction property, also for families that are not ideals. -/
def Predicts (B : Book M) (raw : ZFSet.{u}) : Prop :=
  ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G),
    ∀ I ∈ St hG B.index_top, I ⊆ powersetIn (St hG B.index_top) ZFSet.omega → ∅ ∈ I →
      ∀ P, ClosureTest M.carrier P → ∃ α, ∃ hα : α ∈ aleph2In M.carrier,
        CountablyBounded M.carrier α ∧ ClosedFor P α ∧
          ∀ X ∈ St hG (B.index_lt hα), X ⊆ ZFSet.omega →
            (X ∈ I ↔ ∃ a ∈ aleph1In M.carrier, ∀ k ∈ (ZFSet.omega : ZFSet.{u}),
              k ∈ X ↔ ZFSet.pair a k ∉ B.listed (B.index_lt hα) (apply raw α) (B.res G α))

theorem Predicts.cofinal (hp : Predicts B raw) (h : Follows B raw)
    (hG : IsGeneric (B.poset B.index_top) G) {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, β ⊆ α ∧
      ∃ e ∈ St hG (B.index_lt hα), Hechler.IsCopy (St hG (B.index_lt hα))
        (B.rel hα (B.res G α)) (aleph1In M.carrier) e := by
  have hβM := trans aleph2In_mem hβ
  have hQ : ClosureTest M.carrier (fun x y ↦ ∀ _ ∈ x, ∃ j ∈ y, β ∈ j) :=
    .of_bound (R := fun _ j ↦ β ∈ j) (by zfdef) fun _ _ ↦
      ⟨_, isLimitOrdinal_aleph2In.2.2 β hβ, ZFSet.mem_insert _ _⟩
  have hw : ZFSet.omega ∈ St hG B.index_top := omega_mem
  obtain ⟨α, hα, hb, hcl, hω⟩ := hp G hG _ (powersetIn_mem hw) subset_rfl
    ((mem_powersetIn hw).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩) _ hQ
  obtain ⟨γ, hγ⟩ := countablyBounded_nonempty hb
  obtain ⟨δ, -, hγδ, hh⟩ := hcl γ hγ
  obtain ⟨j, hj, hβj⟩ := hh _ hγδ
  have ht := (isOrdinal_aleph2In.mem hα).isTransitive
  refine ⟨α, hα, ht _ (ht _ hj hβj), ?_⟩
  rcases h α hα _ (res_gen hG (B.index_lt hα)) with ⟨I, -, hi, -⟩ | ⟨-, hc⟩
  · have hs := (hω ZFSet.omega omega_mem subset_rfl).mp
      ((mem_powersetIn hw).mpr ⟨hw, subset_rfl⟩)
    exact (hi.1.2.1 ((hi.2.2 _ ((mem_powersetIn omega_mem).mpr
      ⟨omega_mem, subset_rfl⟩)).mpr hs)).elim
  exact hc

/-- The guessed stages suffice to raise both cardinal characteristics. -/
theorem Predicts.large (hp : Predicts B raw) (h : Follows B raw)
    (hCH : CHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨A, hA, hs⟩ := exists_eventuallySplits hCH
  obtain ⟨E, hEM, hE, hE'⟩ := hs.exists_often hA
  refine not_bounding_and_not_meagreCovering_of_reals M B.mem B.func hG fun β hβ ↦ ?_
  obtain ⟨α, hα, hβα, e, he, hc⟩ := hp.cofinal h hG hβ
  refine ⟨α, hα, hβα, fun hK ↦ ?_⟩
  obtain ⟨H, hH, hHO, -, -, hd, hg⟩ :=
    fsIter_stage_generic_filter M B.mem B.func hα (h.good α hα) hG
  have hm : M.carrier ⊆ St hG (B.index_lt hα) := ground_subset hG _
  have hNK : St hG (B.index_lt hα) ⊆ (M.extend _ hG).carrier :=
    fsIter_extend_subset B.mem B.func B.index_top (B.index_lt hα)
      (B.index_subset (B.index_lt hα)) hK hG rfl
  obtain ⟨S, hS, ht⟩ := Hechler.exists_stems hc (rel_mem hG hα)
    (hm aleph1In_mem) he hNK hH hHO hd hg
  exact ⟨⟨_, mem_omegaFunsIn.mpr ⟨sUnion_mem hS, ht.isFunc hE hE'⟩,
    fun _ hf ↦ ht.dominates hE hE' hf⟩, ht.exists_cohen (hm hEM) hE hE' hNK hS⟩

end TopologyByExample.Forcing.Malykhin
