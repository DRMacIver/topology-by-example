/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Ordinal.Topology
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.SparseTwin015
import TopologyByExample.Theorems.SparseTwin058
import Mathlib.Tactic.TypeStar

/-!
# Isolated points and countable intersections of open sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Order
open scoped Ordinal

/-- Only the false proposition is nonisolated. -/
theorem sierpinski_almost : AlmostDiscreteSpace Prop := by
  refine ⟨False, ?_, ?_⟩
  · intro h
    have he := FortissimoSierpinski.isOpen_prop_iff.mp h rfl
    exact absurd (show True = False from he) (by simp)
  · intro x hx
    rw [show x = True by simp_all]
    exact isOpen_singleton_true

/-- Adjoining an isolated point leaves just one nonisolated point. -/
theorem point_sierpinski_almost : AlmostDiscreteSpace (Unit ⊕ Prop) := by
  obtain ⟨p, hp, h⟩ := sierpinski_almost.exists_not_isOpen_singleton
  refine ⟨.inr p, ?_, ?_⟩
  · intro ho
    apply hp
    have he : Sum.inr ⁻¹' ({Sum.inr p} : Set (Unit ⊕ Prop)) = {p} := by ext; simp
    rw [← he]
    exact (isOpen_sum_iff.mp ho).2
  · rintro (x|x) hx
    · simpa using isOpenMap_inl ({x} : Set Unit) (isOpen_discrete _)
    · simpa using isOpenMap_inr {x} (h x fun he ↦ hx (congrArg Sum.inr he))

/-- The excluded point is the only nonisolated point of the either–or space. -/
theorem EitherOr.almost :
    AlmostDiscreteSpace (OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  refine ⟨.inl OpenExtension.point, ?_, ?_⟩
  · intro ho
    have h := isOpen_sum_iff'.mp ho rfl (WithTopology.toTopology ⊥ (0 : ℝ))
    exact Option.some_ne_none _ (Sum.inl.inj h)
  · intro x hx
    exact isOpen_sum_iff'.mpr fun h ↦ (hx (Eq.symm h)).elim

/-- Only the distinguished point of Arens–Fort is nonisolated. -/
theorem ArensFort.almost : AlmostDiscreteSpace ArensFort := by
  refine ⟨basePoint, fun h ↦ ?_, fun _ hn ↦ isOpen_singleton_of_ne hn⟩
  have hc := columnFilter_le_nhds (h.mem_nhds (mem_singleton _))
  obtain ⟨m,hm⟩ :=
    (mem_columnFilter.mp (inter_mem hc (compl_singleton_mem_columnFilter basePoint))).exists
  obtain ⟨n,hn,hn'⟩ := hm.exists
  exact hn' hn

namespace OrdinalSpace

private theorem almost {α : Ordinal.{0}} (h : ω < α) (h' : α ≤ ω * 2) :
    AlmostDiscreteSpace (Iio α) := by
  refine ⟨⟨ω,h⟩, ?_, ?_⟩
  · intro ho
    have hh := isOpen_Iio.isOpenEmbedding_subtypeVal.isOpenMap _ ho
    rw [image_singleton] at hh
    exact SuccOrder.isOpen_singleton_iff.mp hh Ordinal.isSuccLimit_omega0
  intro x hx
  have hn : ¬IsSuccLimit x.val := by
    intro hl
    have hw := Ordinal.omega0_le_of_isSuccLimit hl
    have hlt : ω < x.val := lt_of_le_of_ne hw (fun he ↦ hx (Subtype.ext he.symm))
    have hh := Ordinal.omega0_le_of_isSuccLimit (Ordinal.isSuccLimit_sub hl.isSuccPrelimit hlt)
    have hge : ω + ω ≤ x.val := by
      simpa [Ordinal.add_sub_cancel_of_le hw] using add_le_add_right hh ω
    rw [Ordinal.mul_two] at h'
    exact (x.property.trans_le h').not_ge hge
  have ho := SuccOrder.isOpen_singleton_iff.mpr hn
  convert ho.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ Iio α)) using 1
  ext
  simp [Subtype.ext_iff]

/-- Below ω+1 the first infinite ordinal is the only nonisolated point. -/
theorem almost_succ : AlmostDiscreteSpace (Iio (ω + 1 : Ordinal.{0})) :=
  almost omega0_lt_omega0_add_one (by
    rw [Ordinal.mul_two]
    exact add_le_add_right Ordinal.one_lt_omega0.le _)

/-- Below ω·2 the first infinite ordinal is still the only nonisolated point. -/
theorem almost_limit : AlmostDiscreteSpace (Iio (ω * 2 : Ordinal.{0})) :=
  almost omega0_lt_omega0_mul_two le_rfl

end OrdinalSpace

/-- Countably many cocountable neighbourhoods of the new point have
cocountable intersection. -/
theorem Fortissimo.p_space {Y : Type*} : PSpace (Fortissimo Y) := by
  constructor
  intro s hs
  obtain ⟨U,hu,rfl⟩ := hs.eq_iInter_nat
  intro hp
  rw [preimage_iInter, compl_iInter]
  exact countable_iUnion fun n ↦ hu n (mem_iInter.mp hp n)

/-- The extra required point persists under countable intersection. -/
theorem FortissimoSierpinski.p_space : PSpace FortissimoSierpinski := by
  constructor
  intro s hs
  obtain ⟨U,hu,rfl⟩ := hs.eq_iInter_nat
  intro hp
  have h n := hu n (mem_iInter.mp hp n)
  refine ⟨mem_iInter.mpr fun n ↦ (h n).1, (countable_iUnion fun n ↦ (h n).2).mono ?_⟩
  intro a ha
  exact mem_iUnion.mpr (not_forall.mp fun hh ↦ ha (mem_iInter.mpr hh))

/-- The doubled cocountable topology is a P-space. -/
theorem CocountableReal.double_p_space :
    PSpace (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  have : PSpace (CocountableTopology ℝ) := by
    constructor
    intro s hs
    obtain ⟨U,hu,rfl⟩ := hs.eq_iInter_nat
    apply CocountableTopology.isOpen_iff.mpr
    rintro ⟨x,hx⟩
    rw [compl_iInter]
    exact countable_iUnion fun n ↦ CocountableTopology.isOpen_iff.mp (hu n) ⟨x,mem_iInter.mp hx n⟩
  have : PSpace (WithTopology Bool ⊤) := by
    constructor
    intro s hs
    obtain ⟨U,hu,rfl⟩ := hs.eq_iInter_nat
    apply (IndiscreteTopology.isOpen_iff _).mpr
    refine or_iff_not_imp_left.mpr fun hn ↦ ?_
    obtain ⟨x,hx⟩ := ne_empty_iff_nonempty.mp hn
    exact eq_univ_of_forall fun y ↦ mem_iInter.mpr fun n ↦ by
      have he := ((IndiscreteTopology.isOpen_iff _).mp (hu n)).resolve_left
        (show (U n).Nonempty from ⟨x,mem_iInter.mp hx n⟩).ne_empty
      rw [he]
      trivial
  infer_instance

/-- An infinite list of independent coordinate conditions cannot be imposed
by a single neighbourhood of a principal point. -/
theorem BingExampleG.not_p_space : ¬ PSpace Space := by
  classical
  intro h
  let q (n : ℕ) : Coord := {0,(n : ℝ)}
  have hq : Function.Injective q := by
    intro m n he
    rcases pair_eq_pair_iff.mp he with he|he
    · exact_mod_cast he.2
    · exact_mod_cast he.2.trans he.1
  let U (n) := cyl (point 0) {q n}
  have ho (n) : IsOpen (U n) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    exact (nhds_basis x).mem_iff.mpr ⟨{q n},trivial,fun _ hy ↦
      cyl_trans hx (basic_subset_cyl _ _ hy)⟩
  obtain ⟨f,-,hf⟩ := (nhds_point 0).mem_iff.mp
    ((PSpace.isOpen_iInter U ho).mem_nhds (mem_iInter.mpr fun _ ↦ mem_cyl_self _ _))
  obtain ⟨r,hr,hn⟩ := ((infinite_range_of_injective hq).sdiff f.finite_toSet).nonempty
  obtain ⟨n,rfl⟩ := hr
  let x : Space := ⟨(point 0).support \ {q n}⟩
  have hx : x ∈ cyl (point 0) f := by
    intro p hp
    exact ⟨fun hh ↦ hh.1,fun hh ↦ ⟨hh,fun he ↦ hn ((show p = q n from he) ▸ hp)⟩⟩
  have hh := mem_iInter.mp (hf hx) n (q n) (Finset.mem_singleton_self _)
  exact (hh.mpr (show 0 ∈ q n from Or.inl rfl)).2 rfl

end TopologyByExample
