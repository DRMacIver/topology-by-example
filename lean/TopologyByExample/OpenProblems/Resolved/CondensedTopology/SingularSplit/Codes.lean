/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Symmetry
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitRead

/-!
# Coded witnesses for countable cofinality of open splitting

The upper bound uses the existing Cantor-space splitting codes. For the
lower bound, closed sets are coded by basic open sets covering their
complement. This formulation can be used both in a generic extension and
in the ambient universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel Forcing.CantorTree Forcing.UniverseCode
open Filter Set
open Cardinal hiding univ

/-- Two binary sequences disagree precisely at one position. -/
def Changes (n x y : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, (apply y i = apply x i ↔ i ≠ n)

/-- The point avoids the open set coded by K. -/
def Avoids (K x : ZFSet.{u}) : Prop := ∀ s ∈ K, ¬ s ⊆ x

/-- A common point witnesses quietness for all members of A. -/
def QuietAt (V : Set ZFSet.{u}) [TransitiveModel V] (A x : ZFSet.{u}) : Prop :=
  ∀ K ∈ A, Avoids K x → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
    ∃ y ∈ cantorRealsIn V, Changes n x y ∧ Avoids K y

/-- The lower bound in the model, phrased using only single-bit changes. -/
def QuietIn (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, A ⊆ powersetIn V rndBinSeqs → ¬ HasInjectionIn V κ A →
    ∃ x ∈ cantorRealsIn V, QuietAt V A x

/-- In any transitive model containing the orbit of the chosen real,
the fixed open codes satisfy the required lower-bound test. -/
theorem Symmetries.quiet {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {P : ForcingPoset V} (S : Symmetries P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {A x : ZFSet.{u}} (hxm : x ∈ V) (hxn : IsName P.P x)
    (horbit : ∀ n, val G ((S.move n).autName x) ∈ cantorRealsIn W)
    (hflip : ∀ n, Changes (zfNat n) (val G x) (val G ((S.move n).autName x)))
    (hold : ∀ K ∈ A, ∃ σ ∈ V, IsName P.P σ ∧ val G σ = K ∧
      ∀ n, val G ((S.move n).autName σ) = val G σ) :
    QuietAt W A (val G x) := by
  intro K hK ha
  obtain ⟨σ, hσ, hσn, rfl, hfixed⟩ := hold K hK
  obtain ⟨k, hk⟩ := eventually_atTop.1 (S.eventual_avoidance hG hxm hxn hσ hσn hfixed ha)
  refine ⟨_, zfNat_mem_omega k, fun j hj hkj ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.1 hj
  exact ⟨_, horbit n, hflip n, hk n (zfNat_mem_iff.1 hkj).le⟩

private def holes (F : Set C) : ZFSet.{0} :=
  ZFSet.sep (fun s ↦ basic s ⊆ Fᶜ) rndBinSeqs

private theorem avoids_holes {F : Set C} (hf : IsClosed F) (x : C) :
    Avoids (holes F) (cantor.enc x) ↔ x ∈ F := by
  constructor
  · intro h
    by_contra hx
    obtain ⟨n, hn⟩ := exists_initial hf.isOpen_compl hx
    exact h _ (ZFSet.mem_sep.mpr ⟨initial_mem x n, hn⟩)
      (fun _ ht ↦ (mem_restrict.mp ht).1)
  intro hx s hs hsub
  exact (ZFSet.mem_sep.mp hs).2 hsub hx

private theorem changes_eq {x y : C} {n : ℕ}
    (h : Changes (zfNat n) (cantor.enc x) (cantor.enc y)) : y = flipAt x n := by
  funext i
  have he := h _ (zfNat_mem_omega i)
  change (apply (nat.graph alphabet y) (nat.enc i) =
    apply (nat.graph alphabet x) (nat.enc i) ↔ zfNat i ≠ zfNat n) at he
  rw [nat.apply_graph, nat.apply_graph, alphabet.inj.eq_iff, Ne, zfNat_injective.eq_iff] at he
  by_cases hi : i = n
  · have hne : y i ≠ x i := fun h ↦ he.mp h hi
    simp only [flipAt, ite_eq_left hi]
    cases hx : x i <;> cases hy : y i <;> simp_all
  simp [flipAt, hi, he.mpr hi]

/-- The model assertion in the full universe supplies the required
quiet sequence for each smaller family of closed sets. -/
theorem QuietIn.read {κ : ZFSet.{0}} (h : QuietIn univ κ) : QuietFlips (ZFSet.card κ) := by
  intro B hcard hclosed
  let A := ZFSet.range (fun F : B ↦ holes F.val)
  have hA : A ⊆ powersetIn univ rndBinSeqs := by
    intro K hK
    obtain ⟨F, rfl⟩ := ZFSet.mem_range.mp hK
    exact mem_powersetIn_univ.2 ZFSet.sep_subset
  have hsmall : ¬ HasInjectionIn univ κ A := by
    rw [hasInjectionIn_univ_iff, not_le]
    have hle : ZFSet.card A ≤ #B := by
      simpa only [lift_id] using
        (ZFSet.lift_card_range_le (f := fun F : B ↦ holes F.val))
    exact hle.trans_lt hcard
  obtain ⟨x, hx, hq⟩ := h A (mem_univ _) hA hsmall
  obtain ⟨x, rfl⟩ := (cantor.mem_iff x).1 hx
  refine ⟨x, fun F hF hxF ↦ ?_⟩
  have hf := hclosed F hF
  obtain ⟨m, hm, ht⟩ := hq (holes F) (ZFSet.mem_range.mpr ⟨⟨F, hF⟩, rfl⟩)
    ((avoids_holes hf x).2 hxF)
  obtain ⟨k, rfl⟩ := mem_omega_iff.1 hm
  filter_upwards [eventually_gt_atTop k] with j hj
  obtain ⟨y, hy, hc, ha⟩ := ht _ (zfNat_mem_omega j) (zfNat_mem_iff.2 hj)
  obtain ⟨y, rfl⟩ := (cantor.mem_iff y).1 hy
  rw [← changes_eq hc]
  exact (avoids_holes hf y).1 ha

/-- The cardinal code has a strictly cofinal sequence of type ω. -/
def CountableCofinalityIn (V : Set ZFSet.{u}) (κ f : ZFSet.{u}) : Prop :=
  IsCardinalIn V κ ∧ ZFSet.IsFunc ZFSet.omega κ f ∧
    ∀ i ∈ κ, ∃ n ∈ ZFSet.omega, i ∈ apply f n

private theorem cardinal_eq {κ : ZFSet.{0}} (hc : IsCardinalIn univ κ) :
    κ = (ZFSet.card κ).ord.toZFSet := by
  have he : κ.rank.card = ZFSet.card κ := by
    rw [← Ordinal.card_toZFSet, hc.1.toZFSet_rank_eq]
  have hle : (ZFSet.card κ).ord ≤ κ.rank := he ▸ Cardinal.ord_card_le κ.rank
  have heq : κ.rank = (ZFSet.card κ).ord := by
    refine le_antisymm (le_of_not_gt fun hlt ↦ ?_) hle
    have hm := Ordinal.toZFSet_mem_toZFSet_iff.2 hlt
    rw [hc.1.toZFSet_rank_eq] at hm
    exact hc.2 _ hm (hasInjectionIn_univ_iff.2 (by rw [Ordinal.card_toZFSet, card_ord]))
  exact hc.1.toZFSet_rank_eq.symm.trans (congrArg Ordinal.toZFSet heq)

/-- Read the strictly cofinal sequence in the ambient universe. -/
theorem CountableCofinalityIn.read {κ f : ZFSet.{0}} (h : CountableCofinalityIn univ κ f) :
    ℵ₀ ≤ ZFSet.card κ ∧ (ZFSet.card κ).ord.cof = ℵ₀ := by
  let c := UniverseCode.ord (cardinal_eq h.1)
  choose g hg using fun n : ℕ ↦ (c.mem_iff (apply f (zfNat n))).1
    (apply_mem_codomain h.2.1 (zfNat_mem_omega n))
  have hg' (i) : ∃ n, i < g n := by
    obtain ⟨n, hn, hi⟩ := h.2.2 _ (c.mem i)
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hn
    refine ⟨n, (UniverseCode.ord_mem_ord (h := cardinal_eq h.1)).1 ?_⟩
    change c.enc i ∈ c.enc (g n)
    rwa [hg]
  have hc : IsCofinal (range g) :=
    fun i ↦ let ⟨n, hn⟩ := hg' i; ⟨g n, ⟨n, rfl⟩, hn.le⟩
  have : Nonempty (ZFSet.card κ).ord.ToType := ⟨g 0⟩
  have : NoMaxOrder (ZFSet.card κ).ord.ToType :=
    ⟨fun i ↦ let ⟨n, hn⟩ := hg' i; ⟨g n, hn⟩⟩
  have he : (ZFSet.card κ).ord.cof = ℵ₀ := by
    rw [← Ordinal.cof_toType]
    exact le_antisymm ((Order.cof_le hc).trans (mk_range_le.trans_eq mk_nat)) Order.aleph0_le_cof
  exact ⟨he.symm.trans_le (Ordinal.cof_ord_le _), he⟩

/-- All properties needed in the final model. -/
def HasSplitModel (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ κ ∈ V, ∃ f ∈ V, ∃ U ∈ V, CountableCofinalityIn V κ f ∧
    OpenSplit.CantorSplitIn V κ U ∧ QuietIn V κ

/-- Applying both bounds yields the exact statement of the problem. -/
theorem of_model (h : HasSplitModel (Set.univ : Set ZFSet.{0})) :
    OpenSplittingCountableCofinality := by
  obtain ⟨κ, _, f, _, U, _, hc, hs, hq⟩ := h
  obtain ⟨ι, ⟨c⟩⟩ := UniverseCode.exists_type κ
  obtain ⟨hi, he⟩ := hc.read
  rw [c.card_eq] at hi he
  exact of_cantor hi he (hs.read c) (by rw [← c.card_eq]; exact hq.read)

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
