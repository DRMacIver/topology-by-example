/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Uniformisation
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.Club
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ladder uniformisation in the universe of sets

In the class of all sets, ladder uniformisation for models of set theory agrees with ladder
uniformisation for the type of countable ordinals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Forcing

open TransitiveModel ConeSpaces

private noncomputable abbrev ord (a : LadderIndex) : ZFSet.{0} := toZFSetOrderIso omegaOneOrd a

private theorem ord_mem (a : LadderIndex) : ord a ∈ omegaOneOrd.toZFSet :=
  (toZFSetOrderIso omegaOneOrd a).property

/-- Each family of sets indexed by the countable ordinals is given by a function. -/
private theorem exists_family (f : LadderIndex → ZFSet.{0}) :
    ∃ F : ZFSet.{0}, (∀ a, apply F (ord a) = f a) ∧
      ∀ B : ZFSet.{0}, (∀ a, f a ∈ B) → ZFSet.IsFunc omegaOneOrd.toZFSet B F := by
  refine ⟨funGraph omegaOneOrd.toZFSet fun x ↦ f ((toZFSetOrderIso omegaOneOrd).symm x),
    fun a ↦ ?_, fun B hB ↦ isFunc_funGraph fun x ↦ hB _⟩
  rw [apply_funGraph _ (ord_mem a)]
  exact congrArg f (OrderIso.symm_apply_apply _ a)

/-- Each sequence of sets is given by a function on `ω`. -/
private theorem exists_seq (f : ℕ → ZFSet.{0}) :
    ∃ F : ZFSet.{0}, (∀ n, apply F (zfNat n) = f n) ∧
      ∀ B : ZFSet.{0}, (∀ n, f n ∈ B) → ZFSet.IsFunc ZFSet.omega B F := by
  refine ⟨funGraph ZFSet.omega fun x ↦ f (Classical.choose (mem_omega_iff.1 x.property)),
    fun n ↦ ?_, fun B hB ↦ isFunc_funGraph fun x ↦ hB _⟩
  rw [apply_funGraph _ (zfNat_mem_omega n)]
  exact congrArg f
    (zfNat_injective (Classical.choose_spec (mem_omega_iff.1 (zfNat_mem_omega n))).symm)

private theorem isSuccLimit_of_ladder {d : LadderIndex} {l : ℕ → LadderIndex}
    (h : (∀ n, l n < d) ∧ ∀ b < d, ∃ n, b < l n) : Order.IsSuccLimit d := by
  refine ⟨fun hm ↦ (h.1 0).not_ge (hm (h.1 0).le), fun b hb ↦ ?_⟩
  obtain ⟨n, hn⟩ := h.2 b hb.lt
  exact hb.2 hn (h.1 n)

/-- Ladder uniformisation computed in the universe of sets is ladder uniformisation. -/
theorem ladderUniformisationIn_univ_iff :
    LadderUniformisationIn (Set.univ : Set ZFSet.{0}) ↔ LadderUniformisation := by
  classical
  constructor
  · rintro ⟨E, -, h, -, hE, hh, hu⟩
    have hEsub : E ⊆ omegaOneOrd.toZFSet := aleph1In_univ_eq_omegaOneOrd ▸ hE.1
    let E₀ : Set LadderIndex := (setEquivSubset omegaOneOrd).symm ⟨E, hEsub⟩
    have hEE : (setEquivSubset omegaOneOrd E₀ : ZFSet.{0}) = E := coe_setEquivSubset_symm _
    have hmem {d : LadderIndex} : ord d ∈ E ↔ d ∈ E₀ := by
      rw [← hEE]
      exact toZFSetOrderIso_mem_setEquivSubset_iff
    have hl (d : LadderIndex) (n : ℕ) :
        ∃ a, d ∈ E₀ → ord a = apply (apply h (ord d)) (zfNat n) := by
      by_cases hd : d ∈ E₀
      · obtain ⟨a, ha⟩ := exists_toZFSetOrderIso_eq (toZFSetOrderIso_subset d
          (apply_mem_codomain (hh _ (hmem.2 hd)).2.1 (zfNat_mem_omega n)))
        exact ⟨a, fun _ ↦ ha⟩
      · exact ⟨d, fun h ↦ (hd h).elim⟩
    choose l hl using hl
    refine ⟨E₀, l, isStationaryIn_univ_iff.1 (hEE.symm ▸ hE), fun d hd ↦ ⟨?_, fun n ↦ ?_,
      fun b hb ↦ ?_⟩, fun F ↦ ?_⟩
    · refine strictMono_nat_of_lt_succ fun n ↦ toZFSetOrderIso_mem_iff.1 ?_
      have h1 := (hh _ (hmem.2 hd)).2.2.1 _ (zfNat_mem_omega n)
      rwa [← hl d n hd, show insert (zfNat.{0} n) (zfNat n) = zfNat (n + 1) from rfl,
        ← hl d (n + 1) hd] at h1
    · refine toZFSetOrderIso_mem_iff.1 ?_
      have h1 := apply_mem_codomain (hh _ (hmem.2 hd)).2.1 (zfNat_mem_omega n)
      rwa [← hl d n hd] at h1
    · obtain ⟨n, hn, h1⟩ := (hh _ (hmem.2 hd)).2.2.2 _ (toZFSetOrderIso_mem_iff.2 hb)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [← hl d n hd] at h1
      exact ⟨n, toZFSetOrderIso_mem_iff.1 h1⟩
    · obtain ⟨F', hF', -⟩ := exists_family fun d ↦ codeNatFun (F d)
      obtain ⟨u, -, huF, hu⟩ := hu F' (mem_univ _) fun d hd ↦ by
        obtain ⟨d, rfl⟩ := exists_toZFSetOrderIso_eq (hEsub hd)
        exact (hF' d).symm ▸ isFunc_codeNatFun _
      rw [aleph1In_univ_eq_omegaOneOrd] at huF
      choose u₀ hu₀ using fun a ↦ mem_omega_iff.mp (apply_mem_codomain huF (ord_mem a))
      refine ⟨u₀, fun d hd ↦ ?_⟩
      obtain ⟨N, hN, h1⟩ := hu _ (hmem.2 hd)
      obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
      refine eventually_atTop.2 ⟨N, fun n hn ↦ zfNat_injective ?_⟩
      have h2 := h1 _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
      rwa [← hl d n hd, hu₀, hF', apply_codeNatFun] at h2
  · rintro ⟨E₀, l, hE, hh, hu⟩
    choose L hL hLF using fun d ↦ exists_seq fun n ↦ ord (l d n)
    obtain ⟨h, hh', -⟩ := exists_family L
    refine ⟨setEquivSubset omegaOneOrd E₀, mem_univ _, h, mem_univ _,
      isStationaryIn_univ_iff.2 hE, fun d hd ↦ ?_, fun F _ hF ↦ ?_⟩
    · obtain ⟨d, hd', rfl⟩ := mem_setEquivSubset.1 hd
      obtain ⟨h1, h2, h3⟩ := hh d hd'
      rw [hh']
      refine ⟨isLimitOrdinal_toZFSetOrderIso_iff.2 (isSuccLimit_of_ladder ⟨h2, h3⟩),
        hLF d _ fun n ↦ toZFSetOrderIso_mem_iff.2 (h2 n), fun n hn ↦ ?_, fun β hβ ↦ ?_⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        change _ ∈ apply (L d) (zfNat (n + 1))
        rw [hL, hL]
        exact toZFSetOrderIso_mem_iff.2 (h1 (Nat.lt_succ_self n))
      · obtain ⟨b, hb, rfl⟩ := mem_toZFSetOrderIso_iff.1 hβ
        obtain ⟨n, hn⟩ := h3 b hb
        exact ⟨_, zfNat_mem_omega n, (hL d n).symm ▸ toZFSetOrderIso_mem_iff.2 hn⟩
    · have hF' (d : LadderIndex) (n : ℕ) :
          ∃ k : ℕ, d ∈ E₀ → apply (apply F (ord d)) (zfNat n) = zfNat k := by
        by_cases hd : d ∈ E₀
        · obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain
            (hF _ (toZFSetOrderIso_mem_setEquivSubset_iff.2 hd)) (zfNat_mem_omega n))
          exact ⟨k, fun _ ↦ hk⟩
        · exact ⟨0, fun h ↦ (hd h).elim⟩
      choose F₀ hF₀ using hF'
      obtain ⟨u₀, hu₀⟩ := hu F₀
      obtain ⟨u, hu, huF⟩ := exists_family fun a ↦ zfNat (u₀ a)
      refine ⟨u, mem_univ _, aleph1In_univ_eq_omegaOneOrd ▸ huF _ fun a ↦ zfNat_mem_omega _,
        fun d hd ↦ ?_⟩
      obtain ⟨d, hd', rfl⟩ := mem_setEquivSubset.1 hd
      obtain ⟨N, hN⟩ := eventually_atTop.1 (hu₀ d hd')
      refine ⟨_, zfNat_mem_omega N, fun n hn hNn ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [hh', hL, hu, hF₀ d n hd', hN n (zfNat_subset_iff.mp hNn)]

assert_standard_axioms ladderUniformisationIn_univ_iff

end TopologyByExample.Forcing
