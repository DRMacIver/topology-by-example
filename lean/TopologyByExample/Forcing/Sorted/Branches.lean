/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sorted.Stages
public import TopologyByExample.Forcing.IndependentSplitting.LimitStep
import TopologyByExample.Forcing.Sorted.Linked
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Sorted orders add no new branches

Press the conditions deciding initial segments of a branch to one sort on a stationary set.
A coordinate is on the branch precisely when, at unboundedly many levels, some condition of
that sort forces it to be on the branch. Indeed, from unboundedly many such conditions one can
extract a finite set which links to all sufficiently late conditions of the sort.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel Book CccPrecaliber IndependentSplitting

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {P R C x : ZFSet.{u}} {H : Set ZFSet.{u}}
  {Cl : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {Bd : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A subset of `ω₁` in a sorted extension whose proper initial segments are old is old. -/
theorem IsSorted.mem_of_initial (h : IsSorted N P R C Cl Bd)
    (hX : IsGenExt N N' P R H) (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H)
    (hxN : x ∈ N') (hx : x ⊆ aleph1In N)
    (hγ : ∀ γ ∈ aleph1In N, ∃ w ∈ N, ∀ η ∈ γ, η ∈ w ↔ η ∈ x) : x ∈ N := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  have hN := hX.subset_model
  obtain ⟨Y, hY, hT⟩ := hX.exists_table hxN
  obtain ⟨p₀, hp₀⟩ := hX.nonempty
  have hR' := hN hR
  have hp₀N := hN (trans hP (hX.subset p₀ hp₀))
  have hs := definable_decidesBelow (hN hP) hR' (hN hY)
  obtain ⟨ξ, hξ, A, -, -, hAC, hAs, hsort⟩ := h.press hX Set.Subset.rfl hX.aleph1_eq hH
    aleph1In_mem isStationaryIn_aleph1
    (Φ := fun p u ↦ ZFSet.pair p p₀ ∈ R ∧ DecidesBelow P R Y p u) (by tvdef [hs]) fun u hu ↦ by
      rw [hX.aleph1_eq] at hu
      obtain ⟨w, hw, hwx⟩ := hγ u hu
      obtain ⟨q, hq, hqD⟩ := hX.exists_decidesBelow hY hT (fun _ hη ↦ mem_aleph1_trans hη hu)
        hw (trans hO hu) hwx
      obtain ⟨p, hp, hpq, hp₀'⟩ := hX.directed q hq p₀ hp₀
      refine ⟨p, hp, hp₀', fun η hη ↦ ?_⟩
      have hle := fun r hr hrp ↦ hX.le_trans r hr p (hX.subset p hp) q (hX.subset q hq) hrp hpq
      exact (hqD η hη).imp (fun h r hr h' ↦ h r hr (hle r hr h'))
        fun h r hr h' ↦ h r hr (hle r hr h')
  have hL := h.isLinked hP hR hX.le_refl hX.le_trans hξ (hX.subset p₀ hp₀)
  have habove (β : ZFSet.{u}) (hβ : β ∈ aleph1In N) : ∃ u ∈ A, β ∈ u := by
    obtain ⟨hC, hCc⟩ := isClubIn_above (M := N') (hX.aleph1_eq.symm ▸ hβ)
    obtain ⟨u, hu, h⟩ := hAs.2 _ hC hCc
    exact ⟨u, hu, (ZFSet.mem_sep.mp h).2⟩
  let Ψ (v p η : ZFSet.{u}) := (ZFSet.pair p p₀ ∈ R ∧ Cl v p ξ) ∧ Puts P R Y p η
  have hΨ : Definable3 N Ψ := by
    have hput := definable_puts hP hR hY
    have hGd := hL.definable
    unfold Ψ
    tvdef [hGd, hput]
  suffices he : x = ZFSet.sep (fun η ↦ ∀ β ∈ aleph1In N,
      ∃ v ∈ aleph1In N, β ∈ v ∧ ∃ p ∈ P, Ψ v p η) (aleph1In N) from
    he ▸ sep_mem_of_definable (by tvdef [hΨ]) hO
  ext η
  refine ⟨fun hη ↦ ZFSet.mem_sep.mpr ⟨hx hη, fun β hβ ↦ ?_⟩, fun hη ↦ ?_⟩
  · obtain ⟨γ, hγ, hηγ, hβγ⟩ := exists_mem_aleph1In_above (hx hη) hβ
    obtain ⟨u, hu, hγu⟩ := habove γ hγ
    obtain ⟨p, hp, h₁, h₂, h₃⟩ := hsort u hu
    have huO := h.club.1 (hAC hu)
    exact ⟨u, huO, mem_aleph1In_trans huO hβγ hγu, p, hX.subset p hp, ⟨h₂, h₁⟩,
      (hX.puts_iff hY hT (hx hη) (trans hO (hx hη)) hp h₃
        (mem_aleph1In_trans huO hηγ hγu)).mpr hη⟩
  · obtain ⟨hη, hu⟩ := ZFSet.mem_sep.mp hη
    have hηN := trans hO hη
    let I := ZFSet.sep (fun v ↦ ∃ p ∈ P, Ψ v p η) (aleph1In N)
    have hI : I ∈ N := sep_mem_of_definable (by tvdef [hΨ]) hO
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hI hP
      (P := fun v p ↦ Ψ v p η) (by tvdef [hΨ]) fun v hv ↦ (ZFSet.mem_sep.mp hv).2
    obtain ⟨m, v, γ, hγ, hηγ, hvI, hlink⟩ := hL.link I hI ZFSet.sep_subset (fun β hβ ↦
      let ⟨v, hv, hβv, h⟩ := hu β hβ
      ⟨v, ZFSet.mem_sep.mpr ⟨hv, h⟩, hβv⟩) g hg hgf (fun v hv ↦ (hgs v hv).1) η hη
    obtain ⟨u, hu, hγu⟩ := habove γ hγ
    obtain ⟨p, hp, h₁, h₂, h₃⟩ := hsort u hu
    have hpP := hX.subset p hp
    refine hX.mem_of_puts hY hT hη hηN hp ((h₃ η
      (mem_aleph1In_trans (h.club.1 (hAC hu)) hηγ hγu)).resolve_right fun hn ↦ ?_)
    obtain ⟨i, hi, r, hr, hrg, hrp, -⟩ := hlink u (hAC hu) hγu p hpP ⟨h₂, h₁⟩
    obtain ⟨s, hs, hsr, hsy⟩ := (hgs _ (hvI i hi).1).2 r hr hrg
    exact hn s hs (hX.le_trans s hs r hr p hpP hsr hrp) hsy

/-- A sorted step adds no branch through a ground model tree of countable sequences. -/
theorem SortedAt.noBranchAt {M : CTM.{u}} {U : BookFrame M} {B : Book M U} [Book.Ccc B]
    {G : Set ZFSet.{u}} {β : ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hβ : β ∈ aleph2In M.carrier)
    (hs : SortedAt hG hβ) : NoBranchAt hG hβ := by
  intro x hx hxN hγ
  obtain ⟨P, R, H, hX, hH, C, Cl, Bd, h⟩ := hs
  rw [← aleph1_st hG (B.index_lt hβ)] at hx hγ
  exact h.mem_of_initial hX hH hxN hx hγ

end TopologyByExample.Forcing.Sorted
