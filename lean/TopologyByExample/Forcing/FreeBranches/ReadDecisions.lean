/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Packets
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.FreeBranches.Order

/-!
# Reading a bounded set as a table of decisions

Work below a condition forcing the set to be unbounded in height.
Whenever finitely many positive decisions have a common refinement,
a further refinement can choose a strict upper bound for their labels
in the named relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {W E S A : ZFSet.{u}}

/-- A cofinal set bounded for the named relation yields a table
with the finite extension property. -/
theorem read_decisions (hg : IsGeneric P G) (hw : W ∈ M.carrier) (he : E ∈ M.carrier)
    (hmono : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E)
    (hread : ∀ x ∈ W, ∀ b ∈ W, ZFSet.pair x b ∈ S ↔
      ∃ q ∈ G, ZFSet.pair q (ZFSet.pair x b) ∈ E)
    (hA : A ∈ (M.extend _ hg).carrier) (hu : ∀ α ∈ W, ∃ x ∈ W, α ∈ x ∧ x ∈ A)
    (hb : BoundedSetIn (M.extend _ hg).carrier W S A) :
    ∃ D ∈ M.carrier, ∃ p ∈ G,
      (∀ α ∈ W, ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧
        ∃ x ∈ W, α ∈ x ∧ ZFSet.pair r x ∈ D) ∧
      ∀ c ∈ finSubsetsIn M.carrier (ZFSet.prod P.P W), c ⊆ D → Extendible W P.P P.le E p c := by
  have hP := P.P_mem
  have hl := P.le_mem
  have hF := finSubsetsIn_mem hw
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  obtain ⟨D, hD, hm, hd⟩ := exists_decisions M P hg hA hw
  obtain ⟨p₁, hp₁, -, h₁⟩ := hg.exists_decides hg.one_mem (Q := fun q ↦
    ∃ c ∈ finSubsetsIn M.carrier W, (∀ x ∈ c, ZFSet.pair q x ∈ D) ∧
      ¬ ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧ ∃ b ∈ W, ∀ x ∈ c, x ∈ b ∧
        ZFSet.pair r (ZFSet.pair x b) ∈ E) (by zfdef)
  replace h₁ := h₁.resolve_left fun ⟨c, hc, hs, hn⟩ ↦ by
    obtain ⟨hcm, hcw, hf⟩ := (mem_finSubsetsIn hw).mp hc
    obtain ⟨b, hbw, he⟩ := hb c (hsub hcm) ((finitePartIn_iff (hsub hcm)).mpr
      ⟨fun x hx ↦ (hd x (hcw hx)).mpr ⟨_, hp₁, hs x hx⟩, hf.finite⟩)
    obtain ⟨r, hr, hrl, ht⟩ := filter_finite_lower_bound P hg.toIsFilter hw hc hp₁
      (P := fun x t ↦ ZFSet.pair t (ZFSet.pair x b) ∈ E)
      fun x hx ↦ (hread x (hcw hx) b hbw).mp (he x hx).2
    refine hn ⟨_, hg.subset hr, hrl, b, hbw, fun x hx ↦ ?_⟩
    obtain ⟨t, -, ht, hrt⟩ := ht x hx
    exact ⟨(he x hx).1, hmono _ _ _ hrt ht⟩
  obtain ⟨p, hp, hpp, h₀⟩ := hg.exists_decides hp₁ (Q := fun q ↦
    ∃ α ∈ W, ¬ ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧
      ∃ x ∈ W, α ∈ x ∧ ZFSet.pair r x ∈ D) (by zfdef)
  replace h₀ := h₀.resolve_left fun ⟨α, ha, hn⟩ ↦ by
    obtain ⟨x, hx, hl, hxa⟩ := hu α ha
    obtain ⟨t, ht, he⟩ := (hd x hx).mp hxa
    obtain ⟨r, hr, hrp, hrt⟩ := hg.directed hp ht
    exact hn ⟨_, hg.subset hr, hrp, x, hx, hl, hm _ _ _ hrt he⟩
  refine ⟨_, hD, _, hp, fun α ha q hq hqp ↦
    Classical.byContradiction fun hn ↦ h₀ _ hq hqp ⟨α, ha, hn⟩, ?_⟩
  intro c hc hs q hq hqp hqa
  obtain ⟨-, hcz, hcf⟩ := (mem_finSubsetsIn (prod_mem hP hw)).mp hc
  have hcw : ran c ⊆ W := by
    intro x hx
    obtain ⟨a, ha⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hcz ha)).2
  have hfin : {x | x ∈ ran c}.Finite := by
    refine (hcf.finite.image snd).subset fun x hx ↦ ?_
    obtain ⟨a, ha⟩ := mem_ran.mp hx
    exact ⟨_, ha, snd_pair⟩
  have hall (x) (hx : x ∈ ran c) : ZFSet.pair q x ∈ D := by
    obtain ⟨a, ha⟩ := mem_ran.mp hx
    obtain ⟨hpa, hw⟩ := ZFSet.pair_mem_prod.mp (hcz ha)
    exact hm _ _ _ (hqa a hpa x hw ha) (hs ha)
  by_contra hn
  refine h₁ _ hq (P.le_trans hqp hpp) ⟨_, mem_finSubsetsIn_of_finite hw hfin hcw, hall, ?_⟩
  rintro ⟨r, hr, hrl, b, hb, he⟩
  exact hn ⟨r, hr, hrl, b, hb, fun a _ x _ ha ↦ he x (mem_ran.mpr ⟨a, ha⟩)⟩

end TopologyByExample.Forcing.FreeBranches
