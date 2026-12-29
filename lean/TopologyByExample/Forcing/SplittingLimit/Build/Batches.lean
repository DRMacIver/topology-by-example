/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Refine

/-!
# Finite batches for new records

At index n take n² witnesses in each of at most n neighbourhoods. Shrink the
neighbourhoods before selecting the common source. This meets the finitely many
conditions protecting all earlier choices and blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a t d R K I n A F C D E U : ZFSet.{u}}

/-- The part of a batch witnessing a given neighbourhood. -/
def useful (K t U E : ZFSet.{u}) := ZFSet.sep (fun d ↦ Inside K (low t) d U) E

/-- Individual conditions for a point in a batch. -/
def Fits (V : Set ZFSet.{u}) [TransitiveModel V] (t A F C n d : ZFSet.{u}) : Prop :=
  d ≠ centre t ∧ Free t F d ∧ Apart t A d ∧ Spare V t A F n d ∧ Near V t C d

/-- A batch of witnesses for the finitely many requests at this step. -/
def Batch (V : Set ZFSet.{u}) [TransitiveModel V] (K t A F C n E : ZFSet.{u}) : Prop :=
  E ∈ pool V (low t) ∧ HasInjectionIn V E (cube n) ∧ (∃ D ∈ block t n, E ⊆ D) ∧
    (∀ d ∈ E, Fits V t A F C n d) ∧
    ∀ U ∈ C, Meets K (high t) (pin t) U → Many V n n (useful K t U E)

theorem useful_mem (hK : K ∈ V) (ht : t ∈ V) (hu : U ∈ V) (he : E ∈ V) :
    useful K t U E ∈ V := sep_mem_of_definable (by zfdef) he

theorem pool_mono {b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ V) (hl : a ⊆ b) :
    pool V a ⊆ pool V b := by
  intro E he
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (powersetIn_mem ha)).mp he
  refine mem_finSubsetsIn_of_finite (powersetIn_mem hb) hf fun d hd ↦ ?_
  obtain ⟨hm, hd⟩ := (mem_powersetIn ha).mp (hs hd)
  exact (mem_powersetIn hb).mpr ⟨hm, fun _ h ↦ hl (hd h)⟩

theorem batch_exists (ha : a ∈ V) (hca : IsCountableIn V a) (hK : K ∈ V)
    (h : Active V a K R) (hm : t ∈ V) (ht : Target a t) (hn : n ∈ ZFSet.omega)
    (hh : History I (pool V a) A) (hf : F ∈ finSubsetsIn V R)
    (hc : C ∈ finSubsetsIn V (basic V a)) (hle : num C ≤ num n) (hs : Stock V a K R t) :
    ∃ E ∈ pool V a, Batch V K t A F C n E := by
  obtain ⟨W, hw, htW, hW⟩ := exists_restriction ha hca h hm ht hn hh hf hc
  obtain ⟨D, hD, hv, hp⟩ := hs.within ht ha hm hn hf hc hw htW
  let J := {U ∈ C | Meets K (high t) (pin t) U}
  let S := {d ∈ D | Fits V t A F C n d}
  have hcf := finite_of_mem_finSubsetsIn (basic_mem ha) hc
  have hj : J.Finite := hcf.subset fun _ h ↦ h.1
  have hjn : J.ncard ≤ num n :=
    (Set.ncard_le_ncard (s := J) (fun _ h ↦ h.1) hcf).trans hle
  have hr : ∀ U ∈ J, ∀ X : Set ZFSet.{u}, X.Finite → ∃ d ∈ S,
      Inside K (low t) d U ∧ d ∉ X := by
    rintro U ⟨hu, he⟩ X hX
    obtain ⟨d, hd, hne, hx, hw, hf', hi⟩ := hp U hu he X hX
    exact ⟨d, ⟨hd, hne, hf', hW d hne hw⟩, hi, hx⟩
  obtain ⟨Y, hy, hyf, hyn, hg⟩ :=
    choose_hits hj (S := S) (fun U d ↦ Inside K (low t) d U) (num n * num n) hr
  have hb := low_mem hm
  have hd := hv.power hb (trans (block_mem hm hn) hD)
  obtain ⟨E, he, hy'⟩ := exists_mem_finSubsetsIn (powersetIn_mem hb) hyf
    (fun _ hx ↦ hd (hy hx).1)
  have hem := trans (pool_mem hb) he
  have heq {d} (hx : d ∈ E) : d ∈ S := hy ((hy' d).mp hx)
  refine ⟨_, pool_mono hb ha ht.sub he, he, ?_, ⟨D, hD, fun _ hx ↦ (heq hx).1⟩,
    fun _ hx ↦ (heq hx).2, fun U hu hh ↦ ?_⟩
  · apply (into_cube hn hem (pool_finite hb he)).mpr
    rw [num, show {d | d ∈ E} = Y from Set.ext hy']
    exact hyn.trans (Nat.mul_le_mul_right _ hjn)
  have hu' := trans (basic_mem ha) (subset_of_mem_finSubsetsIn (basic_mem ha) hc hu)
  have huf : {d | d ∈ useful K t U E}.Finite :=
    (pool_finite hb he).subset fun _ hx ↦ ZFSet.sep_subset hx
  apply (many_iff hn hn (useful_mem hK hm hu' hem) huf).mpr
  have he' : {d | d ∈ useful K t U E} = {d ∈ Y | Inside K (low t) d U} :=
    Set.ext fun d ↦ ZFSet.mem_sep.trans (and_congr_left' (hy' d))
  unfold num
  rw [he']
  exact hg U ⟨hu, hh⟩

theorem Batch.fits (h : Batch V K t A F C n E) (hd : d ∈ E) :
    Fits V t A F C n d := h.2.2.2.1 d hd

theorem Batch.cost (h : Batch V K t A F C n E) (hm : t ∈ V) (hn : n ∈ ZFSet.omega) :
    num E ≤ num n * (num n * num n) :=
  (into_cube hn (trans (pool_mem (low_mem hm)) h.1) (pool_finite (low_mem hm) h.1)).mp h.2.1

theorem Batch.taken (h : Batch V K t A F C n E) :
    ∃ D ∈ block t n, E ⊆ D := h.2.2.1

theorem Batch.use (h : Batch V K t A F C n E) (hu : U ∈ C)
    (ht : Meets K (high t) (pin t) U) : Many V n n (useful K t U E) := h.2.2.2.2 U hu ht

end TopologyByExample.Forcing.SplittingLimit.Build
