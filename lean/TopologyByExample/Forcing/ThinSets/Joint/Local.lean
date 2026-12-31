/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Joint.Sum
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Promises and disjoint supports

A kept promise can reject only finitely many members of the ideal with
pairwise disjoint supports. A maximal such family in a countable submodel
is thus an element of the submodel. It follows by elementarity that the
promise accepts any member of the ideal with support outside the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel PPointLimit
open FarRelationRows (fst snd fst_pair snd_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y X A B D a b c z θ K : ZFSet.{u}}

/-- No index occurs in both sets. -/
@[expose] def Apart (a b : ZFSet.{u}) : Prop :=
  ∀ i x, ZFSet.pair i x ∈ a → ∀ j y, ZFSet.pair j y ∈ b → i ≠ j

theorem Apart.symm (h : Apart a b) : Apart b a :=
  fun _ _ hx _ _ hy ↦ (h _ _ hy _ _ hx).symm

private theorem pure_apart (a b : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Apart (ρ a) (ρ b) :=
  .ball_pair_mem a (.ball_pair_mem (b + 2) (.not (.eq 3 1)))

private theorem pure_keeps (I T l H a b : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      Keeps (ρ I) (ρ T) (ZFSet.pair (ρ l) (ρ H)) (ρ a) (ρ b) := by
  simp only [Keeps, fst_pair, snd_pair, Almost]
  exact .ball I (.bex (H + 1) (.and
    (.bex (T + 2) (.ball 2 (.imp (.not (.mem 0 1)) (.mem 0 2))))
    (.and (.ball (a + 2) (.imp (.not (.mem 0 (l + 3))) (.mem 0 1))) (.subset (b + 2) 0))))

namespace IdealFamily

variable (S : IdealFamily V Y X)

local notation "𝒯" => finSubsetsIn V (ZFSet.prod Y X)

include S

/-- The union of countably many members with disjoint supports belongs to the sum. -/
theorem disjoint_union (hD : D ∈ V) (hc : IsCountableIn V D) (hs : D ⊆ S.sum)
    (hd : ∀ a ∈ D, ∀ b ∈ D, a ≠ b → Apart a b) : ZFSet.sUnion D ∈ S.sum := by
  refine S.mem_sum.mpr ⟨sUnion_mem hD, fun x hx ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn hD hc (fun _ h ↦ S.countable (hs h)), ?_⟩
  · obtain ⟨a, ha, hx⟩ := ZFSet.mem_sUnion.mp hx
    exact S.sub (hs ha) hx
  intro i hi
  have hm := fibre_mem S.space (trans S.index hi) (sUnion_mem hD)
  rcases ZFSet.eq_empty_or_nonempty (fibre X i (ZFSet.sUnion D)) with h | ⟨x, hx⟩
  · rw [h]
    exact (S.valid hi).empty
  obtain ⟨a, ha, hx⟩ := ZFSet.mem_sUnion.mp (mem_fibre.mp hx).2
  refine (S.valid hi).mono hm ?_ (S.project (hs ha) hi)
  intro y hy
  obtain ⟨hy, h⟩ := mem_fibre.mp hy
  obtain ⟨b, hb, h⟩ := ZFSet.mem_sUnion.mp h
  have he : a = b := by_contra fun hn ↦ hd a ha b hb hn _ _ hx _ _ h rfl
  exact mem_fibre.mpr ⟨hy, he ▸ h⟩

private theorem finite_rejected (hz : z ∈ V) (ha : a ∈ V) (hk : Keeps S.sum 𝒯 z a ∅)
    (hD : D ∈ V) (hc : IsCountableIn V D) (hs : D ⊆ S.sum)
    (hd : ∀ a ∈ D, ∀ b ∈ D, a ≠ b → Apart a b)
    (hn : ∀ b ∈ D, ¬ Keeps S.sum 𝒯 z a b) : {b | b ∈ D}.Finite := by
  obtain ⟨t, ht, h⟩ := S.isPIdeal.tail hz ha hk (S.disjoint_union hD hc hs hd)
  let E (x : ZFSet.{u}) := {b | b ∈ D ∧ x ∈ b}
  have he (x) (_ : x ∈ t) : (E x).Finite := by
    apply Set.Subsingleton.finite
    rintro b ⟨hb, hx⟩ c ⟨hc, hy⟩
    obtain ⟨i, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (S.sub (hs hb) hx)
    exact by_contra fun hn ↦ hd b hb c hc hn _ _ hx _ _ hy rfl
  refine ((finite_of_mem_finSubsetsIn S.prod_mem ht).biUnion he).subset ?_
  intro b hb
  by_contra hh
  refine hn b hb (h.mono (fun _ hx h ↦ (h hx).elim) fun x hx ↦ ?_)
  exact ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_sUnion.mpr ⟨b, hb, hx⟩,
    fun ht ↦ hh (Set.mem_iUnion₂.mpr ⟨x, ht, hb, hx⟩)⟩

/-- A promise of a submodel is kept on every increment supported on
indices outside that submodel. -/
theorem keeps_outside (hK : Model V θ K) (hI : S.sum ∈ K) (ht : 𝒯 ∈ K)
    (ha : a ∈ K) {l H : ZFSet.{u}} (hz : ZFSet.pair l H ∈ K)
    (hk : Keeps S.sum 𝒯 (ZFSet.pair l H) a ∅) (hb : b ∈ S.sum)
    (hout : ∀ i x, ZFSet.pair i x ∈ b → i ∉ K) :
    Keeps S.sum 𝒯 (ZFSet.pair l H) a b := by
  by_contra hn
  let R (c : ZFSet.{u}) := Keeps S.sum 𝒯 (ZFSet.pair l H) a c
  have hR : Definable1 V R := by
    obtain ⟨hl, hH⟩ := of_pair_mem (hK.trans hz)
    have hi := S.sum_mem
    have ht' := hK.trans ht
    have ha' := hK.trans ha
    simp only [R, Keeps, fst_pair, snd_pair, Almost]
    zfdef
  let E := ZFSet.sep (fun c ↦ ¬ R c) (S.sum ∩ K)
  have hE : E ∈ V := sep_mem_of_definable (by zfdef [hR]) (inter_mem S.sum_mem hK.elem.1)
  obtain ⟨D, hD, -, hs, hd, hm⟩ := exists_maximal_pairwise hE (empty_mem _)
    (R := Apart) (pure_apart 0 1).toDefinablePred (fun _ _ ↦ Apart.symm)
    (ZFSet.empty_subset _) (fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim)
  have hI' : D ⊆ S.sum := fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp (hs h)).1).1
  have hK' : D ⊆ K := fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp (hs h)).1).2
  have hc := isCountableIn_of_subset hD hK.elem.1 hK' hK.elem.2.1
  have hf := S.finite_rejected (hK.trans hz) (hK.trans ha) hk hD hc hI' hd
    (fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).2)
  have hU := hK.sUnion_mem (hK.finite_mem ha hf fun _ h ↦ hK' h)
  have hU' := hK.countable_subset hU (S.countable (S.disjoint_union hD hc hI' hd))
  have hap : Apart b (ZFSet.sUnion D) := by
    rintro i x hx _ _ hy rfl
    exact hout i x hx (hK.unpair (hU' hy)).1
  obtain ⟨hl, hH⟩ := hK.unpair hz
  obtain ⟨d, hdK, hdI, hh, hbad⟩ := hK.witness hI
    (P := fun d ↦ Apart d (ZFSet.sUnion D) ∧ ¬ R d)
    ((pure_apart 0 1).and (pure_keeps 2 3 4 5 6 0).not)
    [ZFSet.sUnion D, S.sum, 𝒯, l, H, a] (by simp [hU, hI, ht, hl, hH, ha])
    (fun _ _ ↦ Iff.rfl) ⟨b, hb, hap, hn⟩
  rcases hm d (ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr ⟨hdI, hdK⟩, hbad⟩) with h | ⟨e, he, h⟩
  · rcases ZFSet.eq_empty_or_nonempty d with rfl | ⟨w, hw⟩
    · exact hbad hk
    obtain ⟨i, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (S.sub hdI hw)
    exact hh _ _ hw _ _ (ZFSet.mem_sUnion.mpr ⟨_, h, hw⟩) rfl
  exact h fun _ _ hx _ _ hy ↦ hh _ _ hx _ _ (ZFSet.mem_sUnion.mpr ⟨_, he, hy⟩)

end IdealFamily

end TopologyByExample.Forcing.ThinSets
