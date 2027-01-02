/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsNames
import TopologyByExample.Forcing.FilterMiller.Coding

/-!
# Preservation of separation under growth forcing

Apply a ground separator at each crossing of an integer by the generic
branch. All sufficiently late crossings obey each actual request.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace Crossing

open Filling

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset N} {G : Set ZFSet.{u}}
  {O B e L I K R p D X : ZFSet.{u}}

private theorem combine {F : ZFSet.{u}} (hG : IsGeneric P G)
    (hf : F ∈ N) (he : e ∈ N) (hl : L ∈ N)
    {V : Set ZFSet.{u}} [TransitiveModel V] (hs : N ⊆ V) (hg : genericSet P G ∈ V) :
    ∃ U ∈ powersetIn V ZFSet.omega, ∀ j ∈ ZFSet.omega.{u},
      j ∈ U ↔ ∃ t ∈ natSeqs.{u}, Along F e G j t ∧ ZFSet.pair t j ∈ L := by
  have hfs : natSeqs.{u} ∈ V := natSeqs_mem
  have hF := hs hf
  have hE := hs he
  have hL := hs hl
  let A j := ∃ t ∈ natSeqs.{u}, (∃ q ∈ genericSet P G, ∃ u ∈ natSeqs.{u},
    ∃ ψ ∈ F, ZFSet.pair q (ZFSet.pair u ψ) ∈ e ∧ At u j t) ∧ ZFSet.pair t j ∈ L
  have hm : Definable1 V A := by
    unfold A At
    zfdef
    repeat' first | apply DefTerm.snoc | exact DefTerm.var _
  refine ⟨ZFSet.sep A ZFSet.omega, (mem_powersetIn omega_mem).mpr
    ⟨sep_mem_of_definable hm omega_mem, ZFSet.sep_subset⟩, fun j hj ↦ ?_⟩
  simp only [ZFSet.mem_sep, and_iff_right hj, A, Along, mem_genericSet hG.subset]

private theorem exact_side (hG : IsGeneric P G) (hc : IsCopy (blocks N O B) P.le P.P e)
    (he : e ∈ N) (hO : O ∈ N) (hB : B ∈ N) (hK : K ∈ N) (hp : p ∈ G) (hl : L ∈ N)
    (hw : Wide (blocks N O B) e G) (hd : Table P G I X D)
    {i : ZFSet.{u}} (hi : i ∈ I) (hix : i ∈ X)
    (a : Prop) (h : ∀ t ∈ natSeqs.{u}, Ask P (blocks N O B) e p D t i →
      ∃ b ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, b ∈ j → ZFSet.pair i j ∈ K →
        (ZFSet.pair t j ∈ L ↔ a)) (hiN : i ∈ N) :
    ∃ b ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, b ∈ j → ZFSet.pair i j ∈ K →
      ∀ t ∈ natSeqs.{u}, Along (blocks N O B) e G j t → (ZFSet.pair t j ∈ L ↔ a) := by
  have hpN := trans P.P_mem (hG.subset hp)
  have hP := P.P_mem
  have hle := P.le_mem
  have hF := blocks_mem hO hB
  have hD := hd.mem
  let W := ZFSet.pairSep (fun t j ↦ Ask P (blocks N O B) e p D t i ∧
    ZFSet.pair i j ∈ K ∧ ¬ (ZFSet.pair t j ∈ L ↔ a)) natSeqs ZFSet.omega
  have hm : W ∈ N := pairSep_mem (by unfold Ask; zfdef) natSeqs_mem omega_mem
  have hf (t) (ht : t ∈ natSeqs.{u}) : ¬ Often fun j ↦ ZFSet.pair t j ∈ W := by
    intro ho
    obtain ⟨_, -, -, h₀⟩ := ho _ ZFSet.omega_zero
    obtain ⟨b, hb, hgood⟩ := h t ht (pair_mem_pairSep.mp h₀).2.2.1
    obtain ⟨j, hj, hbj, h₁⟩ := ho b hb
    obtain ⟨-, -, -, hk, hno⟩ := pair_mem_pairSep.mp h₁
    exact hno (hgood j hj hbj hk)
  obtain ⟨x, hx, hxD⟩ := (hd.eval i hi).mp hix
  obtain ⟨y, hy, hyp, hyx⟩ := hG.directed hp hx
  obtain ⟨b, hb, hb'⟩ := late hG hc he hO hB hm hf hw hy
  refine ⟨b, hb, fun j hj hbj hjk t ht hat ↦ ?_⟩
  obtain ⟨hn, r, hr, hry, φ, hφ, her⟩ := hb' j hj hbj t ht hat
  exact by_contra fun hno ↦ hn (pair_mem_pairSep.mpr ⟨ht, hj,
    ⟨r, hr, P.le_trans hry hyp, hd.down x r i (P.le_trans hry hyx) hxD, φ, hφ, her⟩, hjk, hno⟩)

/-- Ground separation of all compatible families extends to new families. -/
theorem preserve (hG : IsGeneric P G) (hc : IsCopy (blocks N O B) P.le P.P e)
    (he : e ∈ N) (hO : O ∈ N) (hB : B ∈ N) (hw : Wide (blocks N O B) e G)
    (hi : I ∈ N) (hr : R ∈ N) (hk : K ∈ N) (hs : Separates N I R K)
    [TransitiveModel (genericExtension N P.P G)] :
    Separates (genericExtension N P.P G) I R K := by
  intro X hx hxi Y hy hyi ha
  obtain ⟨D, hd⟩ := table hG hi hx
  obtain ⟨E, he'⟩ := table hG hi hy
  obtain ⟨p, hp, hap⟩ := agree hG hi hr hd he' ha
  obtain ⟨L, hl, hL⟩ := select hc he hO hB (hG.subset hp) hi hk hd he' hap hs
  obtain ⟨U, hu, hU⟩ := combine hG (blocks_mem hO hB) he hl
    (subset_genericExtension P hG.one_mem) (genericSet_mem_genericExtension _ hG.toIsFilter)
  obtain ⟨c, hcw, hc'⟩ := eventual hG hc hw
  refine ⟨U, hu, fun i hii ↦ ?_, fun i hii ↦ ?_⟩
  · have hs := hxi hii
    obtain ⟨b, hb, h⟩ := exact_side hG hc he hO hB hk hp hl hw hd hs hii True
      (by simpa only [iff_true] using fun t ht ↦ (hL t ht i hs).1) (trans hi hs)
    refine ⟨_, union_mem_omega hb hcw, fun j hj hbj hk ↦ (hU j hj).mpr ?_⟩
    obtain ⟨t, ht, h₁⟩ := hc' j hj
      (mem_of_subset_of_mem hcw hj (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hbj)
    exact ⟨t, ht, h₁, (h j hj (mem_of_subset_of_mem hb hj
      (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hbj) hk t ht h₁).mpr trivial⟩
  · have hs := hyi hii
    obtain ⟨b, hb, h⟩ := exact_side hG hc he hO hB hk hp hl hw he' hs hii False
      (by simpa only [iff_false] using fun t ht ↦ (hL t ht i hs).2) (trans hi hs)
    refine ⟨b, hb, fun j hj hbj hk hjU ↦ ?_⟩
    obtain ⟨t, ht, h₁, h₂⟩ := (hU j hj).mp hjU
    exact (h j hj hbj hk t ht h₁).mp h₂

end Crossing

end TopologyByExample.Forcing.Dow
