/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Spaces.General.Bundle28
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle09
public import TopologyByExample.Theorems.Connectedness.Bundle13
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle22
import all TopologyByExample.Theorems.General.Bundle22
public import TopologyByExample.Theorems.General.Bundle25
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle04
import TopologyByExample.Theorems.Separation.Bundle05

/-!
# `TopologyByExample.Theorems.Separation.Bundle06`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AttachedNormal
section _Consolidated_001

/-!
# Covering properties of spaces with attached lines

Choose disjoint neighbourhoods first on the base and then on each fibre,
prescribing membership of zero to agree with the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

/-- The projection retracts the space with attached lines onto the zero section. -/
theorem metacompact [CountablyMetacompactSpace (AttachedLines X)] :
    CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_retract continuous_zeroSection continuous_base fun _ ↦ rfl

private theorem trace_open (U : X → Set ℝ) (ho : ∀ x, IsOpen (U x))
    {A : Set X} (ha : IsOpen A) (he : ∀ x, 0 ∈ U x ↔ x ∈ A) :
    IsOpen {p : AttachedLines X | p.height ∈ U p.base} := by
  refine (isOpen_sup (t₁ := coinduced zeroSection inferInstance)
    (t₂ := ⨆ x : X, coinduced (line x) inferInstance)).mpr ⟨isOpen_coinduced.mpr ?_,
      isOpen_iSup_iff.mpr fun x ↦ isOpen_coinduced.mpr (ho x)⟩
  change IsOpen {x : X | 0 ∈ U x}
  rwa [show {x : X | 0 ∈ U x} = A from Set.ext he]

private theorem adjust {a u : Set ℝ} (ha : a ⊆ u) (hu : IsOpen u) (P : Prop)
    (hp : 0 ∈ a ↔ P) : ∃ w ⊆ u, IsOpen w ∧ a ⊆ w ∧ (0 ∈ w ↔ P) := by
  by_cases h : P
  · exact ⟨u, Subset.rfl, hu, ha, iff_of_true (ha (hp.mpr h)) h⟩
  · exact ⟨u \ {0}, sdiff_subset, hu.sdiff isClosed_singleton,
      fun t ht ↦ ⟨ha ht, fun he ↦ h (hp.mp ((mem_singleton_iff.mp he) ▸ ht))⟩,
      iff_of_false (fun hh ↦ hh.2 rfl) h⟩

private theorem prescribed {a b : Set ℝ} (ha : IsClosed a) (hb : IsClosed b) (hd : Disjoint a b)
    {P Q : Prop} (hp : 0 ∈ a → P) (hq : 0 ∈ b → Q) (hpq : P → Q → False) :
    ∃ u v : Set ℝ, IsOpen u ∧ IsOpen v ∧ a ⊆ u ∧ b ⊆ v ∧ Disjoint u v ∧
      (0 ∈ u ↔ P) ∧ (0 ∈ v ↔ Q) := by
  let c (p : Prop) := {x : ℝ | x = 0 ∧ p}
  have hc (p) : IsClosed (c p) :=
    (Set.finite_singleton (0 : ℝ)).subset (show c p ⊆ {0} from fun _ h ↦ h.1) |>.isClosed
  have h : Disjoint (a ∪ c P) (b ∪ c Q) := by
    apply disjoint_left.mpr
    rintro t (hat | ⟨rfl, hpt⟩) (hbt | ⟨ht, hqt⟩)
    · exact disjoint_left.mp hd hat hbt
    · exact hpq (hp (ht ▸ hat)) hqt
    · exact hpq hpt (hq hbt)
    · exact hpq hpt hqt
  obtain ⟨u, v, hu, hv, au, bv, duv⟩ := normal_separation (ha.union (hc P)) (hb.union (hc Q)) h
  obtain ⟨s, hs, os, as', ps⟩ := adjust au hu P
    ⟨fun h ↦ h.elim hp And.right, fun h ↦ .inr ⟨rfl, h⟩⟩
  obtain ⟨t, ht, ot, bt, qt⟩ := adjust bv hv Q
    ⟨fun h ↦ h.elim hq And.right, fun h ↦ .inr ⟨rfl, h⟩⟩
  exact ⟨s, t, os, ot, subset_union_left.trans as', subset_union_left.trans bt,
    duv.mono hs ht, ps, qt⟩

/-- Attaching a line at every point of a normal space preserves normality. -/
theorem normal [NormalSpace X] : NormalSpace (AttachedLines X) := by
  constructor
  intro A B ha hb hd
  obtain ⟨s, t, hs, ht, has, hbt, dst⟩ := normal_separation
    (ha.preimage continuous_zeroSection) (hb.preimage continuous_zeroSection)
    (hd.preimage zeroSection)
  choose u v hu hv au bv duv pu qv using fun x ↦ prescribed (ha.preimage (continuous_line x))
    (hb.preimage (continuous_line x)) (hd.preimage (line x))
    (P := x ∈ s) (Q := x ∈ t) (fun h ↦ has (a := x) h) (fun h ↦ hbt (a := x) h)
    (fun h h' ↦ disjoint_left.mp dst h h')
  exact ⟨_, _, trace_open u hu hs pu, trace_open v hv ht qv, fun p h ↦ au p.base h,
    fun p h ↦ bv p.base h, disjoint_left.mpr fun {p} h h' ↦ disjoint_left.mp (duv p.base) h h'⟩

end TopologyByExample.AttachedLines

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
section _Consolidated_002

/-!
# Cardinality and weight of countably compact perfectly normal spaces

A countably compact perfectly normal space is first countable and has the countable chain
condition. If it is T₀, hence Hausdorff, the Hajnal–Juhász inequality for first countable
spaces with the countable chain condition bounds its cardinality by the continuum, and the
union of countable neighbourhood bases is then a base of cardinality at most the continuum.

Without a separation axiom the cardinality is unbounded, since points may be duplicated
freely. The weight bound survives: the separation quotient is T₀, countably compact and
perfectly normal, and its bases pull back to bases of the space.

## Main statements

* `mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace`: the cardinality bound
  for T₀ spaces.
* `weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace`: the weight bound,
  with no separation axiom.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A countably compact perfectly normal T₀ space has cardinality at most the continuum.
Such a space is Hausdorff, and the T₀ hypothesis cannot be dropped: an indiscrete space of
any cardinality is countably compact and perfectly normal. -/
theorem mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace [T0Space X]
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] : #X ≤ 𝔠 :=
  have : T6Space X := {}
  have : FirstCountableTopology X :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable fun _ hS hd ↦
    countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace hS hd

/-- A countably compact perfectly normal space has a base of cardinality at most the
continuum. No separation axiom is assumed. -/
theorem weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
    [CountablyCompactSpace X] [PerfectlyNormalSpace X] : WeightAtMostContinuum X := by
  have : FirstCountableTopology (SeparationQuotient X) :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have : WeightAtMostContinuum (SeparationQuotient X) :=
    firstCountable_cardAtMostContinuum_weightAtMostContinuum
      mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  exact SeparationQuotient.weightAtMostContinuum_of_weightAtMostContinuum

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.KCSquareBridge
section _Consolidated_003

/-!
# The doubled root of the bridge tree has KC square

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace DoubledBridgePoint

open BiconnectedBridge BiconnectedBridgeTree UltrafilterCorkscrew

attribute [local instance] BridgeProfiles.Point.t2Space

private abbrev r : BridgeProfiles.Point := .base ()

private theorem cut_bridge {K : Set Space} (hk : IsCompact K) : IsClosed (K \ {neg}) := by
  have : AnticompactSpace UltrafilterNat :=
    (Homeomorph.anticompactSpace_iff spMap).mp SingleUltrafilter.anticompactSpace
  let g : Space → UltrafilterNat := fun x ↦ x.val.2
  have hg : Continuous g := continuous_snd.comp continuous_subtypeVal
  have hf := AnticompactSpace.finite_of_isCompact _ (hk.image hg)
  have he : K \ {neg} = K ∩ g ⁻¹' ((g '' K) \ {.infty}) := by
    ext x
    constructor
    · rintro ⟨hx,hn⟩
      exact ⟨hx,⟨x,hx,rfl⟩,fun h ↦ hn (Subtype.ext (Prod.ext (x.property h) h))⟩
    · rintro ⟨hx,_,hn⟩
      exact ⟨hx,fun h ↦ hn (congrArg g (show x = neg from h))⟩
  rw [he]
  exact hk.isClosed.inter ((hf.sdiff (t := {UltrafilterNat.infty})).isClosed.preimage hg)

private theorem cut_root {K : Set BridgeProfiles.Point} (hk : IsCompact K) :
    IsClosed (K \ {r}) := by
  refine BiconnectedBridgeTree.isClosed_iff.mpr ⟨(Set.toFinite _).isClosed, fun w ↦ ?_⟩
  rw [preimage_sdiff]
  by_cases hw : w = r
  · subst w
    have he : copy r ⁻¹' {r} = {neg} := by
      ext x
      change copy r x = r ↔ x = neg
      exact ⟨fun h ↦ injective_copy_base () (h.trans (copy_neg r).symm),
        fun h ↦ h.symm ▸ copy_neg r⟩
    rw [he]
    exact cut_bridge ((isClosedEmbedding_copy_base ()).isCompact_preimage hk)
  · have he : copy w ⁻¹' {r} = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x
      change copy w x ≠ r
      rcases bridge_cases x with rfl|⟨n,rfl⟩|⟨u,rfl⟩
      · rwa [copy_neg]
      · rw [copy_topPt]; nofun
      · rw [copy_ord]; nofun
    rw [he,sdiff_empty]
    exact hk.isClosed.preimage (continuous_copy w)

/-- The root is isolated in each compact subspace containing it, so its two copies
do not obstruct closedness of compact diagonals. -/
theorem kcSquare : KCSquare DoubledBridgePoint := by
  apply KCSquareAttachments.of_closed_diag
  intro K hk
  let R : Set DoubledBridgePoint := {extra,original r}
  let C := (fold '' K) \ {r}
  have hc : IsClosed C := cut_root (hk.image continuous_fold)
  have hdiag : IsClosed (Function.diag '' C) := by
    have he : Function.diag '' C = (Prod.fst ⁻¹' C) ∩ diagonal _ := by
      ext ⟨x,y⟩
      constructor
      · rintro ⟨z,hz,he⟩
        cases he
        exact ⟨hz,rfl⟩
      · rintro ⟨hx,hxy⟩
        exact ⟨x,hx,Prod.ext rfl hxy⟩
    rw [he]
    exact (hc.preimage continuous_fst).inter isClosed_diagonal
  have hf {x y : DoubledBridgePoint} (h : fold x = fold y) (hn : fold x ≠ r) : x = y := by
    cases x with
    | extra => exact (hn rfl).elim
    | original a =>
      cases y with
      | extra => exact (hn h).elim
      | original b => exact congrArg original h
  have he : Function.diag '' K =
      (Prod.map fold fold ⁻¹' (Function.diag '' C)) ∪ Function.diag '' (K ∩ R) := by
    ext ⟨x,y⟩
    constructor
    · rintro ⟨z,hz,h⟩
      have hx : z = x := congrArg Prod.fst h
      have hy : z = y := congrArg Prod.snd h
      subst x y
      by_cases hr : fold z = r
      · refine Or.inr ⟨z,⟨hz,?_⟩,rfl⟩
        cases z with
        | extra => exact Or.inl rfl
        | original a => exact Or.inr (congrArg original hr)
      exact Or.inl ⟨_,⟨⟨z,hz,rfl⟩,hr⟩,rfl⟩
    · rintro (⟨_,⟨⟨z,hz,rfl⟩,hn⟩,h⟩|⟨z,hz,h⟩)
      · exact ⟨z,hz,Prod.ext (hf (congrArg Prod.fst h) hn) (hf (congrArg Prod.snd h) hn)⟩
      · exact ⟨z,hz.1,h⟩
  rw [he]
  have hfin : R.Finite := (finite_singleton _).insert _
  exact (hdiag.preimage (continuous_fold.prodMap continuous_fold)).union
    (((hfin.subset inter_subset_right).image _).isClosed)

end DoubledBridgePoint

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SigmaCompactPerfectlyNormalWeight
section _Consolidated_004

/-!
# Perfectly normal σ-compact spaces have weight at most `𝔠`

Let `X` be perfectly normal and σ-compact, covered by compact sets `K n`.

* `X` is hereditarily Lindelöf, being Lindelöf and perfectly normal.
* Each `K n` is a compact perfectly normal subspace, so it has a base `B n` of cardinality at
  most `𝔠`; being hereditarily Lindelöf as well, each of its open sets is the union of countably
  many members of `B n`.
* An open set `U` of `X` is determined by its traces on the `K n`, and each trace by a countable
  subset of `B n`. There are at most `𝔠 ^ ℵ₀ = 𝔠` such choices, so `X` has at most `𝔠` open
  sets, and the family of all open sets is a base of cardinality at most `𝔠`.

No separation axiom is used.

Main result:
`TopologyByExample.weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- A perfectly normal σ-compact space has a base of cardinality at most `𝔠`. -/
theorem weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace {X : Type}
    [TopologicalSpace X] [PerfectlyNormalSpace X] [SigmaCompactSpace X] :
    WeightAtMostContinuum X := by
  let K : ℕ → Set X := compactCovering X
  have hK : ∀ n, CompactSpace (K n) := fun n ↦
    isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
  have hW : ∀ n, WeightAtMostContinuum (K n) := fun n ↦
    weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  choose B hB hBc using fun n ↦ (hW n).out
  have hL : ∀ n, HereditarilyLindelofSpace (K n) := fun n ↦
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  -- each open set of `K n` is the union of countably many members of `B n`
  have hcode : ∀ (n : ℕ) (V : Set (K n)), ∃ t : Set (B n), t.Countable ∧
      (IsOpen V → V = ⋃ b ∈ t, b.val) := by
    intro n V
    by_cases hV : IsOpen V
    · let ι := {b : B n // b.val ⊆ V}
      obtain ⟨s, hs, hsU⟩ :=
        eq_open_union_countable (fun i : ι ↦ i.val.val) fun i ↦ (hB n).isOpen i.val.property
      refine ⟨Subtype.val '' s, hs.image _, fun _ ↦ ?_⟩
      have hV' : V = ⋃ i : ι, i.val.val := by
        refine Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun i ↦ i.property)
        obtain ⟨b, hbB, hxb, hbV⟩ := (hB n).exists_subset_of_mem_open hx hV
        exact mem_iUnion.mpr ⟨⟨⟨b, hbB⟩, hbV⟩, hxb⟩
      rw [biUnion_image, hsU]
      exact hV'
    · exact ⟨∅, countable_empty, fun h ↦ (hV h).elim⟩
  choose code hcodec hcodeV using hcode
  let Φ : {U : Set X // IsOpen U} → ∀ n, {t : Set (B n) // #t ≤ ℵ₀} := fun U n ↦
    ⟨code n (Subtype.val ⁻¹' U.val), (hcodec n _).le_aleph0⟩
  have hΦ : Function.Injective Φ := by
    intro U U' h
    have htr : ∀ n, (Subtype.val ⁻¹' U.val : Set (K n)) = Subtype.val ⁻¹' U'.val := by
      intro n
      have hn := congrArg Subtype.val (congrFun h n)
      rw [hcodeV n _ (U.property.preimage continuous_subtypeVal),
        hcodeV n _ (U'.property.preimage continuous_subtypeVal)]
      exact congrArg (fun t : Set (B n) ↦ ⋃ b ∈ t, b.val) hn
    apply Subtype.ext
    ext x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (iUnion_compactCovering X ▸ mem_univ x : x ∈ ⋃ n, K n)
    exact Set.ext_iff.mp (htr n) ⟨x, hn⟩
  have hbound : ∀ n, #{t : Set (B n) // #t ≤ ℵ₀} ≤ 𝔠 := fun n ↦
    (mk_bounded_set_le _ _).trans <| (power_le_power_right (max_le (hBc n)
      aleph0_le_continuum)).trans continuum_power_aleph0.le
  have hcard : #{U : Set X // IsOpen U} ≤ 𝔠 := by
    refine (mk_le_of_injective hΦ).trans ?_
    rw [mk_pi]
    refine (prod_le_prod _ _ hbound).trans ?_
    simp [continuum_power_aleph0]
  exact ⟨⟨{U | IsOpen U}, isTopologicalBasis_opens, hcard⟩⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.WeakSeparationPFA
section _Consolidated_005

/-!
# Sequentiality and anticompactness under PFA and the tower hypothesis

In a countably tight space with KC square all compact subspaces are Hausdorff
and countably tight. Under PFA and equality of the tower number and the continuum
these subspaces are sequential and sequentially compact. This gives sequentiality
in compactly generated spaces and anticompactness in sequentially discrete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countable tightness is hereditary. -/
theorem CountablyTightSpace.subtype [h : CountablyTightSpace X] (K : Set X) :
    CountablyTightSpace K := by
  refine ⟨fun A x hx ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at hx
  obtain ⟨B, hB, hc, hb⟩ := h.out (Subtype.val '' A) x.val hx
  refine ⟨Subtype.val ⁻¹' B, (preimage_mono hB).trans
    (preimage_image_eq _ Subtype.val_injective).le, hc.preimage Subtype.val_injective, ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hB.trans (image_subset_range _ _))]
  exact hb

/-- Sequential discreteness is hereditary. -/
theorem SequentiallyDiscreteSpace.subtype [SequentiallyDiscreteSpace X] (K : Set X) :
    SequentiallyDiscreteSpace K where
  eventually_eq_of_tendsto u x hx :=
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Subtype.val ∘ u) x.val
      ((continuous_subtypeVal.tendsto x).comp hx)).mono fun _ h ↦ Subtype.ext h

namespace CompactHausdorff

/-- Under PFA and `𝔱 = 𝔠`, every countably tight compactly generated space with KC square
is sequential. -/
theorem sequential_of_pfa_tower_kcSquare [h : KCSquare X] [CompactlyGeneratedSpace X]
    [CountablyTightSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    SequentialSpace X := by
  refine ⟨fun A hA ↦ CompactlyGeneratedSpace.isClosed fun K hK ↦ ?_⟩
  obtain ⟨hc, h₂⟩ := kcSquare_iff.mp h K hK
  have := isCompact_iff_compactSpace.mp hK
  have := CountablyTightSpace.subtype K
  have := sequential_of_pfa_tower (X := K) hp ht
  rw [inter_comm, ← Subtype.image_preimage_coe]
  exact hc.isClosedMap_subtypeVal _ (hA.preimage continuous_subtypeVal.seqContinuous).isClosed

/-- Under PFA and `𝔱 = 𝔠`, a countably tight Hausdorff space in which each point has a
compact neighbourhood is sequential. -/
theorem sequential_of_pfa_tower_t2_weaklyLocallyCompact [T2Space X] [WeaklyLocallyCompactSpace X]
    [CountablyTightSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    SequentialSpace X :=
  have := kcSquare_of_t2Space (X := X)
  sequential_of_pfa_tower_kcSquare hp ht

/-- Under PFA and `𝔱 = 𝔠`, compact subsets of countably tight sequentially discrete spaces
with KC square are finite. -/
theorem anticompact_of_pfa_tower_kcSquare [h : KCSquare X] [CountablyTightSpace X]
    [SequentiallyDiscreteSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    AnticompactSpace X where
  finite_of_isCompact K hK := by
    have := (kcSquare_iff.mp h K hK).2
    have := isCompact_iff_compactSpace.mp hK
    have := CountablyTightSpace.subtype K
    have := SequentiallyDiscreteSpace.subtype K
    have := seqCompact_of_pfa_tower_tight (X := K) hp ht
    exact Set.finite_coe_iff.mp SequentiallyDiscreteSpace.finite

end CompactHausdorff

namespace Forcing

/-- The two hypotheses used for the negative direction hold together in a countable
transitive model, relative to a countable transitive ground model with a supercompact.
This projects the joint model certificate used for sequence closures. -/
def weakSeparationModel : ConsistentRelativeToSupercompact
    (SetTheory.PFA ∧ towerNumber = 𝔠) where
  sentence := .and pfaSentence towerNumberEqContinuumSentence
  isSentence := by
    change max _ _ = 0
    rw [isSentence_pfaSentence, isSentence_towerNumberEqContinuumSentence]
    rfl
  faithful := and_congr satisfies_pfaSentence_univ_iff
    satisfies_towerNumberEqContinuumSentence_univ_iff
  model := by
    intro M κ hκ
    obtain ⟨N, _, hp, _, _, _, _, _, _, _, _, _, _, ht, _⟩ :=
      exists_ctm_model12_pfa_of_supercompact M hκ
    have : TransitiveModel N.carrier := N.model
    exact ⟨N, hp, satisfies_towerNumberEqContinuumSentence_iff.mpr ht⟩

end Forcing

end TopologyByExample

end

end _Consolidated_005
