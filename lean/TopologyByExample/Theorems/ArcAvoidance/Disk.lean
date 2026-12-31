/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerGlobalSeparator
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Paths in a punctured disk with totally disconnected obstacle

A closed totally disconnected planar set does not obstruct paths in
any open disk. Use the connected separator theorem on the union of
the boundary circle with the part of the obstacle in the closed disk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance

open MillerPlane

variable {K C : Set ℂ} {a b : ℂ} {r : ℝ}

private theorem avoids_separator (h : SeparatesPoints C a b) {S : Set ℂ} (hs : IsPreconnected S)
    (ha : a ∈ S) (hb : b ∈ S) (hd : Disjoint S C) : False := by
  obtain ⟨U,V,hu,hv,hd',he,hau,hbv⟩ := h
  have hsub : S ⊆ U ∪ V := he.symm ▸ disjoint_left.mp hd
  rcases hs.subset_or_subset hu hv hd' hsub with h | h
  · exact disjoint_left.mp hd' (h hb) hbv
  · exact disjoint_left.mp hd' hau (h ha)

private theorem small_component (hk : IsCompact K) (ht : IsTotallyDisconnected K)
    (hc : IsPreconnected C) (hs : C ⊆ K ∪ sphere 0 r) (hi : (C ∩ ball 0 r).Nonempty) :
    C.Subsingleton := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : TotallyDisconnectedSpace K := totallyDisconnectedSpace_subtype_iff.mpr ht
  obtain ⟨x, hx, hxr⟩ := hi
  have hxk : x ∈ K := (hs hx).resolve_right (mem_ball.mp hxr).ne
  obtain ⟨D, hcl, hxD, hD⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_ball.preimage (continuous_subtypeVal (p := (· ∈ K))))
    (show (⟨x, hxk⟩ : K) ∈ Subtype.val ⁻¹' ball 0 r from hxr)
  let V := ((↑) : K → ℂ) '' D
  let W := ((↑) : K → ℂ) '' Dᶜ ∪ sphere 0 r
  have hv : IsClosed V := (hcl.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hw : IsClosed W :=
    (hcl.isOpen.isClosed_compl.isCompact.image continuous_subtypeVal).isClosed.union isClosed_sphere
  have hs' : C ⊆ V ∪ W := by
    intro y hy
    rcases hs hy with hy | hy
    · by_cases hz : (⟨y,hy⟩ : K) ∈ D
      · exact Or.inl ⟨_,hz,rfl⟩
      · exact Or.inr (Or.inl ⟨_,hz,rfl⟩)
    exact Or.inr (Or.inr hy)
  apply ht C _ hc
  intro y hy
  by_contra h
  have hyw : y ∈ W := Or.inr ((hs hy).resolve_left h)
  obtain ⟨_, -, ⟨z,hz,rfl⟩, hw'⟩ := isPreconnected_closed_iff.mp hc V W hv hw hs'
    ⟨x,hx,_,hxD,rfl⟩ ⟨y,hy,hyw⟩
  rcases hw' with ⟨w,hw',he⟩ | he
  · exact hw' (Subtype.ext he ▸ hz)
  · exact (mem_ball.mp (hD hz)).ne he

/-- Avoid a closed totally disconnected set inside a disk. -/
theorem joinedIn_disk (hk : IsClosed K) (ht : IsTotallyDisconnected K)
    (ha : a ∈ ball (0 : ℂ) r \ K) (hb : b ∈ ball (0 : ℂ) r \ K) :
    JoinedIn (ball (0 : ℂ) r \ K) a b := by
  let A := K ∩ closedBall 0 r
  have hA : IsCompact A := (isCompact_closedBall (0 : ℂ) r).inter_left hk
  let F := A ∪ sphere 0 r
  have hf : IsCompact F := hA.union (isCompact_sphere _ _)
  have avoid (z : ℂ) (hz : z ∈ ball (0 : ℂ) r \ K) : z ∉ F :=
    fun h ↦ (mem_ball.mp hz.1).ne (h.resolve_left fun h' ↦ hz.2 h'.1)
  have hn : ¬ SeparatesPoints F a b := by
    intro hs
    obtain ⟨C,hcf,-,hc,hsep⟩ := exists_connectedComponent_separatesPoints hf hs
    have hne : (C ∩ ball 0 r).Nonempty := by
      by_contra he
      exact avoids_separator hsep (convex_ball (0 : ℂ) r).isPreconnected ha.1 hb.1
        (disjoint_left.mpr fun _ hx hy ↦ he ⟨_,hy,hx⟩)
    have hsub := small_component hA (fun _ h ↦ ht _ (h.trans inter_subset_left)) hc hcf hne
    have hr : 1 < Module.rank ℝ ℂ := by rw [Complex.rank_real_complex]; norm_num
    have hpc := (hsub.countable.isPathConnected_compl_of_one_lt_rank hr).isConnected.2
    exact avoids_separator hsep hpc
      (fun h ↦ avoid a ha (hcf h)) (fun h ↦ avoid b hb (hcf h)) disjoint_compl_left
  obtain ⟨γ,hγ⟩ := exists_path_compl_of_not_separatesPoints hf.isClosed (avoid a ha) (avoid b hb) hn
  refine ⟨γ, fun t ↦ ?_⟩
  have hin : γ t ∈ ball (0 : ℂ) r := by
    by_contra h
    have h₀ : dist (γ 0) 0 ≤ r := γ.source.symm ▸ (mem_ball.mp ha.1).le
    have h₁ : r ≤ dist (γ t) 0 := le_of_not_gt h
    obtain ⟨s,-,hs⟩ := intermediate_value_Icc (bot_le : 0 ≤ t)
      (γ.continuous.dist continuous_const).continuousOn ⟨h₀,h₁⟩
    exact hγ s (Or.inr hs)
  exact ⟨hin, fun h ↦ hγ t (Or.inl ⟨h, ball_subset_closedBall hin⟩)⟩

assert_standard_axioms joinedIn_disk

end TopologyByExample.FixedPointIndex.ArcAvoidance
