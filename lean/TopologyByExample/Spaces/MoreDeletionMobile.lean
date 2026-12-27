/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionLift
public import TopologyByExample.Spaces.MoreDeletionTests

/-!
# A pointwise inversion obstruction

A dense countable set becomes closed after refinement. Local
homeomorphisms let one move a point slightly, while arranging its
preimage in this countable set and fixing any finite set of other points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

/-- Each point in the region can move to every point of some neighbourhood
while fixing a prescribed finite set and keeping its preimage in the region. -/
def Mobile (W : Set X) : Prop :=
  ∀ p ∈ W, ∀ F : Set X, F.Finite → p ∉ F →
    ∃ U : Set X, IsOpen U ∧ p ∈ U ∧ ∀ q ∈ U, ∃ f : X ≃ₜ X,
      f p = q ∧ f.symm p ∈ W ∧ ∀ y ∈ F, f y = y

theorem mobile_univ [T1Space X] (h : StronglyLocallyHomogeneousSpace X) :
    Mobile (univ : Set X) := by
  intro p _ F hf hp
  obtain ⟨U, hu, hx, hs, hm⟩ := h.out p Fᶜ hf.isClosed.isOpen_compl hp
  refine ⟨U, hu, hx, fun q hq ↦ ?_⟩
  obtain ⟨g, hg, hd⟩ := hm p hx q hq
  exact ⟨g, hg, mem_univ _, fun y hy ↦ hd y fun h ↦ hs h hy⟩

/-- Move p into any prescribed refined neighbourhood while making a
member of the original dense set its preimage. -/
private theorem move (ho : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable)
    {W : Set X} (hm : Mobile W) {D : Set X} (hd : Dense D)
    {p : X} (hp : p ∈ W) {F : Set X} (hf : F.Finite) (hpf : p ∈ F)
    {V : Set (CountableDeletion X)} (hv : IsOpen V) (hpv : mk p ∈ V) :
    ∃ g : X ≃ₜ X, (∀ z ∈ F, z ≠ p → g z = z) ∧ mk (g p) ∈ V ∧ g.symm p ∈ D := by
  obtain ⟨U, hu, hx, h⟩ :=
    hm p hp (F \ {p}) (hf.subset sdiff_subset) (by simp)
  obtain ⟨O, hO, hx', hc⟩ := near_open hv hpv
  obtain ⟨q, hq, hn⟩ := not_subset.mp
    (show ¬U ∩ O ⊆ insert p (out '' (out ⁻¹' O \ V)) from
      fun hs ↦ ho _ (hu.inter hO) ⟨p, hx, hx'⟩ (((hc.image _).insert _).mono hs))
  have hne : q ≠ p := fun he ↦ hn (Or.inl he)
  have hqv : mk q ∈ V := by_contra fun he ↦ hn (Or.inr ⟨mk q, ⟨hq.2, he⟩, rfl⟩)
  obtain ⟨f, hfp, hw, hfix⟩ := h q hq.1
  have hz : f.symm p ∉ F := by
    intro he
    have hn : f.symm p ≠ p := fun h ↦ hne
      (hfp.symm.trans ((congrArg f h.symm).trans (f.apply_symm_apply p)))
    exact hn ((hfix _ ⟨he, hn⟩).symm.trans (f.apply_symm_apply p))
  obtain ⟨A, ha, hy, H⟩ := hm _ hw F hf hz
  obtain ⟨d, hda, hD⟩ := mem_closure_iff.mp (hd _) A ha hy
  obtain ⟨k, hk, _, hK⟩ := H d hda
  have hfix' (x) (hx : x ∈ F) : k.symm x = x :=
    (congrArg k.symm (hK x hx).symm).trans (k.symm_apply_apply x)
  refine ⟨k.symm.trans f, fun z h₁ h₂ ↦ ?_, ?_, ?_⟩
  · change f (k.symm z) = z
    rw [hfix' z h₁]
    exact hfix _ ⟨h₁, h₂⟩
  · change mk (f (k.symm p)) ∈ V
    rw [hfix' p hpf, hfp]
    exact hqv
  · change k (f.symm p) ∈ D
    rw [hk]
    exact hD

/-- Inversion fails to be continuous on the refined homeomorphism group. -/
theorem not_compact_open [T2Space X] [SeparableSpace X]
    (ho : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable)
    {W : Set X} (hw : IsOpen W) (hn : W.Nonempty) (hm : Mobile W) :
    ¬ CompactOpenHomeoGroup (CountableDeletion X) := by
  intro h
  have : T2Space (CountableDeletion X) := hausdorff
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  obtain ⟨p, hp, hp'⟩ := not_subset.mp
    (show ¬W ⊆ D from fun hs ↦ ho W hw hn (hc.mono hs))
  obtain ⟨K, V, hk, hpk, hv, hpv, ht⟩ := inversion_test h
    anticompactSpace.finite_of_isCompact
    (isClosedOfCountable (hc.preimage bijective_out.1)).isOpen_compl
    (show mk p ∈ (out ⁻¹' D)ᶜ from hp')
  obtain ⟨g, hf, hgp, hg⟩ := move ho hm hd hp (hk.image out)
    (mem_image_of_mem out hpk) hv hpv
  exact ht (liftAut g) (fun z hz he ↦ hf _ (mem_image_of_mem _ hz) he) hgp hg

end TopologyByExample.CountableDeletion
