/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Certificate
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Meeting
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Read

/-!
# From the lifted chain condition to the joint model

The proof adapts the finite-set poset construction in CoherentTree.Poset written by Claude
(Anthropic's AI model) under the direction of David R. MacIver.
This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0

open CoherentTree

variable (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)

local notation "κ" => aleph1In N.carrier
local notation "P" => b3SouslinTreePoset S hS hT
local notation "w" => ZFSet.omega

/-- The precise chain condition required of a lifted relation in the extension. -/
def ChainTest : Prop :=
  ∀ (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)
    {G : Set Z} (hg : IsGeneric (b3SouslinTreePoset S hS hT) G),
    Merging S → ∀ σ r f R, System N hS hT σ r f R → r ∈ G →
    ∀ A ∈ (N.extend _ hg).carrier, (∀ p ∈ A, p ⊆ Tokens (Sites S (aleph1In N.carrier) f r)) →
    (∀ p ∈ A, IsFiniteIn (N.extend _ hg).carrier p) →
    ¬ IsCountableIn (N.extend _ hg).carrier A →
      ∃ p ∈ A, ∃ q ∈ A, p ≠ q ∧ Respects (Sites S (aleph1In N.carrier) f r) R p q ∧
        Respects (Sites S (aleph1In N.carrier) f r) R q p

/-- Read the ground labels along the actual generic branch, choosing one
label at each index. The projection of a finite set of sites is finite. -/
theorem colours_of_labels {G : Set Z} (hg : IsGeneric P G)
    {σ r f R L : Z} (d : System N hS hT σ r f R) (hr : r ∈ G) (hl : L ∈ N.carrier)
    (ht : ∀ x ∈ Sites S κ f r, ∃ n ∈ w, ZFSet.pair x n ∈ L)
    (hfin : ∀ y ∈ Sites S κ f r, ∀ n ∈ w,
      {x | x ∈ Sites S κ f r ∧ ZFSet.pair x n ∈ L ∧ ZFSet.pair x y ∈ R}.Finite) :
    ∃ h ∈ (N.extend _ hg).carrier, Colours (N.extend _ hg).carrier w κ (val G σ) h := by
  classical
  let K := (N.extend _ hg).carrier
  let X := Sites S κ f r
  have hnk : N.carrier ⊆ K := subset_genericExtension _ hg.one_mem
  have hX : X ∈ K := hnk (sites_mem hS aleph1In_mem d.levels_mem (trans hS d.root))
  have hG : genericSet P G ∈ K := genericSet_mem_genericExtension _ hg.toIsFilter
  have hb := isBranch_of_isGeneric hS hT hg
  let D (a n : Z) := ∃ s ∈ genericSet P G, ∃ x ∈ X,
    x = ZFSet.pair s a ∧ ZFSet.pair x n ∈ L
  have hD : Definable2 K D :=
    (DefinablePred.bex_const trans hG (DefinablePred.bex_const trans hX
      ((Delta0Pred.isPair trans nonempty 1 2 0).toDefinable.and
        (Delta0Pred.pair_mem_const trans nonempty (hnk hl) 0 3).toDefinable))).of_iff
      fun _ _ ↦ Iff.rfl
  have hex (a) (ha : a ∈ κ) : ∃ n ∈ w, D a n := by
    obtain ⟨s, hs, hsa⟩ := exists_site hT hb hr d.levels ha
    obtain ⟨n, hn, h⟩ := ht _ hsa
    exact ⟨n, hn, s, (mem_genericSet hg.subset).mpr hs, _, hsa, rfl, h⟩
  obtain ⟨h, hh, hhf, hhd⟩ := Singular.select_rel (hnk aleph1In_mem) omega_mem hD hex
  refine ⟨h, hh, hhf, fun b hbk B _ hB n hn ↦ ?_⟩
  obtain ⟨t, htg, htb⟩ := exists_site hT hb hr d.levels hbk
  have hpr (x : Z) : ∃ a : Z, ∀ s b, x = ZFSet.pair s b → a = b := by
    by_cases h : ∃ s b, x = ZFSet.pair s b
    · obtain ⟨s, b, rfl⟩ := h
      exact ⟨b, fun _ _ h ↦ (ZFSet.pair_inj.mp h).2⟩
    exact ⟨∅, fun s b h' ↦ (h ⟨s, b, h'⟩).elim⟩
  choose pr hpr using hpr
  have hsmall : {a | a ∈ B ∧ ZFSet.pair a n ∈ h}.Finite := by
    apply ((hfin _ htb n hn).image pr).subset
    rintro a ⟨ha, han⟩
    obtain ⟨s, hs, _, hsa, rfl, hsn⟩ := hhd a n han
    exact ⟨_, ⟨hsa, hsn, (d.hits _ hg _ _ _ _ hsa htb htg _ hB).mpr
      ⟨hb.chain _ ((mem_genericSet hg.subset).mp hs) _ htg, ha⟩⟩, hpr _ _ _ rfl⟩
  obtain ⟨D, hd, hdf, he⟩ := CohenSymmetry.realise_finite (M := K) hsmall
    (fun a ha ↦ trans (hnk aleph1In_mem) (ZFSet.pair_mem_prod.mp (hhf.1 ha.2)).1)
  exact ⟨D, hd, (isFiniteIn_iff_exists_hasInjectionIn_omega hd).mp hdf,
    fun a ha h ↦ (he _).mpr ⟨ha, h⟩⟩

/-- Lift an admissible column name, apply the restricted Martin's axiom,
and read the finite-incidence colouring back in the extension. -/
theorem in_of_chainTest (hc : ChainTest) {G : Set Z} (hg : IsGeneric P G)
    (hm : Merging S) (hma : MartinAxiomFor N.carrier P) : In (N.extend _ hg).carrier := by
  unfold In
  rw [ccc_aleph1In_eq N P (b3SouslinTreePoset_hasCCC S hS hT) hg]
  rintro _ ⟨σ, hσ, hn, rfl⟩ ha
  obtain ⟨r, hr, f, R, d⟩ := exists_system N hS hT hg hσ hn ha
  have hx := sites_mem hS aleph1In_mem d.levels_mem (trans hS d.root)
  have ht : ThinIn (N.extend _ hg).carrier (poset hx d.rel_mem) :=
    thin_of_respects (subset_genericExtension _ hg.one_mem) (hc N hS hT hg hm σ r f R d hr)
  obtain ⟨L, hl, hL, hfin⟩ := labels N hS hT hm hg hma hx d.rel_mem (sites_small hS hT hx) ht
  exact colours_of_labels N hS hT hg d hr hl hL hfin

/-- The chain test is sufficient for the joint first-order certificate. -/
def ofChainTest (hc : ChainTest) : ConsistentWithZFC Principle :=
  ofExtension fun N _ hS hT _ hg ↦ in_of_chainTest N hS hT hc hg

end TopologyByExample.Forcing.Incidence
