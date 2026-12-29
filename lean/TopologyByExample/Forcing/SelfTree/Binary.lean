/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SelfTree.Doubled
public import TopologyByExample.Forcing.CoherentTree.Branches

/-!
# The quotient over a branch

Given a cofinal branch through the tree, form the tree of even halves of
nodes whose odd halves lie on the branch. Projection lifting ensures that
every node of the quotient can be extended to any higher level. The other
digit in a pair remains free, so the quotient splits everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


open CoherentTree

variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}
variable {G : Set ZFSet.{u}}

/-- The tree of even halves above a specified branch in the odd projection. -/
@[expose] def fibre (M : Set ZFSet.{u}) [TransitiveModel M] (S : ZFSet.{u})
    (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ t ∈ S, Half M (double M) u t ∧ ∃ y ∈ S, y ∈ G ∧ Reads M y t)
    (binSeqsIn M)

/-- The fibre belongs to every model containing the old tree, its binary sequences
and the branch, with the same `ω₁`. -/
theorem fibre_mem {N : Set ZFSet.{u}} [TransitiveModel N] (hs : M ⊆ N)
    (h1 : aleph1In N = aleph1In M) (hS : S ∈ M)
    (hG : ∃ B ∈ N, ∀ y, y ∈ B ↔ y ∈ G) : fibre M S G ∈ N := by
  obtain ⟨B, hB, he⟩ := hG
  have hSN := hs hS
  have hπ := definable_reads (M := N)
  have hρ := definable_half (M := N) track_even
  have hd : Definable1 N fun u ↦ ∃ t ∈ S, Half N (double N) u t ∧
      ∃ y ∈ S, y ∈ B ∧ Reads N y t := by zfdef [hπ, hρ]
  apply sep_mem_of_definable _ (hs (binSeqsIn_mem (M := M)))
  apply hd.of_iff
  intro _ _
  simp only [he, reads_iff h1]
  unfold Half
  rw [h1, double_eq_of_aleph1In_eq h1]

/-- A branch has a node of each prescribed countable length. -/
theorem branch_level (hT : IsBinarySouslinTreeIn M S) (g : IsBranch M S G)
    (hα : α ∈ aleph1In M) : ∃ y ∈ G, Bin α y := by
  obtain ⟨t, ht, hs⟩ := g.cofinal _ hα
  have htS := g.subset t ht
  obtain ⟨hc, hb⟩ := (isBinarySouslinTreeIn_iff.mp hT).1.cut htS
    (bin_of_mem hT htS) (hT.isOrdinal_dom htS) hs hα
  exact ⟨_, g.down t ht _ hc (restrictBin_subset _ _), hb⟩

/-- A node of a branch extends all shorter nodes of the branch. -/
theorem branch_extends (g : IsBranch M S G) (hx : x ∈ G) (hy : y ∈ G)
    (hxb : Bin α x) (hyb : Bin β y) (h : α ⊆ β) : x ⊆ y :=
  (g.chain x hx y hy).elim id (sub_of_common hxb hyb hxb h subset_rfl)

/-- The quotient is a normal binary tree. -/
theorem fibre_normal (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) (H : Projects M S)
    (g : IsBranch M S G) : NormalTree (aleph1In M) (fibre M S G) := by
  have ho := isOrdinal_aleph1In (M := M)
  have hn := (isBinarySouslinTreeIn_iff.mp hT).1
  have h0 : (∅ : ZFSet.{u}) ∈ S := empty_mem_souslinTree hT
  have hm {u} (hu : u ∈ fibre M S G) :
      u ∈ M ∧ ∃ α ∈ aleph1In M, Bin α u ∧
        ∃ t ∈ S, Half M (double M) u t ∧ ∃ y ∈ S, y ∈ G ∧ Reads M y t := by
    obtain ⟨h, ht⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨hu, α, hα, hb⟩ := mem_binSeqsIn.mp h
    exact ⟨hu, α, hα, hb, ht⟩
  refine ⟨fun u hu ↦ (mem_binSeqsIn.mp (ZFSet.sep_subset hu)).2, ?_,
    fun u hu β hβ ↦ ?_, fun u hu a ha ↦ ?_, fun u hu β hβ h ↦ ?_⟩
  · obtain ⟨y, hy, -⟩ := branch_level hT g zero_mem
    have he : Half M (double M) ∅ ∅ := ⟨_, zero_mem, empty_bin, (empty_reads (M := M)).length'
      empty_bin, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    have hu : (∅ : ZFSet.{u}) ∈ fibre M S G := ZFSet.mem_sep.mpr
      ⟨mem_binSeqsIn.mpr ⟨empty_mem M, _, zero_mem, empty_bin⟩, ∅, h0, he, ∅, h0,
        g.down y hy ∅ h0 (fun _ h ↦ (ZFSet.notMem_empty _ h).elim), empty_reads⟩
    exact fun h ↦ ZFSet.notMem_empty _ (h ▸ hu)
  · obtain ⟨hum, α, hα, hub, t, ht, he, y, hy, hyg, hr⟩ := hm hu
    rw [hub.dom_eq] at hβ
    have hβ' := ho.isTransitive.mem_trans hβ hα
    have hl := (ho.mem hα).isTransitive _ hβ
    have htb := he.length' hub
    have hyb := hr.length hα htb
    obtain ⟨ht', htb'⟩ := hn.cut ht htb (double_mem hα)
      (double_mono hα hβ' hl) (double_mem hβ')
    obtain ⟨hy', hyb'⟩ := hn.cut hy hyb hα hl hβ'
    have hub' : Bin β (restrictBin u β) := restrictBin_isFunc hl hub
    refine ZFSet.mem_sep.mpr ⟨mem_binSeqsIn.mpr ⟨restrictBin_mem hum
      (trans aleph1In_mem hβ'), β, hβ', hub'⟩, _, ht', ⟨β, hβ', hub', htb', ?_⟩, _, hy',
      g.down _ hyg _ hy' (restrictBin_subset _ _), β, hβ', hyb', htb', ?_⟩
    · obtain ⟨_, -, -, -, hp⟩ := he
      exact fun i d h ↦ (mem_cut htb).mpr
        ⟨hp _ _ ((mem_cut hub).mp h).1, double_lt hβ' (hub'.idx h)⟩
    obtain ⟨_, -, -, -, hp⟩ := hr
    exact fun i d h ↦ (mem_cut htb).mpr
      ⟨hp _ _ ((mem_cut hyb).mp h).1, succ_double_lt hβ' (hyb'.idx h)⟩
  · obtain ⟨hum, α, hα, hub, t, ht, he, y, hy, hyg, hr⟩ := hm hu
    rw [hub.dom_eq]
    have htb := he.length' hub
    have hyb := hr.length hα htb
    obtain ⟨z, hzg, hzb⟩ := branch_level hT g (succ_mem hα)
    have hyz := branch_extends g hyg hzg hyb hzb (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    obtain ⟨b, hb, heq⟩ := split_succ (ho.mem hα) hzb
    rw [restrictBin_of_subset hyb hzb hyz] at heq
    obtain ⟨h₁, h₂⟩ := addTwo_half hα hub hyb he hr ha hb
    rw [heq] at h₂
    have h₃ := hn.2.2.2.1 _ ht a ha
    rw [htb.dom_eq] at h₃
    have h₄ := hn.2.2.2.1 _ h₃ b hb
    have hsb : Bin (odd M α) (insert (ZFSet.pair (double M α) a) t) :=
      insert_bin_isFunc (ho.mem (double_mem hα)) htb ha
    rw [hsb.dom_eq] at h₄
    exact ZFSet.mem_sep.mpr ⟨mem_binSeqsIn.mpr ⟨insert_mem (pair_mem (trans aleph1In_mem hα)
      (trans zfNat_two_mem ha)) hum, _, succ_mem hα, insert_bin_isFunc (ho.mem hα) hub ha⟩,
      _, h₄, h₁, z, g.subset z hzg, hzg, h₂⟩
  obtain ⟨-, α, hα, hub, t, ht, he, y, hy, hyg, hr⟩ := hm hu
  rw [hub.dom_eq] at h
  obtain ⟨z, hzg, hzb⟩ := branch_level hT g hβ
  have hzs := g.subset z hzg
  have hyz := branch_extends g hyg hzg (hr.length hα (he.length' hub)) hzb h
  obtain ⟨r, hrt, htr, hzr⟩ := H.lift y hy t ht hr z hzs hyz
  obtain ⟨v, hvm, hvb, hvp⟩ := exists_half track_even hβ (trans hS hrt) (hzr.length' hzb)
  have hv : Half M (double M) v r := ⟨β, hβ, hvb, hzr.length' hzb, hvp⟩
  exact ⟨v, ZFSet.mem_sep.mpr ⟨mem_binSeqsIn.mpr ⟨hvm, β, hβ, hvb⟩,
    r, hrt, hv, z, hzs, hzg, hzr⟩, hvb.dom_eq, he.mono hv htr⟩

end TopologyByExample.Forcing.SelfTree
