/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FilledTowers.TraceEndpoint
public import TopologyByExample.Forcing.TraceAut.NoTree
import TopologyByExample.Forcing.CanjarIteration.Cardinals
import TopologyByExample.Forcing.CanjarQSet.Iteration
import TopologyByExample.Forcing.CanjarQSet.Model
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.FilledTowers.Schedule
import TopologyByExample.Forcing.FilledTowers.TraceStep
import TopologyByExample.Forcing.FilledTowers.Unbounded
import TopologyByExample.Forcing.RandomTreeIteration.QSet
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# A nontrivial automorphism without Souslin trees at small bounding number

Start with a coherent Souslin tree and add Cohen reals. To keep the splitting
number small, interleave the tower orders with admissible orders. To make
it large, also use the ultrafilter orders preserving labelled unboundedness.
In both cases the tree remains Souslin until the final step.
For a small nonmeagre set instead, `TraceAut.exists_noTree` constructs
an automorphism in the extension by interpolation along a filtration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree HechlerSouslin CoherentNormality UniverseProfile
  CanjarQSet MixedTower

/-- **Cells 3 and 7 with no Souslin tree.** With continuum `2^ℵ₁ = ℵ₂`, both choices
of splitting number are compatible with a nontrivial automorphism. -/
theorem exists_nontrivialAutomorphism_traces (splits : Bool) : ∃ N : CTM.{u},
    (withoutTree false splits false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier ∧
      BorelGuessesMissedIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M₀, -, hgch, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨S, hs, ht, hm⟩ := SouslinPair.diamondIn_exists_merging_souslin hD
  have hco := coherent_of_merging hs ht hm
  obtain ⟨M, d, h, htree⟩ := exists_cohenStart M₀ hgch
  have hT := htree S hs ht
  have hS := h.sub hs
  have hch := gchIn_implies_chIn h.gch
  have hd := h.data
  have hkeep := Book.isRule_has (M := M) pureFormula_adm hS
  obtain ⟨D, hdt, ok, hfull⟩ := MixedTower.exists_code hch limitStages_mem limitStages_subset
    (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  cases splits with
  | false =>
    obtain ⟨A, ha, hu, f, hf, hff, haf⟩ := exists_input h
    obtain ⟨Ψ, hΨ, p, hp, he, hex⟩ := ha.exists_formula hch
    obtain ⟨B, ht, hhit, hv, hB⟩ :=
      exists_scheduled h.gch ok hdt hkeep (Book.followable_has hΨ hp hex)
    have hfree (β) (hβ : β ∈ aleph2In M.carrier) (hn : β ∉ D.T) :
        FSBook.Always M B.mem B.func Adm S (apply B.f β) hβ ∨ CompatibleAt B d A hβ :=
      (hB β hβ hn).choose_spec.2.imp_right (he B β hβ).mpr
    have hunb := labelledUnbounded_of_succ (B := B) hd.Z hd.F h.zero_finite
      h.isCountableIn_questions ha.mem ha.inc (fun β hβ hg ih G hG ↦ by
        by_cases hc : CompatibleAt B d A hβ
        · have hk := Book.res_generic (B.index_succ hβ) (B.index_lt hβ)
            (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
          exact unbounded_succ hd.Z hd.F ha.mem hβ hg hG hk
            (((hc _ hk).1 (ih β _ (fun _ h ↦ h) _ hk)).keep)
        exact .of_catches_extend hd.Z hd.F ha.mem _ hG fun k hk ↦
          catches_step ok hfull ht h.toCohenExtension ha.mem (starts_mem hk)
            (fun _ he ↦ subset_of_mem_starts he) (spined_starts ha.down) hβ hg
            (fun hn K hK ↦ Admissible.traces (((hfree β hβ hn).resolve_right hc) K hK))
            (fun γ hγ hs K hK ↦ (ih γ hγ hs K hK).catches_extend hd.Z hd.F h.zero_finite
              ha.mem ha.inc hk) hG) hu
    refine exists_without_tree false false h.gch hS hT hco hdt ok hfull ht hhit.returns
      (fun β hβ hn _ ↦ (hfree β hβ hn).imp_right fun hc K hK Q hP hl ↦
        ((hc K hK).1 (hunb _ (B.index_lt hβ) K hK)).stage.isSigmaCentredIn hP hl)
      fun G hG ↦ ?_
    obtain ⟨hb, hs⟩ := bounding_and_not_splitting h.toCohenExtension hf hff haf hunb
      (fun γ hγ ↦ by
        obtain ⟨α, hα, hγα, hl⟩ := hv _ FSBook.empty_nice γ hγ
        exact ⟨α, hα, hγα, (he B α hα).mpr hl⟩) hG
    exact ⟨iff_of_false Bool.false_ne_true hs, iff_of_false Bool.false_ne_true (not_not_intro hb)⟩
  | true =>
    obtain ⟨B, ht, hB, hhit⟩ := exists_active_book h.gch ok hdt hkeep
    have hfree (β) (hβ : β ∈ aleph2In M.carrier) (hn : β ∉ D.T) (hg : B.Good β) :
        FSBook.Always M B.mem B.func Adm S (apply B.f β) hβ := (hB β hβ hn hg).choose_spec.2
    refine exists_without_tree true false h.gch hS hT hco hdt ok hfull ht hhit
      (fun β hβ hn hg ↦ .inl (hfree β hβ hn hg)) fun G hG ↦ ?_
    obtain ⟨hb, hs⟩ := h.toCohenExtension.small_of_catching hG fun r hr E he he' hsp hc ↦
      Book.catchesLabelled_extend_of_succ (ι := Unit) hd.Z hd.F (prod_mem omega_mem omega_mem)
        h.isCountableIn_questions (fun _ ↦ hr) (fun _ ↦ he) (fun _ ↦ he') (fun _ ↦ hc)
        (fun β hβ hg ih _ hG _ ↦ catches_step ok hfull ht h.toCohenExtension hr he he' hsp hβ hg
          (fun hn K hk ↦ Admissible.traces (hfree β hβ hn hg K hk))
          (fun γ hγ hs K hk ↦ ih γ hs hγ K hk ()) hG)
        _ B.index_top G hG ()
    exact ⟨iff_of_true rfl hs, iff_of_false Bool.false_ne_true (not_not_intro hb)⟩

assert_standard_axioms exists_nontrivialAutomorphism_traces

end TopologyByExample.Forcing
