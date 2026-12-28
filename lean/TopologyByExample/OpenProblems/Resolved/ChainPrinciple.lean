/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CohenTwoColumns
public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Layer018
import all TopologyByExample.Theorems.Consolidated.GeneralLayer025
import Mathlib.SetTheory.Cardinal.Regular

/-!
# The two-column principle together with continuum ℵ₂

Adding ℵ₂ Cohen reals to a model of GCH gives the two-column matrix principle of Juhász, Soukup
and Szentmiklóssy (*Combinatorial principles from adding Cohen reals*) and makes the continuum
equal to ℵ₂. Both statements hold in one model, so their conjunction is consistent. Enumerating
the subsets of ℕ in type ω₂ turns the index set of the principle into a set of ordinals which
are eventually large.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.OpenProblems.Resolved.OrdinalChains

open CompactHausdorff.Cohen Forcing Forcing.CohenSymmetry TransitiveModel

/-- The two-column principle of the Cohen model, together with 𝔠 = ℵ₂. -/
def CohenPrinciple : Prop :=
  Cardinal.continuum.{0} = Cardinal.aleph 2 ∧ CompactHausdorff.Cohen.Hypothesis

/-- Adding ℵ₂ Cohen reals to a countable transitive model of GCH gives a model of both parts. -/
noncomputable def cohenPrincipleConsistent : ConsistentWithZFC CohenPrinciple :=
  continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and cohenTwoColumnsConsistent <| by
    obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{0}
    obtain ⟨G, hG, _⟩ := exists_generic M (CohenSymmetry.Add M.carrier)
      (CohenSymmetry.Add M.carrier).one_mem_P
    exact ⟨M.extend (CohenSymmetry.Add M.carrier) hG,
      satisfies_continuumEqAleph2Sentence_iff.mpr (cohenPoset_aleph2_cardinal_axioms M hGCH hG).1,
      (cohenTwoColumnsSentence_iff _).mpr (hypothesis_extension M hGCH hG)⟩

/-- The index set of the principle maps to ω₂ so that the images are eventually above every
fixed ordinal. -/
theorem CohenPrinciple.exists_ordinals (h : CohenPrinciple) :
    ∃ (I : Type) (_ : LinearOrder I) (g : I → Ordinal.{0}), Nonempty I ∧
      (∀ (A B : I → Set ℕ) (L : Filter ℕ), L.NeBot →
        (∀ E : Set ℕ, (∀ i, ∃ j ≥ i, A j ⊆ E ∨ B j ⊆ E) → E ∈ L) →
        ∃ u : Set ℕ → I, ∀ F G : Finset (Set ℕ), Disjoint F G →
          ∃ n : ℕ, (∀ S ∈ F, n ∈ A (u S)) ∧ ∀ S ∈ G, n ∈ B (u S)) ∧
      (∀ i, g i < Ordinal.omega 2) ∧
      ∀ β < Ordinal.omega 2, ∃ i₀, ∀ i ≥ i₀, β < g i := by
  classical
  obtain ⟨hc, I, _, C, hC, ⟨e⟩, ht⟩ := h
  have hR : #(Set ℕ) = ℵ_ 2 := by rw [mk_set_nat, hc]
  have hsmall (i : I) : #(C i) < ℵ_ 2 := by
    rw [← hc, ← mk_set_nat]
    refine (cantor _).trans_le ?_
    rw [← mk_set]
    have hinj : Function.Injective fun s : Set (C i) ↦ e ⟨i, s⟩ := fun s t hst ↦
      eq_of_heq (Sigma.mk.inj (e.injective hst)).2
    exact mk_le_of_injective hinj
  obtain ⟨r, _, hr'⟩ := exists_ord_eq (Set ℕ)
  have hr := hr'
  rw [hR, ord_aleph] at hr
  have hmiss (i : I) : ∃ S, S ∉ C i := by
    by_contra! hall
    have : #(C i) = #(Set ℕ) := by rw [eq_univ_of_forall hall, mk_univ]
    exact (hsmall i).ne (this.trans hR)
  let g (i : I) : Ordinal.{0} := sInf (Ordinal.typein r '' {S | S ∉ C i})
  have hne (i : I) : (Ordinal.typein r '' {S | S ∉ C i}).Nonempty := Set.Nonempty.image _ (hmiss i)
  refine ⟨I, inferInstance, g, (hC ∅).nonempty, ht, fun i ↦ ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨S, -, hS⟩ := csInf_mem (hne i)
    change sInf _ < _
    rw [← hS, hr]
    exact Ordinal.typein_lt_type r S
  let Z : Set (Set ℕ) := {S | Ordinal.typein r S ≤ β}
  choose i hi using hC
  have hlt (a : Cardinal.{0}) : a < ℵ_ 2 ↔ a ≤ ℵ₁ := by
    rw [← one_add_one_eq_two, ← succ_aleph, Order.lt_succ_iff]
  have hZ : #Z ≤ ℵ₁ := by
    have hs : Order.succ β < Ordinal.type r :=
      hr ▸ (isSuccLimit_omega 2).succ_lt hβ
    obtain ⟨S₀, hS₀⟩ := Ordinal.typein_surj r hs
    rw [← hlt, ← hR]
    refine (mk_le_mk_of_subset (t := {S | r S S₀}) fun S hS ↦ ?_).trans_lt (card_typein_lt S₀ hr')
    exact (Ordinal.typein_lt_typein r).mp (hS₀ ▸ Order.lt_succ_iff.mpr hS)
  obtain ⟨i₀, h₀⟩ : ∃ i₀, ∀ S ∈ Z, i S ≤ i₀ := by
    by_contra! hno
    have hcov : (univ : Set (Set ℕ)) ⊆ ⋃ S : Z, C (i S) := by
      intro E _
      obtain ⟨S, hS, hlt⟩ := hno (i E)
      exact mem_iUnion.mpr ⟨⟨S, hS⟩, hi E _ hlt.le⟩
    have h1 := (mk_le_mk_of_subset hcov).trans (mk_iUnion_le _)
    have h2 : ⨆ S : Z, #(C (i S)) ≤ ℵ₁ := ciSup_le' fun S ↦ (hlt _).mp (hsmall _)
    have h3 := h1.trans ((mul_le_mul' hZ h2).trans (mul_eq_self aleph0_lt_aleph_one.le).le)
    rw [mk_univ, hR] at h3
    exact ((hlt _).mpr h3).false
  refine ⟨i₀, fun j hj ↦ ?_⟩
  obtain ⟨S, hS, he⟩ := csInf_mem (hne j)
  by_contra! hle
  exact hS (hi S j ((h₀ S (he.trans_le hle)).trans hj))

end TopologyByExample.OpenProblems.Resolved.OrdinalChains
