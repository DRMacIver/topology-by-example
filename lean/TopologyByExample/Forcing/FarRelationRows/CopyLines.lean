/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.FarRelationRows.RowsOfCopies
import TopologyByExample.Forcing.PartitionTight.Force
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Copies of posets which preserve lines

The one-step preservation property for the lines of a partition into closed sets passes from a
proper poset `Q` to a copy `R` if `Q` belongs to all suitable submodels which contain `R`
(`IsCopy.preservesLines`). A table for `R` gives a table for `Q`, and the trees which these tables
have in the generic extension agree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration NamedOrder PPointLimit PartitionTight

section Image

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R Q : ForcingPoset V}
  {π A C Ω T p p' : ZFSet.{u}} {w w₀ : Node}

/-- The image of the part of the table `T` over `A`. -/
private def img (Q : ForcingPoset V) (π A T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ q ∈ Q.P, ∃ i ∈ ZFSet.omega.{u}, z = ZFSet.pair q i ∧ ∃ a ∈ A,
    ZFSet.pair a q ∈ π ∧ ZFSet.pair a i ∈ T) (ZFSet.prod Q.P ZFSet.omega)

private theorem mem_img (D : IsCopy R Q π) (hA : A ⊆ R.P) {q : ZFSet.{u}} :
    ZFSet.pair q (nd w) ∈ img Q π A T ↔ ∃ a ∈ A, apply π a = q ∧ ZFSet.pair a (nd w) ∈ T := by
  constructor
  · intro h
    obtain ⟨-, q', -, i, -, h, a, ha, h1, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨a, ha, (D.pair_iff (hA ha)).mp h1, h2⟩
  · rintro ⟨a, ha, rfl, h⟩
    have hq := D.map_mem (hA ha)
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, nd_mem_omega w⟩, _, hq, _,
      nd_mem_omega w, rfl, a, ha, (D.pair_iff (hA ha)).mpr rfl, h⟩

variable (D : IsCopy R Q π) (hA : ∀ a, a ∈ A ↔ R.Le a p)
  (hp : ∀ a ∈ R.P, Q.Le (apply π a) p' ↔ R.Le a p) (h : PosTable C Ω R.P R.le T p w₀)

include D hA

include h in
private theorem posTable_img : PosTable C Ω Q.P Q.le (img Q π A T) p' w₀ := by
  have hs : A ⊆ R.P := fun a ha ↦ ((hA a).mp ha).mem_left
  refine ⟨fun q _ q' hq' w _ hle hT ↦ ?_, fun q _ w x _ hw hT ↦ ?_, fun q _ w _ hw hT b hb m ↦ ?_⟩
  · obtain ⟨a, ha, rfl, hT'⟩ := (mem_img D hs).mp hT
    obtain ⟨b, hb, rfl⟩ := D.onto q' hq'
    have hba : R.Le b a := (D.le_iff b hb a (hs ha)).mpr hle
    have hap := (hA a).mp ha
    exact (mem_img D hs).mpr ⟨b, (hA b).mpr (hba.trans hap), rfl,
      h.down a (hs ha) b hb w hap hba hT'⟩
  · obtain ⟨a, ha, rfl, hT'⟩ := (mem_img D hs).mp hT
    exact (mem_img D hs).mpr ⟨a, ha, rfl, h.closed a (hs ha) w x ((hA a).mp ha) hw hT'⟩
  · obtain ⟨a, ha, rfl, hT'⟩ := (mem_img D hs).mp hT
    have hap := (hA a).mp ha
    obtain ⟨r, hr, hra, x, hx, hT⟩ := h.ext a (hs ha) w hap hw hT' b hb m
    have hra : R.Le r a := hra
    exact ⟨_, D.map_mem hr, (D.le_iff r hr a (hs ha)).mp hra, x, hx,
      (mem_img D hs).mpr ⟨r, (hA r).mpr (hra.trans hap), rfl, hT⟩⟩

include hp in
private theorem treeAt_subset : treeAt R.P R.le T p ⊆ treeAt Q.P Q.le (img Q π A T) p' := by
  have hs : A ⊆ R.P := fun a ha ↦ ((hA a).mp ha).mem_left
  rintro w ⟨r, hr, hrp, hT⟩
  exact ⟨_, D.map_mem hr, (hp r hr).mpr hrp, (mem_img D hs).mpr ⟨r, (hA r).mpr hrp, rfl, hT⟩⟩

include h in
private theorem genTree_subset {H : Set ZFSet.{u}} (hH : H ⊆ {a | a ∈ R.P}) :
    genTree {q | ∃ a ∈ H, apply π a = q} (img Q π A T) ⊆ genTree H T := by
  have hs : A ⊆ R.P := fun a ha ↦ ((hA a).mp ha).mem_left
  rintro w ⟨_, ⟨a, ha, rfl⟩, hT⟩
  obtain ⟨b, hb, he, hT⟩ := (mem_img D hs).mp hT
  exact ⟨a, ha, h.down b (hs hb) a (hH ha) w ((hA b).mp hb) (D.le_of_eq (hH ha) (hs hb) he.symm) hT⟩

end Image

private theorem Meets.mono' {C : ZFSet.{u}} {ℓ : Line.{u}} {S S' : Set Node} {w : Node}
    (h : Meets C ℓ S w) (hs : S ⊆ S') : Meets C ℓ S' w := fun l ↦
  let ⟨v, hv, h⟩ := h l
  ⟨v, hs hv, h⟩

/-- **Copies of posets which preserve lines** preserve lines, if the poset is proper and belongs to
all suitable submodels which contain the copy. -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.preservesLines
    {M : CTM.{u}} {R Q : ForcingPoset M.carrier}
    {π C Ω B X : ZFSet.{u}} (D : IsCopy R Q π) (hd : InSubmodels R Q)
    (hprop : IsProperIn M.carrier Q) (hQ : PreservesLines M.carrier Q C Ω B X) :
    PreservesLines M.carrier R C Ω B X := by
  intro θ N ℓ A hs hP hle hC hΩ hB hX hℓ hF p hpN hp T hT w₀ hpos hmeet
  have hm := A.model
  obtain ⟨hP', hle'⟩ := hd θ N hm hs hP hle
  obtain ⟨π, hπ, D⟩ := D.exists_mem_submodel hm hP hle hP' hle'
  have hne := A.nonempty
  have hω := A.omega
  have hs' := powerset_mem_of_copy D hm.mem hm.regular hm.omega hs (hm.elem.2.2.1 hP')
  have himg {A' T' : ZFSet.{u}} (h1 : A' ∈ N) (h2 : T' ∈ N) : img Q π A' T' ∈ N :=
    sep_mem_model hm (prod_mem_submodel hm hP' hω) (by bdef hne)
  let A₀ := ZFSet.sep (fun a ↦ ZFSet.pair a p ∈ R.le) R.P
  have hA₀ (a) : a ∈ A₀ ↔ R.Le a p :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ ForcingPoset.Le.mem_left h)
  have hA₀N : A₀ ∈ N := sep_mem_model hm hP (by bdef hne)
  have hp₀ (a) (ha : a ∈ R.P) : Q.Le (apply π a) (apply π p) ↔ R.Le a p :=
    (D.le_iff a ha p hp).symm
  obtain ⟨y, hyp, hgen, hy⟩ := hQ θ N ℓ A hs' hP' hle' hC hΩ hB hX hℓ hF (apply π p)
    (D.map_mem_submodel hm hπ hP' hp hpN) (D.map_mem hp) _ (himg hA₀N hT) w₀
      (posTable_img D hA₀ hpos) (Meets.mono' hmeet (treeAt_subset D hA₀ hp₀))
  obtain ⟨a, ha, rfl⟩ := D.onto y hyp.mem_left
  refine ⟨a, (hp₀ a ha).mp hyp, D.isNGenericIn hm hπ hP' ha hgen, fun H hH haH ↦ ?_⟩
  have hG := D.isGeneric hH
  obtain ⟨hF', hM⟩ := hy _ hG ⟨a, haH, rfl⟩
  refine ⟨fast_of_fullTables A hs hP hle hC hΩ hH fun T' hT' hf ↦ ?_,
    Meets.mono' hM (genTree_subset D hA₀ hpos hH.subset)⟩
  -- The image of a full table is full.
  have h1 (a) : a ∈ R.P ↔ R.Le a R.one := ⟨R.le_one a, ForcingPoset.Le.mem_left⟩
  have h2 (a) (ha : a ∈ R.P) : Q.Le (apply π a) Q.one ↔ R.Le a R.one :=
    iff_of_true (Q.le_one _ (D.map_mem ha)) (R.le_one a ha)
  have hfull : FullTable Q C Ω (img Q π R.P T') := by
    refine ⟨posTable_img D h1 hf.table, fun q hq ↦ ?_⟩
    obtain ⟨b, hb, rfl⟩ := D.onto q hq
    obtain ⟨r, hr, hT⟩ := hf.root b hb
    exact ⟨_, (D.le_iff r hr.mem_left b hb).mp hr,
      (mem_img D fun _ h ↦ h).mpr ⟨r, hr.mem_left, rfl, hT⟩⟩
  have hI := himg hP hT'
  obtain ⟨v, -, hv⟩ := hF' _ (genTree_mem_reals hprop A hs' hP' hle' hI hgen hG ⟨a, haH, rfl⟩)
    (hfull.positive (hm.trans (A.stepSet_mem hC hΩ)) (hm.trans hI) hG)
  exact ⟨v, Meets.mono' hv (genTree_subset D h1 hf.table hH.subset)⟩

end TopologyByExample.Forcing.FarRelationRows
