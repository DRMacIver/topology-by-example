/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Splitting.Listing
public import TopologyByExample.Forcing.SymmetricSystems.InfPoset
import TopologyByExample.Forcing.JointFar.TameStage
import TopologyByExample.Forcing.Combinatorics.InfiniteSets

/-!
# An ultrafilter separated from a given list

For a splitting far relation, an infinite subset of the integers can
always be thinned to a set far from a member of a prescribed ultrafilter.
Apply this at each countable ordinal to a pseudointersection of the
earlier sets. At each step one can further impose a specified thinning
requirement. The filter generated modulo finite sets by the resulting
tower extends to the desired ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Splitting

open TransitiveModel FarRelationRows SymmetricSystems

variable {V : Set ZFSet.{u}} [TransitiveModel V] {r R : ZFSet.{u}}

variable {D : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem tower (L : ListOf V r) (S : FarRel V R)
    (hs : IsSplittingFarOn ZFSet.omega (realsIn V) R) (hD : Definable2 V D)
    (hdense : ∀ α ∈ aleph1In V, ∀ q ∈ infs V, ∃ a ∈ infs V, a ⊆ q ∧ D α a) :
    ∃ f ∈ V, (∀ α ∈ aleph1In V, apply f α ∈ infs V) ∧
      (∀ α ∈ aleph1In V, ∀ β ∈ α, AlmostSubset (apply f α) (apply f β)) ∧
      ∀ α ∈ aleph1In V, D α (apply f α) ∧ ∃ W ∈ apply r α, Far R W (apply f α) := by
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  let Step (α f a : ZFSet.{u}) := (∀ β ∈ α, AlmostSubset a (apply f β)) ∧
    D α a ∧ ∃ W ∈ apply r α, Far R W a
  have hd : Definable3 V Step := by
    have hr := L.mem
    have hR := S.rel_mem
    unfold Step Far
    zfdef [definable2_almostSubset, hD]
  obtain ⟨f, hf, hp⟩ := exists_ord_seq_of_step h1 ho infs_mem omega_mem_infs hd
    fun α hα g hg hgf hprev ↦ by
      have hi (β) (hβ : β ∈ α) := (mem_infs.mp (apply_mem_codomain hgf hβ)).2
      have ha (β) (hβ : β ∈ α) (γ) (hγ : γ ∈ β) : AlmostSubset (apply g β) (apply g γ) := by
        have ht := (hprev β hβ).1 γ hγ
        rw [apply_restrict (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ (ho.mem hα).isTransitive _ hβ hγ) hγ] at ht
        exact ht
      obtain ⟨q, hq, hiq, ht⟩ := exists_pseudointersection_of_decreasing (trans h1 hα)
        (ho.mem hα) (isCountableIn_of_mem_aleph1In hα) hg hi ha
      obtain ⟨W, hW, a, ha, haq, hf⟩ := Joint.exists_apart_mem S hs (L.ultra α hα)
        (mem_infs.mpr ⟨hq, hiq⟩)
      obtain ⟨b, hb, hba, hD⟩ := hdense α hα a ha
      exact ⟨b, hb, fun β hβ ↦
        (AlmostSubset.of_subset (hba.trans haq)).trans (ht β hβ) (infs_omega hb), hD, W, hW,
        S.mono_right ((L.ultra α hα).sub hW) (infs_sub hb) (infs_sub ha) hba hf⟩
  obtain ⟨hf, hff⟩ := (mem_funsIn h1 infs_mem).mp hf
  refine ⟨f, hf, fun _ h ↦ apply_mem_codomain hff h, fun α hα β hβ ↦ ?_,
    fun α hα ↦ (hp α hα).2⟩
  have ht := (hp α hα).1 β hβ
  rw [apply_restrict (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ ho.isTransitive _ hα hβ) hβ] at ht
  exact ht

/-- A free ultrafilter outside the list, meeting all prescribed thinning requirements. -/
theorem ListOf.outside_of_dense (L : ListOf V r) (hCH : CHIn V) (S : FarRel V R)
    (hs : IsSplittingFarOn ZFSet.omega (realsIn V) R) (hD : Definable2 V D)
    (hdense : ∀ α ∈ aleph1In V, ∀ q ∈ infs V, ∃ a ∈ infs V, a ⊆ q ∧ D α a) :
    ∃ z ∈ V, Joint.IsUltra V z ∧ (∀ A ∈ z, IsInfiniteSubOmega A) ∧
      (∀ α ∈ aleph1In V, ∃ W ∈ apply r α, ∃ a ∈ z, Far R W a) ∧
      ∀ α ∈ aleph1In V, ∃ a ∈ z, D α a := by
  obtain ⟨f, hf, hi, ha, hw⟩ := tower L S hs hD hdense
  have h1 := aleph1In_mem (M := V)
  let F := ZFSet.sep (fun A ↦ ∃ α ∈ aleph1In V, AlmostSubset (apply f α) A) (realsIn V)
  have hF : F ∈ V := sep_mem_of_definable (by zfdef [definable2_almostSubset]) realsIn_mem
  have hm (α) (hα : α ∈ aleph1In V) : apply f α ∈ F :=
    ZFSet.mem_sep.mpr ⟨infs_sub (hi α hα), α, hα, AlmostSubset.of_subset (fun _ h ↦ h)⟩
  have hF0 : ∅ ∉ F := by
    intro h
    obtain ⟨-, α, hα, n, hn, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨m, hm, hnm⟩ := (mem_infs.mp (hi α hα)).2.2 n hn
    exact ZFSet.notMem_empty _ (h m hm hnm)
  have hFi : ∀ A ∈ F, ∀ B ∈ F, A ∩ B ∈ F := by
    intro A hA B hB
    obtain ⟨hA, α, hα, ht⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨hB, β, hβ, ht'⟩ := ZFSet.mem_sep.mp hB
    obtain ⟨γ, hγ, hαγ, hβγ⟩ := exists_mem_aleph1In_above hα hβ
    have hg := infs_omega (hi γ hγ)
    exact ZFSet.mem_sep.mpr ⟨inter_reals hA hB, γ, hγ,
      ((ha γ hγ α hαγ).trans ht hg).inter ((ha γ hγ β hβγ).trans ht' hg) hg⟩
  obtain ⟨z, hz, hU, hFz⟩ := Joint.exists_isUltra hCH hF ZFSet.sep_subset hFi hF0
    ⟨_, hm _ omega_mem_aleph1In⟩
  refine ⟨z, hz, hU, fun A hA ↦ ?_, fun α hα ↦ ?_,
    fun α hα ↦ ⟨_, hFz (hm α hα), (hw α hα).1⟩⟩
  · refine ⟨sub_omega (hU.sub hA), fun n hn ↦ ?_⟩
    by_contra he
    have hc : co A ∈ z := hFz (ZFSet.mem_sep.mpr
      ⟨co_mem (hU.sub hA), _, omega_mem_aleph1In, n, hn, fun m hm hnm ↦ mem_co.mpr
        ⟨infs_omega (hi _ omega_mem_aleph1In) hm, fun hm' ↦ he ⟨m, hm', hnm⟩⟩⟩)
    refine hU.empty ?_
    have h : A ∩ co A = ∅ := ZFSet.ext fun _ ↦
      ⟨fun h ↦ ((mem_co.mp (ZFSet.mem_inter.mp h).2).2 (ZFSet.mem_inter.mp h).1).elim,
        fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    exact h ▸ hU.inter A hA _ hc
  · obtain ⟨W, hW, h⟩ := (hw α hα).2
    exact ⟨W, hW, _, hFz (hm α hα), h⟩

/-- A point separated by the relation from every point of the given list. -/
theorem ListOf.outside (L : ListOf V r) (hCH : CHIn V) (S : FarRel V R)
    (hs : IsSplittingFarOn ZFSet.omega (realsIn V) R) :
    ∃ z ∈ V, Joint.IsUltra V z ∧
      ∀ α ∈ aleph1In V, ∃ W ∈ apply r α, ∃ a ∈ z, Far R W a := by
  obtain ⟨z, hz, hu, -, ha, -⟩ := L.outside_of_dense hCH S hs (D := fun _ _ ↦ True)
    (by zfdef) fun _ _ q hq ↦ ⟨q, hq, fun _ h ↦ h, trivial⟩
  exact ⟨z, hz, hu, ha⟩

end TopologyByExample.Forcing.CompactPoints.Cells.Splitting
