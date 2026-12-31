/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Stage

/-!
# Deciding all subsets of the countable group

Under CH enumerate the subsets by the countable ordinals. At the start
of every step, the union of earlier sequences is countable and the
common refinement of the earlier filters is countably generated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

namespace Stage

private theorem chain {J : Type} [LinearOrder J] {p : J → Stage}
    (h : ∀ i j, i < j → (p j).Extends (p i)) :
    Directed (fun a b ↦ b.Extends a) p := by
  intro i j
  rcases lt_trichotomy i j with hlt | rfl | hlt
  · exact ⟨j,h i j hlt,.refl _⟩
  · exact ⟨i,.refl _,.refl _⟩
  · exact ⟨i,.refl _,h j i hlt⟩

private theorem bound {J : Type} [LinearOrder J] [Countable J] (p : J → Stage)
    (hp : ∀ i, (p i).Good ∧ (p i).Small)
    (h : ∀ i j, i < j → (p j).Extends (p i)) :
    ∃ q : Stage, q.Good ∧ q.Small ∧ ∀ i, q.Extends (p i) := by
  have : FirstCountableTopology D := ⟨fun x ↦ by rw [nhds_discrete]; infer_instance⟩
  have : FirstCountableTopology G :=
    (IsEmbedding.subtypeVal (p := fun x : P ↦ x ∈ group)).firstCountableTopology
  rcases isEmpty_or_nonempty J with hi | hn
  · refine ⟨⟨range u,𝓝 0⟩,⟨subset_rfl,bounded_initial,adm_initial,?_⟩,
      ⟨countable_range _,inferInstance⟩,fun i ↦ isEmptyElim i⟩
    rintro _ ⟨r,rfl⟩
    exact u_null r
  exact ⟨glue p,glue_good p (fun i ↦ (hp i).1) (chain h),
    glue_small p (fun i ↦ (hp i).2),glue_extends p⟩

theorem construct (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ p : Stage, p.Good ∧ ∀ A, p.Decides A := by
  have hc : #(Set G) ≤ #OmegaOne := by
    rw [mk_set,show #OmegaOne = ℵ₁ by simp [OmegaOne],← hCH]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  obtain ⟨e⟩ := hc
  let A : OmegaOne → Set G := invFun e
  have hA : Surjective A := invFun_surjective e.injective
  obtain ⟨p,hp⟩ := TowerRecursion.exists_transfinite
    (fun (a : OmegaOne) (prev : Iio a → Stage) (q : Stage) ↦
      q.Good ∧ q.Small ∧ q.Decides (A a) ∧ ∀ i, q.Extends (prev i)) fun a prev h ↦ by
      have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
      obtain ⟨q,hq,hc',he⟩ := bound prev (fun i ↦ ⟨(h i).1,(h i).2.1⟩)
        fun i j hij ↦ (h j).2.2.2 ⟨i.val,hij⟩
      obtain ⟨t,ht,hc'',htq,hd⟩ := hq.step hc' (A a)
      exact ⟨t,ht,hc'',hd,fun i ↦ htq.trans (he i)⟩
  refine ⟨glue p,glue_good p (fun i ↦ (hp i).1)
    (chain fun i j hij ↦ (hp j).2.2.2 ⟨i,hij⟩),fun U ↦ ?_⟩
  obtain ⟨i,rfl⟩ := hA U
  exact (hp i).2.2.1.mono (glue_extends p i)

end Stage

end TopologyByExample.OpenProblems.Resolved.VanDouwen
