/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import all TopologyByExample.Theorems.OrderMoreUpper
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.CoverMore
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Long well-orders in the upper topology

Every nonempty open set has a least element and hence belongs to every
basis. Distinct points below the last produce distinct open rays. We
also consider the cofinite and cocountable topologies for the variants
involving paths and sequences.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.OrdinalWeight

open FrontierMined RightOrderSourceRepresentatives CompactHausdorff
open SizeTwoGapResolutions WithUpper

private abbrev X (A : Type) := WithUpper (WithTop A)

variable {A : Type} [LinearOrder A] [WellFoundedLT A]

private instance : NoetherianSpace (X A) := upper_noetherian
private instance : HereditarilyLindelofSpace (X A) := hereditarilyLindelofSpace_of_noetherian
private instance : SoberSpace (X A) := upper_sober fun S _ ↦ by
  obtain ⟨x,hx,hs⟩ := WellFounded.has_min (wellFounded_lt (α := WithTop A))
    (upperBounds S) ⟨⊤,fun _ _ ↦ le_top⟩
  exact ⟨x,hx,fun y hy ↦ le_of_not_gt (hs y hy)⟩

private instance : WellFilteredSpace (X A) := wellFilteredSpace_of_soberSpace

omit [WellFoundedLT A] in
private theorem hyper : PreirreducibleSpace (X A) := by
  constructor
  intro U V hu hv hU hV
  obtain ⟨x,_,hx⟩ := hU
  obtain ⟨y,_,hy⟩ := hV
  exact ⟨max x y,trivial,IsUpper.isUpperSet_of_isOpen hu (le_max_left _ _) hx,
    IsUpper.isUpperSet_of_isOpen hv (le_max_right _ _) hy⟩

omit [WellFoundedLT A] in
private theorem complete_normal : CompletelyNormalSpace (X A) := by
  constructor
  intro S T hS hT
  rcases S.eq_empty_or_nonempty with rfl|⟨x,hx⟩
  · simp
  rcases T.eq_empty_or_nonempty with rfl|⟨y,hy⟩
  · simp
  rcases le_total x y with h|h
  · exact (disjoint_left.mp hT hx (closure_mono (singleton_subset_iff.mpr hy)
      (by rw [IsUpper.closure_singleton]; exact h))).elim
  exact (disjoint_left.mp hS (closure_mono (singleton_subset_iff.mpr hx)
    (by rw [IsUpper.closure_singleton]; exact h)) hy).elim

private theorem rigid : RigidSpace (X A) := by
  constructor
  intro e
  let f : WithTop A ≃o WithTop A := {
    toEquiv := (toUpper.trans e.toEquiv).trans toUpper.symm
    map_rel_iff' := by
      intro x y
      change e (toUpper x) ≤ e (toUpper y) ↔ toUpper x ≤ toUpper y
      rw [← IsUpper.specializes_iff,← IsUpper.specializes_iff]
      exact e.isEmbedding.isInducing.specializes_iff }
  ext x
  exact congrArg toUpper (DFunLike.congr_fun (Subsingleton.elim f (OrderIso.refl _)) (ofUpper x))

private theorem lower (h : 𝔠 < #A) : ¬WeightAtMostContinuum (X A) := by
  intro hw
  obtain ⟨B,hb,hc⟩ := hw.out
  let r (a : A) := Ioi (toUpper (a : WithTop A))
  have mem (a : A) : r a ∈ B := by
    have wf : WellFoundedLT (X A) := inferInstanceAs (WellFoundedLT (WithTop A))
    obtain ⟨x,hx,hm⟩ := WellFounded.has_min wf (r a)
      ⟨toUpper (⊤ : WithTop A),WithTop.coe_lt_top a⟩
    obtain ⟨U,hu,hs,hsu⟩ := hb.exists_subset_of_mem_open hx isOpen_Ioi
    rw [← Set.Subset.antisymm hsu (fun z hz ↦
      IsUpper.isUpperSet_of_isOpen (hb.isOpen hu) (le_of_not_gt (hm z hz)) hs)]
    exact hu
  let f (a : A) : B := ⟨r a,mem a⟩
  have hf : Function.Injective f := by
    intro a b he
    have h' : r a = r b := congrArg Subtype.val he
    apply le_antisymm
    · by_contra! hba
      have hh : toUpper (a : WithTop A) ∈ r b := WithTop.coe_lt_coe.mpr hba
      rw [← h'] at hh
      exact lt_irrefl (toUpper (a : WithTop A)) hh
    by_contra! hab
    have hh : toUpper (b : WithTop A) ∈ r a := WithTop.coe_lt_coe.mpr hab
    rw [h'] at hh
    exact lt_irrefl (toUpper (b : WithTop A)) hh
  exact h.not_ge ((mk_le_of_injective hf).trans hc)

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private abbrev K : Type := ((2 : Cardinal) ^ 𝔠).ord.ToType

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private theorem size : ¬ #(X J) ≤ 2 ^ 𝔠 :=
  (large.trans_le (mk_le_of_injective (f := fun j : J ↦ toUpper (j : WithTop J))
    (toUpper.injective.comp WithTop.coe_injective))).not_ge

private theorem upper : #(X K) ≤ 2 ^ 𝔠 := by
  change #(Option K) ≤ 2 ^ 𝔠
  rw [mk_option, mk_ord_toType, add_one_eq (aleph0_le_continuum.trans (cantor 𝔠).le)]

private theorem weight : ¬WeightAtMostContinuum (X K) :=
  lower (by rw [mk_ord_toType]; exact cantor _)

private abbrev Co := CofiniteTopology J
private abbrev Cc := CocountableTopology J

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private instance : InjectivelyPathConnectedSpace Co :=
  ArcExampleCoverage.cofinite_arc ((cantor _).le.trans large.le)
private instance : HereditarilyLindelofSpace Co := hereditarilyLindelofSpace_of_noetherian
private instance : HereditarilyLindelofSpace Cc := CoverMore.cocountable J
private instance : SequentiallyDiscreteSpace Cc := AnticompactSpace.sequentiallyDiscreteSpace

private theorem no_co : ¬WeightAtMostContinuum Co := fun _ ↦
  large.not_ge ((mk_congr (CofiniteTopology.of (X := J))).le.trans
    weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum)

private theorem no_cc : ¬WeightAtMostContinuum Cc := fun _ ↦
  large.not_ge ((mk_congr (WithTopology.equiv J (cocountableTopology J))).symm.le.trans
    weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum)


/-- TBE-OP-8138. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op8138 : Curated100Frontier8138 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,weight⟩

/-- TBE-OP-9972. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op9972 : Curated100Frontier9972 :=
  ⟨X K,inferInstance,complete_normal,hyper,weight⟩

/-- TBE-OP-10031. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10031 : Curated100Frontier10031 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,weight⟩

/-- TBE-OP-10109. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10109 : Curated100Frontier10109 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,weight⟩

/-- TBE-OP-10426. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10426 : Curated100Frontier10426 :=
  ⟨X K,inferInstance,upper,inferInstance,weight⟩

/-- TBE-OP-10740. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10740 : Curated100Frontier10740 :=
  ⟨X K,inferInstance,complete_normal,inferInstance,weight⟩

/-- TBE-OP-10827. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10827 : Curated100Frontier10827 :=
  ⟨X K,inferInstance,upper,inferInstance,weight⟩

/-- TBE-OP-10943. The well-order with 2^𝔠 points has more than continuum weight. -/
public theorem op10943 : Curated100Frontier10943 :=
  ⟨X K,inferInstance,upper,rigid,weight⟩

/-- TBE-OP-8848. The upper topology on a very long well-order with a top. -/
public theorem op8848 : Curated100Frontier8848 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-9878. The upper topology on a very long well-order with a top. -/
public theorem op9878 : Curated100Frontier9878 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,size⟩

/-- TBE-OP-8720. A cofinite space admits injective paths. -/
public theorem op8720 : Curated100Frontier8720 :=
  ⟨Co,inferInstance,inferInstance,inferInstance,no_co⟩

/-- TBE-OP-10654. A cofinite space admits injective paths. -/
public theorem op10654 : Curated100Frontier10654 :=
  ⟨Co,inferInstance,inferInstance,inferInstance,no_co⟩

/-- TBE-OP-9243. The cocountable topology on a large index set. -/
public theorem op9243 : Curated100Frontier9243 :=
  ⟨Cc,inferInstance,inferInstance,inferInstance,no_cc⟩

/-- TBE-OP-10094. The cocountable topology on a large index set. -/
public theorem op10094 : Curated100Frontier10094 :=
  ⟨Cc,inferInstance,inferInstance,inferInstance,no_cc⟩

/-- TBE-OP-10258. The cocountable topology on a large index set. -/
public theorem op10258 : Curated100Frontier10258 :=
  ⟨Cc,inferInstance,inferInstance,sequentiallyDiscrete_not_hasNontrivialConvergentSequence,no_cc⟩

/-- TBE-OP-10279. The cocountable topology on a large index set. -/
public theorem op10279 : Curated100Frontier10279 :=
  ⟨Cc,inferInstance,inferInstance,inferInstance,no_cc⟩

end TopologyByExample.OpenProblems.Solutions.OrdinalWeight
