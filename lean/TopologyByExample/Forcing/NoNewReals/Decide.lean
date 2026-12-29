/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula
public import TopologyByExample.Forcing.NoNewReals.Base
public import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.FormulaMeta.ElemTactic
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TestSystems.Quotient

/-!
# Deciding countable bounds at individual coordinates

Suppose every condition of an iterand can be extended to satisfy a given requirement
with a countable ordinal as witness. We lift this dense set to the entire iteration.
One ground parameter lets us take witnesses from any countable elementary submodel
containing it, uniformly over all stages and countable ordinal inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit CaptureIteration

variable {M : CTM.{u}} {κ ξ β γ p o : ZFSet.{u}} {S : CSIterSpec M κ}

/-- The first argument of the requirement is the entry of the condition. The two ordinals
are an input and a witness. The fourth argument is `ω`. -/
@[expose] def DecidesAt (S : CSIterSpec M κ) (R : Requirement.{u}) (hξ : ξ ∈ κ)
    (p β γ : ZFSet.{u}) : Prop :=
  ξ ∈ dom p ∧ ∀ G (hG : IsGeneric (before S hξ) G), restrict p ξ ∈ G →
    R.test (M.extend _ hG).carrier (val G (apply p ξ)) β γ ZFSet.omega

private theorem forced_iff (R : Requirement.{u}) (hξ : ξ ∈ κ)
    (hp : p ∈ (before S hξ).P) (hβ : β ∈ aleph1In M.carrier)
    (hγ : γ ∈ aleph1In M.carrier) {σ} (hσ : σ ∈ (csIterStageQ M S hξ).B) :
    R.Forced M.carrier (before S hξ).P (before S hξ).le p σ (check ∅ β) (check ∅ γ)
      (check ∅ ZFSet.omega) ↔ ∀ G (hG : IsGeneric (before S hξ) G), p ∈ G →
        R.test (M.extend _ hG).carrier (val G σ) β γ ZFSet.omega := by
  let Q := csIterStageQ M S hξ
  refine (R.forced_iff ⟨trans Q.B_mem hσ, Q.B_names _ hσ⟩
    (check_name rfl (trans aleph1In_mem hβ)) (check_name rfl (trans aleph1In_mem hγ))
    (check_name rfl omega_mem) hp).trans ?_
  exact forall₂_congr fun _ hG ↦ by
    have h0 : ∅ ∈ _ := hG.one_mem
    rw [val_check h0, val_check h0, val_check h0]

/-- A dense requirement on the iterand lifts to a dense set in the full order. -/
theorem exists_decidesAt (ho : TopName S o) (R : Requirement.{u}) (hξ : ξ ∈ κ)
    (hβ : β ∈ aleph1In M.carrier)
    (hd : ∀ G (hG : IsGeneric (before S hξ) G), ∀ y ∈ ((csIterStageQ M S hξ).eval hG).P,
      ∃ z, ((csIterStageQ M S hξ).eval hG).Le z y ∧ ∃ γ ∈ aleph1In M.carrier,
        R.test (M.extend _ hG).carrier z β γ ZFSet.omega) (hp : p ∈ (full S).P) :
    ∃ q, (full S).Le q p ∧ ∃ γ ∈ aleph1In M.carrier, DecidesAt S R hξ q β γ := by
  have hi := ZFSet.mem_insert_of_mem κ hξ
  have hs := succ_stage hξ S
  obtain ⟨hC, hCκ, hc⟩ := pad_args hξ S.κ_mem
  have he := pad_le ho hC hCκ hc hi hp
  let r := restrict (pad o {ξ} ξ p) (insert ξ ξ)
  have hr : r ∈ (csIterPoset M S hs).P := res_mem hs he.mem_left
  have hdr : ξ ∈ dom r := by
    unfold r; rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨mem_dom_pad_self ho hξ, ZFSet.mem_insert _ _⟩
  obtain ⟨G, hG, hrG⟩ := exists_generic M (before S hξ) (res_mem hi hr)
  obtain ⟨z, hz, γ, hγ, ht⟩ := hd G hG _ (PartitionTight.last_le hG (.refl hr) hdr hrG).2.mem_left
  obtain ⟨r', hr', hdr', hrG', -, hv⟩ := RandomGuess.exists_realize hs hG hrG hz.mem_left
  let Q := csIterStageQ M S hξ
  have hB := (entry ((mem_stage hs).mp hr').1 hξ hdr').1
  obtain ⟨b, hb, hbf⟩ := (R.truth ⟨trans Q.B_mem hB, Q.B_names _ hB⟩
    (check_name rfl (trans aleph1In_mem hβ)) (check_name rfl (trans aleph1In_mem hγ))
    (check_name rfl omega_mem) hG).mp (by
      have h0 : ∅ ∈ G := hG.one_mem
      rwa [hv, val_check h0, val_check h0, val_check h0])
  obtain ⟨v, hvr, -, hdv, -, hvb, hva⟩ := RandomGuess.exists_common hG hr hdr hrG hr' hdr' hrG'
    hb (hv.symm ▸ hz)
  have hvd := ((mem_stage hs).mp hvr.mem_left).2
  obtain ⟨hw, hwv, hwe, -⟩ := splice_spec hs he.mem_left hvd
    ((le_stage hs hvd dom_restrict_subset).mp hvr)
  have hx : ξ ∈ dom (splice v (insert ξ ξ) (pad o {ξ} ξ p)) := mem_dom_splice.mpr (.inl hdv)
  have hx' := ZFSet.mem_insert ξ ξ
  rw [← hwv, apply_restrict (spec_of hw).2.1 hx hx'] at hva
  refine ⟨_, hwe.trans he, γ, hγ, hx, fun K hK hwK ↦ ?_⟩
  rw [hva]
  rw [← restrict_restrict_of_subset (show ξ ⊆ insert ξ ξ from fun _ h ↦
    ZFSet.mem_insert_of_mem _ h), hwv] at hwK
  exact (forced_iff R hξ (hG.subset hb) hβ hγ hB).mp hbf _ hK
    (hK.upward hwK hvb.mem_right hvb)

/-- A single parameter puts all the tables of conditions and witnesses into submodels. -/
theorem exists_decisions_code (S : CSIterSpec M κ) (R : Requirement.{u}) :
    ∃ C ∈ M.carrier, ∀ θ K, Model M.carrier θ K → C ∈ K → ∀ ξ ∈ K, ∀ hξ : ξ ∈ κ,
      ∀ β ∈ K, β ∈ aleph1In M.carrier → ∃ Y ∈ K, ∀ p γ, ZFSet.pair p γ ∈ Y ↔
        p ∈ (full S).P ∧ γ ∈ aleph1In M.carrier ∧ DecidesAt S R hξ p β γ := by
  let A (ξ) := ZFSet.sep (fun p ↦ dom p ⊆ ξ) (full S).P
  let L (ξ) := (full S).le ∩ ZFSet.prod (A ξ) (A ξ)
  let test (ν : ℕ → ZFSet.{u}) := ∃ p ∈ (full S).P, ∃ γ ∈ aleph1In M.carrier,
    ν 0 = ZFSet.pair p γ ∧ ν 1 ∈ dom p ∧
      R.Forced M.carrier (A (ν 1)) (L (ν 1)) (restrict p (ν 1)) (apply p (ν 1))
        (check ∅ (ν 2)) (check ∅ γ) (check ∅ ZFSet.omega)
  have hP := (full S).P_mem
  have hL := (full S).le_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have htest : DefinablePred M.carrier test := by
    unfold test L A
    zfdef
    refine R.forced_term ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> zfdef
    all_goals exact FormulaMeta.defTerm_check (empty_mem _) (by zfdef)
  obtain ⟨C, hC, he⟩ := code_sections (domains := [κ, aleph1In M.carrier]) (prod_mem hP h1)
    (by simp [S.κ_mem, h1]) htest
  refine ⟨C, hC, fun θ K hK hCK ξ hξK hξ β hβK hβ ↦
    ⟨_, he θ K hK hCK [ξ, β] (.cons ⟨hξK, hξ⟩ (.cons ⟨hβK, hβ⟩ .nil)), fun p γ ↦ ?_⟩⟩
  have hi := ZFSet.mem_insert_of_mem κ hξ
  have ha : A ξ = (before S hξ).P := ZFSet.ext fun _ ↦ ZFSet.mem_sep.trans (mem_stage hi).symm
  have hl : L ξ = (before S hξ).le := by
    unfold L
    rw [ha]
    ext z
    rw [ZFSet.mem_inter]
    refine ⟨fun ⟨h, h'⟩ ↦ ?_, fun h ↦ ⟨?_, (before S hξ).le_subset h⟩⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp h'
      exact (le_stage hi ((mem_stage hi).mp hx).2 ((mem_stage hi).mp hy).2).mpr h
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((before S hξ).le_subset h)
      exact (le_stage hi ((mem_stage hi).mp hx).2 ((mem_stage hi).mp hy).2).mp h
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hγ⟩, p', -, γ', -, heq, hd, hf⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have h := forced_iff R hξ (res_mem hi hp) hβ hγ (entry hp hξ hd).1
    rw [← ha, ← hl] at h
    exact ⟨hp, hγ, hd, h.mp hf⟩
  · rintro ⟨hp, hγ, hd, hf⟩
    have h := forced_iff R hξ (res_mem hi hp) hβ hγ (entry hp hξ hd).1
    rw [← ha, ← hl] at h
    exact ⟨⟨hp, hγ⟩, p, hp, γ, hγ, rfl, hd, h.mpr hf⟩

end TopologyByExample.Forcing.NoNewReals
