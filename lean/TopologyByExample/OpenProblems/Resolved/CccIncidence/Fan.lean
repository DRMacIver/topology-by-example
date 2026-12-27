/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.HighSplitting.Select
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Souslin.Levels
public import TopologyByExample.Forcing.SouslinExtension.Sequences
public import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Choosing colours after deciding a row

For the colouring argument of Dow and Tall, *Normality versus paracompactness
in locally compact spaces*, Lemma 4.3, the ground model chooses a sequence
of successive zero extensions above each node. A one at the next split labels
the corresponding extension by a natural number. The sequence starts after
all relevant intersection tests have been decided.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RowEscape

open TransitiveModel CanjarIteration SouslinPair

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S q r E f : ZFSet.{u}}

/-- Every earlier entry of row a is decided at r. -/
def Settled (S E a r : ZFSet.{u}) : Prop :=
  ∀ i ∈ a, ZFSet.pair r (ZFSet.pair a i) ∈ E ∨
    ∀ y ∈ S, r ⊆ y → ZFSet.pair y (ZFSet.pair a i) ∉ E

/-- The next node extends the current one, taking the zero side. -/
def Step (w x y : ZFSet.{u}) : Prop :=
  x ⊆ y ∧ ∃ a ∈ w, ZFSet.IsFunc a (zfNat 2) x ∧ ZFSet.pair a (zfNat 0) ∈ y

/-- A sequence starting above a decision of the row indexed by the height of q. -/
def Fan (w S E q f : ZFSet.{u}) : Prop :=
  (∃ a ∈ w, ZFSet.IsFunc a (zfNat 2) q ∧
    ∃ r ∈ S, ZFSet.pair ∅ r ∈ f ∧ q ⊆ r ∧ Settled S E a r) ∧
  ∀ k ∈ ZFSet.omega, ∀ x ∈ S, ∀ y ∈ S, ZFSet.pair k x ∈ f →
    ZFSet.pair (insert k k) y ∈ f → Step w x y

/-- At position n take a one instead of the prescribed zero. -/
def Label (w S f n t : ZFSet.{u}) : Prop :=
  ∃ x ∈ S, ZFSet.pair n x ∈ f ∧ x ⊆ t ∧
    ∃ a ∈ w, ZFSet.IsFunc a (zfNat 2) x ∧ ZFSet.pair a (zfNat 1) ∈ t

/-- The model has the graph of a sequence for each node. -/
theorem fans (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) (hE : E ∈ M)
    (hm : ∀ p ∈ S, ∀ q ∈ S, p ⊆ q → ∀ z, ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) :
    ∃ d ∈ M, ZFSet.IsFunc S (funsIn M ZFSet.omega S) d ∧
      ∀ q f, ZFSet.pair q f ∈ d → Fan (aleph1In M) S E q f := by
  have h2 : zfNat.{u} 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)
  have h0 : zfNat.{u} 0 ∈ M := trans omega_mem (zfNat_mem_omega 0)
  have hD : Definable2 M (Fan (aleph1In M) S E) := by
    unfold Definable2 Fan Settled Step
    zfdef
  refine Singular.select_rel hS (funsIn_mem omega_mem hS) hD fun q hq ↦ ?_
  obtain ⟨a, ha, hqa⟩ := hT.1 q hq
  have haM := trans (aleph1In_mem (M := M)) ha
  have hP : Definable2 M (fun i r ↦ ZFSet.pair r (ZFSet.pair a i) ∈ E) := by
    unfold Definable2
    zfdef
  obtain ⟨r, hr, hqr, hs⟩ := hT.exists_settling hS haM
    (isCountableIn_of_mem_aleph1In ha) hP (fun _ _ y hy z hz hyz ↦ hm y hy z hz hyz _) hq
  have hR : Definable3 M (fun _ x y ↦ Step (aleph1In M) x y) := by
    unfold Definable3 Step
    zfdef
  obtain ⟨f, hf, hff, hfr, hstep⟩ := exists_sequence_of_definable hS hr hR fun _ _ x hx ↦ by
    have hy := hT.2.2.2.1 x hx (zfNat 0) (zfNat_mem_iff.mpr (by decide))
    obtain ⟨b, hb, hxb⟩ := hT.1 x hx
    rw [dom_eq_of_isFunc hxb] at hy
    exact ⟨_, hy, fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr h), b, hb, hxb, ZFSet.mem_insert _ _⟩
  refine ⟨f, (mem_funsIn omega_mem hS).mpr ⟨hf, hff⟩,
    ⟨a, ha, hqa, r, hr, ?_, hqr, hs⟩, fun k hk x _ y _ hx hy ↦ ?_⟩
  · rw [← hfr]
    exact pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ ZFSet.omega_zero)
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hx,
      ← apply_eq_of_mem (isFunction_of_isFunc hff) hy]
    exact hstep k hk

/-- The labels at distinct positions are incompatible. -/
theorem label_unique (hT : IsBinarySouslinTreeIn M S)
    (hf : ZFSet.IsFunc ZFSet.omega S f) (h : Fan (aleph1In M) S E q f)
    {n m t : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) (ht : t ∈ S)
    (hl : Label (aleph1In M) S f n t) (hl' : Label (aleph1In M) S f m t) : n = m := by
  have hv (j : ℕ) : apply f (zfNat j) ∈ S := apply_mem_codomain hf (zfNat_mem_omega j)
  have hp (j : ℕ) := pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega j)
  have hs (j : ℕ) : Step (aleph1In M) (apply f (zfNat j)) (apply f (zfNat (j+1))) :=
    h.2 _ (zfNat_mem_omega j) _ (hv j) _ (hv (j+1)) (hp j) (hp (j+1))
  have hmono {j k : ℕ} (hjk : j ≤ k) : apply f (zfNat j) ⊆ apply f (zfNat k) := by
    induction k, hjk using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ k _ ih => exact fun _ h ↦ (hs k).1 (ih h)
  have bad {j k : ℕ} (hjk : j < k) (hj : Label (aleph1In M) S f (zfNat j) t)
      (hk : Label (aleph1In M) S f (zfNat k) t) : False := by
    obtain ⟨x, -, hx, -, a, -, hxa, h1⟩ := hj
    obtain ⟨y, -, hy, hyt, -⟩ := hk
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hf) hx
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hf) hy
    obtain ⟨b, -, hxb, h0⟩ := (hs j).2
    obtain rfl := (dom_eq_of_isFunc hxb).symm.trans (dom_eq_of_isFunc hxa)
    obtain ⟨_, -, ht'⟩ := hT.1 t ht
    exact Nat.zero_ne_one (zfNat_injective ((isFunction_of_isFunc ht').2 _ _ _
      (hyt (hmono hjk h0)) h1))
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  rcases lt_trichotomy j k with hlt | rfl | hgt
  · exact (bad hlt hl hl').elim
  · rfl
  · exact (bad hgt hl' hl).elim

end TopologyByExample.Forcing.RowEscape
