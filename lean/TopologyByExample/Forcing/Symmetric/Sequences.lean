/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Countable
public import TopologyByExample.Forcing.Symmetric.Graph
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Definability.DependentChoice
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Sequences in symmetric extensions

A sequence of members of a symmetric set can be lifted in the full extension
to a sequence of subnames of a single ground name. If that sequence is old,
its graph of values has a common support. This transfers DC from the full
extension without using a choice principle in the symmetric model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- DC descends along any inclusion closed under sequences of length ω. -/
theorem ShortSequences.dependentChoice {N W : Set ZFSet.{u}} {κ : ZFSet.{u}}
    (h : ShortSequences N W κ) (hw : ZFSet.omega ∈ κ) (hW : DependentChoiceIn W) :
    DependentChoiceIn N := by
  intro X hx R hr ht a ha
  obtain ⟨f, hf, hfn, h₀, hs⟩ := hW X (h.subset hx) R (h.subset hr) ht a ha
  exact ⟨f, h.mem hw hx hf hfn, hfn, h₀, hs⟩

namespace Symmetric.System

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {S : System P}
  {G : Set ZFSet.{u}} {I f X τ : ZFSet.{u}}

/-- Choose representatives of a sequence by subnames inside the full extension. -/
theorem lift_graph (hG : IsGeneric P G) (ht : S.HS τ) (hi : I ∈ M)
    (hf : f ∈ genericExtension M P.P G) (hfn : ZFSet.IsFunc I (val G τ) f) :
    ∃ g ∈ genericExtension M P.P G, ZFSet.IsFunc I (dom τ) g ∧
      ∀ i ∈ I, val G (apply g i) = apply f i := by
  let inst := transitiveModel_genericExtension hG
  have hsub := subset_genericExtension P hG.one_mem
  have hd := dom_mem ht.mem
  obtain ⟨e, he, hv⟩ := valuation_graph (Q := P) hG.one_mem hd fun _ h ↦ (ht.child h).name
  obtain ⟨g, hg, hgn, h⟩ := exists_selector_of_definable (hsub hi) (hsub hd)
    (P := fun i t ↦ ZFSet.pair t (apply f i) ∈ e) (by zfdef) (fun i h ↦ by
      obtain ⟨t, p, he, _, ht'⟩ := mem_val.mp
        (ran_subset_of_isFunc hfn (apply_mem_ran_of_isFunc hfn h))
      have hd' := mem_dom.mpr ⟨p, he⟩
      exact ⟨t, hd', (hv t hd' _).mpr ht'⟩)
  exact ⟨g, hg, hgn, fun i hi ↦
    (hv _ (ran_subset_of_isFunc hgn (apply_mem_ran_of_isFunc hgn hi)) _).mp (h i hi)⟩

/-- Closure under sequences below any cutoff with enough supports and
no new sequences of ground objects. -/
theorem sequences_below {κ : ZFSet.{u}} (hG : IsGeneric P G)
    (hc : ∀ I ∈ κ, S.basis.ClosedAt I)
    (ho : ShortSequences M (genericExtension M P.P G) κ) :
    ShortSequences (S.extension G) (genericExtension M P.P G) κ := by
  refine ⟨S.subset hG ho.bound, S.subset_generic G, ?_⟩
  intro I X f hi hx hf hfn
  obtain ⟨τ, ht, rfl⟩ := mem_extension.mp hx
  have him := trans ho.bound hi
  obtain ⟨g, hg, hgn, h⟩ := lift_graph hG ht him hf hfn
  have hgm := ho.mem hi (dom_mem ht.mem) hg hgn
  obtain ⟨a, ha, hs⟩ := common_support (hc I hi) him (ran_mem hgm)
    (hasInjectionIn_ran_of_func him hgm hgn) fun _ h ↦
    (ht.child (ran_subset_of_isFunc hgn h)).supported
  exact mem_extension.mpr ⟨_, hs_graphName him hgm
    (fun _ h ↦ ht.child (ran_subset_of_isFunc hgn (apply_mem_ran_of_isFunc hgn h)))
    ha (fun _ h ↦ hs _ (apply_mem_ran_of_isFunc hgn h)), val_graphName_eq hG.one_mem hfn h⟩

/-- Closure under countable sequences. -/
theorem sequences (hG : IsGeneric P G) (hc : S.basis.SigmaClosed)
    (ho : ShortSequences M (genericExtension M P.P G) (aleph1In M)) :
    ShortSequences (S.extension G) (genericExtension M P.P G) (aleph1In M) :=
  sequences_below hG (fun _ h ↦ hc.mono (trans ho.bound h) omega_mem
    (isCountableIn_of_mem_aleph1In h)) ho

/-- Countably closed forcing and countable supports suffice for DC. -/
theorem dependentChoice {N : CTM.{u}} {Q : ForcingPoset N.carrier} {T : System Q}
    (hG : IsGeneric Q G) (hc : T.basis.SigmaClosed) (hq : IsCountablyClosedIn N.carrier Q) :
    DependentChoiceIn (T.extension G) := by
  let inst := transitiveModel_genericExtension hG
  exact (sequences hG hc (hq.sequences hG)).dependentChoice omega_mem_aleph1In
    TransitiveModel.dependentChoice

end Symmetric.System

end TopologyByExample.Forcing
