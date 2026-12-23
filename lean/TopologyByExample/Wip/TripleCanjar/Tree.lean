/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.GroundModel
public import TopologyByExample.Forcing.HechlerSouslin.Colour
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Countable traces for the forcing of finite trees

For a countable family of conditions, take a countable elementary submodel
containing it. A condition has the same trace on this family as its part
below the height of the submodel. To see this, add that level and glue the
tree to a common refinement inside the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GenericLSpace

open TransitiveModel FiniteTrees PPointLimit TreePoset PartitionTight SubOstaszewski
  TopologyByExample.Forcing.CompactLSpaces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K x : ZFSet.{u}} {δ : Lev V}

/-- A condition with the height level can be amalgamated with each extension
of its initial segment which belongs to the elementary submodel. -/
private theorem Good.compat (h : Good V θ K δ) (hx : x ∈ (treePoset V).P)
    (hd : IsLevel (Rel x) δ) :
    ∃ y ∈ K, (treePoset V).Le x y ∧
      ∀ k ∈ K, (treePoset V).Compat k y → (treePoset V).Compat k x := by
  obtain ⟨y, hxy, hy⟩ := exists_part hx h.bot_lt
  have hyP := (treePoset_le.mp hxy).2.1
  have hyK : y ∈ K := mem_model h.model h.height h.poset (mem_treePoset.mp hyP).1 fun {u v} huv ↦ by
    have ht := isTree hyP
    have h1 := ht.left huv
    have h2 := ht.right huv
    rw [hy] at h1 h2
    exact ⟨h1.2, h2.2⟩
  refine ⟨y, hyK, hxy, ?_⟩
  rintro k hk ⟨r, hr, hrk, hry⟩
  have hne : ∃ a, a ∈ K := ⟨_, h.poset⟩
  have hle := h.order
  obtain ⟨s, hsK, hs, hsk, hsy⟩ := h.exists_mem h.poset
    (R := fun s ↦ ZFSet.pair s k ∈ (treePoset V).le ∧ ZFSet.pair s y ∈ (treePoset V).le)
    (by bdef hne) ⟨r, hr, hrk, hry⟩
  have hsδ := fun d ↦ level_lt h.model h.height hsK (mem_treePoset.mp hs).1 (d := d)
  have hsx := (treePoset_le.mp hsy).2.2
  rw [hy] at hsx
  obtain ⟨q, hq, hqx, hqs, -⟩ := (isTree hx).exists_common (isTree hs) hd hsx hsδ
    ⟨bot V, h.bot_lt, isLevel_bot hx⟩ (ι := Empty) (ν := Empty.elim) (w := Empty.elim)
    (fun i ↦ i.elim) (fun i ↦ i.elim) fun i ↦ i.elim
  obtain ⟨z, hzx, rfl⟩ := exists_le hx hq hqx
  have hzs : (treePoset V).Le z s := treePoset_le.mpr ⟨hzx.mem_left, hs, hqs⟩
  exact ⟨z, hzx.mem_left, hzs.trans hsk, hzx⟩

private theorem projection (h : Good V θ K δ) (hx : x ∈ (treePoset V).P) :
    ∃ y ∈ K, (treePoset V).Le x y ∧
      ∀ k ∈ K, (treePoset V).Compat k y → (treePoset V).Compat k x := by
  obtain ⟨r, hrx, hd, hnew⟩ := exists_level_le hx δ
  obtain ⟨y, hy, hry, hc⟩ := h.compat hrx.mem_left hd
  have hey := (treePoset_le.mp hry).2.2
  have hxr := (treePoset_le.mp hrx).2.2
  have ht := isTree hrx.mem_left
  have hty := isTree hry.mem_right
  have hxy : (treePoset V).Le x y := by
    refine treePoset_le.mpr ⟨hx, hry.mem_right, ?_, ?_⟩
    · intro u v huv
      have hl {w} (hw : Rel (V := V) y w w) :=
        level_lt h.model h.height hy (mem_treePoset.mp hry.mem_right).1 (hty.level_left hw)
      have hu := hnew u (hl (hty.left huv)).ne (hey.sub (hty.left huv))
      have hv := hnew v (hl (hty.right huv)).ne (hey.sub (hty.right huv))
      rcases hty.lt huv with rfl | hlt
      · exact hu
      obtain ⟨m, hm⟩ := (isTree hx).total hu hv hlt
      obtain rfl : m = v.2 := ht.uniq (hxr.sub hm) (hey.sub huv)
      exact hm
    · intro d n hn hu hdy
      obtain ⟨m, hm, hm', he⟩ := hey.approx hn (hxr.sub hu) hdy
      exact ⟨m, hm, hm', fun he' h1 ha hb ↦ he he' h1 (hxr.sub ha) (hxr.sub hb)⟩
  refine ⟨y, hy, hxy, fun k hk hky ↦ ?_⟩
  obtain ⟨p, hp, hpk, hpr⟩ := hc k hk hky
  exact ⟨p, hp, hpk, hpr.trans hrx⟩

/-- The forcing of finite trees has countable traces. -/
theorem treePoset_hasCountableTraces : HasCountableTraces V (treePoset V) := by
  intro A hA hAP hAc
  obtain ⟨θ, K, δ, h, hK⟩ := exists_good (V := V) [A] (by simpa using hA)
  have hAK := h.model.countable_subset (hK _ (by simp)) hAc
  have hL := inter_mem h.model.elem.1 (treePoset V).P_mem
  refine ⟨_, hL, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    isCountableIn_of_subset hL h.model.elem.1 (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
      h.model.elem.2.1, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hxy, hc⟩ := projection h hx
  refine ⟨y, ZFSet.mem_inter.mpr ⟨hy, hxy.mem_right⟩, fun k hk ↦ ⟨?_, hc k (hAK hk)⟩⟩
  rintro ⟨p, hp, hpk, hpx⟩
  exact ⟨p, hp, hpk, hpx.trans hxy⟩

end TopologyByExample.Forcing.GenericLSpace
