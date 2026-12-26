/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Ordinary

/-!
# Removing an eventual list from an array

Localize the matrix on pairs of parameters and letters. After discarding
finitely many early coordinates of the list there is room for a second
list of the same width. The entries outside the first list form a new
matrix with only finitely many entries at each pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace

open TransitiveModel PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S B X D L e d : ZFSet.{u}} {b c r : ℕ → ℕ}

/-- The nonempty columns at each pair are bounded. -/
def Sparse (S D e : ZFSet.{u}) : Prop :=
  ∀ u ∈ S, ∀ l ∈ D, ∀ᶠ n in atTop, ∀ x ∈ ZFSet.omega, ¬ entry e u l (zfNat n) x

/-- Delete an initial segment to reserve space for a second list. -/
theorem Budget.reserve (hr : Budget M r) (hc : ∀ n, r n ^ 4 ≤ c n)
    (hL : Slim V ZFSet.omega r L) :
    ∃ T, Slim V ZFSet.omega r T ∧ (∀ᶠ n in atTop, slice L n ⊆ slice T n) ∧
      ∀ W, Slim V ZFSet.omega r W → Slim V ZFSet.omega c (T ∪ W) := by
  obtain ⟨k, hk⟩ := hr.grows 2
  let R j x := zfNat k ⊆ j ∧ row L j x
  let T := ZFSet.pairSep R ZFSet.omega ZFSet.omega
  have hT : T ∈ V := by
    have h₁ := trans (omega_mem (M := V)) (zfNat_mem_omega k)
    have h₂ := hL.mem
    exact pairSep_mem (by unfold R row; zfdef) omega_mem omega_mem
  have hsub : T ⊆ L := by
    intro z hz
    obtain ⟨_, _, _, _, rfl, _, hh⟩ := ZFSet.mem_pairSep.mp hz
    exact hh
  have ht : Slim V ZFSet.omega r T :=
    ⟨hT, fun _ h ↦ hL.sub (hsub h), fun n ↦
      (Set.encard_le_encard (slice_mono hsub n)).trans (hL.bound n)⟩
  refine ⟨T, ht, ?_, ?_⟩
  · filter_upwards [Filter.eventually_ge_atTop k] with n hn
    exact fun _ hx ↦ Filling.pair_mem_pairSep.mpr ⟨zfNat_mem_omega n,
      (ZFSet.pair_mem_prod.mp (hL.sub hx)).2, zfNat_subset_iff.mpr hn, hx⟩
  intro W hW
  refine ⟨union_mem hT hW.mem, fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ ht.sub h)
    (fun h ↦ hW.sub h), fun n ↦ ?_⟩
  rcases lt_or_ge n k with hn | hn
  · have h : slice (T ∪ W) n ⊆ slice W n := by
      intro x hx
      refine (ZFSet.mem_union.mp hx).resolve_left fun he ↦ ?_
      exact hn.not_ge (zfNat_subset_iff.mp (Filling.pair_mem_pairSep.mp he).2.2.1)
    exact (Set.encard_le_encard h).trans ((hW.bound n).trans
      (Nat.cast_le.mpr ((Nat.le_self_pow (by decide : 4 ≠ 0) _).trans (hc n))))
  have h : slice (T ∪ W) n ⊆ slice T n ∪ slice W n := fun _ hx ↦ ZFSet.mem_union.mp hx
  refine (Set.encard_le_encard h).trans ((Set.encard_union_le _ _).trans
    ((add_le_add (ht.bound n) (hW.bound n)).trans ?_))
  rw [← Nat.cast_add]
  refine Nat.cast_le.mpr (le_trans ?_ (hc n))
  rw [← two_mul]
  exact (Nat.mul_le_mul_right (r n) (hk n hn)).trans
    (by rw [← sq]; exact Nat.pow_le_pow_right (hr.one n) (by decide))

namespace Matrix

/-- One list eventually catches each individual row at each parameter. -/
theorem localize (hmv : M ⊆ V) (F : Frame V S X B) (hl : Localizes M V S B)
    (hD : D ∈ B) (he : Matrix S B b e D) (hb : Bound M b) (hc : Budget M c) :
    ∃ L, Slim V ZFSet.omega c L ∧ ∀ u ∈ S, ∀ l ∈ D,
      ∀ᶠ n in atTop, ∀ x ∈ ZFSet.omega, entry e u l (zfNat n) x → row L (zfNat n) x := by
  obtain ⟨H, hH, hmem⟩ := box hb
  let G z j x := (unpack z).2 ∈ D ∧ x ∈ ZFSet.omega ∧ entry e (unpack z).1 (unpack z).2 j x
  have h := F.alg
  have hω := F.naturals
  have ht : Table S B H G := by
    refine ⟨?_, ?_⟩
    · unfold G entry
      trace_def h [binary_row h he.test]
    rintro z hz j hj x _ ⟨hd, hx, hr⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    exact (hmem n x).mpr (he.bound _ (h.projections hz).1 _ hd n _ hx hr)
  have hsmall (r) (hr : Budget M r) (z) (hz : z ∈ S) :
      ∀ᶠ n in atTop, (entries S G z n).encard ≤ r n := by
    refine Filter.Eventually.of_forall fun n ↦ le_trans ?_ (Nat.cast_le.mpr (hr.one n))
    rw [Nat.cast_one]
    refine Set.encard_le_one_iff.mpr ?_
    rintro x y ⟨_, hd, hx, h₁⟩ ⟨_, _, hy, h₂⟩
    exact he.unique _ (h.projections hz).1 _ hd _ (zfNat_mem_omega _) _ hx _ hy h₁ h₂
  obtain ⟨L, hL, hh⟩ := hl.many h hmv hH ht hc hsmall
  refine ⟨_, hL, fun u hu l hl ↦ ?_⟩
  filter_upwards [hh _ (h.pair hu (h.sub hD hl))] with n hn
  intro x hx hr
  exact hn (show x ∈ entries S G (ZFSet.pair u l) n from
    ⟨h.nat hx, by simpa only [G, unpack_pair] using And.intro hl (And.intro hx hr)⟩)

omit [TransitiveModel V] in
/-- The matrix of entries missed by a fixed list. -/
theorem outside (F : Frame V S X B) (hD : D ∈ B) (he : Matrix S B b e D) (hL : L ∈ B) :
    ∃ d, Matrix S B b d D ∧ ∀ u ∈ S, ∀ l ∈ D, ∀ j ∈ ZFSet.omega, ∀ x ∈ ZFSet.omega,
      entry d u l j x ↔ entry e u l j x ∧ ¬ row L j x := by
  let R z l := row e z l ∧ (unpack z).2 ∉ L
  have h := F.alg
  have ht : Binary S B R := by unfold R; trace_def h [binary_row h he.test]
  have hm (u) (hu : u ∈ S) (l) (hl : l ∈ D) (j) (hj : j ∈ ZFSet.omega)
      (x) (hx : x ∈ ZFSet.omega) :
      entry (code S R) u l j x ↔ entry e u l j x ∧ ¬ row L j x := by
    rw [entry, row_code h.toDomain (h.pair hu (h.pair (h.nat hj) (h.nat hx))) (h.sub hD hl)]
    simp only [R, unpack_pair]
    rfl
  refine ⟨_, ⟨ht.test, ?_, ?_⟩, hm⟩
  · exact fun u hu l hl n x hx ha ↦ he.bound u hu l hl n x hx
      ((hm u hu l hl _ (zfNat_mem_omega _) x hx).mp ha).1
  exact fun u hu l hl j hj x hx y hy h₁ h₂ ↦ he.unique u hu l hl j hj x hx y hy
    ((hm u hu l hl j hj x hx).mp h₁).1 ((hm u hu l hl j hj y hy).mp h₂).1

end Matrix

end TopologyByExample.Forcing.Capture.Trace
