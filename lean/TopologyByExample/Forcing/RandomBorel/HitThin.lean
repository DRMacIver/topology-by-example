/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Width
import Mathlib.Combinatorics.Pigeonhole

/-!
# Hits of coordinates, and thinning a set of coordinates

A hit relation `H` tells, for a level `n` and a member `x` of a set `X`, which values `i` hit `x` at
the coordinate `k`. It is *sparse* if at each level there is a number `K` such that `K` different
members of `X` are never hit by one value at a large coordinate.

Let `A` be a function on an infinite set of coordinates such that the sets `A k` have at most `b`
elements. For a sparse relation we can pass to an infinite subset of the coordinates such that all
but finitely many members of `X` are hit by the values in `A k` only for finitely many `k`. Indeed,
we choose members which are hit at all remaining coordinates, one after the other. By the pigeonhole
principle this stops after at most `b * K` steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHits

open TransitiveModel PartitionForcing

/-- At the level `n` the value `i` hits `x` at the coordinate `k`. -/
def Hits (H n x k i : ZFSet.{u}) : Prop :=
  ZFSet.pair n (ZFSet.pair x (ZFSet.pair k i)) ∈ H

/-- At each level there is a number `K` such that no value at a large coordinate hits all members
of a given set of at least `K` members of `X`. -/
def IsSparse (H X : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∃ K : ℕ, ∀ F : Finset ZFSet.{u}, (∀ x ∈ F, x ∈ X) → K ≤ F.card →
    ∃ N : ℕ, ∀ k : ℕ, N ≤ k → ∀ i ∈ ZFSet.omega.{u}, ∃ x ∈ F, ¬ Hits H n x (zfNat k) i

variable {M : Set ZFSet.{u}} [TransitiveModel M] {H X S A n b : ZFSet.{u}}

/-- The relation between a coordinate and a member which is hit by a listed value is definable. -/
theorem definable_hits (hH : H ∈ M) (hn : n ∈ M) (hA : A ∈ M) {x : ZFSet.{u}} (hx : x ∈ M) :
    Definable1 M fun k ↦ ∃ i ∈ ZFSet.omega.{u}, Hits H n x k i ∧
      ∃ a ∈ ran A, ZFSet.pair k a ∈ A ∧ i ∈ a := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hr := ran_mem hA
  unfold Hits
  zfdef

omit [TransitiveModel M] in
private theorem card_lt {K c m : ℕ} {A : ZFSet.{u}} {F : Finset ZFSet.{u}}
    (hc : size A ≤ c)
    (hhit : ∀ x ∈ F, ∃ i ∈ ZFSet.omega.{u}, Hits H n x (zfNat m) i ∧ i ∈ A)
    (hK : ∀ F' ⊆ F, K ≤ F'.card → ∀ i ∈ ZFSet.omega.{u}, ∃ x ∈ F', ¬ Hits H n x (zfNat m) i) :
    F.card ≤ c * K := by
  classical
  have hAf : {i | i ∈ A}.Finite := Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (by simp) hc)
  have hAc : hAf.toFinset.card ≤ c := by
    have h : {i | i ∈ A}.encard ≤ c := hc
    rw [hAf.encard_eq_coe_toFinset_card] at h
    exact_mod_cast h
  choose! f hfω hf hfA using hhit
  by_contra! hlt
  obtain ⟨i, hi, h⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to
    (s := F) (t := hAf.toFinset) (f := f) (n := K) (by simpa using hfA)
    ((Nat.mul_le_mul_right K hAc).trans_lt hlt)
  obtain ⟨x, hx, hn⟩ := hK _ (Finset.filter_subset _ _) h.le i <| by
    obtain ⟨x, hx⟩ := Finset.card_pos.mp ((Nat.zero_le _).trans_lt h)
    obtain ⟨hx, he⟩ := Finset.mem_filter.mp hx
    exact he ▸ hfω x hx
  obtain ⟨hx, he⟩ := Finset.mem_filter.mp hx
  exact hn (he ▸ hf x hx)

/-- After passing to an infinite set of coordinates, all but finitely many members of `X` avoid the
listed values at all large coordinates. -/
theorem thin (hH : H ∈ M) (hs : IsSparse H X) (hX : X ∈ M) (hn : n ∈ ZFSet.omega) (hS : S ∈ M)
    (hinf : IsInfiniteSubOmega S) (hA : A ∈ M) (hAf : IsFunction A) (hAd : S ⊆ dom A)
    (hb : b ∈ ZFSet.omega) (hw : ∀ m ∈ S, HasInjectionIn M (apply A m) b) :
    ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧ ∃ C ∈ M, C ⊆ X ∧ IsCountableIn M C ∧
      ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ m ∈ T, N ⊆ m → ∀ i ∈ ZFSet.omega,
        Hits H n x m i → i ∉ apply A m := by
  classical
  obtain ⟨K, hK⟩ := hs n hn
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp hb
  have hnM : n ∈ M := trans omega_mem hn
  -- Members which are hit at all coordinates of an infinite set.
  have hcard {T : ZFSet.{u}} (hTS : T ⊆ S) (hT : IsInfiniteSubOmega T) {F : Finset ZFSet.{u}}
      (hF : ∀ x ∈ F, x ∈ X)
      (hh : ∀ x ∈ F, ∀ m ∈ T, ∃ i ∈ ZFSet.omega.{u}, Hits H n x m i ∧ i ∈ apply A m) :
      F.card ≤ c * K := by
    have h : ∀ F' ∈ F.powerset, ∃ N : ℕ, K ≤ F'.card → ∀ k : ℕ, N ≤ k → ∀ i ∈ ZFSet.omega.{u},
        ∃ x ∈ F', ¬ Hits H n x (zfNat k) i := by
      intro F' hF'
      by_cases hc : K ≤ F'.card
      · obtain ⟨N, hN⟩ := hK F' (fun x hx ↦ hF x (Finset.mem_powerset.mp hF' hx)) hc
        exact ⟨N, fun _ ↦ hN⟩
      · exact ⟨0, fun h ↦ (hc h).elim⟩
    choose! g hg using h
    obtain ⟨m, hm, hlt⟩ := hT.2 _ (zfNat_mem_omega (F.powerset.sup g))
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hT.1 hm)
    refine card_lt (A := apply A (zfNat m)) ?_ (fun x hx ↦ hh x hx _ hm) fun F' hF' hc ↦
      hg F' (Finset.mem_powerset.mpr hF') hc m
        ((Finset.le_sup (Finset.mem_powerset.mpr hF')).trans (zfNat_mem_iff.mp hlt).le)
    simpa only [size_zfNat] using size_le_of_injection (hw _ (hTS hm))
  -- Choose such members as long as possible.
  have key : ∀ d : ℕ, ∀ T ∈ M, T ⊆ S → IsInfiniteSubOmega T → ∀ F : Finset ZFSet.{u},
      (∀ x ∈ F, x ∈ X) →
      (∀ x ∈ F, ∀ m ∈ T, ∃ i ∈ ZFSet.omega.{u}, Hits H n x m i ∧ i ∈ apply A m) →
      c * K + 1 = F.card + d → ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧ ∃ F : Finset ZFSet.{u},
        (∀ x ∈ F, x ∈ X) ∧ ∀ x ∈ X, x ∉ F → ∃ N ∈ ZFSet.omega, ∀ m ∈ T, N ⊆ m →
          ∀ i ∈ ZFSet.omega, Hits H n x m i → i ∉ apply A m := by
    intro d
    induction d with
    | zero =>
      intro T _ hTS hT F hF hh he
      have := hcard hTS hT hF hh
      omega
    | succ d ih =>
      intro T hTM hTS hT F hF hh he
      by_cases hex : ∃ x ∈ X, x ∉ F ∧ ∀ N ∈ ZFSet.omega.{u}, ∃ m ∈ T, N ⊆ m ∧
          ∃ i ∈ ZFSet.omega, Hits H n x m i ∧ i ∈ apply A m
      · obtain ⟨x, hx, hxF, hinf'⟩ := hex
        have hap {k : ZFSet.{u}} (hk : k ∈ T) {i : ZFSet.{u}} :
            (∃ a ∈ ran A, ZFSet.pair k a ∈ A ∧ i ∈ a) ↔ i ∈ apply A k := by
          have hp := pair_apply_mem hAf (hAd (hTS hk))
          exact ⟨fun ⟨a, _, ha, hi⟩ ↦ apply_eq_of_mem hAf ha ▸ hi,
            fun hi ↦ ⟨_, mem_ran.mpr ⟨_, hp⟩, hp, hi⟩⟩
        let T' := ZFSet.sep (fun k ↦ ∃ i ∈ ZFSet.omega.{u}, Hits H n x k i ∧
          ∃ a ∈ ran A, ZFSet.pair k a ∈ A ∧ i ∈ a) T
        have hT' {k : ZFSet.{u}} : k ∈ T' ↔ k ∈ T ∧ ∃ i ∈ ZFSet.omega.{u}, Hits H n x k i ∧
            i ∈ apply A k := by
          rw [ZFSet.mem_sep]
          exact and_congr_right fun hk ↦ by simp only [hap hk]
        have hsub : T' ⊆ T := fun k hk ↦ (hT'.mp hk).1
        refine ih T' (sep_mem_of_definable (definable_hits hH hnM hA (trans hX hx)) hTM)
          (hsub.trans hTS) ⟨hsub.trans hT.1, fun N hN ↦ ?_⟩ (insert x F) ?_ ?_ ?_
        · obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
          obtain ⟨m, hm, hNm, h⟩ := hinf' _ (zfNat_mem_omega (N + 1))
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hT.1 hm)
          exact ⟨_, hT'.mpr ⟨hm, h⟩, zfNat_mem_iff.mpr (zfNat_subset_iff.mp hNm)⟩
        · simpa using ⟨hx, hF⟩
        · intro y hy m hm
          rcases Finset.mem_insert.mp hy with rfl | hy
          · exact (hT'.mp hm).2
          · exact hh y hy m (hsub hm)
        · rw [Finset.card_insert_of_notMem hxF]
          omega
      · push Not at hex
        exact ⟨T, hTM, hTS, hT, F, hF, fun x hx hxF ↦ hex x hx hxF⟩
  obtain ⟨T, hT, hTS, hTi, F, hF, h⟩ := key (c * K + 1) S hS (fun _ h ↦ h) hinf ∅ (by simp)
    (by simp) (by simp)
  obtain ⟨C, hC, he⟩ := PartitionForcing.finite_mem (V := M) F.finite_toSet
    fun x hx ↦ trans hX (hF x hx)
  have heC (x : ZFSet.{u}) : x ∈ C ↔ x ∈ F := by simpa using he x
  refine ⟨T, hT, hTS, hTi, C, hC, fun x hx ↦ hF x ((heC x).mp hx), ?_,
    fun x hx hxC ↦ h x hx fun h ↦ hxC ((heC x).mpr h)⟩
  have hsz : size C = F.card := by
    have : {x | x ∈ C} = (F : Set ZFSet.{u}) := Set.ext fun x ↦ by simpa using heC x
    rw [size, this, Set.encard_coe_eq_coe_finsetCard]
  have hcM : zfNat.{u} F.card ∈ M := trans omega_mem (zfNat_mem_omega _)
  exact isCountableIn_of_hasInjectionIn hC hcM
    ((hasInjectionIn_iff_size hC hcM (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr
      (by rw [hsz, size_zfNat]))
    (hasInjectionIn_of_subset hcM (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _)))

end TopologyByExample.Forcing.LaverHits
