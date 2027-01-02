/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.EmbedSucc
import TopologyByExample.Forcing.Iteration.FiniteSupport.Amalgamation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Completeness of all restrictions of a finite support iteration

At a limit stage a dense set of the restricted iteration has a member whose restriction to an
earlier stage belongs to the generic filter, and by finite supports the member is compatible with
the conditions of this stage. By induction on the stage, all members of a family of restricted
iterations are complete suborders, if the local conditions at each stage follow from the
completeness of the whole family at the stages up to this one.

* `Iter.Sub.generic_limit`: the limit step.
* `Iter.full_of_local`: completeness for a family of restricted iterations.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed.Iter

open Forcing Forcing.TransitiveModel Project

variable {M : CTM.{u}} {S J : Iter M} {α β p q : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- At a limit stage, every condition is a condition of an earlier stage. -/
theorem exists_earlier (J : Iter M) (hα : α ∈ insert J.I.L J.I.L) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α) (hp : p ∈ J.I.conds α) : ∃ β ∈ α, p ∈ J.I.conds β := by
  have hM := J.I.stage_mem hα
  obtain ⟨-, hs, -, hf⟩ := (J.I.mem_conds hM).1 hp
  obtain ⟨β, hβ, hd⟩ := exists_bound_finite_subset_limit (J.I.ordinal hα) h0 hlim (fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.1 hx
    exact (ZFSet.pair_mem_prod.1 (hs hy)).1) hf
  exact ⟨β, hβ, (J.I.mem_conds_iff (trans hM hβ) hM ((J.I.ordinal hα).isTransitive _ hβ)).2
    ⟨hp, hd⟩⟩

/-- **The limit step.** Generic filters of a limit stage restrict to generic filters of the
restricted stage, if this holds for the earlier stages. -/
theorem Sub.generic_limit (h : Sub S J) (hα : α ∈ insert J.I.L J.I.L) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α)
    (hF : ∀ β, ∀ hβ : β ∈ α, Full (S.at' (h.stage (J.I.stage_of_mem hα hβ)))
      (J.at' (J.I.stage_of_mem hα hβ)))
    (hl : ∀ p ∈ S.I.conds α, ∀ q ∈ S.I.conds α,
      ((J.at' hα).Le p q ↔ (S.at' (h.stage hα)).Le p q))
    (hG : IsGeneric (J.at' hα) G) :
    IsGeneric (S.at' (h.stage hα)) (part (S.at' (h.stage hα)) G) := by
  have hM := J.I.stage_mem hα
  have hord := J.I.ordinal hα
  have hsub := h.conds hα
  have hres (β) (hβ : β ∈ α) : IsGeneric (J.at' (J.I.stage_of_mem hα hβ)) (J.I.res G β) :=
    J.I.iter_generic_restrict J.mem J.func hα (J.I.stage_of_mem hα hβ)
      (hord.isTransitive _ hβ) hG
  refine ⟨⟨fun _ hp ↦ hp.2, ⟨hG.one_mem, S.I.empty_mem_conds hM⟩, fun p q hp hq hle ↦
    ⟨hG.upward hp.1 (hsub hq) ((hl p hp.2 q hq).2 hle), hq⟩, fun p q hp hq ↦ ?_⟩, fun D hD hd ↦ ?_⟩
  · obtain ⟨β, hβ, hpβ⟩ := S.exists_earlier (h.stage hα) h0 hlim hp.2
    obtain ⟨γ, hγ, hqγ⟩ := S.exists_earlier (h.stage hα) h0 hlim hq.2
    obtain ⟨δ, hδ, hpδ, hqδ⟩ : ∃ δ ∈ α, p ∈ S.I.conds δ ∧ q ∈ S.I.conds δ := by
      have hβM := trans hM hβ
      have hγM := trans hM hγ
      rcases (hord.mem hβ).subset_total (hord.mem hγ) with hs | hs
      · exact ⟨γ, hγ, S.I.conds_mono hβM hγM hs hpβ, hqγ⟩
      · exact ⟨β, hβ, hpβ, S.I.conds_mono hγM hβM hs hqγ⟩
    have hδ' := J.I.stage_of_mem hα hδ
    have hs := hord.isTransitive _ hδ
    have hK := hres δ hδ
    obtain ⟨r, hr, hrp, hrq⟩ := ((hF δ hδ).generic hK).directed
      (p := p) (q := q) ⟨⟨hp.1, h.conds hδ' hpδ⟩, hpδ⟩ ⟨⟨hq.1, h.conds hδ' hqδ⟩, hqδ⟩
    exact ⟨r, ⟨hr.1.1, S.I.conds_mono (trans hM hδ) hM hs hr.2⟩,
      (S.I.iter_le_iff_of_mem (h.stage hα) (h.stage hδ') hs hr.2 hpδ).2 hrp,
      (S.I.iter_le_iff_of_mem (h.stage hα) (h.stage hδ') hs hr.2 hqδ).2 hrq⟩
  · have hl' := (J.at' hα).le_mem
    have hP := S.I.conds_mem hM
    obtain ⟨g, hg, d, hdD, hdP, hgd⟩ := hG.meets_of_refinements
      (F := fun q ↦ ∃ d ∈ D, d ∈ S.I.conds α ∧ ZFSet.pair q d ∈ (J.at' hα).le) (by zfdef)
      fun p hp ↦ by
        obtain ⟨β, hβ, hpβ⟩ := J.exists_earlier hα h0 hlim (hG.subset hp)
        have hβ' := J.I.stage_of_mem hα hβ
        have hs := hord.isTransitive _ hβ
        have hβM := trans hM hβ
        obtain ⟨d, hdD, hd1, hdK⟩ := S.I.exists_mem_dense_of_restrict S.mem S.func
          (hα := h.stage hα) (hβ := h.stage hβ') hs ((hF β hβ).generic (hres β hβ))
          (q := ∅) (S.I.empty_mem_conds hM) (by
            rw [S.I.restrict_eq_self hβM (S.I.empty_mem_conds hβM) |> fun h ↦
              show restrict ∅ β = ∅ from h]
            exact ((hF β hβ).generic (hres β hβ)).one_mem) hD hd
        have hdS : d ∈ S.I.conds α := hd1.mem_left
        obtain ⟨u, hu, hup, hud⟩ := (hres β hβ).directed (p := p) ⟨hp, hpβ⟩ hdK.1
        obtain ⟨r, hr, h1, h2⟩ := J.I.compat_of_restrict J.mem J.func (hα := hα) hs hβ'
          (hG.subset hp) (hsub hdS) (fun x hx ↦ J.I.mem_dom_or_lt hβ' hpβ (ZFSet.mem_inter.1 hx).1)
          ((hres β hβ).subset hu) (by rwa [J.I.restrict_eq_self hβM hpβ]) hud
        exact ⟨r, hr, h1, d, hdD, hdS, h2⟩
    exact ⟨d, ⟨hG.upward hg (hsub hdP) hgd, hdP⟩, hdD⟩

/-- The restricted stage `α` is a complete suborder of the stage `α`. -/
def FullAt (S J : Iter M) (α : ZFSet.{u}) : Prop :=
  ∀ (hα₀ : α ∈ insert S.I.L S.I.L) (hα : α ∈ insert J.I.L J.I.L), Full (S.at' hα₀) (J.at' hα)

/-- The local conditions at `β` hold in all extensions by the stage `β`. -/
def LocalAt (S J : Iter M) (β : ZFSet.{u}) : Prop :=
  ∀ (hβ₀ : β ∈ insert S.I.L S.I.L) (hβ : β ∈ insert J.I.L J.I.L) (K : Set ZFSet.{u}),
    IsGeneric (J.at' hβ) K → Local S J hβ₀ K

/-- **Completeness of a family of restricted iterations.** The local conditions at a stage may use
the completeness of all members of the family at the stages up to this one. -/
theorem full_of_local {ι : Type*} {S : ι → Iter M} (h : ∀ i, Sub (S i) J)
    (hloc : ∀ β ∈ J.I.L, (∀ i, ∀ γ ∈ insert β β, FullAt (S i) J γ) → ∀ i, LocalAt (S i) J β) :
    ∀ α ∈ insert J.I.L J.I.L, ∀ i, FullAt (S i) J α := by
  intro α
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro hα i _ _
  have hord := J.I.ordinal hα
  have hL (β) (hβ : β ∈ α) : β ∈ J.I.L := J.I.stage_subset hα hβ
  have hlc (β) (hβ : β ∈ α) := hloc β (hL β hβ) (fun i γ hγ ↦
    have hγα := (ZFSet.mem_insert_iff.1 hγ).elim (· ▸ hβ) fun h ↦ hord.isTransitive _ hβ h
    ih γ hγα (J.I.stage_of_mem hα hγα) i) i ((h i).stage (J.I.stage_of_mem hα hβ))
      (J.I.stage_of_mem hα hβ)
  have hF (β) (hβ : β ∈ α) := ih β hβ (J.I.stage_of_mem hα hβ) i
    ((h i).stage (J.I.stage_of_mem hα hβ)) (J.I.stage_of_mem hα hβ)
  have hl : ∀ p ∈ (S i).I.conds α, ∀ q ∈ (S i).I.conds α,
      ((J.at' hα).Le p q ↔ ((S i).at' ((h i).stage hα)).Le p q) := fun p hp q hq ↦
    (h i).le_iff hα hF (fun β hβ K hK ↦ (hlc β hβ K hK).order) hp hq
  refine .of_generic ((h i).conds hα) rfl hl fun G hG ↦ ?_
  by_cases h0 : α = ∅
  · subst h0
    have he (T : Iter M) (hT : ∅ ∈ insert T.I.L T.I.L) (p) (hp : p ∈ T.I.conds ∅) : p = ∅ :=
      ZFSet.ext fun z ↦ iff_of_false (fun hz ↦ by
        obtain ⟨a, ha, -⟩ := ZFSet.mem_prod.1 (((T.I.mem_conds (T.I.stage_mem hT)).1 hp).2.1 hz)
        exact ZFSet.notMem_empty _ ha) (ZFSet.notMem_empty _)
    have hS := (h i).stage hα
    have h1 : ∅ ∈ part ((S i).at' hS) G :=
      ⟨hG.one_mem, (S i).I.empty_mem_conds ((S i).I.stage_mem hS)⟩
    refine ⟨⟨fun _ hp ↦ hp.2, h1, fun p q _ hq _ ↦ he _ hS q hq ▸ h1, fun p q hp hq ↦ ?_⟩,
      fun D hD hd ↦ ?_⟩
    · rw [he _ hS p hp.2, he _ hS q hq.2]
      exact ⟨∅, h1, .refl h1.2, .refl h1.2⟩
    · obtain ⟨d, hd, hd1⟩ := hd ∅ h1.2
      exact ⟨d, he _ hS d hd1.mem_left ▸ h1, hd⟩
  by_cases hlim : ∀ β ∈ α, insert β β ∈ α
  · exact (h i).generic_limit hα h0 hlim hF hl hG
  push Not at hlim
  obtain ⟨β, hβ, hn⟩ := hlim
  obtain rfl := eq_succ_of_notMem hord hβ hn
  exact (h i).generic_succ (hL β hβ) hα (hF β hβ) hl hG
    (hlc β hβ _ (res_generic (hL β hβ) hG))

/-- Completeness of a single restricted iteration. -/
theorem full_of_local_one (h : Sub S J)
    (hloc : ∀ β ∈ J.I.L, (∀ γ ∈ insert β β, FullAt S J γ) → LocalAt S J β) :
    ∀ α ∈ insert J.I.L J.I.L, FullAt S J α := fun α hα ↦
  full_of_local (ι := Unit) (fun _ ↦ h) (fun β hβ h _ ↦ hloc β hβ (h ())) α hα ()

assert_standard_axioms full_of_local
assert_standard_axioms full_of_local_one

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed.Iter
