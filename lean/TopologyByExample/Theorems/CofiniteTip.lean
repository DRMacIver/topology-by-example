/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.SeparationMore

/-!
# Connected neighbourhoods and regular opens at the cofinite point

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology
namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

private theorem isolated_of_finite_open [T1Space X] {W : Set (CofinitePoint X)}
    (ho : IsOpen W) (hf : W.Finite) {x : X} (hx : base x ∈ W) :
    IsOpen ({x} : Set X) := by
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  have hs := isOpen_singleton_of_finite_mem_nhds (base x) (ho.mem_nhds hx) hf
  rw [← image_singleton] at hs
  simpa only [preimage_image_eq _ openEmbedding.injective] using
    hs.preimage openEmbedding.continuous

/-- In a T₁ extension every regular open neighbourhood of the tip is clopen.
Its complement consists entirely of isolated points. -/
theorem isolated_of_omitted_by_regular_open [T1Space X] {U : Set (CofinitePoint X)}
    (hu : IsRegularOpen U) (hp : point ∈ U) {x : X} (hx : base x ∉ U) :
    IsOpen ({x} : Set X) := by
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  have hf : Uᶜ.Finite := hu.isOpen.2 hp
  have ho : IsOpen (closure U) :=
    isClosed_compl_iff.mp (hf.subset (compl_subset_compl.mpr subset_closure)).isClosed
  have he : closure U = U := ho.interior_eq.symm.trans (isRegularOpen_iff.mp hu)
  have hc : IsClosed U := closure_eq_iff_isClosed.mp he
  exact isolated_of_finite_open hc.isOpen_compl hf hx

/-- Separating the tip from every original point by regular opens forces
the original space to be discrete. The converse follows from Hausdorffness. -/
theorem semiHausdorff_iff : SemiHausdorffSpace (CofinitePoint X) ↔ DiscreteTopology X := by
  constructor
  · intro h
    have : T1Space X := t1Space_iff.mp SemiHausdorffSpace.t1
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    obtain ⟨U, hu, hp, hx⟩ := h.out (show point ≠ base x by simp)
    exact isolated_of_omitted_by_regular_open hu hp hx
  · intro h
    have : T2Space (CofinitePoint X) := t2Space_iff.mpr h
    exact SemiHausdorffSpace.of_t2

/-- Any open neighbourhood of the tip missing all isolated original points is
connected. In a separation the other side would be a finite open set. -/
theorem connected_of_missing_isolated [T1Space X] {W : Set (CofinitePoint X)}
    (ho : IsOpen W) (hp : point ∈ W) (hm : ∀ x : X, base x ∈ W → ¬ IsOpen ({x} : Set X)) :
    IsConnected W := by
  have meet (A B : Set (CofinitePoint X)) (ha : IsOpen A) (hb : IsOpen B)
      (hpa : point ∈ A) (hne : (W ∩ B).Nonempty) : (W ∩ (A ∩ B)).Nonempty := by
    by_contra hn
    have hf : (W ∩ B).Finite := (ha.2 hpa).subset fun y hy h ↦ hn ⟨y, hy.1, h, hy.2⟩
    obtain ⟨(_ | x), hw, hy⟩ := hne
    · exact hn ⟨point, hw, hpa, hy⟩
    · exact hm x hw (isolated_of_finite_open (ho.inter hb) hf ⟨hw, hy⟩)
  refine ⟨⟨point, hp⟩, fun A B ha hb hc hA hB ↦ ?_⟩
  rcases hc hp with h | h
  · exact meet A B ha hb h hB
  · rw [inter_comm A B]
    exact meet B A hb ha h hA

/-- With a T₁ base, local connectedness is preserved exactly when only finitely
many isolated points have to be removed near the tip. -/
theorem locallyConnected_iff [T1Space X] :
    LocallyConnectedSpace (CofinitePoint X) ↔
      LocallyConnectedSpace X ∧ {x : X | IsOpen ({x} : Set X)}.Finite := by
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
  constructor
  · intro h
    refine ⟨openEmbedding.locallyConnectedSpace, ?_⟩
    obtain ⟨W, _, ho, hp, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
      point univ Filter.univ_mem
    refine ((ho.2 hp).preimage openEmbedding.injective.injOn).subset (fun x hx hw ↦ ?_)
    have hs : IsOpen ({base x} : Set (CofinitePoint X)) := by
      rw [← image_singleton]
      exact openEmbedding.isOpenMap _ hx
    have hsub := hc.isPreconnected.subset_isClopen ⟨isClosed_singleton, hs⟩
      ⟨base x, hw, rfl⟩
    exact (show point ≠ base x by simp) (hsub hp)
  · rintro ⟨h, hf⟩
    refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr ?_
    rintro (_ | x) U hu
    · obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp hu
      let F := base '' {x : X | IsOpen ({x} : Set X)}
      have hF : F.Finite := hf.image _
      have hw := ho.sdiff hF.isClosed
      have htip : point ∈ V \ F := ⟨hp, by simp [F]⟩
      refine ⟨_, sdiff_subset.trans hv, hw, htip,
        connected_of_missing_isolated hw htip (fun x hx hi ↦ ?_)⟩
      exact hx.2 (mem_image_of_mem _ hi)
    · obtain ⟨V, hv, ho, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        h x _ (openEmbedding.continuous.continuousAt.preimage_mem_nhds hu)
      exact ⟨_, image_subset_iff.mpr hv, openEmbedding.isOpenMap _ ho,
        mem_image_of_mem _ hx, hc.image base openEmbedding.continuous.continuousOn⟩

/-- Local connectedness is inherited by the open base. -/
theorem reflectLocallyConnected (h : LocallyConnectedSpace (CofinitePoint X)) :
    LocallyConnectedSpace X := openEmbedding.locallyConnectedSpace

/-- Local connectedness passes to the extension if there are no isolated points. -/
theorem locallyConnected_of_no_isolated [T1Space X] [LocallyConnectedSpace X]
    (h : ¬ HasIsolatedPoint X) : LocallyConnectedSpace (CofinitePoint X) := by
  refine locallyConnected_iff.mpr ⟨inferInstance, finite_empty.subset ?_⟩
  exact fun x hx ↦ (h ⟨x, hx⟩).elim

/-- A discrete base of a locally connected extension must be finite. -/
theorem finite_of_discrete_locallyConnected [DiscreteTopology X]
    (h : LocallyConnectedSpace (CofinitePoint X)) : Finite X := by
  apply finite_univ_iff.mp
  exact (locallyConnected_iff.mp h).2.subset fun _ _ ↦ isOpen_discrete _

end TopologyByExample.CofinitePoint
