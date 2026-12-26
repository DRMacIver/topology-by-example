/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TailModel
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.SplitBridge
import all TopologyByExample.OpenProblems.Resolved.TreeIncidence.SplitBridge
import TopologyByExample.Spaces.RudinPart03

/-!
# Ordinal-indexed tests on sequences in a Souslin extension

Decode the two labels as thresholds and take their maximum. The earlier basic
open sets keep their original ordinal indices. This adapts the coding argument
of TreeIncidence.SplitBridge by Deklan Webster for the Larson–Tall separation method.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TailSplit

open Order Set
open scoped Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne
local notation "κ" => omegaOneOrd.toZFSet
local notation "e" => toZFSetOrderIso omegaOneOrd

/-- An array of requirements increasing in a natural threshold and with ordinal
labels. Solvability across all cuts gives simultaneous solvability on a club. -/
def TailSeparation : Prop :=
  ∀ R : I → ℕ → I → I → Prop,
    (∀ a n k b m, n ≤ k → R a n b m → R a k b m) →
    (∀ A : Set I, ∃ h : I → I, ∀ a, ∃ n, ∀ b < a,
      ¬ (a ∈ A ↔ b ∈ A) → R a n b (h b)) →
    ∃ h : I → I, ∃ C : Set I, IsClub C ∧ ∀ a ∈ C, ∃ n, ∀ b < a, R a n b (h b)

private def row (R : I → ℕ → I → I → Prop) (a : I) : ZFSet.{0} :=
  ZFSet.range fun t : {t : I × ℕ × I // t.1 < a ∧ t.2.2 < a ∧ R a t.2.1 t.1 t.2.2} ↦
    ZFSet.pair (e t.val.1) (ZFSet.pair (zfNat t.val.2.1) (e t.val.2.2))

private theorem mem_row {R : I → ℕ → I → I → Prop} {a b m : I} {n : ℕ} :
    ZFSet.pair (e b) (ZFSet.pair (zfNat n) (e m)) ∈ row R a ↔
      b < a ∧ m < a ∧ R a n b m := by
  rw [row, ZFSet.mem_range]
  refine ⟨?_, fun h ↦ ⟨⟨(b,n,m), h⟩, rfl⟩⟩
  rintro ⟨⟨⟨b',n',m'⟩, h⟩, he⟩
  obtain ⟨hb, hnm⟩ := ZFSet.pair_inj.mp he
  obtain ⟨hn, hm⟩ := ZFSet.pair_inj.mp hnm
  obtain rfl : b' = b := toZFSetOrderIso_injective hb
  obtain rfl : n' = n := zfNat_injective hn
  obtain rfl : m' = m := toZFSetOrderIso_injective hm
  exact h

private theorem table_row (R : I → ℕ → I → I → Prop) (a : I) :
    Table ZFSet.omega (e a) (row R a) := by
  intro z hz
  obtain ⟨t, rfl⟩ := ZFSet.mem_range.mp hz
  exact ⟨_, toZFSetOrderIso_mem_iff.mpr t.property.1, _, zfNat_mem_omega _,
    _, toZFSetOrderIso_mem_iff.mpr t.property.2.1, rfl⟩

/-- The certified first-order partition property implies simultaneous separation
for ordinal labels and natural thresholds. -/
theorem tailSeparation_of_split (hs : SplitIn (Set.univ : Set ZFSet.{0})) :
    TailSeparation := by
  classical
  intro R hmono hcut
  unfold SplitIn at hs
  rw [aleph1In_univ_eq_omegaOneOrd] at hs
  let F := funGraph κ fun x ↦ row R ((e).symm x)
  have hF (a : I) : ZFSet.pair (e a) (row R a) ∈ F :=
    pair_mem_funGraph.mpr ⟨(e a).property, by simp⟩
  obtain ⟨A, -, -, hA⟩ := hs F (mem_univ _) (isFunction_funGraph _)
  let B : Set I := {a | (e a : ZFSet.{0}) ∈ A}
  obtain ⟨h, hh⟩ := hcut B
  let H := funGraph κ fun x ↦ (e (h ((e).symm x))).val
  have hH : ZFSet.IsFunc κ κ H := isFunc_funGraph fun _ ↦ (e _).property
  have he (a : I) : ZFSet.pair (e a) (e (h a)) ∈ H :=
    pair_mem_funGraph.mpr ⟨(e a).property, by simp⟩
  have hx : Across ZFSet.omega κ F A H := by
    intro x y hxy hx
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨n, hn⟩ := hh a
    refine ⟨_, zfNat_mem_omega n, ?_⟩
    intro z hz m hm hzm hne
    obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq
      ((ZFSet.isOrdinal_toZFSet omegaOneOrd).isTransitive _ hx hz)
    have hme := (isFunction_of_isFunc hH).2 _ _ _ hzm (he b)
    rw [hme] at hm
    rw [(isFunction_funGraph _).2 _ _ _ hxy (hF a), hme]
    have hba := toZFSetOrderIso_mem_iff.mp hz
    exact mem_row.mpr ⟨hba, toZFSetOrderIso_mem_iff.mp hm, hn b hba hne⟩
  obtain ⟨r, hr, f, -, g, -, hf, hg, halong⟩ := hA H (mem_univ _) hH hx
  obtain ⟨u, rfl⟩ := exists_toZFSetOrderIso_eq hr
  obtain ⟨C, hc, hfc⟩ := TreeSplit.club_closed hf
  obtain ⟨D, hd, hgd⟩ := TreeSplit.club_closed hg
  obtain ⟨E, hec, hhe⟩ := TreeSplit.club_closed hH
  have hcof : Order.cof I ≠ ℵ₀ := by rw [RudinDowker.cof_index 0]; simp
  refine ⟨h, _, ((hc.inter hcof hd).inter hcof hec).inter_Ioi u, ?_⟩
  rintro a ⟨⟨⟨ha, had⟩, hae⟩, hua⟩
  obtain ⟨n, hn, hn'⟩ := halong _ _ (hF a) (e a).property (table_row R a)
    (toZFSetOrderIso_mem_iff.mpr hua) (hfc a ha) (hgd a had)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨l, hl⟩ := hh a
  refine ⟨max k l, fun b hb ↦ ?_⟩
  by_cases hB : a ∈ B ↔ b ∈ B
  · have hba := toZFSetOrderIso_mem_iff.mpr hb
    have hm := hhe a hae _ hba _ (e (h b)).property (he b)
    exact hmono a k _ b _ (le_max_left _ _) (mem_row.mp (hn' _ hba _ hm (he b) hB)).2.2
  exact hmono a l _ b _ (le_max_right _ _) (hl b hb hB)

end TopologyByExample.Forcing.TailSplit
