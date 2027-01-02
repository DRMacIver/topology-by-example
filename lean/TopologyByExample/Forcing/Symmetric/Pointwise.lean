/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Sequences
public import TopologyByExample.Forcing.Symmetric.Mixing

/-!
# Short sequences of pointwise supported objects

The collection of all supports need not be closed under countable unions.
When a common support already exists, no closure condition on supports is
needed to descend sequences from the full generic extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.System

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {S : System P}
  {G : Set ZFSet.{u}}
  {κ I a X f : ZFSet.{u}}

theorem Pointwise.mem (h : S.Pointwise G a X) (hG : IsGeneric P G)
    (ho : ShortSequences M (genericExtension M P.P G) κ) (hi : I ∈ κ)
    (hf : f ∈ genericExtension M P.P G) (hfn : ZFSet.IsFunc I X f) :
    f ∈ S.extension G := by
  obtain ⟨ha, τ, ht, hs, hsup⟩ := h
  have him := trans ho.bound hi
  obtain ⟨g, hg, hgn, he⟩ := lift_graph hG ht him hf (isFunc_mono hfn hs)
  have hgm := ho.mem hi (dom_mem ht.mem) hg hgn
  have h' (i) (hi : i ∈ I) : apply g i ∈ dom τ :=
    apply_mem_codomain hgn hi
  exact mem_extension.mpr ⟨_, hs_graphName him hgm (fun _ hi ↦ ht.child (h' _ hi))
    ha (fun _ hi ↦ hsup _ (h' _ hi)), val_graphName_eq hG.one_mem hfn he⟩

theorem Pointwise.surjection (h : S.Pointwise G a X) (hG : IsGeneric P G)
    (ho : ShortSequences M (genericExtension M P.P G) κ) (hi : I ∈ κ)
    (hf : HasSurjectionIn (genericExtension M P.P G) I X) :
    HasSurjectionIn (S.extension G) I X := by
  obtain ⟨f, hf, hfn⟩ := hf
  exact ⟨f, h.mem hG ho hi hf hfn.1, hfn⟩

theorem Pointwise.countable (h : S.Pointwise G a X) (hG : IsGeneric P G)
    (ho : ShortSequences M (genericExtension M P.P G) κ) (hw : ZFSet.omega ∈ κ)
    (hx : X ∈ S.extension G) (hc : IsCountableIn (genericExtension M P.P G) X) :
    IsCountableIn (S.extension G) X := by
  let inst := transitiveModel_genericExtension hG
  let inst' := S.model hG
  rw [isCountableIn_iff_empty_or_surj hx]
  exact ((isCountableIn_iff_empty_or_surj (S.subset_generic G hx)).mp hc).imp_right
    (h.surjection hG ho hw)

end TopologyByExample.Forcing.Symmetric.System
