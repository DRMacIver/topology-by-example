/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.FilledTowers.Dense
import TopologyByExample.Forcing.FilledTowers.Good

/-!
# Later permutations of the tower keep all earlier sets

A generic filter for a stage of the iteration contains normal conditions of large height with any
given finite set of promises. Hence each permutation of the tower follows every earlier one, from
some number on, on every set of natural numbers with a name in a given finite set of promises. The
permutations are onto.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}}
  {α γ δ p E L : ZFSet.{u}} {k : ℕ}

/-- Below each member of a generic filter there is a normal condition of large height in the
filter. -/
theorem exists_normal_mem (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) (hp : p ∈ K) (m : ℕ) :
    ∃ q ∈ K, (B.poset hα).Le q p ∧ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L q := by
  obtain ⟨Q, hQ, h⟩ := definable_normal ok hα m
  obtain ⟨q, hq, h', hqp⟩ := hK.meets_definable_denseBelow hp hQ fun r hr _ ↦ by
    obtain ⟨q, hq, hqr, -, hn⟩ := exists_normal_le ok ht hα
      (fun _ _ hT ↦ good ok ht hT) m hr
    exact ⟨q, hq, hqr, (h q hq).mpr hn⟩
  exact ⟨q, hq, hqp, (h q (hK.subset hq)).mp h'⟩

/-- The permutations of the iteration are onto. -/
theorem tow_surjective (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) (hγ : γ ∈ α) (hT : γ ∈ D.T) (x : ℕ) : ∃ i, tow D K γ i x := by
  obtain ⟨p, hp, hγp⟩ : ∃ p ∈ K, γ ∈ dom p := by
    have hγN := trans (B.index_mem hα) hγ
    obtain ⟨q, hq, h, -⟩ := hK.meets_definable_denseBelow hK.one_mem (Q := fun q ↦ γ ∈ dom q)
      (by zfdef) fun q hq _ ↦ by
        obtain ⟨r, hr, hrq, -, h⟩ := exists_larger ht hα hq (Set.finite_singleton γ)
          (Set.singleton_subset_iff.mpr hγ)
        exact ⟨r, hr, hrq, h γ rfl⟩
    exact ⟨q, hq, h⟩
  obtain ⟨q, hq, hqp, n, hn, L, hL⟩ := exists_normal_mem ok ht hα hK hp (x + 1)
  have hγq := dom_of_le hα hqp hγp
  obtain ⟨i, -, h⟩ := (hL.stem γ hγq hT).cut.exists_preimage (hL.stem γ hγq hT).toInj
    (show x < n by omega)
  exact ⟨i, hL.sub_tow hq hγq i x h⟩

/-- Promises can be added to a normal condition. -/
theorem exists_promises (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hp : p ∈ fsDomain N.carrier α) (hnp : NormalAt D k L p) (hE : E ∈ D.X)
    (hEp : ∀ ζ ν, ZFSet.pair ζ ν ∈ E → ζ ∈ dom p) :
    ∃ q ∈ fsDomain N.carrier α, NormalAt D k (L ∪ E) q ∧ (B.poset hα).Le q p ∧
      ∀ x, x ∈ dom q ↔ x ∈ dom p := by
  obtain ⟨-, hf, hs, ha⟩ := cond_spec hα hp
  obtain ⟨q, hq, hd, hnq, hst, hfr⟩ := exists_normal ok hα (S := {γ | γ ∈ dom p}) hf
    (fun _ h ↦ hs h) hnp.prev (fun γ ↦ D.st γ (apply p γ)) hnp.stem (fun γ ↦ apply p γ)
    (fun γ hγ _ ↦ (ha γ hγ).1) (ok.union L hnp.mem E hE) fun ζ ν hx ↦
      (ZFSet.mem_union.mp hx).elim (hnp.level ζ ν) (hEp ζ ν)
  exact ⟨q, hq, hnq, (below_of_same ok ht hα (fun _ _ _ _ hT ↦ good ok ht hT) hq hnq hnp
    (fun x hx ↦ (hd x).mpr hx) (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) hst hfr).le ht hα hq hp,
    hd⟩

/-- A generic filter contains normal conditions of large height with given promises. -/
theorem exists_normal_promises (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) (hγ : γ ∈ α) (hT : γ ∈ D.T) (hδ : δ ∈ α) (hE : E ∈ D.X)
    (hEγ : low E γ = E) (m : ℕ) :
    ∃ q ∈ K, γ ∈ dom q ∧ δ ∈ dom q ∧ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L q ∧ E ⊆ L := by
  classical
  obtain ⟨Q, hQ, h⟩ := definable_normal ok hα m
  have hγN := trans (B.index_mem hα) hγ
  have hδN := trans (B.index_mem hα) hδ
  have hEN := trans ok.X_mem hE
  have hDE := ok.E_mem
  have hW : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hlev : {ζ | ∃ ν, ZFSet.pair ζ ν ∈ E}.Finite := by
    refine ((ok.finite E hE).image (fun x ↦ if h : ∃ ζ ν, x = ZFSet.pair ζ ν then h.choose
      else x)).subset fun ζ ⟨ν, hx⟩ ↦ ⟨_, hx, ?_⟩
    have h : ∃ ζ' ν', ZFSet.pair ζ ν = ZFSet.pair ζ' ν' := ⟨ζ, ν, rfl⟩
    exact (dite_eq_left h).trans (ZFSet.pair_inj.mp h.choose_spec.choose_spec).1.symm
  have hγα := B.subset_of_mem hα hγ
  obtain ⟨q, hq, ⟨h1, hδq, a, ha, haq, h2⟩, -⟩ := hK.meets_definable_denseBelow hK.one_mem
    (Q := fun q ↦ Q q ∧ δ ∈ dom q ∧ ∃ a ∈ aleph1In N.carrier, ZFSet.pair γ a ∈ q ∧
      ∀ x ∈ E, ZFSet.pair γ (ZFSet.pair a x) ∈ D.E) (by zfdef [hQ]) fun p hp _ ↦ by
    obtain ⟨p₁, hp₁, h1, -, hS⟩ := exists_larger ht hα hp ((hlev.insert δ).insert γ) (by
      rintro ζ (rfl | rfl | ⟨ν, hx⟩)
      · exact hγ
      · exact hδ
      · exact hγα (pair_mem_low.mp (hEγ.symm ▸ hx)).2)
    obtain ⟨p₂, hp₂, h2, hd, k, hk, L, hL⟩ := exists_normal_le ok ht hα
      (fun _ _ hT ↦ good ok ht hT) m hp₁
    obtain ⟨q, hq, hqn, hqp, hqd⟩ := exists_promises ok ht hα hp₂ hL hE
      fun ζ ν hx ↦ hd (hS ζ (.inr (.inr ⟨ν, hx⟩)))
    have hγq := (hqd γ).mpr (hd (hS γ (.inl rfl)))
    obtain ⟨h3, h4⟩ := (cond_spec hα hq).2.2.2 γ hγq
    refine ⟨q, hq, (B.poset hα).le_trans hqp ((B.poset hα).le_trans h2 h1),
      (h q hq).mpr ⟨k, hk, _, hqn⟩, (hqd δ).mpr (hd (hS δ (.inr (.inl rfl)))), _, h3, h4,
      fun x hx ↦ ?_⟩
    have h5 : x ∈ D.pr γ (apply q γ) := by
      rw [hqn.prom γ hγq hT]
      have hx' := hEγ.symm ▸ hx
      obtain ⟨-, ζ, hζ, ν, rfl⟩ := ZFSet.mem_sep.mp hx'
      exact pair_mem_low.mpr ⟨ZFSet.mem_union.mpr (.inr hx), hζ⟩
    exact (ZFSet.mem_sep.mp h5).2
  have hqd := hK.subset hq
  obtain ⟨n, hn, L, hL⟩ := (h q hqd).mp h1
  have hγq : γ ∈ dom q := mem_dom.mpr ⟨a, haq⟩
  refine ⟨q, hq, hγq, hδq, n, hn, L, hL, fun x hx ↦ ?_⟩
  have h5 : x ∈ D.pr γ (apply q γ) := by
    rw [apply_eq_of_mem (cond_spec hα hqd).1 haq]
    exact ZFSet.mem_sep.mpr ⟨ok.sub _ _ _ (h2 x hx), h2 x hx⟩
  exact low_subset (hL.prom γ hγq hT ▸ h5)

/-- The permutations of the tower are injective. -/
theorem tow_inj (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) (hγ : γ ∈ α) (hT : γ ∈ D.T) : Inj (tow D K γ) :=
  inj_tow ok ht hα (fun _ _ hT ↦ good ok ht hT) hK hγ hT

/-- The permutations of the tower have arbitrarily large cuts. -/
theorem exists_cut (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) (hγ : γ ∈ α) (hT : γ ∈ D.T) (m : ℕ) :
    ∃ n, m ≤ n ∧ Cut (tow D K γ) n := by
  obtain ⟨q, hq, hd, -, n, hn, L, hL, -⟩ := exists_normal_promises ok ht hα hK hγ hT hγ ok.empty
    ((ZFSet.eq_empty _).mpr fun x hx ↦ ZFSet.notMem_empty x (low_subset hx)) m
  exact ⟨n, hn, hL.cut_tow hq hd hT⟩

/-- From some number on, a permutation of the tower keeps the promises in a given finite set, and
the number can be taken to be a large cut of two permutations. -/
theorem exists_follows (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) (hγ : γ ∈ α) (hT : γ ∈ D.T) (hδ : δ ∈ α) (hδT : δ ∈ D.T)
    (hE : E ∈ D.X) (hEγ : low E γ = E) (m : ℕ) :
    ∃ n, m ≤ n ∧ Cut (tow D K γ) n ∧ Cut (tow D K δ) n ∧ ∀ ζ ν, ZFSet.pair ζ ν ∈ E →
      Cut (tow D K ζ) n ∧ Follows n (tow D K γ) (tow D K ζ) (ev K ν) := by
  obtain ⟨q, hq, hd, hd', n, hn, L, hL, hEL⟩ :=
    exists_normal_promises ok ht hα hK hγ hT hδ hE hEγ m
  exact ⟨n, hn, hL.cut_tow hq hd hT, hL.cut_tow hq hd' hδT, fun ζ ν hx ↦
    ⟨hL.cut_tow hq (hL.level ζ ν (hEL hx)) (ok.level E hE ζ ν hx),
    hL.follows ok ht hα (fun _ _ hT ↦ good ok ht hT) hK hq hd hT (hEL hx)
      (.inl (pair_mem_low.mp (hEγ.symm ▸ hx)).2)⟩⟩

end TopologyByExample.Forcing.MixedTower
