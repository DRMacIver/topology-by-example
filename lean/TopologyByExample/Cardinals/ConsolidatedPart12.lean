/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ConsolidatedPart01
public import TopologyByExample.Cardinals.ConsolidatedPart06
public import TopologyByExample.Cardinals.ConsolidatedPart07
public import TopologyByExample.Cardinals.ConsolidatedPart08
public import TopologyByExample.Cardinals.ConsolidatedPart10
public import TopologyByExample.Cardinals.ConsolidatedPart11
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Operators.ConsolidatedPart04
public import TopologyByExample.Spaces.BetaNWithOpenPointOverTwoUltrafilters
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.DieudonnePlankCardinality
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
import all TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.NovakSquare
public import TopologyByExample.Spaces.OpenLongRayUpper
public import TopologyByExample.Spaces.OpenNatTychonoffPlank
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidTreeExamples
import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.UniformUltrafilterDoubledCantor
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.EventualBounds
import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.RightOrderOmegaOneTail

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart12`

Consolidated from 30 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.StandardStoneUniform
section _Consolidated_001

/-!
# The countably incomplete uniform ultrafilter on ω₁ × ℕ

The horizontal layers are closed discrete subspaces. Tails separate points
by countably many open sets, while closure still requires uncountably
many witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterOmegaOne

/-- Basis cardinality of the chosen countably incomplete uniform ultrafilter. -/
def uniformCharacter := ultraCharacter ultra

theorem uniform_size : #UniformUltrafilterOmegaOne = ℵ₁ := by
  change #(OmegaOne × ℕ) = ℵ₁
  rw [mk_prod, lift_id, lift_id, mk_omegaOne, mk_nat, mul_aleph0_eq aleph0_lt_aleph_one.le]

theorem aleph_two_le_uniformCharacter : aleph 2 ≤ uniformCharacter := by
  have h : Infinite UniformUltrafilterOmegaOne := aleph0_le_mk_iff.mp
    (aleph0_lt_aleph_one.le.trans_eq uniform_size.symm)
  rw [← one_add_one_eq_two, ← succ_aleph, Order.succ_le_iff, ← uniform_size]
  apply mk_lt_ultraCharacter
  intro A hA
  rw [uniform_size, aleph_one_le_iff]
  exact lt_of_not_ge fun h ↦ notMem_ultra_of_countable (le_aleph0_iff_set_countable.mp h) hA

theorem uniformCharacter_le_powerOne : uniformCharacter ≤ 2 ^ ℵ₁ := by
  rw [← uniform_size]
  exact ultraCharacter_le _

theorem uniform_piCharacter : uniformCharacter ≤ piCharacter UniformUltrafilterOmegaOne := by
  have hp : (ultra : Filter UniformUltrafilterOmegaOne) ≤ cofinite :=
    fun _ hm ↦ mem_ultra_of_countable_compl (mem_cofinite.mp hm).countable
  apply ultraCharacter_le_piCharacter_of_trace hp Function.injective_id
  · intro A hA
    rw [image_id]
    exact isOpen_iff.mpr (Or.inl hA)
  exact fun _ ho hn _ ↦ mem_ultra_of_isOpen ho hn

theorem uniform_character : character UniformUltrafilterOmegaOne ≤ uniformCharacter := by
  have h : ℵ₀ ≤ uniformCharacter :=
    (aleph0_le_aleph _).trans aleph_two_le_uniformCharacter
  rw [character_le_iff h]
  intro x
  refine local_base_of_trace (p := ultra) (ι := id) le_rfl
    (fun _ ho hx ↦ mem_ultra_of_isOpen ho ⟨x, hx⟩) ?_
  intro A ha
  rw [image_id]
  exact isOpen_iff.mpr (Or.inl (mem_of_superset ha (subset_insert _ _)))

theorem uniform_extent : ℵ₁ ≤ extent UniformUltrafilterOmegaOne := by
  let g : OmegaOne → UniformUltrafilterOmegaOne := fun a ↦ (a, 0)
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst h
  have hm : (range g)ᶜ ∈ ultra := by
    refine mem_of_superset (tail_mem_ultra 1) ?_
    rintro _ h ⟨a, rfl⟩
    exact Nat.not_succ_le_zero 0 h
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  have ho : IsOpen (range g)ᶜ := isOpen_iff.mpr (Or.inl hm)
  apply mk_le_extent (isOpen_compl_iff.mp ho)
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨insert x (range g)ᶜ, isOpen_iff.mpr (Or.inl (mem_of_superset hm (subset_insert _ _))),
      Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro y ⟨hy, h⟩
  exact hy.resolve_right (fun hn ↦ hn h)

theorem uniform_tightness : ℵ₁ ≤ tightness UniformUltrafilterOmegaOne := by
  rw [aleph_one_le_iff]
  by_contra! h
  obtain ⟨x⟩ := (inferInstance : Nonempty UniformUltrafilterOmegaOne)
  have hm : {x}ᶜ ∈ ultra := mem_ultra_of_countable_compl (by simp)
  have hx : x ∈ closure ({x}ᶜ : Set UniformUltrafilterOmegaOne) := by
    rw [mem_closure_iff]
    intro U ho hx
    exact Ultrafilter.nonempty_of_mem (inter_mem (mem_ultra_of_isOpen ho ⟨x, hx⟩) hm)
  obtain ⟨A, hs, hc, hA⟩ := (tightness_le_iff le_rfl).mp h _ _ hx
  have hcl : IsClosed A := isOpen_compl_iff.mp (isOpen_iff.mpr (Or.inl
    (mem_ultra_of_countable_compl (by simpa using le_aleph0_iff_set_countable.mp hc))))
  exact hs (hcl.closure_eq ▸ hA : x ∈ A) rfl

theorem uniform_pseudocharacter : pseudocharacter UniformUltrafilterOmegaOne = ℵ₀ := by
  refine le_antisymm ((pseudocharacter_le_iff le_rfl).mpr ?_) (aleph0_le_pseudocharacter _)
  intro x
  let V := fun n : ℕ ↦ insert x {y : UniformUltrafilterOmegaOne | n ≤ y.2}
  refine ⟨range V, ?_, ?_, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_iff.mpr (Or.inl (mem_of_superset (tail_mem_ultra n) (subset_insert _ _)))
  rw [sInter_range]
  refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr
    (mem_iInter.mpr fun n ↦ mem_insert _ _))
  exact (mem_iInter.mp hy (y.2 + 1)).resolve_right (Nat.not_succ_le_self _)

assert_standard_axioms aleph_two_le_uniformCharacter
assert_standard_axioms uniformCharacter_le_powerOne
assert_standard_axioms uniform_piCharacter
assert_standard_axioms uniform_tightness

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneDoubled
section _Consolidated_002

/-!
# Two Cantor copies attached to an ultrafilter

For every duplicate choose a basic neighbourhood missing its corresponding
base point. Any one basic neighbourhood works for only countably many
duplicates. Combining the basic neighbourhood with a Cantor basic open
therefore gives an injection from the Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Doubled

open Filter TopologicalSpace

/-- The Cantor set used by the two layers. -/
abbrev C := ℕ → Bool

theorem mk_c : #C = 𝔠 := by
  rw [show C = (ℕ → Bool) from rfl, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]

theorem c_basis : ∃ B : Set (Set C), IsTopologicalBasis B ∧ #B ≤ ℵ₀ :=
  (weight_le_iff le_rfl).mp (weight_eq_aleph0_iff.mpr inferInstance).le

/-- A local base in which the open members are indexed by a small set. -/
def HasBase (X : Type) [TopologicalSpace X] (x : X) (κ : Cardinal.{0}) : Prop :=
  ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ x ∈ b) ∧
    (∀ U, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) ∧ #B ≤ κ

/-- The local data of the two doubled Cantor examples. -/
structure Diagram (X I : Type) [TopologicalSpace X] (p : Ultrafilter I) where
  /-- The ultrafilter copy. -/
  d : I → X
  /-- The base Cantor copy. -/
  b : C → X
  /-- The duplicate Cantor copy. -/
  t : C → X
  /-- Other points form a countable set with countable local bases. -/
  R : Set X
  small : R.Countable
  extra : ∀ x ∈ R, HasBase X x ℵ₀
  cover : ∀ x, x ∈ R ∨ x ∈ range d ∨ x ∈ range b ∨ x ∈ range t
  hi : Function.Injective d
  bi : Function.Injective b
  ti : Function.Injective t
  ne : ∀ z, b z ≠ t z
  open_d : ∀ A ∈ p, IsOpen (d '' A)
  mem_d : ∀ U : Set X, IsOpen U → (∃ i, d i ∈ U) → d ⁻¹' U ∈ p
  open_b : IsOpenMap b
  cont_b : Continuous b
  mem_t : ∀ U : Set X, IsOpen U → ∀ z, t z ∈ U →
    ∃ V : Set C, IsOpen V ∧ z ∈ V ∧ t '' V ⊆ U ∧ b '' (V \ {z}) ⊆ U ∧ d ⁻¹' U ∈ p
  open_t : ∀ A ∈ p, ∀ V : Set C, IsOpen V → ∀ z,
    IsOpen (d '' A ∪ t '' V ∪ b '' (V \ {z}))

variable {X I : Type} [TopologicalSpace X] {p : Ultrafilter I}

namespace Diagram

variable (s : Diagram X I p)

include s in
theorem size (hi : #I ≤ 𝔠) : #X = 𝔠 := by
  refine le_antisymm ?_ (mk_c.ge.trans (mk_le_of_injective s.bi))
  have hs : Set.univ ⊆ s.R ∪ (range s.d ∪ (range s.b ∪ range s.t)) := fun x _ ↦ s.cover x
  have hu (A B : Set X) (ha : #A ≤ 𝔠) (hb : #B ≤ 𝔠) : #↥(A ∪ B) ≤ 𝔠 :=
    (mk_union_le _ _).trans ((add_le_add ha hb).trans_eq (add_eq_self aleph0_le_continuum))
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans (hu _ _
    ((le_aleph0_iff_set_countable.mpr s.small).trans aleph0_le_continuum)
    (hu _ _ (mk_range_le.trans hi) (hu _ _ (mk_range_le.trans_eq mk_c)
      (mk_range_le.trans_eq mk_c))))

include s in
theorem continuum_le_weight [T1Space X] : 𝔠 ≤ weight X := by
  obtain ⟨B, hb, hc⟩ := c_basis
  obtain ⟨W, hw, hs⟩ := exists_basis_mk_le_weight X
  have he (z : C) : ∃ w : W, ∃ v : B, z ∈ v.val ∧ s.b z ∉ w.val ∧
      s.b '' (v.val \ {z}) ⊆ w.val := by
    obtain ⟨w, hm, hz, hsub⟩ := hw.exists_subset_of_mem_open
      (show s.t z ∈ ({s.b z}ᶜ : Set X) from (s.ne z).symm) isClosed_singleton.isOpen_compl
    obtain ⟨V, hv, hx, -, hp, -⟩ := s.mem_t _ (hw.isOpen hm) z hz
    obtain ⟨v, hbv, hxv, hV⟩ := hb.exists_subset_of_mem_open hx hv
    exact ⟨⟨w, hm⟩, ⟨v, hbv⟩, hxv, fun h ↦ hsub h rfl,
      (image_mono (sdiff_subset_sdiff hV Subset.rfl)).trans hp⟩
  choose w v hz hn hsub using he
  have hf : Function.Injective (fun z ↦ (w z, v z)) := by
    intro y z h
    have hw : w y = w z := congrArg Prod.fst h
    have hv : v y = v z := congrArg Prod.snd h
    by_contra hne
    exact hn y (hw.symm ▸ hsub z (mem_image_of_mem _ ⟨hv ▸ hz y, hne⟩))
  refine mk_c.ge.trans ((mk_le_of_injective hf).trans ?_)
  rw [mk_prod, lift_id, lift_id]
  have hk := aleph0_le_weight X
  exact (mul_le_mul' hs (hc.trans hk)).trans_eq (mul_eq_self hk)

include s in
theorem piCharacter [Nonempty I] (hp : (p : Filter I) ≤ cofinite) :
    ultraCharacter p ≤ Cardinals.piCharacter X := by
  apply ultraCharacter_le_piCharacter_of_trace hp s.hi s.open_d
  intro V ho hn hsub
  obtain ⟨x, hx⟩ := hn
  obtain ⟨i, rfl⟩ := hsub hx
  exact s.mem_d _ ho ⟨i, hx⟩

include s in
theorem networkWeight (hi : ℵ₀ ≤ #I) : Cardinals.networkWeight X ≤ #I := by
  obtain ⟨B, hb, hc⟩ := c_basis
  let N := (fun x ↦ ({x} : Set X)) '' (s.R ∪ range s.d) ∪
    (Set.image s.b '' B ∪ Set.image s.t '' B)
  rw [networkWeight_le_iff hi]
  refine ⟨N, ?_, ?_⟩
  · intro x U ho hx
    rcases s.cover x with h | h | ⟨z, rfl⟩ | ⟨z, rfl⟩
    · exact ⟨_, Or.inl (mem_image_of_mem _ (Or.inl h)), mem_singleton x,
        singleton_subset_iff.mpr hx⟩
    · exact ⟨_, Or.inl (mem_image_of_mem _ (Or.inr h)), mem_singleton x,
        singleton_subset_iff.mpr hx⟩
    · obtain ⟨v, hm, hz, hv⟩ := hb.exists_subset_of_mem_open
        (show z ∈ s.b ⁻¹' U from hx) (ho.preimage s.cont_b)
      exact ⟨_, Or.inr (Or.inl (mem_image_of_mem _ hm)), mem_image_of_mem _ hz,
        image_subset_iff.mpr hv⟩
    obtain ⟨V, hv, hz, hs, -, -⟩ := s.mem_t _ ho z hx
    obtain ⟨v, hm, hz, hv⟩ := hb.exists_subset_of_mem_open hz hv
    exact ⟨_, Or.inr (Or.inr (mem_image_of_mem _ hm)), mem_image_of_mem _ hz,
      (image_mono hv).trans hs⟩
  have hu (A B : Set (Set X)) (ha : #A ≤ #I) (hb : #B ≤ #I) : #↥(A ∪ B) ≤ #I :=
    (mk_union_le _ _).trans ((add_le_add ha hb).trans_eq (add_eq_self hi))
  refine hu _ _ (mk_image_le.trans ?_) (hu _ _ (mk_image_le.trans (hc.trans hi))
    (mk_image_le.trans (hc.trans hi)))
  exact (mk_union_le _ _).trans ((add_le_add
    ((le_aleph0_iff_set_countable.mpr s.small).trans hi) mk_range_le).trans_eq (add_eq_self hi))

end Diagram

end Doubled

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardStoneDoubledBases
section _Consolidated_003

/-!
# Local bases in the doubled Cantor examples

At a duplicate combine an ultrafilter basis member with a Cantor basic
neighbourhood and its punctured copy. A decreasing countable family
of trace sets with empty intersection gives countable pseudocharacter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Doubled

open Filter TopologicalSpace

variable {X I : Type} [TopologicalSpace X] {p : Ultrafilter I}

private theorem isolates {J : Type} [Countable J] (x : X) (V : J → Set X)
    (ho : ∀ j, IsOpen (V j)) (hx : ∀ j, x ∈ V j)
    (hy : ∀ y, y ≠ x → ∃ j, y ∉ V j) :
    ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U ≤ ℵ₀ := by
  refine ⟨range V, forall_mem_range.mpr ho, ?_, mk_range_le.trans mk_le_aleph0⟩
  rw [sInter_range]
  refine Subset.antisymm (fun y h ↦ ?_) (singleton_subset_iff.mpr (mem_iInter.mpr hx))
  by_contra hn
  obtain ⟨j, hj⟩ := hy y hn
  exact hj (mem_iInter.mp h j)

private def cyl (z : C) (k : ℕ) : Set C := {y | y k = z k}

private theorem cyl_open (z : C) (k : ℕ) : IsOpen (cyl z k) :=
  (isOpen_discrete ({z k} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) k)

omit [TopologicalSpace X] in
private theorem exists_miss {J : Type} {f : J → X} (hi : Function.Injective f)
    (y : X) (V : ℕ → Set J) (h : ∀ i, f i = y → ∃ n, i ∉ V n) :
    ∃ n, y ∉ f '' V n := by
  by_cases hm : y ∈ range f
  · obtain ⟨i, rfl⟩ := hm
    obtain ⟨n, hn⟩ := h i rfl
    exact ⟨n, fun h' ↦ hn (hi.mem_set_image.mp h')⟩
  exact ⟨0, fun h ↦ hm (image_subset_range _ _ h)⟩

namespace Diagram

variable (s : Diagram X I p)

include s in
theorem character (hp : ℵ₀ ≤ ultraCharacter p) : Cardinals.character X ≤ ultraCharacter p := by
  obtain ⟨B, hb, hc⟩ := c_basis
  rw [character_le_iff hp]
  intro x
  rcases s.cover x with hr | ⟨i, rfl⟩ | ⟨z, rfl⟩ | ⟨z, rfl⟩
  · obtain ⟨B, ho, hs, hc⟩ := s.extra x hr
    exact ⟨B, ho, hs, hc.trans hp⟩
  · refine local_base_of_trace (p := p) (ι := s.d) le_rfl
      (fun _ ho hx ↦ s.mem_d _ ho ⟨i, hx⟩) ?_
    intro A hA
    rw [← image_insert_eq]
    exact s.open_d _ (mem_of_superset hA (subset_insert _ _))
  · obtain ⟨N, ho, hs, hn⟩ := (character_le_iff (X := C) le_rfl).mp
      (character_eq_aleph0_iff.mpr inferInstance).le z
    refine ⟨Set.image s.b '' N, ?_, ?_, mk_image_le.trans (hn.trans hp)⟩
    · rintro _ ⟨V, hv, rfl⟩
      exact ⟨s.open_b _ (ho _ hv).1, mem_image_of_mem _ (ho _ hv).2⟩
    intro U hU hx
    obtain ⟨V, hv, hsub⟩ := hs _ (hU.preimage s.cont_b) hx
    exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hsub⟩
  obtain ⟨F, hm, hs, hf⟩ := (ultraCharacter_le_iff p).mp le_rfl
  let W := fun a : F × {b : B // z ∈ b.val} ↦
    s.d '' a.1.val ∪ s.t '' a.2.val.val ∪ s.b '' (a.2.val.val \ {z})
  refine ⟨range W, ?_, ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact ⟨s.open_t _ (hm _ a.1.property) _ (hb.isOpen a.2.val.property) z,
      Or.inl (Or.inr (mem_image_of_mem _ a.2.property))⟩
  · intro U hU hx
    obtain ⟨V, ho, hz, ht, hsub, hp⟩ := s.mem_t _ hU z hx
    obtain ⟨v, hv, hvz, hvV⟩ := hb.exists_subset_of_mem_open hz ho
    obtain ⟨b, hF, hbd⟩ := hs _ hp
    exact ⟨_, mem_range_self ((⟨b, hF⟩ : F), ⟨⟨v, hv⟩, hvz⟩),
      union_subset (union_subset (image_subset_iff.mpr hbd) ((image_mono hvV).trans ht))
        ((image_mono (sdiff_subset_sdiff hvV Subset.rfl)).trans hsub)⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hf ((mk_subtype_le _).trans (hc.trans hp))).trans_eq (mul_eq_self hp)

include s in
theorem pseudocharacter [T1Space X] (A : ℕ → Set I) (ha : ∀ n, A n ∈ p)
    (hn : ∀ i, ∃ n, i ∉ A n) : Cardinals.pseudocharacter X ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  rcases s.cover x with hr | ⟨i, rfl⟩ | ⟨z, rfl⟩ | ⟨z, rfl⟩
  · obtain ⟨B, ho, hs, hc⟩ := s.extra x hr
    have : Countable B := mk_le_aleph0_iff.mp hc
    refine isolates x (fun b : B ↦ b.val) (fun b ↦ (ho _ b.property).1)
      (fun b ↦ (ho _ b.property).2) ?_
    intro y h
    obtain ⟨b, hb, hsub⟩ := hs _ (isClosed_singleton (x := y)).isOpen_compl h.symm
    exact ⟨⟨b, hb⟩, fun hi ↦ hsub hi rfl⟩
  · refine isolates (s.d i) (fun n ↦ s.d '' insert i (A n))
      (fun n ↦ s.open_d _ (mem_of_superset (ha n) (subset_insert _ _)))
      (fun _ ↦ mem_image_of_mem _ (mem_insert _ _)) ?_
    intro y hy
    refine exists_miss s.hi y _ fun j hj ↦ ?_
    obtain ⟨k, hk⟩ := hn j
    exact ⟨k, fun h ↦ hy (hj.symm.trans (congrArg s.d (h.resolve_right hk)))⟩
  · refine isolates (s.b z) (fun n ↦ s.b '' cyl z n)
      (fun n ↦ s.open_b _ (cyl_open _ _)) (fun _ ↦ mem_image_of_mem _ rfl) ?_
    intro y hy
    exact exists_miss s.bi y _ fun j hj ↦ Function.ne_iff.mp
      (fun h ↦ hy (hj.symm.trans (congrArg s.b h)))
  let W := fun a : ℕ × ℕ ↦ cyl z a.1 ∩ cyl z a.2
  refine isolates (s.t z) (fun a : ℕ × (ℕ × ℕ) ↦
    s.d '' A a.1 ∪ s.t '' W a.2 ∪ s.b '' (W a.2 \ {z}))
    (fun a ↦ s.open_t _ (ha _) _ ((cyl_open _ _).inter (cyl_open _ _)) z)
    (fun _ ↦ Or.inl (Or.inr (mem_image_of_mem _ ⟨rfl, rfl⟩))) ?_
  intro y hy
  obtain ⟨n, hd⟩ := exists_miss s.hi y A (fun i _ ↦ hn i)
  obtain ⟨k, ht⟩ := exists_miss s.ti y (cyl z) (fun j hj ↦ Function.ne_iff.mp
    (fun h ↦ hy (hj.symm.trans (congrArg s.t h))))
  have hb : ∃ k, y ∉ s.b '' (cyl z k \ {z}) := by
    refine exists_miss s.bi y _ (fun j _ ↦ ?_)
    by_cases h : j = z
    · exact ⟨0, fun hj ↦ hj.2 h⟩
    obtain ⟨m, hm⟩ := Function.ne_iff.mp h
    exact ⟨m, fun hj ↦ hm hj.1⟩
  obtain ⟨m, hm⟩ := hb
  refine ⟨(n, k, m), ?_⟩
  rintro ((h | h) | h)
  · exact hd h
  · exact ht (image_mono inter_subset_left h)
  exact hm (image_mono (sdiff_subset_sdiff inter_subset_right Subset.rfl) h)

assert_standard_axioms character
assert_standard_axioms pseudocharacter

end Diagram

end Doubled

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.StandardStoneDoubleCompact
section _Consolidated_004

/-!
# Compact ultrafilter doubled Cantor space

Separating the two copies of the same Cantor point forces a large
basis even when the attached ultrafilter has small character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter CompactUltrafilterDoubledCantor

private theorem extraBase : Doubled.HasBase CompactUltrafilterDoubledCantor infty ℵ₀ := by
  let V := fun s : Finset ℕ ↦ insert infty (nat '' (s : Set ℕ)ᶜ)
  refine ⟨range V, ?_, ?_, mk_range_le.trans mk_le_aleph0⟩
  · rintro _ ⟨s, rfl⟩
    refine ⟨⟨fun _ ↦ mem_of_superset (hyperfilter_le_cofinite s.finite_toSet.compl_mem_cofinite)
      (fun i hi ↦ mem_insert_of_mem _ (mem_image_of_mem _ hi)),
      fun _ ↦ s.finite_toSet.subset ?_, ?_, ?_⟩, mem_insert _ _⟩
    · intro i hi
      exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (mem_image_of_mem _ hn))
    · have he : base ⁻¹' V s = ∅ := by ext; simp [V]
      rw [he]
      exact isOpen_empty
    · simp [V]
  intro U ho hx
  have hf := ho.2.1 hx
  refine ⟨_, mem_range_self hf.toFinset, insert_subset hx (image_subset_iff.mpr ?_)⟩
  intro i hi
  exact by_contra fun hn ↦ hi (hf.mem_toFinset.mpr hn)

/-- The two Cantor layers over the natural numbers with a free ultrafilter. -/
def compactDoubleDiagram : Doubled.Diagram CompactUltrafilterDoubledCantor ℕ (hyperfilter ℕ) where
  d := nat
  b := base
  t := dup
  R := {infty}
  small := countable_singleton _
  extra := by simpa using extraBase
  cover := by rintro (_ | x | x | x) <;> simp
  hi := fun _ _ h ↦ nat.inj h
  bi := fun _ _ h ↦ base.inj h
  ti := fun _ _ h ↦ dup.inj h
  ne := by simp
  open_d := by
    intro A ha
    have hb : base ⁻¹' (nat '' A) = ∅ := by ext; simp
    refine ⟨fun _ ↦ mem_of_superset ha (subset_preimage_image _ _), by simp,
      ?_, by simp⟩
    rw [hb]
    exact isOpen_empty
  mem_d := fun _ ho ↦ ho.1
  open_b := by
    intro W hw
    refine ⟨by simp, by simp, ?_, by simp⟩
    rwa [preimage_image_eq _ (fun _ _ h ↦ base.inj h)]
  cont_b := continuous_def.mpr fun _ ho ↦ ho.2.2.1
  mem_t := by
    intro U hu z hz
    obtain ⟨V, hv, hm, ht, hb, hf⟩ := hu.2.2.2 z hz
    exact ⟨V, hv, hm, image_subset_iff.mpr (fun _ h ↦ ht _ h),
      image_subset_iff.mpr (fun _ h ↦ hb _ h.1 h.2), hf⟩
  open_t := by
    intro A ha V hv z
    let U := nat '' A ∪ dup '' V ∪ base '' (V \ {z})
    have hm : nat ⁻¹' U ∈ (hyperfilter ℕ) :=
      mem_of_superset ha fun _ h ↦ Or.inl (Or.inl (mem_image_of_mem _ h))
    have hb : base ⁻¹' U = V \ {z} := by ext; simp [U]
    refine ⟨fun _ ↦ hm, by simp, ?_, ?_⟩
    · change IsOpen (base ⁻¹' U)
      rw [hb]
      exact hv.sdiff isClosed_singleton
    intro y hy
    have hyV : y ∈ V := by simpa using hy
    by_cases he : y = z
    · subst y
      exact ⟨V, hv, hyV, fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h)),
        fun _ h hn ↦ Or.inr (mem_image_of_mem _ ⟨h, hn⟩), hm⟩
    exact ⟨V \ {z}, hv.sdiff isClosed_singleton, ⟨hyV, he⟩,
      fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h.1)),
      fun _ h _ ↦ Or.inr (mem_image_of_mem _ h), hm⟩

theorem compactDouble_size : #CompactUltrafilterDoubledCantor = 𝔠 :=
  compactDoubleDiagram.size (mk_nat.trans_le aleph0_le_continuum)

theorem compactDouble_networkWeight : networkWeight CompactUltrafilterDoubledCantor ≤ ℵ₀ := by
  rw [← mk_nat]
  exact compactDoubleDiagram.networkWeight (mk_nat.ge.trans' le_rfl)

theorem compactDouble_piCharacter :
    hyperCharacter ≤ piCharacter CompactUltrafilterDoubledCantor :=
  compactDoubleDiagram.piCharacter hyperfilter_le_cofinite

theorem compactDouble_character :
    character CompactUltrafilterDoubledCantor ≤ hyperCharacter :=
  compactDoubleDiagram.character aleph0_le_hyperCharacter

theorem compactDouble_weight :
    weight CompactUltrafilterDoubledCantor = 𝔠 := by
  have hc := (card_le_iff aleph0_le_continuum).mpr compactDouble_size.le
  exact le_antisymm ((weight_le_max_card_character _).trans
    (max_le hc (compactDouble_character.trans hyperCharacter_le_continuum)))
    compactDoubleDiagram.continuum_le_weight

theorem compactDouble_pseudocharacter : pseudocharacter CompactUltrafilterDoubledCantor ≤ ℵ₀ :=
  compactDoubleDiagram.pseudocharacter (fun i ↦ ({i}ᶜ : Set ℕ))
    (fun i ↦ hyperfilter_le_cofinite (finite_singleton i).compl_mem_cofinite)
    (fun i ↦ ⟨i, fun h ↦ h rfl⟩)

assert_standard_axioms compactDouble_weight
assert_standard_axioms compactDouble_pseudocharacter

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.StandardStoneLayer
section _Consolidated_005

/-!
# Adding limits of uncountable layers

At a new point combine a member of the ultrafilter basis with all but
a small set of the prescribed layer. A countable family of neighbourhoods
still contains a point of that layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterOmegaOne

namespace Layer

/-- The index set of the uniform ultrafilter. -/
abbrev D := UniformUltrafilterOmegaOne

variable {X : Type} [TopologicalSpace X] {c : D → X} {x : X}

/-- A local description of an added point using a layer of size ℵ₁. -/
def Limit (c : D → X) (x : X) : Prop :=
  ∃ (J : Type) (r : J → X) (B : Set (Set J)), #J = ℵ₁ ∧ #B ≤ ℵ₁ ∧
    (∀ j, r j ≠ x) ∧ (∀ b ∈ B, b.Countable) ∧
    (∀ U : Set X, IsOpen U → x ∈ U → ∃ b ∈ B, r '' bᶜ ⊆ U) ∧
    (∀ b ∈ B, ∀ A ∈ ultra, IsOpen (insert x (c '' A ∪ r '' bᶜ)))

theorem of_finite {J : Type} (hj : #J = ℵ₁) (r : J → X) (hne : ∀ j, r j ≠ x)
    (h : ∀ U : Set X, IsOpen U → x ∈ U → {j | r j ∉ U}.Finite)
    (ho : ∀ b : Set J, b.Finite → ∀ A ∈ ultra, IsOpen (insert x (c '' A ∪ r '' bᶜ))) :
    Limit c x := by
  have : Infinite J := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans_eq hj.symm)
  refine ⟨J, r, range (fun s : Finset J ↦ (s : Set J)), hj, mk_range_le.trans_eq
    ((mk_finset_of_infinite _).trans hj), hne, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact s.finite_toSet.countable
  · intro U hu hx
    have hf := h U hu hx
    refine ⟨_, mem_range_self hf.toFinset, image_subset_iff.mpr ?_⟩
    intro j hj
    exact by_contra fun hn ↦ hj (hf.mem_toFinset.mpr hn)
  · rintro _ ⟨s, rfl⟩
    exact ho _ s.finite_toSet

theorem Limit.pseudocharacter [T1Space X] (h : Limit c x) :
    ℵ₁ ≤ Cardinals.pseudocharacter X := by
  obtain ⟨J, r, B, hj, _, hne, hcnt, hs, -⟩ := h
  rw [aleph_one_le_iff]
  by_contra! hp
  obtain ⟨V, hv, he, hc⟩ := (pseudocharacter_le_iff le_rfl).mp hp x
  have hx : x ∈ ⋂₀ V := he.symm ▸ mem_singleton x
  choose b hb hsub using fun v : V ↦ hs _ (hv _ v.property) (mem_sInter.mp hx _ v.property)
  have : Countable V := mk_le_aleph0_iff.mp hc
  have hcov : Set.univ ⊆ ⋃ v, b v := by
    intro j _
    by_contra hn
    apply hne j
    apply mem_singleton_iff.mp
    rw [← he]
    exact mem_sInter.mpr fun v hV ↦ hsub ⟨v, hV⟩
      ⟨j, fun hm ↦ hn (mem_iUnion.mpr ⟨⟨v, hV⟩, hm⟩), rfl⟩
  have hc := (countable_iUnion fun v ↦ hcnt _ (hb v)).mono hcov
  exact aleph0_lt_aleph_one.not_ge (hj.ge.trans (mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)))

theorem uniform_large : ℵ₁ ≤ uniformCharacter :=
  le_trans (b := aleph 2) (by rw [← one_add_one_eq_two, ← succ_aleph]; exact Order.le_succ _)
    aleph_two_le_uniformCharacter

private theorem hu : ℵ₀ ≤ uniformCharacter := aleph0_lt_aleph_one.le.trans uniform_large

/-- Numerical estimates common to the four extensions. -/
structure Profile (X : Type) [TopologicalSpace X] : Prop where
  size : #X = ℵ₁
  character : Cardinals.character X ≤ uniformCharacter
  piCharacter : uniformCharacter ≤ Cardinals.piCharacter X
  pseudocharacter : ℵ₁ ≤ Cardinals.pseudocharacter X
  tightness : ℵ₁ ≤ Cardinals.tightness X
  spread : ℵ₁ ≤ Cardinals.spread X

theorem profile [T1Space X] (hi : Function.Injective c)
    (ho : ∀ A ∈ ultra, IsOpen (c '' A))
    (hm : ∀ U : Set X, IsOpen U → U.Nonempty → c ⁻¹' U ∈ ultra)
    (hc : (range c)ᶜ.Countable) (hn : (range c)ᶜ.Nonempty)
    (hl : ∀ x, x ∉ range c → Limit c x) : Profile X := by
  have he : IsOpenEmbedding c := by
    refine .of_continuous_injective_isOpenMap (continuous_def.mpr ?_) hi ?_
    · intro U hU
      rcases U.eq_empty_or_nonempty with rfl | h
      · simp
      exact isOpen_iff.mpr (Or.inl (hm _ hU h))
    intro A hA
    rcases isOpen_iff.mp hA with h | rfl
    · exact ho _ h
    simp
  obtain ⟨x, hx⟩ := hn
  refine ⟨?_, ?_, ?_, (hl x hx).pseudocharacter,
    uniform_tightness.trans (tightness_le_of_isEmbedding he.isEmbedding),
    uniform_extent.trans ((extent_le_spread _).trans (spread_le_of_isEmbedding he.isEmbedding))⟩
  · refine le_antisymm ?_ (uniform_size.ge.trans (mk_le_of_injective hi))
    rw [← mk_univ, ← union_compl_self (range c)]
    exact (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans_eq uniform_size)
      ((le_aleph0_iff_set_countable.mpr hc).trans aleph0_lt_aleph_one.le)).trans_eq
        (add_eq_self aleph0_lt_aleph_one.le))
  · rw [character_le_iff hu]
    intro y
    by_cases hy : y ∈ range c
    · obtain ⟨i, rfl⟩ := hy
      refine local_base_of_trace (p := ultra) (ι := c) le_rfl
        (fun _ ho hx ↦ hm _ ho ⟨_, hx⟩) ?_
      intro A hA
      rw [← image_insert_eq]
      exact ho _ (mem_of_superset hA (subset_insert _ _))
    obtain ⟨J, r, B, _, hb, _, _, hs, hop⟩ := hl y hy
    obtain ⟨C, hC, hr, hc⟩ := (ultraCharacter_le_iff ultra).mp (le_refl uniformCharacter)
    let V := fun p : C × B ↦ insert y (c '' p.1.val ∪ r '' p.2.valᶜ)
    refine ⟨range V, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨hop _ p.2.property _ (hC _ p.1.property), mem_insert _ _⟩
    · intro U ho hx
      obtain ⟨b, hB, hb⟩ := hs U ho hx
      obtain ⟨A, ha, hsub⟩ := hr _ (hm _ ho ⟨_, hx⟩)
      exact ⟨_, mem_range_self ((⟨A, ha⟩ : C), (⟨b, hB⟩ : B)),
        insert_subset hx (union_subset (image_subset_iff.mpr hsub) hb)⟩
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hc (hb.trans uniform_large)).trans_eq (mul_eq_self hu)
  have hp : (ultra : Filter D) ≤ cofinite :=
    fun _ h ↦ mem_ultra_of_countable_compl (mem_cofinite.mp h).countable
  exact ultraCharacter_le_piCharacter_of_trace hp hi ho (fun U h hn _ ↦ hm U h hn)

assert_standard_axioms profile

end Layer

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.StandardStoneDoubleUniform
section _Consolidated_006

/-!
# Uniform ultrafilter doubled Cantor space

Separating the two copies of the same Cantor point forces a large
basis even when the attached ultrafilter has small character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterDoubledCantor

/-- The two Cantor layers over the uniform ultrafilter space. -/
def uniformDoubleDiagram :
    Doubled.Diagram UniformUltrafilterDoubledCantor UniformUltrafilterOmegaOne F where
  d := core
  b := base
  t := dup
  R := ∅
  small := countable_empty
  extra := by simp
  cover := by rintro (x | x | x) <;> simp
  hi := fun _ _ h ↦ core.inj h
  bi := fun _ _ h ↦ base.inj h
  ti := fun _ _ h ↦ dup.inj h
  ne := by simp
  open_d := by
    intro A ha
    have hb : base ⁻¹' (core '' A) = ∅ := by ext; simp
    refine ⟨fun _ ↦ mem_of_superset ha (subset_preimage_image _ _),
      ?_, by simp⟩
    rw [hb]
    exact isOpen_empty
  mem_d := fun _ ho ↦ ho.1
  open_b := by
    intro W hw
    refine ⟨by simp,  ?_, by simp⟩
    rwa [preimage_image_eq _ (fun _ _ h ↦ base.inj h)]
  cont_b := continuous_def.mpr fun _ ho ↦ ho.2.1
  mem_t := by
    intro U hu z hz
    obtain ⟨V, hv, hm, ht, hb, hf⟩ := hu.2.2 z hz
    exact ⟨V, hv, hm, image_subset_iff.mpr (fun _ h ↦ ht _ h),
      image_subset_iff.mpr (fun _ h ↦ hb _ h.1 h.2), hf⟩
  open_t := by
    intro A ha V hv z
    let U := core '' A ∪ dup '' V ∪ base '' (V \ {z})
    have hm : core ⁻¹' U ∈ F :=
      mem_of_superset ha fun _ h ↦ Or.inl (Or.inl (mem_image_of_mem _ h))
    have hb : base ⁻¹' U = V \ {z} := by ext; simp [U]
    refine ⟨fun _ ↦ hm,  ?_, ?_⟩
    · change IsOpen (base ⁻¹' U)
      rw [hb]
      exact hv.sdiff isClosed_singleton
    intro y hy
    have hyV : y ∈ V := by simpa using hy
    by_cases he : y = z
    · subst y
      exact ⟨V, hv, hyV, fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h)),
        fun _ h hn ↦ Or.inr (mem_image_of_mem _ ⟨h, hn⟩), hm⟩
    exact ⟨V \ {z}, hv.sdiff isClosed_singleton, ⟨hyV, he⟩,
      fun _ h ↦ Or.inl (Or.inr (mem_image_of_mem _ h.1)),
      fun _ h _ ↦ Or.inr (mem_image_of_mem _ h), hm⟩

theorem uniformDouble_size : #UniformUltrafilterDoubledCantor = 𝔠 :=
  uniformDoubleDiagram.size (uniform_size.trans_le aleph_one_le_continuum)

theorem uniformDouble_networkWeight : networkWeight UniformUltrafilterDoubledCantor ≤ ℵ₁ := by
  rw [← uniform_size]
  exact uniformDoubleDiagram.networkWeight (uniform_size.ge.trans' aleph0_lt_aleph_one.le)

theorem uniformDouble_piCharacter :
    uniformCharacter ≤ piCharacter UniformUltrafilterDoubledCantor :=
  uniformDoubleDiagram.piCharacter (fun _ h ↦
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (mem_cofinite.mp h).countable)

theorem uniformDouble_character :
    character UniformUltrafilterDoubledCantor ≤ uniformCharacter :=
  uniformDoubleDiagram.character (aleph0_lt_aleph_one.le.trans Layer.uniform_large)

theorem uniformDouble_weight :
    weight UniformUltrafilterDoubledCantor = max 𝔠 uniformCharacter := by
  have hc := (card_le_iff aleph0_le_continuum).mpr uniformDouble_size.le
  exact le_antisymm ((weight_le_max_card_character _).trans
    (max_le_max hc uniformDouble_character))
    (max_le uniformDoubleDiagram.continuum_le_weight (uniformDouble_piCharacter.trans
      ((piCharacter_le_piWeight _).trans (piWeight_le_weight _))))

theorem uniformDouble_pseudocharacter : pseudocharacter UniformUltrafilterDoubledCantor ≤ ℵ₀ :=
  uniformDoubleDiagram.pseudocharacter _ UniformUltrafilterOmegaOne.tail_mem_ultra
    (fun i ↦ ⟨i.2 + 1, Nat.not_succ_le_self _⟩)

assert_standard_axioms uniformDouble_weight
assert_standard_axioms uniformDouble_pseudocharacter

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.StandardStoneDoubleCells
section _Consolidated_007

/-!
# Cellularity and extent in the uniform ultrafilter doubled Cantor space

The ultrafilter core and the open Cantor copy form a dense union.
Any disjoint open family has at most one member meeting the core,
and only countably many meeting the Cantor copy. A horizontal layer
of the core remains closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter UniformUltrafilterDoubledCantor

private theorem open_core : IsOpenEmbedding core := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr ?_) core_injective ?_
  · intro U ho
    rcases (core ⁻¹' U).eq_empty_or_nonempty with h | ⟨x, hx⟩
    · rw [h]
      exact isOpen_empty
    exact Or.inl (ho.1 ⟨x, hx⟩)
  intro A ha
  rcases UniformUltrafilterOmegaOne.isOpen_iff.mp ha with h | rfl
  · exact uniformDoubleDiagram.open_d _ h
  simp

theorem uniformDouble_tightness : ℵ₁ ≤ tightness UniformUltrafilterDoubledCantor :=
  uniform_tightness.trans (tightness_le_of_isEmbedding open_core.isEmbedding)

theorem uniformDouble_extent : ℵ₁ ≤ extent UniformUltrafilterDoubledCantor := by
  let g : OmegaOne → UniformUltrafilterDoubledCantor := fun a ↦ core (a, 0)
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst (core_injective h)
  have hm : core ⁻¹' (range g)ᶜ ∈ F := by
    refine mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1) ?_
    intro x hx
    rintro ⟨a, ha⟩
    have h : (a, 0) = x := core_injective ha
    subst x
    exact Nat.not_succ_le_zero 0 hx
  have hop (S : Set UniformUltrafilterDoubledCantor) (hs : (range g)ᶜ ⊆ S) : IsOpen S := by
    have hb (c) : base c ∈ S := hs (by simp [g])
    have ht (c) : dup c ∈ S := hs (by simp [g])
    have hf : core ⁻¹' S ∈ F := mem_of_superset hm (preimage_mono hs)
    refine ⟨fun _ ↦ hf, ?_, fun _ _ ↦ ⟨Set.univ, isOpen_univ, mem_univ _,
      fun c _ ↦ ht c, fun c _ _ ↦ hb c, hf⟩⟩
    rw [show base ⁻¹' S = Set.univ from eq_univ_of_forall hb]
    exact isOpen_univ
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  apply mk_le_extent (isOpen_compl_iff.mp (hop _ Subset.rfl))
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, hop _ (subset_insert x _), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro y ⟨hy, h⟩
  exact hy.resolve_right (fun hn ↦ hn h)

theorem uniformDouble_cellularity : cellularity UniformUltrafilterDoubledCantor ≤ ℵ₀ := by
  obtain ⟨B, hb, hc⟩ := Doubled.c_basis
  have : Countable B := mk_le_aleph0_iff.mp hc
  rw [cellularity_le_iff le_rfl]
  intro U ho hd
  have h (u : U) : ∃ i : Option B,
      (i = none → core ⁻¹' u.val ∈ F) ∧
      ∀ b, i = some b → b.val.Nonempty ∧ base '' b.val ⊆ u.val := by
    obtain ⟨hU, hx⟩ := ho _ u.property
    rcases hx with ⟨x | x | x, hx⟩
    · exact ⟨none, fun _ ↦ hU.1 ⟨x, hx⟩, by simp⟩
    · obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open
        (show x ∈ base ⁻¹' u.val from hx) hU.2.1
      refine ⟨some ⟨V, hv⟩, by simp, fun b h ↦ ?_⟩
      obtain rfl := Option.some.inj h
      exact ⟨⟨x, hm⟩, image_subset_iff.mpr hs⟩
    obtain ⟨_, _, _, _, _, hf⟩ := hU.2.2 x hx
    exact ⟨none, fun _ ↦ hf, by simp⟩
  choose f hf hg using h
  have hi : Function.Injective f := by
    intro u v huv
    by_contra hn
    have hd' : Disjoint u.val v.val :=
      hd u.property v.property (fun he ↦ hn (Subtype.ext he))
    cases hfu : f u with
    | none =>
      obtain ⟨i, hu, hv⟩ := Ultrafilter.nonempty_of_mem
        (inter_mem (hf u hfu) (hf v (huv.symm.trans hfu)))
      exact disjoint_left.mp hd' hu hv
    | some b =>
      obtain ⟨⟨x, hx⟩, hu⟩ := hg u b hfu
      have hv := (hg v b (huv.symm.trans hfu)).2
      exact disjoint_left.mp hd' (hu (mem_image_of_mem _ hx)) (hv (mem_image_of_mem _ hx))
  exact (mk_le_of_injective hi).trans mk_le_aleph0

assert_standard_axioms uniformDouble_extent
assert_standard_axioms uniformDouble_cellularity

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.StandardStoneHorizontal
section _Consolidated_008

/-!
# Limits of horizontal layers in the uniform ultrafilter topology

Both extensions have the same weight and character. Where only one
layer receives its own limit, another layer remains closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

section SigmaCompact

open SigmaCompactUniformUltrafilterOmegaOne

private theorem sigmaUniform_profile : Layer.Profile SigmaCompactUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_range tip).mono (by rintro (a | n) h <;> simp_all)
  · exact ⟨tip 0, by simp⟩
  · rintro (x | n) hx
    · exact (hx (mem_range_self x)).elim
    refine Layer.of_finite mk_omegaOne (fun a ↦ core (a, n)) (by simp) ?_ ?_
    · intro U ho hx
      exact (ho.resolve_left (nonempty_of_mem hx).ne_empty).2 n hx
    intro b hb A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), ?_⟩
    intro m hm
    obtain rfl : m = n := by simpa using hm
    refine hb.subset fun i hi ↦ ?_
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem sigmaUniform_size : #SigmaCompactUniformUltrafilterOmegaOne = ℵ₁ :=
  sigmaUniform_profile.size

theorem sigmaUniform_character :
    character SigmaCompactUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  sigmaUniform_profile.character

theorem sigmaUniform_piCharacter :
    uniformCharacter ≤ piCharacter SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.piCharacter

theorem sigmaUniform_pseudocharacter :
    ℵ₁ ≤ pseudocharacter SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.pseudocharacter

theorem sigmaUniform_tightness : ℵ₁ ≤ tightness SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.tightness

theorem sigmaUniform_spread : ℵ₁ ≤ spread SigmaCompactUniformUltrafilterOmegaOne :=
  sigmaUniform_profile.spread

assert_standard_axioms sigmaUniform_profile

end SigmaCompact

section NonHomogeneous

open NonHomogeneousUniformUltrafilterOmegaOne

private theorem nonHomogeneousUniform_profile :
    Layer.Profile NonHomogeneousUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_singleton infty).mono (by rintro (a | _) h <;> simp_all)
  · exact ⟨infty, by simp⟩
  · rintro (x | _) hx
    · exact (hx (mem_range_self x)).elim
    refine Layer.of_finite mk_omegaOne (fun a ↦ core (a, 0)) (by simp) ?_ ?_
    · intro U ho hx
      exact (ho.resolve_left (nonempty_of_mem hx).ne_empty).2 hx
    intro b hb A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), fun _ ↦ hb.subset ?_⟩
    intro i hi
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem nonHomogeneousUniform_size : #NonHomogeneousUniformUltrafilterOmegaOne = ℵ₁ :=
  nonHomogeneousUniform_profile.size

theorem nonHomogeneousUniform_character :
    character NonHomogeneousUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  nonHomogeneousUniform_profile.character

theorem nonHomogeneousUniform_piCharacter :
    uniformCharacter ≤ piCharacter NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.piCharacter

theorem nonHomogeneousUniform_pseudocharacter :
    ℵ₁ ≤ pseudocharacter NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.pseudocharacter

theorem nonHomogeneousUniform_tightness : ℵ₁ ≤ tightness NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.tightness

theorem nonHomogeneousUniform_spread : ℵ₁ ≤ spread NonHomogeneousUniformUltrafilterOmegaOne :=
  nonHomogeneousUniform_profile.spread

theorem nonHomogeneousUniform_extent : ℵ₁ ≤ extent NonHomogeneousUniformUltrafilterOmegaOne := by
  let g : OmegaOne → NonHomogeneousUniformUltrafilterOmegaOne := fun a ↦ core (a, 1)
  have hi : Function.Injective g := fun _ _ h ↦ congrArg Prod.fst (core_injective h)
  have hm : core ⁻¹' (range g)ᶜ ∈ F := by
    refine mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 2) ?_
    intro x hx
    rintro ⟨a, ha⟩
    have h : (a, 1) = x := core_injective ha
    subst x
    exact Nat.not_succ_le_self 1 hx
  have hop (S : Set NonHomogeneousUniformUltrafilterOmegaOne) (hs : (range g)ᶜ ⊆ S) :
      IsOpen S := by
    refine Or.inr ⟨mem_of_superset hm (preimage_mono hs), fun _ ↦ finite_empty.subset ?_⟩
    intro i hi
    apply (hi (hs ?_)).elim
    rintro ⟨a, he⟩
    exact Nat.one_ne_zero (congrArg Prod.snd (core_injective he))
  rw [← mk_omegaOne, ← mk_range_eq _ hi]
  apply mk_le_extent (isOpen_compl_iff.mp (hop _ Subset.rfl))
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, hop _ (subset_insert x _), Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨mem_insert _ _, hx⟩)⟩
  rintro y ⟨hy, h⟩
  exact hy.resolve_right (fun hn ↦ hn h)

assert_standard_axioms nonHomogeneousUniform_profile
assert_standard_axioms nonHomogeneousUniform_extent

end NonHomogeneous

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.StandardStoneUnbounded
section _Consolidated_009

/-!
# Compact and Lindelöf extensions of the uniform ultrafilter topology

The neighbourhoods of the additional point omit finitely many or
countably many points of the core. Both families admit a basis of
size at most ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology Filter

namespace TopologyByExample.Cardinals.Standard

section Compact

open CompactUniformUltrafilterOmegaOne

private theorem compactUniform_profile : Layer.Profile CompactUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_singleton infty).mono (by rintro (a | _) h <;> simp_all)
  · exact ⟨infty, by simp⟩
  · rintro (x | _) hx
    · exact (hx (mem_range_self x)).elim
    refine Layer.of_finite uniform_size core (by simp) ?_ ?_
    · intro U ho hx
      exact (ho.resolve_left (nonempty_of_mem hx).ne_empty).2 hx
    intro b hb A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), fun _ ↦ hb.subset ?_⟩
    intro i hi
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem compactUniform_size : #CompactUniformUltrafilterOmegaOne = ℵ₁ :=
  compactUniform_profile.size

theorem compactUniform_character :
    character CompactUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  compactUniform_profile.character

theorem compactUniform_piCharacter :
    uniformCharacter ≤ piCharacter CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.piCharacter

theorem compactUniform_pseudocharacter : ℵ₁ ≤ pseudocharacter CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.pseudocharacter

theorem compactUniform_tightness : ℵ₁ ≤ tightness CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.tightness

theorem compactUniform_spread : ℵ₁ ≤ spread CompactUniformUltrafilterOmegaOne :=
  compactUniform_profile.spread

assert_standard_axioms compactUniform_profile

end Compact

section Lindelof

open LindelofUniformUltrafilterOmegaOne

private theorem lindelofUniform_profile : Layer.Profile LindelofUniformUltrafilterOmegaOne := by
  apply Layer.profile core_injective
  · intro A hA
    refine Or.inr ⟨mem_of_superset hA (subset_preimage_image _ _), ?_⟩
    simp
  · exact fun _ ho hn ↦ (ho.resolve_left hn.ne_empty).1
  · exact (countable_singleton infty).mono (by rintro (a | _) h <;> simp_all)
  · exact ⟨infty, by simp⟩
  · rintro (x | _) hx
    · exact (hx (mem_range_self x)).elim
    obtain ⟨B, hb, hc, hr⟩ := CountableCover.alephOne uniform_size.le
    refine ⟨_, core, B, uniform_size, hb, by simp, hc, ?_, ?_⟩
    · intro U ho hx
      obtain ⟨b, hB, hb⟩ := hr _ ((ho.resolve_left (nonempty_of_mem hx).ne_empty).2 hx)
      exact ⟨b, hB, image_subset_iff.mpr (compl_subset_comm.mp hb)⟩
    intro b hB A hA
    refine Or.inr ⟨mem_of_superset hA (fun i hi ↦ mem_insert_of_mem _
      (Or.inl (mem_image_of_mem _ hi))), fun _ ↦ (hc b hB).mono ?_⟩
    intro i hi
    exact by_contra fun hn ↦ hi (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ hn)))

theorem lindelofUniform_size : #LindelofUniformUltrafilterOmegaOne = ℵ₁ :=
  lindelofUniform_profile.size

theorem lindelofUniform_character :
    character LindelofUniformUltrafilterOmegaOne ≤ uniformCharacter :=
  lindelofUniform_profile.character

theorem lindelofUniform_piCharacter :
    uniformCharacter ≤ piCharacter LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.piCharacter

theorem lindelofUniform_pseudocharacter : ℵ₁ ≤ pseudocharacter LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.pseudocharacter

theorem lindelofUniform_tightness : ℵ₁ ≤ tightness LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.tightness

theorem lindelofUniform_spread : ℵ₁ ≤ spread LindelofUniformUltrafilterOmegaOne :=
  lindelofUniform_profile.spread

assert_standard_axioms lindelofUniform_profile

end Lindelof

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.StandardStoneValues
section _Consolidated_010

/-!
# Stone–Čech compactifications of ℕ, ω₁ and the discrete reals

The natural number remainder has strictly larger cellularity than βℕ
and contains a copy of it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open StoneCechRemainder StoneCechNaturals

theorem beta_nat_spread : 𝔠 ≤ spread (Ultrafilter ℕ) := by
  simpa only [mk_nat, two_power_aleph0] using power_le_spread_ultrafilter ℕ

theorem beta_nat_tightness : 𝔠 ≤ tightness (Ultrafilter ℕ) := by
  simpa only [mk_nat, two_power_aleph0] using power_le_tightness_ultrafilter ℕ

theorem beta_one_size : #StoneCechOmegaOne.Space = 2 ^ (2 ^ ℵ₁ : Cardinal.{0}) := by
  simpa only [mk_omegaOne] using (mk_ultrafilter_of_infinite (α := OmegaOne))

theorem beta_one_piWeight : piWeight StoneCechOmegaOne.Space ≤ ℵ₁ := by
  simpa only [mk_omegaOne] using piWeight_ultrafilter_le OmegaOne

theorem beta_one_piCharacter : ℵ₁ ≤ piCharacter StoneCechOmegaOne.Space := by
  simpa only [mk_omegaOne] using mk_le_piCharacter_ultrafilter OmegaOne

theorem beta_one_spread : 2 ^ ℵ₁ ≤ spread StoneCechOmegaOne.Space := by
  simpa only [mk_omegaOne] using power_le_spread_ultrafilter OmegaOne

theorem beta_one_weight : weight StoneCechOmegaOne.Space ≤ 2 ^ ℵ₁ := by
  simpa only [mk_omegaOne] using weight_ultrafilter_le OmegaOne

theorem beta_one_tightness : 2 ^ ℵ₁ ≤ tightness StoneCechOmegaOne.Space := by
  simpa only [mk_omegaOne] using power_le_tightness_ultrafilter OmegaOne

theorem beta_real_size : #StoneCechUncountable.Space = 2 ^ (2 ^ 𝔠 : Cardinal.{0}) := by
  simpa only [mk_real] using (mk_ultrafilter_of_infinite (α := ℝ))

theorem beta_real_cellularity : 𝔠 ≤ cellularity StoneCechUncountable.Space := by
  simpa only [mk_real] using mk_le_cellularity_ultrafilter ℝ

theorem beta_real_piWeight : piWeight StoneCechUncountable.Space ≤ 𝔠 := by
  simpa only [mk_real] using piWeight_ultrafilter_le ℝ

theorem beta_real_piCharacter : 𝔠 ≤ piCharacter StoneCechUncountable.Space := by
  simpa only [mk_real] using mk_le_piCharacter_ultrafilter ℝ

theorem beta_real_spread : 2 ^ 𝔠 ≤ spread StoneCechUncountable.Space := by
  simpa only [mk_real] using power_le_spread_ultrafilter ℝ

theorem beta_real_weight : weight StoneCechUncountable.Space ≤ 2 ^ 𝔠 := by
  simpa only [mk_real] using weight_ultrafilter_le ℝ

theorem beta_real_tightness : 2 ^ 𝔠 ≤ tightness StoneCechUncountable.Space := by
  simpa only [mk_real] using power_le_tightness_ultrafilter ℝ

/-- The almost disjoint family of branches provides continuum many
pairwise disjoint nonempty opens in the remainder. -/
theorem remainder_cellularity : 𝔠 ≤ cellularity StoneCechRemainder := by
  let U := fun f : ℕ → Bool ↦ basicSet (range (branchCode f))
  have hne (f : ℕ → Bool) : (U f).Nonempty :=
    ⟨branchPoint f, range_branchCode_mem f⟩
  have hi : Function.Injective U := by
    intro f g h
    by_contra hfg
    have hd : Disjoint (U f) (U g) := pairwise_disjoint_branch_basic hfg
    rw [h] at hd
    exact (hne g).ne_empty (disjoint_self.mp hd)
  have hc : 𝔠 = #(range U) := by
    rw [mk_range_eq U hi, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]
  rw [hc]
  apply mk_le_cellularity
  · rintro _ ⟨f, rfl⟩
    exact ⟨(isClopen_basicSet _).isOpen, hne f⟩
  · rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ h
    exact pairwise_disjoint_branch_basic (fun he ↦ h (congrArg U he))

/-- The closed copy of βℕ in the remainder already has full tightness. -/
theorem remainder_tightness : 𝔠 ≤ tightness StoneCechRemainder :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding
    isClosedEmbedding_betaEmbedding.isEmbedding)

assert_standard_axioms remainder_cellularity
assert_standard_axioms remainder_tightness
assert_standard_axioms beta_one_size
assert_standard_axioms beta_real_size

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_010

-- Source: TopologyByExample.Cardinals.StandardNovak
section _Consolidated_011

/-!
# Tightness and spread of Novák's space

The three-coordinate argument for uncountable tightness transfers the full
tightness of the ambient Stone–Čech compactification. Two of the coordinates
alone suffice for spread.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open NovakSpace NovakAccumulation

private abbrev K := Ultrafilter ℕ

/-- Every infinite closed subset of βℕ contains another point of Novák's
space even after any specified point is removed. -/
theorem novak_meets {F : Set (Ultrafilter ℕ)} (hf : IsClosed F) (hi : F.Infinite)
    (x : Ultrafilter ℕ) : ∃ y ∈ underlying, y ∈ F ∧ y ≠ x := by
  obtain ⟨B, hB, hc, hb⟩ := hi.exists_subset_countable_infinite
  let C := B ∪ ({x} ∩ F)
  have hs : C ⊆ F := union_subset hB inter_subset_right
  have hC : C.Countable := hc.union ((countable_singleton _).mono inter_subset_left)
  obtain ⟨y, hy, hcl, hn⟩ := meets_accumulation ⟨C, hC, hb.mono subset_union_left⟩
  have hF := closure_minimal hs hf hcl
  exact ⟨y, Or.inr hy, hF, fun he ↦ hn (Or.inr ⟨he, hF⟩)⟩

private theorem infinite_of_full {F : Set K} {f : K → K}
    (h : ∀ y, ∃ x ∈ F, f x = y) : F.Infinite := by
  intro hf
  exact principals_infinite ((hf.image f).subset (fun y _ ↦ h y))

theorem novak_squareMap : ∃ g : Ultrafilter ℕ → Ultrafilter ℕ × Ultrafilter ℕ, Continuous g ∧
    ∀ y, ∃ x ∈ underlying, g x = y := by
  have : SeparableSpace K := StoneCechNaturals.separableSpace
  obtain ⟨f, hf, hs⟩ := exists_surjection_ultrafilter (Y := (K × K) × K)
    (X := ℕ) (by rw [mk_nat, density_eq_aleph0_iff.mpr inferInstance])
  refine ⟨fun x ↦ (f x).1, hf.fst, fun y ↦ ?_⟩
  have hi : ((fun x ↦ (f x).1) ⁻¹' {y}).Infinite := by
    apply infinite_of_full (f := fun x ↦ (f x).2)
    intro z
    obtain ⟨x, hx⟩ := hs (y, z)
    exact ⟨x, congrArg Prod.fst hx, congrArg Prod.snd hx⟩
  obtain ⟨x, hx, he, -⟩ := novak_meets (isClosed_singleton.preimage hf.fst) hi y.1
  exact ⟨x, hx, he⟩

theorem novak_spread : 𝔠 ≤ spread Carrier := by
  obtain ⟨g, hg, hp⟩ := novak_squareMap
  refine beta_nat_spread.trans (spread_le_of_continuous_surjective
    (hg.fst.comp (continuous_subtypeVal (p := fun x ↦ x ∈ underlying))) ?_)
  intro y
  obtain ⟨x, hx, he⟩ := hp (y, y)
  exact ⟨⟨x, hx⟩, congrArg Prod.fst he⟩

theorem novak_tightness : 𝔠 ≤ tightness Carrier := by
  obtain ⟨g, hg, hp⟩ := novak_squareMap
  refine beta_nat_tightness.trans ?_
  rw [tightness_le_iff (aleph0_le_tightness _)]
  intro A p hA
  let B := {x : Carrier | (g x.val).1 ∈ A}
  let L := closure (Subtype.val '' B)
  have hL : IsClosed L := isClosed_closure
  have hcov : A ×ˢ (univ : Set K) ⊆ g '' L := by
    rintro ⟨a, z⟩ ⟨ha, -⟩
    obtain ⟨x, hx, hxg⟩ := hp (a, z)
    refine ⟨x, subset_closure ⟨⟨x, hx⟩, ?_, rfl⟩, hxg⟩
    change (g x).1 ∈ A
    rwa [hxg]
  let F := L ∩ (fun x ↦ (g x).1) ⁻¹' {p}
  have hF : F.Infinite := by
    apply infinite_of_full (f := fun x ↦ (g x).2)
    intro z
    have hz : (p, z) ∈ closure (A ×ˢ (univ : Set K)) := by
      rw [closure_prod_eq, closure_univ]
      exact ⟨hA, trivial⟩
    obtain ⟨x, hx, hxg⟩ := closure_minimal hcov (hL.isCompact.image hg).isClosed hz
    exact ⟨x, ⟨hx, congrArg Prod.fst hxg⟩, congrArg Prod.snd hxg⟩
  obtain ⟨x, hx, ⟨hxL, hxp⟩, -⟩ :=
    novak_meets (hL.inter (isClosed_singleton.preimage hg.fst)) hF p
  have hcl : (⟨x, hx⟩ : Carrier) ∈ closure B := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    exact hxL
  obtain ⟨C, hc, hcnt, hmem⟩ := (tightness_le_iff
    (X := Carrier) (aleph0_le_tightness _)).mp le_rfl _ _ hcl
  let k : Carrier → K := fun y ↦ (g y.val).1
  refine ⟨k '' C, image_subset_iff.mpr hc, mk_image_le.trans hcnt, ?_⟩
  have he : k ⟨x, hx⟩ = p := hxp
  rw [← he]
  exact image_closure_subset_closure_image (hg.fst.comp continuous_subtypeVal)
    (mem_image_of_mem k hmem)

/-- The principal points in Novák's space. -/
def novakNat (n : ℕ) : Carrier := ⟨pure n, Or.inl (mem_range_self n)⟩

theorem novakNat_open (n : ℕ) : IsOpen ({novakNat n} : Set Carrier) := by
  have he : ({novakNat n} : Set Carrier) = Subtype.val ⁻¹' {pure n} := by
    ext x
    exact Subtype.val_injective.eq_iff.symm
  rw [he]
  exact (isOpen_singleton_pure ℕ n).preimage continuous_subtypeVal

theorem novakNat_dense : DenseRange novakNat := by
  intro x
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  exact closure_mono (show principals ⊆ Subtype.val '' range novakNat by
    rintro _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self n, rfl⟩) (denseRange_pure x.val)

theorem novak_piWeight : piWeight Carrier ≤ ℵ₀ := by
  rw [piWeight_le_iff le_rfl]
  refine ⟨range fun n : ℕ ↦ ({novakNat n} : Set Carrier), ⟨?_, ?_⟩,
    mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨novakNat_open n, singleton_nonempty _⟩
  intro U ho hn
  obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp novakNat_dense _ ho hn
  exact ⟨_, mem_range_self n, singleton_subset_iff.mpr hm⟩

assert_standard_axioms novak_spread
assert_standard_axioms novak_tightness
assert_standard_axioms novak_piWeight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_011

-- Source: TopologyByExample.Cardinals.StandardNovakCharacter
section _Consolidated_012

/-!
# Pseudocharacter and Lindelöf degree of Novák's space

A closed set meeting Novák's space in at most one point is finite. This
allows us to lift isolating families to the compactification, and to
isolate omitted points by covers of the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open NovakSpace NovakInvolution

private abbrev K_m012 := Ultrafilter ℕ

private theorem shrink {U : Set K_m012} {x : K_m012} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set K_m012, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨_, ⟨A, rfl⟩, hA, hs⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hx ho
  exact ⟨_, ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩, hA, hs⟩

private theorem isolate {k : Cardinal.{0}} (hk : ℵ₀ ≤ k) (x : K_m012) {I : Type}
    (hi : #I ≤ k) (V : I → Set K_m012) (ho : ∀ i, IsClopen (V i)) (hx : ∀ i, x ∈ V i)
    (hs : ∀ y ∈ underlying, (∀ i, y ∈ V i) → y = x) :
    ∃ B : Set (Set K_m012), (∀ b ∈ B, IsClopen b) ∧ ⋂₀ B = {x} ∧ #B ≤ k := by
  let F := ⋂ i, V i
  have hf : F.Finite := by
    by_contra h
    obtain ⟨y, hy, hyF, hn⟩ := novak_meets (isClosed_iInter fun i ↦ (ho i).1) h x
    exact hn (hs y hy (mem_iInter.mp hyF))
  obtain ⟨W, hw, hW, ht⟩ := shrink
    (hf.sdiff (t := {x})).isClosed.isOpen_compl (show x ∈ (F \ {x})ᶜ from fun h ↦ h.2 rfl)
  refine ⟨insert W (range V), ?_, ?_, mk_insert_le.trans
    ((add_le_add (mk_range_le.trans hi) (one_lt_aleph0.le.trans hk)).trans_eq (add_eq_self hk))⟩
  · rintro _ (rfl | ⟨i, rfl⟩)
    · exact hw
    · exact ho i
  rw [sInter_insert, sInter_range]
  exact Subset.antisymm (fun _ h ↦ by_contra fun hn ↦ ht h.1 ⟨h.2, hn⟩)
    (singleton_subset_iff.mpr ⟨hW, mem_iInter.mpr hx⟩)

private theorem novak_character_le : character Carrier ≤ pseudocharacter Carrier := by
  have hk := aleph0_le_pseudocharacter Carrier
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := Carrier) hk).mp le_rfl x
  have hm : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  have h (b : B) : ∃ V : Set K_m012, IsClopen V ∧ x.val ∈ V ∧ Subtype.val ⁻¹' V ⊆ b.val := by
    obtain ⟨W, hw, heq⟩ := isOpen_induced_iff.mp (ho _ b.property)
    have hx : x.val ∈ W := (show x ∈ Subtype.val ⁻¹' W by
      rw [heq]
      exact mem_sInter.mp hm _ b.property)
    obtain ⟨V, hv, hxV, hs⟩ := shrink hw hx
    exact ⟨V, hv, hxV, (preimage_mono hs).trans heq.subset⟩
  choose V hv hxv hs using h
  have heq : ∀ y ∈ underlying, (∀ i, y ∈ V i) → y = x.val := by
    intro y hy hyV
    have hym : (⟨y, hy⟩ : Carrier) ∈ ⋂₀ B :=
      mem_sInter.mpr fun b hB ↦ hs ⟨b, hB⟩ (hyV _)
    rw [he, mem_singleton_iff] at hym
    exact congrArg Subtype.val hym
  obtain ⟨C, hc, hC, hcnt⟩ := isolate hk x.val hb V hv hxv heq
  let W (F : Finset C) : Set Carrier := Subtype.val ⁻¹' (⋂ c ∈ F, c.val)
  refine ⟨range W, ?_, ?_, mk_range_le.trans
    ((mk_finset_le_max_aleph0 C).trans (max_le hk hcnt))⟩
  · rintro _ ⟨F, rfl⟩
    have hx : x.val ∈ ⋂₀ C := hC.symm ▸ mem_singleton _
    exact ⟨(isOpen_biInter_finset fun c _ ↦ (hc _ c.property).2).preimage
      continuous_subtypeVal, mem_iInter₂.mpr fun c _ ↦ mem_sInter.mp hx _ c.property⟩
  intro U hU hxU
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  have hcov : Oᶜ ⊆ ⋃ c : C, c.valᶜ := by
    intro y hy
    by_contra h
    have hm : y ∈ ⋂₀ C := mem_sInter.mpr fun c hc ↦ by_contra fun hn ↦
      h (mem_iUnion.mpr ⟨⟨c, hc⟩, hn⟩)
    rw [hC, mem_singleton_iff] at hm
    exact hy (hm.symm ▸ (show x.val ∈ O from hxU))
  obtain ⟨F, hF⟩ := hO.isClosed_compl.isCompact.elim_finite_subcover
    (fun c : C ↦ c.valᶜ) (fun c ↦ (hc _ c.property).1.isOpen_compl) hcov
  refine ⟨W F, mem_range_self F, fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨c, hF, hY⟩ := mem_iUnion₂.mp (hF (show y.val ∈ Oᶜ from hn))
  exact hY (mem_iInter₂.mp hy c hF)

theorem novak_pseudocharacter : 𝔠 ≤ pseudocharacter Carrier :=
  novak_tightness.trans ((tightness_le_character _).trans novak_character_le)

private theorem isolate_omitted (x : K_m012) (hx : x ∉ underlying) :
    ∃ B : Set (Set K_m012), (∀ b ∈ B, IsOpen b) ∧ ⋂₀ B = {x} ∧ #B ≤ lindelofDegree Carrier := by
  have h (y : Carrier) : ∃ V : Set K_m012, IsClopen V ∧ x ∈ V ∧ V ⊆ {y.val}ᶜ :=
    shrink isClosed_singleton.isOpen_compl (fun he ↦ hx (he.symm ▸ y.property))
  choose V hv hxv hs using h
  let U := fun y : Carrier ↦ (Subtype.val ⁻¹' (V y)ᶜ : Set Carrier)
  have hcov : (⋃ y, U y) = Set.univ := eq_univ_iff_forall.mpr fun y ↦
    mem_iUnion.mpr ⟨y, fun h ↦ hs y h rfl⟩
  obtain ⟨s, hcnt, he⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl
    (fun y ↦ (hv y).1.isOpen_compl.preimage continuous_subtypeVal) hcov
  rw [lift_id, lift_id] at hcnt
  obtain ⟨B, ho, hB, hb⟩ := isolate (aleph0_le_lindelofDegree _) x hcnt
    (fun y : s ↦ V y.val) (fun y ↦ hv _) (fun y ↦ hxv _) (by
      intro z hz hzV
      obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp
        (show (⟨z, hz⟩ : Carrier) ∈ ⋃ y ∈ s, U y by rw [he]; trivial)
      exact (hm (hzV ⟨y, hy⟩)).elim)
  exact ⟨B, fun b h ↦ (ho b h).2, hB, hb⟩

theorem novak_lindelofDegree : 𝔠 ≤ lindelofDegree Carrier := by
  refine beta_nat_tightness.trans ((tightness_le_character _).trans
    ((character_le_pseudocharacter_of_compact _).trans ?_))
  rw [pseudocharacter_le_iff (aleph0_le_lindelofDegree _)]
  intro x
  by_cases hx : x ∈ underlying
  · rcases hx with ⟨n, rfl⟩ | hx
    · exact ⟨{{pure n}}, by simpa using isOpen_singleton_pure ℕ n,
        sInter_singleton _, (le_aleph0_iff_set_countable.mpr
          (countable_singleton _)).trans (aleph0_le_lindelofDegree _)⟩
    have he : extension x ∉ underlying := by
      rintro (h | h)
      · exact disjoint_left.mp selected_disjoint_principals hx
          ((extension_mem_principals_iff _).mp h)
      · exact disjoint_left.mp selected_disjoint_image h ⟨x, hx, rfl⟩
    obtain ⟨B, ho, hB, hb⟩ := isolate_omitted (extension x) he
    refine ⟨Set.preimage extension '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, h, rfl⟩
      exact (ho _ h).preimage continuous_extension
    rw [sInter_image, ← preimage_sInter, hB]
    ext y
    exact extension_involutive.injective.eq_iff
  exact isolate_omitted x hx

assert_standard_axioms novak_pseudocharacter
assert_standard_axioms novak_lindelofDegree

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_012

-- Source: TopologyByExample.Cardinals.StandardStoneSplit
section _Consolidated_013

/-!
# Doubling a free ultrafilter and adjoining a point over two ultrafilters

Each space contains an embedded copy of βℕ. The upper bounds follow by
lifting clopen bases or singleton π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open TopologicalSpace

/-- A continuous injection pulls an isolating family back to an isolating family. -/
theorem pseudocharacter_le_of_injective {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space X] [T1Space Y] {f : X → Y}
    (hc : Continuous f) (hi : Function.Injective f) :
    pseudocharacter X ≤ pseudocharacter Y := by
  have hk := aleph0_le_pseudocharacter Y
  rw [pseudocharacter_le_iff hk]
  intro x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := Y) hk).mp le_rfl (f x)
  refine ⟨Set.preimage f '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact (ho _ hv).preimage hc
  rw [sInter_image, ← preimage_sInter, he]
  ext y
  exact hi.eq_iff

private theorem beta_size : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

private theorem beta_inf : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) :=
  aleph0_le_continuum.trans (cantor _).le

section Double

open DoubleUltrafilter WithOrigins

private theorem sheet : IsOpenEmbedding (chart false : Ultrafilter ℕ → Space) :=
  isOpenEmbedding_chart _

theorem doubleUltra_size : #Space = 2 ^ 𝔠 := by
  refine le_antisymm ?_ (beta_size.ge.trans (mk_le_of_injective sheet.injective))
  have h : Function.Surjective (fun p : Ultrafilter ℕ × Bool ↦ (mk p.1 p.2 : Space)) := by
    intro x
    obtain ⟨y, i, rfl⟩ := exists_mk x
    exact ⟨(y, i), rfl⟩
  refine (mk_le_of_surjective h).trans ?_
  rw [mk_prod, lift_id, lift_id, beta_size]
  exact (mul_le_mul' le_rfl (mk_le_aleph0.trans beta_inf)).trans_eq (mul_eq_self beta_inf)

theorem doubleUltra_spread : 𝔠 ≤ spread Space :=
  beta_nat_spread.trans (spread_le_of_isEmbedding sheet.isEmbedding)

theorem doubleUltra_tightness : 𝔠 ≤ tightness Space :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding sheet.isEmbedding)

theorem doubleUltra_pseudocharacter : 𝔠 ≤ pseudocharacter Space :=
  beta_nat_tightness.trans ((tightness_le_character _).trans
    ((character_le_pseudocharacter_of_compact _).trans
      (pseudocharacter_le_of_injective sheet.continuous sheet.injective)))

theorem doubleUltra_weight : weight Space ≤ 𝔠 := by
  have h : weight (Ultrafilter ℕ) ≤ 𝔠 := by
    simpa only [mk_nat, two_power_aleph0] using weight_ultrafilter_le ℕ
  obtain ⟨B, hb, hc⟩ := (weight_le_iff aleph0_le_continuum).mp h
  let V := fun p : Bool × B ↦ (chart p.1 '' p.2.val : Set Space)
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpenMap_chart p.1 _ (hb.isOpen p.2.property)
  · intro x U hx ho
    obtain ⟨y, i, rfl⟩ := exists_mk x
    obtain ⟨b, hB, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show y ∈ chart i ⁻¹' U from hx) (ho.preimage (continuous_chart i))
    exact ⟨_, mem_range_self (i, (⟨b, hB⟩ : B)), mem_image_of_mem _ hy,
      image_subset_iff.mpr hs⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) hc).trans_eq
    (mul_eq_self aleph0_le_continuum)

theorem doubleUltra_piWeight : piWeight Space ≤ ℵ₀ := by
  let V := fun p : Bool × ℕ ↦ (chart p.1 '' {pure p.2} : Set Space)
  refine (piWeight_le_iff le_rfl).mpr ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans mk_le_aleph0⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨isOpenMap_chart p.1 _ (isOpen_singleton_pure ℕ p.2),
      (singleton_nonempty _).image _⟩
  intro U ho hn
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, i, rfl⟩ := exists_mk x
  obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp denseRange_pure _
    (ho.preimage (continuous_chart i)) ⟨y, hx⟩
  exact ⟨_, mem_range_self (i, n), image_subset_iff.mpr (singleton_subset_iff.mpr hm)⟩

end Double

open BetaNWithOpenPoint

private theorem embedding_pt : IsEmbedding pt := by
  refine ⟨isInducing_iff_nhds.mpr (fun x ↦ le_antisymm
    (Filter.tendsto_iff_comap.mp (continuous_pt.tendsto x)) ?_), fun _ _ h ↦ pt.inj h⟩
  intro U hU
  obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hU
  exact Filter.mem_comap.mpr ⟨_, (isOpen_ext (b := True) ho (fun _ ↦ trivial)).mem_nhds hx, hs⟩

theorem betaOpen_size : #BetaNWithOpenPoint = 2 ^ 𝔠 := by
  refine le_antisymm ?_ (beta_size.ge.trans (mk_le_of_injective embedding_pt.injective))
  have he : Set.univ ⊆ range pt ∪ {r} := by
    rintro (x | _) _
    exacts [Or.inl (mem_range_self x), Or.inr rfl]
  rw [← mk_univ]
  exact (mk_le_mk_of_subset he).trans ((mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans_eq beta_size)
      ((le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans beta_inf)).trans_eq
        (add_eq_self beta_inf)))

theorem betaOpen_spread : 𝔠 ≤ spread BetaNWithOpenPoint :=
  beta_nat_spread.trans (spread_le_of_isEmbedding embedding_pt)

theorem betaOpen_tightness : 𝔠 ≤ tightness BetaNWithOpenPoint :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding embedding_pt)

private def liftOpen (A : Set (Ultrafilter ℕ)) := BetaNWithOpenPoint.ext A
  (betaNP ∈ A ∨ betaNQ ∈ A)

theorem betaOpen_weight : weight BetaNWithOpenPoint ≤ 𝔠 := by
  have h : weight (Ultrafilter ℕ) ≤ 𝔠 := by
    simpa only [mk_nat, two_power_aleph0] using weight_ultrafilter_le ℕ
  obtain ⟨B, hb, hc⟩ := (weight_le_iff aleph0_le_continuum).mp h
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨insert {r} (liftOpen '' B), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (rfl | ⟨A, hA, rfl⟩)
    · exact isOpen_singleton_r
    exact isOpen_ext (hb.isOpen hA) id
  · intro x U hx ho
    cases x with
    | r => exact ⟨_, mem_insert _ _, mem_singleton _, singleton_subset_iff.mpr hx⟩
    | pt x =>
      obtain ⟨V, hV, hxV, hs⟩ := hb.exists_subset_of_mem_open
        (show x ∈ pt ⁻¹' U from hx) ho.1
      refine ⟨liftOpen V, mem_insert_of_mem _ (mem_image_of_mem _ hV), hxV, ?_⟩
      rintro (y | _) hy
      · exact hs hy
      exact ho.2 (Or.imp (fun h ↦ hs h) (fun h ↦ hs h) hy)
  exact mk_insert_le.trans ((add_le_add (mk_image_le.trans hc)
    (one_lt_aleph0.le.trans aleph0_le_continuum)).trans_eq (add_eq_self aleph0_le_continuum))

theorem betaOpen_piWeight : piWeight BetaNWithOpenPoint ≤ ℵ₀ := by
  let g := fun n : ℕ ↦ liftOpen {pure n}
  refine (piWeight_le_iff le_rfl).mpr ⟨insert {r} (range g), ⟨?_, ?_⟩,
    le_aleph0_iff_set_countable.mpr ((countable_range _).insert _)⟩
  · rintro _ (rfl | ⟨n, rfl⟩)
    · exact ⟨isOpen_singleton_r, singleton_nonempty _⟩
    exact ⟨isOpen_ext (isOpen_singleton_pure ℕ n) id, pt (pure n), rfl⟩
  rintro U ho ⟨x | _, hx⟩
  · obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp denseRange_pure _ ho.1 ⟨x, hx⟩
    refine ⟨g n, mem_insert_of_mem _ (mem_range_self _), ?_⟩
    rintro (y | _) hy
    · exact singleton_subset_iff.mpr hm hy
    have hs := singleton_subset_iff.mpr hm
    exact ho.2 (Or.imp (fun h ↦ hs h) (fun h ↦ hs h) hy)
  exact ⟨_, mem_insert _ _, singleton_subset_iff.mpr hx⟩

assert_standard_axioms betaOpen_weight
assert_standard_axioms betaOpen_piWeight
assert_standard_axioms doubleUltra_pseudocharacter
assert_standard_axioms doubleUltra_weight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_013

-- Source: TopologyByExample.Cardinals.StandardPlank
section _Consolidated_014

/-!
# Planks with a Fortissimo factor

Tightness and π-character both have upper bound ℵ₁ for the plank on
the real numbers. Its cellularity and pseudocharacter reach the continuum.
We also compute the versions with ℵ₁ points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u v

open Set Cardinal Topology TopologicalSpace OnePoint

namespace TopologyByExample.Cardinals.Standard

/-- Rectangles from a pair of local π-bases give a local π-base of the product. -/
theorem piCharacter_prod_le {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {κ : Cardinal.{u}} (hx : piCharacter X ≤ κ) (hy : piCharacter Y ≤ κ) :
    piCharacter (X × Y) ≤ κ := by
  have hk := (aleph0_le_piCharacter _).trans hx
  rw [piCharacter_le_iff hk]
  rintro ⟨x, y⟩
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff hk).mp hx x
  obtain ⟨C, ⟨hp, hs⟩, hc⟩ := (piCharacter_le_iff hk).mp hy y
  refine ⟨range (fun p : B × C ↦ p.1.val ×ˢ p.2.val), ⟨?_, ?_⟩, mk_range_le.trans ?_⟩
  · rintro _ ⟨⟨⟨b, h⟩, ⟨c, h'⟩⟩, rfl⟩
    exact ⟨(ho b h).1.prod (hp c h').1, (ho b h).2.prod (hp c h').2⟩
  · intro W hw hxy
    obtain ⟨U, V, hu, hv, hx, hy, hs'⟩ := isOpen_prod_iff.mp hw x y hxy
    obtain ⟨b, h, he⟩ := hr U hu hx
    obtain ⟨c, h', he'⟩ := hs V hv hy
    exact ⟨_, mem_range_self (⟨b, h⟩, ⟨c, h'⟩), (prod_mono he he').trans hs'⟩
  · rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hb hc).trans_eq (mul_eq_self hk)

/-- Tightness in the first factor and character in the second bound product tightness. -/
theorem tightness_prod_le {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {κ : Cardinal.{u}} (hx : tightness X ≤ κ) (hy : character Y ≤ κ) :
    tightness (X × Y) ≤ κ := by
  have hk := (aleph0_le_tightness _).trans hx
  rw [tightness_le_iff hk]
  rintro D ⟨x, y⟩ hd
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp hy y
  have select (b : B) : ∃ A ⊆ D, #A ≤ κ ∧ A ⊆ Prod.snd ⁻¹' b.val ∧
      x ∈ closure (Prod.fst '' A) := by
    let E := D ∩ Prod.snd ⁻¹' b.val
    have hx' : x ∈ closure (Prod.fst '' E) := by
      refine mem_closure_iff.mpr fun U hu hx ↦ ?_
      obtain ⟨p, hp, hpD⟩ := mem_closure_iff.mp hd _ (hu.prod (ho _ b.property).1)
        ⟨hx, (ho _ b.property).2⟩
      exact ⟨_, hp.1, p, ⟨hpD, hp.2⟩, rfl⟩
    obtain ⟨T, ht, htk, hxt⟩ := (tightness_le_iff hk).mp hx _ _ hx'
    have hex (t : T) : ∃ p ∈ E, p.1 = t.val := ht t.property
    choose f hf he using hex
    refine ⟨range f, range_subset_iff.mpr (fun t ↦ (hf t).1), mk_range_le.trans htk,
      range_subset_iff.mpr (fun t ↦ (hf t).2), closure_mono ?_ hxt⟩
    exact fun t h ↦ ⟨_, mem_range_self (⟨t, h⟩ : T), he ⟨t, h⟩⟩
  choose A hs hc ht hx' using select
  refine ⟨⋃ b, A b, iUnion_subset hs, (mk_iUnion_le _).trans
    ((mul_le_mul' hb (ciSup_le' hc)).trans_eq (mul_eq_self hk)), mem_closure_iff.mpr ?_⟩
  intro W hw hxy
  obtain ⟨U, V, hu, hv, hx, hy, hs'⟩ := isOpen_prod_iff.mp hw x y hxy
  obtain ⟨v, h, he⟩ := hr V hv hy
  let b : B := ⟨v, h⟩
  obtain ⟨_, hp, p, hpA, rfl⟩ := mem_closure_iff.mp (hx' b) _ hu hx
  exact ⟨p, hs' ⟨hp, he (ht b hpA)⟩, mem_iUnion.mpr ⟨b, hpA⟩⟩

private def fortCongr {X : Type u} {Y : Type v} (e : X ≃ Y) :
    Fortissimo X ≃ₜ Fortissimo Y where
  toEquiv := e.optionCongr
  continuous_toFun := continuous_def.mpr fun _ h ↦ Fortissimo.isOpen_iff.mpr fun hp ↦
    (Fortissimo.isOpen_iff.mp h hp).preimage e.injective
  continuous_invFun := continuous_def.mpr fun _ h ↦ Fortissimo.isOpen_iff.mpr fun hp ↦
    (Fortissimo.isOpen_iff.mp h hp).preimage e.symm.injective

private abbrev SeqOrd := Iio (Ordinal.omega0 + 1 : Ordinal.{0})

private theorem weight_seqOrd : weight SeqOrd = ℵ₀ := by
  have : SecondCountableTopology (OnePoint ℕ) :=
    weight_eq_aleph0_iff.mp ((weight_onePoint _).trans (weight_eq_aleph0_iff.mpr inferInstance))
  exact weight_eq_aleph0_iff.mpr
    TychonoffPlank.natHomeomorphIio.symm.isEmbedding.secondCountableTopology

private def plankHomeo (X : Type) :
    Fortissimo (ULift.{1} X) × SeqOrd ≃ₜ Fortissimo X × SeqOrd :=
  (fortCongr Equiv.ulift).prodCongr (Homeomorph.refl _)

private theorem mk_liftReal : #(ULift.{1} ℝ) = 𝔠 := by
  rw [mk_uLift, mk_real, lift_continuum]

theorem cellularity_dieudonne :
    𝔠 ≤ cellularity (Fortissimo ℝ × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  rw [← cellularity_homeomorph (plankHomeo ℝ)]
  exact (mk_liftReal.ge.trans (fortissimo_cellularity _)).trans
    (cellularity_le_of_continuous_surjective continuous_fst
      (fun x ↦ ⟨(x, TychonoffPlank.natHomeomorphIio ∞), rfl⟩))

theorem pseudocharacter_dieudonne :
    𝔠 ≤ pseudocharacter (Fortissimo ℝ × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := by
  rw [← pseudocharacter_homeomorph (plankHomeo ℝ)]
  exact (mk_liftReal.ge.trans (mk_le_of_injective Fortissimo.some_injective)).trans
    ((fortissimo_pseudocharacter _).trans (pseudocharacter_le_of_injective
      (continuous_id.prodMk (continuous_const (y := TychonoffPlank.natHomeomorphIio ∞)))
      (fun _ _ h ↦ congrArg Prod.fst h)))

theorem tightness_dieudonne :
    tightness (Fortissimo ℝ × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) ≤ ℵ₁ := by
  rw [← tightness_homeomorph (plankHomeo ℝ)]
  exact tightness_prod_le (fortissimo_tightness _) ((character_le_weight _).trans
    (weight_seqOrd.trans_le aleph0_lt_aleph_one.le))

theorem piCharacter_dieudonne :
    piCharacter (Fortissimo ℝ × Iio (Ordinal.omega0 + 1 : Ordinal.{0})) = ℵ₁ := by
  rw [← piCharacter_homeomorph (plankHomeo ℝ)]
  have hp : piCharacter (Fortissimo (ULift.{1} ℝ)) = ℵ₁ := fortissimo_piCharacter
  exact le_antisymm (piCharacter_prod_le hp.le ((piCharacter_le_character _).trans
    ((character_le_weight _).trans (weight_seqOrd.trans_le aleph0_lt_aleph_one.le))))
    (hp.ge.trans (piCharacter_le_of_isOpenMap isOpenMap_fst continuous_fst
      (fun x ↦ ⟨(x, TychonoffPlank.natHomeomorphIio ∞), rfl⟩)))

theorem weight_dieudonneOne : weight DieudonnePlankCardinality.AlephOnePlank ≤ ℵ₁ := by
  have : Nonempty SeqOrd := ⟨TychonoffPlank.natHomeomorphIio ∞⟩
  have hs : #(ULift.{1} FortissimoCardinalities.AlephOne) ≤ ℵ₁ := by
    rw [mk_uLift, mk_toType, Ordinal.card_omega, lift_aleph, Ordinal.lift_one]
  rw [← weight_homeomorph (plankHomeo FortissimoCardinalities.AlephOne), weight_prod]
  exact max_le (fortissimo_weight aleph0_lt_aleph_one.le hs (CountableCover.alephOne hs))
    (weight_seqOrd.trans_le aleph0_lt_aleph_one.le)

theorem piCharacter_dieudonneOne : ℵ₁ ≤ piCharacter DieudonnePlankCardinality.AlephOnePlank :=
  aleph_one_le_piCharacter_of_isOpenMap isOpenMap_fst continuous_fst
    (fun x ↦ ⟨(x, TychonoffPlank.natHomeomorphIio ∞), rfl⟩) fortissimo_one_piCharacter.ge

theorem weight_deletedDieudonne : weight DeletedDieudonnePlank ≤ ℵ₁ := by
  refine (weight_subtype_le _).trans ?_
  rw [weight_prod, weight_onePoint ℕ]
  exact max_le (fortissimo_weight aleph0_lt_aleph_one.le mk_omegaOne.le
    (CountableCover.alephOne mk_omegaOne.le))
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)

theorem piCharacter_deletedDieudonne : ℵ₁ ≤ piCharacter DeletedDieudonnePlank :=
  fortissimo_piCharacter.ge.trans (piCharacter_le_of_isOpenMap
    (isOpenMap_fst.comp isOpen_compl_singleton.isOpenMap_subtypeVal)
    (continuous_fst.comp continuous_subtypeVal)
    (fun x ↦ ⟨DeletedDieudonnePlank.mkNat x 0, rfl⟩))

theorem mk_openNatTychonoff : #OpenNatTychonoffPlank = ℵ₁ := by
  change #((Option OmegaOne × Option ℕ) ⊕ ℕ) = _
  rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_option, mk_option, mk_omegaOne,
    mk_nat, add_eq_max aleph0_lt_aleph_one.le, max_eq_left (one_le_aleph0.trans
      aleph0_lt_aleph_one.le), add_eq_max le_rfl, max_eq_left one_le_aleph0,
    Cardinal.mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero,
    add_eq_max aleph0_lt_aleph_one.le, max_eq_left aleph0_lt_aleph_one.le]

theorem weight_openNatTychonoff : weight OpenNatTychonoffPlank ≤ ℵ₁ := by
  refine (weight_openNat_le _).trans ?_
  rw [weight_prod, weight_onePoint ℕ]
  exact max_le weight_omegaOnePlusOne
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le)

theorem piCharacter_openNatTychonoff : ℵ₁ ≤ piCharacter OpenNatTychonoffPlank :=
  piCharacter_omegaOnePlusOne.trans ((piCharacter_le_of_isOpenMap
    isOpenMap_fst continuous_fst Prod.fst_surjective).trans
    (piCharacter_le_openEmbedding OpenNatExtension.isOpenEmbedding_inl))

assert_standard_axioms tightness_prod_le
assert_standard_axioms piCharacter_dieudonne
assert_standard_axioms pseudocharacter_dieudonne
assert_standard_axioms weight_dieudonneOne
assert_standard_axioms piCharacter_deletedDieudonne
assert_standard_axioms piCharacter_openNatTychonoff

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_014

-- Source: TopologyByExample.Cardinals.StandardFanProducts
section _Consolidated_015

/-!
# Products and countable powers of fans

A countable power retains countable π-character, as finite intersections of
inverse images of local π-bases supply a local π-base in the product. The
constant sequences form a closed copy of each Hausdorff factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Countable π-character passes to countable products. -/
theorem piCharacter_countable_product {I : Type} [Countable I] {X : I → Type}
    [∀ i, TopologicalSpace (X i)] (h : ∀ i, piCharacter (X i) ≤ ℵ₀) :
    piCharacter (∀ i, X i) ≤ ℵ₀ := by
  classical
  rw [piCharacter_le_iff le_rfl]
  intro x
  choose B hb hk using fun i ↦ (piCharacter_le_iff le_rfl).mp (h i) (x i)
  let _ : ∀ i, Countable (B i) := fun i ↦ (le_aleph0_iff_set_countable.mp (hk i)).to_subtype
  let J := Σ i, B i
  let C (p : J) := {z : ∀ i, X i | z p.1 ∈ p.2.val}
  let F (S : Finset J) := ⋂ p ∈ S, C p
  refine ⟨{U ∈ range F | U.Nonempty}, ⟨?_, ?_⟩,
    (mk_le_mk_of_subset (sep_subset _ _)).trans (mk_range_le.trans mk_le_aleph0)⟩
  · rintro _ ⟨⟨S, rfl⟩, hn⟩
    exact ⟨isOpen_biInter_finset fun p _ ↦
      ((hb p.1).1 _ p.2.property).1.preimage (continuous_apply p.1), hn⟩
  intro W hw hx
  obtain ⟨S, V, hv, hs⟩ := isOpen_pi_iff.mp hw x hx
  choose b hB hsub using fun i : S ↦
    (hb i).2 _ (hv i i.property).1 (hv i i.property).2
  let g (i : S) : J := ⟨i.val, b i, hB i⟩
  refine ⟨_, ⟨mem_range_self (f := F) (Finset.univ.image g), ?_⟩, ?_⟩
  · choose y hy using fun i : S ↦ ((hb i).1 _ (hB i)).2
    refine ⟨fun i ↦ if hi : i ∈ S then y ⟨i, hi⟩ else x i, mem_iInter₂.mpr ?_⟩
    intro p hp
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
    simpa [C, g, i.property] using hy i
  intro z hz
  apply hs
  intro i hi
  exact hsub ⟨i, hi⟩ (mem_iInter₂.mp hz _ (Finset.mem_image_of_mem g
    (Finset.mem_univ (⟨i, hi⟩ : S))))

namespace FanProduct

open CardinalCharacteristics CorePowerTransfers LargeFans

private abbrev Y := CoreProductTransfers.ContinuumSequentialFan

theorem character_eq : character (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) =
    dominatingReal := by
  rw [character_prod, Fan.character_eq, seq_character, max_eq_right
    (dominatingNumber_le_continuum.trans continuum_lt_dominatingReal.le)]

theorem cellularity_lower :
    𝔠 ≤ cellularity (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) :=
  seq_cellularity.trans (cellularity_le_of_continuous_surjective continuous_snd Prod.snd_surjective)

theorem extent_lower :
    𝔠 ≤ extent (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) := by
  have hc : IsClosedEmbedding (Prod.mk (β := Y) SequentialFan.vertex) := by
    refine ⟨isEmbedding_prodMkRight _, ?_⟩
    have he : range (Prod.mk (β := Y) SequentialFan.vertex) = Prod.fst ⁻¹' {SequentialFan.vertex} :=
      Set.ext fun p ↦ ⟨by rintro ⟨_, rfl⟩; rfl, fun h ↦
        ⟨p.2, Prod.ext (mem_singleton_iff.mp h).symm rfl⟩⟩
    rw [he]
    exact isClosed_singleton.preimage continuous_fst
  exact seq_extent.trans (extent_le_of_isClosedEmbedding hc)

theorem piCharacter_bound :
    piCharacter (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) ≤ ℵ₀ := by
  apply piCharacter_prod_le _ seq_piCharacter
  apply piCharacter_le_of_closure le_rfl
  intro x _
  refine ⟨{SequentialFan.vertex}ᶜ, mk_le_aleph0,
    fun _ h ↦ SequentialFan.isOpen_singleton_of_ne h, ?_⟩
  by_cases he : x = SequentialFan.vertex
  · rw [he, mem_closure_iff]
    intro U hu hv
    obtain ⟨n, hn⟩ := (SequentialFan.isOpen_iff.mp hu hv 0).exists_notMem
    exact ⟨_, of_not_not hn, SequentialFan.pt_ne_vertex 0 n⟩
  exact subset_closure he

theorem pseudocharacter_eq :
    pseudocharacter (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) = ℵ₀ := by
  rw [pseudocharacter_eq_aleph0_iff]
  rintro ⟨x, y⟩
  have hx : IsGδ ({x} : Set SequentialFan) := by
    simpa using (Set.to_countable ({x}ᶜ : Set SequentialFan)).isGδ_compl
  have hy := pseudocharacter_eq_aleph0_iff.mp (seq.pseudocharacter_eq.trans mk_nat) y
  rw [← singleton_prod_singleton]
  exact (hx.preimage continuous_fst).inter (hy.preimage continuous_snd)

theorem character_power : dominatingReal ≤ character (ℕ → RealCofiniteFan) :=
  cofinite_character.ge.trans (character_le_inducing isEmbedding_const_nat.isInducing)

theorem weight_power : weight (ℕ → RealCofiniteFan) ≤ dominatingReal := by
  have hk := aleph0_le_continuum.trans continuum_lt_dominatingReal.le
  apply weight_power_le (mk_nat.trans_le hk)
  apply (weight_le_max_card_character _).trans
  refine max_le ((card_le_iff hk).mpr ?_) cofinite_character.le
  let e : RealCofiniteFan → Option (ℝ × ℝ)
    | .vertex => none
    | .pt x y => some (x, y)
  have hi : Function.Injective e := by rintro (_ | ⟨_, _⟩) (_ | ⟨_, _⟩) <;> simp [e]
  apply (mk_le_of_injective hi).trans
  rw [mk_option, mk_prod, lift_id, mk_real, mul_eq_self aleph0_le_continuum,
    add_one_eq aleph0_le_continuum]
  exact continuum_lt_dominatingReal.le

theorem cellularity_power : 𝔠 ≤ cellularity (ℕ → RealCofiniteFan) :=
  cofinite_cellularity.trans (cellularity_le_of_continuous_surjective
    (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩))

theorem extent_power : 𝔠 ≤ extent (ℕ → RealCofiniteFan) := by
  let _ := LargeFans.cofinite.t2
  have hc : IsClosedEmbedding (Function.const ℕ (α := RealCofiniteFan)) := by
    refine ⟨isEmbedding_const_nat, ?_⟩
    have he : range (Function.const ℕ (α := RealCofiniteFan)) =
        ⋂ i : ℕ, {z : ℕ → RealCofiniteFan | z i = z 0} := by
      ext z
      rw [mem_iInter]
      exact ⟨by rintro ⟨_, rfl⟩ _; rfl, fun h ↦ ⟨z 0, funext fun i ↦ (h i).symm⟩⟩
    rw [he]
    exact isClosed_iInter fun i ↦ isClosed_eq (continuous_apply i) (continuous_apply 0)
  exact cofinite_extent.trans (extent_le_of_isClosedEmbedding hc)

theorem pseudocharacter_power : 𝔠 ≤ pseudocharacter (ℕ → RealCofiniteFan) := by
  let _ := LargeFans.cofinite.t2
  exact cofinite_pseudocharacter.ge.trans (pseudocharacter_le_injection
    isEmbedding_const_nat.continuous isEmbedding_const_nat.injective)

theorem piCharacter_power : piCharacter (ℕ → RealCofiniteFan) ≤ ℵ₀ :=
  piCharacter_countable_product (fun _ ↦ cofinite_piCharacter)

assert_standard_axioms piCharacter_power
assert_standard_axioms character_eq

end FanProduct

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_015

-- Source: TopologyByExample.Cardinals.StandardCofiniteFan
section _Consolidated_016

/-!
# Sequential fans inside the real cofinite fan

An injection of the spoke labels into the reals gives a closed embedding
of each sequential fan into the real cofinite fan, using natural numbers
as positions. Thus the product giving 𝔟* as its tightness embeds in the
countable power of the real cofinite fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace FanProduct

open CorePowerTransfers RealCofiniteFan

private theorem embeds {X I : Type} [TopologicalSpace X]
    (v : X) (p : I → ℕ → X) (hc : ∀ x, x = v ∨ ∃ i n, x = p i n)
    (ho : ∀ U : Set X, IsOpen U ↔ (v ∈ U → ∀ i, {n | p i n ∉ U}.Finite))
    (e : I ↪ ℝ) (f : X → RealCofiniteFan) (hv : f v = vertex)
    (hp : ∀ i n, f (p i n) = pt (n : ℝ) (e i)) : IsEmbedding f := by
  suffices IsClosedEmbedding f from this.isEmbedding
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · rw [continuous_def]
    intro U hu
    rw [ho]
    intro hx i
    have hf : {x | pt x (e i) ∉ U}.Finite := hu (hv ▸ (show f v ∈ U from hx)) (e i)
    refine (hf.preimage (Nat.cast_injective (R := ℝ)).injOn).subset ?_
    intro n hn
    exact fun h ↦ hn (show f (p i n) ∈ U by rw [hp]; exact h)
  · intro x y h
    rcases hc x with rfl | ⟨i, n, rfl⟩ <;> rcases hc y with rfl | ⟨j, m, rfl⟩
    · rfl
    · rw [hv, hp] at h
      cases h
    · rw [hp, hv] at h
      cases h
    rw [hp, hp] at h
    obtain ⟨hn, he⟩ := pt.inj h
    rw [e.injective he, Nat.cast_injective (R := ℝ) hn]
  intro D hd
  rw [← isOpen_compl_iff] at hd ⊢
  intro hx r
  have hdis : v ∈ Dᶜ := fun hv' ↦ hx ⟨v, hv', hv⟩
  have hf := (ho _).mp hd hdis
  by_cases he : r ∈ range e
  · obtain ⟨i, rfl⟩ := he
    refine ((hf i).image (Nat.cast : ℕ → ℝ)).subset ?_
    intro a ha
    obtain ⟨x, hD, he⟩ : pt a (e i) ∈ f '' D := of_not_not ha
    rcases hc x with rfl | ⟨j, n, rfl⟩
    · exact (hdis hD).elim
    rw [hp] at he
    obtain ⟨ha', he'⟩ := pt.inj he
    obtain rfl := e.injective he'
    exact ⟨n, fun h ↦ h hD, ha'⟩
  refine (finite_empty (α := ℝ)).subset ?_
  intro a ha
  obtain ⟨x, hD, he'⟩ : pt a r ∈ f '' D := of_not_not ha
  rcases hc x with rfl | ⟨j, n, rfl⟩
  · exact (hdis hD).elim
  rw [hp] at he'
  exact (he ⟨j, (pt.inj he').2⟩).elim

private theorem embeds_countable : ∃ f : SequentialFan → RealCofiniteFan, IsEmbedding f := by
  let f : SequentialFan → RealCofiniteFan
    | none => vertex
    | some (i, n) => pt n i
  exact ⟨f, embeds SequentialFan.vertex SequentialFan.pt SequentialFan.eq_vertex_or_exists_pt
    (fun _ ↦ SequentialFan.isOpen_iff) ⟨Nat.cast, Nat.cast_injective⟩ f rfl (fun _ _ ↦ rfl)⟩

/-- The sequential fan of size continuum embeds in the real cofinite fan. -/
theorem exists_embedding_continuumSequentialFan :
    ∃ f : CoreProductTransfers.ContinuumSequentialFan → RealCofiniteFan, IsEmbedding f := by
  obtain ⟨e⟩ : #(ℕ → ℕ) ≤ #ℝ := by
    rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0, mk_real]
  let f : CoreProductTransfers.ContinuumSequentialFan → RealCofiniteFan
    | none => vertex
    | some (i, n) => pt n (e i)
  refine ⟨f, embeds CoreProductTransfers.ContinuumSequentialFan.vertex
    CoreProductTransfers.ContinuumSequentialFan.pt ?_
    (fun _ ↦ CoreProductTransfers.ContinuumSequentialFan.isOpen_iff) e f rfl (fun _ _ ↦ rfl)⟩
  rintro (_ | ⟨i, n⟩)
  · exact Or.inl rfl
  exact Or.inr ⟨i, n, rfl⟩

theorem tightness_power : boundingStar ≤ tightness (ℕ → RealCofiniteFan) := by
  obtain ⟨_, he⟩ := embeds_countable
  obtain ⟨_, hf⟩ := exists_embedding_continuumSequentialFan
  let g (p : RealCofiniteFan × RealCofiniteFan) (n : ℕ) := if n = 0 then p.1 else p.2
  have hg : IsEmbedding g := by
    apply Function.LeftInverse.isEmbedding (f := fun x ↦ (x 0, x 1))
      (fun ⟨_, _⟩ ↦ by simp [g]) ((continuous_apply 0).prodMk (continuous_apply 1))
    apply continuous_pi
    intro n
    by_cases h : n = 0
    · simpa [g, h] using continuous_fst
    simpa [g, h] using continuous_snd
  exact tightness_eq.ge.trans (tightness_le_of_isEmbedding (hg.comp (he.prodMap hf)))

assert_standard_axioms tightness_power

end FanProduct

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_016

-- Source: TopologyByExample.Cardinals.StandardFanReduction
section _Consolidated_017

/-!
# Tightness of powers of the real cofinite fan

Replacing each point by a nonempty set of representatives in a sequential
fan allows closure witnesses to be transferred in arbitrary powers. At the
vertex we use the continuum many natural numbers in a distance code. A set
of these codes admitting a pointwise bound is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace FanProduct

open CorePowerTransfers NaturalsContinuumPower

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def ModelsAt (x : X) (y : Y) (R : X → Y → Prop) : Prop :=
  (∀ u, ∃ v, R u v) ∧
  (∀ V, IsOpen V → y ∈ V → IsOpen {u | ∃ v ∈ V, R u v} ∧ ∃ v ∈ V, R x v) ∧
  (∀ U, IsOpen U → x ∈ U → ∃ V, IsOpen V ∧ y ∈ V ∧
    ∀ u v, R u v → v ∈ V → u ∈ U)

private theorem models_power (I : Type) (h : ∀ x : X, ∃ y : Y, ∃ R, ModelsAt x y R) :
    tightness (I → X) ≤ tightness (I → Y) := by
  classical
  choose b R hr using h
  let κ := tightness (I → Y)
  have hk : ℵ₀ ≤ κ := aleph0_le_tightness _
  rw [tightness_le_iff hk]
  intro A x hx
  let B := {z : I → Y | ∃ u ∈ A, ∀ i, R (x i) (u i) (z i)}
  have hb : (fun i ↦ b (x i)) ∈ closure B := by
    rw [mem_closure_iff]
    intro W hw hy
    obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw _ hy
    let U (i : I) := {u | ∃ v ∈ V i, R (x i) u v}
    have hu (i : I) (hi : i ∈ F) : IsOpen (U i) ∧ x i ∈ U i :=
      (hr (x i)).2.1 (V i) (hv i hi).1 (hv i hi).2
    obtain ⟨u, hU, hA⟩ := mem_closure_iff.mp hx _ (isOpen_set_pi
      (s := U) F.finite_toSet (fun i hi ↦ (hu i hi).1)) (fun i hi ↦ (hu i hi).2)
    have he (i : I) : ∃ v, R (x i) (u i) v ∧ (i ∈ F → v ∈ V i) := by
      by_cases hi : i ∈ F
      · obtain ⟨v, hV, hR⟩ := hU i hi
        exact ⟨v, hR, fun _ ↦ hV⟩
      obtain ⟨v, hR⟩ := (hr (x i)).1 (u i)
      exact ⟨v, hR, fun h ↦ (hi h).elim⟩
    choose z hz hz' using he
    exact ⟨z, hs hz', u, hA, hz⟩
  obtain ⟨D, hd, hd', hy⟩ := (tightness_le_iff hk).mp le_rfl _ _ hb
  have he (z : D) : ∃ u ∈ A, ∀ i, R (x i) (u i) (z.val i) := hd z.property
  choose f hf hR using he
  refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hd', ?_⟩
  rw [mem_closure_iff]
  intro W hw hx'
  obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp hw _ hx'
  have he (i : I) : ∃ V, IsOpen V ∧ b (x i) ∈ V ∧
      (i ∈ F → ∀ u v, R (x i) u v → v ∈ V → u ∈ U i) := by
    by_cases hi : i ∈ F
    · obtain ⟨V, ho, hv, ht⟩ := (hr (x i)).2.2 (U i) (hu i hi).1 (hu i hi).2
      exact ⟨V, ho, hv, fun _ ↦ ht⟩
    exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ (hi h).elim⟩
  choose V ho hv ht using he
  obtain ⟨z, hV, hz⟩ := mem_closure_iff.mp hy _
    (isOpen_set_pi (s := V) F.finite_toSet (fun i _ ↦ ho i)) (fun i _ ↦ hv i)
  exact ⟨_, hs (fun i hi ↦ ht i hi _ _ (hR ⟨z, hz⟩ i) (hV i hi)),
    mem_range_self (⟨z, hz⟩ : D)⟩

private theorem isolated_models (s : Spokes Y ℕ) {x : X} (h : IsOpen ({x} : Set X)) :
    ∃ y : Y, ∃ R, ModelsAt x y R := by
  let R := fun u v ↦ v = s.vertex ∨ u = x ∧ v = s.pt 0 0
  refine ⟨s.pt 0 0, R, fun u ↦ ⟨_, Or.inl rfl⟩, ?_, ?_⟩
  · intro V _ hv
    refine ⟨?_, _, hv, Or.inr ⟨rfl, rfl⟩⟩
    by_cases he : s.vertex ∈ V
    · have ht : {u | ∃ v ∈ V, R u v} = Set.univ :=
        eq_univ_of_forall (fun u ↦ ⟨_, he, Or.inl rfl⟩)
      rw [ht]
      exact isOpen_univ
    have ht : {u | ∃ v ∈ V, R u v} = {x} := by
      ext u
      constructor
      · rintro ⟨v, hV, hv' | ⟨rfl, _⟩⟩
        · exact (he (hv' ▸ hV)).elim
        exact mem_singleton _
      intro hu
      exact ⟨_, hv, Or.inr ⟨hu, rfl⟩⟩
    rwa [ht]
  intro U _ hx
  refine ⟨_, s.isolated 0 0, mem_singleton _, ?_⟩
  rintro u v (rfl | ⟨rfl, _⟩) h'
  · exact (s.ne 0 0 (mem_singleton_iff.mp h').symm).elim
  exact hx

private theorem vertex_models (t : Spokes X ℝ) (s : Spokes Y ℕ) :
    ∃ R, ModelsAt t.vertex s.vertex R := by
  obtain ⟨e⟩ : #ℝ ≤ #unitInterval := mk_real.le.trans_eq mk_unitInterval.symm
  obtain ⟨l⟩ : #(ℝ × unitInterval) ≤ #ℝ := by
    rw [mk_prod, lift_id, lift_id, mk_real, mk_unitInterval, mul_eq_self aleph0_le_continuum]
  let z (r a : ℝ) (i : unitInterval) := s.pt (l (r, i)) (distanceCode (e a) i)
  let R := fun u v ↦ (u = t.vertex ∧ v = s.vertex) ∨
    ∃ r a i, u = t.pt r a ∧ v = z r a i
  refine ⟨R, ?_, ?_, ?_⟩
  · intro u
    rcases t.cases u with rfl | ⟨r, a, rfl⟩
    · exact ⟨_, Or.inl ⟨rfl, rfl⟩⟩
    exact ⟨_, Or.inr ⟨r, a, 0, rfl, rfl⟩⟩
  · intro V ho hv
    refine ⟨t.isOpen_iff.mpr ?_, _, hv, Or.inl ⟨rfl, rfl⟩⟩
    intro _ r
    choose g hg using fun i ↦ (s.isOpen_iff.mp ho hv (l (r, i))).bddAbove
    apply (finite_distance_codes e g).subset
    intro a ha i
    apply hg i
    exact fun h ↦ ha ⟨_, h, Or.inr ⟨r, a, i, rfl, rfl⟩⟩
  intro U ho hu
  let V := {v | ∀ u, R u v → u ∈ U}
  refine ⟨V, s.isOpen_iff.mpr ?_, ?_, fun u v hR hv ↦ hv _ hR⟩
  · intro _ j
    by_cases hj : j ∈ range l
    · obtain ⟨⟨r, i⟩, rfl⟩ := hj
      apply ((t.isOpen_iff.mp ho hu r).image (fun a ↦ distanceCode (e a) i)).subset
      intro n hn
      by_contra he
      apply hn
      rintro u (⟨_, h⟩ | ⟨r', a, i', rfl, h⟩)
      · exact (s.ne _ _ h).elim
      obtain ⟨hl, hn'⟩ := s.inj h
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (l.injective hl)
      exact of_not_not fun h ↦ he ⟨a, h, hn'.symm⟩
    apply (finite_empty (α := ℕ)).subset
    intro n hn
    exfalso
    apply hn
    rintro u (⟨_, h⟩ | ⟨r, a, i, _, h⟩)
    · exact (s.ne _ _ h).elim
    exact (hj ⟨_, (s.inj h).1.symm⟩).elim
  rintro u (⟨rfl, _⟩ | ⟨r, a, i, _, h⟩)
  · exact hu
  exact (s.ne _ _ h.symm).elim

/-- Products of the real cofinite fan have the same tightness as products of
the ordinary sequential fan on continuum many spokes. -/
theorem tightness_power_eq (I : Type) : tightness (I → RealCofiniteFan) =
    tightness (I → CoreProductTransfers.ContinuumSequentialFan) := by
  apply le_antisymm
  · apply models_power
    intro x
    rcases LargeFans.cofinite.cases x with rfl | ⟨r, a, rfl⟩
    · exact ⟨_, vertex_models LargeFans.cofinite LargeFans.seq⟩
    exact isolated_models LargeFans.seq (LargeFans.cofinite.isolated r a)
  obtain ⟨_, he⟩ := exists_embedding_continuumSequentialFan
  exact tightness_le_of_isEmbedding (IsEmbedding.piMap fun _ : I ↦ he)

assert_standard_axioms tightness_power_eq

end FanProduct

/-- The tightness of a countable power is the supremum over its finite powers.
Each basic neighbourhood tests only finitely many coordinates. -/
theorem tightness_nat_power_eq_iSup (X : Type) [TopologicalSpace X] [Nonempty X] :
    tightness (ℕ → X) = ⨆ n : ℕ, tightness (Fin n → X) := by
  classical
  let κ := ⨆ n : ℕ, tightness (Fin n → X)
  have hk (n : ℕ) : tightness (Fin n → X) ≤ κ := le_ciSup bddAbove_of_small n
  have hi := (aleph0_le_tightness _).trans (hk 0)
  let p (n : ℕ) (z : ℕ → X) (i : Fin n) := z i
  have hp (n : ℕ) : Continuous (p n) := continuous_pi fun i ↦ continuous_apply i.val
  apply le_antisymm
  · rw [tightness_le_iff hi]
    intro A x hx
    have he (n : ℕ) : ∃ B ⊆ A, #B ≤ κ ∧ p n x ∈ closure (p n '' B) := by
      have hcl := image_closure_subset_closure_image (hp n) (mem_image_of_mem (p n) hx)
      obtain ⟨D, hd, hb, hc⟩ := (tightness_le_iff hi).mp (hk n) _ _ hcl
      choose f hf hf' using fun d : D ↦ show ∃ u ∈ A, p n u = d.val from hd d.property
      refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hb, closure_mono ?_ hc⟩
      exact fun d h ↦ ⟨_, mem_range_self (⟨d, h⟩ : D), hf' ⟨d, h⟩⟩
    choose B hb hb' hc using he
    refine ⟨⋃ n, B n, iUnion_subset hb, (mk_iUnion_le _).trans
      ((mul_le_mul' (mk_nat.trans_le hi) (ciSup_le' hb')).trans_eq (mul_eq_self hi)), ?_⟩
    rw [mem_closure_iff]
    intro W hw hx'
    obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp hw x hx'
    let n := F.sup id + 1
    let S := {i : Fin n | i.val ∈ F}
    have ho := isOpen_set_pi (s := fun i : Fin n ↦ U i)
      (S.toFinite) (fun i hi ↦ (hu _ hi).1)
    obtain ⟨_, hV, y, hy, rfl⟩ := mem_closure_iff.mp (hc n) _ ho (fun _ h ↦ (hu _ h).2)
    refine ⟨y, hs (fun i h ↦ ?_), mem_iUnion.mpr ⟨n, hy⟩⟩
    exact hV ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) h)⟩ h
  apply ciSup_le'
  intro n
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let e (z : Fin n → X) (i : ℕ) := if h : i < n then z ⟨i, h⟩ else x
  have he : IsEmbedding e := by
    apply Function.LeftInverse.isEmbedding (f := p n)
      (fun z ↦ funext fun i ↦ by simp [p, e, i.isLt]) (hp n)
    apply continuous_pi
    intro i
    by_cases h : i < n
    · simpa [e, h] using (continuous_apply (⟨i, h⟩ : Fin n) :
        Continuous fun z : Fin n → X ↦ z ⟨i, h⟩)
    simp only [e, dite_eq_right h]
    exact continuous_const
  exact tightness_le_of_isEmbedding he

assert_standard_axioms tightness_nat_power_eq_iSup

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_017

-- Source: TopologyByExample.Cardinals.StandardStoneTips
section _Consolidated_018

/-!
# A countable discrete core with ultrafilter limits

If all free ultrafilters occur among the traces, the characters of the
added points cannot be bounded below the continuum. Such a bound would
also apply throughout the Stone–Čech compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter StrongUltrafilter

theorem mk_free : #Free = 2 ^ 𝔠 := by
  have h (u : StoneCechRemainder) : (u.val : Filter ℕ) ≤ cofinite := by
    rcases u.val.le_cofinite_or_eq_pure with he | ⟨n, hn⟩
    · exact he
    exact (u.property ⟨n, hn.symm⟩).elim
  let f := fun u : StoneCechRemainder ↦ (⟨u.val, h u⟩ : Free)
  have hi : Function.Injective f := fun _ _ he ↦ Subtype.ext (congrArg (fun v : Free ↦ v.val) he)
  refine le_antisymm ?_ (StoneCechRemainder.cardinality.ge.trans (mk_le_of_injective hi))
  exact (mk_subtype_le _).trans_eq (by rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0])

/-- A common infinite bound for the bases of all free ultrafilters
on ℕ bounds the character of βℕ, so it is at least the continuum. -/
theorem continuum_le_of_free {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (h : ∀ p : Free, ultraCharacter p.val ≤ κ) : 𝔠 ≤ κ := by
  refine beta_nat_tightness.trans ((tightness_le_character _).trans ?_)
  rw [character_le_iff hk]
  intro u
  rcases u.le_cofinite_or_eq_pure with hu | ⟨n, rfl⟩
  · obtain ⟨B, hb, hs, hc⟩ := (ultraCharacter_le_iff u).mp (h ⟨u, hu⟩)
    let W (A : Set ℕ) := {v : Ultrafilter ℕ | A ∈ v}
    refine ⟨W '' B, ?_, ?_, mk_image_le.trans hc⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨ultrafilter_isOpen_basic b, hb b hB⟩
    intro V ho hx
    obtain ⟨_, ⟨A, rfl⟩, hA, hsub⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hx ho
    obtain ⟨b, hB, hbA⟩ := hs A hA
    exact ⟨W b, mem_image_of_mem _ hB, fun v hv ↦ hsub (mem_of_superset hv hbA)⟩
  exact ⟨{{pure n}}, by simpa using isOpen_singleton_pure ℕ n,
    fun _ _ h ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr h⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩

/-- Countable open neighbourhoods yield local bases of size at most continuum. -/
theorem character_le_of_countable_neighbourhoods {X : Type} [TopologicalSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable) :
    character X ≤ 𝔠 := by
  rw [character_le_iff aleph0_le_continuum]
  intro x
  obtain ⟨V, ho, hx, hc⟩ := h x
  let B := {b : Set X | IsOpen b ∧ x ∈ b ∧ b ⊆ V}
  refine ⟨B, fun _ hb ↦ ⟨hb.1, hb.2.1⟩, fun U hU hxU ↦
    ⟨V ∩ U, ⟨ho.inter hU, ⟨hx, hxU⟩, inter_subset_left⟩, inter_subset_right⟩, ?_⟩
  have hs : B ⊆ 𝒫 V := fun _ hb ↦ hb.2.2
  refine (mk_le_mk_of_subset hs).trans ?_
  rw [mk_powerset, ← two_power_aleph0]
  exact power_le_power_left (by norm_num) (le_aleph0_iff_set_countable.mpr hc)

/-- A countable discrete core and labelled points with prescribed trace filters. -/
structure Tips (X A : Type) [TopologicalSpace X] where
  /-- Natural points. -/
  n : ℕ → X
  /-- Labelled points. -/
  t : A → X
  /-- Trace filters. -/
  F : A → Filter ℕ
  n_inj : Function.Injective n
  t_inj : Function.Injective t
  ne : ∀ i a, n i ≠ t a
  cover : ∀ x : X, (∃ i, x = n i) ∨ ∃ a, x = t a
  opens : ∀ U : Set X, IsOpen U ↔ ∀ a, t a ∈ U → n ⁻¹' U ∈ F a

namespace Tips

variable {X A : Type} [TopologicalSpace X] (s : Tips X A)

theorem open_tip (a : A) {B : Set ℕ} (hb : B ∈ s.F a) :
    IsOpen (insert (s.t a) (s.n '' B)) := by
  apply (s.opens _).mpr
  intro b h
  have he : b = a := s.t_inj (h.resolve_right (by
    rintro ⟨i, _, hi⟩
    exact s.ne i b hi))
  subst b
  exact mem_of_superset hb fun _ hi ↦ mem_insert_of_mem _ (mem_image_of_mem _ hi)

include s in
theorem neighbourhoods (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable := by
  rcases s.cover x with ⟨i, rfl⟩ | ⟨a, rfl⟩
  · exact ⟨{s.n i}, (s.opens _).mpr fun a h ↦ ((s.ne i a) (mem_singleton_iff.mp h).symm).elim,
      mem_singleton _, countable_singleton _⟩
  exact ⟨_, s.open_tip a univ_mem, mem_insert _ _, (countable_univ.image s.n).insert _⟩

theorem closed : IsClosed (range s.t) :=
  isOpen_compl_iff.mp ((s.opens _).mpr fun a h ↦ (h (mem_range_self a)).elim)

theorem discrete : IsDiscrete (range s.t) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨a, rfl⟩
  refine ⟨_, s.open_tip a univ_mem, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_insert _ _, mem_range_self _⟩)⟩
  rintro _ ⟨h, b, rfl⟩
  exact h.resolve_right (by rintro ⟨i, _, he⟩; exact s.ne i b he)

include s in
theorem extent : #A ≤ Cardinals.extent X := by
  rw [← mk_range_eq _ s.t_inj]
  exact mk_le_extent s.closed s.discrete

theorem character (h : ∀ p : Free, ∃ a, s.F a = p.val.toFilter) :
    Cardinals.character X = 𝔠 := by
  refine le_antisymm (character_le_of_countable_neighbourhoods s.neighbourhoods)
    (continuum_le_of_free (aleph0_le_character _) ?_)
  intro p
  obtain ⟨a, ha⟩ := h p
  refine ultraCharacter_le_character_of_trace p.val s.n (s.t a)
    (fun V ho hx ↦ by
      change s.n ⁻¹' V ∈ p.val.toFilter
      rw [← ha]
      exact (s.opens _).mp ho a hx) ?_
  intro B hB
  refine ⟨_, s.open_tip a (B := B) (ha.symm ▸ (show B ∈ p.val.toFilter from hB)),
    mem_insert _ _, fun i hi ↦ ?_⟩
  obtain ⟨j, hj, he⟩ := hi.resolve_left (s.ne i a)
  exact s.n_inj he ▸ hj

end Tips

assert_standard_axioms Tips.character
assert_standard_axioms mk_free

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_018

-- Source: TopologyByExample.Cardinals.StandardStoneWilansky
section _Consolidated_019

/-!
# Strong and Wilansky ultrafilter spaces

In both spaces a closed discrete family of size 2^𝔠 is attached to
a countable isolated core. Every free ultrafilter occurs as a trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

section Strong

open StrongUltrafilter

private def strong_tips : Tips StrongUltrafilter Free where
  n := nat
  t := free
  F u := u.val.toFilter
  n_inj := nat_injective
  t_inj := free_injective
  ne := nat_ne_free
  cover := by rintro (i | u); exacts [Or.inl ⟨i, rfl⟩, Or.inr ⟨u, rfl⟩]
  opens _ := isOpen_iff

theorem strong_extent : 2 ^ 𝔠 ≤ extent StrongUltrafilter := mk_free.ge.trans strong_tips.extent

theorem strong_character : character StrongUltrafilter = 𝔠 :=
  strong_tips.character fun p ↦ ⟨p, rfl⟩

end Strong

open Spaces.WilanskyUltrafilterSpace

/-- The isolated points and ultrafilter tips of Wilansky’s space. -/
def wilanskyTips : Tips Space Label where
  n := nat
  t := tip
  F := traceFilter
  n_inj := Sum.inl_injective
  t_inj := Sum.inr_injective
  ne := fun _ _ ↦ Sum.inl_ne_inr
  cover := by rintro (i | u); exacts [Or.inl ⟨i, rfl⟩, Or.inr ⟨u, rfl⟩]
  opens _ := Iff.rfl

private theorem power_inf : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) := aleph0_le_continuum.trans (cantor _).le

private theorem mk_label : #Label = 2 ^ 𝔠 := by
  rw [mk_option, mk_prod, lift_id, lift_id, mk_free, mk_nat, mul_aleph0_eq power_inf,
    add_one_eq power_inf]

theorem wilansky_size : #Space = 2 ^ 𝔠 := by
  rw [mk_sum, lift_id, lift_id, mk_nat, mk_label, add_comm, add_eq_left power_inf power_inf]

theorem wilansky_extent : 2 ^ 𝔠 ≤ extent Space := mk_label.ge.trans wilanskyTips.extent

theorem wilansky_character : character Space = 𝔠 :=
  wilanskyTips.character fun p ↦ ⟨some (p, 0), rfl⟩

theorem wilansky_pseudocharacter : pseudocharacter Space ≤ ℵ₀ := by
  have : UniqueSequentialLimitsSpace Space := Spaces.WilanskyUltrafilterSpace.unique
  have : T1Space Space := t1Space_of_uniqueSequentialLimitsSpace
  exact pseudocharacter_le_of_countable_neighbourhoods wilanskyTips.neighbourhoods

theorem opcWilansky_size : #(OnePoint Space) = 2 ^ 𝔠 := by
  change #(Option Space) = _
  rw [mk_option, wilansky_size, add_one_eq power_inf]

theorem opcWilansky_spread : 2 ^ 𝔠 ≤ spread (OnePoint Space) :=
  wilansky_extent.trans ((extent_le_spread _).trans
    (spread_le_of_isEmbedding OnePoint.isOpenEmbedding_coe.isEmbedding))

open _root_.OnePoint

private theorem compact_finite {K : Set Space} (hc : IsClosed K) (hk : IsCompact K) :
    K.Finite := by
  have hf := (hk.inter_right wilanskyTips.closed).finite
    (wilanskyTips.discrete.mono inter_subset_right)
  apply (((finite_trace hc hk).image nat).union hf).subset
  intro x hx
  rcases wilanskyTips.cover x with ⟨n, rfl⟩ | ⟨a, rfl⟩
  · exact Or.inl ⟨n, hx, rfl⟩
  exact Or.inr ⟨hx, mem_range_self a⟩

private theorem finite_compl (U : Set (OnePoint Space)) (ho : IsOpen U) (hx : ∞ ∈ U) :
    Uᶜ.Finite := by
  obtain ⟨hc, hk⟩ := (OnePoint.isOpen_iff_of_mem hx).mp ho
  apply ((compact_finite hc hk).image OnePoint.some).subset
  intro y hy
  cases y with
  | infty => exact (hy hx).elim
  | coe x => exact ⟨x, hy, rfl⟩

instance wilansky_t1 : T1Space Space := by
  have : UniqueSequentialLimitsSpace Space := Spaces.WilanskyUltrafilterSpace.unique
  exact t1Space_of_uniqueSequentialLimitsSpace

theorem opcWilansky_pseudocharacter :
    2 ^ 𝔠 ≤ pseudocharacter (OnePoint Space) := by
  rw [← opcWilansky_size]
  have := wilansky_t1
  exact mk_le_pseudocharacter ∞ fun U ho hx ↦ (finite_compl U ho hx).countable

theorem opcWilansky_character : character (OnePoint Space) ≤ 2 ^ 𝔠 := by
  rw [← opcWilansky_size]
  have := wilansky_t1
  have hk := power_inf.trans_eq opcWilansky_size.symm
  rw [character_le_iff hk]
  intro x
  cases x with
  | coe x =>
    have hle := wilansky_character.trans_le ((cantor 𝔠).le.trans_eq opcWilansky_size.symm)
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp hle x
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    have : Infinite (OnePoint Space) := aleph0_le_mk_iff.mp hk
    let f (s : Finset (OnePoint Space)) := (s : Set (OnePoint Space))ᶜ
    refine ⟨f '' {s : Finset (OnePoint Space) | ∞ ∉ s}, ?_, ?_,
      mk_image_le.trans ((mk_set_le _).trans_eq (mk_finset_of_infinite _))⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨s.finite_toSet.isClosed.isOpen_compl, hs⟩
    intro U ho hu
    have hf := finite_compl U ho hu
    refine ⟨f hf.toFinset, mem_image_of_mem f ?_, ?_⟩
    · simpa using hu
    simp [f]

theorem opcWilansky_tightness : tightness (OnePoint Space) ≤ ℵ₀ := by
  rw [tightness_le_iff le_rfl]
  intro A x hx
  cases x with
  | coe x =>
    obtain ⟨V, ho, hxV, hc⟩ := wilanskyTips.neighbourhoods x
    let W := OnePoint.some '' V
    refine ⟨W ∩ A, inter_subset_right,
      le_aleph0_iff_set_countable.mpr ((hc.image _).mono inter_subset_left),
      mem_closure_iff.mpr ?_⟩
    intro U hU hxU
    obtain ⟨y, ⟨hyU, hyV⟩, hy⟩ := mem_closure_iff.mp hx _
      (hU.inter (OnePoint.isOpen_image_coe.mpr ho)) ⟨hxU, mem_image_of_mem _ hxV⟩
    exact ⟨y, hyU, hyV, hy⟩
  | infty =>
    by_cases hf : A.Finite
    · exact ⟨A, Subset.rfl, le_aleph0_iff_set_countable.mpr hf.countable, hx⟩
    obtain ⟨B, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hf
    refine ⟨B, hs, le_aleph0_iff_set_countable.mpr hc, mem_closure_iff.mpr ?_⟩
    intro U ho hu
    by_contra hn
    exact hi ((finite_compl U ho hu).subset fun y hy h ↦ hn ⟨y, h, hy⟩)

assert_standard_axioms opcWilansky_tightness
assert_standard_axioms opcWilansky_character
assert_standard_axioms strong_character
assert_standard_axioms wilansky_character
assert_standard_axioms opcWilansky_spread

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_019

-- Source: TopologyByExample.Cardinals.StandardTail
section _Consolidated_020

/-!
# Right-order tail extensions

Adjoining the tail forces Lindelöf degree ℵ₁. The original copy is open,
and each new point has a least neighbourhood, so local π-bases transfer.
In any subspace, just one point suffices to make a dense set of the old
part dense in the entire subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open RightOrderOmegaOneTail

variable {X : Type} {κ : Cardinal}

/-- Adding the ordinal tail brings a small space up to ℵ₁. -/
theorem mk_tail (h : #X ≤ ℵ₁) : #(RightOrderOmegaOneTail X) = ℵ₁ := by
  change #(X ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, add_comm, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left h]

/-- In particular this holds for a countable original space. -/
theorem mk_tail_countable [Countable X] : #(RightOrderOmegaOneTail X) = ℵ₁ :=
  mk_tail (mk_le_aleph0.trans aleph0_lt_aleph_one.le)

variable [TopologicalSpace X]

private theorem upTo_subset {U : Set (RightOrderOmegaOneTail X)} {a : OmegaOne}
    (ho : IsOpen U) (ha : inr a ∈ U) : upTo a ⊆ U := by
  rintro (x | b) h
  · exact (specializes_inl_inr x a).mem_open ho ha
  · exact (specializes_inr_inr (show b ≤ a from h)).mem_open ho ha

/-- Selecting one member of a cover at each tail point also covers the entire original copy. -/
theorem lindelofDegree_tail : lindelofDegree (RightOrderOmegaOneTail X) = ℵ₁ := by
  refine le_antisymm ((lindelofDegree_le_iff aleph0_lt_aleph_one.le).mpr ?_) ?_
  · intro U ho hu
    have hex (a : OmegaOne) : ∃ V ∈ U, inr a ∈ V :=
      mem_sUnion.mp (show inr a ∈ ⋃₀ U by rw [hu]; trivial)
    choose V hv ha using hex
    refine ⟨range V, range_subset_iff.mpr hv, mk_range_le.trans_eq mk_omegaOne,
      eq_univ_of_forall ?_⟩
    rintro (x | a)
    · exact mem_sUnion.mpr ⟨V ⊥, mem_range_self _,
        (specializes_inl_inr x ⊥).mem_open (ho _ (hv ⊥)) (ha ⊥)⟩
    · exact mem_sUnion.mpr ⟨V a, mem_range_self _, ha a⟩
  · rw [aleph_one_le_iff]
    by_contra! h
    exact not_lindelofSpace (X := X)
      (lindelofDegree_eq_aleph0_iff.mp (le_antisymm h (aleph0_le_lindelofDegree _)))

/-- Add the least neighbourhood of each tail point to a base of X. -/
theorem weight_tail_le (h : weight X ≤ κ) (hk : ℵ₁ ≤ κ) :
    weight (RightOrderOmegaOneTail X) ≤ κ := by
  obtain ⟨B, hb, hs⟩ := (weight_le_iff (aleph0_lt_aleph_one.le.trans hk)).mp h
  rw [weight_le_iff (aleph0_lt_aleph_one.le.trans hk)]
  refine ⟨(image inl '' B) ∪ range upTo, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans (mk_omegaOne.trans_le hk))).trans_eq
      (add_eq_self (aleph0_lt_aleph_one.le.trans hk)))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨a, rfl⟩)
    · exact isOpenEmbedding_inl.isOpenMap _ (hb.isOpen h)
    · exact isOpen_upTo a
  rintro (x | a) U hx ho
  · obtain ⟨b, h, hxb, hs⟩ := hb.exists_subset_of_mem_open
      (show x ∈ inl ⁻¹' U from hx) (ho.preimage RightOrderOmegaOneTail.continuous_inl)
    exact ⟨_, Or.inl (mem_image_of_mem _ h), mem_image_of_mem _ hxb, image_subset_iff.mpr hs⟩
  · exact ⟨_, Or.inr (mem_range_self a), show a ≤ a from le_rfl, upTo_subset ho hx⟩

theorem weight_tail_secondCountable [SecondCountableTopology X] :
    weight (RightOrderOmegaOneTail X) ≤ ℵ₁ :=
  weight_tail_le ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le) le_rfl

/-- Adding a tail does not increase local π-base sizes. -/
theorem piCharacter_tail_le : piCharacter (RightOrderOmegaOneTail X) ≤ piCharacter X := by
  rw [piCharacter_le_iff (aleph0_le_piCharacter X)]
  rintro (x | a)
  · obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff (aleph0_le_piCharacter X)).mp le_rfl x
    refine ⟨image inl '' B, ⟨?_, ?_⟩, mk_image_le.trans hb⟩
    · rintro _ ⟨b, h, rfl⟩
      exact ⟨isOpenEmbedding_inl.isOpenMap _ (ho b h).1, (ho b h).2.image _⟩
    · intro U hu hx
      obtain ⟨b, h, hs⟩ := hr _ (hu.preimage RightOrderOmegaOneTail.continuous_inl) hx
      exact ⟨_, mem_image_of_mem _ h, image_subset_iff.mpr hs⟩
  · refine ⟨{upTo a}, ⟨?_, ?_⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans (aleph0_le_piCharacter _)⟩
    · rintro _ rfl
      exact ⟨isOpen_upTo _, inr a, show a ≤ a from le_rfl⟩
    · intro U hu hx
      exact ⟨_, mem_singleton _, upTo_subset hu hx⟩

omit [TopologicalSpace X] in
/-- A subspace meeting the tail has a least new point. -/
private theorem least_tail (S : Set (RightOrderOmegaOneTail X)) :
    ∃ T : Set S, T.Subsingleton ∧ ∀ a : OmegaOne, inr a ∈ S →
      ∃ b ≤ a, ∃ hb : inr b ∈ S, (⟨inr b, hb⟩ : S) ∈ T := by
  by_cases h : {a : OmegaOne | inr a ∈ S}.Nonempty
  · obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min _ h
    exact ⟨{⟨inr b, hb⟩}, subsingleton_singleton, fun a ha ↦
      ⟨b, not_lt.mp (hmin a ha), hb, mem_singleton _⟩⟩
  · exact ⟨∅, subsingleton_empty, fun a ha ↦ (h ⟨a, ha⟩).elim⟩

/-- Adjoin at most one tail point to a dense subset of the old part. -/
theorem hereditaryDensity_tail :
    hereditaryDensity (RightOrderOmegaOneTail X) = hereditaryDensity X := by
  have hk := aleph0_le_hereditaryDensity X
  refine le_antisymm ((hereditaryDensity_le_iff hk).mpr ?_)
    (hereditaryDensity_le_of_isEmbedding isOpenEmbedding_inl.isEmbedding)
  intro S
  let A := inl ⁻¹' S
  let f : A → S := fun a ↦ ⟨inl a.val, a.property⟩
  have hf : Continuous f :=
    (RightOrderOmegaOneTail.continuous_inl.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨D, hd, hs⟩ := exists_dense_mk_le_density A
  obtain ⟨T, ht, hm⟩ := least_tail S
  refine (density_le_iff hk).mpr ⟨f '' D ∪ T, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans (hs.trans (density_subspace_le_hereditaryDensity A)))
      ((le_aleph0_iff_set_countable.mpr ht.countable).trans hk)).trans_eq (add_eq_self hk))⟩
  rintro ⟨x | a, hx⟩
  · exact closure_mono subset_union_left (image_closure_subset_closure_image hf
      (mem_image_of_mem f (hd (⟨x, hx⟩ : A))))
  · obtain ⟨b, hb, hs, ht⟩ := hm a hx
    have h : (⟨inr b, hs⟩ : S) ⤳ ⟨inr a, hx⟩ :=
      (subtype_specializes_iff _ _).mpr (specializes_inr_inr hb)
    exact closure_mono (singleton_subset_iff.mpr (Or.inr ht)) h.mem_closure

theorem hereditaryDensity_tail_secondCountable [SecondCountableTopology X] :
    hereditaryDensity (RightOrderOmegaOneTail X) ≤ ℵ₀ :=
  hereditaryDensity_tail.trans_le ((hereditaryDensity_le_weight X).trans_eq
    (weight_eq_aleph0_iff.mpr inferInstance))

theorem hereditaryDensity_tail_countable [Countable X] :
    hereditaryDensity (RightOrderOmegaOneTail X) ≤ ℵ₀ :=
  hereditaryDensity_tail.trans_le ((hereditaryDensity_le_networkWeight X).trans
    ((networkWeight_le_card X).trans_eq (card_eq_aleph0_iff.mpr inferInstance)))

assert_standard_axioms lindelofDegree_tail
assert_standard_axioms weight_tail_le
assert_standard_axioms piCharacter_tail_le
assert_standard_axioms hereditaryDensity_tail

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_020

-- Source: TopologyByExample.Cardinals.StandardKhalimsky
section _Consolidated_021

/-!
# The Khalimsky topology at the first uncountable ordinal

The odd ordinals form an uncountable collection of isolated points.
Appending the last point raises the π-character because every countable
collection of ordinary points misses some open tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open KhalimskyOmegaOne

theorem mk_khalimsky : #KhalimskyOmegaOne = ℵ₁ := by
  let e : KhalimskyOmegaOne ≃ Option OmegaOne :=
    ⟨fun p ↦ p.toVal, fun p ↦ ⟨p⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_option, mk_omegaOne, add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left (one_le_aleph0.trans aleph0_lt_aleph_one.le)]

theorem mk_khalimskyOpen : #KhalimskyOmegaOneOpen = ℵ₁ := by
  have hs : Function.Surjective KhalimskyOmegaOneOpen.ofOrd := fun x ↦
    (KhalimskyOmegaOneOpen.exists_eq_ofOrd x).imp fun _ h ↦ h.symm
  exact (mk_congr (Equiv.ofBijective _ ⟨KhalimskyOmegaOneOpen.ofOrd_injective, hs⟩)).symm.trans
    mk_omegaOne

theorem cellularity_khalimskyOpen : ℵ₁ ≤ cellularity KhalimskyOmegaOneOpen := by
  let A := {α : OmegaOne | isOdd α}
  have hA : ℵ₁ ≤ #A := by
    rw [aleph_one_le_iff]
    by_contra! hc
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (le_aleph0_iff_set_countable.mp hc)
    exact (Order.lt_succ β).not_ge ((le_oddAbove _).trans (hβ
      (show oddAbove (Order.succ β) ∈ A from isOdd_oddAbove _)))
  refine hA.trans (mk_le_cellularity_of_isolated
    (KhalimskyOmegaOneOpen.ofOrd_injective.comp (Subtype.val_injective (p := (· ∈ A)))) ?_)
  intro α
  have he := KhalimskyOmegaOneOpen.isOpenEmbedding_toX
  change IsOpen ({KhalimskyOmegaOneOpen.ofOrd α.val} : Set KhalimskyOmegaOneOpen)
  rw [← preimage_image_eq {KhalimskyOmegaOneOpen.ofOrd α.val} he.injective, image_singleton]
  exact (isOpen_singleton_of_isOdd α.property).preimage he.continuous

theorem weight_khalimsky : weight KhalimskyOmegaOne ≤ ℵ₁ := by
  have hw : weight KhalimskyOmegaOneOpen ≤ ℵ₁ := weight_le_of_card_character
    ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_khalimskyOpen.le)
    ((character_eq_aleph0_iff.mpr KhalimskyOmegaOneOpen.firstCountableTopology).trans_le
      aleph0_lt_aleph_one.le)
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  let f := KhalimskyOmegaOneOpen.toX
  have he : IsOpenEmbedding f := KhalimskyOmegaOneOpen.isOpenEmbedding_toX
  let T (a : OmegaOne) := tail (evenAbove a)
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨image f '' B ∪ range T, ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_range_le.trans_eq mk_omegaOne)).trans_eq
      (add_eq_self aleph0_lt_aleph_one.le))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨a, rfl⟩)
    · exact he.isOpenMap _ (hb.isOpen h)
    · exact isOpen_tail_of_not_isOdd (not_isOdd_evenAbove a)
  intro x U hx hu
  by_cases h : x = top
  · subst x
    obtain ⟨a, ha⟩ := (isOpen_iff.mp hu).1 hx
    refine ⟨T a, Or.inr (mem_range_self a), Or.inl rfl, ?_⟩
    rintro _ (rfl | ⟨b, h, rfl⟩)
    · exact hx
    · exact ha _ ((le_evenAbove a).trans_lt h)
  · let y : KhalimskyOmegaOneOpen := ⟨x, h⟩
    obtain ⟨b, h, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show y ∈ f ⁻¹' U from hx) (hu.preimage he.continuous)
    exact ⟨_, Or.inl (mem_image_of_mem _ h), mem_image_of_mem _ hy, image_subset_iff.mpr hs⟩

theorem piCharacter_khalimsky : ℵ₁ ≤ piCharacter KhalimskyOmegaOne := by
  have hd : DenseRange ofOrd := by
    rintro ⟨x⟩
    cases x with
    | coe a => exact subset_closure (mem_range_self a)
    | top =>
      refine mem_closure_iff.mpr ?_
      intro U hu hx
      obtain ⟨a, ha⟩ := (isOpen_iff.mp hu).1 hx
      exact ⟨_, ha _ (Order.lt_succ a), mem_range_self _⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd top
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (le_aleph0_iff_set_countable.mp (hs.trans hc))
  obtain ⟨_, ht, b, hb, rfl⟩ := mem_closure_iff.mp hx _
    (isOpen_tail_of_not_isOdd (not_isOdd_evenAbove a)) (Or.inl rfl)
  rcases ht with h | ⟨c, h, he⟩
  · exact ofOrd_ne_top b h
  · obtain rfl := ofOrd_injective he
    exact h.not_ge ((ha hb).trans (le_evenAbove a))

theorem mk_tail_khalimsky : #OmegaOneTailKhalimskyOmegaOne = ℵ₁ :=
  mk_tail mk_khalimsky.le

theorem weight_tail_khalimsky : weight OmegaOneTailKhalimskyOmegaOne ≤ ℵ₁ :=
  weight_tail_le weight_khalimsky le_rfl

theorem piCharacter_tail_khalimsky : ℵ₁ ≤ piCharacter OmegaOneTailKhalimskyOmegaOne :=
  piCharacter_khalimsky.trans
    (piCharacter_le_openEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl)

assert_standard_axioms cellularity_khalimskyOpen
assert_standard_axioms mk_tail_khalimsky
assert_standard_axioms weight_tail_khalimsky
assert_standard_axioms piCharacter_tail_khalimsky

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_021

-- Source: TopologyByExample.Cardinals.StandardTailExamples
section _Consolidated_022

/-!
# Examples of right-order tail extensions

The half-disc axis forces spread continuum in both extensions built on
the half-disc. For the circles with extra points, use second countability
before adjoining the tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

theorem mk_tail_omegaOne : #OmegaOneTailOmegaOne = ℵ₁ := mk_tail mk_omegaOne.le

theorem weight_tail_longCircle : weight OmegaOneTailLongCircle ≤ ℵ₁ :=
  weight_tail_le weight_longCircle le_rfl

theorem piCharacter_tail_longCircle : piCharacter OmegaOneTailLongCircle ≤ ℵ₀ :=
  piCharacter_tail_le.trans_eq piCharacter_longCircle

theorem weight_tail_sierpinskiCircle : weight OmegaOneTailSierpinskiCircle ≤ ℵ₁ := by
  let := Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCountable
  exact weight_tail_secondCountable

theorem hereditaryDensity_tail_sierpinskiCircle :
    hereditaryDensity OmegaOneTailSierpinskiCircle ≤ ℵ₀ := by
  let := Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCountable
  exact hereditaryDensity_tail_secondCountable

private theorem loop_secondCountable : SecondCountableTopology (IndiscreteLoopBlowUp Circle) := by
  let := circle_hasClosedPoint
  exact IndiscreteLoopBlowUp.secondCountableTopology_iff.mpr inferInstance

theorem weight_tail_loop : weight OmegaOneTailIndiscreteLoopCircle ≤ ℵ₁ := by
  let := loop_secondCountable
  exact weight_tail_secondCountable

theorem hereditaryDensity_tail_loop : hereditaryDensity OmegaOneTailIndiscreteLoopCircle ≤ ℵ₀ := by
  let := loop_secondCountable
  exact hereditaryDensity_tail_secondCountable

private theorem halfDisc_spread : 𝔠 ≤ spread HalfDisc :=
  HalfDisc.cardinal_axis.symm.trans_le
    (mk_le_spread (isDiscrete_iff_discreteTopology.mpr HalfDisc.discreteTopology_axis))

theorem spread_tail_halfDisc : 𝔠 ≤ spread OmegaOneTailHalfDisc :=
  halfDisc_spread.trans
    (spread_le_of_isEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding)

theorem spread_tail_halfDiscPlusPoint : 𝔠 ≤ spread OmegaOneTailHalfDiscPlusPoint :=
  halfDisc_spread.trans (spread_le_of_isEmbedding
    (RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding.comp IsEmbedding.inl))

assert_standard_axioms weight_tail_loop
assert_standard_axioms hereditaryDensity_tail_sierpinskiCircle
assert_standard_axioms spread_tail_halfDiscPlusPoint

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_022

-- Source: TopologyByExample.Cardinals.StandardTightNovak
section _Consolidated_023

/-!
# A large discrete subspace of the countable modification of Novák's space

Use a separable cube to separate every two disjoint countable sequences
of labels. After passing to the countable modification, arbitrary disjoint
sets of labels have disjoint closures. In particular there is an open cover
whose members see at most countably many labels each.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open NovakSpace CountableModification

private abbrev Label := ℝ → Bool

private abbrev Test := (ℕ → ℕ → ℝ) × (ℕ → ℕ → ℕ → Bool)

private theorem mk_label_m023 : #Label = 2 ^ 𝔠 := by
  simp only [Label, mk_arrow, lift_id, mk_real, mk_bool]

private theorem mk_test : #Test = 𝔠 := by
  simp only [Test, mk_prod, mk_arrow, lift_id, mk_nat, mk_real, mk_bool, two_power_aleph0,
    continuum_power_aleph0, mul_eq_self aleph0_le_continuum]

private def record (a : Label) (t : Test) : Bool := by
  classical
  exact decide (∃ k, ∀ n m, a (t.1 n m) = t.2 k n m)

private theorem separates (a b : ℕ → Label) (h : ∀ n m, a n ≠ b m) :
    ∃ t, (∀ n, record (a n) t = true) ∧ ∀ m, record (b m) t = false := by
  classical
  choose q hq using fun n m ↦ Function.ne_iff.mp (h n m)
  refine ⟨(q, fun k n m ↦ a k (q n m)), fun n ↦ decide_eq_true ⟨n, fun _ _ ↦ rfl⟩,
    fun m ↦ decide_eq_false ?_⟩
  rintro ⟨k, hk⟩
  exact hq k m (hk k m).symm

private theorem exists_family :
    ∃ f : Label → Carrier, ∀ a b : ℕ → Label, (∀ n m, a n ≠ b m) →
      Disjoint (closure (range (f ∘ a))) (closure (range (f ∘ b))) := by
  have : Nonempty (CantorCube 𝔠) := ⟨fun _ ↦ false⟩
  obtain ⟨p, hp, hs⟩ := exists_surjection_ultrafilter (X := ℕ) (Y := CantorCube 𝔠)
    (CantorCube.density_le_of_le_two_pow (aleph0_le_mk ℕ) (by rw [mk_nat, two_power_aleph0]))
  obtain ⟨g, hg, hgs⟩ := novak_squareMap
  let k : Carrier → CantorCube 𝔠 := fun x ↦ p (g x.val).1
  have hk : Continuous k := hp.comp (hg.fst.comp continuous_subtypeVal)
  have hks : Function.Surjective k := by
    intro z
    obtain ⟨y, rfl⟩ := hs z
    obtain ⟨x, hx, he⟩ := hgs (y, y)
    exact ⟨⟨x, hx⟩, congrArg p (congrArg Prod.fst he)⟩
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_test.trans (mk_out _).symm)
  choose f hf using fun a ↦ hks (fun i ↦ record a (e.symm i))
  refine ⟨f, fun a b hab ↦ ?_⟩
  obtain ⟨t, ha, hb⟩ := separates a b hab
  let v (x : Carrier) := k x (e t)
  have hv : Continuous v := (continuous_apply (A := fun _ ↦ Bool) (e t)).comp hk
  have hval (a : Label) : v (f a) = record a t := by
    simp [v, hf]
  have hc (a : ℕ → Label) (d : Bool) (hd : ∀ n, record (a n) t = d) :
      closure (range (f ∘ a)) ⊆ v ⁻¹' {d} := by
    refine closure_minimal (range_subset_iff.mpr fun n ↦ ?_) (isClosed_singleton.preimage hv)
    exact (hval _).trans (hd n)
  exact disjoint_left.mpr fun x hA hB ↦ (show true ≠ false by decide)
    ((mem_singleton_iff.mp (hc a true ha hA)).symm.trans
      (mem_singleton_iff.mp (hc b false hb hB)))

private theorem sequence (f : Label → Carrier) {S : Set Label} {x : Carrier}
    (hx : of x ∈ closure ((of ∘ f) '' S)) :
    ∃ a : ℕ → Label, (∀ n, a n ∈ S) ∧ x ∈ closure (range (f ∘ a)) := by
  obtain ⟨C, hc, hcnt, hcl⟩ := CountableModification.mem_closure_iff.mp hx
  have hn : C.Nonempty := by
    by_contra he
    simp [not_nonempty_iff_eq_empty.mp he] at hcl
  obtain ⟨u, hu⟩ := hcnt.exists_eq_range hn
  have h (n : ℕ) : ∃ a ∈ S, f a = u n := by
    obtain ⟨a, ha, he⟩ := hc (hu.symm ▸ mem_range_self n)
    exact ⟨a, ha, of.injective he⟩
  choose a ha he using h
  have hue : f ∘ a = u := funext he
  exact ⟨a, ha, by rwa [hue, ← hu]⟩

/-- Disjoint sets of labels have disjoint closures in the modification. -/
theorem tightNovak_separated :
    ∃ z : (ℝ → Bool) → TightNovak.Space, ∀ A B, Disjoint A B →
      Disjoint (closure (z '' A)) (closure (z '' B)) := by
  obtain ⟨f, hf⟩ := exists_family
  refine ⟨of ∘ f, fun A B h ↦ disjoint_left.mpr ?_⟩
  intro y ha hb
  obtain ⟨x, rfl⟩ := of.surjective y
  obtain ⟨a, ha, hx⟩ := sequence f ha
  obtain ⟨b, hb, hy⟩ := sequence f hb
  exact disjoint_left.mp (hf a b (fun n m he ↦ disjoint_left.mp h
    (ha n) (he.symm ▸ hb m))) hx hy

theorem tightNovak_spread : (2 : Cardinal) ^ 𝔠 ≤ spread TightNovak.Space := by
  obtain ⟨z, hz⟩ := tightNovak_separated
  have h (a : Label) : z a ∉ closure (z '' {a}ᶜ) :=
    fun ha ↦ disjoint_left.mp (hz {a} _ disjoint_compl_right)
      (subset_closure (mem_image_of_mem _ (mem_singleton _))) ha
  have hi : Function.Injective z := fun a b he ↦ by_contra fun hn ↦
    h a (subset_closure ⟨b, Ne.symm hn, he.symm⟩)
  rw [← mk_label_m023, ← mk_range_eq z hi]
  refine mk_le_spread (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
  rintro _ ⟨a, rfl⟩
  refine ⟨_, isClosed_closure.isOpen_compl, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨h a, mem_range_self _⟩)⟩
  rintro _ ⟨hn, b, rfl⟩
  exact congrArg z (by_contra fun he ↦ hn (subset_closure (mem_image_of_mem _ he)))

private theorem mk_le_of_open_countable {I X : Type} [TopologicalSpace X] {z : I → X}
    (h : ∀ y : X, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ (z ⁻¹' U).Countable) :
    #I ≤ lindelofDegree X := by
  let B := {U : Set X | IsOpen U ∧ (z ⁻¹' U).Countable}
  have hcov : ⋃₀ B = Set.univ := by
    refine eq_univ_iff_forall.mpr fun y ↦ ?_
    obtain ⟨U, ho, hy, hc⟩ := h y
    exact mem_sUnion.mpr ⟨U, ⟨ho, hc⟩, hy⟩
  obtain ⟨s, hs, hcnt, hS⟩ := exists_subcover_mk_le_lindelofDegree
    (fun U (hu : U ∈ B) ↦ hu.1) hcov
  let F (u : s) := z ⁻¹' u.val
  have sub : (Set.univ : Set I) ⊆ ⋃ u : s, F u := by
    intro a _
    obtain ⟨U, hu, hz⟩ := mem_sUnion.mp (show z a ∈ ⋃₀ s by rw [hS]; trivial)
    exact mem_iUnion.mpr ⟨⟨U, hu⟩, hz⟩
  have hf : ⨆ u, #(F u) ≤ ℵ₀ :=
    ciSup_le' fun u ↦ le_aleph0_iff_set_countable.mpr (hs u.property).2
  have hk := aleph0_le_lindelofDegree X
  calc
    #I = #(Set.univ : Set I) := mk_univ.symm
    _ ≤ #(⋃ u, F u) := mk_le_mk_of_subset sub
    _ ≤ #s * ⨆ u, #(F u) := mk_iUnion_le F
    _ ≤ lindelofDegree X * lindelofDegree X := mul_le_mul' hcnt (hf.trans hk)
    _ = lindelofDegree X := mul_eq_self hk

private theorem neighbourhood {X I : Type} [TopologicalSpace X]
    [ht : CountablyTightSpace X] {z : I → X}
    (hz : ∀ A B, Disjoint A B → Disjoint (closure (z '' A)) (closure (z '' B)))
    (y : X) : ∃ A : Set I, A.Countable ∧ y ∉ closure (z '' Aᶜ) := by
  by_cases hy : y ∈ closure (range z)
  · obtain ⟨C, hc, hcnt, hcl⟩ := ht.out _ _ hy
    choose a ha using fun c : C ↦ hc c.property
    have : Countable C := hcnt.to_subtype
    have hsub : C ⊆ z '' range a :=
      fun c hc ↦ ⟨_, mem_range_self (⟨c, hc⟩ : C), ha ⟨c, hc⟩⟩
    exact ⟨range a, countable_range _, fun hn ↦
      disjoint_left.mp (hz _ _ disjoint_compl_right) (closure_mono hsub hcl) hn⟩
  exact ⟨∅, countable_empty, by simpa using hy⟩

/-- In a countably tight space, disjoint closures of disjoint sets of
labels give a lower bound on the Lindelöf degree. -/
theorem mk_le_lindelofDegree_of_separated {X I : Type} [TopologicalSpace X]
    [CountablyTightSpace X] {z : I → X}
    (hz : ∀ A B, Disjoint A B → Disjoint (closure (z '' A)) (closure (z '' B))) :
    #I ≤ lindelofDegree X := by
  apply mk_le_of_open_countable (z := z)
  intro y
  obtain ⟨A, ha, hy⟩ := neighbourhood hz y
  exact ⟨_, isClosed_closure.isOpen_compl, hy, ha.mono fun a hn ↦
    by_contra fun he ↦ hn (subset_closure (mem_image_of_mem _ he))⟩

theorem tightNovak_lindelofDegree :
    (2 : Cardinal) ^ 𝔠 ≤ lindelofDegree TightNovak.Space := by
  obtain ⟨z, hz⟩ := tightNovak_separated
  have := TightNovak.countablyTightSpace
  exact mk_label_m023.ge.trans (mk_le_lindelofDegree_of_separated hz)

assert_standard_axioms tightNovak_lindelofDegree
assert_standard_axioms tightNovak_spread

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_023

-- Source: TopologyByExample.Cardinals.StandardNovakDouble
section _Consolidated_024

/-!
# Doubling points of the two Novák spaces

The two open sheets transfer the local bases and the isolating families.
In the countable modification, the original character is still a lower
bound. Trace a neighbourhood on a countable dense set, take its old
closure, and then its interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open WithOrigins CountableModification NovakSpace

section

variable {X : Type} [TopologicalSpace X]

/-- Character cannot decrease under countable modification of a regular separable space. -/
theorem character_le_modification [RegularSpace X] {D : Set X} (hd : Dense D)
    (hc : D.Countable) : character X ≤ character (CountableModification X) := by
  have hk := aleph0_le_character (CountableModification X)
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff
    (X := CountableModification X) hk).mp le_rfl (of x)
  let V (b : Set (CountableModification X)) := interior (closure (D ∩ of ⁻¹' b))
  refine ⟨V '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨b, hB, rfl⟩
    have hn : x ∉ closure (D \ (of ⁻¹' b)) := by
      intro h
      exact (ho b hB).1 (D \ (of ⁻¹' b)) (hc.mono sdiff_subset)
        (fun _ hm ↦ hm.2) h (ho b hB).2
    refine ⟨isOpen_interior, interior_maximal ?_ isClosed_closure.isOpen_compl hn⟩
    intro y hy
    have ht : D ⊆ (D ∩ of ⁻¹' b) ∪ (D \ (of ⁻¹' b)) := by
      intro z hz
      exact (em (of z ∈ b)).imp (fun h ↦ ⟨hz, h⟩) (fun h ↦ ⟨hz, h⟩)
    have h := closure_mono ht (hd y)
    rw [closure_union] at h
    exact h.resolve_right hy
  intro U hU hx
  obtain ⟨W, hw, hW, hs⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  have hix : x ∈ interior W := mem_interior_iff_mem_nhds.mpr hw
  obtain ⟨b, hB, hbs⟩ := hr (of.symm ⁻¹' interior W)
    (isOpen_interior.preimage continuous_symm) hix
  refine ⟨V b, mem_image_of_mem _ hB, interior_subset.trans ((closure_minimal ?_ hW).trans hs)⟩
  exact fun y hy ↦ interior_subset (hbs hy.2)

omit [TopologicalSpace X] in
private theorem mk_double {p : X} {k : Cardinal} (hk : ℵ₀ ≤ k) (hx : #X = k) :
    #(WithOrigins X p Bool) = k := by
  refine le_antisymm ?_ (hx.ge.trans (mk_le_of_injective (chart_injective false)))
  have h : Function.Surjective (fun q : X × Bool ↦ (mk q.1 q.2 : WithOrigins X p Bool)) := by
    intro x
    obtain ⟨y, i, rfl⟩ := exists_mk x
    exact ⟨(y, i), rfl⟩
  refine (mk_le_of_surjective h).trans ?_
  rw [mk_prod, lift_id, lift_id, hx]
  exact (mul_le_mul' le_rfl (mk_le_aleph0.trans hk)).trans_eq (mul_eq_self hk)

theorem lindelofDegree_le_double {p : X} :
    lindelofDegree X ≤ lindelofDegree (WithOrigins X p Bool) :=
  lindelofDegree_le_of_continuous_surjective continuous_proj fun x ↦ ⟨mk x false, rfl⟩

variable [T1Space X] {p : X}

theorem double_character : character (WithOrigins X p Bool) = character X := by
  refine le_antisymm ?_ (character_le_inducing (isOpenEmbedding_chart false).isInducing)
  have hk := aleph0_le_character X
  rw [character_le_iff hk]
  intro x
  obtain ⟨y, i, rfl⟩ := exists_mk x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := X) hk).mp le_rfl y
  refine ⟨Set.image (chart i) '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨b, h, rfl⟩
    exact ⟨isOpenMap_chart i _ (ho _ h).1, mem_image_of_mem _ (ho _ h).2⟩
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage (continuous_chart i)) hx
  exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩

theorem double_pseudocharacter :
    pseudocharacter (WithOrigins X p Bool) = pseudocharacter X := by
  refine le_antisymm ?_ (pseudocharacter_le_of_injective
    (continuous_chart false) (chart_injective false))
  have hk := aleph0_le_pseudocharacter X
  rw [pseudocharacter_le_iff hk]
  intro x
  obtain ⟨y, i, rfl⟩ := exists_mk x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := X) hk).mp le_rfl y
  let f : X → WithOrigins X p Bool := chart i
  refine ⟨insert (range f) (Set.image f '' B), ?_, ?_, mk_insert_le.trans
    ((add_le_add (mk_image_le.trans hb) (one_lt_aleph0.le.trans hk)).trans_eq (add_eq_self hk))⟩
  · rintro _ (rfl | ⟨b, h, rfl⟩)
    · exact (isOpenEmbedding_chart _).isOpen_range
    · exact isOpenMap_chart _ _ (ho _ h)
  rw [sInter_insert]
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨mem_range_self y, mem_sInter.mpr ?_⟩)
  · rintro _ ⟨⟨z, rfl⟩, hz⟩
    apply congrArg f
    rw [← mem_singleton_iff, ← he]
    refine mem_sInter.mpr fun b h ↦ ?_
    obtain ⟨w, hw, heq⟩ := mem_sInter.mp hz _ (mem_image_of_mem _ h)
    exact chart_injective i heq ▸ hw
  · rintro _ ⟨b, h, rfl⟩
    exact mem_image_of_mem f (mem_sInter.mp (he.symm ▸ mem_singleton y) _ h)

theorem double_piWeight_le {k : Cardinal} (hw : piWeight X ≤ k) :
    piWeight (WithOrigins X p Bool) ≤ k := by
  have hk := (aleph0_le_piWeight X).trans hw
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piWeight_le_iff hk).mp hw
  let V := fun q : Bool × B ↦ (chart q.1 '' q.2.val : Set (WithOrigins X p Bool))
  refine (piWeight_le_iff hk).mpr ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans ?_⟩
  · rintro _ ⟨q, rfl⟩
    exact ⟨isOpenMap_chart q.1 _ (ho _ q.2.property).1, (ho _ q.2.property).2.image _⟩
  · intro U hu hn
    obtain ⟨x, hx⟩ := hn
    obtain ⟨y, i, rfl⟩ := exists_mk x
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage (continuous_chart i)) ⟨y, hx⟩
    exact ⟨_, mem_range_self (i, (⟨b, hB⟩ : B)), image_subset_iff.mpr hs⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans hk) hb).trans_eq (mul_eq_self hk)

end

theorem novak_weight : weight Carrier ≤ 𝔠 :=
  (weight_subtype_le _).trans (by
    simpa only [mk_nat, two_power_aleph0] using weight_ultrafilter_le ℕ)

private theorem hp : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) := aleph0_le_continuum.trans (cantor _).le

theorem doubleNovak_size : #DoubleNovak.Space = 2 ^ 𝔠 := mk_double hp cardinal_carrier

theorem doubleNovak_spread : 𝔠 ≤ spread DoubleNovak.Space :=
  novak_spread.trans (spread_le_of_isEmbedding (isOpenEmbedding_chart false).isEmbedding)

theorem doubleNovak_tightness : 𝔠 ≤ tightness DoubleNovak.Space :=
  novak_tightness.trans (tightness_le_of_isEmbedding (isOpenEmbedding_chart false).isEmbedding)

theorem doubleNovak_lindelofDegree : 𝔠 ≤ lindelofDegree DoubleNovak.Space :=
  novak_lindelofDegree.trans lindelofDegree_le_double

theorem doubleNovak_pseudocharacter : 𝔠 ≤ pseudocharacter DoubleNovak.Space :=
  novak_pseudocharacter.trans_eq double_pseudocharacter.symm

theorem doubleNovak_weight : weight DoubleNovak.Space ≤ 𝔠 := by
  obtain ⟨B, hb, hc⟩ := (weight_le_iff aleph0_le_continuum).mp novak_weight
  let V := fun q : Bool × B ↦ (chart q.1 '' q.2.val : Set DoubleNovak.Space)
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨q, rfl⟩
    exact isOpenMap_chart q.1 _ (hb.isOpen q.2.property)
  · intro x U hx ho
    obtain ⟨y, i, rfl⟩ := exists_mk x
    obtain ⟨b, hB, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show y ∈ chart i ⁻¹' U from hx) (ho.preimage (continuous_chart i))
    exact ⟨_, mem_range_self (i, (⟨b, hB⟩ : B)), mem_image_of_mem _ hy, image_subset_iff.mpr hs⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) hc).trans_eq
    (mul_eq_self aleph0_le_continuum)

theorem doubleNovak_piWeight : piWeight DoubleNovak.Space ≤ ℵ₀ :=
  double_piWeight_le novak_piWeight

theorem tightNovak_size : #TightNovak.Space = 2 ^ 𝔠 := cardinal_carrier

theorem tightNovak_character : 𝔠 ≤ character TightNovak.Space :=
  novak_tightness.trans ((tightness_le_character _).trans
    (character_le_modification novakNat_dense (countable_range _)))

theorem tightNovak_pseudocharacter : pseudocharacter TightNovak.Space ≤ 𝔠 :=
  (pseudocharacter_le_of_injective continuous_symm of.symm.injective).trans
    ((pseudocharacter_le_character _).trans ((character_le_weight _).trans novak_weight))

theorem tightNovak_piWeight : piWeight TightNovak.Space ≤ ℵ₀ := by
  apply piWeight_le_of_sequence (of ∘ novakNat)
  · intro n
    have he : of.symm ⁻¹' {novakNat n} = ({of (novakNat n)} : Set TightNovak.Space) := by
      ext x
      exact of.symm_apply_eq
    rw [Function.comp_apply, ← he]
    exact (novakNat_open n).preimage continuous_symm
  intro U ho hn
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, rfl⟩ := of.surjective x
  have h := (mem_closure_countable (countable_range novakNat)).mpr (novakNat_dense y)
  obtain ⟨_, hu, _, ⟨n, rfl⟩, rfl⟩ := mem_closure_iff.mp h U ho hx
  exact ⟨n, hu⟩

theorem doubleTightNovak_size : #DoubleTightNovak.Space = 2 ^ 𝔠 := mk_double hp tightNovak_size

theorem doubleTightNovak_character : 𝔠 ≤ character DoubleTightNovak.Space :=
  tightNovak_character.trans_eq double_character.symm

theorem doubleTightNovak_pseudocharacter : pseudocharacter DoubleTightNovak.Space ≤ 𝔠 :=
  double_pseudocharacter.le.trans tightNovak_pseudocharacter

theorem doubleTightNovak_piWeight : piWeight DoubleTightNovak.Space ≤ ℵ₀ :=
  double_piWeight_le tightNovak_piWeight

theorem doubleTightNovak_spread : (2 : Cardinal) ^ 𝔠 ≤ spread DoubleTightNovak.Space :=
  tightNovak_spread.trans (spread_le_of_isEmbedding (isOpenEmbedding_chart false).isEmbedding)

theorem doubleTightNovak_lindelofDegree :
    (2 : Cardinal) ^ 𝔠 ≤ lindelofDegree DoubleTightNovak.Space :=
  tightNovak_lindelofDegree.trans lindelofDegree_le_double

assert_standard_axioms doubleNovak_weight
assert_standard_axioms doubleTightNovak_pseudocharacter
assert_standard_axioms doubleTightNovak_character
assert_standard_axioms doubleTightNovak_piWeight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_024

-- Source: TopologyByExample.Cardinals.StandardNovakCofinite
section _Consolidated_025

/-!
# Novák's space with a cofinite extension

The old copy is closed and the cofinite points influence every nonempty
open set. To form a base, choose an old basic open or the empty set and
a finite list of cofinite points to omit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

/-- Extend each open set by the complement of the closed subspace. -/
theorem lindelofDegree_le_closedEmbedding {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f) :
    lindelofDegree X ≤ lindelofDegree Y := by
  rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree Y)]
  intro B ho hb
  by_cases hn : B.Nonempty
  · let V := fun b : B ↦ (f '' b.valᶜ)ᶜ
    have hopen (b : B) : IsOpen (V b) :=
      (hf.isClosedMap _ (ho _ b.property).isClosed_compl).isOpen_compl
    have hcov : (⋃ b, V b) = Set.univ := by
      refine eq_univ_iff_forall.mpr fun y ↦ ?_
      by_cases hy : y ∈ range f
      · obtain ⟨x, rfl⟩ := hy
        obtain ⟨b, hB, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ B by rw [hb]; trivial)
        refine mem_iUnion.mpr ⟨⟨b, hB⟩, ?_⟩
        rintro ⟨z, hz, he⟩
        exact hz (hf.injective he ▸ hx)
      obtain ⟨b, hB⟩ := hn
      exact mem_iUnion.mpr ⟨⟨b, hB⟩, fun he ↦ hy (image_subset_range _ _ he)⟩
    obtain ⟨s, hs, hc⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hopen hcov
    rw [lift_id, lift_id] at hs
    refine ⟨Subtype.val '' s, ?_, mk_image_le.trans hs, eq_univ_iff_forall.mpr fun x ↦ ?_⟩
    · rintro _ ⟨b, _, rfl⟩
      exact b.property
    obtain ⟨b, hB, hx⟩ := mem_iUnion₂.mp
      (show f x ∈ ⋃ b ∈ s, V b by rw [hc]; trivial)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hB,
      by_contra fun he ↦ hx (mem_image_of_mem _ he)⟩
  exact ⟨B, Subset.refl _, (le_aleph0_iff_set_countable.mpr
    (not_nonempty_iff_eq_empty.mp hn ▸ countable_empty)).trans (aleph0_le_lindelofDegree Y), hb⟩

open Spaces.NovakCofiniteExtension

private theorem mk_A : #A = 𝔠 := (mk_congr CofiniteTopology.of.symm).trans mk_real

theorem novakCofinite_size : #Space = 2 ^ 𝔠 := by
  change #(NovakSpace.Carrier ⊕ A) = _
  rw [mk_sum, lift_id, lift_id, NovakSpace.cardinal_carrier, NovakAccumulation.κ, mk_A]
  exact add_eq_left (aleph0_le_continuum.trans (cantor _).le) (cantor _).le

theorem novakCofinite_spread : 𝔠 ≤ spread Space :=
  novak_spread.trans (spread_le_of_isEmbedding cofiniteExtension_embedding.isEmbedding)

theorem novakCofinite_tightness : 𝔠 ≤ tightness Space :=
  novak_tightness.trans (tightness_le_of_isEmbedding cofiniteExtension_embedding.isEmbedding)

theorem novakCofinite_lindelofDegree : 𝔠 ≤ lindelofDegree Space :=
  novak_lindelofDegree.trans (lindelofDegree_le_closedEmbedding cofiniteExtension_embedding)

theorem novakCofinite_pseudocharacter : 𝔠 ≤ pseudocharacter Space :=
  novak_pseudocharacter.trans (pseudocharacter_le_of_injective
    cofiniteExtension_embedding.continuous cofiniteExtension_embedding.injective)

theorem novakCofinite_piCharacter : 𝔠 ≤ piCharacter Space := by
  let x : Space := base (novakNat 0)
  have hk := aleph0_le_piCharacter Space
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff hk).mp le_rfl x
  let F := fun b : B ↦ (extra ⁻¹' b.val)ᶜ
  have hf (b : B) : (F b).Finite := (ho _ b.property).1.2 (ho _ b.property).2
  have hs : (Set.univ : Set A) ⊆ ⋃ b, F b := by
    intro a _
    have hx : x ∈ ({extra a} : Set Space)ᶜ := by
      intro h
      cases (show (Sum.inl (novakNat 0) : NovakSpace.Carrier ⊕ A) = Sum.inr a from h)
    obtain ⟨b, hB, hs⟩ := hr _ isClosed_singleton.isOpen_compl hx
    exact mem_iUnion.mpr ⟨⟨b, hB⟩, fun h ↦ hs h rfl⟩
  rw [← mk_A, ← mk_univ]
  exact (mk_le_mk_of_subset hs).trans ((mk_iUnion_le F).trans
    ((mul_le_mul' hb (ciSup_le' fun b ↦
      (le_aleph0_iff_set_countable.mpr (hf b).countable).trans hk)).trans_eq (mul_eq_self hk)))

private abbrev Old := NovakSpace.Carrier

private def basic (U : Set Old) (F : Finset A) : Set Space :=
  base '' U ∪ extra '' (F : Set A)ᶜ

private theorem open_basic {U : Set Old} (ho : IsOpen U) (F : Finset A) :
    IsOpen (basic U F) := by
  constructor
  · change IsOpen ((Sum.inl : Old → Old ⊕ A) ⁻¹' (Sum.inl '' U ∪ Sum.inr '' (F : Set A)ᶜ))
    rwa [preimage_union, preimage_inl_image_inr, preimage_image_eq _ Sum.inl_injective, union_empty]
  intro _
  change ((Sum.inr : A → Old ⊕ A) ⁻¹' (Sum.inl '' U ∪ Sum.inr '' (F : Set A)ᶜ))ᶜ.Finite
  rw [preimage_union, preimage_inr_image_inl, preimage_image_eq _ Sum.inr_injective,
    empty_union, compl_compl]
  exact F.finite_toSet

theorem novakCofinite_weight : weight Space ≤ 𝔠 := by
  classical
  obtain ⟨B, hb, hcnt⟩ := (weight_le_iff aleph0_le_continuum).mp novak_weight
  let C := insert ∅ B
  have hC : #C ≤ 𝔠 := mk_insert_le.trans
    ((add_le_add hcnt (one_lt_aleph0.le.trans aleph0_le_continuum)).trans_eq
      (add_eq_self aleph0_le_continuum))
  let V := fun p : C × Finset A ↦ basic p.1.val p.2
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    apply open_basic
    exact p.1.property.elim (fun h ↦ h.symm ▸ isOpen_empty) hb.isOpen
  · intro x U hx hu
    have hf := hu.2 ⟨x, hx⟩
    have he : (↑hf.toFinset : Set A)ᶜ = extra ⁻¹' U := by rw [hf.coe_toFinset, compl_compl]
    have hs (b : C) (h : b.val ⊆ base ⁻¹' U) : V (b, hf.toFinset) ⊆ U :=
      union_subset (image_subset_iff.mpr h) (image_subset_iff.mpr he.subset)
    rcases x with y|a
    · obtain ⟨b, hB, hy, ht⟩ := hb.exists_subset_of_mem_open
        (show y ∈ base ⁻¹' U from hx) hu.1
      let c : C := ⟨b, mem_insert_of_mem _ hB⟩
      exact ⟨_, mem_range_self (c, hf.toFinset), Or.inl (mem_image_of_mem _ hy), hs c ht⟩
    let c : C := ⟨∅, mem_insert _ _⟩
    exact ⟨_, mem_range_self (c, hf.toFinset),
      Or.inr (mem_image_of_mem extra (he.ge (show a ∈ extra ⁻¹' U from hx))), hs c (empty_subset _)⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hC ((mk_finset_le_max_aleph0 A).trans
    (max_le aleph0_le_continuum mk_A.le))).trans_eq (mul_eq_self aleph0_le_continuum)

assert_standard_axioms novakCofinite_weight
assert_standard_axioms novakCofinite_piCharacter
assert_standard_axioms novakCofinite_lindelofDegree

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_025

-- Source: TopologyByExample.Cardinals.StandardNovakPowers
section _Consolidated_026

/-!
# Squares and countable powers of the two Novák constructions

Projections transfer Lindelöf degree and π-character. Fixed slices or
constant functions witness the lower bounds for the subspace invariants.
In both cases the cofinite extension leaves the extent unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open NovakSpace Spaces.NovakCofiniteExtension CorePowerTransfers

/-- Push a local π-base through an open continuous surjection. -/
theorem piCharacter_le_openSurjection {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f) (hs : Function.Surjective f) :
    piCharacter Y ≤ piCharacter X := by
  have hk := aleph0_le_piCharacter X
  rw [piCharacter_le_iff hk]
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨B, ⟨hb, hr⟩, hcnt⟩ := (piCharacter_le_iff hk).mp le_rfl x
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, mk_image_le.trans hcnt⟩
  · rintro _ ⟨b, h, rfl⟩
    exact ⟨ho _ (hb _ h).1, (hb _ h).2.image _⟩
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage hf) hx
  exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩

private theorem power_size {X : Type} (hx : #X = 2 ^ 𝔠) : #(ℕ → X) = 2 ^ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id, mk_nat, hx, ← power_mul, continuum_mul_aleph0]

private theorem square_size {X : Type} (hx : #X = 2 ^ 𝔠) : #(X × X) = 2 ^ 𝔠 := by
  rw [mk_prod, lift_id, hx]
  exact mul_eq_self (aleph0_le_continuum.trans (cantor _).le)

theorem novakSquare_tightness : 𝔠 ≤ tightness (Carrier × Carrier) :=
  novak_tightness.trans (tightness_le_of_isEmbedding (isEmbedding_prodMkLeft (novakNat 0)))

theorem novakSquare_spread : 𝔠 ≤ spread (Carrier × Carrier) :=
  novak_spread.trans (spread_le_of_isEmbedding (isEmbedding_prodMkLeft (novakNat 0)))

theorem novakSquare_pseudocharacter : 𝔠 ≤ pseudocharacter (Carrier × Carrier) :=
  novak_pseudocharacter.trans (pseudocharacter_le_of_injective
    (isEmbedding_prodMkLeft (novakNat 0)).continuous (isEmbedding_prodMkLeft _).injective)

theorem novakSquare_lindelofDegree : 𝔠 ≤ lindelofDegree (Carrier × Carrier) :=
  novak_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective continuous_fst
    fun x ↦ ⟨(x, x), rfl⟩)

theorem novakSquare_piCharacter : piCharacter (Carrier × Carrier) ≤ ℵ₀ :=
  piCharacter_prod_le ((piCharacter_le_piWeight _).trans novak_piWeight)
    ((piCharacter_le_piWeight _).trans novak_piWeight)

theorem novakPower_size : #(ℕ → Carrier) = 2 ^ 𝔠 := power_size cardinal_carrier

theorem novakPower_tightness : 𝔠 ≤ tightness (ℕ → Carrier) :=
  novak_tightness.trans (tightness_le_of_isEmbedding isEmbedding_const_nat)

theorem novakPower_spread : 𝔠 ≤ spread (ℕ → Carrier) :=
  novak_spread.trans (spread_le_of_isEmbedding isEmbedding_const_nat)

theorem novakPower_pseudocharacter : 𝔠 ≤ pseudocharacter (ℕ → Carrier) :=
  novak_pseudocharacter.trans (pseudocharacter_le_of_injective
    isEmbedding_const_nat.continuous isEmbedding_const_nat.injective)

theorem novakPower_lindelofDegree : 𝔠 ≤ lindelofDegree (ℕ → Carrier) :=
  novak_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective (continuous_apply 0)
    fun x ↦ ⟨fun _ ↦ x, rfl⟩)

theorem novakPower_piWeight : piWeight (ℕ → Carrier) ≤ ℵ₀ := by
  refine piWeight_power_of_isolated novakNat_dense ?_ le_rfl (mk_range_le.trans_eq mk_nat)
  rintro _ ⟨n, rfl⟩
  exact novakNat_open n

theorem novakCofiniteSquare_size : #(Space × Space) = 2 ^ 𝔠 := square_size novakCofinite_size

theorem novakCofiniteSquare_weight : weight (Space × Space) ≤ 𝔠 := by
  rw [weight_prod, max_self]
  exact novakCofinite_weight

theorem novakCofiniteSquare_tightness : 𝔠 ≤ tightness (Space × Space) :=
  novakCofinite_tightness.trans
    (tightness_le_of_isEmbedding (isEmbedding_prodMkLeft (base (novakNat 0))))

theorem novakCofiniteSquare_spread : 𝔠 ≤ spread (Space × Space) :=
  novakCofinite_spread.trans
    (spread_le_of_isEmbedding (isEmbedding_prodMkLeft (base (novakNat 0))))

theorem novakCofiniteSquare_pseudocharacter : 𝔠 ≤ pseudocharacter (Space × Space) :=
  novakCofinite_pseudocharacter.trans (pseudocharacter_le_of_injective
    (isEmbedding_prodMkLeft (base (novakNat 0))).continuous (isEmbedding_prodMkLeft _).injective)

theorem novakCofiniteSquare_lindelofDegree : 𝔠 ≤ lindelofDegree (Space × Space) :=
  novakCofinite_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective continuous_fst
    fun x ↦ ⟨(x, x), rfl⟩)

theorem novakCofiniteSquare_piCharacter : 𝔠 ≤ piCharacter (Space × Space) :=
  novakCofinite_piCharacter.trans (piCharacter_le_openSurjection continuous_fst
    isOpenMap_fst fun x ↦ ⟨(x, x), rfl⟩)

theorem novakCofinitePower_size : #(ℕ → Space) = 2 ^ 𝔠 := power_size novakCofinite_size

theorem novakCofinitePower_weight : weight (ℕ → Space) ≤ 𝔠 :=
  weight_power_le (mk_nat.trans_le aleph0_le_continuum) novakCofinite_weight

theorem novakCofinitePower_tightness : 𝔠 ≤ tightness (ℕ → Space) :=
  novakCofinite_tightness.trans (tightness_le_of_isEmbedding isEmbedding_const_nat)

theorem novakCofinitePower_spread : 𝔠 ≤ spread (ℕ → Space) :=
  novakCofinite_spread.trans (spread_le_of_isEmbedding isEmbedding_const_nat)

theorem novakCofinitePower_pseudocharacter : 𝔠 ≤ pseudocharacter (ℕ → Space) :=
  novakCofinite_pseudocharacter.trans (pseudocharacter_le_of_injective
    isEmbedding_const_nat.continuous isEmbedding_const_nat.injective)

theorem novakCofinitePower_lindelofDegree : 𝔠 ≤ lindelofDegree (ℕ → Space) :=
  novakCofinite_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective
    (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩)

theorem novakCofinitePower_piCharacter : 𝔠 ≤ piCharacter (ℕ → Space) :=
  novakCofinite_piCharacter.trans (piCharacter_le_openSurjection (continuous_apply 0)
    (isOpenMap_eval 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩)

theorem novakCofiniteSquare_extent :
    extent (Space × Space) = extent (Carrier × Carrier) :=
  have : Nonempty Carrier := ⟨novakNat 0⟩
  cofiniteExtension_extent_square

theorem novakCofinitePower_extent : extent (ℕ → Space) = extent (ℕ → Carrier) :=
  have : Nonempty Carrier := ⟨novakNat 0⟩
  cofiniteExtension_extent_power _

assert_standard_axioms novakPower_piWeight
assert_standard_axioms novakCofiniteSquare_piCharacter
assert_standard_axioms novakCofinitePower_weight
assert_standard_axioms novakCofinitePower_extent

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_026

-- Source: TopologyByExample.Cardinals.StandardNovakTail
section _Consolidated_027

/-!
# Ordinal tails on Novák's space

Both spaces contain the original Novák space. In the second example the
indiscrete factor and a single isolated summand preserve countable π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open NovakSpace

private abbrev I := WithTopology Bool ⊤

private abbrev Y := (Carrier × I) ⊕ Unit

private theorem tail_size {X : Type} (h : #X = 2 ^ 𝔠) :
    #(RightOrderOmegaOneTail X) = 2 ^ 𝔠 := by
  change #(X ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, h]
  exact add_eq_left (aleph0_le_continuum.trans (cantor _).le)
    (aleph_one_le_continuum.trans (cantor _).le)

theorem tailNovak_size : #OmegaOneTailNovak = 2 ^ 𝔠 := tail_size cardinal_carrier

theorem tailNovak_weight : weight OmegaOneTailNovak ≤ 𝔠 :=
  weight_tail_le novak_weight aleph_one_le_continuum

theorem tailNovak_piCharacter : piCharacter OmegaOneTailNovak ≤ ℵ₀ :=
  piCharacter_tail_le.trans ((piCharacter_le_piWeight _).trans novak_piWeight)

theorem tailNovak_spread : 𝔠 ≤ spread OmegaOneTailNovak :=
  novak_spread.trans
    (spread_le_of_isEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding)

theorem tailNovak_tightness : 𝔠 ≤ tightness OmegaOneTailNovak :=
  novak_tightness.trans
    (tightness_le_of_isEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding)

private theorem emb : ∃ f : Carrier → OmegaOneTailNovakIndiscrete, IsEmbedding f :=
  ⟨_, RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding.comp
    (IsEmbedding.inl.comp (isEmbedding_prodMkLeft (WithTopology.toTopology ⊤ false)))⟩

theorem tailNovakIndiscrete_size : #OmegaOneTailNovakIndiscrete = 2 ^ 𝔠 := by
  apply tail_size
  have hk := aleph0_le_continuum.trans (cantor (𝔠 : Cardinal.{0})).le
  rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, cardinal_carrier,
    mk_congr (WithTopology.equiv Bool ⊤), mk_bool, mk_unit]
  have h2 : (2 : Cardinal.{0}) ≤ ℵ₀ := by exact_mod_cast (natCast_lt_aleph0 (n := 2)).le
  rw [NovakAccumulation.κ, Cardinal.mul_eq_left hk (h2.trans hk) (by norm_num)]
  exact add_eq_left hk (one_lt_aleph0.le.trans hk)

theorem tailNovakIndiscrete_weight : weight OmegaOneTailNovakIndiscrete ≤ 𝔠 := by
  have : Nonempty Carrier := ⟨novakNat 0⟩
  apply weight_tail_le _ aleph_one_le_continuum
  rw [weight_sum, weight_prod]
  exact max_le (max_le novak_weight
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum))
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)

private theorem piWeight_Y : piWeight Y ≤ ℵ₀ := by
  let V (n : ℕ) : Set Y := Sum.inl '' ({novakNat n} ×ˢ (Set.univ : Set I))
  let W : Set Y := range Sum.inr
  have hc : (insert W (range V)).Countable := (countable_range _).insert _
  refine (piWeight_le_iff le_rfl).mpr ⟨_, ⟨?_, ?_⟩, le_aleph0_iff_set_countable.mpr hc⟩
  · rintro _ (rfl | ⟨n, rfl⟩)
    · exact ⟨IsOpenEmbedding.inr.isOpen_range, range_nonempty _⟩
    · exact ⟨IsOpenEmbedding.inl.isOpenMap _ ((novakNat_open n).prod isOpen_univ),
        ((singleton_nonempty _).prod univ_nonempty).image _⟩
  intro U hu hn
  obtain ⟨⟨x, i⟩ | ⟨⟩, hx⟩ := hn
  · obtain ⟨A, B, ha, hb, hxA, hiB, hs⟩ := isOpen_prod_iff.mp
      (hu.preimage continuous_inl) x i hx
    obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp novakNat_dense _ ha ⟨x, hxA⟩
    have he := ((IndiscreteTopology.isOpen_iff _).mp hb).resolve_left (nonempty_of_mem hiB).ne_empty
    exact ⟨_, mem_insert_of_mem _ (mem_range_self n), image_subset_iff.mpr
      ((prod_mono (singleton_subset_iff.mpr hm) he.ge).trans hs)⟩
  · refine ⟨W, mem_insert _ _, ?_⟩
    rintro _ ⟨⟨⟩, rfl⟩
    exact hx

theorem tailNovakIndiscrete_piCharacter : piCharacter OmegaOneTailNovakIndiscrete ≤ ℵ₀ :=
  piCharacter_tail_le.trans ((piCharacter_le_piWeight _).trans piWeight_Y)

theorem tailNovakIndiscrete_spread : 𝔠 ≤ spread OmegaOneTailNovakIndiscrete :=
  novak_spread.trans (spread_le_of_isEmbedding emb.choose_spec)

theorem tailNovakIndiscrete_tightness : 𝔠 ≤ tightness OmegaOneTailNovakIndiscrete :=
  novak_tightness.trans (tightness_le_of_isEmbedding emb.choose_spec)

assert_standard_axioms tailNovakIndiscrete_piCharacter
assert_standard_axioms tailNovakIndiscrete_weight
assert_standard_axioms tailNovakIndiscrete_spread

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_027

-- Source: TopologyByExample.Cardinals.StandardTightBounds
section _Consolidated_028

/-!
# Character and weight in the countable modification of Novák's space

Since the Lindelöf degree reaches the size of the space, only character
can force a larger weight. All three local and global invariants here
are unchanged by doubling the designated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.Standard

private theorem weight_formula {X : Type} [TopologicalSpace X]
    (hx : #X = 2 ^ 𝔠) (hl : 2 ^ 𝔠 ≤ lindelofDegree X) :
    weight X = max (2 ^ 𝔠) (character X) := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (max_le (hl.trans (lindelofDegree_le_weight _)) (character_le_weight _))
  rw [card, hx, max_eq_right (aleph0_le_continuum.trans (cantor _).le)]

theorem tightNovak_weight_eq :
    weight TightNovak.Space = max (2 ^ 𝔠) (character TightNovak.Space) :=
  weight_formula tightNovak_size tightNovak_lindelofDegree

theorem tightNovak_weight : weight TightNovak.Space ≤ 2 ^ (2 ^ 𝔠 : Cardinal) := by
  refine (weight_le_two_pow_card _).trans_eq ?_
  rw [card, tightNovak_size, max_eq_right (aleph0_le_continuum.trans (cantor _).le)]

theorem doubleTightNovak_character_eq :
    character DoubleTightNovak.Space = character TightNovak.Space :=
  double_character

theorem doubleTightNovak_pseudocharacter_eq :
    pseudocharacter DoubleTightNovak.Space = pseudocharacter TightNovak.Space :=
  double_pseudocharacter

theorem doubleTightNovak_weight_eq :
    weight DoubleTightNovak.Space = weight TightNovak.Space := by
  rw [weight_formula doubleTightNovak_size doubleTightNovak_lindelofDegree,
    doubleTightNovak_character_eq, tightNovak_weight_eq]

theorem doubleTightNovak_weight :
    weight DoubleTightNovak.Space ≤ 2 ^ (2 ^ 𝔠 : Cardinal) :=
  doubleTightNovak_weight_eq.trans_le tightNovak_weight

theorem tightNovak_weight_iff :
    weight TightNovak.Space = 2 ^ 𝔠 ↔ character TightNovak.Space ≤ 2 ^ 𝔠 := by
  rw [tightNovak_weight_eq, max_eq_left_iff]

assert_standard_axioms tightNovak_weight_iff
assert_standard_axioms doubleTightNovak_weight

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_028

-- Source: TopologyByExample.Cardinals.StandardTreeProducts
section _Consolidated_029

/-!
# Rigid attachments of the natural power and βℕ

At each level of the tree, requiring child labels above a prescribed
threshold gives an open set. A π-base supplies enough choices of
children to dominate every threshold function. An open dense tree
in either attachment then determines its π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter TopologicalSpace RigidTreeAttachment CardinalCharacteristics

namespace TreeLayer

open Kannan

private def high (g : ℕ → ℕ) : Node → Prop
  | [] => True
  | a :: x => g x.length < a.1 ∧ high g x

private theorem high_open (g : ℕ → ℕ) :
    IsOpen {x : RigidTreeLayer.X | high g x} := by
  apply RigidTreeLayer.isOpen_iff_treeOpen.mpr
  intro x hx
  exact (Kannan.late 0 x (g x.length)).mono (fun _ h ↦ ⟨h, hx⟩)

private theorem at_depth {U : Set RigidTreeLayer.X} (ho : IsOpen U) {x : Node}
    (hx : x ∈ U) {n : ℕ} (hn : x.length ≤ n) : ∃ y : Node, y ∈ U ∧ y.length = n := by
  induction n, hn using Nat.le_induction with
  | base => exact ⟨x, hx, rfl⟩
  | succ n _ ih =>
    obtain ⟨y, hy, he⟩ := ih
    obtain ⟨d, hd⟩ := (RigidTreeLayer.isOpen_iff_treeOpen.mp ho y hy).exists
    exact ⟨d :: y, hd, by simp [he]⟩

private theorem exists_bound {U : Set RigidTreeLayer.X} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ f : ℕ → ℕ, ∀ g, U ⊆ {x | high g x} → g ≤ᶠ[atTop] f := by
  obtain ⟨x, hx⟩ := hne
  have h (n : ℕ) : ∃ m : ℕ, ∀ g, U ⊆ {x | high g x} → List.length x ≤ n → g n ≤ m := by
    by_cases hn : List.length x ≤ n
    · obtain ⟨y, hy, he⟩ := at_depth ho hx hn
      obtain ⟨d, hd⟩ := (RigidTreeLayer.isOpen_iff_treeOpen.mp ho y hy).exists
      refine ⟨d.1, fun g hs _ ↦ ?_⟩
      have hh : high g (d :: y) := hs hd
      rw [← he]
      exact hh.1.le
    exact ⟨0, fun _ _ he ↦ (hn he).elim⟩
  choose f hf using h
  exact ⟨f, fun g hs ↦ (eventually_ge_atTop (List.length x)).mono fun n hn ↦ hf n g hs hn⟩

theorem piWeight_lower : dominatingNumber ≤ piWeight RigidTreeLayer.X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight RigidTreeLayer.X
  choose f hf using fun b : B ↦ exists_bound (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hm, hs⟩ := hr _ (high_open g) ⟨[], trivial⟩
  exact ⟨_, mem_range_self ⟨b, hm⟩, hf ⟨b, hm⟩ g hs⟩

theorem piWeight_eq_piCharacter (X : Type) [TopologicalSpace X] [SeparableSpace X] :
    piWeight X = piCharacter X := by
  rw [piWeight_eq_max_density_piCharacter, density_eq_aleph0_iff.mpr inferInstance,
    max_eq_right (aleph0_le_piCharacter X)]

theorem piCharacter_lower : dominatingNumber ≤ piCharacter RigidTreeLayer.X :=
  piWeight_lower.trans_eq (piWeight_eq_piCharacter _)

theorem piWeight_layer : piWeight RigidTreeLayer.X = piCharacter RigidTreeLayer.X :=
  piWeight_eq_piCharacter _

/-- The open, dense layer retains exactly its π-weight under attachment. -/
theorem piWeight_attachment (Z : Type) [TopologicalSpace Z] [SeparableSpace Z] [Nonempty Z] :
    piWeight (Space Z) = piWeight RigidTreeLayer.X := by
  apply le_antisymm
  · rw [piWeight_le_iff (aleph0_le_piWeight _)]
    obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight RigidTreeLayer.X
    refine ⟨image Space.tree '' B, ⟨?_, ?_⟩, mk_image_le.trans hb⟩
    · rintro _ ⟨U, hu, rfl⟩
      exact ⟨tree_openEmbedding.isOpenMap _ (ho _ hu).1, (ho _ hu).2.image _⟩
    intro U hu hne
    obtain ⟨x, hx⟩ := (tree_dense (Z := Z)).exists_mem_open hu hne
    obtain ⟨V, hv, hs⟩ := hr _ (hu.preimage tree_openEmbedding.continuous) ⟨x, hx⟩
    exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr hs⟩
  rw [piWeight_eq_piCharacter, piWeight_eq_piCharacter]
  exact piCharacter_le_openEmbedding tree_openEmbedding

private theorem size_attachment (Z : Type) [Infinite Z] : #(Space Z) = #Z := by
  let f : Z ⊕ Tree → Space Z := Sum.elim Space.base Space.tree
  have hf : Function.Surjective f := by
    rintro (z | t)
    · exact ⟨.inl z, rfl⟩
    exact ⟨.inr t, rfl⟩
  apply le_antisymm ((mk_le_of_surjective hf).trans ?_)
    (mk_le_of_injective (f := Space.base) (fun _ _ h ↦ Space.base.inj h))
  rw [mk_sum, lift_id, lift_id, mk_eq_aleph0 Tree, add_eq_left (aleph0_le_mk _) (aleph0_le_mk _)]

theorem size_power : #Power = 2 ^ 𝔠 :=
  (size_attachment _).trans NaturalsContinuumPower.cardinality

theorem extent_power : 𝔠 ≤ extent Power :=
  (continuum_le_extent_of_exists_closed_discrete
    NaturalsContinuumPower.closedDiscreteContinuum).trans
      (extent_le_of_isClosedEmbedding base_closedEmbedding)

theorem pseudocharacter_power : 𝔠 ≤ pseudocharacter Power :=
  NatPower.pseudocharacter_nat.trans (pseudocharacter_le_injection
    base_closedEmbedding.continuous base_closedEmbedding.injective)

theorem tightness_power : 𝔠 ≤ tightness Power :=
  NatPower.tightness_nat.trans (tightness_le_of_isEmbedding base_closedEmbedding.isEmbedding)

theorem piWeight_power : piWeight Power = piCharacter Power := piWeight_eq_piCharacter _

theorem piWeight_power_lower : dominatingNumber ≤ piWeight Power :=
  piWeight_lower.trans_eq (piWeight_attachment _).symm

theorem size_stone : #Stone = 2 ^ 𝔠 := by
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
  rw [size_attachment, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

theorem spread_stone : 𝔠 ≤ spread Stone :=
  beta_nat_spread.trans (spread_le_of_isEmbedding base_closedEmbedding.isEmbedding)

theorem pseudocharacter_stone : 𝔠 ≤ pseudocharacter Stone :=
  beta_nat_tightness.trans ((tightness_le_character _).trans
    ((character_le_pseudocharacter_of_compact _).trans (pseudocharacter_le_injection
      base_closedEmbedding.continuous base_closedEmbedding.injective)))

theorem tightness_stone : 𝔠 ≤ tightness Stone :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding base_closedEmbedding.isEmbedding)

theorem piWeight_stone : piWeight Stone = piCharacter Stone := piWeight_eq_piCharacter _

theorem piWeight_stone_lower : dominatingNumber ≤ piWeight Stone :=
  piWeight_lower.trans_eq (piWeight_attachment _).symm

assert_standard_axioms piWeight_lower
assert_standard_axioms piWeight_attachment
assert_standard_axioms size_stone

end TreeLayer

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_029

-- Source: TopologyByExample.Cardinals.StandardUpper
section _Consolidated_030

/-!
# Cardinal functions for the upper-set topology on the open long ray

Cofinal sets are dense in the upper-set topology. Coinitial sets
select subcovers. The two directions of the open long ray have
different cofinalities, and its hereditary invariants reflect this.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.Cardinals.Standard

/-- Adding the greatest point, if present, turns a dense set into a
cofinal set. Apply this separately in each subspace. -/
theorem hereditaryDensity_upperSet_le (X : Type) [LinearOrder X] [TopologicalSpace X]
    [OrderClosedTopology X] : hereditaryDensity (WithUpperSet X) ≤ hereditaryDensity X := by
  have hk := aleph0_le_hereditaryDensity X
  rw [hereditaryDensity_le_iff hk]
  intro S
  let A : Set X := WithUpperSet.toUpperSet ⁻¹' S
  let e : A ≃ S := Equiv.refl _
  obtain ⟨D, hd, hs⟩ := exists_dense_mk_le_density A
  let T := {x : A | IsTop x}
  have ht : T.Subsingleton := fun _ ha _ hb ↦ le_antisymm (hb _) (ha _)
  have hc : #(D ∪ T : Set A) ≤ hereditaryDensity X :=
    (mk_union_le _ _).trans ((add_le_add
      (hs.trans (density_subspace_le_hereditaryDensity A))
      ((le_aleph0_iff_set_countable.mpr ht.countable).trans hk)).trans_eq (add_eq_self hk))
  refine (density_le_iff hk).mpr ⟨e '' (D ∪ T), ?_, mk_image_le.trans hc⟩
  intro x
  obtain ⟨a, rfl⟩ := e.surjective x
  obtain ⟨y, hy, hay⟩ := (hd.mono (subset_union_left (s := D) (t := T))).exists_ge'
    (fun _ h ↦ Or.inr h) a
  have h : e y ⤳ e a := (subtype_specializes_iff _ _).mpr
    (Topology.IsUpperSet.specializes_iff_le.mpr hay)
  exact closure_mono (singleton_subset_iff.mpr (mem_image_of_mem _ hy)) h.mem_closure

/-- In a first-countable conditionally complete order with a least element,
every nonempty family admits a countable coinitial sequence of indices. -/
theorem exists_coinitial_seq {X I : Type} [ConditionallyCompleteLinearOrderBot X]
    [TopologicalSpace X] [OrderTopology X] [FirstCountableTopology X] [Nonempty I] (f : I → X) :
    ∃ s : ℕ → I, ∀ i, ∃ n, f (s n) ≤ f i := by
  have h := isGLB_csInf (range_nonempty f) (OrderBot.bddBelow _)
  by_cases he : sInf (range f) ∈ range f
  · obtain ⟨i, hi⟩ := he
    exact ⟨fun _ ↦ i, fun j ↦ ⟨0, hi.trans_le (h.1 (mem_range_self j))⟩⟩
  obtain ⟨u, _, _, hu, ht⟩ := h.exists_seq_strictAnti_tendsto_of_notMem he (range_nonempty f)
  choose s hs using ht
  refine ⟨s, fun i ↦ ?_⟩
  have hl : sInf (range f) < f i :=
    lt_of_le_of_ne (h.1 (mem_range_self i)) (fun h ↦ he ⟨i, h.symm⟩)
  obtain ⟨n, hn⟩ := (hu.eventually (gt_mem_nhds hl)).exists
  exact ⟨n, (hs n).trans_le (le_of_lt hn)⟩

/-- Changing topology preserves the continuum cardinality. -/
theorem mk_openLongRayUpper : #OpenLongRayUpper = 𝔠 := LongSpaceCardinalities.openLongRay

/-- All distinct principal upper sets must appear in every basis. -/
theorem weight_openLongRayUpper : weight OpenLongRayUpper = 𝔠 := by
  let := OpenLongRayUpper.t0
  rw [Unfloored.weight_eq_max, Unfloored.weight_eq_mk, mk_openLongRayUpper,
    max_eq_right aleph0_lt_continuum.le]

/-- Distinct least neighbourhoods force the same lower bound on networks. -/
theorem networkWeight_openLongRayUpper : networkWeight OpenLongRayUpper = 𝔠 := by
  let := OpenLongRayUpper.t0
  rw [Unfloored.networkWeight_eq_max, Unfloored.networkWeight_eq_mk, mk_openLongRayUpper,
    max_eq_right aleph0_lt_continuum.le]

/-- A cofinal family can be chosen in every subspace using the ordinary topology. -/
theorem hereditaryDensity_openLongRayUpper : hereditaryDensity OpenLongRayUpper ≤ ℵ₁ :=
  (hereditaryDensity_upperSet_le OpenLongRay).trans ((hereditaryDensity_le_networkWeight _).trans
    ((networkWeight_le_weight _).trans weight_openLongRay))

/-- Select one member of a cover at each term of a coinitial sequence. -/
theorem hereditaryLindelof_openLongRayUpper : hereditaryLindelof OpenLongRayUpper = ℵ₀ := by
  refine le_antisymm ((hereditaryLindelof_le_iff le_rfl).mpr ?_) (aleph0_le_hereditaryLindelof _)
  intro S
  rw [lindelofDegree_le_iff le_rfl]
  intro U ho hu
  cases isEmpty_or_nonempty S with
  | inl h =>
    exact ⟨∅, empty_subset _, le_aleph0_iff_set_countable.mpr countable_empty,
      eq_univ_of_forall fun x ↦ isEmptyElim x⟩
  | inr h =>
    let f : S → LongRay := fun x ↦ (WithUpperSet.ofUpperSet x.val).val
    obtain ⟨s, hs⟩ := exists_coinitial_seq f
    have hex (n : ℕ) : ∃ V ∈ U, s n ∈ V :=
      mem_sUnion.mp (show s n ∈ ⋃₀ U by rw [hu]; trivial)
    choose V hv hsV using hex
    refine ⟨range V, range_subset_iff.mpr hv,
      le_aleph0_iff_set_countable.mpr (countable_range _), eq_univ_of_forall fun x ↦ ?_⟩
    obtain ⟨n, hn⟩ := hs x
    refine mem_sUnion.mpr ⟨V n, mem_range_self _, ?_⟩
    have hsp := hsV n
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (ho _ (hv n))
    rw [← he] at hsp ⊢
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hw
      (show (s n).val ≤ x.val from hn) hsp

assert_standard_axioms weight_openLongRayUpper
assert_standard_axioms hereditaryDensity_openLongRayUpper
assert_standard_axioms hereditaryLindelof_openLongRayUpper

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_030
