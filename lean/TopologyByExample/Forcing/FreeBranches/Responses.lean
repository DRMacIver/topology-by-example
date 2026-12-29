/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.SmallAnswers
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Possible answers from a fixed finite free set

The conditions indexed by the chosen answers use only ordinals below a single
countable cut. Compatibility with a stem and a family of promises only requires
freeness of the two stems together and avoidance of the promises on either side.

The part of a condition above the cut contributes extra promises, one set of
predecessors for each point. An answer respecting the additional promises can
therefore be used with the full condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FreePoset RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S e D δ s t F H rows j : ZFSet.{u}}
  {Q : ForcingPoset V}

/-- The answer uses a small condition compatible with the stem and promises. -/
@[expose] def Offers (V : Set ZFSet.{u}) [TransitiveModel V]
    (S P e D δ s F j : ZFSet.{u}) : Prop :=
  ∃ a ∈ P, ZFSet.pair a j ∈ D ∧ ∃ t ∈ freeParts V S, ∃ H ∈ promises V S,
    ZFSet.pair a (ZFSet.pair t H) ∈ e ∧ t ⊆ δ ∧ (∀ z ∈ H, z ⊆ δ) ∧
    (∃ v ∈ freeParts V S, s ⊆ v ∧ t ⊆ v) ∧ (∀ α ∈ s, α ∉ t → ∀ z ∈ H, α ∉ z) ∧
      ∀ α ∈ t, α ∉ s → ∀ z ∈ F, α ∉ z

/-- Removing promises preserves a possible answer. -/
theorem Offers.mono {P : ZFSet.{u}} (ho : Offers V S P e D δ s F j) (hh : H ⊆ F) :
    Offers V S P e D δ s H j := by
  obtain ⟨a, ha, haj, t, ht, G, hG, he, hc, hc', hf, hv, huv⟩ := ho
  exact ⟨a, ha, haj, t, ht, G, hG, he, hc, hc', hf, hv, fun α hα hαs z hz ↦
    huv α hα hαs z (hh hz)⟩

/-- The small answers are predense in every row. -/
theorem offers_all (hQ : Q.P = aleph1In V)
    (h : IsCopy (freeParts V S) (promises V S) Q.le Q.P e) (ht : Thin V S)
    (he : e ∈ V) (hr : rows ∈ V) (hd : D ∈ V) (hD : SetTable Q rows D) :
    ∃ δ ∈ aleph1In V, ∀ s ∈ freeParts V S, ∀ F ∈ promises V S, ∀ m ∈ ZFSet.omega,
      ∃ j ∈ ZFSet.omega, ZFSet.pair m j ∈ rows ∧ Offers V S Q.P e D δ s F j := by
  obtain ⟨δ, hδ, hcut⟩ := exists_cut hQ h ht he hr hd hD
  refine ⟨δ, hδ, fun s hs F hF m hm ↦ ?_⟩
  obtain ⟨x, hx, hxs⟩ := h.surj s hs F hF
  obtain ⟨j, hj, hmj, a, ha, ⟨t, hft, H, hH, hat, htδ, hHδ⟩, haj, b, hb, hbx, hba⟩ :=
    hcut m hm x hx
  obtain ⟨v, hv, G, hG, hbv⟩ := h.total b hb
  have hs' := (h.le_iff b hb x hx v hv s hs G hG F hF hbv hxs).mp hbx
  have ht' := (h.le_iff b hb a ha v hv t hft G hG H hH hbv hat).mp hba
  exact ⟨j, hj, hmj, a, ha, haj, t, hft, H, hH, hat, htδ, hHδ, ⟨v, hv, hs'.1, ht'.1⟩,
    fun α hα ↦ ht'.2.2 α (hs'.1 hα), fun α hα ↦ hs'.2.2 α (ht'.1 hα)⟩

/-- The promises associated with a condition after cutting down the stem. -/
theorem exists_promises (ht : Thin V S) (hs : s ∈ freeParts V S) (hF : F ∈ promises V S)
    (δ : ZFSet.{u}) :
    ∃ G ∈ promises V S, F ⊆ G ∧ ∀ β ∈ s, β ∉ δ → ∃ z ∈ G, ∀ α ∈ aleph1In V,
      ZFSet.pair α β ∈ S → α ∈ z := by
  have hB := boundedSets_mem ht.mem
  obtain ⟨-, hsw, hsf, -⟩ := mem_freeParts.mp hs
  let pred (β : ZFSet.{u}) := ZFSet.sep (fun α ↦ ZFSet.pair α β ∈ S) (aleph1In V)
  obtain ⟨G, hG, hg⟩ := exists_mem_finSubsetsIn hB
    ((hsf.sep (· ∉ δ)).image pred) (by
      rintro z ⟨β, hβ, rfl⟩
      exact ht.preds_mem (hsw hβ.1))
  exact ⟨_, union_mem_finSubsetsIn hB hF hG, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    fun β hβ hβδ ↦ ⟨pred β, ZFSet.mem_union.mpr (.inr ((hg _).mpr
      ⟨β, ⟨hβ, hβδ⟩, rfl⟩)), fun α hα hαβ ↦ ZFSet.mem_sep.mpr ⟨hα, hαβ⟩⟩⟩

/-- Lift a small answer from the cut stem to the whole condition. -/
theorem Offers.lift {x G : ZFSet.{u}}
    (h : IsCopy (freeParts V S) (promises V S) Q.le Q.P e)
    (ht : Thin V S) (hδ : δ ∈ aleph1In V) (hx : x ∈ Q.P) (hs : s ∈ freeParts V S)
    (hF : F ∈ promises V S) (hxs : ZFSet.pair x (ZFSet.pair s F) ∈ e) (hFG : F ⊆ G)
    (hp : ∀ β ∈ s, β ∉ δ → ∃ z ∈ G, ∀ α ∈ aleph1In V, ZFSet.pair α β ∈ S → α ∈ z)
    (ho : Offers V S Q.P e D δ (s ∩ δ) G j) :
    ∃ a ∈ Q.P, ZFSet.pair a j ∈ D ∧ Q.Compat x a := by
  obtain ⟨a, ha, haj, t, ht', H, hH, hat, htδ, hHδ, ⟨v, hv, hsv, htv⟩, hav, havo⟩ := ho
  obtain ⟨hsm, hsw, hsf, hsfree⟩ := mem_freeParts.mp hs
  obtain ⟨htm, htw, htf, -⟩ := mem_freeParts.mp ht'
  have hfree := (mem_freeParts.mp hv).2.2.2
  have hsub {α : ZFSet.{u}} (hα : α ∈ s ∪ t) (hαδ : α ∈ δ) : α ∈ v :=
    (ZFSet.mem_union.mp hα).elim (fun h ↦ hsv (ZFSet.mem_inter.mpr ⟨h, hαδ⟩)) (htv ·)
  have hst : s ∪ t ∈ freeParts V S := by
    refine mem_freeParts.mpr ⟨union_mem hsm htm, fun _ h ↦ (ZFSet.mem_union.mp h).elim
      (hsw ·) (htw ·), (hsf.union htf).subset fun _ h ↦ ZFSet.mem_union.mp h,
      fun α hα β hβ hαβ hrel ↦ ?_⟩
    by_cases hβδ : β ∈ δ
    · have hαδ := (isOrdinal_aleph1In.mem hδ).isTransitive _ hβδ hαβ
      exact hfree _ (hsub hα hαδ) _ (hsub hβ hβδ) hαβ hrel
    have hβs := (ZFSet.mem_union.mp hβ).resolve_right fun h ↦ hβδ (htδ h)
    have hαs : α ∉ s := fun h ↦ hsfree _ h _ hβs hαβ hrel
    have hαt := (ZFSet.mem_union.mp hα).resolve_left hαs
    obtain ⟨z, hz, hpred⟩ := hp β hβs hβδ
    exact havo α hαt (fun h ↦ hαs (ZFSet.mem_inter.mp h).1) z hz (hpred α (htw hαt) hrel)
  have hFH : F ∪ H ∈ promises V S := union_mem_finSubsetsIn (boundedSets_mem ht.mem) hF hH
  obtain ⟨b, hb, hbt⟩ := h.surj _ hst _ hFH
  refine ⟨a, ha, haj, b, hb, (h.le_iff b hb x hx _ hst s hs _ hFH F hF hbt hxs).mpr
    ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      fun α hα hαs z hz ↦ havo α ((ZFSet.mem_union.mp hα).resolve_left hαs)
        (fun h ↦ hαs (ZFSet.mem_inter.mp h).1) z (hFG hz)⟩,
    (h.le_iff b hb a ha _ hst t ht' _ hFH H hH hbt hat).mpr
      ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
        fun α hα hαt z hz hαz ↦ ?_⟩⟩
  exact hav α (ZFSet.mem_inter.mpr ⟨(ZFSet.mem_union.mp hα).resolve_right hαt, hHδ z hz hαz⟩)
    hαt z hz hαz

end TopologyByExample.Forcing.FreeBranches
