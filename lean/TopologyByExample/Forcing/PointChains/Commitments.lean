/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Convergence
import TopologyByExample.Forcing.Combinatorics.InfiniteSets

/-!
# Simultaneous commitments at candidate limits

A finite collection of row neighbourhoods, each at some limit of the
same subsequence, can be respected when meeting the next dense set.
There is no need to test whether the candidates are points of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit
open FarRelationRows (fst snd fst_pair snd_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ K T σ b p q D L : ZFSet.{u}}

/-- Only points converging along the prescribed subsequence need be considered. -/
@[expose] def candidates (N σ b : ZFSet.{u}) :=
  ZFSet.sep (Converges σ b) N

theorem candidates_mem {N} (hN : N ∈ V) (hσ : σ ∈ V) (hb : b ∈ V) :
    candidates N σ b ∈ V :=
  sep_mem_of_definable (by unfold Converges NearIn; zfdef) hN

/-- All rows from the list `L` are respected. -/
@[expose] def Respects (V : Set ZFSet.{u}) [TransitiveModel V] (T L p q : ZFSet.{u}) : Prop :=
  ∀ t ∈ T, ∀ k ∈ ZFSet.omega, ZFSet.pair t k ∈ L → Within V ∅ (row t k) p q

theorem definable_respects (hT : T ∈ V) :
    Definable3 V (Respects V T) := by
  have hr := rlsq_mem (V := V)
  have h : Definable3 V fun L p q ↦ ∀ t ∈ T, ∀ k ∈ ZFSet.omega, ZFSet.pair t k ∈ L →
      ∀ s ∈ rlsq V, ZFSet.pair ∅ s ∈ sup q → ZFSet.pair ∅ s ∉ sup p →
        NearIn s (fun j ↦ ZFSet.pair k j ∈ t) := by
    unfold NearIn
    zfdef [definable_sup] <;> exact fun _ ↦ sup_mem
  exact h.of_iff fun _ _ ↦ forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦
    imp_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
      imp_congr_right fun _ ↦ near_row_iff.symm

private theorem common_threshold {R : Set ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : R.Finite) (hb : b ⊆ ZFSet.omega)
    (h : ∀ A ∈ R, ∃ m ∈ ZFSet.omega, ∀ l ∈ b, m ∈ l → P A l) :
    ∃ m ∈ ZFSet.omega, ∀ l ∈ b, m ∈ l → ∀ A ∈ R, P A l := by
  induction R, hR using Set.Finite.induction_on with
  | empty => exact ⟨_, ZFSet.omega_zero, fun _ _ _ _ h ↦ h.elim⟩
  | @insert A R _ _ ih =>
    obtain ⟨i, hi, hi'⟩ := ih fun B hB ↦ h B (.inr hB)
    obtain ⟨j, hj, hj'⟩ := h A (.inl rfl)
    obtain ⟨m, hm, h⟩ := omega_max hi hj
    refine ⟨m, hm, fun l hl hml B hB ↦ ?_⟩
    obtain ⟨hil, hjl⟩ := h l (hb hl) hml
    rcases hB with rfl | hB
    exacts [hj' l hl hjl, hi' l hl hil B hB]

namespace Diagram

variable (A : Diagram Q)

/-- A small family of missed boxes suffices to extend the condition into the desired set
while respecting all current commitments. -/
theorem move_of_missed (hK : Model V θ K) (hP : Q.P ∈ K)
    (hs : Sample V A.points A.J K σ)
    (hi : IsInfiniteSubOmega b) (hT : T ∈ V) (hc : ∀ t ∈ T, Converges σ b t)
    (hL : L ∈ finSubsetsIn V (ZFSet.prod T ZFSet.omega))
    (hp : p ∈ Q.P) (hpK : p ∈ K) (hD : D ∈ K) (hDP : D ⊆ Q.P)
    (hd : missed V {∅} (A.image D) (apply A.π p) ∈ A.J) :
    ∃ q ∈ D, q ∈ K ∧ Q.Le q p ∧ Respects V T L (apply A.π p) (apply A.π q) := by
  have hL' := (mem_finSubsetsIn_iff (prod_mem hT omega_mem)).mp hL
  let R := (fun x ↦ row (fst x) (snd x)) '' {x | x ∈ L}
  have hf : R.Finite := hL'.2.image _
  obtain ⟨n, hn, hn'⟩ := common_threshold (P := fun B l ↦ NearIn (apply σ l) (· ∈ B))
    hf hi.1 fun B hB ↦ by
      obtain ⟨x, hx, rfl⟩ := hB
      obtain ⟨t, ht, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hL'.1 hx)
      obtain ⟨n, hn, h⟩ := hc t ht k hk
      simp only [fst_pair, snd_pair]
      exact ⟨n, hn, fun l hl hnl ↦ near_row_iff.mpr (h l hl hnl)⟩
  have hq := A.copy.map_mem hp
  have hqK := A.map_model hK hP hp hpK
  have hI := A.image_model hK hP hD
  have hIs : A.image D ⊆ A.single.poset.P := ZFSet.sep_subset
  have ho := (A.data hK hP).order
  obtain ⟨m, hm, hm'⟩ := Sample.tail hs hd
    (A.single.test hK ho hq hqK hI hIs).1
  obtain ⟨r, hr, hr'⟩ := omega_max hn hm
  obtain ⟨l, hl, hrl⟩ := hi.2 r hr
  obtain ⟨hnl, hml⟩ := hr' l (hi.1 hl) hrl
  obtain ⟨ht, htK⟩ := hs.mem (hi.1 hl)
  obtain ⟨i, hi', h⟩ := common_threshold (P := fun B i ↦ row (apply σ l) i ⊆ B)
    hf (b := ZFSet.omega) (fun _ h ↦ h) fun B hB ↦ by
      obtain ⟨j, hj, h⟩ := near_iff.mp (hn' l hl hnl B hB)
      exact ⟨j, hj, fun i hi hji _ h' ↦ h (A.single.row_mono ht hi (.inr hji) h')⟩
  have hi'' := ZFSet.omega_succ hi'
  obtain ⟨s, hsI, hsK, hle, hw⟩ := A.single.enter hK ho hq hqK hI hIs htK
    (fun c hc h ↦ hm' l (hi.1 hl) hml ⟨c, hc, h⟩)
    (near_iff.mpr ⟨_, hi'', fun _ h ↦ h⟩)
  obtain ⟨q, hq, hqK, rfl⟩ := A.preimage hK hP hD hDP hsI hsK
  refine ⟨q, hq, hqK, (A.copy.le_iff _ (hDP hq) _ hp).mpr hle,
    fun t _ k _ hk ↦ hw.mono (h _ hi'' (ZFSet.mem_insert _ _) _ ?_)⟩
  exact ⟨_, hk, by simp only [fst_pair, snd_pair]⟩

/-- Meet one dense set while respecting a finite list of commitments. -/
theorem move (hK : Model V θ K) (hP : Q.P ∈ K) (hs : Sample V A.points A.J K σ)
    (hi : IsInfiniteSubOmega b) (hT : T ∈ V) (hc : ∀ t ∈ T, Converges σ b t)
    (hL : L ∈ finSubsetsIn V (ZFSet.prod T ZFSet.omega))
    (hp : p ∈ Q.P) (hpK : p ∈ K) (hD : D ∈ K) (hDP : D ⊆ Q.P) (hd : Q.IsDense D) :
    ∃ q ∈ D, q ∈ K ∧ Q.Le q p ∧ Respects V T L (apply A.π p) (apply A.π q) :=
  A.move_of_missed hK hP hs hi hT hc hL hp hpK hD hDP
    (A.single.missed_dense (A.copy.map_mem hp) (hK.trans (A.image_model hK hP hD))
      ZFSet.sep_subset (A.image_dense hd))

end Diagram

end TopologyByExample.Forcing.PointProduct.Single
