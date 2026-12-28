/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.BlockGeneric

/-!
# Preserving families which avoid finite unions

Each stem covers points only in the rows of its finitely many centres.
Choose a member of the given family avoiding these and any other prescribed
rows. Protect all its points at once to keep the new row away from it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

/-- A family of finite subsets of an initial segment. -/
def Petals (d A : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, a ⊆ d ∧ {x | x ∈ a}.Finite

/-- No finite union of rows meets all members of the family. -/
def Escapes (d H A : ZFSet.{u}) : Prop :=
  ∀ F, F ⊆ d → {x | x ∈ F}.Finite → ∃ a ∈ A, ∀ t ∈ a, ¬ Hit H F t

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H D A s : ZFSet.{u}}

/-- A finite list of centres covers a stem and is itself covered by the stem. -/
theorem centres (hd : d ∈ V) (hH : H ∈ V) (hD : D ∈ V) (o : ZFSet.IsOrdinal d)
    (hR : Rows V d H) (hs : D ⊆ d)
    (hf : s ∈ finSubsetsIn V (blocks (finSubsetsIn V d) H D)) :
    ∃ F ∈ finSubsetsIn V d, (∀ x ∈ F, Covered H s x) ∧ ∀ t, Covered H s t → Hit H F t := by
  have hm := blocks_mem (finSubsetsIn_mem hd) hH hD
  obtain ⟨hu, hfin⟩ := (mem_finSubsetsIn_iff hm).mp hf
  have hc : ∀ b ∈ s, pairFst b ∈ d ∧ Inside H b (pairFst b) := by
    intro b hb
    obtain ⟨x, hx, F, _, rfl, ht⟩ := mem_blocks.mp (hu hb)
    rw [pairFst_pair]
    exact ⟨hs hx, hR.centre o (hs hx) ht⟩
  obtain ⟨F, hF, he⟩ := exists_mem_finSubsetsIn hd (hfin.image pairFst) (by
    rintro _ ⟨b, hb, rfl⟩
    exact (hc b hb).1)
  refine ⟨F, hF, fun x hx ↦ ?_, ?_⟩
  · obtain ⟨b, hb, rfl⟩ := (he _).mp hx
    exact ⟨b, hb, (hc b hb).2⟩
  rintro t ⟨b, hb, hin⟩
  exact ⟨_, (he _).mpr ⟨b, hb, rfl⟩, hin.1⟩

/-- Inserting a new row leaves every old escaping family free to avoid it. -/
theorem selected_avoids {hd : d ∈ V} {hH : H ∈ V} {hD : D ∈ V}
    {G : Set ZFSet.{u}} (hG : IsGeneric (blockOrder hd hH hD) G)
    (o : ZFSet.IsOrdinal d) (hR : Rows V d H) (hs : D ⊆ d)
    (hA : A ∈ V) (ha : Petals d A) (he : Escapes d H A)
    {F : ZFSet.{u}} (hF : F ∈ finSubsetsIn V d) :
    ∃ a ∈ A, ∀ t ∈ a, ¬ Hit H F t ∧ ¬ Selected H G t := by
  have hf := mem_of_mem_finSubsetsIn hd hF
  have hm := blocks_mem (finSubsetsIn_mem hd) hH hD
  have hsm := finSubsetsIn_mem hm
  have hw := tags_mem hd
  have hpm := finSubsetsIn_mem hw
  obtain ⟨_, hp, s, -, P, -, rfl, a, ham, hu⟩ := hG.meets_of_refinements
    (F := fun p ↦ ∃ s ∈ finSubsetsIn V (blocks (finSubsetsIn V d) H D),
      ∃ P ∈ finSubsetsIn V (tags d), p = ZFSet.pair s P ∧
        ∃ a ∈ A, ∀ t ∈ a, ¬ Hit H F t ∧ ¬ Covered H s t ∧ ZFSet.pair ∅ t ∈ P)
    (by unfold Covered Inside Hit pairFst pairSnd; zfdef) (by
      intro q hq
      obtain ⟨s, hsf, P, hP, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq)
      obtain ⟨R, hr, -, hc⟩ := centres hd hH hD o hR hs hsf
      have hfr := (mem_finSubsetsIn_iff hd).mp (union_mem_finSubsetsIn hd hF hr)
      obtain ⟨a, ham, ho⟩ := he _ hfr.1 hfr.2
      obtain ⟨hsub, hfin⟩ := ha a ham
      obtain ⟨Q, hQ, heq⟩ := exists_mem_finSubsetsIn hw (hfin.image (ZFSet.pair ∅)) (by
        rintro _ ⟨t, ht, rfl⟩
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hsub ht⟩)
      have hU := union_mem_finSubsetsIn hw hP hQ
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hsf, hU⟩, (block_le hd hH hD).mpr
        ⟨hsf, hU, hsf, hP, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
          fun _ h hn ↦ (hn h).elim⟩, _, hsf, _, hU, rfl, a, ham, fun t ht ↦ ⟨?_, ?_, ?_⟩⟩
      · rintro ⟨y, hy, hyt⟩
        exact ho t ht ⟨y, ZFSet.mem_union.mpr (.inl hy), hyt⟩
      · intro hcov
        obtain ⟨y, hy, hyt⟩ := hc _ hcov
        exact ho t ht ⟨y, ZFSet.mem_union.mpr (.inr hy), hyt⟩
      exact ZFSet.mem_union.mpr (.inr ((heq _).mpr ⟨t, ht, rfl⟩)))
  refine ⟨a, ham, fun t ht ↦ ⟨(hu t ht).1, fun h ↦ (hu t ht).2.1
    (protected_by hG hp (hu t ht).2.2 ((ha a ham).1 ht) ?_ h)⟩⟩
  rw [Forbids, pairFst_pair, pairSnd_pair]
  exact .inl ⟨rfl, rfl⟩

end TopologyByExample.Forcing.DowCompacta
