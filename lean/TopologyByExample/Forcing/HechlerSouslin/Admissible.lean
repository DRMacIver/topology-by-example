/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
public import TopologyByExample.Forcing.Poset.Meets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Orders with countable traces and a ccc product with a Souslin tree

Fix a Souslin tree `S`. A preorder on `ω₁` with greatest element `∅` is admissible if its product
with `S` is ccc and it has countable traces. The chain condition for the product is stated for
indexed families (`HechlerSouslin.Linked`), so that admissibility is a first-order property which
passes to smaller models with the same `ω₁`. The statements about this chain condition hold for
every poset whose conditions are compatible if and only if a condition contains both.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

namespace HechlerSouslin

/-- In each family of pairs of a member of `O` and a node of `S` whose index set is unbounded in `O`
there are pairs with different indices and a common extension. -/
@[expose] def Linked (T : Set ZFSet.{u}) (S O R : ZFSet.{u}) : Prop :=
  ∀ W ∈ T, (∀ γ ∈ O, ∃ ξ ∈ O, γ ∈ ξ ∧ ∃ η ∈ O, ∃ s ∈ S,
      ZFSet.pair ξ (ZFSet.pair η s) ∈ W) →
    ∃ ξ ∈ O, ∃ ξ' ∈ O, ξ ≠ ξ' ∧ ∃ η ∈ O, ∃ η' ∈ O, ∃ s ∈ S, ∃ s' ∈ S,
      ZFSet.pair ξ (ZFSet.pair η s) ∈ W ∧ ZFSet.pair ξ' (ZFSet.pair η' s') ∈ W ∧
        Meets O R η η' ∧ ∃ t ∈ S, s ⊆ t ∧ s' ⊆ t

/-- A preorder on `O` with greatest element `∅`, bounded antichains, countable traces, and a ccc
product with `S`. -/
structure Admissible (T : Set ZFSet.{u}) (S O R : ZFSet.{u}) : Prop
    extends BoundedPreorder T O R where
  linked : Linked T S O R
  traces : CountableTraces O R

/-- Admissibility as a property of assignments: the relation, its field, and the tree. -/
@[expose] def Adm (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Admissible T (ρ 2) (ρ 1) (ρ 0)

/-- Admissibility is a first-order property. -/
theorem pureFormula_adm : PureFormula (Adm.{u}) := by
  have htriple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ x) (ZFSet.pair (ρ p) (ρ e)) ∈ ρ i) :=
    (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
      (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
        ⟨fun ⟨q, _, he, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at he h
          rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  -- `W` is `0`, then `R, O, S`
  have h5 := (PureDelta0.ball 2 (PureDelta0.bex 3 ((PureDelta0.mem 1 0).and (PureDelta0.bex 4
    (PureDelta0.bex 6 (htriple 4 2 1 0)))))).imp (PureDelta0.bex 2 (PureDelta0.bex 3
      ((PureDelta0.eq 1 0).not.and (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7
        (PureDelta0.bex 8 ((htriple 6 5 3 1).and ((htriple 6 4 2 0).and
          ((pureDelta0_meets 8 7 3 2).and (PureDelta0.bex 9 ((PureDelta0.subset 2 0).and
            (PureDelta0.subset 1 0)))))))))))))
  exact ((pureFormula_boundedPreorder' 0 1).and (h5.toPureFormula.all.and
    (pureDelta0_countableTraces 1 0).toPureFormula)).of_iff fun _ _ _ _ ↦
      ⟨fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩, fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩⟩

/-- Admissibility passes to smaller models. -/
theorem Admissible.anti {T T' : Set ZFSet.{u}} (hs : T ⊆ T') {S O R : ZFSet.{u}}
    (h : Admissible T' S O R) : Admissible T S O R :=
  ⟨h.toBoundedPreorder.anti hs, fun W hW ↦ h.linked W (hs hW), h.traces⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}} {hS : S ∈ N}
  {hT : IsBinarySouslinTreeIn N S}

theorem tree_compat {s s' : ZFSet.{u}} (hs : s ∈ S) (hs' : s' ∈ S) :
    (souslinTreePoset S hS hT).Compat s s' ↔ ∃ t ∈ S, s ⊆ t ∧ s' ⊆ t := by
  have hle := @souslinTreePoset_le_iff N _ S hS hT
  exact ⟨fun ⟨t, _, h, h'⟩ ↦ ⟨t, (hle.mp h).1, (hle.mp h).2.2, (hle.mp h').2.2⟩,
    fun ⟨t, ht, h, h'⟩ ↦ ⟨t, ht, hle.mpr ⟨ht, hs, h⟩, hle.mpr ⟨ht, hs', h'⟩⟩⟩

/-- An order on `ω₁` which is linked to the tree has a ccc product with it. -/
theorem Linked.prod_hasCCC {Q T : ForcingPoset N} (hQP : Q.P = aleph1In N) (hTP : T.P = S)
    (hTc : ∀ s ∈ S, ∀ s' ∈ S, (∃ t ∈ S, s ⊆ t ∧ s' ⊆ t) → T.Compat s s')
    (h : Linked N S (aleph1In N) Q.le) : HasCCC N (prodPoset Q T) := by
  intro A hA hAa
  by_contra hu
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have hAs {a : ZFSet.{u}} (ha : a ∈ A) : ∃ η ∈ aleph1In N, ∃ s ∈ S, a = ZFSet.pair η s := by
    have := ZFSet.mem_prod.mp (show a ∈ ZFSet.prod Q.P T.P from hAa.1 ha)
    rwa [hQP, hTP] at this
  obtain ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', s, hs, s', hs', h1, h2, ⟨ρ, hρ, h3, h4⟩, ht⟩ :=
    h i hi fun γ hγ ↦ by
      have hs := isLimitOrdinal_aleph1In.2.2 γ hγ
      obtain ⟨a, ha, -⟩ := hif.2 _ hs
      obtain ⟨η, hη, s, hs', rfl⟩ := hAs (ZFSet.pair_mem_prod.mp (hif.1 ha)).2
      exact ⟨_, hs, ZFSet.mem_insert _ _, η, hη, s, hs', ha⟩
  obtain ⟨t, htP, h5, h6⟩ := hTc s hs s' hs' ht
  have ha := (ZFSet.pair_mem_prod.mp (hif.1 h1)).2
  have ha' := (ZFSet.pair_mem_prod.mp (hif.1 h2)).2
  refine hAa.2 _ ha _ ha' (fun he ↦ hne (hii ξ hξ ξ' hξ' _ ha h1 (he ▸ h2))) ?_
  exact ⟨ZFSet.pair ρ t, ZFSet.pair_mem_prod.mpr ⟨hQP ▸ hρ, htP⟩,
    prodPoset_le_iff_mem.mpr ⟨hQP ▸ hρ, htP, hQP ▸ hη, hTP ▸ hs, h3, h5⟩,
    prodPoset_le_iff_mem.mpr ⟨hQP ▸ hρ, htP, hQP ▸ hη', hTP ▸ hs', h4, h6⟩⟩

/-- The order on `ω₁` induced by a map onto a poset with a ccc product with `T` is linked to the
set of conditions of `T`. -/
theorem linked_of_prod {Q T : ForcingPoset N} (hQ : HasCCC N (prodPoset Q T)) (hTP : T.P = S)
    (hTc : ∀ s ∈ S, ∀ s' ∈ S, T.Compat s s' → ∃ t ∈ S, s ⊆ t ∧ s' ⊆ t)
    {π l : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Linked N S (aleph1In N) l := by
  intro W hW hu
  subst hTP
  have h1 := aleph1In_mem (M := N)
  have hT := T.P_mem
  have hP {η : ZFSet.{u}} (hη : η ∈ aleph1In N) := apply_mem_codomain hπf hη
  obtain ⟨ξ, hξ, ξ', hξ', hne, _, -, _, -, ⟨η, hη, s, hs, rfl, hW1⟩, ⟨η', hη', s', hs', rfl, hW2⟩,
    hc⟩ := hQ.exists_compat (R := fun ξ z ↦ ∃ η ∈ aleph1In N, ∃ s ∈ T.P,
      z = ZFSet.pair (apply π η) s ∧ ZFSet.pair ξ (ZFSet.pair η s) ∈ W) (by zfdef) fun γ hγ ↦ by
      obtain ⟨ξ, hξ, hγξ, η, hη, s, hs, h⟩ := hu γ hγ
      exact ⟨ξ, hξ, hγξ, _, ZFSet.pair_mem_prod.mpr ⟨hP hη, hs⟩, η, hη, s, hs, rfl, h⟩
  obtain ⟨⟨r, hr, h1, h2⟩, h⟩ := (prodPoset_compat_iff (hP hη) hs (hP hη') hs').mp hc
  obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
  exact ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', s, hs, s', hs', hW1, hW2,
    ⟨ρ, hρ, (hl ρ hρ η hη).mpr h1, (hl ρ hρ η' hη').mpr h2⟩, hTc s hs s' hs' h⟩

/-- The full relation is linked to the set of conditions of each ccc poset. -/
theorem linked_full {T : ForcingPoset N} (hT : HasCCC N T)
    (hTc : ∀ s ∈ T.P, ∀ s' ∈ T.P, T.Compat s s' → ∃ t ∈ T.P, s ⊆ t ∧ s' ⊆ t) :
    Linked N T.P (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) := by
  intro W hW hu
  have h1 := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨ξ, hξ, ξ', hξ', hne, s, hs, s', hs', ⟨η, hη, hW1⟩, ⟨η', hη', hW2⟩, hc⟩ :=
    hT.exists_compat (R := fun ξ s ↦ ∃ η ∈ aleph1In N, ZFSet.pair ξ (ZFSet.pair η s) ∈ W)
      (by zfdef) fun γ hγ ↦ by
        obtain ⟨ξ, hξ, hγξ, η, hη, s, hs, h⟩ := hu γ hγ
        exact ⟨ξ, hξ, hγξ, s, hs, η, hη, h⟩
  exact ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', s, hs, s', hs', hW1, hW2, ⟨∅, h0,
    ZFSet.pair_mem_prod.mpr ⟨h0, hη⟩, ZFSet.pair_mem_prod.mpr ⟨h0, hη'⟩⟩, hTc s hs s' hs' hc⟩

/-- The order on `ω₁` induced by a map onto a poset with a ccc product with the tree is linked to
the tree. -/
theorem linked_of_prod_hasCCC {Q : ForcingPoset N}
    (hQ : HasCCC N (prodPoset Q (souslinTreePoset S hS hT))) {π l : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Linked N S (aleph1In N) l :=
  linked_of_prod hQ rfl (fun _ hs _ hs' ↦ (tree_compat hs hs').mp) hπ hπf hπs hl

/-- The order on `ω₁` induced by a map onto a poset with countable traces and a ccc product with
the tree is admissible. -/
theorem admissible_of_poset {Q : ForcingPoset N}
    (hQ : HasCCC N (prodPoset Q (souslinTreePoset S hS hT))) (hQt : HasCountableTraces N Q)
    {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Admissible N S (aleph1In N) l :=
  ⟨boundedPreorder_of_map (hasCCC_of_prod hQ) hπ hπf hπ0 hπs hl,
    linked_of_prod_hasCCC hQ hπ hπf hπs hl, hQt.pullback hπ hπf hπs hl⟩

/-- The full relation is admissible. -/
theorem admissible_full (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S) :
    Admissible N S (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) :=
  ⟨boundedPreorder_prod (omega_subset_aleph1In ZFSet.omega_zero),
    linked_full (souslinTreePoset_hasCCC S hS hT) fun _ hs _ hs' ↦ (tree_compat hs hs').mp,
    countableTraces_full⟩

/-- Linked sets are described by a formula. -/
theorem pureFormula_linked : PureFormula.{u} (fun N ρ ↦ Linked N (ρ 2) (ρ 1) (ρ 0)) := by
  have htriple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ x) (ZFSet.pair (ρ p) (ρ e)) ∈ ρ i) :=
    (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
      (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
        ⟨fun ⟨q, _, he, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at he h
          rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  have h := (PureDelta0.ball 2 (PureDelta0.bex 3 ((PureDelta0.mem 1 0).and (PureDelta0.bex 4
    (PureDelta0.bex 6 (htriple 4 2 1 0)))))).imp (PureDelta0.bex 2 (PureDelta0.bex 3
      ((PureDelta0.eq 1 0).not.and (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7
        (PureDelta0.bex 8 ((htriple 6 5 3 1).and ((htriple 6 4 2 0).and
          ((pureDelta0_meets 8 7 3 2).and (PureDelta0.bex 9 ((PureDelta0.subset 2 0).and
            (PureDelta0.subset 1 0)))))))))))))
  exact h.toPureFormula.all

end HechlerSouslin

end TopologyByExample.Forcing
