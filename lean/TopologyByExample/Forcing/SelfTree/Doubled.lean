/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SelfTree.Stages

/-!
# Projection and lifting at every height

At a successor index one appends two digits in the longer tree for one in
the shorter tree. The even digit can be freely prescribed. At limit indices
the two heights coincide, and this is exactly the requirement on the level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}

/-- Append two digits to a node of length `2·α`. -/
@[expose] def addTwo (M : Set ZFSet.{u}) [TransitiveModel M] (α t a b : ZFSet.{u}) :=
  insert (ZFSet.pair (odd M α) b) (insert (ZFSet.pair (double M α) a) t)

/-- Two appended digits lengthen the node by two. -/
theorem addTwo_bin (hα : α ∈ aleph1In M) (ht : Bin (double M α) t) (ha : a ∈ zfNat.{u} 2)
    (hb : b ∈ zfNat.{u} 2) : Bin (double M (insert α α)) (addTwo M α t a b) := by
  have ho := isOrdinal_aleph1In.mem (double_mem hα)
  rw [double_succ hα]
  exact insert_bin_isFunc (ZFSet.isOrdinal_succ ho) (insert_bin_isFunc ho ht ha) hb

/-- The even or odd half extends by one digit at the corresponding position. -/
theorem Half.append {h} (he : Half M h x t) (hx : Bin α x) (hα : α ∈ aleph1In M)
    (hy : Bin (double M (insert α α)) y) (hs : t ⊆ y) (ha : ZFSet.pair (h α) a ∈ y) :
    Half M h (insert (ZFSet.pair α a) x) y := by
  obtain ⟨_, -, -, -, hr⟩ := he
  refine ⟨_, succ_mem hα, insert_bin_isFunc (isOrdinal_aleph1In.mem hα) hx (hy.digit ha),
    hy, fun ξ b hz ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hz with hz | hz
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
    exact ha
  exact hs (hr _ _ hz)

/-- Append the prescribed digit to each half. -/
theorem addTwo_half (hα : α ∈ aleph1In M) (hx : Bin α x) (hy : Bin α y)
    (he : Half M (double M) x t) (ho : Reads M y t) (ha : a ∈ zfNat.{u} 2)
    (hb : b ∈ zfNat.{u} 2) :
    Half M (double M) (insert (ZFSet.pair α a) x) (addTwo M α t a b) ∧
      Reads M (insert (ZFSet.pair α b) y) (addTwo M α t a b) := by
  have h := addTwo_bin hα (he.length' hx) ha hb
  have hs : t ⊆ addTwo M α t a b := fun _ h ↦
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h)
  exact ⟨he.append hx hα h hs (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)),
    ho.append hy hα h hs (ZFSet.mem_insert _ _)⟩

/-- Write a successor length node as its predecessor followed by its last digit. -/
theorem split_succ (hα : ZFSet.IsOrdinal α) (hy : Bin (insert α α) y) :
    ∃ a ∈ zfNat.{u} 2, insert (ZFSet.pair α a) (restrictBin y α) = y := by
  obtain ⟨a, ha⟩ := hy.total (ZFSet.mem_insert _ _)
  refine ⟨a, hy.digit ha, eq_of_sub (insert_bin_isFunc hα (restrictBin_isFunc
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hy) (hy.digit ha)) hy (fun p hp ↦ ?_)⟩
  rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
  · exact ha
  exact restrictBin_subset _ _ hp

namespace Built

variable (H : Built M δ P) (hc : ∀ α ∈ δ, insert α α ∈ δ)
include H

private theorem project (hα : α ∈ δ) (hy : y ∈ P) (hyb : Bin (double M α) y) :
    ∃ x ∈ P, Reads M x y := by
  induction α using ZFSet.inductionOn generalizing y with
  | _ α ih =>
    have ha := H.sub hα
    rcases closed_or_succ ha with h | ⟨β, hβ, rfl⟩
    · obtain ⟨_, _, -, hl, hs⟩ := H.level _ hα
      have hd := hyb.dom_eq.trans (double_eq ha h)
      obtain ⟨x, hx, he⟩ := (hs.2.2.2.2 h).1 y ((hl y).mpr ⟨hy, hd⟩)
      exact ⟨x, ((hl x).mp hx).1, he⟩
    have hβd := H.ord.isTransitive.mem_trans hβ hα
    have hl := double_lt ha hβ
    have hq := H.cut hy (hyb.dom_eq.symm ▸ hl)
    have hqb : Bin (double M β) (restrictBin y (double M β)) :=
      restrictBin_isFunc ((isOrdinal_aleph1In.mem (double_mem ha)).isTransitive _ hl) hyb
    obtain ⟨x, hx, he⟩ := ih _ hβ hβd hq hqb
    obtain ⟨b, hb⟩ := hyb.total (succ_double_lt ha hβ)
    have hxb := he.length (H.sub hβd) hqb
    exact ⟨_, H.append hx hxb (hyb.digit hb) hα,
      he.append hxb (H.sub hβd) hyb (restrictBin_subset _ _) hb⟩

include hc

private theorem lift (hα : α ∈ δ) (hy : y ∈ P) (hyb : Bin α y)
    (hx : x ∈ P) (hq : q ∈ P) (he : Reads M x q) (hxy : x ⊆ y) :
    ∃ r ∈ P, q ⊆ r ∧ Reads M y r := by
  induction α using ZFSet.inductionOn generalizing y with
  | _ α ih =>
    have ha := H.sub hα
    have hlen := (H.bin hx).dom_subset hyb hxy
    by_cases hlong : dom x = α
    · have heq := eq_of_sub (show Bin α x from hlong ▸ H.bin hx) hyb hxy
      exact ⟨q, hq, subset_rfl, heq ▸ he⟩
    have hl : dom x ∈ α := by
      rcases (H.ord.mem (H.height hx)).mem_trichotomous (H.ord.mem hα) with h | h | h
      · exact h
      · exact (hlong h).elim
      exact (ZFSet.mem_irrefl _ (hlen h)).elim
    rcases closed_or_succ ha with h | ⟨β, hβ, rfl⟩
    · obtain ⟨T, _, ht, hL, hs⟩ := H.level _ hα
      have hqα : dom q ∈ α := by
        rw [(he.length' (H.bin hx)).dom_eq]
        exact double_below ha ⟨H.ord.mem hα, fun e ↦ ZFSet.notMem_empty _ (e ▸ hl), h⟩ hl
      obtain ⟨r, hr, hqr, hπ⟩ := (hs.2.2.2.2 h).2 y ((hL y).mpr ⟨hy, hyb.dom_eq⟩)
        q ((ht q).mpr ⟨hq, hqα⟩) x ((ht x).mpr ⟨hx, hl⟩) he hxy
      exact ⟨r, ((hL r).mp hr).1, hqr, hπ⟩
    have hβd := H.ord.isTransitive.mem_trans hβ hα
    have hb := H.sub hβd
    have hv := H.cut hy (hyb.dom_eq.symm ▸ hβ)
    have hvb : Bin β (restrictBin y β) := restrictBin_isFunc (fun _ h ↦
      ZFSet.mem_insert_of_mem _ h) hyb
    have hxb : dom x ⊆ β := (ZFSet.mem_insert_iff.mp hl).elim
      (fun h ↦ h ▸ subset_rfl) ((H.ord.mem hβd).isTransitive _)
    have hxv := sub_of_common (H.bin hx) hvb hyb hxb hxy (restrictBin_subset _ _)
    obtain ⟨t, ht, hqt, hvt⟩ := ih _ hβ hβd hv hvb hxv
    obtain ⟨a, ha', heq⟩ := split_succ (H.ord.mem hβd) hyb
    have h0 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
    have htb := hvt.length' hvb
    have hd : double M β ∈ δ := htb.dom_eq ▸ H.height ht
    have hr : addTwo M β t (zfNat 0) a ∈ P :=
      H.append (H.append ht htb h0 (hc _ hd))
        (insert_bin_isFunc (H.ord.mem hd) htb h0) ha' (hc _ (hc _ hd))
    have htr : t ⊆ addTwo M β t (zfNat 0) a := fun _ h ↦
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h)
    have hπ := hvt.append hvb hb (addTwo_bin hb htb h0 ha') htr (ZFSet.mem_insert _ _)
    rw [heq] at hπ
    exact ⟨_, hr, hqt.trans htr, hπ⟩

/-- Projection and lifting at every index follow from the requirements at limits. -/
theorem projects : Projects M P where
  project y hy α hα hyb := by
    have hd : double M α ∈ δ := hyb.dom_eq ▸ H.height hy
    have ha : α ∈ δ := by
      rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (H.ord.mem hd) with h | h | h
      · exact H.ord.isTransitive.mem_trans h hd
      · exact h.symm ▸ hd
      exact (ZFSet.mem_irrefl _ (subset_double hα h)).elim
    exact H.project ha hy hyb
  lift x hx q hq he y hy hs := H.lift hc (H.height hy) hy (H.bin hy) hx hq he hs

end Built

end TopologyByExample.Forcing.SelfTree
