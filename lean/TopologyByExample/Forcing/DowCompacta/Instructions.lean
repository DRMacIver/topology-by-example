/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Specification
public import TopologyByExample.Forcing.MixedIteration.Rule
public import TopologyByExample.Forcing.Iteration.FiniteSupport.FormulaBook
import TopologyByExample.Forcing.Logic.Assignments

/-!
# Calculating the names for neighbourhood stages

Use the current initial filter in the formula for the next relation.
The maximum principle provides an iterand name with this interpretation
over every initial segment. Neither this step nor its definability
requires a correctness hypothesis on the previous choices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel ZFFormula

variable {M : CTM.{u}} {v B m : ZFSet.{u}}

/-- At a neighbourhood stage read both the listed name and the proposed order. -/
def Instructions (v B m : ZFSet.{u}) : Book.Rule M :=
  fun b Z F d hd ↦ ∀ (K : Set ZFSet.{u}) (hk : IsGeneric (b.poset
    (ZFSet.mem_insert_of_mem _ hd)) K), Rule (M.extend _ hk).carrier (aleph1In M.carrier)
      v B m d (genericSet (b.poset (ZFSet.mem_insert_of_mem _ hd)) K)
        (b.listed (ZFSet.mem_insert_of_mem _ hd) Z K)
        (b.listed (ZFSet.mem_insert_of_mem _ hd) F K)

private theorem formula (hv : v ∈ M.carrier) (hB : B ∈ M.carrier) (hm : m ∈ M.carrier) :
    ∃ (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (σ : ℕ → ZFSet.{u}),
      PureFormula Φ ∧ (∀ i, σ i ∈ M.carrier) ∧
      ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M.carrier ⊆ V →
        ∀ R ∈ V, ∀ Z ∈ V, ∀ g ∈ V, ∀ d ∈ V,
          Φ V (envCons R (envCons Z (envCons g (envCons d σ)))) ↔
            Rule V (aleph1In M.carrier) v B m d g Z R := by
  obtain ⟨φ, hφ⟩ := uniform_rule.{u}
  let σ := envCons (aleph1In M.carrier) (envCons v (envCons B (fun _ ↦ m)))
  have hσ : ∀ i, σ i ∈ M.carrier :=
    envCons_mem aleph1In_mem (envCons_mem hv (envCons_mem hB fun _ ↦ hm))
  refine ⟨fun V ρ ↦ Realize V φ ρ, σ, ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩, hσ,
    fun V _ hu R hr Z hz g hg d hd ↦ ?_⟩
  exact hφ V _ (envCons_mem hr (envCons_mem hz (envCons_mem hg
    (envCons_mem hd fun i ↦ hu (hσ i)))))

theorem followable (hv : v ∈ M.carrier) (hB : B ∈ M.carrier) (hm : m ∈ M.carrier) :
    Book.Rule.Followable (Instructions (M := M) v B m) := by
  let I := fsFrame M.carrier
  obtain ⟨Φ, σ, hΦ, hσ, h⟩ := formula hv hB hm
  obtain ⟨A, hA, ha⟩ := I.exists_definable_with_generic hΦ hσ
  constructor
  · refine ⟨fun Z d l F ↦ A d l F Z, hA.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0),
      fun b Z hZ F hF d hd ↦ (ha b.f b.mem b.func d hd F hF Z hZ).trans ?_⟩
    refine forall_congr' fun K ↦ forall_congr' fun hk ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hk).carrier := subset_genericExtension _ hk.one_mem
    have hg := genericSet_mem_genericExtension _ hk.toIsFilter
    exact h _ hs _ (I.eval_mem_ext hs hF hg) _ (I.eval_mem_ext hs hZ hg)
      _ hg _ (hs (trans aleph2In_mem hd))
  intro b Z hZ d hd
  have hc := b.hasCCC (ZFSet.mem_insert_of_mem _ hd)
  obtain ⟨F, hF, hf⟩ := I.exists_name_with_generic b.mem b.func hΦ hσ hd hc hZ
    fun K hk ↦ by
      have hs : M.carrier ⊆ (M.extend _ hk).carrier := subset_genericExtension _ hk.one_mem
      have hg := genericSet_mem_genericExtension _ hk.toIsFilter
      have hz := I.eval_mem_ext hs hZ hg
      have ha := hs (trans aleph2In_mem hd)
      obtain ⟨R, hr, hw, hr'⟩ := exists_rule (hs aleph1In_mem) (hs hv) (hs hB) (hs hm) ha hg hz
      exact ⟨R, hr, hw, (h _ hs _ hr _ hz _ hg _ ha).mpr hr'⟩
  refine ⟨F, hF, fun K hk ↦ ?_⟩
  have hs : M.carrier ⊆ (M.extend _ hk).carrier := subset_genericExtension _ hk.one_mem
  have hg := genericSet_mem_genericExtension _ hk.toIsFilter
  exact (h _ hs _ (I.eval_mem_ext hs hF hg) _ (I.eval_mem_ext hs hZ hg)
    _ hg _ (hs (trans aleph2In_mem hd))).mp (hf K hk)

end TopologyByExample.Forcing.DowCompacta
