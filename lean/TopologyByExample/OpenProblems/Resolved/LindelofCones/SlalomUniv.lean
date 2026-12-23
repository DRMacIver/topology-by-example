/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Slalom
public import TopologyByExample.Forcing.LindelofCones.SlalomIn
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Uniformisation
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.Club
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The slalom property in the universe of sets

In the class of all sets, the slalom property for models of set theory agrees with the slalom
property for functions on the natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing ConeSpaces

/-- A nonempty set which injects into `ω₁` is enumerated by the countable ordinals. -/
theorem exists_enum_of_hasInjectionIn {D : ZFSet.{0}}
    (h : HasInjectionIn (Set.univ : Set ZFSet.{0}) D (aleph1In (Set.univ : Set ZFSet.{0})))
    (hD : ∃ S, S ∈ D) :
    ∃ e : TopologyByExample.OmegaOne → ZFSet.{0}, (∀ a, e a ∈ D) ∧ ∀ S ∈ D, ∃ a, e a = S := by
  obtain ⟨f, -, hf, hi⟩ := h
  rw [aleph1In_univ_eq_omegaOneOrd] at hf hi
  obtain ⟨φ⟩ : Nonempty (TopologyByExample.OmegaOne ≃ LadderIndex) :=
    Cardinal.eq.1 (mk_omegaOne.trans mk_ladderIndex.symm)
  have hp {x : ZFSet.{0}} (hx : x ∈ D) : ZFSet.pair x (apply f x) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)
  let i : {x // x ∈ D} → LadderIndex := fun x ↦
    (toZFSetOrderIso omegaOneOrd).symm ⟨apply f x, apply_mem_codomain hf x.property⟩
  have hinj : Function.Injective i := by
    intro x y he
    have h1 : apply f x = apply f y :=
      congrArg Subtype.val ((toZFSetOrderIso omegaOneOrd).symm.injective he)
    exact Subtype.ext (hi x x.property y y.property _ (apply_mem_codomain hf x.property)
      (hp x.property) (h1 ▸ hp y.property))
  have : Nonempty {x // x ∈ D} := let ⟨S, hS⟩ := hD; ⟨⟨S, hS⟩⟩
  refine ⟨fun a ↦ (Function.invFun i (φ a)).val, fun a ↦ (Function.invFun i (φ a)).property,
    fun S hS ↦ ⟨φ.symm (i ⟨S, hS⟩), ?_⟩⟩
  beta_reduce
  rw [Equiv.apply_symm_apply, Function.leftInverse_invFun hinj]

/-- The set of pairs which codes a slalom. -/
private noncomputable def codeSlalom (s : ℕ → Finset ℕ) : ZFSet.{0} :=
  ZFSet.sep (fun z ↦ ∃ n, ∃ k ∈ s n, z = ZFSet.pair (zfNat n) (zfNat k))
    (ZFSet.prod ZFSet.omega ZFSet.omega)

private theorem pair_mem_codeSlalom {s : ℕ → Finset ℕ} {n : ℕ} {x : ZFSet.{0}} :
    ZFSet.pair (zfNat n) x ∈ codeSlalom s ↔ ∃ k ∈ s n, zfNat k = x := by
  rw [codeSlalom, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, m, k, hk, he⟩
    obtain ⟨hn, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := zfNat_injective hn
    exact ⟨k, hk, rfl⟩
  · rintro ⟨k, hk, rfl⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega k⟩, n, k, hk, rfl⟩

/-- The slalom property computed in the universe of sets is the slalom property. -/
theorem slalomPropertyIn_univ_iff :
    SlalomPropertyIn (Set.univ : Set ZFSet.{0}) ↔ SlalomProperty := by
  classical
  constructor
  · rintro ⟨D, -, hD, hS, hf⟩
    obtain ⟨e, he, heD⟩ := exists_enum_of_hasInjectionIn hD
      (let ⟨S, hS, _⟩ := hf _ (codeNatFun_mem_omegaFunsIn fun _ ↦ 0)
      ⟨S, hS⟩)
    have hfin (a : TopologyByExample.OmegaOne) (n : ℕ) :
        {k : ℕ | ZFSet.pair (zfNat n) (zfNat k) ∈ e a}.encard ≤ (n + 1 : ℕ) := by
      rw [← size_zfNat, ← zfNat_injective.encard_image]
      refine (Set.encard_le_encard ?_).trans
        (size_le_of_injection ((hS _ (he a)).2 _ (zfNat_mem_omega n)))
      rintro _ ⟨k, hk, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨zfNat_mem_omega k, hk⟩
    have hfin' (a : TopologyByExample.OmegaOne) (n : ℕ) :=
      Set.finite_of_encard_le_coe (hfin a n)
    refine ⟨fun a n ↦ (hfin' a n).toFinset, fun a n ↦ ?_, fun f ↦ ?_⟩
    · have h := hfin a n
      rwa [(hfin' a n).encard_eq_coe_toFinset_card, Nat.cast_le] at h
    · obtain ⟨S, hSD, N, hN, h⟩ := hf _ (codeNatFun_mem_omegaFunsIn f)
      obtain ⟨a, rfl⟩ := heD S hSD
      obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
      refine ⟨a, eventually_atTop.2 ⟨N, fun n hn ↦ (hfin' a n).mem_toFinset.2 ?_⟩⟩
      have := h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
      rwa [apply_codeNatFun] at this
  · rintro ⟨S, hS, hf⟩
    refine ⟨ZFSet.range fun a ↦ codeSlalom (S a), mem_univ _, ?_, fun s hs ↦ ?_, fun f hfF ↦ ?_⟩
    · rw [hasInjectionIn_univ_iff, card_aleph1In_univ, ← mk_omegaOne]
      simpa only [Cardinal.lift_id] using
        ZFSet.lift_card_range_le (f := fun a ↦ codeSlalom (S a))
    · obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hs
      refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      change HasInjectionIn _ _ (zfNat (n + 1))
      rw [hasInjectionIn_iff_size (mem_univ _) (mem_univ _)
        (size_zfNat (n + 1) ▸ ENat.natCast_ne_top _), size_zfNat]
      have hsub : {x | x ∈ ZFSet.sep (fun x ↦ ZFSet.pair (zfNat n) x ∈ codeSlalom (S a))
          ZFSet.omega} ⊆ zfNat '' (S a n : Set ℕ) := by
        intro x hx
        obtain ⟨k, hk, he⟩ := pair_mem_codeSlalom.1 (ZFSet.mem_sep.mp hx).2
        exact ⟨k, hk, he⟩
      refine (Set.encard_le_encard hsub).trans ?_
      rw [zfNat_injective.encard_image, Set.encard_coe_eq_coe_finsetCard]
      exact Nat.cast_le.2 (hS a n)
    · obtain ⟨a, ha⟩ := hf (decodeNatFun f)
      obtain ⟨N, hN⟩ := eventually_atTop.1 ha
      refine ⟨_, ZFSet.mem_range_self a, _, zfNat_mem_omega N, fun n hn hNn ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [← codeNatFun_decodeNatFun hfF, apply_codeNatFun]
      exact pair_mem_codeSlalom.2 ⟨_, hN n (zfNat_subset_iff.mp hNn), rfl⟩

assert_standard_axioms slalomPropertyIn_univ_iff

end TopologyByExample.Forcing
