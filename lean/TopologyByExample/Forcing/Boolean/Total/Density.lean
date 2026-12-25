/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Density
public import TopologyByExample.Forcing.Boolean.Total.Reading
public import TopologyByExample.Forcing.Boolean.Total.Embedding
import TopologyByExample.Forcing.NoNewReals.MixName
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer028

/-!
# Dense presentations from a named enumeration

Following Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos* (26 November 2026),
[Lemma 16.3.7, pp. 460–461](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=470),
choose a total name for each entry of a dense enumeration. The bounded mixing lemma
provides each name. Definability of the forcing relation then gives a single choice
function in the ground. Its range works in every evaluation of the iterand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {I f A κ : ZFSet.{u}}

private theorem definable_entry (P : ForcingPoset M.carrier) (hf : f ∈ M.carrier) :
    Definable2 M.carrier (fun i σ ↦
      ForcesMem P P.one (opairName P.one (check P.one i) σ) f) := by
  have h₁ := (definable2_check P.one_mem).reindex (fun | 0 => 1 | _ => 0)
  have h₂ := ((definable_pair_entry P hf).spec P.one_mem).reindex (fun | 0 => 0 | _ => 2)
  refine (DefinablePred.ex (h₁.and h₂)).of_iff fun ρ hρ ↦ ?_
  change (∃ z ∈ M.carrier, z = check P.one (ρ 0) ∧
    ForcesMem P P.one (opairName P.one z (ρ 1)) f) ↔ _
  exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨_, check_mem P.one_mem (hρ 0), rfl, h⟩⟩

/-- Choose a ground family of total labels for a named dense enumeration.
Only the indexing set has to come from the ground. -/
theorem dense_labels_of_name (hi : I ∈ M.carrier) (hf : f ∈ M.carrier) (hn : IsName P.P f)
    (he : ∀ G, ∀ hg : IsGeneric P G,
      ZFSet.IsFunc I (D.eval hg).P (val G f) ∧ (D.eval hg).IsDense (ran (val G f))) :
    ∃ L ∈ M.carrier, L ⊆ D.totalLabels.X ∧ HasInjectionIn M.carrier L I ∧
      ∀ G, ∀ hg : IsGeneric P G, (D.booleanStage.eval hg).IsDense L := by
  let R (i σ : ZFSet.{u}) := ForcesMem P P.one (opairName P.one (check P.one i) σ) f
  have hr (i) (hi' : i ∈ I) : ∃ σ ∈ D.totalLabels.X, R i σ := by
    have hc := check_mem P.one_mem (trans hi hi')
    have hc' := isName_check P.one_mem_P i
    have hpair : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) :=
      PureDelta0.pair_mem 1 0 2
    obtain ⟨σ, hσ, hm, hs⟩ := NoNewReals.exists_mix_name D hpair [check P.one i, f]
      (by simp only [List.mem_cons, List.not_mem_nil, or_false]
          rintro _ (rfl | rfl) <;> assumption)
      (by simp only [List.mem_cons, List.not_mem_nil, or_false]
          rintro _ (rfl | rfl) <;> assumption) P.one_mem_P fun G hg _ ↦ by
        obtain ⟨y, hy, _⟩ := (he G hg).1.2 i hi'
        refine ⟨y, (ZFSet.pair_mem_prod.mp ((he G hg).1.1 hy)).2, ?_⟩
        change ZFSet.pair (val G (check P.one i)) y ∈ val G f
        rwa [val_check hg.one_mem]
    refine ⟨σ, D.mem_totalLabels.mpr ⟨hσ, hm⟩, (forcesMem_iff_forall_generic M P P.one_mem_P
      (opairName_mem P.one_mem hc (trans D.B_mem hσ)) hf
      (isName_opairName P.one_mem_P hc' (D.B_names _ hσ)) hn).mpr fun G hg hp ↦ ?_⟩
    rw [val_opairName hg.one_mem]
    exact hs G hg hp
  obtain ⟨g, hg, hgf, hsel⟩ := exists_selector_of_definable hi D.totalLabels.mem
    (definable_entry P hf) hr
  have hL : ran g ⊆ D.totalLabels.X := by
    intro σ hσ
    obtain ⟨_, h⟩ := mem_ran.mp hσ
    exact (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
  refine ⟨ran g, ran_mem hg, hL, hasInjectionIn_ran_of_func hi hg hgf, ?_⟩
  intro G hG τ hτ
  obtain ⟨y, hy, hle⟩ := (he G hG).2 _ (D.evalLabel_mem hG ⟨τ, hτ⟩)
  obtain ⟨i, hiy⟩ := mem_ran.mp hy
  have hi' := (ZFSet.pair_mem_prod.mp ((he G hG).1.1 hiy)).1
  have hσ := apply_mem_codomain hgf hi'
  have hb := (D.mem_totalLabels.mp hσ).1
  have hentry := (truth_mem hG
    (opairName_mem P.one_mem (check_mem P.one_mem (trans hi hi')) (trans D.B_mem hb)) hf
    (isName_opairName P.one_mem_P (isName_check P.one_mem_P i) (D.B_names _ hb)) hn).mpr
      ⟨P.one, hG.one_mem, hsel i hi'⟩
  rw [val_opairName hG.one_mem, val_check hG.one_mem] at hentry
  refine ⟨apply g i, mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc hgf)
    ((dom_eq_of_isFunc hgf).symm ▸ hi')⟩, (D.eval_total_le_iff hG hσ hτ).mpr ?_⟩
  rw [(isFunction_of_isFunc (he G hG).1).2 _ _ _ hentry hiy]
  exact hle

/-- The dense presentation has the product bound even in the original two-step
order, whose coordinates may be locally valid names. -/
theorem twoStep_dense_bound_of_name (hi : I ∈ M.carrier) (hf : f ∈ M.carrier)
    (hn : IsName P.P f)
    (he : ∀ G, ∀ hg : IsGeneric P G,
      ZFSet.IsFunc I (D.eval hg).P (val G f) ∧ (D.eval hg).IsDense (ran (val G f)))
    (ha : A ∈ M.carrier) (hs : A ⊆ P.P) (hd : P.IsDense A)
    (hk : κ ∈ M.carrier) (hb : HasInjectionIn M.carrier A κ) :
    ∃ E ∈ M.carrier, E ⊆ (twoStepPoset M P D).P ∧ (twoStepPoset M P D).IsDense E ∧
      HasInjectionIn M.carrier E (ZFSet.prod κ I) := by
  obtain ⟨L, hl, hlx, hli, hld⟩ := D.dense_labels_of_name hi hf hn he
  obtain ⟨E, hE, hsub, hden, hinj⟩ :=
    D.booleanStage.dense_bound ha hl hk hi hd hs hlx hld hb hli
  refine ⟨E, hE, fun _ h ↦ D.total_mem (hsub h), ?_, hinj⟩
  intro t ht
  obtain ⟨s, hst, hle, _⟩ := D.total_dense ht
  obtain ⟨r, hr, hrs⟩ := hden s hst
  exact ⟨r, hr, ((D.total_le_iff (hsub hr) hst).mp hrs).trans hle⟩

end TopologyByExample.Forcing.ForcedPosetData
