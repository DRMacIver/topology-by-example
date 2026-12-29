/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Stages
public import TopologyByExample.Forcing.OpenColouring.CliqueMap
public import TopologyByExample.Forcing.UniformisingRows.ProductMartin
import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
import TopologyByExample.Forcing.Preservation.PropertyK

/-!
# The order of finite cliques for a sequence of pairs

Suppose that each pair avoids separators from its earlier stage. The eventual avoidance
lemma first gives a ccc order on finite cliques. Restrict to an initial condition which
ensures an unbounded clique. Applying eventual avoidance once more, in every generic
extension by the prescribed poset, shows that the restricted order has ccc product with
this poset. Pulling the order back to the first uncountable ordinal gives the desired
relation and clique map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel

variable {K : CTM.{u}} {T : ForcingPoset K.carrier} {X y : ZFSet.{u}}

/-- The eventual avoidance property already holds before forcing. -/
theorem Stages.avoids_before (S : Stages K T X y) (hT : HasCCC K.carrier T)
    (hX : X ∈ K.carrier) (hXs : X ⊆ omegaFunsIn K.carrier)
    (hyi : IsInjection (aleph1In K.carrier) X y) :
    OCAEventuallyAvoids K.carrier X (basis false) y := by
  obtain ⟨H, hH, -⟩ := exists_generic K T T.one_mem_P
  have hs : K.carrier ⊆ (K.extend T hH).carrier := subset_genericExtension _ hH.one_mem
  have hF := finSeqs_mem_of_mem hX
  intro W hW
  obtain ⟨hW, hWs, f, hf, hfi⟩ := (mem_cntSubsetsIn hF).mp hW
  have h := S.eventuallyAvoids hT hX hXs hyi hH W ((mem_cntSubsetsIn (hs hF)).mpr
    ⟨hs hW, hWs, f, hs hf, hfi⟩)
  rwa [ccc_aleph1In_eq K T hT hH] at h

/-- A ccc relation coding a clique of crossings, preserving the prescribed ccc poset. -/
theorem Stages.exists_cliqueMap (S : Stages K T X y) (hT : HasCCC K.carrier T)
    (hX : X ∈ K.carrier) (hXs : X ⊆ omegaFunsIn K.carrier) (hy : y ∈ K.carrier)
    (hyi : IsInjection (aleph1In K.carrier) X y) {idx A : ZFSet.{u}} (hi : idx ∈ K.carrier)
    (hii : IsInjection X (aleph1In K.carrier) idx)
    (hA : ∀ x ∈ X, ∀ x' ∈ X, x ≠ x' → Cross x x' → ZFSet.pair (apply idx x) (apply idx x') ∈ A) :
    ∃ l ∈ K.carrier, l ⊆ ZFSet.prod (aleph1In K.carrier) (aleph1In K.carrier) ∧
      BoundedPreorder K.carrier (aleph1In K.carrier) l ∧
      ProductThin K.carrier (aleph1In K.carrier) l T.P T.le ∧
      ∃ e ∈ K.carrier, IsCliqueMap (aleph1In K.carrier) A l e := by
  have hav := S.avoids_before hT hX hXs hyi
  obtain ⟨Q₀, hQ₀, hQc⟩ := hav.exists_isCliquePoset hX (basis_mem false) hy hXs
    (basis_symm false) hyi
  obtain ⟨r, Q, hQ, -, hQu⟩ := hQ₀.exists_unbounded hQc hy hyi hi hii
  have hQT : HasCCC K.carrier (prodPoset Q T) := by
    refine prod_hasCCC_of_thinIn hT fun H hH ↦ ?_
    have hs : K.carrier ⊆ (K.extend T hH).carrier := subset_genericExtension _ hH.one_mem
    have h1 := ccc_aleph1In_eq K T hT hH
    have hXN : X ⊆ omegaFunsIn (K.extend T hH).carrier := fun x hx ↦ by
      obtain ⟨hm, hf⟩ := mem_omegaFunsIn.mp (hXs hx)
      exact mem_omegaFunsIn.mpr ⟨hs hm, hf⟩
    obtain ⟨Q', hQ', hQc'⟩ := (S.eventuallyAvoids hT hX hXs hyi hH).exists_isCliquePoset
      (hs hX) (basis_mem false) (hs hy) hXN (basis_symm false) (h1.symm ▸ hyi)
    exact hQ.thinIn (h1 ▸ hQ') (ZFSet.empty_subset _) hQc'
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := transfer_sc_surj Q hQ.hasInjectionIn
  obtain ⟨l, hl, hls, hlπ⟩ := transfer_sc_pullback_le Q hπ hπf
  refine ⟨l, hl, hls, boundedPreorder_of_map (hasCCC_of_prod hQT) hπ hπf hπ0 hπs hlπ,
    (productThin_of_map (V := K.carrier) (fun _ h ↦ h) rfl T Q hQT hπ hπf hπ0 hπs
      hl hls hlπ).1, hQ.exists_cliqueMap hy hyi hi hii hQu ?_ hπ hπf hπs hlπ⟩
  exact fun x hx x' hx' hne h ↦ hA _ hx _ hx' hne ((openPair_iff
    (mem_omegaFunsIn.mp (hXs hx)).2 (mem_omegaFunsIn.mp (hXs hx')).2).mp h).1

end TopologyByExample.Forcing.LabelledPairs
