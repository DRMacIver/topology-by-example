/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.FormulaMeta.Derive
import TopologyByExample.Forcing.BorelConjecture.CodedFunctions
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Comparing the dominating and reaping numbers in transitive models

To say that a cardinal characteristic is bounded by the size of a set, ask for
a witnessing family injecting into that set in the model. This formulation does
not require fixing a particular aleph or even assigning a cardinal to the set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- A dominating family of size at most that of `I` exists in the model. -/
@[expose] def DominatingLe (M : Set ZFSet.{u}) [TransitiveModel M] (I : ZFSet.{u}) : Prop :=
  ∃ D ∈ M, HasInjectionIn M D I ∧ IsDominatingIn M D

/-- A family of infinite subsets of ω deciding every subset of ω by containment
or disjointness. Closing under all tails gives this form of a reaping family. -/
@[expose] def Reaps (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : Prop :=
  (∀ b ∈ B, IsInfiniteSubOmega b) ∧ ∀ x ∈ powersetIn M ZFSet.omega,
    ∃ b ∈ B, b ⊆ x ∨ b ∩ x = ∅

/-- A reaping family of size at most that of `I` exists in the model. -/
@[expose] def ReapingLe (M : Set ZFSet.{u}) [TransitiveModel M] (I : ZFSet.{u}) : Prop :=
  ∃ B ∈ M, HasInjectionIn M B I ∧ Reaps M B

/-- Every reaping family bounds the size of a dominating family. -/
@[expose] def DominatingLeReaping (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ B ∈ M, Reaps M B → DominatingLe M B

derive_zf DominatingLe unfolding IsDominatingIn EventuallyLe
derive_zf Reaps unfolding IsInfiniteSubOmega
derive_zf ReapingLe
derive_zf DominatingLeReaping

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I J : ZFSet.{u}}

/-- A larger index set suffices for the same dominating family. -/
theorem DominatingLe.mono (h : DominatingLe M I) (hi : I ∈ M) (hj : J ∈ M)
    (hij : HasInjectionIn M I J) : DominatingLe M J := by
  obtain ⟨D, hD, hsize, hd⟩ := h
  exact ⟨D, hD, hasInjectionIn_trans hD hi hj hsize hij, hd⟩

/-- A larger index set suffices for the same reaping family. -/
theorem ReapingLe.mono (h : ReapingLe M I) (hi : I ∈ M) (hj : J ∈ M)
    (hij : HasInjectionIn M I J) : ReapingLe M J := by
  obtain ⟨B, hB, hsize, hb⟩ := h
  exact ⟨B, hB, hasInjectionIn_trans hB hi hj hsize hij, hb⟩

/-- With large dominating number, no small set indexes a dominating family. -/
theorem not_dominatingLe_of_small (hd : ¬ DominatingNumberEqAleph1In M) (hI : I ∈ M)
    (hs : SmallIn M I) : ¬ DominatingLe M I :=
  fun h ↦ hd (h.mono hI aleph1In_mem hs)

/-- No countable family dominates. -/
theorem not_dominatingLe_omega : ¬ DominatingLe M ZFSet.omega := by
  rintro ⟨D, hD, hc, hsub, hd⟩
  obtain ⟨b, hb, hb'⟩ := BorelIn.exists_bound_of_countable hD hc hsub
  have hbM := mem_omegaFunsIn.mpr ⟨hb, BorelIn.isFunc_code b⟩
  obtain ⟨g, hg, hsucc⟩ := rnd_exists_succ_fun hbM
  obtain ⟨a, ha, k, hk, hle⟩ := hd g hg
  obtain ⟨a, rfl, -⟩ := BorelIn.exists_code_in (hsub ha)
  obtain ⟨N, hN⟩ := hb' a ha
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  let n := max k N
  have hn := zfNat_mem_omega.{u} n
  have h := hle _ hn (zfNat_subset_iff.mpr (le_max_left k N))
  rw [hsucc _ hn, BorelIn.apply_code, BorelIn.apply_code] at h
  exact ZFSet.mem_irrefl _ (zfNat_subset_iff.mpr (hN n (le_max_right _ _))
    (h (ZFSet.mem_insert _ _)))

/-- No countable family reaps. At stage `n` choose two fresh elements of the
`n`th member, placing only the first into the splitting set. -/
theorem not_reapingLe_omega : ¬ ReapingLe M ZFSet.omega := by
  rintro ⟨B, hB, hc, hi, hr⟩
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨b, hb, -⟩ := hr _ ((mem_powersetIn hw).mpr ⟨hw, fun _ h ↦ h⟩)
  obtain ⟨Q, hQ, hQf, hQs⟩ := hasSurjectionIn_of_hasInjectionIn hB hw hb hc
  obtain ⟨T, hT, hTf, hrec⟩ := exists_recursion_of_definable hw isOrdinal_omega (prod_mem hw hw)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩)
    (R := fun n t p ↦ ∃ i ∈ apply Q n, ∃ j ∈ apply Q n, p = ZFSet.pair i j ∧ i ∈ j ∧
      ∀ m ∈ n, ∀ x ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega, apply t m = ZFSet.pair x y → y ∈ i)
    (by in_model)
  have key (n) (hn : n ∈ ZFSet.omega) :
      ∃ i ∈ apply Q n, ∃ j ∈ apply Q n, apply T n = ZFSet.pair i j ∧ i ∈ j ∧
        ∀ m ∈ n, ∀ x ∈ ZFSet.omega, ∀ y ∈ ZFSet.omega, apply T m = ZFSet.pair x y → y ∈ i := by
    have hsub := isOrdinal_omega.isTransitive _ hn
    have ht {m} (hm : m ∈ n) := apply_restrict (isFunction_of_isFunc hTf)
      ((dom_eq_of_isFunc hTf).symm ▸ hsub hm) hm
    have hfin : {m | m ∈ n}.Finite := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact finite_zfNat k
    choose! X hX Y hY hXY using fun m (hm : m ∈ n) ↦
      ZFSet.mem_prod.mp (apply_mem_codomain hTf (hsub hm))
    obtain ⟨k, hk, hbound⟩ := exists_omega_bound_finite (hfin.image Y) (by
      rintro _ ⟨m, hm, rfl⟩
      exact hY m hm)
    have h := hi _ (apply_mem_codomain hQf hn)
    obtain ⟨i, hi, hki⟩ := h.2 _ hk
    obtain ⟨j, hj, hij⟩ := h.2 _ (h.1 hi)
    obtain ⟨a, ha, b, hb, he, hab, hhigh⟩ := hrec n hn
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨h.1 hi, h.1 hj⟩, i, hi, j, hj, rfl, hij, by
        intro m hm x hx y hy heq
        rw [ht hm, hXY m hm] at heq
        rw [← (ZFSet.pair_inj.mp heq).2]
        exact (isOrdinal_omega.mem (h.1 hi)).isTransitive _ hki
          (hbound _ (Set.mem_image_of_mem Y hm))⟩
    exact ⟨a, ha, b, hb, he, hab, fun m hm x hx y hy h ↦
      hhigh m hm x hx y hy ((ht hm).trans h)⟩
  let C := ZFSet.sep (fun i ↦ ∃ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
    apply T n = ZFSet.pair i j) ZFSet.omega
  have hC : C ∈ M := by in_model
  obtain ⟨c, hc, h⟩ := hr C ((mem_powersetIn hw).mpr ⟨hC, ZFSet.sep_subset⟩)
  obtain ⟨n, hn, hnc⟩ := hQs c hc
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hQf) hnc
  obtain ⟨i, h1, j, h2, hij, hlt, hhigh⟩ := key n hn
  have hiw := (hi _ hc).1 h1
  have hjw := (hi _ hc).1 h2
  rcases h with hs | hs
  · obtain ⟨-, m, hm, k, hk, hjk⟩ := ZFSet.mem_sep.mp (hs h2)
    obtain ⟨x, -, y, -, hxy, hlt', hhigh'⟩ := key m hm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hjk.symm.trans hxy)
    rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hm) with h | rfl | h
    · exact ZFSet.mem_irrefl _ (hhigh' n h _ hiw _ hjw hij)
    · exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp (hij.symm.trans hjk)).1 ▸ hlt)
    · exact ZFSet.mem_asymm hlt' ((isOrdinal_omega.mem hjw).isTransitive _ hlt
        (hhigh m h _ hjw _ hk hjk))
  · exact ZFSet.notMem_empty i (hs ▸ ZFSet.mem_inter.mpr
      ⟨h1, ZFSet.mem_sep.mpr ⟨hiw, n, hn, j, hjw, hij⟩⟩)

/-- The least possible dominating number cannot exceed the reaping number. -/
theorem DominatingLeReaping.of_aleph1 (hd : DominatingNumberEqAleph1In M) :
    DominatingLeReaping M :=
  fun B hB hr ↦ (show DominatingLe M (aleph1In M) from hd).mono aleph1In_mem hB
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hB omega_mem fun hc ↦
      not_reapingLe_omega ⟨B, hB, hc, hr⟩)

end TopologyByExample.Forcing.Internal
