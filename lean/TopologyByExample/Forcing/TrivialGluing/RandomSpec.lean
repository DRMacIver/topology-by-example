/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Formula
public import TopologyByExample.Forcing.TrivialGluing.RandomTrees
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CreatureTower.Described
import TopologyByExample.Forcing.FSRandom.TreeSpec
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Examples.RandomModel
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.RandomExtension.PartitionReading
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Random forcing as an iterand

The poset of the binary trees of positive measure is described by one formula in all models which
contain `M`. The parameters are the set of the finite binary sequences and three relations in `M`:
restriction, prolongation by one digit, and the relation between natural numbers `k` and `n` and
sets of sequences of length `n` which have at least `2 ^ n / (k + 1)` members. So random forcing for
one real is available as an iterand of countable support iterations.

* `randomSpec`: the iteration of random forcing.
* `supplies_random`: the iterands are the posets `randomTrees`.
* `supplies_random_isPicIn`, `supplies_random_keepsEscape`, `supplies_random_separable`: their
  properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.ProperIteration
open Forcing.TrivialInPowerRows Forcing.BoundedQSet
open TopologyByExample.Forcing.RandomPartition (restrict_mem)
open TopologyByExample.Forcing (pair_pair_mem)

/-! ### The formula -/

/-- The set `T` is a pruned tree of positive measure, for the parameters below. -/
private def TreeOn (ρ : ℕ → ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  (∀ t ∈ T, t ∈ ρ 2) ∧ (∃ t ∈ T, t = t) ∧
    (∀ t ∈ T, ∀ s ∈ ρ 2, ZFSet.pair t s ∈ ρ 6 → s ∈ T) ∧ (∀ t ∈ T, ∃ v ∈ T, ZFSet.pair t v ∈ ρ 7) ∧
      ∃ k ∈ ρ 8, ∀ n ∈ ρ 8, ∃ A ∈ ρ 3, ZFSet.pair k (ZFSet.pair n A) ∈ ρ 4 ∧ ∀ s ∈ A, s ∈ T

/-- The formula for the order. -/
private def OrderOn (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  TreeOn ρ (ρ 0) ∧ TreeOn ρ (ρ 1) ∧ ρ 0 ⊆ ρ 1

private theorem pure_orderOn : PureFormula (OrderOn.{u}) := by
  unfold OrderOn TreeOn
  repeat' first
    | with_reducible exact (pair_pair_mem _ _ _ _).toPureFormula
    | with_reducible refine CanjarIteration.pure_bex _ ?_
    | with_reducible refine CanjarIteration.pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula

/-! ### The parameters -/

section Parameters

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The relation between a sequence and its restrictions. -/
private noncomputable def resSet : ZFSet.{u} :=
  ZFSet.pairSep (fun t s ↦ ∃ m ∈ ZFSet.omega, m ⊆ dom t ∧ s = restrict t m) rndBinSeqs rndBinSeqs

/-- The relation between a sequence and its prolongations by one digit. -/
private noncomputable def nextSet : ZFSet.{u} :=
  ZFSet.pairSep (fun t s ↦ ∃ b ∈ zfNat 2, s = insert (ZFSet.pair (dom t) b) t) rndBinSeqs rndBinSeqs

/-- The relation between `k`, `n` and the large sets of sequences of length `n`. -/
private noncomputable def largeSet : ZFSet.{u} :=
  ZFSet.pairSep (fun k y ↦ ∃ n ∈ ZFSet.omega, ∃ A ∈ powersetIn M rndBinSeqs, y = ZFSet.pair n A ∧
    ∃ L ∈ powersetIn M rndBinSeqs, (∀ s ∈ rndBinSeqs, s ∈ L ↔ dom s = n) ∧ A ⊆ L ∧
      HasInjectionIn M L (ZFSet.prod (insert k k) A)) ZFSet.omega
        (ZFSet.prod ZFSet.omega (powersetIn M rndBinSeqs))

private theorem resSet_mem : resSet ∈ M :=
  pairSep_mem (by zfdef) rndBinSeqs_mem rndBinSeqs_mem

private theorem nextSet_mem : nextSet ∈ M := by
  have h2 : zfNat.{u} 2 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  refine pairSep_mem ?_ rndBinSeqs_mem rndBinSeqs_mem
  zfdef

private theorem largeSet_mem : largeSet M ∈ M := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hi := PartitionForcing.definable_hasInjectionIn (V := M)
  have hS := powersetIn_mem hB
  refine pairSep_mem ?_ omega_mem (prod_mem omega_mem hS)
  zfdef [hi]
  exact .prod (CccPrecaliber.defTerm_insert (by zfdef) (by zfdef)) (by zfdef)

variable {M}

private theorem pair_mem_largeSet {k n : ℕ} {A : ZFSet.{u}} :
    ZFSet.pair (zfNat k) (ZFSet.pair (zfNat n) A) ∈ largeSet M ↔ A ∈ M ∧ A ⊆ rndLevel (zfNat n) ∧
      2 ^ n ≤ (k + 1) * (rndLevelSet A n).card := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have key (hA : A ∈ M) (hAL : A ⊆ rndLevel (zfNat n)) :
      HasInjectionIn M (rndLevel (zfNat n)) (ZFSet.prod (insert (zfNat k) (zfNat k)) A) ↔
        2 ^ n ≤ (k + 1) * (rndLevelSet A n).card := by
    have h := rnd_level_inj_iff hA k n
    rwa [show A ∩ rndLevel (zfNat n) = A from ZFSet.ext fun x ↦
      ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ ZFSet.mem_inter.mpr ⟨h, hAL h⟩⟩] at h
  constructor
  · intro h
    obtain ⟨k', -, y, -, he, n', -, A', hA, hy, L, hL, h1, h2, h3⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
    have hLB := ((mem_powersetIn hB).mp hL).2
    obtain rfl : L = rndLevel (zfNat n) := ZFSet.ext fun s ↦ by
      rw [rndLevel, ZFSet.mem_sep]
      exact ⟨fun h ↦ ⟨hLB h, (h1 s (hLB h)).mp h⟩, fun h ↦ (h1 s h.1).mpr h.2⟩
    have hAM := ((mem_powersetIn hB).mp hA).1
    exact ⟨hAM, h2, (key hAM h2).mp h3⟩
  · rintro ⟨hA, hAL, h⟩
    have hLB : rndLevel (zfNat.{u} n) ⊆ rndBinSeqs := ZFSet.sep_subset
    have hAp := (mem_powersetIn hB).mpr ⟨hA, fun x hx ↦ hLB (hAL hx)⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega k, _, ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega n, hAp⟩, rfl, _, zfNat_mem_omega n, A, hAp, rfl, _, (mem_powersetIn hB).mpr
        ⟨rndLevel_mem (zfNat_mem_omega n), hLB⟩, fun s hs ↦ by
          rw [rndLevel, ZFSet.mem_sep, and_iff_right hs], hAL, (key hA hAL).mpr h⟩

variable (M)

/-- The parameters of the formula. -/
private noncomputable def consts : ℕ → ZFSet.{u}
  | 2 => rndBinSeqs
  | 3 => powersetIn M rndBinSeqs
  | 4 => largeSet M
  | 6 => resSet
  | 7 => nextSet
  | _ => ZFSet.omega

private theorem consts_mem (i : ℕ) : consts M i ∈ M := by
  unfold consts
  split
  exacts [rndBinSeqs_mem, powersetIn_mem rndBinSeqs_mem, largeSet_mem M, resSet_mem M,
    nextSet_mem M, omega_mem]

/-- The members of a tree of a given length form a set in the small model. -/
private theorem level_mem (T : ZFSet.{u}) (n : ℕ) : T ∩ rndLevel (zfNat n) ∈ M := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  refine trans (b3FinSubsetsIn_mem hB) (finset_image_mem_b3FinSubsetsIn hB (rndLevelSet T n)
    rndOfFinBool (fun v _ ↦ mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, rndOfFinBool_isFunc v⟩)
      fun z ↦ ?_)
  rw [ZFSet.mem_inter, mem_rndLevel (zfNat_mem_omega n)]
  constructor
  · rintro ⟨hz, hf⟩
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool hf
    exact ⟨v, mem_rndLevelSet.mpr hz, rfl⟩
  · rintro ⟨v, hv, rfl⟩
    exact ⟨mem_rndLevelSet.mp hv, rndOfFinBool_isFunc v⟩

/-- The formula describes the conditions of random forcing. -/
private theorem treeOn_iff (N : Set ZFSet.{u}) [TransitiveModel N] {ρ : ℕ → ZFSet.{u}}
    (h2 : ρ 2 = rndBinSeqs) (h3 : ρ 3 = powersetIn M rndBinSeqs) (h4 : ρ 4 = largeSet M)
    (h6 : ρ 6 = resSet) (h7 : ρ 7 = nextSet) (h8 : ρ 8 = ZFSet.omega) {T : ZFSet.{u}}
    (hT : T ∈ N) : TreeOn ρ T ↔ T ∈ randomTreesP N := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  rw [mem_randomTreesP, and_iff_right hT, TreeOn, h2, h3, h4, h6, h7, h8]
  constructor
  · rintro ⟨h1, ⟨t, ht, -⟩, h2, h3, k, hk, h4⟩
    have hres : ∀ s ∈ T, ∀ m ∈ ZFSet.omega.{u}, m ⊆ dom s → restrict s m ∈ T := fun s hs m hm h ↦
      h2 s hs _ (restrict_mem (h1 s hs) hm h) (ZFSet.mem_pairSep.mpr
        ⟨s, h1 s hs, _, restrict_mem (h1 s hs) hm h, rfl, m, hm, h, rfl⟩)
    refine ⟨⟨⟨fun s hs ↦ h1 s hs, hres⟩, ?_, fun s hs ↦ ?_⟩, ?_⟩
    · have h := hres t ht ∅ ZFSet.omega_zero (ZFSet.empty_subset _)
      rwa [show restrict t ∅ = ∅ from (ZFSet.eq_empty _).mpr fun x hx ↦ by
        obtain ⟨-, y, hy, -⟩ := mem_restrict.mp hx
        exact ZFSet.notMem_empty y hy] at h
    · obtain ⟨v, hv, h⟩ := h3 s hs
      obtain ⟨s', -, v', -, he, b, hb, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨b, hb, h ▸ hv⟩
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      refine (rndMeas_pos_iff T).mpr ⟨k, fun n ↦ ?_⟩
      obtain ⟨A, -, h5, h6⟩ := h4 _ (zfNat_mem_omega n)
      refine (pair_mem_largeSet.mp h5).2.2.trans (Nat.mul_le_mul_left _ (Finset.card_le_card ?_))
      exact fun v hv ↦ mem_rndLevelSet.mpr (h6 _ (mem_rndLevelSet.mp hv))
  · rintro ⟨⟨⟨h1, h2⟩, h0, h3⟩, h4⟩
    obtain ⟨k, hk⟩ := (rndMeas_pos_iff T).mp h4
    refine ⟨fun t ht ↦ h1 ht, ⟨_, h0, rfl⟩, fun t ht s _ h ↦ ?_, fun t ht ↦ ?_, zfNat k,
      zfNat_mem_omega k, fun n hn ↦ ?_⟩
    · obtain ⟨t', -, s', -, he, m, hm, hmt, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h ▸ h2 _ ht m hm hmt
    · obtain ⟨b, hb, h⟩ := h3 t ht
      exact ⟨_, h, ZFSet.mem_pairSep.mpr ⟨t, h1 ht, _, h1 h, rfl, b, hb, rfl⟩⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hAM := level_mem M T n
      have hc : rndLevelSet (T ∩ rndLevel (zfNat n)) n = rndLevelSet T n := by
        ext v
        rw [mem_rndLevelSet, mem_rndLevelSet, ZFSet.mem_inter]
        exact and_iff_left (rndOfFinBool_mem_rndLevel v)
      exact ⟨_, (mem_powersetIn hB).mpr ⟨hAM, fun x hx ↦ h1 (ZFSet.mem_inter.mp hx).1⟩,
        pair_mem_largeSet.mpr ⟨hAM, fun x hx ↦ (ZFSet.mem_inter.mp hx).2, hc ▸ hk n⟩,
          fun s hs ↦ (ZFSet.mem_inter.mp hs).1⟩

/-- Random forcing for one real, given by a formula. -/
noncomputable def randomDescribed : Described M where
  form := OrderOn
  par := consts M
  X := rndBinSeqs
  one := rndBinSeqs
  pure := pure_orderOn
  par_mem := consts_mem M
  X_mem := rndBinSeqs_mem
  one_mem := rndBinSeqs_mem
  one_subset := fun _ h ↦ h
  poset := fun N _ _ _ _ _ _ ↦ randomTrees N
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ _ _ _ _ _ _ hp _ h ↦ randomTreesP_subset hp h
  form_iff := fun N _ _ _ _ _ _ σ hσ τ hτ ↦ by
    rw [randomTrees_le, OrderOn,
      treeOn_iff M N rfl rfl rfl rfl rfl rfl (T := assign _ _ _ _ _ 0) hσ,
      treeOn_iff M N rfl rfl rfl rfl rfl rfl (T := assign _ _ _ _ _ 1) hτ]
    exact Iff.rfl

theorem randomDescribed_X : (randomDescribed M).X = rndBinSeqs := by
  rfl

end Parameters

/-! ### The iteration -/

variable (M : CTM.{u})

/-- **The iteration of random forcing for one real.** -/
@[expose] noncomputable def randomSpec : CSIterSpec M (aleph2In M.carrier) :=
  letI := M.model
  (randomDescribed M.carrier).spec (b := ∅) (empty_mem _)

/-- The iterand is random forcing in the model of its stage. -/
theorem supplies_random : Supplies (randomSpec M) fun N Q ↦ Q = randomTrees N.carrier :=
  letI := M.model
  (randomDescribed M.carrier).supplies_spec _ fun _ _ _ _ _ _ ↦ rfl

/-- The iterands satisfy the isomorphism condition. -/
theorem supplies_random_isPicIn : Supplies (randomSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
  (supplies_random M).mono fun N _ h ↦ h ▸ isPicIn_randomTrees N

/-- The iterands preserve the rows used for escaping pairs. -/
theorem supplies_random_keepsEscape :
    Supplies (randomSpec M) fun N Q ↦ KeepsEscape N.carrier Q :=
  (supplies_random M).mono fun N _ h ↦ h ▸ keepsEscape_randomTrees N

/-- The iterands are separable. -/
theorem supplies_random_separable : Supplies (randomSpec M) Separable :=
  (supplies_random M).mono fun N _ h ↦ h ▸ separable_randomTrees N

end TopologyByExample.TrivialGluing
