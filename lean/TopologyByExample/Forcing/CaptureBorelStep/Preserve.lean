/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Link
public import TopologyByExample.Forcing.CaptureBorelStep.Destroy
public import TopologyByExample.Forcing.CaptureTheta.Tower

/-!
# Preservation and tree destruction across a Case 2 `C_l ↾ B` step

We connect `CaptureBorelStep.Link` to the Case 2 tree-killing theorem
(`CaptureBorelStep.case2_kills_tree`) and to the `ThetaTower` preservation
of `TraceCCC`, `Sections`, and `ω₁`:

1. `borel_step_kills_tree`: whenever a Case 2 row forces `¬ HasCCC` on the
   order of a numbered tree `H`, every successor generic adds an induced
   `C_l ↾ B`-generic that destroys the Souslin property of `S` in `M[H]`.
2. `borel_step_traceCCC`: if the successor extension admits a `ThetaTower`
   over `M` with `order 0 = I.poset`, then `TraceCCC` holds in `M[H]`.
3. `borel_step_aleph1_eq`: `ω₁` is preserved across a Case 2 step.
4. `borel_step_sections`: packages `hits_of_ground_witness` to pass
   `CaptureTraces.Sections` through a Case 2 step given ground hitting sets.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureIteration CaptureIteration.Plan CaptureBranch CaptureWideModels

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H : Set ZFSet.{u}}
  {j f l X B T S L π : ZFSet.{u}}

/-- Direct wrapper around `not_ccc_kills_tree` for a Case 2 `C_l ↾ B` step:
if the prefix model `M[G_j]` satisfies `hXslot` and the successor extension
`M[H]` witnesses `¬ HasCCC` on every `Levels` structure for the decoded tree
table while preserving `ω₁`, then no binary Souslin tree `S` in `M[H]` is
numbered by the decoded table. -/
theorem borel_step_not_souslin {I : C.Iter f (insert j j)} {Xslot : ZFSet.{u}}
    (link : Link I X l B T) (hh : IsGeneric I.poset H)
    (hω₁ : aleph1In (M.extend _ hh).carrier =
      aleph1In (M.extend _ (I.prev_generic hh)).carrier)
    (hXslot : Xslot ∈ (M.extend _ (I.prev_generic hh)).carrier)
    (hS : IsBinarySouslinTreeIn (M.extend _ hh).carrier S)
    (hnot : ∀ J : CaptureGuides.Levels (M.extend _ hh).carrier
        (aleph1In (M.extend _ hh).carrier)
        (decode (M.extend _ (I.prev_generic hh)).carrier
          (aleph1In (M.extend _ hh).carrier) Xslot),
      ¬ HasCCC (M.extend _ hh).carrier (order J))
    (hnum : Numbered (M.extend _ hh).carrier S L
      (decode (M.extend _ (I.prev_generic hh)).carrier
        (aleph1In (M.extend _ hh).carrier) Xslot)) : False := by
  have hsub : (M.extend _ (I.prev_generic hh)).carrier ⊆ (M.extend _ hh).carrier :=
    (link.extension hh).symm ▸ subset_genericExtension _ (link.generic hh).one_mem
  exact not_ccc_kills_tree hsub (fun _ h ↦ h) rfl hω₁ hXslot hS hnum hnot

/-- A Case 2 step preserves `ω₁` over `M`. -/
theorem borel_step_aleph1_eq {I : C.Iter f (insert j j)}
    (link : Link I X l B T) (hh : IsGeneric I.poset H) :
    aleph1In (M.extend _ hh).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M I.poset link.ccc hh

/-- A Case 2 step preserves `TraceCCC` whenever the successor sits at the base
of a `ThetaTower M X`. -/
theorem borel_step_traceCCC {I : C.Iter f (insert j j)}
    (tower : ThetaTower M X) (h0 : tower.order 0 = I.poset)
    (hh : IsGeneric I.poset H) :
    TraceCCC (M.extend _ hh).carrier X := by
  have haux : ∀ (P : ForcingPoset M.carrier) (hG : IsGeneric P H),
      P = tower.order 0 → TraceCCC (M.extend P hG).carrier X := by
    intro P hG hP
    subst hP
    exact tower.traceCCC hG
  exact haux I.poset hh h0.symm

/-- A Case 2 step preserves `CaptureTraces.Sections` once every positive-arity
Borel set in the extension admits a countable hitting set in the prefix model
(`extensions.md` lines 302–310). -/
theorem borel_step_sections {I : C.Iter f (insert j j)}
    (link : Link I X l B T) (hh : IsGeneric I.poset H)
    (hcover : ∀ n ∈ ZFSet.omega, ∀ A ∈ borel (M.extend _ hh).carrier X (more n),
      ∃ Y ∈ (M.extend _ (I.prev_generic hh)).carrier,
        Y ⊆ X ∧ IsCountableIn (M.extend _ (I.prev_generic hh)).carrier Y ∧
        Hits n A Y) :
    CaptureTraces.Sections (M.extend _ hh).carrier X := by
  intro n hn A hA
  obtain ⟨Y, hYm, hYX, hYc, hhit⟩ := hcover n hn A hA
  have hext := link.extension hh
  have hsub : (M.extend _ (I.prev_generic hh)).carrier ⊆ (M.extend _ hh).carrier :=
    hext.symm ▸ subset_genericExtension _ (link.generic hh).one_mem
  obtain ⟨e, he, hi⟩ := hYc
  exact ⟨Y, hsub hYm, hYX, ⟨e, hsub he, hi⟩, hhit⟩

end TopologyByExample.Forcing.CaptureBorelStep
