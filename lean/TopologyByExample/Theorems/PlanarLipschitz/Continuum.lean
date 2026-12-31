/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Separation.SeparatedNhds
import Mathlib.Topology.Connected.Clopen
import Mathlib.Order.Zorn

/-!
# Minimal forward invariant continua

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.PlanarLipschitz

variable {X : Type*} [TopologicalSpace X] [T2Space X] {K : Set X} {f : X → X}

/-- A directed intersection of nonempty subcontinua of a compact set
is again a nonempty continuum. -/
theorem connected_intersection {ι : Type*} [Nonempty ι] {S : ι → Set X}
    (hk : IsCompact K) (hs : ∀ i, S i ⊆ K)
    (hc : ∀ i, IsCompact (S i)) (hp : ∀ i, IsConnected (S i))
    (hd : Directed (· ⊇ ·) S) : IsConnected (⋂ i, S i) := by
  have hcl (i) := (hc i).isClosed
  have h₀ : (⋂ i, S i) ⊆ K :=
    (iInter_subset S (Classical.arbitrary ι)).trans (hs _)
  refine ⟨IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed S hd
    (fun i ↦ (hp i).nonempty) hc hcl, ?_⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_iInter hcl)]
  intro A B ha hb hab hd'
  have hsep : SeparatedNhds (K ∩ A) (K ∩ B) := by
    refine separatedNhds_iff_disjoint.mpr
      ((hk.inter_right ha).disjoint_nhdsSet_left.mpr fun x hx ↦
        (hk.inter_right hb).disjoint_nhdsSet_right.mpr fun y hy ↦
          disjoint_nhds_nhds.mpr ?_)
    rintro rfl
    exact disjoint_left.mp hd' hx.2 hy.2
  obtain ⟨U, V, hu, hv, hau, hbv, hdisj⟩ := hsep
  have hsub : (⋂ i, S i) ⊆ U ∪ V := by
    intro x hx
    exact (hab hx).imp (fun h ↦ hau ⟨h₀ hx, h⟩) (fun h ↦ hbv ⟨h₀ hx, h⟩)
  obtain ⟨i, hi⟩ := (hk.inter_right (hu.union hv).isClosed_compl).elim_directed_family_closed
    S hcl (disjoint_left.mpr fun _ hx hy ↦ hx.2 (hsub hy)) hd
  have hi' : S i ⊆ U ∪ V :=
    fun _ hx ↦ Classical.byContradiction fun h ↦ disjoint_left.mp hi ⟨hs i hx, h⟩ hx
  rcases (hp i).isPreconnected.subset_or_subset hu hv hdisj hi' with h | h
  · exact Or.inl fun _ hx ↦ (hab hx).resolve_right fun hxb ↦
      disjoint_left.mp hdisj (h (iInter_subset S i hx)) (hbv ⟨h₀ hx, hxb⟩)
  · exact Or.inr fun _ hx ↦ (hab hx).resolve_left fun hxa ↦
      disjoint_left.mp hdisj (hau ⟨h₀ hx, hxa⟩) (h (iInter_subset S i hx))

/-- Every continuous self-map of a nonempty compact connected Hausdorff
space has a minimal nonempty invariant subcontinuum and is onto there. -/
theorem minimal_continuum (hk : IsCompact K) (hc : IsConnected K)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) :
    ∃ M ⊆ K, IsCompact M ∧ IsConnected M ∧ f '' M = M ∧
      ∀ S ⊆ M, IsCompact S → IsConnected S → MapsTo f S S → S = M := by
  let P := {S : Set X | S ⊆ K ∧ IsCompact S ∧ IsConnected S ∧ MapsTo f S S}
  have h₀ : K ∈ P := ⟨Subset.refl _, hk, hc, hm⟩
  have hl (c : Set (Set X)) (h : c ⊆ P) (hch : IsChain (· ⊆ ·) c) (hn : c.Nonempty) :
      ∃ M ∈ P, ∀ S ∈ c, M ⊆ S := by
    have : Nonempty c := hn.to_subtype
    let S : c → Set X := Subtype.val
    have hd : Directed (· ⊇ ·) S :=
      (show IsChain (· ⊇ ·) c from hch.symm).directedOn.directed_val
    have hs (i : c) : S i ⊆ K := (h i.property).1
    have hs' (i : c) : IsCompact (S i) := (h i.property).2.1
    have hsub : (⋂ i, S i) ⊆ K :=
      (iInter_subset S (Classical.arbitrary c)).trans (hs _)
    have hco := hk.of_isClosed_subset (isClosed_iInter fun i ↦ (hs' i).isClosed) hsub
    refine ⟨⋂ i, S i, ⟨hsub, hco, connected_intersection hk hs hs'
      (fun i ↦ (h i.property).2.2.1) hd, ?_⟩, fun T ht ↦ iInter_subset S ⟨T, ht⟩⟩
    intro x hx
    exact mem_iInter.mpr fun i ↦ (h i.property).2.2.2 (mem_iInter.mp hx i)
  obtain ⟨M, hsub, hmin⟩ := zorn_superset_nonempty P hl K h₀
  obtain ⟨_, hk', hc', hi⟩ := hmin.prop
  refine ⟨M, hsub, hk', hc', Subset.antisymm hi.image_subset (hmin.2 ?_ hi.image_subset), ?_⟩
  · exact ⟨hi.image_subset.trans hsub, hk'.image_of_continuousOn (hf.mono hsub),
      hc'.image f (hf.mono hsub), fun _ h ↦ mem_image_of_mem _ (hi.image_subset h)⟩
  exact fun S hs h₁ h₂ h₃ ↦ Subset.antisymm hs (hmin.2 ⟨hs.trans hsub, h₁, h₂, h₃⟩ hs)

end TopologyByExample.PlanarLipschitz
