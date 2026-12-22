/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ChainExtension
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DimensionSmallClasses
public import TopologyByExample.Theorems.OmegaGroupableImages
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DimensionPairs

/-!
# Cut points, cozero sets and countable subcovers of the chain extension

Removing the attachment point of a chain separates the chain from the rest of the space, so
the chain extension of a connected `T₁` space has a cut point. The isolated top of a chain
detects any cozero complement at its attachment point. Finite and compact sets lie in an open
set as soon as their images under the collapse do, so the selection properties for
ω-covers and `k`-covers agree on the two spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

universe u

namespace TopologyByExample.ChainExtension

open Space

variable {X : Type u} [TopologicalSpace X] {d : ℕ → X}

/-! ### Cut points -/

/-- A continuous map to a discrete space is constant along the collapse. -/
theorem preconnected [PreconnectedSpace X] : PreconnectedSpace (Space d) := by
  refine preconnectedSpace_of_forall_constant fun f hf x y ↦ ?_
  have hr (z : Space d) : f z = f (base (retract z)) := ((specializes_retract z).map hf).eq
  rw [hr x, hr y]
  exact (hf.comp continuous_base).isConst_of_preconnectedSpace _ _

/-- Removing the first attachment point splits off its chain. -/
theorem hasCutPoint_space [PreconnectedSpace X] [T1Space X] : HasCutPoint (Space d) where
  toPreconnectedSpace := preconnected
  exists_point := by
    refine ⟨base (d 0), fun h ↦ ?_⟩
    let A : Set (Space d) := range (node 0)
    let B : Set (Space d) := {z | z ≠ base (d 0) ∧ z ∉ A}
    have hA : IsOpen A := by
      have h := open_tail (d := d) 0 0
      rwa [show Ici (0 : Fin (2 * 0 + 1)) = univ from eq_univ_of_forall fun i ↦ Fin.zero_le i,
        image_univ] at h
    have hB : IsOpen B := by
      refine ⟨?_, ?_, ?_⟩
      · convert (isOpen_compl_singleton : IsOpen ({d 0}ᶜ : Set X)) using 1
        ext x
        simp [A, B]
      · rintro n i j - ⟨-, hi⟩
        refine ⟨nofun, ?_⟩
        rintro ⟨k, hk⟩
        cases hk
        exact hi ⟨i, rfl⟩
      · rintro n ⟨hn, -⟩ i
        refine ⟨nofun, ?_⟩
        rintro ⟨k, hk⟩
        cases hk
        exact hn rfl
    obtain ⟨z, -, hz, hz'⟩ := h A B hA hB
      (fun z hz ↦ (em (z ∈ A)).imp_right fun hn ↦ ⟨hz, hn⟩)
      ⟨node 0 0, nofun, 0, rfl⟩
      ⟨node 1 0, nofun, nofun, by rintro ⟨k, hk⟩; cases hk⟩
    exact hz'.2 hz

/-- The chain extension of a nonempty connected separable `T₁` space has a cut point. -/
theorem hasCutPoint [PreconnectedSpace X] [SeparableSpace X] [T1Space X] [Nonempty X] :
    HasCutPoint (ChainExtension X) :=
  induction (P := fun T _ ↦ HasCutPoint T) (fun _ _ ↦ hasCutPoint_space)
    fun h ↦ (h (exists_exhausting X)).elim

/-! ### Cozero complements -/

/-- An attachment point which is a non-isolated zero set prevents cozero complementation. -/
theorem not_cozeroComplemented_space (hz : ZeroSets.IsZeroSet {d 0}) (ho : ¬IsOpen {d 0}) :
    ¬CozeroComplementedSpace (Space d) := by
  intro h
  have hu : IsCozero ({d 0}ᶜ : Set X) := by rwa [IsCozero, compl_compl]
  obtain ⟨V, ⟨f, hf, he⟩, hd, hc⟩ := h.out _ (hu.preimage (continuous_retract (d := d)))
  obtain ⟨_, rfl, ht⟩ := hc.inter_open_nonempty _ (isOpen_top 0) (singleton_nonempty _)
  have hv : IsOpen V := by
    rw [← isClosed_compl_iff, ← he]
    exact isClosed_singleton.preimage hf
  have hb : base (d 0) ∈ V := by
    by_contra hn
    have h0 : f (base (d 0)) = 0 := (Set.ext_iff.mp he _).mpr hn
    have hs : f (node 0 ⊤) = f (base (d 0)) := ((specializes_retract (node 0 ⊤)).map hf).eq
    have ht' : node 0 ⊤ ∉ V := (Set.ext_iff.mp he _).mp (hs.trans h0)
    exact ht.elim (fun h ↦ h rfl) ht'
  apply ho
  convert hv.preimage (continuous_base (d := d)) using 1
  ext x
  refine ⟨fun h ↦ (mem_singleton_iff.mp h) ▸ hb, fun hx ↦ ?_⟩
  by_contra hn
  exact disjoint_left.mp hd (show base x ∈ retract ⁻¹' {d 0}ᶜ from hn) hx

/-- The chain extension of a connected separable perfectly normal `T₁` space with at least two
points is not cozero complemented. -/
theorem not_cozeroComplemented [PreconnectedSpace X] [SeparableSpace X] [T1Space X]
    [PerfectlyNormalSpace X] [Nontrivial X] : ¬CozeroComplementedSpace (ChainExtension X) := by
  refine induction (P := fun T _ ↦ ¬CozeroComplementedSpace T) (fun d _ ↦ ?_)
    fun h ↦ (h (exists_exhausting X)).elim
  refine not_cozeroComplemented_space (isZeroSet_of_closed_perfectlyNormal isClosed_singleton) ?_
  intro ho
  obtain ⟨y, hy⟩ := exists_ne (d 0)
  have h := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty (d 0))
  exact hy (mem_singleton_iff.mp (h ▸ mem_univ y))

/-! ### Countable subcovers -/

private theorem retract_trace {u : Set (Space d)} (ho : IsOpen u) :
    (retract : Space d → X) ⁻¹' ((base : X → Space d) ⁻¹' u) ⊆ u :=
  fun _ h ↦ mem_of_retract ho h

private theorem trace_ne_univ {u : Set (Space d)} (ho : IsOpen u) (hu : u ≠ univ) :
    (base : X → Space d) ⁻¹' u ≠ univ := fun h ↦
  hu (eq_univ_of_univ_subset fun z _ ↦ retract_trace ho (h.symm ▸ mem_univ (retract z)))

/-- `k`-covers have countable subcovers in the extension exactly when they do in the
original space. -/
theorem kLindelof_iff :
    CoverGames.CountableSubcover .compact (ChainExtension X) ↔
      CoverGames.CountableSubcover .compact X := by
  classical
  refine iff_of_sequences (P := fun T _ ↦ CoverGames.CountableSubcover .compact T) fun d ↦
    ⟨fun h ↦ ⟨fun U hU ↦ ?_⟩, fun h ↦ ⟨fun U hU ↦ ?_⟩⟩
  · obtain ⟨hn, ho, hu, hc⟩ := hU
    obtain ⟨V, hV, hv, hw⟩ := h.out ((fun u ↦ (retract : Space d → X) ⁻¹' u) '' U)
      ⟨hn.image _, by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage continuous_retract, by
        rintro hk ⟨u, hu', he⟩
        apply hu hk
        convert hu'
        exact (congrArg (fun s ↦ (base : X → Space d) ⁻¹' s) he).symm, fun s hs ↦ by
        obtain ⟨u, hu, hs'⟩ := hc (retract '' s)
          (IsCompact.image (show IsCompact s from hs) continuous_retract)
        exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mp hs'⟩⟩
    refine ⟨(fun u ↦ (base : X → Space d) ⁻¹' u) '' V, ?_, hv.image _, fun s hs ↦ ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨u, hu, rfl⟩ := hV hv
      exact hu
    · obtain ⟨v, hv, hs'⟩ := hw (base '' s)
        (IsCompact.image (show IsCompact s from hs) continuous_base)
      exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mp hs'⟩
  · obtain ⟨hn, ho, hu, hc⟩ := hU
    obtain ⟨V, hV, hv, hw⟩ := h.out ((fun u ↦ (base : X → Space d) ⁻¹' u) '' U)
      ⟨hn.image _, by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage continuous_base, by
        rintro hk ⟨u, hu', he⟩
        exact trace_ne_univ (ho u hu') (fun h ↦ hu hk (h ▸ hu')) he, fun s hs ↦ by
        obtain ⟨u, hu, hs'⟩ := hc (base '' s)
          (IsCompact.image (show IsCompact s from hs) continuous_base)
        exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mp hs'⟩⟩
    choose! g hg using fun v (hv' : v ∈ V) ↦ hV hv'
    refine ⟨g '' V, ?_, hv.image _, fun s hs ↦ ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      exact (hg v hv).1
    · obtain ⟨v, hv, hs'⟩ := hw (retract '' s)
        (IsCompact.image (show IsCompact s from hs) continuous_retract)
      refine ⟨_, mem_image_of_mem _ hv, fun z hz ↦ mem_of_retract (ho _ (hg v hv).1) ?_⟩
      exact (Set.ext_iff.mp (hg v hv).2 _).mpr (hs' (mem_image_of_mem _ hz))

open SelectionPrinciples

/-- Groupable ω-subcovers exist in the extension exactly when they do in the original space. -/
theorem omegaChooseGroupable_iff :
    OmegaChooseGroupable (ChainExtension X) ↔ OmegaChooseGroupable X := by
  refine iff_of_sequences (P := fun T _ ↦ OmegaChooseGroupable T) fun d ↦
    ⟨fun h U hU ↦ ?_, fun h U hU ↦ ?_⟩
  · have hn : ∀ u ∈ U, (retract : Space d → X) ⁻¹' u ≠ univ := fun u hu he ↦
      hU.1.not_univ <| (show u = univ from
        congrArg (fun s ↦ (base : X → Space d) ⁻¹' s) he) ▸ hu
    obtain ⟨V, hV, hg⟩ := h _ (omegaCovers_preimage hU continuous_retract hn)
    refine ⟨(fun v ↦ (base : X → Space d) ⁻¹' v) '' V, ?_, hg.image _ ?_ ?_ base
      fun _ _ ↦ subset_rfl⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨u, hu, rfl⟩ := hV hv
      exact hu
    · intro v hv w hw he
      obtain ⟨u, -, rfl⟩ := hV hv
      obtain ⟨t, -, rfl⟩ := hV hw
      exact congrArg (fun s ↦ (retract : Space d → X) ⁻¹' s) he
    · intro v hv
      obtain ⟨u, hu, rfl⟩ := hV hv
      exact ⟨hU.1.isOpen u hu, fun he ↦ hU.1.not_univ ((show u = univ from he) ▸ hu)⟩
  · obtain ⟨V, hV, hg⟩ := h _ (omegaCovers_preimage hU (continuous_base (d := d)) fun u hu ↦
      trace_ne_univ (hU.1.isOpen u hu) fun he ↦ hU.1.not_univ (he ▸ hu))
    choose! g hu ht using fun v (hv : v ∈ V) ↦ hV hv
    refine ⟨g '' V, ?_, hg.image g ?_ ?_ retract ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      exact hu v hv
    · intro v hv w hw he
      rw [← ht v hv, ← ht w hw, he]
    · exact fun v hv ↦ ⟨hU.1.isOpen _ (hu v hv), fun he ↦ hU.1.not_univ (he ▸ hu v hv)⟩
    · intro v hv z hz
      refine mem_of_retract (hU.1.isOpen _ (hu v hv)) ?_
      exact (Set.ext_iff.mp (ht v hv) _).mpr hz

/-! ### Dimension -/

private theorem countableDimensional_of_countable {Y : Type*} [TopologicalSpace Y] [Countable Y] :
    CountableDimensionalSpace Y := by
  cases isEmpty_or_nonempty Y with
  | inl h => exact ⟨fun _ ↦ ∅, eq_univ_of_forall isEmptyElim, fun _ ↦ inferInstance⟩
  | inr h =>
    obtain ⟨f, hf⟩ := exists_surjective_nat Y
    refine ⟨fun n ↦ {f n}, eq_univ_of_forall fun y ↦ ?_, fun _ ↦ inferInstance⟩
    obtain ⟨n, rfl⟩ := hf y
    exact mem_iUnion.mpr ⟨n, rfl⟩

/-- A space is a countable union of zero-dimensional subspaces exactly when its chain extension
is. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (ChainExtension X) ↔ CountableDimensionalSpace X := by
  refine iff_of_sequences (P := fun T _ ↦ CountableDimensionalSpace T) fun d ↦
    ⟨fun _ ↦ .of_isInducing (isClosedEmbedding_base (d := d)).isInducing, fun h ↦ ?_⟩
  have hc : Countable ↥(range (base : X → Space d))ᶜ := by
    refine (countable_range fun p : Σ n : ℕ, Fin (2 * n + 1) ↦
      (node p.1 p.2 : Space d)).mono fun z hz ↦ ?_
    cases z with
    | base x => exact (hz (mem_range_self x)).elim
    | node n i => exact ⟨⟨n, i⟩, rfl⟩
  refine .of_cover (fun n ↦ Nat.casesOn n (range (base : X → Space d)) fun _ ↦ (range base)ᶜ)
    (fun z _ ↦ mem_iUnion.mpr ?_) fun n ↦ ?_
  · by_cases hz : z ∈ range (base : X → Space d)
    · exact ⟨0, hz⟩
    · exact ⟨1, hz⟩
  · cases n with
    | zero => exact (Homeomorph.countableDimensionalSpace_iff
        (isClosedEmbedding_base (d := d)).isEmbedding.toHomeomorph).mp h
    | succ _ => exact countableDimensional_of_countable

end TopologyByExample.ChainExtension
