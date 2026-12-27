/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Proper
public import TopologyByExample.Spaces.Hoehn.Triod

/-!
# Atriodicity of the turning-word limit

The whole space cannot be a triod by indecomposability. On a proper
subcontinuum a sufficiently late projection into a single arm would separate
each of three prescribed points from the other two branches. The middle-value
argument excludes this.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace (coord continuous_coord)

variable {K : Set Space} {C U V W : Set K}

private theorem image_ne_univ {x : K} (hx : x ∈ U) : Subtype.val '' Uᶜ ≠ (univ : Set Space) := by
  intro he
  obtain ⟨y, hy, he'⟩ := show x.val ∈ Subtype.val '' Uᶜ by rw [he]; trivial
  exact hy ((Subtype.ext he' : y = x).symm ▸ hx)

private theorem proper_of_branches [CompactSpace K] (hU : IsOpen U) (hV : IsOpen V)
    (hu : U.Nonempty) (hv : V.Nonempty) (huv : Disjoint U V)
    (h₁ : IsPreconnected Uᶜ) (h₂ : IsPreconnected Vᶜ) : K ≠ univ := by
  intro he
  have h : Subtype.val '' Uᶜ ∪ Subtype.val '' Vᶜ = (univ : Set Space) := by
    rw [← image_union, ← compl_inter, huv.inter_eq, compl_empty, image_univ, Subtype.range_val, he]
  have hi := indecomposable _ _ (hU.isClosed_compl.isCompact.image continuous_subtypeVal)
    (h₁.image _ continuous_subtypeVal.continuousOn)
    (hV.isClosed_compl.isCompact.image continuous_subtypeVal)
    (h₂.image _ continuous_subtypeVal.continuousOn) h
  exact hi.elim (image_ne_univ hu.choose_spec) (image_ne_univ hv.choose_spec)

private theorem separated [CompactSpace K] {x : K} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ N, ∀ n ≥ N, stage n x.val ∉ stage n '' (Subtype.val '' Uᶜ) := by
  apply eventually_separated (hU.isClosed_compl.isCompact.image continuous_subtypeVal)
  rintro ⟨y, hy, he⟩
  exact hy ((Subtype.ext he : y = x).symm ▸ hx)

private theorem misses {x : K} {d : Arm} {n : ℕ} (hi : InjOn (coord d) (stage n '' K))
    (hs : stage n x.val ∉ stage n '' (Subtype.val '' Uᶜ)) :
    coord d (stage n x.val) ∉ (fun y : K ↦ coord d (stage n y.val)) '' Uᶜ := by
  rintro ⟨y, hy, he⟩
  exact hs ⟨_, ⟨_, hy, rfl⟩, hi (mem_image_of_mem _ y.property) (mem_image_of_mem _ x.property) he⟩

/-- No compact connected subset admits a triod decomposition. -/
theorem atriodic (hk : IsCompact K) (hc : IsConnected K) (hC : IsPreconnected C)
    (hU : IsOpen U) (hV : IsOpen V) (hW : IsOpen W)
    (hu : U.Nonempty) (hv : V.Nonempty) (hw : W.Nonempty)
    (huv : Disjoint U V) (huw : Disjoint U W) (hvw : Disjoint V W)
    (h : U ∪ V ∪ W = Cᶜ) : False := by
  let := isCompact_iff_compactSpace.mp hk
  let := isConnected_iff_connectedSpace.mp hc
  have h₁ := preconnected_compl_branch hC hU hV hW huv huw h
  have h₂ := preconnected_compl_branch hC hV hU hW huv.symm hvw (by rwa [union_comm V])
  have h₃ := preconnected_compl_branch hC hW hU hV huw.symm hvw.symm (by
    rw [union_assoc, union_comm W, h])
  have hp := proper_of_branches hU hV hu hv huv h₁ h₂
  obtain ⟨x, hx⟩ := hu
  obtain ⟨y, hy⟩ := hv
  obtain ⟨z, hz⟩ := hw
  obtain ⟨M, hM⟩ := late_arm hk hc.isPreconnected hp
  obtain ⟨N, hN⟩ := separated hU hx
  obtain ⟨P, hP⟩ := separated hV hy
  obtain ⟨Q, hQ⟩ := separated hW hz
  let n := max (max M N) (max P Q)
  obtain ⟨d, hd⟩ := hM n (by unfold n; omega)
  have hf : Continuous (fun y : K ↦ coord d (stage n y.val)) :=
    (continuous_coord _).comp ((stage n).continuous.comp continuous_subtypeVal)
  rcases middle_value hx hy hz huv huw hvw h₁ h₂ h₃ hf with h | h | h
  · exact misses hd (hN n (by unfold n; omega)) h
  · exact misses hd (hP n (by unfold n; omega)) h
  · exact misses hd (hQ n (by unfold n; omega)) h

end TopologyByExample.Hoehn
