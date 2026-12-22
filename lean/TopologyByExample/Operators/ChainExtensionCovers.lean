/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ChainExtension
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Covering and separation properties of the chain extension

An open set containing the attachment point of a chain contains the chain. Inverse images
under the collapse therefore turn a refinement on the original space into a refinement on
the extension, and continuous real functions are constant along each chain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

universe u

namespace TopologyByExample.ChainExtension

open Space

variable {X : Type u} [TopologicalSpace X] {d : ℕ → X}

/-- Restrict an open cover to the original space, refine it there and pull the refinement
back under the collapse. -/
private theorem lift_refinement {U : Set (Set (Space d))} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ)
    (h : ∀ W : Set (Set X), W = (fun u ↦ base ⁻¹' u) '' U → (∀ w ∈ W, IsOpen w) → ⋃₀ W = univ →
      ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
        (∀ x, {v : V | x ∈ v.val}.Finite) ∧ ∀ v ∈ V, ∃ w ∈ W, v ⊆ w) :
    ∃ V : Set (Set (Space d)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ z, {v : V | z ∈ v.val}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  obtain ⟨V, hv, hw, hf, hr⟩ := h _ rfl (by
    rintro _ ⟨u, hu, rfl⟩
    exact (ho u hu).preimage continuous_base) (eq_univ_of_forall fun x ↦ by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (base x) : base x ∈ ⋃₀ U)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hx⟩)
  refine ⟨(fun v ↦ retract ⁻¹' v) '' V, ?_, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_, ?_⟩
  · rintro _ ⟨v, hv', rfl⟩
    exact (hv v hv').preimage continuous_retract
  · obtain ⟨v, hv', hz⟩ := mem_sUnion.mp (hw.symm ▸ mem_univ (retract z) : retract z ∈ ⋃₀ V)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hv', hz⟩
  · apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hf (retract z)).image (fun v : V ↦ retract ⁻¹' v.val)).subset
    rintro _ ⟨⟨_, ⟨v, hv, rfl⟩⟩, hz, rfl⟩
    exact ⟨⟨v, hv⟩, hz, rfl⟩
  · rintro _ ⟨v, hv', rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hr v hv'
    exact ⟨u, hu, fun z hz ↦ mem_of_retract (ho u hu) (hs hz)⟩

/-- Metacompactness is preserved and reflected. -/
theorem metacompact_iff : MetacompactSpace (ChainExtension X) ↔ MetacompactSpace X :=
  iff_of_sequences (P := fun T _ ↦ MetacompactSpace T) fun d ↦
    ⟨fun _ ↦ (isClosedEmbedding_base (d := d)).metacompactSpace, fun h ↦ ⟨fun _ ho hc ↦
      lift_refinement ho hc fun W _ ↦ h.pointFinite_refinement W⟩⟩

/-- Countable metacompactness is preserved and reflected. -/
theorem countablyMetacompact_iff :
    CountablyMetacompactSpace (ChainExtension X) ↔ CountablyMetacompactSpace X :=
  iff_of_sequences (P := fun T _ ↦ CountablyMetacompactSpace T) fun d ↦
    ⟨fun _ ↦ (isClosedEmbedding_base (d := d)).countablyMetacompactSpace, fun h ↦ ⟨fun _ hu ho hc ↦
      lift_refinement ho hc fun W he ↦ h.pointFinite_refinement W (he ▸ hu.image _)⟩⟩

/-- An open cover of an inverse image under the collapse covers it as soon as it covers the
original points in it. -/
private theorem compact_preimage {K : Set X} (hk : IsCompact K) :
    IsCompact ((retract : Space d → X) ⁻¹' K) := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  have h : base '' K ⊆ (retract : Space d → X) ⁻¹' K := by
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  obtain ⟨F, hf⟩ := (hk.image continuous_base).elim_finite_subcover U ho (h.trans hcov)
  exact ⟨F, fun z hz ↦ mem_of_retract (isOpen_biUnion fun i _ ↦ ho i)
    (hf (mem_image_of_mem _ hz))⟩

/-- Compactness is preserved and reflected. -/
theorem compact_iff : CompactSpace (ChainExtension X) ↔ CompactSpace X :=
  iff_of_sequences (P := fun T _ ↦ CompactSpace T) fun d ↦
    ⟨fun _ ↦ (isClosedEmbedding_base (d := d)).compactSpace, fun _ ↦
      isCompact_univ_iff.mp (compact_preimage (X := X) isCompact_univ)⟩

/-- σ-compactness is preserved and reflected. -/
theorem sigmaCompact_iff : SigmaCompactSpace (ChainExtension X) ↔ SigmaCompactSpace X := by
  refine iff_of_sequences (P := fun T _ ↦ SigmaCompactSpace T) fun d ↦
    ⟨fun _ ↦ (isClosedEmbedding_base (d := d)).sigmaCompactSpace, fun _ ↦ ⟨⟨fun n ↦
      retract ⁻¹' compactCovering X n,
      fun n ↦ compact_preimage (isCompact_compactCovering X n), ?_⟩⟩⟩
  rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ]

/-- The Lindelöf property is preserved and reflected. -/
theorem lindelof_iff : LindelofSpace (ChainExtension X) ↔ LindelofSpace X := by
  refine iff_of_sequences (P := fun T _ ↦ LindelofSpace T) fun d ↦
    ⟨fun _ ↦ LindelofSpace.of_continuous_surjective continuous_retract fun x ↦
      ⟨(base x : Space d), rfl⟩, fun _ ↦ ?_⟩
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U ho hc
  obtain ⟨T, ht, hT⟩ := (isLindelof_range (continuous_base (d := d))).elim_countable_subcover
    U ho ((subset_univ _).trans hc)
  exact ⟨T, ht, fun z _ ↦ mem_of_retract (isOpen_biUnion fun i _ ↦ ho i)
    (hT (mem_range_self (retract z)))⟩

/-- A continuous real function takes the same value along a chain as at its attachment point. -/
private theorem apply_base_retract (f : C(Space d, ℝ)) (z : Space d) :
    f (base (retract z)) = f z :=
  ((specializes_retract z).map f.continuous).eq.symm

/-- Pseudocompactness is preserved and reflected. -/
theorem pseudocompact_iff : PseudocompactSpace (ChainExtension X) ↔ PseudocompactSpace X := by
  refine iff_of_sequences (P := fun T _ ↦ PseudocompactSpace T) fun d ↦
    ⟨fun h ↦ ⟨fun f ↦ ?_⟩, fun h ↦ ⟨fun f ↦ ?_⟩⟩
  · have hf := h.bddAbove_and_bddBelow_range (f.comp ⟨retract, continuous_retract (d := d)⟩)
    have hs : range f ⊆ range (f.comp ⟨retract, continuous_retract (d := d)⟩) := by
      rintro _ ⟨x, rfl⟩
      exact ⟨base x, rfl⟩
    exact ⟨hf.1.mono hs, hf.2.mono hs⟩
  · have hf := h.bddAbove_and_bddBelow_range (f.comp ⟨base, continuous_base⟩)
    have hs : range f ⊆ range (f.comp ⟨base, continuous_base⟩) := by
      rintro _ ⟨z, rfl⟩
      exact ⟨retract z, apply_base_retract f z⟩
    exact ⟨hf.1.mono hs, hf.2.mono hs⟩

/-- Arbitrary intersections of open sets are open in the extension exactly when they are
in the original space. -/
theorem alexandrovDiscrete_iff : AlexandrovDiscrete (ChainExtension X) ↔ AlexandrovDiscrete X := by
  refine iff_of_sequences (P := fun T _ ↦ AlexandrovDiscrete T) fun d ↦
    ⟨fun _ ↦ (isClosedEmbedding_base (d := d)).isInducing.alexandrovDiscrete, fun _ ↦
      ⟨fun S h ↦ ⟨?_, fun n i j hij hi ↦ ?_, fun n hn i ↦ ?_⟩⟩⟩
  · rw [preimage_sInter]
    exact isOpen_iInter₂ fun s hs ↦ (h s hs).1
  · exact mem_sInter.mpr fun s hs ↦ (h s hs).2.1 n i j hij (mem_sInter.mp hi s hs)
  · exact mem_sInter.mpr fun s hs ↦ (h s hs).2.2 n (mem_sInter.mp hn s hs) i

/-- Compact neighbourhoods lift over the original space, and the chain points have finite
open neighbourhoods. -/
theorem locallyCompact_iff : LocallyCompactSpace (ChainExtension X) ↔ LocallyCompactSpace X := by
  refine iff_of_sequences (P := fun T _ ↦ LocallyCompactSpace T) fun d ↦
    ⟨fun _ ↦ (isClosedEmbedding_base (d := d)).locallyCompactSpace, fun _ ↦ ⟨fun z U hU ↦ ?_⟩⟩
  obtain ⟨V, hv, ho, hz⟩ := mem_nhds_iff.mp hU
  cases z with
  | base x =>
    obtain ⟨K, hk, hsub, hc⟩ := LocallyCompactSpace.local_compact_nhds x _ (ho.1.mem_nhds hz)
    exact ⟨_, continuous_retract.continuousAt.preimage_mem_nhds hk,
      fun p hp ↦ hv (mem_of_retract ho (hsub hp)), compact_preimage hc⟩
  | node n i =>
    exact ⟨_, (open_tail n i).mem_nhds ⟨i, mem_Ici.mpr le_rfl, rfl⟩,
      fun _ h ↦ hv ((specializes_node.mpr h).mem_open ho hz),
      ((toFinite (Ici i)).image (node n)).isCompact⟩

/-- Every irreducible closed set of the extension has a generic point exactly when this holds
in the original space. -/
theorem quasiSober_iff : QuasiSober (ChainExtension X) ↔ QuasiSober X := by
  refine iff_of_sequences (P := fun T _ ↦ QuasiSober T) fun d ↦
    ⟨fun _ ↦ (isClosedEmbedding_base (d := d)).quasiSober, fun _ ↦ ⟨fun {F} hi hc ↦ ?_⟩⟩
  by_cases h : ∃ n i, node n i ∈ F
  · obtain ⟨n, i, hiF⟩ := h
    obtain ⟨j, hj, hm⟩ := (toFinite (node n ⁻¹' F)).exists_maximal ⟨i, hiF⟩
    have hs := subset_closure_inter_of_isPreirreducible_of_isOpen hi.2 (open_tail n j)
      ⟨_, hj, j, mem_Ici.mpr le_rfl, rfl⟩
    refine ⟨node n j, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hj) hc)
      (hs.trans (closure_mono ?_))⟩
    rintro _ ⟨hk, k, hjk, rfl⟩
    exact congrArg (node n) (le_antisymm (hm hk hjk) hjk)
  have hf : EqOn (fun p ↦ base (retract p)) id F := by
    rintro (x | ⟨n, i⟩) hx
    · rfl
    exact (h ⟨n, i, hx⟩).elim
  have hr := hi.image retract continuous_retract.continuousOn
  obtain ⟨x, hx⟩ := QuasiSober.sober hr.closure isClosed_closure
  have hg := hx.image (continuous_base (d := d))
  rw [closure_image_closure continuous_base, image_image, hf.image_eq_self,
    hc.closure_eq] at hg
  exact ⟨base x, hg⟩

private theorem preconnected_preimage {S : Set X} (h : IsPreconnected S) :
    IsPreconnected ((retract : Space d → X) ⁻¹' S) := by
  apply isPreconnected_closed_iff.mpr
  rintro A B ha hb hcov ⟨a, has, ha'⟩ ⟨b, hbs, hb'⟩
  obtain ⟨x, hx, hxa, hxb⟩ := isPreconnected_closed_iff.mp h _ _
    (ha.preimage continuous_base) (hb.preimage continuous_base)
    (fun x hx ↦ hcov (show base x ∈ retract ⁻¹' S from hx))
    ⟨retract a, has, (specializes_retract a).mem_closed ha ha'⟩
    ⟨retract b, hbs, (specializes_retract b).mem_closed hb hb'⟩
  exact ⟨base x, hx, hxa, hxb⟩

/-- Local connectedness is preserved. -/
theorem locallyConnected [LocallyConnectedSpace X] :
    LocallyConnectedSpace (ChainExtension X) := by
  refine induction (P := fun T _ ↦ LocallyConnectedSpace T) (fun d _ ↦ ?_) fun _ ↦ inferInstance
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z U hU
  obtain ⟨W, hWU, hW, hz⟩ := mem_nhds_iff.mp hU
  cases z with
  | base x =>
    obtain ⟨S, hSW, ho, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace X) x _ (hW.1.mem_nhds hz)
    exact ⟨retract ⁻¹' S, (ho.preimage continuous_retract).mem_nhds hx,
      preconnected_preimage hc.isPreconnected, fun a ha ↦ hWU (mem_of_retract hW (hSW ha))⟩
  | node n i =>
    have hi : node n i ∈ (node n : Fin (2 * n + 1) → Space d) '' Ici i :=
      ⟨i, mem_Ici.mpr le_rfl, rfl⟩
    refine ⟨_, (open_tail n i).mem_nhds hi, isPreconnected_closed_iff.mpr ?_,
      fun _ h ↦ hWU ((specializes_node.mpr h).mem_open hW hz)⟩
    rintro A B ha hb _ ⟨a, ha', haA⟩ ⟨b, hb', hbB⟩
    exact ⟨node n i, hi, (specializes_node.mpr ha').mem_closed ha haA,
      (specializes_node.mpr hb').mem_closed hb hbB⟩

/-- The extension of a separable space is a Baire space, since the isolated tops of the chains
belong to every dense set. -/
theorem baire [SeparableSpace X] : BaireSpace (ChainExtension X) := by
  refine induction (P := fun T _ ↦ BaireSpace T) (fun d hd ↦ ?_) fun h ↦ ?_
  · refine ⟨fun _ _ hD ↦ dense_iff_inter_open.mpr fun U ho hu ↦ ?_⟩
    obtain ⟨n, hn⟩ := exists_top_mem hd.1 ho hu
    exact ⟨_, hn, mem_iInter.mpr fun i ↦ (hD i).mem_of_isOpen_singleton (isOpen_top n)⟩
  · have : IsEmpty X := not_nonempty_iff.mp fun _ ↦ h (exists_exhausting X)
    infer_instance

/-- The extension of a separable space has a countable π-base of isolated points. -/
theorem countablePiWeight [SeparableSpace X] : CountablePiWeight (ChainExtension X) := by
  refine induction (P := fun T _ ↦ CountablePiWeight T) (fun d hd ↦ ?_) fun h ↦ ?_
  · apply CountablePiWeight.of_isolated (countable_range fun n ↦ (node n ⊤ : Space d))
    intro U ho hu
    obtain ⟨n, hn⟩ := exists_top_mem hd.1 ho hu
    exact ⟨_, mem_range_self n, hn, isOpen_top n⟩
  · have : IsEmpty X := not_nonempty_iff.mp fun _ ↦ h (exists_exhausting X)
    exact CountablePiWeight.of_isolated countable_empty fun _ _ ⟨x, _⟩ ↦ isEmptyElim x

/-- A free ultrafilter converges to at most one point, which belongs to the original space.
Hence any two compact subsets of the extension of a Hausdorff space have compact
intersection. -/
theorem coherent [T2Space X] : CoherentSpace (ChainExtension X) := by
  refine induction (P := fun T _ ↦ CoherentSpace T) (fun d _ ↦ ?_) fun _ ↦
    ⟨fun _ _ hk _ hl _ ↦ hk.inter hl⟩
  refine ⟨fun K L hk _ hl _ ↦ isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_⟩
  by_cases hp : ∃ p, f = pure p
  · obtain ⟨p, rfl⟩ := hp
    exact ⟨p, hf, pure_le_nhds _⟩
  have orig (a : Space d) (ha : f.toFilter ≤ 𝓝 a) : ∃ x, a = base x := by
    cases a with
    | base x => exact ⟨x, rfl⟩
    | node n i =>
      have ht := ha ((open_tail n i).mem_nhds ⟨i, mem_Ici.mpr le_rfl, rfl⟩)
      obtain ⟨p, _, he⟩ := Ultrafilter.eq_pure_of_finite_mem ((toFinite (Ici i)).image _) ht
      exact (hp ⟨p, he⟩).elim
  obtain ⟨a, ha, hfa⟩ := hk.ultrafilter_le_nhds' f (mem_of_superset hf inter_subset_left)
  obtain ⟨b, hb, hfb⟩ := hl.ultrafilter_le_nhds' f (mem_of_superset hf inter_subset_right)
  obtain ⟨x, rfl⟩ := orig a hfa
  obtain ⟨y, rfl⟩ := orig b hfb
  have he : x = y := tendsto_nhds_unique ((continuous_retract.tendsto (base x)).mono_left hfa)
    ((continuous_retract.tendsto (base y)).mono_left hfb)
  subst y
  exact ⟨_, ⟨ha, hb⟩, hfa⟩

end TopologyByExample.ChainExtension
