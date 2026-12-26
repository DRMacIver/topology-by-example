/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.Extend
public import TopologyByExample.Forcing.BoundedQSet.QSet
import all TopologyByExample.Forcing.BoundedQSet.QSet
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Relative `F_σ` sets from the one-sided coding

The generic object of the one-sided coding for `Y` gives a set of natural numbers which almost
contains the row `i` of the almost disjoint family if and only if `i ∈ Y`. If there is such a set
for each set of indices, then the characteristic functions of the rows form an uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing
open BoundedQSet (Ev ev_iff Has Free IsRow Has.mono definable_has definable_free empty_mem_two
  one_mem_two not_free)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y : ZFSet.{u}}

/-- The set `P` almost contains exactly those rows with index in `I` whose index belongs to `Y`. -/
def Codes (I A Y P : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, i ∈ Y ↔ ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair i (zfNat k) ∈ A → zfNat k ∈ P

/-- The generic object of the one-sided coding gives a set which codes `Y`. -/
theorem Setting.exists_codes (M : CTM.{u}) {B A e Y : ZFSet.{u}} (S : Setting M.carrier B A e Y)
    {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier} {hY : Y ∈ M.carrier}
    {H : Set ZFSet.{u}} (hH : IsGeneric (codePoset M.carrier aleph1In_mem hB hA he hY) H) :
    ∃ P ∈ (M.extend _ hH).carrier, Codes (aleph1In M.carrier) A Y P := by
  let Q := codePoset M.carrier aleph1In_mem hB hA he hY
  let W := (M.extend _ hH).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension _ hH.one_mem
  have hgW : genericSet Q H ∈ W := genericSet_mem_genericExtension _ hH.toIsFilter
  have hgH {p} : p ∈ genericSet Q H ↔ p ∈ H := mem_genericSet hH.subset
  have h1 : zfNat.{u} 1 ∈ W := trans omega_mem (zfNat_mem_omega 1)
  have h1' : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hhas := definable_has (V := W) (hsub he)
  have hhasM := definable_has (V := M.carrier) he
  have hfr := definable_free (V := M.carrier) he
  have hC := S.memC
  refine ⟨ZFSet.sep (fun k ↦ ¬∃ p ∈ genericSet Q H, Has e p k (zfNat 1)) ZFSet.omega,
    sep_mem_of_definable (by zfdef [hhas]) omega_mem, fun i hi ↦ ⟨fun hiY ↦ ?_, fun h ↦ ?_⟩⟩
  · have hiM := trans aleph1In_mem hi
    obtain ⟨q, hqH, hq⟩ := hH.meets_dense (ZFSet.sep (fun q ↦ ∃ m ∈ ZFSet.omega.{u},
      ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → ZFSet.pair i k ∈ A → ¬Free e q k) (Cnd M.carrier B A e Y))
      (sep_mem_of_definable (by zfdef [hfr]) hC) fun p hp ↦ by
        obtain ⟨q, hq, hqp, -, h⟩ := S.exists_decide hp (empty_mem _) hi (m := 0)
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, ev_iff.mpr h⟩, codePoset_le.mpr ⟨hq, hp, hqp⟩⟩
    obtain ⟨hqC, hq⟩ := ZFSet.mem_sep.mp hq
    filter_upwards [ev_iff.mp hq, S.no_ones hqC hi hiY] with k h₁ h₂ hkA
    refine ZFSet.mem_sep.mpr ⟨zfNat_mem_omega k, fun ⟨p, hp, hhp⟩ ↦ ?_⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hH.directed (hgH.mp hp) hqH
    exact S.single (hH.subset hr) (zfNat_mem_omega k)
      (((not_free.mp (h₁ hkA)).resolve_right (h₂ hkA)).mono (codePoset_le.mp hrq).2.2)
      (hhp.mono (codePoset_le.mp hrp).2.2)
  · by_contra hiY
    have hiM := trans aleph1In_mem hi
    obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp h
    have hmM : zfNat.{u} m ∈ M.carrier := trans omega_mem (zfNat_mem_omega m)
    obtain ⟨q, hqH, hq⟩ := hH.meets_dense (ZFSet.sep (fun q ↦ ∃ k ∈ ZFSet.omega.{u},
      zfNat m ⊆ k ∧ ZFSet.pair i k ∈ A ∧ Has e q k (zfNat 1)) (Cnd M.carrier B A e Y))
      (sep_mem_of_definable (by zfdef [hhasM]) hC) fun p hp ↦ by
        obtain ⟨k, hk, hkA, hk0⟩ := Filter.frequently_atTop.mp (S.not_zeros hp hi hiY) m
        have hkω := zfNat_mem_omega.{u} k
        have hsub := zfNat_subset_iff.{u}.mpr hk
        by_cases hf : Free e p (zfNat k)
        · obtain ⟨q, hq, hqp, -, h⟩ := S.exists_fill hp (F := zfNat k) (w := zfNat (k + 1))
            (trans omega_mem hkω) (trans omega_mem (zfNat_mem_omega _)) (k + 1)
          have hk' : zfNat.{u} k ∈ zfNat (k + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, _, hkω, hsub, hkA,
            (h _ hk' (ZFSet.mem_irrefl _) hf).1 hk'⟩, codePoset_le.mpr ⟨hq, hp, hqp⟩⟩
        · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, _, hkω, hsub, hkA, (not_free.mp hf).resolve_left hk0⟩,
            codePoset_le.mpr ⟨hp, hp, fun _ h ↦ h⟩⟩
    obtain ⟨-, k, hk, hmk, hkA, hh⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact (ZFSet.mem_sep.mp (hm k (zfNat_subset_iff.mp hmk) hkA)).2 ⟨q, hgH.mpr hqH, hh⟩

/-- **A `Q`-set from one-sided codes of rows.** If the rows of `A` have characteristic functions
which are different from each other, and all sets of indices are coded, then there is an uncountable
`Q`-set. -/
theorem existsQSetIn_of_rows (hA : A ∈ V)
    (hpoint : ∀ i ∈ aleph1In V, ∃ x ∈ cantorRealsIn V, IsRow A x i)
    (hindex : ∀ x, ∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V, IsRow A x i → IsRow A x j → i = j)
    (hsep : ∀ Z ∈ V, Z ⊆ aleph1In V → ∃ P ∈ V, Codes (aleph1In V) A Z P) : ExistsQSetIn V := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hR := cantorRealsIn_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have hrow : Definable2 V (IsRow A) := by unfold IsRow; zfdef
  let X := ZFSet.sep (fun x ↦ ∃ i ∈ aleph1In V, IsRow A x i) (cantorRealsIn V)
  have hX : X ∈ V := sep_mem_of_definable (by zfdef [hrow]) hR
  have hXp {x} (hx : x ∈ X) : IsPoint x := (mem_cantorRealsIn.mp (ZFSet.mem_sep.mp hx).1).2
  refine ⟨X, hX, fun hc ↦ ?_, ZFSet.sep_subset, fun Z hZ hZX ↦ ?_⟩
  · obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := fun i x ↦ IsRow A x i) h1 hX
      (by zfdef [hrow]) fun i hi ↦ by
        obtain ⟨x, hx, h⟩ := hpoint i hi
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, i, hi, h⟩, h⟩
    refine not_isCountableIn_aleph1In (hasInjectionIn_trans h1 hX hω
      ⟨g, hg, hgf, fun i hi j hj x _ hix hjx ↦ ?_⟩ hc)
    have h₁ := hgs i hi
    have h₂ := hgs j hj
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hix] at h₁
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hjx] at h₂
    exact hindex _ i hi j hj h₁ h₂
  let I := ZFSet.sep (fun i ↦ ∃ x ∈ Z, IsRow A x i) (aleph1In V)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef [hrow]) h1
  obtain ⟨P, hP, hPs⟩ := hsep I hI ZFSet.sep_subset
  have hB := rndBinSeqs_mem (M := V)
  have hPB := powersetIn_mem hB
  -- The branches of the `m`-th tree have their ones beyond `m` in `P`.
  let In (m s : ZFSet.{u}) := ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → ZFSet.pair k (zfNat 1) ∈ s → k ∈ P
  have hIn : Definable2 V In := by unfold In; zfdef
  let Eq (m T : ZFSet.{u}) := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ In m s
  have hEq : Definable2 V Eq := by unfold Eq; zfdef [hIn]
  have hex : ∀ m ∈ ZFSet.omega.{u}, ∃ T ∈ powersetIn V rndBinSeqs.{u}, Eq m T := fun m hm ↦ by
    have hmV := trans hω hm
    exact ⟨ZFSet.sep (In m) rndBinSeqs, (mem_powersetIn hB).mpr
      ⟨sep_mem_of_definable (by zfdef [hIn]) hB, ZFSet.sep_subset⟩,
      fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hω hPB hEq hex
  have hgm {m} (hm : m ∈ ZFSet.omega) : ZFSet.pair m (apply g m) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hm)
  refine ⟨ran g, ran_mem hg, isCountableIn_of_hasSurjectionIn (ran_mem hg) hω
    ⟨g, hg, ⟨fun z hz ↦ ?_, hgf.2⟩, fun T hT ↦ ?_⟩ isCountableIn_omega, fun x hx ↦ ?_⟩
  · obtain ⟨m, hm, T, hT, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hm, mem_ran.mpr ⟨m, hz⟩⟩
  · obtain ⟨m, hm⟩ := mem_ran.mp hT
    exact ⟨m, (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1, hm⟩
  obtain ⟨i, hi, hxi⟩ := (ZFSet.mem_sep.mp hx).2
  constructor
  · intro hxZ
    obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp
      ((hPs i hi).mp (ZFSet.mem_sep.mpr ⟨hi, x, hxZ, hxi⟩))
    refine ⟨_, mem_ran.mpr ⟨_, hgm (zfNat_mem_omega a)⟩, fun s hs hsx ↦ ?_⟩
    refine (hgs _ (zfNat_mem_omega a) s hs).mpr fun k hk hak hks ↦ ?_
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ha k (zfNat_subset_iff.mp hak) ((hxi _ hk).mp (hsx hks))
  · rintro ⟨T, hT, hxT⟩
    obtain ⟨m, hm⟩ := mem_ran.mp hT
    have hmω := (ZFSet.pair_mem_prod.mp (hgf.1 hm)).1
    have hT' := hgs m hmω
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hm] at hT'
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmω
    have hiI : i ∈ I := (hPs i hi).mpr (Filter.eventually_atTop.mpr ⟨m, fun k hmk hkA ↦ by
      have hk := zfNat_mem_omega.{u} k
      have hkx := (hxi _ hk).mpr hkA
      obtain ⟨s, hs, hsx, hks, -⟩ := exists_node_above (hXp hx) empty_mem_rndBinSeqs (k + 1)
      obtain ⟨c, hc⟩ := mem_dom.mp (hks (zfNat_mem_iff.mpr (Nat.lt_succ_self k)))
      obtain rfl := (isFunction_of_isFunc (hXp hx)).2 _ _ _ (hsx hc) hkx
      exact (hT' s hs).mp (hxT s hs hsx) _ hk (zfNat_subset_iff.mpr hmk) hc⟩)
    obtain ⟨-, y, hy, hyi⟩ := ZFSet.mem_sep.mp hiI
    exact hxi.unique (hXp hx) (hXp (hZX hy)) hyi ▸ hy

/-- **A `Q`-set from one-sided codes.** If all sets of indices are coded, then there is an
uncountable `Q`-set. -/
theorem existsQSetIn_of_codes (S : BoundedQSet.Setting V B A e Y)
    (hsep : ∀ Z ∈ V, Z ⊆ aleph1In V → ∃ P ∈ V, Codes (aleph1In V) A Z P) : ExistsQSetIn V :=
  existsQSetIn_of_rows S.memA (fun _ hi ↦ S.exists_row_point hi)
    (fun _ _ hi _ hj ↦ S.index_unique hi hj) hsep

end TopologyByExample.Forcing.OneSidedCoding
