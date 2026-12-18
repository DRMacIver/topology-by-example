/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottom
public import TopologyByExample.Theorems.ProjectionTagGroups
import all TopologyByExample.Operators.AlphaTransfers
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.LeafBundle002
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.TinyBundle046

/-!
# Attaching a space at the point of an open extension

The old space is open. At points of the attached space the projection
onto it pulls back a neighbourhood basis. When the attachment is T₁, it
is precisely the set of closed points. The closure of its complement
is the open extension, so both pieces are invariant under homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.Bottom

open OpenExtension WedgeAt

variable {X S : Type} [TopologicalSpace X] [TopologicalSpace S] {s : S}

local notation "W" => WedgeAt S (OpenExtension X) s point

/-- The added point is fixed throughout the contraction. -/
def contraction (X : Type) [TopologicalSpace X] : Tag.Contraction (point : OpenExtension X) := by
  classical
  let A : Set (unitInterval × OpenExtension X) := Prod.fst ⁻¹' {0}
  have ha : IsClosed A := isClosed_singleton.preimage continuous_fst
  exact {
    toFun := A.piecewise (fun _ ↦ point) Prod.snd
    continuous_toFun := ha.continuous_piecewise_of_specializes continuous_const continuous_snd
      (fun p ↦ specializes_point p.2)
    map_zero_left := fun x ↦ by simp [A, Set.piecewise]
    map_one_left := fun x ↦ by simp [A, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise] }

private def old (x : X) : W := inr (OpenExtension.some x)

omit [TopologicalSpace X] [TopologicalSpace S] in
private theorem cover (z : W) : z ∈ range inl ∪ range old := by
  have h : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases h with h | ⟨y, rfl⟩
  · exact Or.inl h
  cases y with
  | point => exact Or.inl ⟨s, inl_base.trans inr_base.symm⟩
  | coe y => exact Or.inr ⟨y, rfl⟩

private theorem old_embedding : IsOpenEmbedding (old : X → W) := by
  have ho : IsOpenMap (old : X → W) := by
    intro U hU
    change IsOpen ((inr ∘ OpenExtension.some) '' U : Set W)
    rw [image_comp]
    apply isOpen_image_inr_of_notMem (isOpenMap_some _ hU)
    rintro ⟨x, _, h⟩
    exact some_ne_point x h
  exact .of_continuous_injective_isOpenMap
    (WedgeAt.continuous_inr.comp continuous_some)
    (inr_injective.comp some_injective) ho

private theorem saturate {U : Set W} (hU : IsOpen U) :
    retractLeft ⁻¹' (inl ⁻¹' U) ⊆ U := by
  intro z hz
  rcases cover z with ⟨a, rfl⟩ | ⟨x, rfl⟩
  · simpa using hz
  exact SatX2.Wedge.inr_mem_of_glue_mem isClosed_singleton_point hU
    (by simpa [old] using hz) _

private theorem nhds_attached (a : S) :
    𝓝 (inl a : W) = Filter.comap retractLeft (𝓝 a) := by
  refine le_antisymm ?_ ?_
  · simpa only [retractLeft_inl] using
      (continuous_retractLeft : Continuous (retractLeft : W → S)).continuousAt
        (x := inl a) |>.le_comap
  intro U hU
  obtain ⟨V, hVU, hv, ha⟩ := mem_nhds_iff.mp hU
  exact Filter.mem_comap.mpr ⟨_, (hv.preimage WedgeAt.continuous_inl).mem_nhds ha,
    (saturate hv).trans hVU⟩

variable [FirstCountableTopology S]

/-- At the new points, first countability suffices for the diagonal selection. -/
theorem tag_alpha [T1Space S] : Alpha.Space .three W ↔ Alpha.Space .three (OpenExtension X) := by
  constructor
  · intro h
    have hs : IsClosed ({s} : Set S) := by exact isClosed_singleton
    exact Alpha.of_embedding (isClosedEmbedding_inr (y₀ := point) hs).isEmbedding
  intro h
  have hX : Alpha.Space .three X := Alpha.of_embedding isEmbedding_some
  constructor
  intro z u hu hp
  rcases cover z with ⟨a, rfl⟩ | ⟨x, rfl⟩
  · have : (𝓝 (inl a : W)).IsCountablyGenerated := by
      rw [nhds_attached]
      infer_instance
    obtain ⟨A, ha, hc, hi, ht, hk⟩ := Alpha.diagonal (inl a) u hu fun _ _ ↦ inferInstance
    refine ⟨A, ha, hc, hi, ht, Alpha.all_infinite fun n ↦ ?_⟩
    simpa only [_root_.sdiff_sdiff_right_self] using (hu n).2.1.sdiff (hk n)
  exact Alpha.amalgamate old_embedding hX x u hu hp

/-- A countable local π-base in the attached space pulls back under the retraction. -/
theorem tag_pi : CountablePiCharacter W ↔ CountablePiCharacter X := by
  have e := old_embedding (X := X) (s := s)
  constructor
  · exact fun h ↦ CountablePiCharacter.pull h e.continuous e.isOpenMap e.injective
  intro h
  constructor
  intro z
  rcases cover z with ⟨a, rfl⟩ | ⟨x, rfl⟩
  · obtain ⟨B, ⟨hb, hr⟩, hc⟩ := (CountablePiCharacter.of_first (X := S)).out a
    refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.preimage (retractLeft : W → S))⟩
    · rintro _ ⟨U, hu, rfl⟩
      obtain ⟨ho, y, hy⟩ := hb _ hu
      exact ⟨ho.preimage continuous_retractLeft, inl y, by simpa⟩
    intro U hU ha
    obtain ⟨V, hv, hsub⟩ := hr _ (hU.preimage WedgeAt.continuous_inl) ha
    exact ⟨_, mem_image_of_mem _ hv, (preimage_mono hsub).trans (saturate hU)⟩
  exact CountablePiCharacter.push h e.continuous e.isOpenMap x

variable [T1Space S]

omit [FirstCountableTopology S] in
private theorem left_iff (z : W) : z ∈ range inl ↔ IsClosed ({z} : Set W) := by
  constructor
  · rintro ⟨a, rfl⟩
    simpa only [image_singleton] using isClosed_image_inl (x₀ := s)
      (isClosed_singleton_point (X := X)) (isClosed_singleton (x := a))
  intro hc
  rcases cover z with h | ⟨x, rfl⟩
  · exact h
  have h := hc.preimage WedgeAt.continuous_inr
  have he := point_mem_of_isClosed h ⟨OpenExtension.some x, rfl⟩
  exact ⟨s, inl_base.trans (inr_base.symm.trans (show (inr point : W) = old x from he))⟩

omit [FirstCountableTopology S] in
private theorem preserve (e : W ≃ₜ W) (z : W) : e z ∈ range inl ↔ z ∈ range inl := by
  rw [left_iff, left_iff, ← image_singleton, e.isClosed_image]

omit [FirstCountableTopology S] in
private theorem preserve_right [Nonempty X] (e : W ≃ₜ W) (y : OpenExtension X) :
    e (inr y) ∈ range inr := by
  have hc : IsClosed ((e ∘ (inr : OpenExtension X → W)) ⁻¹' range inr) :=
    (isClosedEmbedding_inr isClosed_singleton).isClosed_range.preimage
      (e.continuous.comp WedgeAt.continuous_inr)
  apply closure_minimal (s := range OpenExtension.some) _ hc (denseRange_some y)
  rintro _ ⟨x, rfl⟩
  rcases cover (e (inr (OpenExtension.some x))) with h | ⟨a, ha⟩
  · obtain ⟨a, ha⟩ := (preserve e _).mp h
    exact (some_ne_point x (inl_eq_inr_iff.mp ha).2).elim
  exact ⟨OpenExtension.some a, ha⟩

omit [FirstCountableTopology S] in
/-- The closed pieces are invariant, so the two restriction maps detect continuity. -/
theorem tag_group [Nonempty X] [CompactOpenHomeoGroup X] [CompactOpenHomeoGroup S] :
    CompactOpenHomeoGroup W := by
  have := HomeoGroups.openExtension_compactOpenHomeoGroup_iff.mpr
    (inferInstance : CompactOpenHomeoGroup X)
  refine Tag.closed_cover (isClosedEmbedding_inl isClosed_singleton_point)
    (isClosedEmbedding_inr isClosed_singleton) WedgeAt.range_inl_union_range_inr preserve ?_
  intro e z
  constructor
  · rintro ⟨a, ha⟩
    simpa only [ha, Homeomorph.symm_apply_apply] using preserve_right e.symm a
  rintro ⟨a, rfl⟩
  exact preserve_right e a

omit [FirstCountableTopology S] in
/-- A cozero set disjoint from the punctured attached space must miss the
glued point and hence the entire open extension. -/
theorem tag_not_cozero [Nonempty X] [PreconnectedSpace S] [PerfectlyNormalSpace S]
    [Nontrivial S] : ¬ CozeroComplementedSpace W := by
  have hu : IsCozero ({s}ᶜ : Set S) := by
    unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal isClosed_singleton
  intro h
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_retractLeft)
  have hn : glue ∉ V := by
    intro hg
    have he : ({s} : Set S) = inl ⁻¹' V := by
      ext a
      constructor
      · rintro rfl
        simpa using hg
      intro ha
      by_contra hne
      exact disjoint_left.mp hd (by simpa using hne) ha
    have : HasIsolatedPoint S := ⟨s, he.symm ▸ hv.isOpen.preimage WedgeAt.continuous_inl⟩
    exact not_subsingleton S PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hc.inter_open_nonempty _ old_embedding.isOpen_range
    ⟨_, mem_range_self x⟩
  have ha' : old a ∈ V := ha.resolve_left (by simp [old])
  obtain ⟨f, hf, he⟩ := hv
  have eq := ((specializes_point (OpenExtension.some a)).map
    (hf.comp WedgeAt.continuous_inr)).eq
  apply (Set.ext_iff.mp he _).mp _ ha'
  exact eq.trans ((Set.ext_iff.mp he _).mpr (by simpa using hn))

end TopologyByExample.IndependentProjection.Bottom
