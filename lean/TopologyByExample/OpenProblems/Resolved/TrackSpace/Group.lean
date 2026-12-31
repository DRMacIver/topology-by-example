/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Tracks
import Mathlib.Tactic

/-!
# The compact-open group of homeomorphisms

On a compact Hausdorff space, inversion exchanges the compact-open
conditions on a pair of sets with those on their complements. To
recognize small motions it suffices to check convergence of their
values while the argument also varies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

open Opit2Ch38To55
variable {D : Type} [TopologicalSpace D]

/-- Regard a homeomorphism as a continuous map. -/
def asMap (h : D ≃ₜ D) : C(D, D) := ⟨h, h.continuous⟩

/-- The compact-open topology on self-homeomorphisms. -/
scoped instance compactOpen : TopologicalSpace (D ≃ₜ D) :=
  .induced asMap inferInstance

theorem asMap_embedding : IsEmbedding (asMap (D := D)) :=
  ⟨⟨rfl⟩, fun _ _ e ↦ Homeomorph.ext fun x ↦ congrArg (fun f : C(D, D) ↦ f x) e⟩

scoped instance [T2Space D] : T2Space (D ≃ₜ D) := asMap_embedding.t2Space

theorem continuous_value (x : D) : Continuous fun h : D ≃ₜ D ↦ h x :=
  (show Continuous (fun f : C(D, D) ↦ f x) from continuous_eval_const x).comp
    asMap_embedding.continuous

theorem tendsto_one {J : Type} {l : Filter J} {A : J → D ≃ₜ D}
    (h : ∀ z : D, Tendsto (fun p : J × D ↦ A p.1 p.2) (l ×ˢ 𝓝 z) (𝓝 z)) :
    Tendsto A l (𝓝 1) := by
  rw [asMap_embedding.tendsto_nhds_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hK U hU hKU
  refine hK.induction_on (by simp [MapsTo])
    (fun _ _ hst he ↦ he.mono fun _ hp ↦ hp.mono_left hst)
    (fun _ _ hs ht ↦ (hs.and ht).mono fun _ ↦ mapsTo_union.mpr) ?_
  intro x hx
  obtain ⟨s, hs, V, hV, hsub⟩ := mem_prod_iff.mp (h x (hU.mem_nhds (hKU hx)))
  exact ⟨V, mem_nhdsWithin_of_mem_nhds hV, eventually_of_mem hs fun _ hi _ hy ↦
    hsub (mk_mem_prod hi hy)⟩

scoped instance [CompactSpace D] [T2Space D] : IsTopologicalGroup (D ≃ₜ D) := by
  have c := asMap_embedding (D := D)
  have : ContinuousMul (D ≃ₜ D) := by
    constructor
    rw [c.continuous_iff]
    exact ContinuousMap.continuous_comp'.comp
      ((c.continuous.comp continuous_snd).prodMk (c.continuous.comp continuous_fst))
  have : ContinuousInv (D ≃ₜ D) := by
    constructor
    rw [c.continuous_iff, ContinuousMap.continuous_compactOpen]
    intro K hK U hU
    have he : {h : D ≃ₜ D | MapsTo (asMap h⁻¹) K U} =
        asMap ⁻¹' {f : C(D, D) | MapsTo f Uᶜ Kᶜ} := by
      ext h
      change MapsTo h.symm K U ↔ MapsTo h Uᶜ Kᶜ
      constructor
      · intro hm x hx hk
        exact hx (by simpa using hm hk)
      · intro hm x hx
        by_contra hu
        exact hm hu (by simpa using hx)
    exact he.symm ▸ (ContinuousMap.isOpen_setOfPred_mapsTo hU.isClosed_compl.isCompact
      hK.isClosed.isOpen_compl).preimage c.continuous
  exact ⟨⟩

variable {G : Type} [Group G] [TopologicalSpace G] {act : G → D → D}

/-- Realization of a continuous group action by homeomorphisms. -/
def toHomeos (ha : IsGAction act) : G →* (D ≃ₜ D) where
  toFun g := {
    toFun := act g
    invFun := act g⁻¹
    left_inv x := by rw [← ha.2.2, inv_mul_cancel, ha.2.1]
    right_inv x := by rw [← ha.2.2, mul_inv_cancel, ha.2.1]
    continuous_toFun := ha.1.comp (continuous_const.prodMk continuous_id)
    continuous_invFun := ha.1.comp (continuous_const.prodMk continuous_id) }
  map_one' := Homeomorph.ext ha.2.1
  map_mul' g k := Homeomorph.ext (ha.2.2 g k)

theorem continuous_toHomeos (ha : IsGAction act) : Continuous (toHomeos ha) := by
  rw [asMap_embedding.continuous_iff]
  exact ContinuousMap.continuous_of_continuous_uncurry _ ha.1

end TopologyByExample.OpenProblems.Resolved.TrackSpace
