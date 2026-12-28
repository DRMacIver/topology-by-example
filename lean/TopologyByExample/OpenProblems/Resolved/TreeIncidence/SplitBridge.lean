/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Split
public import TopologyByExample.Axioms.Independence.Club
import TopologyByExample.Spaces.RudinPart03

/-!
# Simultaneous separation on a club

Decode the partition principle for monotone tables on the countable ordinals.
The maximum of the original and alternative labels at each cut works against all
earlier indices. This is the combinatorial step in the Larson–Tall argument.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.Forcing.TreeSplit

open Order Set
open scoped Cardinal

local notation "I" => OrdinalCombinatorics.OmegaOne
local notation "κ" => omegaOneOrd.toZFSet
local notation "e" => toZFSetOrderIso omegaOneOrd

/-- A table of monotone pair requirements can be satisfied simultaneously on a club
if its requirements across each partition can be satisfied. -/
@[expose] def ClubSeparation : Prop :=
  ∀ R : I → ℕ → I → ℕ → Prop,
    (∀ a b i j k l, i ≤ k → j ≤ l → R a i b j → R a k b l) →
    (∀ A : Set I, ∃ h : I → ℕ, ∀ a b, b < a → ¬ (a ∈ A ↔ b ∈ A) → R a (h a) b (h b)) →
    ∃ C : Set I, IsClub C ∧ ∃ f : I → ℕ, ∀ a ∈ C, ∀ b < a, R a (f a) b (f b)

private theorem club_closed {f : ZFSet.{0}} (hf : ZFSet.IsFunc κ κ f) :
    ∃ C : Set I, IsClub C ∧ ∀ a ∈ C, ClosedAt κ f (e a) := by
  have hc : Order.cof I ≠ ℵ₀ := by rw [RudinDowker.cof_index 0]; simp
  have ht (a : I) : ∃ b : I, ZFSet.pair (e a) (e b) ∈ f := by
    obtain ⟨z, hz, -⟩ := hf.2 _ (e a).property
    obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq (ZFSet.pair_mem_prod.mp (hf.1 hz)).2
    exact ⟨b, hz⟩
  choose φ hφ using ht
  refine ⟨_, IsClub.diag hc (fun a ↦ isClub_Ioi (φ a)), ?_⟩
  intro a ha x hx y _ hxy
  obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq
    ((ZFSet.isOrdinal_toZFSet omegaOneOrd).isTransitive _ (e a).property hx)
  rw [(isFunction_of_isFunc hf).2 _ _ _ hxy (hφ b)]
  exact toZFSetOrderIso_mem_iff.mpr (ha b (toZFSetOrderIso_mem_iff.mp hx))

private def row (R : I → ℕ → I → ℕ → Prop) (a : I) : ZFSet.{0} :=
  ZFSet.range fun t : {t : I × ℕ × ℕ // t.1 < a ∧ R a t.2.1 t.1 t.2.2} ↦
    ZFSet.pair (e t.val.1) (ZFSet.pair (zfNat t.val.2.1) (zfNat t.val.2.2))

private theorem mem_row {R : I → ℕ → I → ℕ → Prop} {a b : I} {n m : ℕ} :
    ZFSet.pair (e b) (ZFSet.pair (zfNat n) (zfNat m)) ∈ row R a ↔ b < a ∧ R a n b m := by
  rw [row, ZFSet.mem_range]
  refine ⟨?_, fun h ↦ ⟨⟨(b,n,m), h⟩, rfl⟩⟩
  rintro ⟨⟨⟨b',n',m'⟩, h⟩, he⟩
  obtain ⟨hb, hnm⟩ := ZFSet.pair_inj.mp he
  obtain ⟨hn, hm⟩ := ZFSet.pair_inj.mp hnm
  obtain rfl : b' = b := toZFSetOrderIso_injective hb
  obtain rfl : n' = n := zfNat_injective hn
  obtain rfl : m' = m := zfNat_injective hm
  exact h

private theorem table_row (R : I → ℕ → I → ℕ → Prop) (a : I) :
    Table ZFSet.omega (e a) (row R a) := by
  intro z hz
  obtain ⟨t, rfl⟩ := ZFSet.mem_range.mp hz
  exact ⟨_, toZFSetOrderIso_mem_iff.mpr t.property.1, _, zfNat_mem_omega _,
    _, zfNat_mem_omega _, rfl⟩

/-- Decode a partition into the two labels required at a cut and take their maximum. -/
theorem clubSeparation_of_split (hs : SplitIn (Set.univ : Set ZFSet.{0})) :
    ClubSeparation := by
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
  let H := funGraph κ fun x ↦ zfNat (h ((e).symm x))
  have hH : ZFSet.IsFunc κ ZFSet.omega H := isFunc_funGraph fun _ ↦ zfNat_mem_omega _
  have he (a : I) : ZFSet.pair (e a) (zfNat (h a)) ∈ H :=
    pair_mem_funGraph.mpr ⟨(e a).property, by simp⟩
  have hx : Across ZFSet.omega κ F A H := by
    intro x y hxy hx n _ hxn z hz m _ hzm hne
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hx
    obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq
      ((ZFSet.isOrdinal_toZFSet omegaOneOrd).isTransitive _ hx hz)
    rw [(isFunction_funGraph _).2 _ _ _ hxy (hF a), (isFunction_of_isFunc hH).2 _ _ _ hxn (he a),
      (isFunction_of_isFunc hH).2 _ _ _ hzm (he b)]
    have hba := toZFSetOrderIso_mem_iff.mp hz
    exact mem_row.mpr ⟨hba, hh a b hba hne⟩
  obtain ⟨r, hr, f, -, g, -, hf, hg, halong⟩ := hA H (mem_univ _) hH hx
  obtain ⟨u, rfl⟩ := exists_toZFSetOrderIso_eq hr
  obtain ⟨C, hc, hfc⟩ := club_closed hf
  obtain ⟨D, hd, hgd⟩ := club_closed hg
  have hcof : Order.cof I ≠ ℵ₀ := by rw [RudinDowker.cof_index 0]; simp
  let E := (C ∩ D) ∩ Ioi u
  have ht (a : I) : ∃ n : ℕ, h a ≤ n ∧ (a ∈ E → ∀ b < a, R a n b (h b)) := by
    by_cases ha : a ∈ E
    · obtain ⟨n, hn, hn'⟩ := halong _ _ (hF a) (e a).property (table_row R a)
        (toZFSetOrderIso_mem_iff.mpr ha.2) (hfc a ha.1.1) (hgd a ha.1.2)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨max (h a) k, le_max_left _ _, fun _ b hb ↦ ?_⟩
      by_cases hB : a ∈ B ↔ b ∈ B
      · exact hmono a b k (h b) _ _ (le_max_right _ _) le_rfl
          (mem_row.mp (hn' _ (toZFSetOrderIso_mem_iff.mpr hb) _ (zfNat_mem_omega _) (he b) hB)).2
      exact hmono a b _ _ _ _ (le_max_left _ _) le_rfl (hh a b hb hB)
    exact ⟨h a, le_rfl, fun h ↦ (ha h).elim⟩
  choose l hl hl' using ht
  exact ⟨E, (hc.inter hcof hd).inter_Ioi _, l, fun a ha b hb ↦
    hmono a b _ _ _ _ le_rfl (hl b) (hl' a ha b hb)⟩

end TopologyByExample.Forcing.TreeSplit
