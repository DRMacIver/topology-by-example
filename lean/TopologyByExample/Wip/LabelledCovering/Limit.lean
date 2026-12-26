/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LabelledCovering.Property
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Limits of sets of numbers along joint sets

Let each countable ordinal `γ` have a set `Y γ` of numbers, and let all neighbourhoods of a label
be joint for `F`. Then there is a set `S` of numbers such that for each `n` and each neighbourhood
of the label the ordinals `γ` for which `Y γ` and `S` agree below `n` form a joint set for `F`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Z U e h L O F K S n y : ZFSet.{u}}

/-- The ordinals with a label in the neighbourhood `O` whose sets of numbers agree with `S`
below `n`. The relation `K` gives the sets of numbers. -/
noncomputable def agree (N : Set ZFSet.{u}) [TransitiveModel N] (Z L K S n O : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun γ ↦ ∀ i ∈ n, ZFSet.pair γ i ∈ K ↔ i ∈ S) (near N Z L O)

theorem agree_subset : agree N Z L K S n O ⊆ aleph1In N := fun _ h ↦
  near_subset (ZFSet.mem_sep.mp h).1

/-- There is a limit of the sets of numbers. -/
theorem exists_limit (hZ : IsLabels N Z U) (hi : IsIndexing (aleph1In N) e) (he : e ∈ N)
    (hh : h ∈ N) (hL : L ∈ N) (hK : K ∈ N) (hy : y ∈ Z) (hF : F ∈ b3FinSubsetsIn N (aleph1In N))
    (hj : ∀ O ∈ U, Avoids O y → Joint (aleph1In N) e h (near N Z L O) F) :
    ∃ S ∈ N, S ⊆ ZFSet.omega ∧ ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ O ∈ U, Avoids O y →
      Joint (aleph1In N) e h (agree N Z L K S n O) F := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hZN := hZ.mem
  have hUN := hZ.nbhd_mem
  have hyN := trans hZN hy
  have hFN := fin_mem hO hF
  have h1 := b3FinSubsetsIn_mem hO
  have h2 := b3FinSubsetsIn_mem (prod_mem hw hO)
  have h3 := definable_jointFor he hh
  let one := zfNat.{u} 1
  have hone : one ∈ N := trans hw (zfNat_mem_omega 1)
  let R (n r b : ZFSet.{u}) : Prop := ∀ O ∈ U, (∀ k ∈ O, k ∉ y) →
    ∀ D ∈ b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N)),
      ∃ T ∈ b3FinSubsetsIn N (aleph1In N), (∀ δ ∈ T, (∃ z ∈ Z, ZFSet.pair δ z ∈ L ∧
        ∀ k ∈ O, k ∉ z) ∧ (∀ i ∈ n, ZFSet.pair δ i ∈ K ↔ ZFSet.pair i one ∈ r) ∧
          (ZFSet.pair δ n ∈ K ↔ b = one)) ∧ JointFor N e h D F T
  have hR : Definable3 N R := by
    unfold R
    generalize b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N)) = Q,
      b3FinSubsetsIn N (aleph1In N) = Q' at h1 h2
    tvdef [h3]
  obtain ⟨T, hT, hTf, hTR⟩ := exists_recursion_of_definable hw isOrdinal_omega
    (trans hw (zfNat_mem_omega 2)) (empty_mem_zfNat_two) hR
  let S := ZFSet.sep (fun i ↦ ZFSet.pair i one ∈ T) ZFSet.omega
  have hS : S ∈ N := sep_mem_of_definable (by tvdef) hw
  have hTfun := isFunction_of_isFunc hTf
  have hTp {n : ZFSet.{u}} (hn : n ∈ (ZFSet.omega : ZFSet.{u})) : ZFSet.pair n (apply T n) ∈ T :=
    pair_apply_mem hTfun ((dom_eq_of_isFunc hTf).symm ▸ hn)
  have hSm {n i : ZFSet.{u}} (hn : n ∈ (ZFSet.omega : ZFSet.{u})) (hi : i ∈ n) :
      ZFSet.pair i one ∈ restrict T n ↔ i ∈ S := by
    rw [pair_mem_restrict, ZFSet.mem_sep, and_iff_left hi, and_iff_right
      (isOrdinal_omega.isTransitive _ hn hi)]
  have hSn {n : ZFSet.{u}} (hn : n ∈ (ZFSet.omega : ZFSet.{u})) : apply T n = one ↔ n ∈ S := by
    rw [ZFSet.mem_sep, and_iff_right hn]
    exact ⟨fun h ↦ h ▸ hTp hn, fun h ↦ hTfun.2 _ _ _ (hTp hn) h⟩
  refine ⟨S, hS, ZFSet.sep_subset, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  induction n with
  | zero =>
    refine fun O hO ha ↦ (hj O hO ha).mono fun γ hγ ↦ ZFSet.mem_sep.mpr ⟨hγ, fun i hi ↦ ?_⟩
    exact (ZFSet.notMem_empty _ hi).elim
  | succ n ih =>
    have hn := zfNat_mem_omega.{u} n
    replace ih := ih hn
    -- one of the two values is possible
    have hex : ∃ b ∈ zfNat.{u} 2, ∀ O ∈ U, Avoids O y → Joint (aleph1In N) e h
        (ZFSet.sep (fun γ ↦ ZFSet.pair γ (zfNat n) ∈ K ↔ b = one)
          (agree N Z L K S (zfNat n) O)) F := by
      by_contra! hno
      obtain ⟨O, hO, ha, h4⟩ := hno one one_mem_zfNat_two
      obtain ⟨V, hV, hb, h5⟩ := hno ∅ empty_mem_zfNat_two
      have hsub {O' : ZFSet.{u}} (hs : O' ⊆ O ∪ V) :
          agree N Z L K S (zfNat n) (O ∪ V) ⊆ agree N Z L K S (zfNat n) O' := fun γ hγ ↦ by
        obtain ⟨h6, h7⟩ := ZFSet.mem_sep.mp hγ
        obtain ⟨h8, z, hz, h9, h10⟩ := mem_near.mp h6
        exact ZFSet.mem_sep.mpr ⟨mem_near.mpr ⟨h8, z, hz, h9, fun k hk ↦ h10 k (hs hk)⟩, h7⟩
      rcases (ih _ (hZ.union O hO V hV) (avoids_union.mpr ⟨ha, hb⟩)).split
        (A := ZFSet.sep (fun γ ↦ ZFSet.pair γ (zfNat n) ∈ K) (agree N Z L K S (zfNat n) (O ∪ V)))
        (B := ZFSet.sep (fun γ ↦ ZFSet.pair γ (zfNat n) ∉ K) (agree N Z L K S (zfNat n) (O ∪ V)))
        (fun γ hγ ↦ (em (ZFSet.pair γ (zfNat n) ∈ K)).imp (fun h ↦ ZFSet.mem_sep.mpr ⟨hγ, h⟩)
          fun h ↦ ZFSet.mem_sep.mpr ⟨hγ, h⟩) with h6 | h6
      · refine h4 (h6.mono fun γ hγ ↦ ?_)
        obtain ⟨h7, h8⟩ := ZFSet.mem_sep.mp hγ
        exact ZFSet.mem_sep.mpr ⟨hsub (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) h7,
          iff_of_true h8 rfl⟩
      · refine h5 (h6.mono fun γ hγ ↦ ?_)
        obtain ⟨h7, h8⟩ := ZFSet.mem_sep.mp hγ
        exact ZFSet.mem_sep.mpr ⟨hsub (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) h7,
          iff_of_false h8 empty_ne_zfNat_one⟩
    obtain ⟨b, hb, h4⟩ := hex
    have h5 := hTR _ hn ⟨b, hb, fun O hO' ha D hD ↦ by
      obtain ⟨T', hT', h6, h7⟩ := (h4 O hO' ha).exists_jointFor hi
        (fun _ h ↦ agree_subset (ZFSet.mem_sep.mp h).1) hD
      refine ⟨T', hT', fun δ hδ ↦ ?_, h7⟩
      obtain ⟨h8, h9⟩ := ZFSet.mem_sep.mp (h6 hδ)
      obtain ⟨h10, h11⟩ := ZFSet.mem_sep.mp h8
      exact ⟨(mem_near.mp h10).2, fun i hi ↦ (h11 i hi).trans (hSm hn hi).symm, h9⟩⟩
    refine fun O hO' ha ↦ joint_of_jointFor hi fun D hD ↦ ?_
    obtain ⟨T', hT', h6, h7⟩ := h5 O hO' ha D hD
    refine ⟨T', hT', fun δ hδ ↦ ?_, h7⟩
    obtain ⟨h8, h9, h10⟩ := h6 δ hδ
    refine ZFSet.mem_sep.mpr ⟨mem_near.mpr ⟨fin_subset hO hT' hδ, h8⟩, fun i hi ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    exacts [h10.trans (hSn hn), (h9 i hi).trans (hSm hn hi)]

end TopologyByExample.IndependentSplitting.Labelled
