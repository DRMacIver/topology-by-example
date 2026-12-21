/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.OpenProblems.Resolved.CompactFrontierRecheck
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Spaces.TodorcevicStrongS

/-!
# A regular space with separable closed subspaces under diamond

Under CH choose one point of the Cantor cube on ω₁ at each countable ordinal.
Meet earlier dense unions of basic cylinders, retaining the freedom to prescribe
a final nonzero coordinate. The resulting set is nonseparable and meets every
closed nowhere dense set in a countable set. Adjoining a countable dense set
makes every closed subspace separable. A large hereditarily separable summand
under diamond then gives the required cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LuzinRows

private abbrev Ω := OmegaOne
private abbrev Cube := Ω → Bool
private abbrev Pattern := Finset Ω × Finset Ω

private def cell (p : Pattern) : Set Cube :=
  {x | ∀ i ∈ p.1, x i = decide (i ∈ p.2)}

private theorem cell_open (p : Pattern) : IsOpen (cell p) := by
  unfold cell
  simp only [ofPred_forall]
  exact isOpen_biInter_finset fun i _ ↦
    (isOpen_discrete ({decide (i ∈ p.2)} : Set Bool)).preimage
      (show Continuous (fun f : Cube ↦ f i) from continuous_apply i)

private theorem cell_basis {U : Set Cube} (hu : IsOpen U) (x : U) :
    ∃ p, x.val ∈ cell p ∧ cell p ⊆ U := by
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hu x.val x.property
  refine ⟨(F, F.filter fun i ↦ x.val i), fun i hi ↦ ?_, fun y hy ↦ hs fun i hi ↦ ?_⟩
  · simp [hi]
  · have h : y i = x.val i := by simpa [show i ∈ F from hi] using hy i hi
    rw [h]
    exact (hv i hi).2

private abbrev Code := ℕ → Pattern

private def region (p : Code) := ⋃ n, cell (p n)

/-- The Cantor cube on the countable ordinals is separable. -/
local instance cube_sep : SeparableSpace Cube := by
  obtain ⟨e⟩ : Nonempty (Ω ↪ (ℕ → Bool)) := show #Ω ≤ #(ℕ → Bool) by
    simp only [mk_arrow, mk_nat, mk_bool, lift_id,
      two_power_aleph0]
    exact TodorcevicStrongSSpace.cardinality.le.trans (aleph_one_le_iff.mpr aleph0_lt_continuum)
  exact Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

private theorem dense_region {U : Set Cube} (hu : IsOpen U)
    (hd : Dense U) : ∃ p, Dense (region p) ∧ region p ⊆ U := by
  obtain ⟨D, hc, hD⟩ := exists_countable_dense Cube
  have he : Dense (U ∩ D) := fun x ↦
    closure_minimal (hD.open_subset_closure_inter hu) isClosed_closure (hd x)
  obtain ⟨t, ht⟩ := (Set.countable_iff_exists_surjective he.nonempty).mp
    (hc.mono inter_subset_right)
  choose p hp hs using fun n ↦ cell_basis hu ⟨(t n).val, (t n).property.1⟩
  refine ⟨p, he.mono ?_, iUnion_subset hs⟩
  intro y hy
  obtain ⟨n, hn⟩ := ht ⟨y, hy⟩
  exact mem_iUnion.mpr ⟨n, (show (t n).val = y from congrArg Subtype.val hn) ▸ hp n⟩

private theorem rows (ch : continuum.{0} = ℵ₁) :
    ∃ f : Ω → Cube, (∀ a b, a ≤ b → f a b = decide (a = b)) ∧
      ∀ U : Set Cube, IsOpen U → Dense U → (range f \ U).Countable := by
  have ho : #Ω = 𝔠 := TodorcevicStrongSSpace.cardinality.trans ch.symm
  have he : #Code = #Ω := by
    simp only [Code, Pattern, mk_arrow, mk_nat, mk_prod, mk_finset_of_infinite,
      lift_id, ho, mul_eq_self aleph0_le_continuum, continuum_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let J (a : Ω) := {p : Code | e p < a ∧ Dense (region p)}
  have hc (a : Ω) : Countable (J a) :=
    ((OmegaOne.countable_Iio a).preimage e.injective).mono
      (show J a ⊆ e ⁻¹' Iio a from fun _ h ↦ h.1) |>.to_subtype
  choose g hg using fun a ↦ (dense_iInter_of_isOpen
    (fun p : J a ↦ (show IsOpen (region p.val) from isOpen_iUnion fun _ ↦ cell_open _))
    (fun p ↦ p.property.2)).nonempty
  let f : Ω → Cube := fun a b ↦ if b < a then g a b else decide (a = b)
  refine ⟨f, fun _ _ h ↦ ite_eq_right (not_lt.mpr h), ?_⟩
  intro U hu hd
  obtain ⟨p, hp, hs⟩ := dense_region hu hd
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (countable_iUnion fun n ↦ (p n).1.finite_toSet.countable)
  refine ((OmegaOne.countable_Iic (max b (e p))).image f).mono ?_
  rintro _ ⟨⟨a, rfl⟩, ha⟩
  refine ⟨a, ?_, rfl⟩
  change a ≤ max b (e p)
  apply le_of_not_gt
  intro h
  apply ha
  apply hs
  have hm : g a ∈ region p := mem_iInter.mp (hg a) ⟨p, (max_lt_iff.mp h).2, hp⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  refine mem_iUnion.mpr ⟨n, fun i hi ↦ ?_⟩
  have hi' : i ≤ b := hb (mem_iUnion.mpr ⟨n, hi⟩)
  exact (ite_eq_left (hi'.trans_lt (max_lt_iff.mp h).1)).trans (hn i hi)

private theorem nonsep {f : Ω → Cube} (hf : ∀ a b, a ≤ b → f a b = decide (a = b)) :
    ¬ SeparableSpace (range f) := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (range f)
  let r (x : range f) := x.property.choose
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image r)
  obtain ⟨a, ha⟩ := exists_gt b
  let U := {x : range f | x.val a = true}
  have ho : IsOpen U := (isOpen_discrete ({true} : Set Bool)).preimage
    (show Continuous (fun x : range f ↦ x.val a) from
      (continuous_apply a).comp continuous_subtypeVal)
  obtain ⟨x, hx, hxa⟩ := hd.exists_mem_open ho
    ⟨⟨f a, mem_range_self a⟩, (hf a a le_rfl).trans (decide_eq_true rfl)⟩
  have hlt : r x < a := (hb (mem_image_of_mem _ hx)).trans_lt ha
  have he : f (r x) = x.val := x.property.choose_spec
  exact hlt.ne (of_decide_eq_true ((hf _ _ hlt.le).symm.trans
    ((congrFun he a).trans hxa)))

private theorem traces {S D : Set Cube} (hc : D.Countable) (hd : Dense D)
    (hs : ∀ U : Set Cube, IsOpen U → Dense U → (S \ U).Countable)
    (A : Set (D ∪ S : Set Cube)) (ha : IsClosed A) : SeparableSpace A := by
  obtain ⟨F, hf, rfl⟩ := isClosed_induced_iff.mp ha
  let Y := (D ∪ S : Set Cube)
  let Z := (Subtype.val : Y → Cube) ⁻¹' F
  let v (x : Z) := x.val.val
  have hv : IsEmbedding v := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hd' : Dense (frontier F)ᶜ := by
    rw [dense_iff_closure_eq, closure_compl, interior_frontier hf, compl_empty]
  let R := D ∪ (S \ (frontier F)ᶜ)
  have hr : R.Countable := hc.union (hs _ isClosed_frontier.isOpen_compl hd')
  refine ⟨v ⁻¹' R, hr.preimage hv.injective, fun x ↦ ?_⟩
  rw [hv.closure_eq_preimage_closure_image]
  by_cases h : v x ∈ interior F
  · refine closure_mono ?_ (hd.open_subset_closure_inter isOpen_interior h)
    rintro y ⟨hy, hyd⟩
    exact ⟨⟨⟨y, Or.inl hyd⟩, show y ∈ F from interior_subset hy⟩, Or.inl hyd, rfl⟩
  · apply subset_closure
    refine ⟨x, ?_, rfl⟩
    rcases x.val.property with hx | hx
    · exact Or.inl hx
    exact Or.inr ⟨hx, not_not.mpr ⟨subset_closure x.property, h⟩⟩

private theorem sum_closed {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [HereditarilySeparableSpace X] (hy : ∀ F : Set Y, IsClosed F → SeparableSpace F)
    (F : Set (X ⊕ Y)) (hf : IsClosed F) : SeparableSpace F := by
  have : SeparableSpace (Sum.inl ⁻¹' F) := HereditarilySeparableSpace.out _
  have : SeparableSpace (Sum.inr ⁻¹' F) := hy _ (hf.preimage continuous_inr)
  let l : (Sum.inl ⁻¹' F) → F := fun x ↦ ⟨Sum.inl x.val, x.property⟩
  let r : (Sum.inr ⁻¹' F) → F := fun y ↦ ⟨Sum.inr y.val, y.property⟩
  have hl : Continuous l := (continuous_inl.comp continuous_subtypeVal).subtype_mk _
  have hr : Continuous r := (continuous_inr.comp continuous_subtypeVal).subtype_mk _
  apply isSeparable_univ_iff.mp
  refine ((isSeparable_range hl).union (isSeparable_range hr)).mono ?_
  rintro ⟨x | y, h⟩ _
  · exact Or.inl ⟨⟨x, h⟩, rfl⟩
  · exact Or.inr ⟨⟨y, h⟩, rfl⟩

/-- TBE-OP-4070. Diamond gives a large closed-separable regular space with
a nonseparable subspace. -/
public theorem exists_large (h : OrdinalCombinatorics.Diamond) :
    PearlTopologyProceedings2.RudinA2RegularClosedSeparableNotHereditarilySeparableLarge := by
  obtain ⟨X, t, hc, ht, hw, _, hs⟩ := Solutions.CompactFrontierRecheck.op4844 h
  obtain ⟨D, hd, hD⟩ := exists_countable_dense Cube
  obtain ⟨f, hf, hu⟩ := rows (SetTheory.ch_of_diamond h)
  let Y := (D ∪ range f : Set Cube)
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance,
    (lt_of_not_ge hw).trans_le (mk_le_of_injective Sum.inl_injective), ?_,
    sum_closed (traces hd hD hu)⟩
  intro hall
  let i : range f → X ⊕ Y := Sum.inr ∘ inclusion subset_union_right
  have hi : IsEmbedding i := IsEmbedding.inr.comp (IsEmbedding.inclusion subset_union_right)
  have : SeparableSpace (range i) := hall.out _
  exact nonsep hf (hi.toHomeomorph.symm.surjective.denseRange.separableSpace
    hi.toHomeomorph.symm.continuous)

end TopologyByExample.OpenProblems.Resolved.LuzinRows
