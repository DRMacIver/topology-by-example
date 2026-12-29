/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Formula
public import TopologyByExample.Forcing.MixedIteration.Rule

/-!
# Choosing the avoiding orders along a list of names

At every proper initial stage CH still holds. This supplies the small
copy required by the first-order choice rule. The resulting iteration
uses only σ-centred orders robust for the narrow sequences of the
preceding stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {M : CTM.{u}} {raw α : ZFSet.{u}} {B : Book M}

/-- Choose the order after evaluating the list in the earlier extension. -/
def rule : Book.Rule M := fun B S R _ hα ↦
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    Fits (M.extend _ hK).carrier (B.listed (B.index_lt hα) R K)
      (B.listed (B.index_lt hα) S K) (aleph1In M.carrier)

theorem followable (hCH : CHIn M.carrier) :
    Book.Rule.Followable (rule (M := M)) := by
  obtain ⟨Ξ, hΞ, hspec⟩ := exists_property.{u}
  have hs {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
      aleph1In M.carrier ∈ (M.extend P hK).carrier :=
    subset_genericExtension _ hK.one_mem aleph1In_mem
  refine (Book.followable_companion hΞ Hechler.FS_mem fun B α hα K hK S hS _ ↦ ?_).congr
    fun B F₀ hF₀ F hF α hα ↦ forall₂_congr fun K hK ↦
      hspec _ _ _ _ (B.listed_mem _ hF hK) (B.listed_mem _ hF₀ hK) (hs hK)
  obtain ⟨h1, hCH'⟩ := FSBook.stage_ch M B.mem B.func hCH hα hK
  obtain ⟨R, hR, hRs, h⟩ := exists_fits hCH' S
  rw [h1] at hRs h
  exact ⟨R, hR, hRs, (hspec _ _ _ _ hR hS (hs hK)).mpr h⟩

/-- A finite support iteration following the list at every stage. -/
def Follows (B : Book M) (raw : ZFSet.{u}) : Prop :=
  ∀ α, ∀ hα : α ∈ aleph2In M.carrier, rule B (apply raw α) (apply B.f α) α hα

theorem exists_follows (hCH : CHIn M.carrier) (hr : raw ∈ M.carrier)
    (hf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw) :
    ∃ B : Book M, Follows B raw := by
  obtain ⟨B, hb⟩ := Book.exists_ruled_book (followable hCH).isRule hr hf
  exact ⟨B, fun α hα ↦ hb α hα
    ((followable hCH).exists_name B _ (apply_mem_codomain hf hα) α hα)⟩

theorem Follows.good (h : Follows B raw) (α) (hα : α ∈ aleph2In M.carrier) :
    B.Good α := by
  have hF := B.name_mem hα
  have hα' := B.index_lt hα
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) (apply B.f α) :=
    (fsIter_isPreorder_iff M B.mem B.func hα' hF).mpr fun K hK ↦
      (h α hα K hK).preorder h0 (B.listed_subset _ _ _)
  exact ⟨hpre, (fsIter_isCCC_iff M B.mem B.func hα' hF hpre (B.hasCCC hα')).mpr fun K hK ↦
    isSigmaCentredIn_implies_hasCCC _ ((h α hα K hK).isSigmaCentredIn rfl rfl)⟩

theorem Follows.centred (h : Follows B raw) (α) (hα : α ∈ aleph2In M.carrier)
    (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    IsSigmaCentredIn (M.extend _ hK).carrier ((fsFrame M.carrier).stagePoset B.mem B.func
      (B.index_lt hα) (B.name_mem hα) (h.good α hα) hK) :=
  (h α hα K hK).isSigmaCentredIn rfl rfl

theorem Follows.robust (h : Follows B raw) {A : ZFSet.{u}} (α) (hα : α ∈ aleph2In M.carrier)
    (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hα)) K)
    (hA : A ∈ (M.extend _ hK).carrier)
    (hn : Tower.Narrow (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    Tower.Robust (M.extend _ hK).carrier A (aleph1In M.carrier) (B.rel hα K) := by
  have he := ccc_aleph1In_eq M _ (B.hasCCC (B.index_lt hα)) hK
  have hs : B.rel hα K ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
    B.rel_subset hα K
  have hf : Fits (M.extend _ hK).carrier (B.rel hα K)
      (B.listed (B.index_lt hα) (apply raw α) K) (aleph1In M.carrier) := h α hα K hK
  rw [← he] at hf hn hs ⊢
  exact hf.robust hA hn hs

end TopologyByExample.Forcing.Malykhin
