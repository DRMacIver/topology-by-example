/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentBase

/-!
# Local connectedness of a core with attached copies

At a core point, shrink the core neighbourhood and the finitely many restricted
coordinate neighbourhoods to connected ones. The resulting set is connected since
each attached piece meets the core at its root. At a point away from the core, a
neighbourhood avoiding the root of the active copy suffices. In the other direction
the projection to the core is a quotient map by its continuous section.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology Filter

namespace TopologyByExample.ArclessAttachment

variable {X T : Type*} [TopologicalSpace X] [TopologicalSpace T]

private theorem preconnected_box [ConnectedSpace T] (d : ℕ → X) (r : ℕ → T)
    {A : Set X} {x : X} (hx : x ∈ A) (ha : IsPreconnected A)
    (J : Set ℕ) (V : ℕ → Set T) (hr : ∀ i, r i ∈ V i) (hv : ∀ i, IsPreconnected (V i)) :
    IsPreconnected ((Subtype.val : Space d r → X × (ℕ → T)) ⁻¹' (A ×ˢ J.pi V)) := by
  let B := (Subtype.val : Space d r → X × (ℕ → T)) ⁻¹' (A ×ˢ J.pi V)
  have hcore : core d r '' A ⊆ B := by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨hy, fun i _ ↦ hr i⟩
  have hc := ha.image _ (continuous_core d r).continuousOn
  refine isPreconnected_of_forall (core d r x) fun z hz ↦ ?_
  by_cases h : ∀ i, z.val.2 i = r i
  · exact ⟨_, hcore, mem_image_of_mem _ hx, ⟨_, hz.1, (eq_core h).symm⟩, hc⟩
  obtain ⟨n, hn⟩ := not_forall.mp h
  have hd : d n ∈ A := (z.property n hn).1 ▸ hz.1
  let W := {t | n ∈ J → t ∈ V n}
  have hw : IsPreconnected W := by
    by_cases hJ : n ∈ J
    · simpa [W, hJ] using hv n
    · simpa [W, hJ] using (isPreconnected_univ : IsPreconnected (univ : Set T))
  have hleaf : leaf d r n '' W ⊆ B := by
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨hd, fun i hi ↦ ?_⟩
    by_cases he : i = n
    · subst i
      simpa only [leaf_self] using ht hi
    · exact (leaf_other d r he t).symm ▸ hr i
  refine ⟨_, union_subset hcore hleaf, Or.inl (mem_image_of_mem _ hx),
    Or.inr ⟨_, fun hi ↦ hz.2 n hi, (eq_leaf hn).symm⟩, ?_⟩
  exact hc.union (core d r (d n)) (mem_image_of_mem _ hd)
    ⟨r n, fun _ ↦ hr n, leaf_root d r n⟩ (hw.image _ (continuous_leaf d r n).continuousOn)

private theorem core_nhds [LocallyConnectedSpace X] [ConnectedSpace T] [LocallyConnectedSpace T]
    (d : ℕ → X) (r : ℕ → T) (x : X) {U : Set (Space d r)} (hu : U ∈ 𝓝 (core d r x)) :
    ∃ V ∈ 𝓝 (core d r x), IsPreconnected V ∧ V ⊆ U := by
  obtain ⟨W, hw, hwu⟩ := (mem_nhds_subtype {p | Good d r p} _ _).mp hu
  change W ∈ 𝓝 (x, r) at hw
  obtain ⟨A, ha, B, hb, hab⟩ := mem_nhds_prod_iff.mp hw
  rw [nhds_pi, Filter.mem_pi] at hb
  obtain ⟨J, hJ, t, ht, htB⟩ := hb
  let V (n : ℕ) := connectedComponentIn (t n) (r n)
  have hv (n : ℕ) : V n ∈ 𝓝 (r n) := connectedComponentIn_mem_nhds (ht n)
  have hx : connectedComponentIn A x ∈ 𝓝 x := connectedComponentIn_mem_nhds ha
  refine ⟨_, ?_, preconnected_box d r (mem_of_mem_nhds hx) isPreconnected_connectedComponentIn
    J V (fun n ↦ mem_of_mem_nhds (hv n)) (fun _ ↦ isPreconnected_connectedComponentIn), ?_⟩
  · exact continuous_subtypeVal.continuousAt.preimage_mem_nhds
      (prod_mem_nhds hx (set_pi_mem_nhds hJ fun n _ ↦ hv n))
  · intro z hz
    exact hwu (hab ⟨connectedComponentIn_subset _ _ hz.1,
      htB fun n hn ↦ connectedComponentIn_subset _ _ (hz.2 n hn)⟩)

/-- Attaching connected, locally connected copies preserves and reflects local connectedness. -/
public theorem locallyConnected_iff [T1Space T] (d : ℕ → X) (r : ℕ → T)
    [ConnectedSpace T] [LocallyConnectedSpace T] :
    LocallyConnectedSpace (Space d r) ↔ LocallyConnectedSpace X := by
  constructor
  · intro _
    have hp : IsCoinducing (fun z : Space d r ↦ z.val.1) :=
      isCoinducing_iff.mpr fun _ ↦
        ⟨fun h ↦ h.preimage (continuous_core d r), fun h ↦ h.preimage continuous_subtypeVal.fst⟩
    exact hp.locallyConnectedSpace
  intro _
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun z U hu ↦ ?_
  by_cases h : ∀ i, z.val.2 i = r i
  · rw [eq_core h] at hu ⊢
    exact core_nhds d r _ hu
  obtain ⟨n, hn⟩ := not_forall.mp h
  have hpre : leaf d r n ⁻¹' U ∈ 𝓝 (z.val.2 n) :=
    (continuous_leaf d r n).continuousAt.preimage_mem_nhds (by rwa [← eq_leaf hn])
  obtain ⟨V, hv, hc, hsub⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp inferInstance _ _ hpre
  refine ⟨leaf d r n '' V, ?_, hc.image _ (continuous_leaf d r n).continuousOn,
    image_subset_iff.mpr hsub⟩
  have hp : Continuous (fun y : Space d r ↦ y.val.2 n) :=
    (continuous_apply n).comp continuous_subtypeVal.snd
  have hroot : ({r n}ᶜ : Set T) ∈ 𝓝 (z.val.2 n) := isClosed_singleton.isOpen_compl.mem_nhds hn
  refine mem_of_superset (hp.continuousAt.preimage_mem_nhds (inter_mem hv hroot)) ?_
  exact fun y hy ↦ ⟨_, hy.1, (eq_leaf hy.2).symm⟩

end TopologyByExample.ArclessAttachment
