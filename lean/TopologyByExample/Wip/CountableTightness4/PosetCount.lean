/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTightness.Poset
public import TopologyByExample.Wip.CountableTightness4.SmallCount
public import TopologyByExample.Forcing.SequentialModels.CodedOrder
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# The size of the poset of promises

Let the spaces and the closed sets be given by tables of small sets. Then each condition of the
poset of promises consists of a small set and of the fixed parameters. So the poset has at most as
many hereditary elements as there are small sets.

* `proms_small`: promises are small.
* `hasInjectionIn_code`: a poset whose conditions are pairs of a small set and of a fixed set.
* `Spaces.hasInjectionIn_code`: the statement for the poset of promises.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset NamedOrder
open PartitionForcing (small_mem small_of_subset small_pair small_trans aleph2_regular
  omega_mem_aleph2)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A c e f : ZFSet.{u}}

/-- The cardinal of a set injects into the set. -/
theorem cardIn_injects (hA : A ∈ V) : HasInjectionIn V (cardIn V A) A := by
  refine hasInjectionIn_of_not_exists_lt_card (cardIn_mem hA) (isCardinalIn_cardIn hA) hA ?_
  exact fun h ↦ ZFSet.mem_irrefl _
    ((cardIn_mem_iff hA (cardIn_mem hA) (isOrdinal_cardIn hA)).mpr h)

/-- Countable sets of small sets are small. -/
theorem ctbl_small {B : ZFSet.{u}} (hB : B ∈ V) (hs : B ⊆ PartitionForcing.Small V)
    (hc : c ∈ ctbl V B) : c ∈ PartitionForcing.Small V := by
  obtain ⟨hcV, hcB, hi⟩ := (mem_ctbl hB).mp hc
  exact small_of_subset hcV (hcB.trans hs) (hasInjectionIn_trans hcV omega_mem aleph1In_mem hi
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))

theorem cells_small (hX : X ⊆ PartitionForcing.Small V) :
    cells V X ⊆ PartitionForcing.Small V := fun z hz ↦ by
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
  exact small_pair (hX hi) (small_trans aleph1_small hx)

/-- Promises are small. -/
theorem proms_small (hX : X ∈ V) (hXs : X ⊆ PartitionForcing.Small V) :
    proms V X U A ⊆ PartitionForcing.Small V := by
  intro f hf
  obtain ⟨hfV, hfs, ⟨v, hv, hb⟩, -⟩ := (mem_proms hX).mp hf
  have h1 := aleph1In_mem (M := V)
  have hvV := trans (b3FinSubsetsIn_mem hX) hv
  obtain ⟨hvX, hvf⟩ := (mem_finSubsetsIn_iff hX).mp hv
  have hvs : v ∈ PartitionForcing.Small V := small_of_subset hvV (hvX.trans hXs)
    (hasInjectionIn_trans hvV omega_mem h1 (CccPrecaliber.isCountableIn_of_finite hvV hvf)
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))
  have hp := small_prod hvs (aleph1_small (V := V))
  have hpV := trans small_mem hp
  have hF : b3FinSubsetsIn V (ZFSet.prod v (aleph1In V)) ∈ PartitionForcing.Small V := by
    refine small_of_subset (b3FinSubsetsIn_mem hpV) (fun b hb ↦ ?_)
      (b3_hasInjectionIn_finSubsetsIn hpV h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
        (small_card_le hp))
    exact subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In
      (trans (b3FinSubsetsIn_mem hpV) hb) hp ((mem_finSubsetsIn_iff hpV).mp hb).1
  refine subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In hfV
    (small_prod aleph1_small hF) fun w hw ↦ ?_
  obtain ⟨z, hz, b, hbb, rfl⟩ := ZFSet.mem_prod.mp (hfs hw)
  exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_finSubsetsIn_iff hpV).mpr
    ⟨(hb z hz b hbb hw).1.1, ((mem_boxes hX).mp hbb).2⟩⟩

/-- **Posets whose conditions are pairs of a small set and of a fixed set.** If the fixed set is a
triple of sets of small sets, then the poset has at most as many hereditary elements as there are
small sets. -/
theorem hasInjectionIn_code (Q : ForcingPoset V) (hX : X ∈ V) (hU : U ∈ V) (hA : A ∈ V)
    (hXs : X ⊆ PartitionForcing.Small V) (hUs : U ⊆ PartitionForcing.Small V)
    (hAs : A ⊆ PartitionForcing.Small V)
    (hQ : Q.P ⊆ ZFSet.prod (PartitionForcing.Small V) {pars X U A}) :
    HasInjectionIn V (tc {code Q}) (PartitionForcing.Small V) := by
  have hS := small_mem (V := V)
  let κ := cardIn V (PartitionForcing.Small V)
  have hκ : κ ∈ V := cardIn_mem hS
  have hκc : IsCardinalIn V κ := isCardinalIn_cardIn hS
  have hSκ : HasInjectionIn V (PartitionForcing.Small V) κ := hasInjectionIn_cardIn hS
  have h1 := aleph1In_mem (M := V)
  have h1S : aleph1In V ⊆ PartitionForcing.Small V := fun _ h ↦ small_trans aleph1_small h
  have h2κ : aleph2In V ⊆ κ := by
    have hi : HasInjectionIn V (aleph2In V) κ := hasInjectionIn_trans aleph2In_mem hS hκ
      (hasInjectionIn_of_subset aleph2In_mem fun ξ hξ ↦
        ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In hξ) hSκ
    rcases hκc.1.mem_trichotomous (isOrdinal_aleph2In (M := V)) with h | h | h
    · exact (isCardinalIn_aleph2In.2 κ h hi).elim
    · exact h ▸ fun _ h ↦ h
    · exact hκc.1.isTransitive _ h
  let θ := cardSuccIn V κ
  have hθ : θ ∈ V := cardSuccIn_mem hκ
  obtain ⟨hr, hw⟩ : IsRegularCardinalIn V θ ∧ ZFSet.omega ∈ θ :=
    isRegularCardinalIn_cardSuccIn hκ hκc fun n hn ↦ h2κ (isOrdinal_aleph2In.isTransitive _
      omega_mem_aleph2 hn)
  have hκθ : κ ∈ θ := mem_cardSuccIn_of_isOrdinal hκ hκc.1
  have hsub : PartitionForcing.Small V ⊆ heredCardLtIn V θ := fun x hx ↦ by
    obtain ⟨hxV, μ, hμ, hi⟩ := (mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In).mp hx
    exact (mem_heredCardLtIn hθ hr.1).mpr ⟨hxV, μ, hr.1.1.isTransitive _ hκθ (h2κ hμ), hi⟩
  have hSm : PartitionForcing.Small V ∈ heredCardLtIn V θ :=
    mem_heredCardLtIn_of_subset hθ hr hw hS hsub ⟨κ, hκθ, hSκ⟩
  have hm {B : ZFSet.{u}} (hB : B ∈ V) (hs : B ⊆ PartitionForcing.Small V) :
      B ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hr.1 hB hSm hs
  have hp : pars X U A ∈ heredCardLtIn V θ := pair_mem_heredCardLtIn hθ hr hw (hm hX hXs)
    (pair_mem_heredCardLtIn hθ hr hw (hm hU hUs) (hm hA hAs))
  have hP : Q.P ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hr.1 Q.P_mem
    (prod_mem_heredCardLtIn hθ hr hw hSm (singleton_mem_heredCardLtIn hθ hr hw hp)) hQ
  have hle := subset_mem_heredCardLtIn_of_mem hθ hr.1 Q.le_mem
    (prod_mem_heredCardLtIn hθ hr hw hP hP) Q.le_subset
  have hn (n : ℕ) : zfNat.{u} n ∈ heredCardLtIn V θ :=
    heredCardLtIn_isTransitive hθ hr.1 _ (omega_mem_heredCardLtIn hθ hr.1 hw) (zfNat_mem_omega n)
  have hc : code Q ∈ heredCardLtIn V θ :=
    insert_mem_heredCardLtIn hθ hr hw (pair_mem_heredCardLtIn hθ hr hw (hn 0) hP)
      (insert_mem_heredCardLtIn hθ hr hw (pair_mem_heredCardLtIn hθ hr hw (hn 1) hle)
        (singleton_mem_heredCardLtIn hθ hr hw (pair_mem_heredCardLtIn hθ hr hw (hn 2)
          (heredCardLtIn_isTransitive hθ hr.1 _ hP Q.one_mem_P))))
  obtain ⟨hcV, μ, hμ, hi⟩ := (mem_heredCardLtIn hθ hr.1).mp
    (singleton_mem_heredCardLtIn hθ hr hw hc)
  exact hasInjectionIn_trans (tc_mem hcV) hκ hS (hasInjectionIn_trans (tc_mem hcV)
    (trans hθ hμ) hκ hi (hasInjectionIn_of_mem_cardSuccIn hκ hμ)) (cardIn_injects hS)

/-- **The size of the poset of promises.** -/
theorem Spaces.hasInjectionIn_code (S : Spaces V X U A) (hXs : X ⊆ PartitionForcing.Small V)
    (hUs : U ⊆ PartitionForcing.Small V) (hAs : A ⊆ PartitionForcing.Small V) :
    HasInjectionIn V (tc {code S.poset}) (PartitionForcing.Small V) := by
  have hX := S.index_mem
  refine SpacePromise.hasInjectionIn_code _ hX S.open_mem S.closed_mem hXs hUs hAs fun p hp ↦ ?_
  change p ∈ conds V X U A at hp
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  obtain ⟨s, hs, d, hd, rfl⟩ := ZFSet.mem_prod.mp ha
  obtain ⟨t, ht, Φ, hΦ, rfl⟩ := ZFSet.mem_prod.mp hd
  have hc := cells_mem hX
  exact ZFSet.pair_mem_prod.mpr ⟨small_pair (ctbl_small hc (cells_small hXs) hs) (small_pair
    (ctbl_small hc (cells_small hXs) ht) (ctbl_small S.proms_mem (proms_small hX hXs) hΦ)), hb⟩

end TopologyByExample.Forcing.SpacePromise
