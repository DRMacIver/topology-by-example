/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeTopology

/-!
# Directed suprema at one height

The block in construction (II) of Zhengmao He's *A locally compact dcpo
is not Scott sober* is indexed by proper subsets of the old points to
exclude. Its finite subsets approximate the target point from below.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.HeDcpo

open He

/-- The conditions permitting a common block for a family of points at one height. -/
structure Fan (z : HeDcpo) (Y : Set HeDcpo) (a : Rank) : Prop where
  same : ∀ y ∈ Y, y.ht = z.ht
  outside : ∀ y ∈ Y, ¬z ≤ y
  earlier : ∀ y ∈ insert z Y, y.rk < a
  avoid : ∀ F : Finset HeDcpo, (∀ w ∈ F, ¬z ≤ w) → ∃ y ∈ Y, ∀ w ∈ F, ¬y ≤ w
  bound : ∀ i : Coord, ∃ S : Finset (Letter i.2.2),
    S.card ≤ width (u z.ht) (weight i) ∧
    (z.ht = i.1 → Γ a i.2.1 i.2.2 ⊆ S) ∧
    ∀ y ∈ insert z Y, ∀ w ≥ y, w.ht = i.1 → Γ w.rk i.2.1 i.2.2 ⊆ S

namespace Fan

variable {z : HeDcpo} {Y : Set HeDcpo} {a : Rank}

private def T (z : HeDcpo) (Y : Set HeDcpo) :=
  {w | (∃ y ∈ Y, y ≤ w) ∧ ¬z ≤ w}

private abbrev J (z : HeDcpo) (Y : Set HeDcpo) := Iio (T z Y)

private def extSet (z : HeDcpo) (Y : Set HeDcpo) (K : Set HeDcpo) : Set HeDcpo :=
  {w | z ≤ w ∨ ∀ F : Finset HeDcpo, (F : Set HeDcpo) ⊆ K →
    ∃ y ∈ Y, y ≤ w ∧ ∀ x ∈ F, ¬y ≤ x}

private theorem above {w : HeDcpo} {K : Set HeDcpo} (hw : w ∈ extSet z Y K) :
    ∃ y ∈ insert z Y, y ≤ w := by
  rcases hw with h|h
  · exact ⟨z,mem_insert _ _,h⟩
  obtain ⟨y,hy,hy',_⟩ := h ∅ (by simp)
  exact ⟨y,Or.inr hy,hy'⟩

private theorem endpt {w : HeDcpo} (hw : w ∈ extSet z Y (T z Y)) : z ≤ w := by
  rcases hw with h|h
  · exact h
  by_contra hn
  obtain ⟨y,hy,hyw,_⟩ := h ∅ (by simp)
  have hmem : w ∈ T z Y := ⟨⟨y,hy,hyw⟩,hn⟩
  obtain ⟨_,_,he,hn'⟩ := h {w} (by simpa)
  exact hn' _ (Finset.mem_singleton_self _) he

private theorem many (b : Fan z Y a) : (T z Y).Infinite := by
  intro ht
  obtain ⟨y,hy,hh⟩ := b.avoid ht.toFinset (fun w hw ↦
    (show w ∈ T z Y from ht.mem_toFinset.mp hw).2)
  have hmem : y ∈ T z Y := ⟨⟨y,hy,le_rfl⟩,b.outside _ hy⟩
  exact hh y (ht.mem_toFinset.mpr hmem) le_rfl

private theorem plan (b : Fan z Y a) :
    Plan a (fun _ : J z Y ↦ z.ht) (fun K ↦ extSet z Y K.val) := by
  classical
  refine ⟨?_,monotone_const,?_,?_,?_,?_,?_,?_⟩
  · refine ⟨fun K ↦ (raw '' K.val,0),?_,?_⟩
    · intro K L he
      exact Subtype.ext ((Set.image_injective.mpr (fun _ _ h ↦ HeDcpo.ext h))
        (Prod.mk.inj he).1)
    · rintro K _ ⟨w,hw,rfl⟩
      obtain ⟨y,hy,hyw⟩ := (show w ∈ T z Y from (mem_Iio.mp K.property).le hw).1
      exact (rk_anti hyw).trans_lt (b.earlier y (Or.inr hy))
  · intro K L h w hw
    exact Or.imp_right (fun h' F hf ↦ h' F (hf.trans h)) hw
  · intro K w v hw h
    rcases h with h|h
    · exact Or.inl (h.trans hw)
    exact Or.inr fun F hf ↦ by
      obtain ⟨y,hy,hwy,he⟩ := h F hf
      exact ⟨y,hy,hwy.trans hw,he⟩
  · intro K w hw
    obtain ⟨y,hy,hyw⟩ := above hw
    exact (rk_anti hyw).trans_lt (b.earlier y hy)
  · intro K w hw
    obtain ⟨y,hy,hyw⟩ := above hw
    rcases hy with rfl|hy
    · exact ht_mono hyw
    · exact (b.same y hy).ge.trans (ht_mono hyw)
  · intro K i
    obtain ⟨S,hs,hg,h⟩ := b.bound i
    refine ⟨S,hs,fun _ _ ↦ hg,fun w hw ↦ ?_⟩
    obtain ⟨y,hy,hyw⟩ := above hw
    exact h y hy w hyw
  intro D hn hd
  let L : Set HeDcpo := ⋃ K ∈ D, K.val
  have hL : L ⊆ T z Y := iUnion₂_subset fun K _ ↦ (mem_Iio.mp K.property).le
  have sub (K) (hk : K ∈ D) : K.val ⊆ L :=
    fun _ h ↦ mem_iUnion₂.mpr ⟨K,hk,h⟩
  have hfin (F : Finset HeDcpo) (hf : (F : Set HeDcpo) ⊆ L) :
      ∃ K ∈ D, (F : Set HeDcpo) ⊆ K.val := by
    induction F using Finset.induction_on with
    | empty => exact hn.imp fun _ h ↦ ⟨h, by simp⟩
    | @insert w F _ ih =>
      rw [Finset.coe_insert, insert_subset_iff] at hf
      obtain ⟨K,hk,hw⟩ := mem_iUnion₂.mp hf.1
      obtain ⟨M,hm,hf'⟩ := ih hf.2
      obtain ⟨N,hn,hkn,hmn⟩ := hd K hk M hm
      exact ⟨N,hn,by rw [Finset.coe_insert]; exact insert_subset (hkn hw) (hf'.trans hmn)⟩
  have hlim (w) (hw : ∀ K ∈ D, w ∈ extSet z Y K.val) : w ∈ extSet z Y L := by
    by_cases h : z ≤ w
    · exact Or.inl h
    refine Or.inr fun F hf ↦ ?_
    obtain ⟨K,hk,hsub⟩ := hfin F hf
    exact (Or.resolve_left (hw K hk) h) F hsub
  have hh (t) (ht : t < z.ht) : ∃ _ ∈ D, t < z.ht := hn.imp fun _ h ↦ ⟨h,ht⟩
  rcases hL.eq_or_lt with h|h
  · refine Or.inr ⟨z,fun K hk ↦ ?_,fun _ _ ↦ Or.inl le_rfl,
      fun w hw ↦ endpt (h ▸ hlim w hw),hh⟩
    have hsub : L ⊆ K.val := iUnion₂_subset fun M hm ↦ hk M hm
    exact (mem_Iio.mp K.property).not_ge (h ▸ hsub)
  · exact Or.inl ⟨⟨L,h⟩, ⟨fun K hk ↦ sub K hk, fun _ hk ↦
      iUnion₂_subset fun M hm ↦ hk hm⟩,hlim,hh⟩

/-- Every Scott neighbourhood of the target meets the family. -/
theorem hits (b : Fan z Y a) {U : Set HeDcpo} (ho : IsOpen U) (hz : z ∈ U) :
    ∃ y ∈ Y, y ∈ U := by
  classical
  obtain ⟨x,hx⟩ := (plan b).realize
  let D := {K : J z Y | K.val.Finite}
  have mk {F : Set HeDcpo} (hf : F.Finite) (hs : F ⊆ T z Y) : F ∈ J z Y :=
    lt_of_le_of_ne hs (fun h ↦ many b (h ▸ hf))
  have hn : D.Nonempty := ⟨⟨∅,mk finite_empty (empty_subset _)⟩,finite_empty⟩
  have hd : DirectedOn (· ≤ ·) (x '' D) := by
    rintro _ ⟨K,hK,rfl⟩ _ ⟨L,hL,rfl⟩
    have hfin : (K.val ∪ L.val).Finite := Set.Finite.union hK hL
    let M : J z Y := ⟨_,mk hfin (union_subset (mem_Iio.mp K.property).le
      (mem_Iio.mp L.property).le)⟩
    exact ⟨x M, mem_image_of_mem _ (show M ∈ D from hfin),
      (hx.up _ _).mpr (Or.inl ⟨M,subset_union_left,rfl⟩),
      (hx.up _ _).mpr (Or.inl ⟨M,subset_union_right,rfl⟩)⟩
  have hs : IsLUB (x '' D) z := by
    constructor
    · rintro _ ⟨K,_,rfl⟩
      exact (hx.up _ _).mpr (Or.inr (Or.inl le_rfl))
    · intro w hw
      obtain ⟨K,hk⟩ := hn
      by_contra hzw
      have outside (L : J z Y) (hl : L ∈ D) (he : w ∈ extSet z Y L.val) : False := by
        obtain ⟨y,hy,hyw,_⟩ := he.resolve_left hzw ∅ (by simp)
        have hmem : w ∈ T z Y := ⟨⟨y,hy,hyw⟩,hzw⟩
        let M : J z Y := ⟨{w},mk (finite_singleton _) (singleton_subset_iff.mpr hmem)⟩
        have hum := hw (mem_image_of_mem x (show M ∈ D from finite_singleton _))
        rcases (hx.up _ _).mp hum with ⟨j,_,rfl⟩|he'
        · exact ((plan b).rank _ _ he).ne (hx.rank j)
        · obtain ⟨_,_,hle,hmiss⟩ := he'.resolve_left hzw {w} (by simp [M])
          exact hmiss _ (Finset.mem_singleton_self _) hle
      rcases (hx.up _ _).mp (hw (mem_image_of_mem x hk)) with ⟨j,_,rfl⟩|he
      · have hsub : T z Y ⊆ j.val := by
          intro v hv
          let M : J z Y := ⟨{v},mk (finite_singleton _) (singleton_subset_iff.mpr hv)⟩
          have hum := hw (mem_image_of_mem x (show M ∈ D from finite_singleton _))
          rcases (hx.up _ _).mp hum with ⟨l,hml,heq⟩|he'
          · obtain rfl := hx.injective heq
            exact (show M.val ⊆ _ from hml) (mem_singleton _)
          exact (outside M (finite_singleton _) he').elim
        exact (mem_Iio.mp j.property).not_ge hsub
      · exact outside K hk he
  obtain ⟨_,⟨K,hk,rfl⟩,hi⟩ := ho.2 _ (hn.image x) hd z hs hz
  have hf : K.val.Finite := hk
  obtain ⟨y,hy,hh⟩ := b.avoid hf.toFinset (fun w hw ↦
    (show w ∈ T z Y from (mem_Iio.mp K.property).le (hf.mem_toFinset.mp hw)).2)
  refine ⟨y,hy,ho.1 ((hx.up _ _).mpr (Or.inr (Or.inr ?_))) hi⟩
  exact fun _ h ↦ ⟨y,hy,le_rfl,fun w hw ↦ hh w (hf.mem_toFinset.mpr (h hw))⟩

end Fan

end TopologyByExample.HeDcpo
