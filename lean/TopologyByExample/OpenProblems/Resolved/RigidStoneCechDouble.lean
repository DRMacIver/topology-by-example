/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.RigidSlots
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.ProjectionGroupSupports
import TopologyByExample.Theorems.TinyBundle063

/-!
# Doubling the compactification of a rigid sum

The countable sum of pairwise nonhomeomorphic rigid dendrites stays rigid in its
Stone–Čech compactification. The double admits independent swaps of individual
clopen components and a fixed-point-free swap of the two copies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RigidStoneCechDouble

open IndependentProjection

private abbrev Y := Σ n : ℕ, RigidSubtree n
private abbrev K := StoneCech Y

private noncomputable def incl (n : ℕ) : RigidSubtree n → K :=
  stoneCechUnit ∘ Sigma.mk n

private theorem emb (n : ℕ) : IsEmbedding (incl n) :=
  isEmbedding_stoneCechUnit.comp IsEmbedding.sigmaMk

private theorem clopen (n : ℕ) : IsClopen (range (incl n)) := by
  have hc := (isCompact_range (emb n).continuous).isClosed
  refine ⟨hc, ?_⟩
  obtain ⟨U, ho, hu⟩ := (isEmbedding_stoneCechUnit (X := Y)).isInducing.isOpen_iff.mp
    (isClopen_range_sigmaMk (X := RigidSubtree) (i := n)).isOpen
  have he : U = range (incl n) := by
    refine Subset.antisymm (fun x hx ↦ ?_) ?_
    · by_contra hn
      obtain ⟨y, hy, hny⟩ := denseRange_stoneCechUnit.exists_mem_open
        (ho.inter hc.isOpen_compl) ⟨x, hx, hn⟩
      obtain ⟨a, rfl⟩ := hu ▸ (show y ∈ stoneCechUnit ⁻¹' U from hy)
      exact hny (mem_range_self a)
    · rintro _ ⟨a, rfl⟩
      change Sigma.mk n a ∈ stoneCechUnit ⁻¹' U
      rw [hu]
      exact mem_range_self a
  exact he ▸ ho

private theorem fixed (h : K ≃ₜ K) (n : ℕ) (y : RigidSubtree n) :
    h (incl n y) = incl n y := by
  let g := h ∘ incl n
  have hg : IsEmbedding g := h.isEmbedding.comp (emb n)
  have hc : IsClopen (range g) := by
    rw [show range g = h '' range (incl n) from (range_comp _ _)]
    exact ⟨h.isClosedMap _ (clopen n).isClosed, h.isOpenMap _ (clopen n).isOpen⟩
  obtain ⟨⟨m, z⟩, hz⟩ := denseRange_stoneCechUnit.exists_mem_open
    hc.isOpen ⟨g y, mem_range_self _⟩
  have hz' : incl m z ∈ range g := hz
  have hr : range g = range (incl m) :=
    Subset.antisymm
      ((isPreconnected_range hg.continuous).subset_isClopen (clopen m)
        ⟨_, hz', mem_range_self _⟩)
      ((isPreconnected_range (emb m).continuous).subset_isClopen hc
        ⟨_, mem_range_self _, hz'⟩)
  let e := (hg.toHomeomorph.trans (Homeomorph.setCongr hr)).trans
    (emb m).toHomeomorph.symm
  have he : incl m (e y) = g y := congrArg Subtype.val
    ((emb m).toHomeomorph.apply_symm_apply (Homeomorph.setCongr hr (hg.toHomeomorph y)))
  have hnm := RigidSubtree.homeomorph_eq e
  subst m
  rw [(RigidSubtree.rigidSpace n).out e] at he
  exact he.symm

private theorem rigid : RigidSpace K := by
  refine ⟨fun h ↦ Homeomorph.ext fun x ↦ ?_⟩
  exact congrFun (stoneCech_hom_ext h.continuous continuous_id
    (funext fun ⟨n, y⟩ ↦ fixed h n y)) x

private theorem inf_group : ¬ FiniteHomeomorphismGroup (K ⊕ K) := by
  intro hf
  have := hf.out
  have hs : (matchingClopens K K).Finite := by
    rw [← range_leftSupport]
    exact finite_range _
  have hi : Injective (fun n ↦ range (incl n)) := by
    intro n m h
    change range (incl n) = range (incl m) at h
    have hy : incl n (RigidSubtree.root n) ∈ range (incl m) := h ▸ mem_range_self _
    obtain ⟨y, hy⟩ := hy
    exact congrArg Sigma.fst (isEmbedding_stoneCechUnit.injective hy.symm)
  apply infinite_range_of_injective hi
  apply hs.subset
  rintro _ ⟨n, rfl⟩
  exact ⟨clopen n, _, clopen n, ⟨Homeomorph.refl _⟩⟩

private theorem not_metric : ¬ MetrizableSpace (K ⊕ K) := by
  intro h
  let f : Y → Ultrafilter ℕ := fun p ↦ pure p.1
  have hcont : Continuous f := continuous_sigma_iff.mpr fun n ↦
    (continuous_const (y := (pure n : Ultrafilter ℕ)))
  let g : K → Ultrafilter ℕ := stoneCechExtend hcont
  have hg : Continuous g := continuous_stoneCechExtend hcont
  have hsurj : Surjective g := by
    have hsub : range (pure : ℕ → Ultrafilter ℕ) ⊆ range g := by
      rintro _ ⟨n, rfl⟩
      exact ⟨incl n (RigidSubtree.root n), stoneCechExtend_stoneCechUnit hcont _⟩
    exact fun p ↦ closure_minimal hsub (isCompact_range hg).isClosed (denseRange_pure p)
  have : Continuous (Sum.elim g g) := continuous_sum_dom.mpr ⟨hg, hg⟩
  apply StoneCechNaturals.not_seqCompactSpace
  rw [seqCompactSpace_iff]
  intro u _
  choose v hv using fun n ↦ hsurj (u n)
  obtain ⟨z, ψ, hψ, hz⟩ := SeqCompactSpace.tendsto_subseq
    (fun n ↦ (Sum.inl (v n) : K ⊕ K))
  refine ⟨Sum.elim g g z, mem_univ _, ψ, hψ, ?_⟩
  have he : u = Sum.elim g g ∘ (fun n ↦ (Sum.inl (v n) : K ⊕ K)) :=
    funext fun n ↦ (hv n).symm
  rw [he]
  exact (this.tendsto z).comp hz

/-- TBE-OP-11546. The two copies can be swapped on any clopen piece. -/
public theorem op11546 : FrontierMined.HomeomorphismObstructionRowMUA11546 := by
  have := rigid
  have hab : AbelianHomeomorphismGroup (K ⊕ K) := abelianHomeomorphismGroup_sum_of_rigid
  refine ⟨K ⊕ K, inferInstance, inferInstance, inf_group, hab, ?_, ?_,
    inferInstance, inferInstance, not_metric⟩
  · intro h
    obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm K K)
    cases x <;> simp at hx
  · intro h
    have : SeparableSpace K := denseRange_stoneCechUnit.separableSpace continuous_stoneCechUnit
    have : Countable (K ⊕ K) := HomeoGroups.separable_cdh_abelian_countable
    exact not_countable (α := RigidSubtree 0)
      (Injective.countable (Sum.inl_injective (β := K) |>.comp (emb 0).injective))

end TopologyByExample.OpenProblems.Resolved.RigidStoneCechDouble
