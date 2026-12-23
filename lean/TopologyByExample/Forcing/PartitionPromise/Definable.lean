/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Poset
public import TopologyByExample.Forcing.TreePoset.Definable

/-!
# A uniform definition of the forcing with promises

One first-order formula without parameters defines the order of the forcing with promises in every
transitive model. So the forcing can be evaluated over the successive models of an iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing TreePoset

private theorem num_mem {V : Set ZFSet.{u}} [TransitiveModel V] (n : ℕ) : zfNat.{u} n ∈ V :=
  trans omega_mem (zfNat_mem_omega n)

private theorem fin_mem {V : Set ZFSet.{u}} [TransitiveModel V] :
    finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem

private theorem uniform_nat (n : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ 0 = zfNat n :=
  .bounded (PureDelta0.isNat n 0)

private theorem uniform_omega : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.omega :=
  .bounded (PureDelta0.isOmega 0)

/-- The set of nodes is uniformly definable. -/
theorem uniform_rndBinSeqs : Uniform.{u} fun _ _ ρ ↦ ρ 0 = rndBinSeqs.{u} := by
  refine .eq_value (F := fun _ _ ↦ rndBinSeqs.{u}) (fun _ ↦ rndBinSeqs_mem)
    ((Uniform.subst (F := fun _ _ ↦ ZFSet.omega.{u}) (fun _ ↦ omega_mem) uniform_omega
      (Uniform.subst (F := fun _ _ ↦ zfNat.{u} 2) (fun _ ↦ num_mem 2) (uniform_nat 2)
        (.bounded (.bex 1 (PureDelta0.isFunc 0 1 3))))).of_iff fun V _ ρ _ ↦ ?_)
  exact mem_finSeqs.symm

/-- The set of finite sequences of natural numbers is uniformly definable. -/
theorem uniform_finSeqs : Uniform.{u} fun _ _ ρ ↦ ρ 0 = finSeqs ZFSet.omega.{u} := by
  refine .eq_value (F := fun _ _ ↦ finSeqs ZFSet.omega.{u}) (fun _ ↦ fin_mem)
    ((Uniform.subst (F := fun _ _ ↦ ZFSet.omega.{u}) (fun _ ↦ omega_mem) uniform_omega
      (.bounded (.bex 0 (PureDelta0.isFunc 0 1 2)))).of_iff fun V _ ρ _ ↦ ?_)
  exact mem_finSeqs.symm

/-- The set of candidates for trees is uniformly definable. -/
theorem uniform_nodeSets : Uniform.{u} fun V _ ρ ↦ ρ 0 = nodeSets V := by
  refine .eq_value (fun _ ↦ nodeSets_mem) ((Uniform.subst (F := fun _ _ ↦ rndBinSeqs.{u})
    (fun _ ↦ rndBinSeqs_mem) uniform_rndBinSeqs (.bounded (PureDelta0.subset 1 0))).of_iff
      fun V _ ρ hρ ↦ ?_)
  exact ⟨fun h ↦ mem_nodeSets.mpr ⟨hρ 0, h⟩, fun h ↦ (mem_nodeSets.mp h).2⟩

/-- The set of candidates for families is uniformly definable. -/
theorem uniform_families : Uniform.{u} fun V _ ρ ↦ ρ 0 = families V := by
  refine .eq_value (fun _ ↦ families_mem) ((Uniform.subst (fun _ ↦ nodeSets_mem) uniform_nodeSets
    (.bounded (PureDelta0.subset 1 0))).of_iff fun V _ ρ hρ ↦ ?_)
  exact ⟨fun h ↦ mem_families.mpr ⟨hρ 0, h⟩, fun h ↦ (mem_families.mp h).2⟩

/-- Thinness is uniformly definable. -/
theorem uniform_thin : Uniform.{u} fun V _ ρ ↦ Thin V (ρ 0) (ρ 1) := by
  have hs : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ (ρ 5 ⊆ ρ 3 ∧
      SacksShapeOn (ρ 5) (ρ 0) (ρ 1) (ρ 2)) ∧ ∀ a ∈ ρ 4, Sparse a (ρ 5) :=
    ((PureDelta0.subset 5 3).and (PureDelta0.sacksShape.reindex
      (fun | 0 => 5 | 1 => 0 | 2 => 1 | _ => 2))).and (.ball 4 (.ball 6 (.bex 7
        ((PureDelta0.subset 1 0).and (PureDelta0.mem 0 2).not))))
  refine (Uniform.subst (F := fun _ _ ↦ rndBinSeqs.{u}) (fun _ ↦ rndBinSeqs_mem)
    uniform_rndBinSeqs (Uniform.subst (F := fun _ _ ↦ finSeqs ZFSet.omega.{u}) (fun _ ↦ fin_mem)
      uniform_finSeqs (Uniform.subst (F := fun _ _ ↦ zfNat.{u} 1) (fun _ ↦ num_mem 1)
        (uniform_nat 1) (Uniform.subst (F := fun _ _ ↦ zfNat.{u} 0) (fun _ ↦ num_mem 0)
          (uniform_nat 0) (.bounded hs))))).of_iff fun V _ ρ hρ ↦ ?_
  exact ⟨fun h ↦ ⟨⟨hρ 1, h.1⟩, h.2⟩, fun h ↦ ⟨h.1.2, h.2⟩⟩

/-- Being a point-countable family is uniformly definable. -/
theorem uniform_rows : Uniform.{u} fun V _ ρ ↦ Rows V (ρ 0) := by
  -- The variables are `rndBinSeqs`, `ω`, `2` and `F`.
  have h₁ : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ (∀ a ∈ ρ 3, a ⊆ ρ 0) ∧
      ∀ a ∈ ρ 3, ∀ t ∈ a, ∀ s ∈ ρ 0, s ⊆ t → s ∈ a :=
    (PureDelta0.ball 3 (PureDelta0.subset 0 1)).and (.ball 3 (.ball 0 (.ball 2
      ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2)))))
  have h₂ : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ a ∈ ρ 5, (∀ t ∈ ρ 2, t ⊆ ρ 1 → t ∈ a) → ∃ n ∈ ρ 3, ZFSet.pair n a ∈ ρ 0) ∧
        ∀ n ∈ ρ 3, ∀ a ∈ ρ 5, ∀ b ∈ ρ 5, ZFSet.pair n a ∈ ρ 0 → ZFSet.pair n b ∈ ρ 0 → a = b :=
    (PureDelta0.ball 5 ((PureDelta0.ball 3 ((PureDelta0.subset 0 3).imp (PureDelta0.mem 0 1))).imp
      (.bex 4 (PureDelta0.pair_mem 0 1 2)))).and (.ball 3 (.ball 6 (.ball 7
        ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0))))))
  have h := (Uniform.bounded h₁).and
    (((Uniform.bounded (PureDelta0.isFunc 2 3 0)).and (Uniform.bounded h₂).ex.not).ex.not)
  refine (Uniform.subst (F := fun _ _ ↦ zfNat.{u} 2) (fun _ ↦ num_mem 2)
    (uniform_nat 2) (Uniform.subst (F := fun _ _ ↦ ZFSet.omega.{u}) (fun _ ↦ omega_mem)
      uniform_omega (Uniform.subst (F := fun _ _ ↦ rndBinSeqs.{u}) (fun _ ↦ rndBinSeqs_mem)
        uniform_rndBinSeqs h))).of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨⟨h₁, h₂⟩, h₃⟩
    refine ⟨hρ 0, h₁, h₂, fun x hx hp ↦ ?_⟩
    by_contra hn
    exact h₃ ⟨x, hx, hp, fun ⟨e, he, h⟩ ↦ hn ⟨e, he, h⟩⟩
  · intro h
    refine ⟨⟨h.sub, h.pre⟩, fun ⟨x, hx, hp, hn⟩ ↦ hn ?_⟩
    obtain ⟨e, he, h⟩ := h.count x hx hp
    exact ⟨e, he, h⟩

/-- The order between trees with families is uniformly definable. -/
theorem uniform_below : Uniform.{u} fun V _ ρ ↦ Below V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine ((Uniform.bounded (PureDelta0.subset 0 2)).and
    (((Uniform.bounded (PureDelta0.subset 0 1)).and ((uniform_thin.reindex
      (fun | 0 => 2 | _ => 0)).and (uniform_thin.reindex
        (fun | 0 => 4 | _ => 0)).not)).ex.not)).of_iff fun V _ ρ _ ↦ ?_
  refine and_congr_right fun _ ↦ ⟨fun h S hS ht ↦ ?_, fun h ⟨S, _, hS, ht, hn⟩ ↦ hn (h S hS ht)⟩
  by_contra hn
  exact h ⟨S, ht.1.1, hS, ht, hn⟩

/-- **Uniform definability.** One formula without parameters defines the order of the forcing with
promises in every transitive model. -/
theorem uniform_le : Uniform.{u} fun V _ ρ ↦ (promisePoset V).Le (ρ 0) (ρ 1) := by
  -- The variables are `F`, `T`, `F'`, `T'`, and the two conditions.
  have h := ((Uniform.bounded (PureDelta0.isPair 3 2 4)).and
    (Uniform.bounded (PureDelta0.isPair 1 0 5))).and
    (((uniform_rows.reindex (fun _ ↦ 2)).and (uniform_thin.reindex (fun | 0 => 2 | _ => 3))).and
      (((uniform_rows.reindex (fun _ ↦ 0)).and (uniform_thin.reindex (fun | 0 => 0 | _ => 1))).and
        (uniform_below.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0))))
  refine h.ex.ex.ex.ex.of_iff fun V _ ρ _ ↦ ?_
  constructor
  · rintro ⟨T', -, F', -, T, -, F, -, ⟨h₁, h₂⟩, h₃, h₄, h₅⟩
    change ρ 0 = ZFSet.pair T' F' at h₁
    change ρ 1 = ZFSet.pair T F at h₂
    rw [h₁, h₂]
    exact le_iff.mpr ⟨h₃, h₄, h₅⟩
  · intro h
    obtain ⟨T', F', h₁⟩ := exists_pair h.mem_left
    obtain ⟨T, F, h₂⟩ := exists_pair h.mem_right
    rw [h₁, h₂] at h
    obtain ⟨h₃, h₄, h₅⟩ := le_iff.mp h
    exact ⟨T', h₃.2.1.1, F', h₃.1.mem, T, h₄.2.1.1, F, h₄.1.mem, ⟨h₁, h₂⟩, h₃, h₄, h₅⟩

end TopologyByExample.Forcing.PartitionPromise
