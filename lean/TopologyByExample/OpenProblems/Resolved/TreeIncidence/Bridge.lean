/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Syntax
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Refine
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Joint

/-!
# The incidence sentence implies finite incidence

The descending-sequence premise follows from ultrafilter escape in the
ambient universe. This direction suffices to use the internal incidence
principle for the topology.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


open Cardinal Set CompactHausdorff

noncomputable section

local notation "I" => OrdinalCombinatorics.OmegaOne
local notation "κ" => omegaOneOrd.toZFSet
local notation "e" => toZFSetOrderIso omegaOneOrd
local notation "w" => ZFSet.omega

private theorem count {a : Z} : HasInjectionIn univ a w ↔ a.toSet.Countable := by
  rw [hasInjectionIn_univ_iff, card_omega, ← le_aleph0_iff_set_countable]
  change a.card ≤ ℵ₀ ↔ #a ≤ ℵ₀
  rw [ZFSet.cardinalMk_coe_sort, lift_le_aleph0]

private def code (S : Set I) : Z := ZFSet.range fun a : S ↦ (e a.val).val

private theorem mem_code {S : Set I} {a : I} : (e a).val ∈ code S ↔ a ∈ S := by
  rw [code, ZFSet.mem_range]
  exact ⟨fun ⟨x, h⟩ ↦ toZFSetOrderIso_injective h ▸ x.property, fun h ↦ ⟨⟨a, h⟩, rfl⟩⟩

private theorem sub_code (S : Set I) : code S ⊆ κ := by
  intro z hz
  obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hz
  exact (e a.val).property

private def cols (T : I → Set I) : Z :=
  funGraph κ fun a ↦ code (T ((e).symm a))

private theorem cols_mem (T : I → Set I) (b : I) :
    ZFSet.pair (e b) (code (T b)) ∈ cols T :=
  pair_mem_funGraph.mpr ⟨(e b).property, by simp⟩

private theorem admissible {T : I → Set I} (hc : ∀ b, (T b).Countable)
    (ht : Escape T) : Admissible univ w κ (cols T) := by
  classical
  have hf : IsFunction (cols T) := isFunction_funGraph _
  refine ⟨hf, ?_, fun F _ hF U _ hU ↦ ?_⟩
  · intro z hz
    obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq hz
    refine ⟨_, mem_univ _, cols_mem T b, sub_code _, count.mpr ?_⟩
    have : Countable (T b) := (hc b).to_subtype
    exact (countable_range fun a : T b ↦ (e a.val).val).mono fun _ h ↦ ZFSet.mem_range.mp h
  choose A _ hA hu using fun n ↦ hU.2.1 _ (zfNat_mem_omega n)
  have ha : Antitone fun n ↦ (A n).toSet := by
    intro n m h
    rcases h.eq_or_lt with rfl | h
    · exact Subset.refl _
    exact hU.2.2 _ (zfNat_mem_omega m) _ (zfNat_mem_iff.mpr h)
      _ (mem_univ _) _ (mem_univ _) (hA m) (hA n)
  have ex (p : Z) : ∃ i : I, ∀ a : I, ZFSet.pair p (e a) ∈ F → i = a := by
    by_cases h : ∃ i : I, ZFSet.pair p (e i) ∈ F
    · obtain ⟨i, hi⟩ := h
      exact ⟨i, fun a h ↦ toZFSetOrderIso_injective (hF.2 _ _ _ hi h)⟩
    exact ⟨Classical.arbitrary _, fun a ha ↦ (h ⟨a, ha⟩).elim⟩
  choose f hfl using ex
  obtain ⟨B, hb, hba, hbu, δ, hd⟩ := ht.refine _ ha (fun n h ↦ hu n (count.mpr h)) f
  let D n := ZFSet.sep (fun p ↦ p ∈ B n) (A n)
  have de n : (D n).toSet = B n := Set.ext fun _ ↦
    ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨hba n h, h⟩⟩
  let V := ZFSet.range fun n ↦ ZFSet.pair (zfNat n) (D n)
  have hv n : ZFSet.pair (zfNat n) (D n) ∈ V := ZFSet.mem_range.mpr ⟨n, rfl⟩
  have hfV : IsFunction V := by
    constructor
    · intro p h
      obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp h
      exact ⟨_, _, rfl⟩
    intro x y z h h'
    obtain ⟨n, he⟩ := ZFSet.mem_range.mp h
    obtain ⟨m, he'⟩ := ZFSet.mem_range.mp h'
    obtain ⟨hen, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hem, rfl⟩ := ZFSet.pair_inj.mp he'
    rw [zfNat_injective (hen.trans hem.symm)]
  refine ⟨V, mem_univ _, ⟨hfV, ?_, ?_⟩, ?_, (e δ).val, (e δ).property, ?_⟩
  · intro n hn
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, mem_univ _, hv i, by rw [count, de]; exact hbu _⟩
  · intro n hn m hm X _ Y _ hx hy
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hm)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    rw [hfV.2 _ _ _ hx (hv i), hfV.2 _ _ _ hy (hv j)]
    change (D i).toSet ⊆ (D j).toSet
    rw [de, de]
    exact hb (zfNat_mem_iff.mp hm).le
  · intro n hn X _ Y _ hx hy
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    rw [hfV.2 _ _ _ hx (hv i), hU.1.2 _ _ _ hy (hA i)]
    exact ZFSet.sep_subset
  intro b hb' X _ hx
  obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq hb'
  obtain ⟨n, hn⟩ := hd b
  refine ⟨_, zfNat_mem_omega n, fun Y _ hy p hp a ha h ↦ ?_⟩
  rw [hfV.2 _ _ _ hy (hv n)] at hp
  rw [hf.2 _ _ _ hx (cols_mem T b)] at ha
  obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq (sub_code _ ha)
  have hlt := hn p (ZFSet.mem_sep.mp hp).2 ((hfl p a h).symm ▸ mem_code.mp ha)
  exact toZFSetOrderIso_mem_iff.mpr ((hfl p a h) ▸ hlt)

private theorem small {D m : Z} (hm : m ∈ w) (hd : HasInjectionIn univ D m) :
    D.toSet.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  have ht : (zfNat.{0} n).toSet.Finite := by
    refine ((finite_Iio n).image zfNat).subset fun x hx ↦ ?_
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
    exact ⟨j, zfNat_mem_iff.mp hx, rfl⟩
  rw [← lt_aleph0_iff_set_finite] at ht ⊢
  change #D < ℵ₀
  change #(zfNat.{0} n) < ℵ₀ at ht
  rw [ZFSet.cardinalMk_coe_sort] at ht ⊢
  exact lt_of_le_of_lt (lift_le.mpr (hasInjectionIn_univ_iff.mp hd)) ht

/-- Decode the colouring of the coded family. -/
theorem finiteIncidence (h : In univ) : FiniteIncidence := by
  intro T hc ht
  unfold In at h
  rw [aleph1In_univ_eq_omegaOneOrd] at h
  obtain ⟨g, _, hg, hd⟩ := h _ (mem_univ _) (admissible hc ht)
  have ex (a : I) : ∃ n, ZFSet.pair (e a) (zfNat n) ∈ g := by
    obtain ⟨m, hm, -⟩ := hg.2 _ (e a).property
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hg.1 hm)).2
    exact ⟨n, hm⟩
  choose f hf using ex
  refine ⟨f, fun n b ↦ ?_⟩
  obtain ⟨D, _, ⟨m, hm, him⟩, he⟩ := hd _ (e b).property _ (mem_univ _)
    (cols_mem T b) _ (zfNat_mem_omega n)
  apply ((small hm him).preimage (f := fun a ↦ (e a).val)
    (fun _ _ _ _ h ↦ toZFSetOrderIso_injective h)).subset
  rintro a ⟨ha, hfa⟩
  exact he _ (mem_code.mpr ha) (hfa ▸ hf a)

end

end TopologyByExample.Forcing.Incidence
