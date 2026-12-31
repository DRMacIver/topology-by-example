/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SourceVariants
import TopologyByExample.OpenProblems.Resolved.BetaNormalPowers
import TopologyByExample.Theorems.DenseProduct

/-!
# Compactness from α-normality of all powers

If the product of a T₁ space with a sufficiently large Cantor cube is α-normal, then
the space is normal. Attach many isolated representatives to each point of two disjoint
closed sets using unit vectors of the cube. The two open sets given by α-normality must
contain all these representatives. In each vertical slice only countably many coordinates
control the closure of the first open set. Choose representatives outside all these
coordinates at once to get ordinary separation downstairs.

Applying this to each power reduces the compactness question to the β-normal case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AlphaNormalPowers

open SourceVariants

private abbrev Index (Y : Type) := Y × Set (Y × ℕ)

variable {Y : Type} [TopologicalSpace Y] [T1Space Y]

private noncomputable def unitVec (i : Index Y) : Index Y → Bool :=
  ({i} : Set (Index Y)).boolIndicator

private def marked (A : Set Y) : Set (Y × (Index Y → Bool)) :=
  {p | p.1 ∈ A ∧ ∃ s, p.2 = unitVec (p.1, s)}

omit [T1Space Y] in
private theorem fst_mem {A : Set Y} (hA : IsClosed A) {p : Y × (Index Y → Bool)}
    (hp : p ∈ closure (marked A)) : p.1 ∈ A :=
  closure_minimal (show marked A ⊆ Prod.fst ⁻¹' A from fun _ h ↦ h.1)
    (hA.preimage continuous_fst) hp

/-- Every marked point is isolated even in the closure. -/
private theorem contains_marked {A : Set Y} {U : Set (Y × (Index Y → Bool))}
    (hU : closure (marked A) ⊆ closure (closure (marked A) ∩ U))
    {a : Y} (ha : a ∈ A) (s : Set (Y × ℕ)) : (a, unitVec (a, s)) ∈ U := by
  let p := (a, unitVec (a, s))
  let W : Set (Y × (Index Y → Bool)) := {q | q.2 (a, s) = true}
  have hW : IsOpen W :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun p : Y × (Index Y → Bool) ↦ p.2 (a, s)) by fun_prop)
  have hp : p ∈ W := (mem_iff_boolIndicator {(a, s)} (a, s)).mp rfl
  have hmark : p ∈ marked A := ⟨ha, s, rfl⟩
  obtain ⟨q, hq, hqc, hqU⟩ :=
    mem_closure_iff.mp (hU (subset_closure hmark)) W hW hp
  change p ∈ U
  suffices q = p from this ▸ hqU
  by_contra hne
  obtain ⟨⟨b, f⟩, ⟨hbf, hnp⟩, -, t, hf⟩ :=
    mem_closure_iff.mp hqc (W \ {p}) (hW.sdiff isClosed_singleton) ⟨hq, hne⟩
  change f = unitVec (b, t) at hf
  subst f
  have he : (a, s) = (b, t) := (mem_iff_boolIndicator {(b, t)} (a, s)).mpr hbf
  exact hnp (by cases he; rfl)

omit [TopologicalSpace Y] [T1Space Y] in
/-- A common second coordinate outside all the countable sets of relevant indices. -/
private theorem fresh (J : Y → Set (Index Y)) (h : ∀ y, (J y).Countable) :
    ∃ s : Set (Y × ℕ), ∀ y a : Y, (a, s) ∉ J y := by
  let f : Y × ℕ → Set (Y × ℕ) := fun p ↦ (enumerateCountable (h p.1) (p.1, ∅) p.2).2
  by_contra! he
  apply cantor_surjective f
  intro s
  obtain ⟨y, a, ha⟩ := he s
  obtain ⟨n, hn⟩ := subset_range_enumerate (h y) (y, ∅) ha
  exact ⟨(y, n), congrArg Prod.snd hn⟩

/-- A large enough binary cube tests normality by α-normality of the product. -/
private theorem normal_of_cube (h : IsAlphaNormal (Y × (Index Y → Bool))) : NormalSpace Y := by
  constructor
  intro A B hA hB hd
  have hdis : Disjoint (closure (marked A)) (closure (marked B)) :=
    disjoint_left.mpr fun _ ha hb ↦ disjoint_left.mp hd (fst_mem hA ha) (fst_mem hB hb)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    h _ _ isClosed_closure isClosed_closure hdis
  have hop (y : Y) : IsOpen ((fun f ↦ (y, f)) ⁻¹' U) :=
    hU.preimage (continuous_const.prodMk continuous_id)
  choose J hJ hcontrol using fun y ↦ DenseProduct.exists_countable_control (hop y)
  obtain ⟨s, hs⟩ := fresh J hJ
  let slice (a : Y) (y : Y) := (y, unitVec (a, s))
  have hc (a : Y) : Continuous (slice a) := continuous_id.prodMk continuous_const
  refine ⟨⋃ a : Y, slice a ⁻¹' U, ⋃ b : Y, slice b ⁻¹' V,
    isOpen_iUnion fun a ↦ hU.preimage (hc a), isOpen_iUnion fun b ↦ hV.preimage (hc b),
    fun a ha ↦ mem_iUnion.mpr ⟨a, contains_marked hAU ha s⟩,
    fun b hb ↦ mem_iUnion.mpr ⟨b, contains_marked hBV hb s⟩, disjoint_left.mpr ?_⟩
  intro y hyU hyV
  obtain ⟨a, ha⟩ := mem_iUnion.mp hyU
  obtain ⟨b, hb⟩ := mem_iUnion.mp hyV
  have he : EqOn (unitVec (a, s)) (unitVec (b, s)) (J y) := by
    intro i hi
    have hz (z : Y) : unitVec (z, s) i = false :=
      (notMem_iff_boolIndicator _ _).mp fun e ↦ hs y z ((mem_singleton_iff.mp e) ▸ hi)
    exact (hz a).trans (hz b).symm
  have hm := hcontrol y _ _ he (subset_closure ha)
  obtain ⟨f, hf, hfu⟩ := mem_closure_iff.mp hm ((fun f ↦ (y, f)) ⁻¹' V)
    (hV.preimage (continuous_const.prodMk continuous_id)) hb
  exact disjoint_left.mp hUV hfu hf

omit [T1Space Y] in
private theorem alpha_of_closed {Z : Type} [TopologicalSpace Z] {e : Y → Z}
    (he : IsClosedEmbedding e) (h : IsAlphaNormal Z) : IsAlphaNormal Y := by
  intro A B hA hB hdis
  obtain ⟨U, V, hU, hV, ha, hb, hd⟩ := h _ _ (he.isClosedMap A hA) (he.isClosedMap B hB)
    (disjoint_image_of_injective he.injective hdis)
  have pull {C : Set Y} {W : Set Z} (hw : e '' C ⊆ closure (e '' C ∩ W)) :
      C ⊆ closure (C ∩ e ⁻¹' W) := by
    rw [he.isInducing.closure_eq_preimage_closure_image, image_inter_preimage]
    exact fun _ hx ↦ hw (mem_image_of_mem e hx)
  exact ⟨_, _, hU.preimage he.continuous, hV.preimage he.continuous,
    pull ha, pull hb, hd.preimage e⟩

private theorem normal_power {X : Type} [TopologicalSpace X] [T1Space X] [Nontrivial X]
    (h : ∀ κ : Type, IsAlphaNormal (κ → X)) (κ : Type) : NormalSpace (κ → X) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let f : Bool → X := fun i ↦ if i then a else b
  have hf : IsClosedEmbedding f := by
    apply IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_of_discreteTopology
    · intro i j
      cases i <;> cases j <;> simp [f, hab, hab.symm]
    · exact fun S _ ↦ ((toFinite S).image f).isClosed
  let e : (κ ⊕ Index (κ → X) → X) ≃ₜ (κ → X) × (Index (κ → X) → X) :=
    Homeomorph.sumArrowHomeomorphProdArrow
  exact normal_of_cube (alpha_of_closed (e.symm.isClosedEmbedding.comp
    (IsClosedEmbedding.id.prodMap (IsClosedEmbedding.piMap fun _ ↦ hf))) (h _))

/-- A T₁ space whose powers are all α-normal is compact (TBE-OP-11752). -/
public theorem op11752 : AllPowersAlphaNormalImpliesCompact := by
  intro X _ _ h
  rcases subsingleton_or_nontrivial X with hX | hX
  · infer_instance
  apply BetaNormalPowers.op3081 X inferInstance
  intro κ A B hA hB hd
  have := normal_power h κ
  obtain ⟨U, V, hU, hV, ha, hb, huv⟩ := normal_separation hA hB hd
  obtain ⟨U', hU', ha', hu⟩ := normal_exists_closure_subset hA hU ha
  obtain ⟨V', hV', hb', hv⟩ := normal_exists_closure_subset hB hV hb
  exact ⟨U', V', hU', hV', fun _ hx ↦ subset_closure ⟨hx, ha' hx⟩,
    fun _ hx ↦ subset_closure ⟨hx, hb' hx⟩, huv.mono hu hv⟩

end TopologyByExample.OpenProblems.Resolved.AlphaNormalPowers
