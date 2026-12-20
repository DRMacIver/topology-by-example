/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.TailSuccess
public import TopologyByExample.Forcing.Laver.TailColours
import TopologyByExample.Forcing.TreeIteration.Prefix

/-!
# Preserving a finite set of coordinates while localizing at an earlier stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TailLocalization

attribute [local instance] laverTreeIteration

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable (N : CTM.{u}) {δ : ZFSet.{u}}
  (hδ : δ ∈ insert (aleph2In N.carrier) (aleph2In N.carrier))
  {σ τ p : ZFSet.{u}}

private theorem step (σ : ZFSet.{u}) (ht : τ ∈ N.carrier) (n : ℕ)
    (hp : p ∈ (laverIterPoset N).P) (L : Finset ZFSet.{u})
    (hL : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ δ)
    (r : ZFSet.{u}) (hr : (csIterPoset N (laverIterSpec N) hδ).Le r (restrict p δ)) :
    ∃ u, (laverIterPoset N).Le u p ∧
      (csIterPoset N (laverIterSpec N) hδ).Le (restrict u δ) r ∧
      Success N hδ σ τ (zfNat n) (zfNat (laverWidth n ^ L.card)) u ∧
      ∀ ξ (hξ : ξ ∈ aleph2In N.carrier), ξ ∈ L → TreeIterKeep N hξ (zfNat n) u p := by
  let S := laverIterSpec N
  let Q := csIterPoset N S hδ
  have hβ : aleph2In N.carrier ∈ insert (aleph2In N.carrier) (aleph2In N.carrier) :=
    ZFSet.mem_insert _ _
  have he : ∃ s, Q.Le s r ∧ ∃ m ∈ ZFSet.omega,
      Silent N hδ σ (zfNat n) r ∨ Value Q σ (zfNat n) m s := by
    by_cases h : Silent N hδ σ (zfNat n) r
    · exact ⟨r, .refl hr.mem_left, _, zfNat_mem_omega 0, Or.inl h⟩
    unfold Silent at h
    dsimp only at h
    obtain ⟨s, -, hs, m, hm, hd⟩ := not_not.mp h
    exact ⟨s, hs, m, hm, Or.inr hd⟩
  obtain ⟨s, hs, m, hm, hdec⟩ := he
  obtain ⟨hv, hres, hvp, _⟩ := csIterConcat_props S hδ hβ (csIter_subset_kappa S hδ)
    hs.mem_left hp (hs.trans hr)
  have hdom := ((csIterPoset_le_iff S hβ).mp hvp).2.2.1
  obtain ⟨u, hu, hk, A, ha, hsub, hi, hl⟩ :=
    narrow N hv ht n hm L fun ξ hξ ↦ hdom (hL ξ hξ).1
  have hur := csIter_le_restrict S hδ hβ hu
  rw [hres] at hur
  refine ⟨u, hu.trans hvp, hur.trans hs, ?_, (TreeIterPrefix.protect_concat
    ((mem_csIterP S hβ).mp hp).2.1 ((mem_csIterP S hβ).mp hv).2.1 hL).mp hk⟩
  rcases hdec with hd | hd
  · left
    rintro ⟨v, hv', hvu, hx⟩
    exact hd ⟨v, hv', hvu.trans (hur.trans hs), hx⟩
  exact Or.inr ⟨A, ha, m, hm, hd.mono hur, hsub, hi, hl⟩

/-- At one coordinate the finite list can depend on the initial generic, with a
width fixed before that generic is chosen. -/
theorem dense (hs : σ ∈ N.carrier) (ht : τ ∈ N.carrier) (n : ℕ)
    (hp : p ∈ (laverIterPoset N).P) (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p) :
    ∃ q, (laverIterPoset N).Le q p ∧
      (∀ ξ (hξ : ξ ∈ aleph2In N.carrier), ξ ∈ F → TreeIterKeep N hξ (zfNat n) q p) ∧
      ∃ b ∈ ZFSet.omega, TreePrefixDense N hδ (Success N hδ σ τ) (zfNat n) b q := by
  classical
  let E := F.filter fun ξ ↦ ξ ∈ δ
  let L := F.filter fun ξ ↦ ξ ∉ δ
  have hE : ∀ ξ ∈ E, ξ ∈ dom p ∧ ξ ∈ δ :=
    fun ξ h ↦ (Finset.mem_filter.mp h).imp_left (hF ξ)
  have hL : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ δ :=
    fun ξ h ↦ (Finset.mem_filter.mp h).imp_left (hF ξ)
  let b := zfNat.{u} (laverWidth n ^ L.card)
  let D := ZFSet.sep (Success N hδ σ τ (zfNat n) b) (laverIterPoset N).P
  have hw : ZFSet.omega.{u} ∈ N.carrier := TransitiveModel.omega_mem
  have hD : D ∈ N.carrier := TransitiveModel.sep_mem_of_definable
    (P := Success N hδ σ τ (zfNat n) b) (((success_def N hδ hs ht).spec
      (N.model.trans hw (zfNat_mem_omega n))).spec (N.model.trans hw (zfNat_mem_omega _)))
    (laverIterPoset N).P_mem
  obtain ⟨q, hq, hk, hd⟩ := treeIter_prefix N hδ (ZFSet.mem_insert _ _)
    (csIter_subset_kappa (laverIterSpec N) hδ) n E L hE hL hp hD (by
      intro r hr
      obtain ⟨u, hu, hur, hsu, hk⟩ := step N hδ σ ht n hp L hL r hr
      exact ⟨u, hu, hur, ZFSet.mem_sep.mpr ⟨hu.mem_left, hsu⟩, hk⟩) (by
      intro u _ hu v hv
      exact ZFSet.mem_sep.mpr ⟨hv.mem_left, Success.mono (ZFSet.mem_sep.mp hu).2 hv⟩)
  refine ⟨q, hq, fun ξ hξ hx ↦ hk ξ hξ ?_, b, zfNat_mem_omega _, fun r _ hr ↦ ?_⟩
  · exact Finset.mem_union.mpr ((Classical.em (ξ ∈ δ)).imp
      (fun h ↦ Finset.mem_filter.mpr ⟨hx, h⟩) fun h ↦ Finset.mem_filter.mpr ⟨hx, h⟩)
  obtain ⟨s, hs, hd⟩ := hd r hr
  exact ⟨s, hs.mem_left, hs, (ZFSet.mem_sep.mp hd).2⟩

end TopologyByExample.Forcing.TailLocalization
