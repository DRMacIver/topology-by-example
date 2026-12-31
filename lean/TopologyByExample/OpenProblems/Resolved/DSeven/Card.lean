/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.GchBaseConsistency
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# The possible failures of the countable power law under GCH

A cardinal whose countable power is strictly larger must be a strong limit
of countable cofinality. Coding subsets by restrictions to a cofinal sequence
gives more than that cardinal many sequences which eventually disagree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

open Order

variable {κ : Cardinal.{0}}

/-- A cofinal sequence through a strong limit. -/
structure Scale (κ : Cardinal.{0}) where
  infinite : ℵ₀ ≤ κ
  small : ∀ {μ : Cardinal.{0}}, μ < κ → 2 ^ μ < κ
  /-- The sequence eventually above each ordinal below the initial ordinal of the cardinal. -/
  level : ℕ → κ.ord.ToType
  large : ∀ a, ∀ᶠ n in atTop, a ≤ level n

theorem segment_lt (h : ℵ₀ ≤ κ) (a : κ.ord.ToType) : #(Iic a) < κ :=
  (mk_Iic_lt a (by simp) (by simpa using h)).trans_eq (by simp)

theorem scale_of_ne (gch : Cardinals.GCH.{0}) (h : ℵ₀ ≤ κ) (hne : κ ^ ℵ₀ ≠ κ) :
    Nonempty (Scale κ) := by
  classical
  have hs {μ : Cardinal.{0}} (hm : μ < κ) : 2 ^ μ < κ := by
    rcases lt_or_ge μ ℵ₀ with hμ | hμ
    · exact (power_lt_aleph0 (natCast_lt_aleph0 (n := 2)) hμ).trans_le h
    have hle : 2 ^ μ ≤ κ := (gch μ hμ).trans_le (succ_le_of_lt hm)
    refine hle.lt_of_ne ?_
    intro he
    apply hne
    calc
      κ ^ ℵ₀ = (2 ^ μ) ^ ℵ₀ := by rw [he]
      _ = 2 ^ μ := by rw [← power_mul, mul_eq_left hμ hμ aleph0_ne_zero]
      _ = κ := he
  let I := κ.ord.ToType
  have hi : #I = κ := by simp [I]
  have hex : ∃ f : ℕ → I, ∀ a, ∃ n, a ≤ f n := by
    by_contra! hbd
    let R (a : I) : Set (ℕ → I) := range fun f : ℕ → ↥(Iic a) => fun n => (f n).val
    have hR (a : I) : #(R a) ≤ κ := by
      refine mk_range_le.trans ?_
      rw [mk_arrow, mk_nat, lift_id, lift_id]
      rcases lt_or_ge #(Iic a) ℵ₀ with ha | ha
      · refine (power_le_power_right ha.le).trans ?_
        rw [aleph0_power_aleph0, ← two_power_aleph0]
        exact (gch ℵ₀ le_rfl).trans_le (succ_le_of_lt (lt_of_le_of_ne h fun he => by
          obtain ⟨f⟩ := Cardinal.eq.mp (hi.trans (he.symm.trans mk_nat.symm))
          obtain ⟨a, ha⟩ := hbd f.symm
          exact (ha (f a)).ne (f.symm_apply_apply a)))
      · exact (power_le_power_left (aleph0_pos.trans_le ha).ne' ha).trans
          ((power_self_eq ha).trans_le (hs (segment_lt h a)).le)
    have hcov : (univ : Set (ℕ → I)) ⊆ ⋃ a, R a := by
      intro f _
      obtain ⟨a, ha⟩ := hbd f
      exact mem_iUnion.mpr ⟨a, fun n => ⟨f n, (ha n).le⟩, rfl⟩
    apply hne
    apply le_antisymm _ (self_le_power κ one_le_aleph0)
    have hv := (mk_le_mk_of_subset hcov).trans
      (mk_iUnion_le_sum_mk.trans (sum_le_sum _ (fun _ => κ) hR))
    simpa only [mk_univ, mk_arrow, hi, mk_nat, sum_const, lift_id, mul_eq_self h] using hv
  obtain ⟨f, hf⟩ := hex
  let H (n : ℕ) : (Finset.range (n + 1)).Nonempty := ⟨n, Finset.mem_range.mpr (by omega)⟩
  refine ⟨h, hs, fun n => (Finset.range (n + 1)).sup' (H n) f, fun a => ?_⟩
  obtain ⟨k, hk⟩ := hf a
  filter_upwards [eventually_ge_atTop k] with n hn
  exact hk.trans (Finset.le_sup' f (Finset.mem_range.mpr (by omega : k < n + 1)))

namespace Scale

variable (s : Scale κ)

theorem bound (n : ℕ) : #(Iic (s.level n)) < κ := segment_lt s.infinite _

theorem cofinal {μ : Cardinal.{0}} (hμ : μ < κ) :
    ∀ᶠ n in atTop, μ ≤ #(Iic (s.level n)) := by
  have hlt : μ.ord < Ordinal.type ((· < ·) : κ.ord.ToType → _ → Prop) := by simpa using hμ
  let a := Ordinal.enum _ ⟨μ.ord, hlt⟩
  have ha := Ordinal.typein_enum _ hlt
  filter_upwards [s.large a] with n hn
  have he : #(Iio a) = μ := by
    change #{u // u < a} = μ
    exact (Ordinal.card_typein (r := LT.lt) a).symm.trans
      ((congrArg Ordinal.card ha).trans (card_ord μ))
  rw [← he]
  exact mk_le_mk_of_subset (Iio_subset_Iic_self.trans (Iic_subset_Iic.mpr hn))

/-- The possible codes at level `n`. -/
abbrev Alphabet (n : ℕ) := Set (Iic (s.level n))

theorem alphabet_lt (n : ℕ) : #(s.Alphabet n) < κ := by
  rw [Alphabet, mk_set]
  exact s.small (s.bound n)

/-- A subset is coded by its successive initial segments. -/
def encode (A : Set κ.ord.ToType) (n : ℕ) : s.Alphabet n := Subtype.val ⁻¹' A

theorem differ {A B : Set κ.ord.ToType} (h : A ≠ B) :
    ∀ᶠ n in atTop, s.encode A n ≠ s.encode B n := by
  obtain ⟨a, ha⟩ := not_forall.mp (fun hh => h (Set.ext hh))
  filter_upwards [s.large a] with n hn
  exact fun he => ha (Set.ext_iff.mp he ⟨a, hn⟩)

theorem many : κ < #(Set κ.ord.ToType) := by
  simpa [mk_set] using cantor κ

end Scale

end TopologyByExample.OpenProblems.Resolved.DSeven
