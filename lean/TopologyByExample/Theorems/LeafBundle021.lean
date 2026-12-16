/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Order.SuccPred.Fin
import Mathlib.Order.Sum.Order
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Order.Lattice
public import Mathlib.Topology.Order.OrderClosed
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CofiniteRightRayOmegaOnePlusOne
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Theorems.AlternatingReciprocals
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.ClosedRayTopologies
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.HomotopyMoreLong
import all TopologyByExample.Theorems.HomotopyMoreLong
public import TopologyByExample.Theorems.LocalOrderCover
import all TopologyByExample.Theorems.LocalOrderCover
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RightOrderOmegaOneTail
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.RightOrderTopologies
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.UltrametricPairs
import all TopologyByExample.Theorems.UltrametricPairs
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeakSphere

/-!
# `TopologyByExample.Theorems.LeafBundle021`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FixedOrders
section _Consolidated_001

/-!
# Fixed points in the two upper topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace FixedOrders

open RightOrderSourceRepresentatives WithUpper

private theorem upper_fixed {X : Type*} [LinearOrder X] [OrderBot X]
    (hs : ∀ u : ℕ → X, ∃ b, IsLUB (range u) b) : FixedPointProperty (WithUpper X) := by
  refine ⟨fun f hf ↦ ?_⟩
  let g : X → X := fun x ↦ ofUpper (f (toUpper x))
  have hg : Monotone g := fun x y h ↦ (IsUpper.specializes_iff (α := WithUpper X)).mp
    (((IsUpper.specializes_iff (α := WithUpper X)).mpr (show toUpper x ≤ toUpper y from h)).map hf)
  let u (n : ℕ) : X := g^[n] ⊥
  obtain ⟨b, hb⟩ := hs u
  have hu (n) : u (n + 1) = g (u n) := Function.iterate_succ_apply' _ _ _
  refine ⟨toUpper b, congrArg toUpper (show g b = b from le_antisymm ?_ ?_)⟩
  · by_contra! h
    have hn : f ⁻¹' Ioi (toUpper b) ∈ 𝓝 (toUpper b) :=
      (isOpen_Ioi.preimage hf).mem_nhds h
    have he : ∃ n, toUpper (u n) ∈ f ⁻¹' Ioi (toUpper b) := by
      rcases IsUpper.exists_Ioi_subset_of_mem_nhds hn with ⟨a, ha, hsub⟩ | h
      · by_contra! hh
        exact ha.not_ge (hb.2 (show ofUpper a ∈ upperBounds (range u) by
          rintro _ ⟨n, rfl⟩
          exact le_of_not_gt fun ht ↦ hh n (hsub ht)))
      · rw [h]
        exact ⟨0, trivial⟩
    obtain ⟨n, hn⟩ := he
    exact (show b < g (u n) from hn).not_ge ((hu n) ▸ hb.1 (mem_range_self (f := u) (n + 1)))
  · apply hb.2
    rintro _ ⟨n, rfl⟩
    cases n with
    | zero => exact bot_le
    | succ n =>
      rw [hu]
      exact hg (hb.1 (mem_range_self _))

/-- Increasing iterates have a supremum in the real interval. -/
theorem unit : FixedPointProperty (WithUpper (Icc (0 : ℝ) 1)) :=
  upper_fixed fun _ ↦ ⟨_, isLUB_sSup _⟩

/-- The countable ordinals admit suprema of all sequences. -/
theorem ordinal : FixedPointProperty (WithUpper OmegaOne) :=
  upper_fixed fun u ↦ ⟨_, isLUB_csSup (range_nonempty u)
    (OmegaOne.bddAbove_of_countable (countable_range _))⟩

/-- The successor map is monotone in the closed-ray topology. -/
theorem ordinal_free : ¬FixedPointProperty (WithUpperSet OmegaOne) := by
  intro h
  let f : WithUpperSet OmegaOne → WithUpperSet OmegaOne :=
    fun x ↦ WithUpperSet.toUpperSet (Order.succ (WithUpperSet.ofUpperSet x))
  have hm : Monotone f := fun _ _ hxy ↦ Order.succ_le_succ (α := OmegaOne) hxy
  obtain ⟨x, hx⟩ := h.out _ (IsUpperSet.monotone_iff_continuous.mp hm)
  exact (Order.lt_succ (WithUpperSet.ofUpperSet x)).ne' (congrArg WithUpperSet.ofUpperSet hx)

/-- The upper topology on the joined order admits a fixed point by countable iteration. -/
theorem joined : FixedPointProperty (WithUpper JoinedOrder) := by
  apply upper_fixed
  intro u
  let L : WithTop ℕ → JoinedOrder := fun n ↦ toLex (Sum.inl n)
  let R : ℕ → JoinedOrder := fun n ↦ toLex (Sum.inr (OrderDual.toDual n))
  have cases' (x : JoinedOrder) : (∃ n, L n = x) ∨ ∃ n, R n = x := by
    rcases h : ofLex x with n | n
    · exact .inl ⟨n, congrArg toLex h.symm⟩
    · exact .inr ⟨n, congrArg toLex h.symm⟩
  by_cases h : (R ⁻¹' range u).Nonempty
  · let n := sInf (R ⁻¹' range u)
    have hn := Nat.sInf_mem h
    refine ⟨R n, ⟨?_, fun _ hb ↦ hb hn⟩⟩
    intro x hx
    rcases cases' x with ⟨a, rfl⟩ | ⟨a, rfl⟩
    · exact Sum.Lex.inl_le_inr _ _
    · exact Sum.Lex.inr_le_inr_iff.mpr (Nat.sInf_le (show a ∈ R ⁻¹' range u from hx))
  let S := L ⁻¹' range u
  refine ⟨L (sSup S), ⟨?_, ?_⟩⟩
  · intro x hx
    rcases cases' x with ⟨a, rfl⟩ | ⟨a, rfl⟩
    · exact Sum.Lex.inl_le_inl_iff.mpr (le_sSup (s := S) hx)
    exact (h ⟨a, hx⟩).elim
  · intro x hx
    rcases cases' x with ⟨a, rfl⟩ | ⟨a, rfl⟩
    · exact Sum.Lex.inl_le_inl_iff.mpr (sSup_le fun i hi ↦
        Sum.Lex.inl_le_inl_iff.mp (hx (show L i ∈ range u from hi)))
    exact Sum.Lex.inl_le_inr _ _

private theorem upper_cont {X : Type*} [LinearOrder X] {f : WithUpper X → WithUpper X}
    (h : ∀ a : WithUpper X, IsOpen (f ⁻¹' Ioi a)) : Continuous f := by
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨a, rfl⟩
  rw [compl_Iic]
  exact h (toUpper a)

/-- The ordinary successor map is continuous in the upper topology. -/
theorem naturals : ¬FixedPointProperty (WithUpper ℕ) := by
  intro h
  let f (x : WithUpper ℕ) := toUpper (ofUpper x + 1)
  have hc : Continuous f := by
    apply upper_cont
    intro a
    induction a with | toUpper a =>
      cases a with
      | zero =>
        rw [show f ⁻¹' Ioi (toUpper (0 : ℕ)) = univ from eq_univ_of_forall
          fun x ↦ Nat.succ_pos (ofUpper x)]
        exact isOpen_univ
      | succ n =>
        convert isOpen_Ioi (a := toUpper n) using 1
        exact Set.ext fun x ↦ Nat.succ_lt_succ_iff
  obtain ⟨x, hx⟩ := h.out _ hc
  exact Nat.succ_ne_self _ (congrArg ofUpper hx)

/-- On the reverse order, the same map moves strictly downwards. -/
theorem reverseNaturals : ¬FixedPointProperty (WithUpper ℕᵒᵈ) := by
  intro h
  let f (x : WithUpper ℕᵒᵈ) := toUpper (OrderDual.toDual (OrderDual.ofDual (ofUpper x) + 1))
  have hc : Continuous f := by
    apply upper_cont
    intro a
    let n := OrderDual.ofDual (ofUpper a)
    convert isOpen_Ioi (a := toUpper (OrderDual.toDual (n - 1))) using 1
    ext x
    change OrderDual.ofDual (ofUpper x) + 1 < n ↔ OrderDual.ofDual (ofUpper x) < n - 1
    omega
  obtain ⟨x, hx⟩ := h.out _ hc
  exact Nat.succ_ne_self _ (congrArg (fun y ↦ OrderDual.ofDual (ofUpper y)) hx)

private abbrev Q := Icc (0 : ℚ) 1

private def step (x : Q) : Q :=
  ⟨(x.val + 1) / (x.val + 2), by
    have := x.property.1
    exact ⟨by positivity, div_le_one_of_le₀ (by linarith) (by positivity)⟩⟩

private theorem step_free (x : Q) : step x ≠ x := by
  intro h
  have hx := x.property.1
  have he : (x.val + 1) / (x.val + 2) = x.val := congrArg Subtype.val h
  have he' := (div_eq_iff (by positivity : x.val + 2 ≠ 0)).mp he
  have hi : Irrational (Real.sqrt 5) := by
    simpa using (show Nat.Prime 5 by decide).irrational_sqrt
  apply hi
  refine ⟨2 * x.val + 1, ?_⟩
  have hh : ((2 * x.val + 1 : ℚ) : ℝ) ^ 2 = 5 := by exact_mod_cast (by nlinarith :
    (2 * x.val + 1) ^ 2 = 5)
  rw [← hh, Real.sqrt_sq (by positivity)]

/-- A monotone rational fractional transformation with an irrational fixed point. -/
theorem closedRational : ¬FixedPointProperty (WithUpperSet (Icc (0 : ℚ) 1)) := by
  intro h
  let f (x : WithUpperSet Q) := WithUpperSet.toUpperSet (step (WithUpperSet.ofUpperSet x))
  have hm : Monotone step := by
    intro x y hxy
    have hx := x.property.1
    have hy := y.property.1
    change x.val ≤ y.val at hxy
    change (x.val + 1) / (x.val + 2) ≤ (y.val + 1) / (y.val + 2)
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  obtain ⟨x, hx⟩ := h.out f (IsUpperSet.monotone_iff_continuous.mp fun _ _ h ↦ hm h)
  exact step_free _ (congrArg WithUpperSet.ofUpperSet hx)

/-- Strict superlevel sets of the transformation are open rays, empty or full. -/
theorem rightRational : ¬FixedPointProperty (WithUpper (Icc (0 : ℚ) 1)) := by
  intro h
  let f (x : WithUpper Q) := toUpper (step (ofUpper x))
  have hc : Continuous f := by
    apply upper_cont
    intro a
    let t := (ofUpper a).val
    by_cases h1 : t < 1
    · let b := (2 * t - 1) / (1 - t)
      have he (x : WithUpper Q) : x ∈ f ⁻¹' Ioi a ↔ b < (ofUpper x).val := by
        have hx := (ofUpper x).property.1
        change t < ((ofUpper x).val + 1) / ((ofUpper x).val + 2) ↔
          (2 * t - 1) / (1 - t) < (ofUpper x).val
        rw [lt_div_iff₀ (by positivity), div_lt_iff₀ (by linarith)]
        constructor <;> intro h <;> nlinarith
      rcases lt_trichotomy b 0 with hn | hn | hn
      · rw [show f ⁻¹' Ioi a = univ from eq_univ_of_forall fun x ↦
          (he x).mpr (hn.trans_le (ofUpper x).property.1)]
        exact isOpen_univ
      · convert isOpen_Ioi (a := toUpper (⟨0, by norm_num⟩ : Q)) using 1
        exact Set.ext fun x ↦ by rw [he, hn]; rfl
      by_cases h2 : b ≤ 1
      · exact (Set.ext (fun x ↦ he x) :
          f ⁻¹' Ioi a = Ioi (toUpper (⟨b, hn.le, h2⟩ : Q))) ▸ isOpen_Ioi
      rw [show f ⁻¹' Ioi a = ∅ from eq_empty_iff_forall_notMem.mpr fun x hx ↦
        h2 (((he x).mp hx).le.trans (ofUpper x).property.2)]
      exact isOpen_empty
    rw [show f ⁻¹' Ioi a = ∅ from eq_empty_iff_forall_notMem.mpr fun x hx ↦
      h1 ((show t < (ofUpper (f x)).val from hx).trans_le (ofUpper (f x)).property.2)]
    exact isOpen_empty
  obtain ⟨x, hx⟩ := h.out f hc
  exact step_free _ (congrArg ofUpper hx)

end FixedOrders

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.LongLineMultiplication
section _Consolidated_002

/-!
# The long line has no H-space multiplication

Homotopies of the identity preserve unboundedness on every final segment.
Taking the two arguments of a hypothetical multiplication to opposite
ends forces a failure of continuity already on a convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample
namespace LongLineMultiplication

variable {A : Type*} [ConditionallyCompleteLinearOrder A] [TopologicalSpace A]
    [OrderTopology A] [NoMaxOrder A]

/-- On an ordered space where countable sets are bounded above, a self-map
homotopic to the identity is unbounded on every final segment. -/
theorem unbounded (hb : ∀ S : Set A, S.Countable → BddAbove S)
    {f : C(A, A)} (hf : f.Homotopic (ContinuousMap.id A)) (a b : A) :
    ∃ x ≥ a, b ≤ f x := by
  by_contra! h
  obtain ⟨F⟩ := hf.symm
  obtain ⟨D, hd, ht⟩ := exists_countable_dense I
  let L (t : I) (b : A) := {x : A | F (t,x) ≤ b}
  have hc (t b) : IsClosed (L t b) :=
    isClosed_le (F.continuous.comp (continuous_const.prodMk continuous_id)) continuous_const
  let T := {t ∈ D | ∃ b, ¬ BddAbove (L t b)}
  have : Countable T := (hd.mono (show T ⊆ D from fun _ h ↦ h.1)).to_subtype
  choose u hu using fun t : T ↦ t.property.2
  obtain ⟨c, hc'⟩ := hb _ ((countable_range u).insert (max a b))
  obtain ⟨d, hcd⟩ := exists_gt c
  obtain ⟨e, hde⟩ := exists_gt d
  have : Countable (D \ T : Set I) := (hd.mono sdiff_subset).to_subtype
  have hu' (t : (D \ T : Set I)) : BddAbove (L t e) := by
    by_contra h
    exact t.property.2 ⟨t.property.1, e, h⟩
  choose r hr using hu'
  obtain ⟨m, hm⟩ := hb _ ((countable_range r).insert e)
  obtain ⟨n, hmn⟩ := exists_gt m
  obtain ⟨x, hx, he⟩ := HomotopyMore.meet hb (fun t : T ↦ L t (u t)) (fun _ ↦ hc _ _) hu n
  have hmx := hmn.trans_le hx
  have hdx := hde.le.trans ((hm (.inl rfl)).trans hmx.le)
  have hab : max a b ≤ c := hc' (.inl rfl)
  have hf' : Continuous fun t ↦ F (t,x) :=
    F.continuous.comp (continuous_id.prodMk continuous_const)
  have hs : D ⊆ (fun t ↦ F (t,x)) ⁻¹' (Ioo c e)ᶜ := by
    intro t ht ht'
    change F (t,x) ∈ Ioo c e at ht'
    by_cases hk : t ∈ T
    · exact ht'.1.not_ge (le_trans (he ⟨t, hk⟩) (hc' (.inr (mem_range_self _))))
    exact hmx.not_ge (le_trans (hr ⟨t, ht, hk⟩ ht'.2.le) (hm (.inr (mem_range_self _))))
  have hw : d ∈ Icc (F (1,x)) (F (0,x)) := by
    rw [show F (1,x) = f x from F.map_one_left x, show F (0,x) = x from F.map_zero_left x]
    have hd := hab.trans hcd.le
    exact ⟨(h x ((le_max_left _ _).trans (hd.trans hdx))).le.trans
      ((le_max_right _ _).trans hd), hdx⟩
  obtain ⟨t, rt⟩ := intermediate_value_univ 1 0 hf' hw
  exact closure_minimal hs (isOpen_Ioo.isClosed_compl.preimage hf') (ht t)
    (show F (t,x) ∈ Ioo c e by rw [show F (t,x) = d from rt]; exact ⟨hcd, hde⟩)

/-- No path connected, conditionally complete line without endpoints
in which every countable set is bounded admits an H-space structure. -/
theorem obstruction [NoMinOrder A] [h : PathPreconnectedSpace A]
    (hb : ∀ S : Set A, S.Countable → BddAbove S ∧ BddBelow S) :
    ¬AdmitsHSpaceStructure A := by
  rintro ⟨⟨H⟩⟩
  let m := H.hmul
  let r (y : A) := m.comp ((ContinuousMap.id A).prodMk (ContinuousMap.const A y))
  let l (x : A) := m.comp ((ContinuousMap.const A x).prodMk (ContinuousMap.id A))
  have hr (y : A) : (r y).Homotopic (ContinuousMap.id A) := by
    obtain ⟨p⟩ := h.joined y H.e
    have hp : (r y).Homotopic (r H.e) := ⟨{
      toFun z := m (z.2, p z.1)
      continuous_toFun := by fun_prop
      map_zero_left := fun a ↦ by rw [p.source]; rfl
      map_one_left := fun a ↦ by rw [p.target]; rfl }⟩
    exact hp.trans ⟨H.hmulE.toHomotopy⟩
  have hl (x : A) : (l x).Homotopic (ContinuousMap.id A) := by
    obtain ⟨p⟩ := h.joined x H.e
    have hp : (l x).Homotopic (l H.e) := ⟨{
      toFun z := m (p z.1, z.2)
      continuous_toFun := by fun_prop
      map_zero_left := fun a ↦ by rw [p.source]; rfl
      map_one_left := fun a ↦ by rw [p.target]; rfl }⟩
    exact hp.trans ⟨H.eHmul.toHomotopy⟩
  let a := H.e
  obtain ⟨b, hab⟩ := exists_gt a
  have step (z : A × A) : ∃ w : A × A,
      z.1 ≤ w.1 ∧ w.2 ≤ z.2 ∧ b ≤ m (w.1, z.2) ∧ m w ≤ a := by
    obtain ⟨x, hx, hbx⟩ := unbounded (fun S hs ↦ (hb S hs).1) (hr z.2) z.1 b
    obtain ⟨y, hy, hay⟩ := unbounded (A := Aᵒᵈ) (fun S hs ↦ (hb S hs).2)
      (f := l x) (hl x) z.2 a
    exact ⟨(x,y), hx, hy, hbx, hay⟩
  choose next hn using step
  let z : ℕ → A × A := Nat.rec (a,a) (fun _ w ↦ next w)
  let x := fun n ↦ (z n).1
  let y := fun n ↦ (z n).2
  have hx : Monotone x := monotone_nat_of_le_succ fun n ↦ (hn (z n)).1
  have hy : Antitone y := antitone_nat_of_succ_le fun n ↦ (hn (z n)).2.1
  have tx := tendsto_atTop_ciSup hx (hb _ (countable_range x)).1
  have ty := tendsto_atTop_ciInf hy (hb _ (countable_range y)).2
  have tx' := tx.comp (tendsto_add_atTop_nat 1)
  have ty' := ty.comp (tendsto_add_atTop_nat 1)
  have hu := (m.continuous.tendsto _).comp (tx'.prodMk_nhds ty)
  have hv := (m.continuous.tendsto _).comp (tx'.prodMk_nhds ty')
  exact hab.not_ge ((ge_of_tendsto hu (Eventually.of_forall fun n ↦ (hn (z n)).2.2.1)).trans
    (le_of_tendsto hv (Eventually.of_forall fun n ↦ (hn (z n)).2.2.2)))

/-- The two-sided long line does not admit an H-space structure. -/
theorem not_hspace : ¬AdmitsHSpaceStructure LongLine :=
  obstruction (fun _ ↦ LongLine.bddAbove_bddBelow_of_countable)

/-- The long line is weakly contractible since each compact set lies in an arc. -/
theorem weak : LocalHomotopy.WeakContractible LongLine := by
  apply LocalHomotopy.weakContractible_of_compact_subsets
  intro K hk
  obtain ⟨a, ha⟩ := hk.bddBelow
  obtain ⟨b, hb⟩ := hk.bddAbove
  obtain ⟨u, hu, hv⟩ := exists_ge_ge a b
  obtain ⟨c, hc⟩ := exists_gt u
  obtain ⟨e⟩ := LongLine.nonempty_homeomorph_Icc (hu.trans_lt hc)
  exact ⟨Icc a c, fun _ hz ↦ ⟨ha hz, (hb hz).trans (hv.trans hc.le)⟩,
    e.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩)⟩

end LongLineMultiplication

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.MiscMoreOrder
section _Consolidated_003

/-!
# Orderings by blocks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open Cardinal
namespace BlockOrders

/-- Place each rational copy in its own convex block. -/
theorem rationalSum : ∃ o : LinearOrder (ℚ × WithDiscreteTopology ℝ),
    @OrderTopology _ _ o.toPreorder := by
  let Y := ℝ ×ₗ ℚ
  let _ : TopologicalSpace Y := Preorder.topology Y
  have : OrderTopology Y := ⟨rfl⟩
  let f : (ℚ × WithDiscreteTopology ℝ) ≃ Y :=
    (Equiv.prodComm ..).trans (((WithTopology.equiv ℝ ⊥).prodCongr (Equiv.refl ℚ)).trans toLex)
  have hc : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun ⟨q, r⟩ ↦ tendsto_order.mpr ⟨?_, ?_⟩
    · intro a ha
      have hr := (isOpen_discrete ({r} : Set (WithDiscreteTopology ℝ))).mem_nhds
        (mem_singleton r)
      rcases Prod.Lex.lt_iff.mp ha with h | ⟨h, hq⟩
      · filter_upwards [mem_map.mp (continuous_snd.continuousAt hr)] with x hx
        apply Prod.Lex.lt_iff.mpr
        exact Or.inl (show (ofLex a).1 < WithTopology.ofTopology x.2 by
          rw [show x.2 = r from hx]; exact h)
      · filter_upwards [mem_map.mp (continuous_snd.continuousAt hr),
          mem_map.mp (continuous_fst.continuousAt (lt_mem_nhds
            (show (ofLex a).2 < q from hq)))] with x hx hxq
        exact Prod.Lex.lt_iff.mpr (Or.inr ⟨h.trans
          (congrArg WithTopology.ofTopology (show x.2 = r from hx).symm), hxq⟩)
    · intro a ha
      have hr := (isOpen_discrete ({r} : Set (WithDiscreteTopology ℝ))).mem_nhds
        (mem_singleton r)
      rcases Prod.Lex.lt_iff.mp ha with h | ⟨h, hq⟩
      · filter_upwards [mem_map.mp (continuous_snd.continuousAt hr)] with x hx
        apply Prod.Lex.lt_iff.mpr
        exact Or.inl (show WithTopology.ofTopology x.2 < (ofLex a).1 by
          rw [show x.2 = r from hx]; exact h)
      · filter_upwards [mem_map.mp (continuous_snd.continuousAt hr),
          mem_map.mp (continuous_fst.continuousAt (gt_mem_nhds
            (show q < (ofLex a).2 from hq)))] with x hx hxq
        exact Prod.Lex.lt_iff.mpr (Or.inr ⟨(congrArg WithTopology.ofTopology
          (show x.2 = r from hx)).trans h, hxq⟩)
  have hi : Continuous f.symm := by
    refine continuous_iff_continuousAt.mpr fun x s hs ↦ ?_
    rw [nhds_prod_eq] at hs
    obtain ⟨u, hu, v, hv, huv⟩ := mem_prod_iff.mp hs
    obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hab⟩ := (nhds_basis_Ioo _).mem_iff.mp hu
    let l : Y := toLex ((ofLex x).1, a)
    let r : Y := toLex ((ofLex x).1, b)
    have hl : l < x := Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, ha⟩)
    have hr : x < r := Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, hb⟩)
    change f.symm ⁻¹' s ∈ 𝓝 x
    filter_upwards [Ioo_mem_nhds hl hr] with y hy
    have h₁ := Prod.Lex.lt_iff'.mp hy.1
    have h₂ := Prod.Lex.lt_iff'.mp hy.2
    have eq : (ofLex x).1 = (ofLex y).1 := le_antisymm h₁.1 h₂.1
    refine huv ⟨hab ⟨h₁.2 eq, h₂.2 eq.symm⟩, ?_⟩
    change WithTopology.toTopology ⊥ (ofLex y).1 ∈ v
    rw [← eq]
    exact mem_of_mem_nhds hv
  exact (Homeomorph.linearlyOrderable_iff (⟨f, hc, hi⟩ : _ ≃ₜ Y)).mpr
    ⟨inferInstance, inferInstance⟩

private abbrev Blocks := OmegaOne ×ₗ ℤ

private theorem countable_below (b : Blocks) : (Iic b).Countable := by
  have hc := (OmegaOne.countable_Iic (ofLex b).1).prod (countable_univ (α := ℤ))
  apply (hc.image toLex).mono
  intro c h
  exact ⟨ofLex c, ⟨(show c ≤ b from h).eq_or_lt.elim
    (fun e ↦ by rw [e]; exact self_mem_Iic) (fun h ↦ (Prod.Lex.lt_iff'.mp h).1),
    mem_univ _⟩, rfl⟩

/-- A final endpoint above countably infinite blocks has cocountable neighbourhoods. -/
theorem fortissimo : ∃ o : LinearOrder (Fortissimo OmegaOne),
    @OrderTopology _ _ o.toPreorder := by
  let Y := WithTop Blocks
  let _ : TopologicalSpace Y := Preorder.topology Y
  have : OrderTopology Y := ⟨rfl⟩
  have he : #(OmegaOne × ℤ) = #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, mk_int]
    exact mul_eq_left (aleph0_le_mk _) (aleph0_le_mk _) aleph0_ne_zero
  let e : OmegaOne ≃ Blocks := (Classical.choice (Cardinal.eq.mp he)).symm.trans toLex
  let f : Fortissimo OmegaOne ≃ Y := e.optionCongr
  have hc : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    cases x with
    | coe a =>
      rw [ContinuousAt, Fortissimo.nhds_some]
      exact tendsto_pure_nhds _ _
    | point =>
      change Tendsto f (𝓝 Fortissimo.point) (𝓝 (⊤ : Y))
      refine nhds_top_basis.tendsto_right_iff.mpr fun b hb ↦ ?_
      obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
      apply Fortissimo.mem_nhds_point_iff.mpr
      exact ⟨WithTop.coe_lt_top b, ((countable_below b).preimage e.injective).mono
        fun a h ↦ le_of_not_gt (fun hl ↦ h (WithTop.coe_lt_coe.mpr hl))⟩
  have hi : Continuous f.symm := by
    refine continuous_iff_continuousAt.mpr fun y ↦ ?_
    induction y using WithTop.recTopCoe with
    | top =>
      intro s hs
      obtain ⟨hp, hsc⟩ := Fortissimo.mem_nhds_point_iff.mp hs
      obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
        (hsc.image fun a ↦ (ofLex (e a)).1)
      obtain ⟨c, hbc⟩ := exists_gt b
      let d : Blocks := toLex (c, 0)
      change f.symm ⁻¹' s ∈ 𝓝 (⊤ : Y)
      filter_upwards [lt_mem_nhds (WithTop.coe_lt_top d)] with z hz
      induction z using WithTop.recTopCoe with
      | top => exact hp
      | coe a =>
        change Fortissimo.some (e.symm a) ∈ s
        by_contra hn
        have hle : (ofLex (e (e.symm a))).1 ≤ b := hb (mem_image_of_mem _ hn)
        rw [e.apply_symm_apply] at hle
        exact (hle.trans_lt hbc).not_ge (Prod.Lex.lt_iff'.mp (WithTop.coe_lt_coe.mp hz)).1
    | coe a =>
      let l : Blocks := toLex ((ofLex a).1, (ofLex a).2 - 1)
      let r : Blocks := toLex ((ofLex a).1, (ofLex a).2 + 1)
      have hl : (l : Y) < a := WithTop.coe_lt_coe.mpr
        (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, sub_lt_self _ one_pos⟩))
      have hr : (a : Y) < r := WithTop.coe_lt_coe.mpr
        (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, lt_add_one _⟩))
      intro s hs
      change f.symm ⁻¹' s ∈ 𝓝 (a : Y)
      filter_upwards [Ioo_mem_nhds hl hr] with z hz
      obtain ⟨z, rfl⟩ := WithTop.ne_top_iff_exists.mp (hz.2.trans (WithTop.coe_lt_top r)).ne
      have h₁ := Prod.Lex.lt_iff'.mp (WithTop.coe_lt_coe.mp hz.1)
      have h₂ := Prod.Lex.lt_iff'.mp (WithTop.coe_lt_coe.mp hz.2)
      have eq : (ofLex a).1 = (ofLex z).1 := le_antisymm h₁.1 h₂.1
      have e₁ : (ofLex a).2 - 1 < (ofLex z).2 := h₁.2 eq
      have e₂ : (ofLex z).2 < (ofLex a).2 + 1 := h₂.2 eq.symm
      have ez : a = z := ofLex.injective (Prod.ext eq (by omega))
      subst z
      exact (show f.symm a ∈ s from mem_of_mem_nhds hs)
  exact (Homeomorph.linearlyOrderable_iff (⟨f, hc, hi⟩ : _ ≃ₜ Y)).mpr
    ⟨inferInstance, inferInstance⟩

end BlockOrders

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.OmegaOneFiniteAvoidance
section _Consolidated_004

/-!
# Avoiding finite sets along an unbounded subset of the countable ordinals

Given finite sets indexed by an unbounded set of countable ordinals, every finite
set sufficiently far out is disjoint from unboundedly many of them. The cutoff
can be chosen uniformly for countably many assignments. Applied to finite sublevel
sets of finite-to-one maps, this gives the marked-row argument for Dowker traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.OmegaOne

/-- A finite set meeting every sufficiently late value of a finite-set assignment
on an unbounded set must contain a coordinate below a fixed bound. -/
theorem finite_avoidance {U : Set OmegaOne} (hu : ¬ BddAbove U)
    (L : OmegaOne → Set OmegaOne) (hl : ∀ a ∈ U, (L a).Finite) :
    ∃ b : OmegaOne, ∀ F : Set OmegaOne, F.Finite → F ⊆ Ioi b →
      ¬ BddAbove {a ∈ U | Disjoint F (L a)} := by
  classical
  by_contra! hn
  choose F hf hs hb using hn
  choose q hq using hb
  choose d hd using fun b ↦ ((hf b).insert b).bddAbove
  let r : ℕ → OmegaOne := Nat.rec ⊥ fun _ b ↦ d b
  obtain ⟨c, hc⟩ := bddAbove_of_countable (countable_range fun n ↦ q (r n))
  obtain ⟨a, ha, hca⟩ := not_bddAbove_iff.mp hu c
  have hit (n : ℕ) : ¬ Disjoint (F (r n)) (L a) := by
    intro he
    exact hca.not_ge ((hq (r n) ⟨ha, he⟩).trans (hc (mem_range_self n)))
  choose y hy hy' using fun n ↦ not_disjoint_iff.mp (hit n)
  have mono : StrictMono y := strictMono_nat_of_lt_succ fun n ↦
    lt_of_le_of_lt (hd (r n) (mem_insert_of_mem _ (hy n))) (hs _ (hy (n + 1)))
  exact (infinite_range_of_injective mono.injective)
    ((hl a ha).subset (range_subset_iff.mpr hy'))

/-- For finite-to-one rows, beyond one cutoff every finite family of coordinates
simultaneously avoids any bounded set of values on unboundedly many marked rows.
At each ordinal in the unbounded set only finitely many marks may be missing. -/
theorem eventually_avoids_finite_coordinates {U : Set OmegaOne} (hu : ¬ BddAbove U)
    {e : OmegaOne → OmegaOne → ℕ} (he : ∀ a n, {y | y < a ∧ e a y ≤ n}.Finite)
    (marked : OmegaOne → OmegaOne → Prop)
    (hm : ∀ a ∈ U, {r | r < a ∧ ¬ marked a r}.Finite) :
    ∃ b : OmegaOne, ∀ r > b, ∀ m : ℕ, ∀ F : Set OmegaOne, F.Finite → F ⊆ Ici r →
      ¬ BddAbove {a ∈ U | r < a ∧ marked a r ∧ ∀ y ∈ F, y < a → m < e a y} := by
  classical
  choose d hd using fun m : ℕ ↦ finite_avoidance hu
    (fun a ↦ {r | r < a ∧ ¬ marked a r} ∪ {y | y < a ∧ e a y ≤ m})
    (fun a ha ↦ (hm a ha).union (he a m))
  obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range d)
  refine ⟨b, fun r hr m F hf hs ↦ ?_⟩
  have hmr := (hb (mem_range_self m)).trans_lt hr
  have sub : insert r F ⊆ Ioi (d m) :=
    insert_subset hmr fun _ hy ↦ hmr.trans_le (hs hy)
  intro h
  obtain ⟨q, hq⟩ := h
  obtain ⟨a, ⟨ha, hdis⟩, hqa⟩ := not_bddAbove_iff.mp (hd m _ (hf.insert r) sub) (max q r)
  have hra := (le_max_right q r).trans_lt hqa
  have mark : marked a r := by
    by_contra hn
    exact disjoint_left.mp hdis (mem_insert _ _) (Or.inl ⟨hra, hn⟩)
  apply hqa.not_ge
  apply le_trans _ (le_max_left q r)
  exact hq ⟨ha, hra, mark, fun y hy hya ↦ lt_of_not_ge fun he' ↦
    disjoint_left.mp hdis (mem_insert_of_mem _ hy) (Or.inr ⟨hya, he'⟩)⟩

end TopologyByExample.OmegaOne

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.OrderHSpace
section _Consolidated_005

/-!
# H-space structures from linear orders

Maximum gives a continuous multiplication with the least element as its unit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Maximum is a continuous multiplication with strict unit in a linear order with bottom. -/
theorem admitsHSpace_of_orderBot [LinearOrder X] [OrderBot X] [OrderTopology X] :
    AdmitsHSpaceStructure X := by
  let : MulOneClass X :=
    { mul := max
      one := ⊥
      one_mul := fun _ ↦ max_eq_right bot_le
      mul_one := fun _ ↦ max_eq_left bot_le }
  let : ContinuousMul X := ⟨continuous_fst.max continuous_snd⟩
  exact ⟨⟨IsTopologicalGroup.toHSpace X⟩⟩

/-- Completely linearly orderable spaces admit H-space structures. -/
theorem completeLinearlyOrderable_admitsHSpace
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    AdmitsHSpaceStructure X := by
  obtain ⟨o, ho⟩ := h
  exact admitsHSpace_of_orderBot

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.OrderMoreCozero
section _Consolidated_006

/-!
# Obstructions to basic disconnectedness from isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open _root_.OnePoint

/-- A convergent sequence of distinct isolated points in a T₁ space
prevents basic disconnectedness. -/
theorem not_basic_of_isolated {X : Type*} [TopologicalSpace X] [T1Space X]
    {f : ℕ → X} {x : X} (hf : Function.Injective f) (ho : ∀ n, IsOpen {f n})
    (ht : Tendsto f atTop (𝓝 x)) : ¬ BasicallyDisconnectedSpace X := by
  classical
  intro h
  let A := range (fun n ↦ f (2*n))
  have ha : IsCozero A := by
    have hh (n) : IsCozero {f n} := by
      have hc : IsClopen {f n} := ⟨isClosed_singleton,ho n⟩
      refine ⟨({f n} : Set X).indicator (fun _ ↦ 1), hc.continuous_indicator continuous_const, ?_⟩
      ext y
      by_cases hy : y = f n <;> simp [hy]
    have he : A = ⋃₀ range (fun n ↦ ({f (2*n)} : Set X)) := by ext; simp [A]
    rw [he]
    exact isCozero_sUnion (countable_range _) (by rintro _ ⟨n,rfl⟩; exact hh _)
  have ht' : Tendsto (fun n : ℕ ↦ 2*n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
  have hx : x ∈ closure A := isClosed_closure.mem_of_tendsto (ht.comp ht')
    (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n))
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ht.eventually ((h.out A ha).mem_nhds hx))
  obtain ⟨z,he,m,hm⟩ := mem_closure_iff.mp (hn (2*n+1) (by omega)) _ (ho (2*n+1)) rfl
  have heq : 2*m = 2*n+1 := hf (hm.trans he)
  omega

private theorem not_basic_of_omega {X : Type*} [TopologicalSpace X] [T1Space X]
    {e : OmegaOne → X} (he : IsOpenEmbedding e) : ¬ BasicallyDisconnectedSpace X := by
  let g := Infinite.natEmbedding OmegaOne
  let f := Order.succ ∘ g
  obtain ⟨a,φ,hφ,ht⟩ := SeqCompactSpace.tendsto_subseq f
  have hi : Function.Injective f := Order.succ_strictMono.injective.comp g.injective
  refine not_basic_of_isolated (he.injective.comp (hi.comp hφ.injective)) ?_
    ((he.continuous.tendsto a).comp ht)
  intro n
  simpa only [image_singleton,Function.comp_apply,f] using he.isOpenMap _
    (OmegaOnePlusOneDoubledEndpoint.isOpen_singleton_succ (g (φ n)))

/-- A countable convergent sequence of isolated successor ordinals survives
the doubling of the endpoint. -/
theorem OmegaOnePlusOneDoubledEndpoint.not_basic :
    ¬ BasicallyDisconnectedSpace OmegaOnePlusOneDoubledEndpoint := by
  have := t1Space
  exact not_basic_of_omega isOpenEmbedding_embed

/-- A copy of the ordinal space is open in a plank of the corkscrew. -/
theorem TychonoffCorkscrew.not_basic : ¬ BasicallyDisconnectedSpace Space :=
  not_basic_of_omega openEmbedding_ordinals

/-- The finite ordinals converge to any point above all of them. -/
theorem CofiniteLeftRayOmegaOne.not_basic :
    ¬ BasicallyDisconnectedSpace CofiniteLeftRayOmegaOne := by
  obtain ⟨b,hb⟩ := exists_forall_nat_lt
  refine not_basic_of_isolated (x := b) nat_strictMono.injective isOpen_singleton_nat ?_
  intro U hu
  obtain ⟨F,hF,-,h⟩ := mem_nhds_iff.mp hu
  obtain ⟨n,hn⟩ := (hF.preimage nat_strictMono.injective.injOn).bddAbove
  change ∀ᶠ i in atTop, nat i ∈ U
  filter_upwards [eventually_gt_atTop n] with i hi
  exact h ⟨(hb i).le,fun h' ↦ hi.not_ge (hn h')⟩

/-- At infinity every sequence of distinct isolated points converges. -/
theorem OpcArensFort.not_basic : ¬ BasicallyDisconnectedSpace (OnePoint ArensFort) := by
  let f (n : ℕ) := ArensFort.equivProd.symm (1,n)
  have hi : Function.Injective f := fun _ _ he ↦
    congrArg Prod.snd (ArensFort.equivProd.symm.injective he)
  refine not_basic_of_isolated (x := ∞) (OnePoint.coe_injective.comp hi) ?_ ?_
  · intro n
    have hn : f n ≠ ArensFort.basePoint := fun he ↦ one_ne_zero
      (congrArg Prod.fst (ArensFort.equivProd.symm.injective he))
    simpa only [image_singleton,Function.comp_apply] using isOpenEmbedding_coe.isOpenMap _
      (ArensFort.isOpen_singleton_of_ne hn)
  · refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    have hf := ArensFort.finite_of_isCompact ((isOpen_iff_of_mem hu).mp ho).2
    obtain ⟨n,hn⟩ := (hf.preimage hi.injOn).bddAbove
    filter_upwards [eventually_gt_atTop n] with i hi'
    exact not_not.mp fun h ↦ hi'.not_ge (hn h)

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.OrderedContraction
section _Consolidated_007

/-!
# Asphericity of locally orderable spaces

With vanishing first homology, a path connected subset meets each ordered chart
in a convex set by the degree-zero Mayer–Vietoris sequence. Clamping compact
sets in one chart at a time then contracts maps of compact Hausdorff spaces.
Apply this to the universal covers of refined path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function CategoryTheory
open scoped unitInterval

namespace TopologyByExample
namespace OrderedContraction

universe u v

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private def point (x : X) : SingularHomology ℤ X 0 :=
  singularHomologyMap ℤ (ContinuousMap.const (ULift.{u} Unit) x) 0
    ((pathConnectedSingularHomologyZeroEquiv ℤ).symm 1)

private theorem point_nonzero (x : X) : point x ≠ 0 := by
  intro h
  have he := congrArg (singularHomologyZeroAug ℤ X) h
  rw [point, singularHomologyZeroAug_naturality, ← pathConnectedSingularHomologyZeroEquiv_apply,
    LinearEquiv.apply_symm_apply, map_zero] at he
  exact one_ne_zero he

private theorem point_map (f : C(X, Y)) (x : X) :
    singularHomologyMap ℤ f 0 (point x) = point (f x) := by
  unfold point
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp]
  rfl

private theorem point_joined {x y : X} (h : Joined x y) : point x = point y := by
  obtain ⟨p⟩ := h
  have he : (ContinuousMap.const (ULift.{u} Unit) x).Homotopic (ContinuousMap.const _ y) :=
    ⟨{ toFun := fun z ↦ p z.1
       continuous_toFun := p.continuous.comp continuous_fst
       map_zero_left := fun _ ↦ p.source
       map_one_left := fun _ ↦ p.target }⟩
  unfold point
  rw [singularHomologyMap_congr_homotopic ℤ he]

private theorem point_separated {A B : Set X} (ha : IsOpen A) (hb : IsOpen B)
    (hc : A ∪ B = univ) (hd : Disjoint A B) {a b : X} (h1 : a ∈ A) (h2 : b ∈ B) :
    point a ≠ point b := by
  intro e
  let x := (⟨a, h1⟩ : A)
  let y := (⟨b, h2⟩ : B)
  have hz : mayerVietorisOut ℤ A B 0 (point x, -point y) = 0 := by
    rw [mayerVietorisOut_apply, map_neg, point_map, point_map, ← sub_eq_add_neg, sub_eq_zero]
    exact e
  obtain ⟨z, hz'⟩ := (mayerVietoris_exact_mid ℤ ha hb hc 0 _).mp hz
  have : IsEmpty (A ∩ B : Set X) := ⟨fun t ↦ disjoint_left.mp hd t.property.1 t.property.2⟩
  rw [(isEmpty_singularHomology_subsingleton ℤ 0).elim z 0, map_zero] at hz'
  exact point_nonzero x (congrArg Prod.fst hz'.symm)

private theorem compare [ht : TrivialFirstHomologySpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (h : U ∪ V = univ) (a b : ↥(U ∩ V))
    (hp : Joined (mvInclUVToU U V a) (mvInclUVToU U V b))
    (hq : Joined (mvInclUVToV U V a) (mvInclUVToV U V b)) :
    point a = point b := by
  have hz : mayerVietorisIn ℤ U V 0 (point a - point b) = 0 := by
    rw [map_sub, sub_eq_zero, mayerVietorisIn_apply, mayerVietorisIn_apply,
      point_map, point_map, point_map, point_map, point_joined hp, point_joined hq]
  obtain ⟨z, hz'⟩ := (mayerVietoris_exact_left ℤ hu hv h 0 _).mp hz
  rw [ht.out.elim z 0, map_zero] at hz'
  exact sub_eq_zero.mp hz'.symm

/-- Vanishing first homology forces path connected sets to meet every open path
connected ordered chart in an order-convex set. -/
theorem chart_convex [T1Space X] [TrivialFirstHomologySpace X] {U V : Set X}
    (hu : IsPathConnected U) (hv : IsOpen V) [PathConnectedSpace V]
    [LinearOrder V] [OrderTopology V] : OrdConnected ((Subtype.val : V → X) ⁻¹' U) := by
  constructor
  intro a ha b hb p hp
  by_contra h
  have hap : a < p := lt_of_le_of_ne hp.1 fun he ↦ h (he ▸ ha)
  have hpb : p < b := lt_of_le_of_ne hp.2 fun he ↦ h (he.symm ▸ hb)
  let W := ({p.val} : Set X)ᶜ
  have hw : IsOpen W := isClosed_singleton.isOpen_compl
  have hc : W ∪ V = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x = p.val
    · exact Or.inr (hx ▸ p.property)
    exact Or.inl hx
  have hsub : U ⊆ W := fun _ h' e ↦ h (show p.val ∈ U from (show _ = p.val from e) ▸ h')
  let a' : ↥(W ∩ V) := ⟨a, hsub ha, a.property⟩
  let b' : ↥(W ∩ V) := ⟨b, hsub hb, b.property⟩
  let i := mvInclUVToV W V
  have he := compare hw hv hc a' b'
    (((hu.joinedIn _ ha _ hb).mono hsub).joined_subtype) (PathConnectedSpace.joined _ _)
  have hi : i ⁻¹' Iio p ∪ i ⁻¹' Ioi p = univ := by
    apply eq_univ_of_forall
    intro t
    exact lt_or_gt_of_ne (fun h ↦ t.property.1 (congrArg Subtype.val h))
  exact point_separated (isOpen_Iio.preimage i.continuous) (isOpen_Ioi.preimage i.continuous)
    hi (disjoint_left.mpr fun _ hl hr ↦ (not_lt_of_ge (le_of_lt hl)) hr) hap hpb he

private theorem clamp [PathConnectedSpace X] [LinearOrder X] [OrderTopology X]
    {K : Set X} (hk : IsCompact K) (c : X) :
    ∃ H : C(I × X, X), (∀ x ∈ K, H (0, x) = x) ∧ (∀ x, H (1, x) = c) ∧
      ∀ (A : Set X), OrdConnected A → c ∈ A → ∀ t x, x ∈ A → H (t, x) ∈ A := by
  obtain ⟨m, _, hm⟩ := (hk.insert c).exists_isMinOn (insert_nonempty _ _) continuousOn_id
  obtain ⟨M, _, hM⟩ := (hk.insert c).exists_isMaxOn (insert_nonempty _ _) continuousOn_id
  obtain ⟨p⟩ := PathConnectedSpace.joined m c
  obtain ⟨q⟩ := PathConnectedSpace.joined M c
  refine ⟨⟨fun z ↦ max (min (p z.1) c) (min z.2 (max (q z.1) c)), ?_⟩, ?_, ?_, ?_⟩
  · fun_prop
  · intro x hx
    have hlo : m ≤ x := hm (mem_insert_of_mem _ hx)
    have hhi : x ≤ M := hM (mem_insert_of_mem _ hx)
    dsimp
    rw [p.source, q.source, min_eq_left (hhi.trans (le_max_left _ _)),
      max_eq_right ((min_le_left _ _).trans hlo)]
  · intro x
    dsimp
    rw [p.target, q.target, max_self, min_self, max_eq_left (min_le_right _ _)]
  intro A ho hc t x hx
  dsimp
  rcases le_total x c with h | h
  · rw [min_eq_left (h.trans (le_max_right _ _))]
    exact ho.out hx hc ⟨le_max_right _ _, max_le (min_le_right _ _) h⟩
  exact ho.out hc hx ⟨le_max_of_le_right (le_min h (le_max_right _ _)),
    max_le ((min_le_right _ _).trans h) (min_le_left _ _)⟩

variable {Z : Type v} [TopologicalSpace Z]

private theorem push [CompactSpace Z] [T2Space Z] [T1Space X] [TrivialFirstHomologySpace X]
    {U V : Set X} (hu : IsOpen U) (hu' : IsPathConnected U) (hv : IsOpen V)
    [PathConnectedSpace V] [LinearOrder V] [OrderTopology V] (hc : (U ∩ V).Nonempty)
    (f : C(Z, X)) (hf : ∀ z, f z ∈ U ∪ V) :
    ∃ g : C(Z, X), (∀ z, g z ∈ U) ∧ f.Homotopic g := by
  classical
  obtain ⟨c, hx, hy⟩ := hc
  let v : V := ⟨c, hy⟩
  let S := (f ⁻¹' U)ᶜ
  have hs : IsClosed S := (hu.preimage f.continuous).isClosed_compl
  have hsv : S ⊆ f ⁻¹' V := fun z hz ↦ (hf z).resolve_left hz
  obtain ⟨K, hk, hk', hk₀, hk₁⟩ :=
    exists_compact_closed_between hs.isCompact (hv.preimage f.continuous) hsv
  obtain ⟨r, hr, hr', hrI⟩ :=
    exists_continuous_zero_one_of_isClosed isOpen_interior.isClosed_compl hs
      (disjoint_left.mpr fun _ h h' ↦ h (hk₀ h'))
  let τ : C(Z, I) := ⟨fun z ↦ ⟨r z, hrI z⟩, r.continuous.subtype_mk _⟩
  have τ₀ {z} (h : z ∉ interior K) : τ z = 0 := Subtype.ext (hr h)
  have τ₁ {z} (h : z ∈ S) : τ z = 1 := Subtype.ext (hr' h)
  let q : Z → V := fun z ↦ if h : f z ∈ V then ⟨f z, h⟩ else v
  have hq {z} (h : z ∈ K) : (q z).val = f z := by simp [q, show f z ∈ V from hk₁ h]
  have hqc : ContinuousOn q K :=
    IsInducing.subtypeVal.continuousOn_iff.mpr (f.continuous.continuousOn.congr fun z hz ↦ hq hz)
  obtain ⟨H, h₀, h₁, hA⟩ := clamp (hk.image_of_continuousOn hqc) v
  let m : I × Z → X := fun w ↦ (H (w.1 * τ w.2, q w.2)).val
  have m₀ (t : I) (z : Z) (hz : z ∈ K) (ht : t * τ z = 0) : m (t, z) = f z := by
    dsimp [m]
    rw [ht, h₀ _ (mem_image_of_mem _ hz), hq hz]
  let k : I × Z → X := fun w ↦ if w.2 ∈ K then m w else f w.2
  have hkcont : Continuous k := by
    apply continuous_if
    · rintro ⟨t, z⟩ h
      have hm : z ∈ K :=
        (frontier_subset_iff_isClosed.mpr
          (show IsClosed {w : I × Z | w.2 ∈ K} from hk'.preimage continuous_snd)) h
      have hz : z ∉ interior K := fun hz ↦ h.2
        (interior_maximal (preimage_mono interior_subset) (isOpen_interior.preimage continuous_snd)
          (show (t, z) ∈ Prod.snd ⁻¹' interior K from hz))
      exact m₀ t z hm (by rw [τ₀ hz, mul_zero])
    · have hcl : closure {w : I × Z | w.2 ∈ K} = {w | w.2 ∈ K} :=
        (hk'.preimage continuous_snd).closure_eq
      rw [hcl]
      exact (continuous_subtypeVal.comp H.continuous).comp_continuousOn
        ((continuous_fst.mul (τ.continuous.comp continuous_snd)).continuousOn.prodMk
          (hqc.comp continuous_snd.continuousOn fun _ h ↦ h))
    exact (f.continuous.comp continuous_snd).continuousOn
  refine ⟨⟨fun z ↦ k (1, z), hkcont.comp (continuous_const.prodMk continuous_id)⟩,
    fun z ↦ ?_, ⟨{
      toFun := k
      continuous_toFun := hkcont
      map_zero_left := ?_
      map_one_left := fun _ ↦ rfl }⟩⟩
  · change k (1,z) ∈ U
    by_cases h : f z ∈ U
    · by_cases hz : z ∈ K
      · simp only [k, ite_eq_left hz, m]
        exact hA _ (chart_convex hu' hv) hx _ _ (show (q z).val ∈ U from (hq hz).symm ▸ h)
      simpa only [k, ite_eq_right hz] using h
    have hz : z ∈ S := h
    simp only [k, ite_eq_left (interior_subset (hk₀ hz)), m, τ₁ hz, one_mul, h₁]
    exact hx
  intro z
  dsimp [k]
  split
  · exact m₀ _ _ ‹_› (zero_mul _)
  rfl

/-- An open path connected region where all maps of a given source contract in the ambient
space. -/
private def Good (Z : Type v) [TopologicalSpace Z] (U : Set X) : Prop :=
  IsOpen U ∧ IsPathConnected U ∧ ∀ f : C(Z, X), (∀ z, f z ∈ U) → f.Nullhomotopic

private theorem chart [CompactSpace Z] {V : Set X} (hv : IsOpen V)
    [PathConnectedSpace V] (ho : ∃ o : LinearOrder V, @OrderTopology V _ o.toPreorder) :
    Good Z V := by
  obtain ⟨o, ht⟩ := ho
  refine ⟨hv, isPathConnected_iff_pathConnectedSpace.mpr inferInstance, ?_⟩
  intro f hf
  obtain ⟨c⟩ := (inferInstance : PathConnectedSpace V).nonempty
  let q : C(Z, V) := ⟨fun z ↦ ⟨f z, hf z⟩, f.continuous.subtype_mk _⟩
  obtain ⟨H, h₀, h₁, _⟩ := clamp (isCompact_range q.continuous) c
  exact ⟨c.val, ⟨{
    toFun := fun w ↦ (H (w.1, q w.2)).val
    continuous_toFun := continuous_subtypeVal.comp
      (H.continuous.comp (continuous_fst.prodMk (q.continuous.comp continuous_snd)))
    map_zero_left := fun z ↦ congrArg Subtype.val (h₀ _ (mem_range_self z))
    map_one_left := fun z ↦ congrArg Subtype.val (h₁ _) }⟩⟩

section

variable [CompactSpace Z] [T2Space Z] [T1Space X] [TrivialFirstHomologySpace X]

private theorem Good.enlarge {U V : Set X} (h : Good Z U) (hv : IsOpen V)
    [PathConnectedSpace V] (ho : ∃ o : LinearOrder V, @OrderTopology V _ o.toPreorder)
    (hc : (U ∩ V).Nonempty) : Good Z (U ∪ V) := by
  obtain ⟨o, ht⟩ := ho
  refine ⟨h.1.union hv, h.2.1.union (isPathConnected_iff_pathConnectedSpace.mpr inferInstance)
    hc, ?_⟩
  intro f hf
  obtain ⟨g, hg, he⟩ := push h.1 h.2.1 hv hc f hf
  obtain ⟨x, hx⟩ := h.2.2 g hg
  exact ⟨x, he.trans hx⟩

open LocalOrderCover

private theorem Good.extend [PreconnectedSpace X] (h : OrderedBasis X) {U : Set X}
    (hu : Good Z U) (x : X) : ∃ W : Set X, Good Z W ∧ U ⊆ W ∧ x ∈ W := by
  let A := {y : X | ∃ W : Set X, Good Z W ∧ U ⊆ W ∧ y ∈ W}
  have hA : A.Nonempty := by
    obtain ⟨a, ha⟩ := hu.2.1.nonempty
    exact ⟨a, U, hu, subset_rfl, ha⟩
  have hop : IsOpen A := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro y ⟨W, hw, he, hy⟩
    exact ⟨W, fun z hz ↦ ⟨W, hw, he, hz⟩, hw.1, hy⟩
  have hcl : IsClosed A := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    obtain ⟨V, hv, hyV, _, hp, ho⟩ := h y univ isOpen_univ trivial
    refine ⟨V, ?_, hv, hyV⟩
    rintro z hz ⟨W, hw, he, hz'⟩
    exact hy ⟨W ∪ V, hw.enlarge hv ho ⟨z, hz', hz⟩, he.trans subset_union_left, Or.inr hyV⟩
  exact (show x ∈ A from (show IsClopen A from ⟨hcl, hop⟩).eq_univ hA ▸ mem_univ x)

/-- In the presence of an ordered basis and vanishing first homology, all maps of compact
Hausdorff spaces into the connected ambient space contract. -/
theorem compact_null [ConnectedSpace X] (h : OrderedBasis X) (f : C(Z, X)) :
    f.Nullhomotopic := by
  classical
  choose V hv hm _ hp ho using fun x ↦ h x univ isOpen_univ trivial
  have hs (s : Finset X) : ∃ U : Set X, Good Z U ∧ ∀ i ∈ s, V i ⊆ U := by
    induction s using Finset.induction_on with
    | empty =>
      obtain ⟨a⟩ := (inferInstance : Nonempty X)
      exact ⟨V a, chart (hv a) (ho a), fun i hi ↦ (Finset.notMem_empty i hi).elim⟩
    | @insert a s _ ih =>
      obtain ⟨U, hu, hi⟩ := ih
      obtain ⟨W, hw, he, hm'⟩ := hu.extend h a
      refine ⟨W ∪ V a, hw.enlarge (hv a) (ho a) ⟨a, hm', hm a⟩, ?_⟩
      intro i h
      rcases Finset.mem_insert.mp h with rfl | hi'
      · exact subset_union_right
      exact (hi i hi').trans (he.trans subset_union_left)
  obtain ⟨s, hs'⟩ := (isCompact_range f.continuous).elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  obtain ⟨U, hu, hi⟩ := hs s
  exact hu.2.2 f fun z ↦ iUnion₂_subset hi (hs' (mem_range_self z))

end

open LocalOrderCover CWComplexes

private theorem weak [ConnectedSpace X] [TrivialFirstHomologySpace X] (h : OrderedBasis X) :
    LocalHomotopy.WeakContractible X := by
  have : LocallyOrderableSpace X := by
    constructor
    intro x
    obtain ⟨V, hv, hx, _, _, ho⟩ := h x univ isOpen_univ trivial
    exact ⟨V, hv.mem_nhds hx, ho⟩
  have := LocallyOrderableSpace.locally_hausdorff (X := X)
  have := LocallyHausdorffSpace.t1 (X := X)
  exact ⟨inferInstance, fun _ ↦ compact_null h⟩

/-- Asphericity can be tested in the refined path components. -/
theorem of_layers (h : ∀ x : X, AsphericalSpace (Layer x)) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have hn' : 0 < n := by omega
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hv (p : GenLoop (Fin n) X x) (t : Fin n → I) : Joined x (p.val t) :=
    (isPathConnected_range p.val.continuous).subset_pathComponent
      ⟨0, p.property _ ⟨⟨0, hn'⟩, Or.inl rfl⟩⟩ (mem_range_self t)
  let lift (p : GenLoop (Fin n) X x) : GenLoop (Fin n) (Layer x) (root x) :=
    ⟨⟨fun t ↦ ⟨p.val t, hv p t⟩, LocalOrderCover.continuous_iff.mpr p.val.continuous⟩,
      fun t ht ↦ LocalOrderCover.ext (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (lift p) (lift q) :=
    Quotient.exact (((h x).out (root x) n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  obtain ⟨H⟩ := hh
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  exact ⟨{
    toFun := fun u ↦ (H u).val
    continuous_toFun := (down x).continuous.comp H.continuous
    map_zero_left := fun t ↦ congrArg Layer.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Layer.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Layer.val (H.prop' s t ht)
  }⟩

private theorem simple [SimplyConnectedSpace X] [LocallyOrderableSpace X] :
    AsphericalSpace X := by
  apply of_layers
  intro x
  have : SimplyConnectedSpace (Layer x) := by
    rw [simply_connected_iff_loops_nullhomotopic]
    exact ⟨inferInstance, fun _ _ ↦ LocalOrderCover.liftHomotopy
      (SimplyConnectedSpace.paths_homotopic _ _)⟩
  have := simplyConnected_trivialFirstHomology (X := Layer x)
  exact LocalHomotopy.aspherical_of_weak (weak (orderedBasis_layer x))

/-- All locally orderable spaces are aspherical. -/
theorem aspherical [LocallyOrderableSpace X] : AsphericalSpace X := by
  apply of_layers
  intro x
  have h := orderedBasis_layer x
  have hp := PathCover.quotientCover (x := root x) h.semiSimple
  have := PathCover.simplyConnected hp.isCoveringMap
  have := h.cover hp.isCoveringMap
  have := simple (X := PathCover (root x))
  exact isCoveringMap_aspherical_of_aspherical hp.isCoveringMap hp.surjective

end OrderedContraction

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.RightOrderLeftRay
section _Consolidated_008

/-!
# The left ray topology on `ω₁` as a right order topology

The left ray topology on `ω₁` (`TopologyByExample.LeftRay`, whose open sets are the lower sets of
`ω₁`) is the right order topology of `ω₁` with its order reversed:
`TopologyByExample.RightOrderTopologies.leftRayHomeomorph : LeftRay ≃ₜ WithUpper OmegaOneᵒᵈ`
(`TopologyByExample.RightOrderTopologies.exists_leftRay_homeomorph`).
In `ω₁` every countable ordinal `x` has a successor, so the closed ray `{y : y ≤ x}` is the open
ray `{y : y < x + 1}`, and every lower set is a union of such rays.

So the left ray topology on `ω₁` is the right order topology of an order with a greatest element
and no least element, in which every nonempty subset has a greatest element and no countable
subset is coinitial; the general theorems about right order topologies apply to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

namespace RightOrderTopologies

/-- In `ω₁` reversed, every closed ray is an open ray: the countable ordinals `≤ x` are those
`< z`, where `z` is the least countable ordinal above `x`. -/
theorem omegaOne_dual_exists_Ioi_eq (x : OmegaOneᵒᵈ) : ∃ a, Ioi a = Ici x := by
  obtain ⟨z, hz, hmin⟩ := wellFounded_lt.has_min (Ioi (OrderDual.ofDual x)) (exists_gt _)
  refine ⟨OrderDual.toDual z, ext fun y ↦ ?_⟩
  change OrderDual.ofDual y < z ↔ OrderDual.ofDual y ≤ OrderDual.ofDual x
  refine ⟨fun hyz ↦ ?_, fun hyx ↦ hyx.trans_lt hz⟩
  by_contra! hxy
  exact hmin _ hxy hyz

/-- The left ray topology on `ω₁` is homeomorphic to the right order topology of `ω₁` with its
order reversed. -/
noncomputable def leftRayHomeomorph : LeftRay ≃ₜ WithUpper OmegaOneᵒᵈ where
  toEquiv := LeftRay.orderIsoOmegaOne.toEquiv.trans (OrderDual.toDual.trans WithUpper.toUpper)
  continuous_toFun := by
    refine continuous_def.2 fun s hs ↦ ?_
    rw [Topology.IsLowerSet.isOpen_iff_isLowerSet]
    intro a b hab hb
    exact IsUpper.isUpperSet_of_isOpen hs (show (b : OmegaOneᵒᵈ) ≤ (a : OmegaOneᵒᵈ) from hab) hb
  continuous_invFun := by
    refine continuous_def.2 fun t ht ↦ ?_
    rw [Topology.IsLowerSet.isOpen_iff_isLowerSet] at ht
    refine IsUpper.isOpen_of_isUpperSet (α := WithUpper OmegaOneᵒᵈ)
      omegaOne_dual_exists_Ioi_eq fun a b hab ha ↦ ?_
    exact ht hab ha

/-- **The left ray topology on `ω₁` is the right order topology of `ω₁` reversed**: the map
sending each countable ordinal to itself, in `ω₁` with the reversed order, is a homeomorphism. -/
theorem exists_leftRay_homeomorph :
    ∃ e : LeftRay ≃ₜ WithUpper OmegaOneᵒᵈ,
      ∀ x : LeftRay, e x = WithUpper.toUpper (OrderDual.toDual (LeftRay.orderIsoOmegaOne x)) :=
  ⟨leftRayHomeomorph, fun _ ↦ rfl⟩

end RightOrderTopologies

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
section _Consolidated_009

/-!
# Failure of ω-boundedness in right-order tails

The closure of the least tail point contains every point in the tail. No member of the
increasing open cover by bounded initial segments contains all these points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.RightOrderOmegaOneTail

/-- The right-order tail extension is never ω-bounded, even when the base is empty. -/
theorem not_omegaBounded {X : Type*} [TopologicalSpace X] :
    ¬∀ s : Set (RightOrderOmegaOneTail X), s.Countable → IsCompact (closure s) := by
  intro h
  have hc := h {inr ⊥} (countable_singleton _)
  have hm : Monotone (upTo (X := X)) := by
    intro α β hab z hz
    rcases z with x | γ
    · trivial
    · exact (show γ ≤ α from hz).trans hab
  obtain ⟨α, hα⟩ := hc.elim_directed_cover upTo isOpen_upTo (by
    intro z _
    rcases z with x | β
    · exact mem_iUnion.mpr ⟨⊥, trivial⟩
    · exact mem_iUnion.mpr ⟨β, (le_rfl : β ≤ β)⟩) hm.directed_le
  obtain ⟨β, hβ⟩ := exists_gt α
  exact hβ.not_ge (hα ((specializes_inr_inr (bot_le : ⊥ ≤ β)).mem_closure))

end TopologyByExample.RightOrderOmegaOneTail

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.SorgenfreyNonOrderable
section _Consolidated_010

/-!
# The Sorgenfrey line is not linearly orderable

Suppose a linear order `≺` on the real line induces the Sorgenfrey topology. Every point that is a
limit from both sides in the order `≺` has an order interval `(d, f)` with rational ends (a
countable dense set) inside `[x, x + 1)`, which makes `x` the real minimum of that interval, so
there are only countably many such points. The remaining points are the least and greatest points
and the points with an immediate predecessor or successor. Counting the latter uses an
approximation argument for jumps: each jump `a ≺ y` is recorded by a rational `d ≺ a` and a
scale `n`, and two jumps with the same record would lie in one convex set of small real diameter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SatV1

/-- The properties of the Sorgenfrey topology, relative to a bijection `e` with the real line,
used in the argument: the sets `[e y, e y + ε)` form a base of neighbourhoods of `y`. -/
structure SorgenfreyLike {Y : Type*} [TopologicalSpace Y] (e : Y ≃ ℝ) : Prop where
  /-- Half-open windows are neighbourhoods. -/
  window_mem : ∀ y (ε : ℝ), 0 < ε → {z | e y ≤ e z ∧ e z < e y + ε} ∈ 𝓝 y
  /-- Every neighbourhood contains a half-open window. -/
  window_sub : ∀ y (U : Set Y), U ∈ 𝓝 y → ∃ ε : ℝ, 0 < ε ∧ {z | e y ≤ e z ∧ e z < e y + ε} ⊆ U

section

variable {Y : Type*} [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y] {e : Y ≃ ℝ}

omit [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y] in
/-- A countable set of points with rational coordinates. -/
def ratPoints (e : Y ≃ ℝ) : Set Y := range fun q : ℚ => e.symm q

omit [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y] in
theorem countable_ratPoints : (ratPoints e).Countable := countable_range _

omit [LinearOrder Y] [OrderTopology Y] in
/-- Every nonempty open set of a Sorgenfrey-like space meets the rational points. -/
theorem exists_ratPoint_mem (h : SorgenfreyLike e) {U : Set Y} (hU : IsOpen U)
    (hne : U.Nonempty) : ∃ d ∈ ratPoints e, d ∈ U := by
  obtain ⟨y, hy⟩ := hne
  obtain ⟨ε, hε, hsub⟩ := h.window_sub y U (hU.mem_nhds hy)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show e y < e y + ε by linarith)
  exact ⟨e.symm q, ⟨q, rfl⟩, hsub ⟨by simpa using hq1.le, by simpa using hq2⟩⟩

omit [LinearOrder Y] [OrderTopology Y] in
theorem not_isOpen_singleton (h : SorgenfreyLike e) (z : Y) : ¬IsOpen ({z} : Set Y) := by
  intro ho
  obtain ⟨ε, hε, hsub⟩ := h.window_sub z {z} (ho.mem_nhds rfl)
  have hw : e.symm (e z + ε / 2) ∈ ({z} : Set Y) :=
    hsub ⟨by simp; linarith, by simp; linarith⟩
  have : e.symm (e z + ε / 2) = z := hw
  have h2 := congrArg e this
  simp at h2
  linarith

/-- The set of points with a window-sized convex neighbourhood on each side is countable:
two-sided limits of the order. -/
theorem countable_twoSided (h : SorgenfreyLike e) :
    {x : Y | (∃ a, a < x) ∧ (∃ b, x < b) ∧ (∀ a, a < x → (Ioo a x).Nonempty) ∧
      ∀ b, x < b → (Ioo x b).Nonempty}.Countable := by
  set S := {x : Y | (∃ a, a < x) ∧ (∃ b, x < b) ∧ (∀ a, a < x → (Ioo a x).Nonempty) ∧
      ∀ b, x < b → (Ioo x b).Nonempty} with hS
  have hex : ∀ x ∈ S, ∃ p : Y × Y, p.1 ∈ ratPoints e ∧ p.2 ∈ ratPoints e ∧ x ∈ Ioo p.1 p.2 ∧
      Ioo p.1 p.2 ⊆ {z | e x ≤ e z ∧ e z < e x + 1} := by
    rintro x ⟨hl, hu, hlim, hlim'⟩
    obtain ⟨l, u, hxlu, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset' hl hu).1
      (h.window_mem x 1 one_pos)
    obtain ⟨d, hd, hdl⟩ := exists_ratPoint_mem h isOpen_Ioo (hlim l hxlu.1)
    obtain ⟨f, hf, hfu⟩ := exists_ratPoint_mem h isOpen_Ioo (hlim' u hxlu.2)
    exact ⟨(d, f), hd, hf, ⟨hdl.2, hfu.1⟩,
      (Ioo_subset_Ioo hdl.1.le hfu.2.le).trans hsub⟩
  choose! Φ hΦ using hex
  refine MapsTo.countable_of_injOn (f := Φ) (t := ratPoints e ×ˢ ratPoints e) (fun x hx => ?_)
    (fun x hx x' hx' hxx' => ?_) (countable_ratPoints.prod countable_ratPoints)
  · exact ⟨(hΦ x hx).1, (hΦ x hx).2.1⟩
  · have h1 := (hΦ x hx).2.2.2 (by rw [hxx']; exact (hΦ x' hx').2.2.1)
    have h2 := (hΦ x' hx').2.2.2 (by rw [← hxx']; exact (hΦ x hx).2.2.1)
    exact e.injective (le_antisymm h1.1 h2.1)

/-- A point with an immediate predecessor. -/
def HasPred (y : Y) : Prop := ∃ a, a < y ∧ ∀ z, a < z → ¬z < y

omit [TopologicalSpace Y] [OrderTopology Y] in
theorem pair_aux (n : ℕ) (d : Y) {y a a' : Y} {C' : Set Y}
    (hay : a < y) (hmin : ∀ z, a < z → ¬z < y) (hr : 1 / ((n : ℝ) + 1) < |e y - e a|)
    (hda : d < a) (ha' : a' ∈ C') (hd' : d ∈ C') (hC' : C'.OrdConnected)
    (hdiam : ∀ z ∈ C', ∀ w ∈ C', |e z - e w| < 1 / ((n : ℝ) + 1)) (haa' : a < a') :
    False := by
  have hya' : y ≤ a' := by
    by_contra hlt
    exact hmin a' haa' (not_le.1 hlt)
  have hmemA : a ∈ C' := hC'.out hd' ha' ⟨hda.le, haa'.le⟩
  have hmemY : y ∈ C' := hC'.out hd' ha' ⟨(hda.trans hay).le, hya'⟩
  have := hdiam y hmemY a hmemA
  linarith

theorem countable_hasPred (h : SorgenfreyLike e) : {y : Y | HasPred y}.Countable := by
  set S := {y : Y | HasPred y} with hS
  have hex : ∀ y ∈ S, ∃ (n : ℕ) (d a : Y) (C : Set Y), a < y ∧ (∀ z, a < z → ¬z < y) ∧
      1 / ((n : ℝ) + 1) < |e y - e a| ∧ a ∈ C ∧ d ∈ C ∧ d < a ∧ d ∈ ratPoints e ∧
      C.OrdConnected ∧ ∀ z ∈ C, ∀ w ∈ C, |e z - e w| < 1 / ((n : ℝ) + 1) := by
    rintro y ⟨a, hay, hmin⟩
    have hne : e y ≠ e a := fun hh => (ne_of_gt hay) (e.injective hh)
    have hr : 0 < |e y - e a| := abs_pos.2 (sub_ne_zero.2 hne)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    have hδ : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    -- `a` is not the least point, and has no immediate predecessor
    have hnotmin : ∃ l, l < a := by
      by_contra hno
      push Not at hno
      have : ({a} : Set Y) = Iio y := by
        ext z
        simp only [mem_singleton_iff, mem_Iio]
        constructor
        · rintro rfl; exact hay
        · intro hz
          rcases lt_trichotomy z a with h1 | h1 | h1
          · exact absurd h1 (not_lt.2 (hno z))
          · exact h1
          · exact absurd hz (hmin z h1)
      exact not_isOpen_singleton h a (this ▸ isOpen_Iio)
    have hnopred : ∀ l, l < a → (Ioo l a).Nonempty := by
      intro l hl
      by_contra hemp
      have hemp' : ∀ z, ¬(l < z ∧ z < a) := fun z hz => hemp ⟨z, hz⟩
      have : ({a} : Set Y) = Ioo l y := by
        ext z
        simp only [mem_singleton_iff, mem_Ioo]
        constructor
        · rintro rfl; exact ⟨hl, hay⟩
        · rintro ⟨hz1, hz2⟩
          rcases lt_trichotomy z a with h1 | h1 | h1
          · exact absurd ⟨hz1, h1⟩ (hemp' z)
          · exact h1
          · exact absurd hz2 (hmin z h1)
      exact not_isOpen_singleton h a (this ▸ isOpen_Ioo)
    obtain ⟨l, u, hmem, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset' hnotmin ⟨y, hay⟩).1
      (h.window_mem a _ hδ)
    obtain ⟨d, hd, hdl⟩ := exists_ratPoint_mem h isOpen_Ioo (hnopred l hmem.1)
    refine ⟨n, d, a, Ioo l u, hay, hmin, hn, hmem, ⟨hdl.1, hdl.2.trans hmem.2⟩, hdl.2, hd,
      ordConnected_Ioo, fun z hz w hw => ?_⟩
    have hz' := hsub hz
    have hw' := hsub hw
    rw [abs_lt]
    constructor <;> linarith [hz'.1, hz'.2, hw'.1, hw'.2]
  choose! n d a C hay hmin hr haC hdC hda hdr hCo hdiam using hex
  refine MapsTo.countable_of_injOn (f := fun y => (n y, d y)) (t := univ ×ˢ ratPoints e)
    (fun y hy => ⟨trivial, hdr y hy⟩) (fun y hy y' hy' hyy' => ?_)
    (countable_univ.prod countable_ratPoints)
  have hn : n y = n y' := congrArg Prod.fst hyy'
  have hd : d y = d y' := congrArg Prod.snd hyy'
  rcases lt_trichotomy (a y) (a y') with hlt | heq | hgt
  · exfalso
    refine pair_aux (n y') (d y) (hay y hy) (hmin y hy) (hn ▸ hr y hy) (hda y hy)
      (haC y' hy') (hd ▸ hdC y' hy') (hCo y' hy') (hdiam y' hy') hlt
  · have h1 : ¬y' < y := hmin y hy y' (by rw [heq]; exact hay y' hy')
    have h2 : ¬y < y' := hmin y' hy' y (by rw [← heq]; exact hay y hy)
    exact (lt_trichotomy y y').resolve_left h2 |>.resolve_right h1
  · exfalso
    refine pair_aux (n y) (d y') (hay y' hy') (hmin y' hy') (hn ▸ hr y' hy') (hda y' hy')
      (haC y hy) (hd ▸ hdC y hy) (hCo y hy) (hdiam y hy) hgt

/-- A point with an immediate successor. -/
def HasSucc (y : Y) : Prop := ∃ b, y < b ∧ ∀ z, y < z → ¬z < b

/-- The dual statement of `countable_hasPred`, for points with an immediate successor. -/
theorem countable_hasSucc (h : SorgenfreyLike e) : {y : Y | HasSucc y}.Countable := by
  have h' : SorgenfreyLike (Equiv.trans OrderDual.ofDual e : Yᵒᵈ ≃ ℝ) :=
    ⟨fun y ε hε => h.window_mem (OrderDual.ofDual y) ε hε,
      fun y U hU => h.window_sub (OrderDual.ofDual y) U hU⟩
  refine ((countable_hasPred h').image OrderDual.ofDual).mono fun y hy => ?_
  obtain ⟨b, hb, hmin⟩ := hy
  exact ⟨OrderDual.toDual y, ⟨OrderDual.toDual b, hb, fun z hz hzz => hmin (OrderDual.ofDual z) hzz
    hz⟩, rfl⟩

omit [TopologicalSpace Y] [OrderTopology Y] in
theorem subsingleton_least : {x : Y | ∀ a, ¬a < x}.Subsingleton := by
  intro x hx x' hx'
  rcases lt_trichotomy x x' with h | h | h
  · exact absurd h (hx' x)
  · exact h
  · exact absurd h (hx x')

omit [TopologicalSpace Y] [OrderTopology Y] in
theorem subsingleton_greatest : {x : Y | ∀ b, ¬x < b}.Subsingleton := by
  intro x hx x' hx'
  rcases lt_trichotomy x x' with h | h | h
  · exact absurd h (hx x')
  · exact h
  · exact absurd h (hx' x)

/-- A linear order cannot induce a Sorgenfrey-like topology: the space would be countable. -/
theorem false_of_sorgenfreyLike (h : SorgenfreyLike e) : False := by
  have hcov : (univ : Set Y) ⊆ ({x : Y | (∃ a, a < x) ∧ (∃ b, x < b) ∧
        (∀ a, a < x → (Ioo a x).Nonempty) ∧ ∀ b, x < b → (Ioo x b).Nonempty} ∪
      {x : Y | ∀ a, ¬a < x} ∪ {x : Y | ∀ b, ¬x < b} ∪ {y : Y | HasPred y}) ∪
      {y : Y | HasSucc y} := by
    intro x _
    by_cases h1 : ∃ a, a < x
    · by_cases h2 : ∃ b, x < b
      · by_cases h3 : ∀ a, a < x → (Ioo a x).Nonempty
        · by_cases h4 : ∀ b, x < b → (Ioo x b).Nonempty
          · exact Or.inl (Or.inl (Or.inl (Or.inl ⟨h1, h2, h3, h4⟩)))
          · push Not at h4
            obtain ⟨b, hb, hemp⟩ := h4
            exact Or.inr ⟨b, hb, fun z hz hzb => by
              have : z ∈ Ioo x b := ⟨hz, hzb⟩
              rw [hemp] at this; exact this⟩
        · push Not at h3
          obtain ⟨a, ha, hemp⟩ := h3
          exact Or.inl (Or.inr ⟨a, ha, fun z hz hzx => by
            have : z ∈ Ioo a x := ⟨hz, hzx⟩
            rw [hemp] at this; exact this⟩)
      · push Not at h2
        exact Or.inl (Or.inl (Or.inr fun b => not_lt.2 (h2 b)))
    · push Not at h1
      exact Or.inl (Or.inl (Or.inl (Or.inr fun a => not_lt.2 (h1 a))))
  have hc : (univ : Set Y).Countable :=
    (((((countable_twoSided h).union subsingleton_least.finite.countable).union
      subsingleton_greatest.finite.countable).union (countable_hasPred h)).union
      (countable_hasSucc h)).mono hcov
  have : (univ : Set ℝ).Countable := by
    have := hc.image e
    rwa [image_univ_of_surjective e.surjective] at this
  exact Cardinal.not_countable_real this

end

open SorgenfreyLine in
/-- The Sorgenfrey line is sorgenfrey-like for its own bijection with the real line. -/
theorem sorgenfreyLike_sorgenfreyLine : SorgenfreyLike (toReal.toEquiv : ℝₗ ≃ ℝ) where
  window_mem y ε hε := by
    have hlt : y < toReal.symm (toReal y + ε) := by
      rw [← toReal_lt_toReal]; simpa using hε
    refine Filter.mem_of_superset ((isOpen_Ico y (toReal.symm (toReal y + ε))).mem_nhds
      ⟨le_rfl, hlt⟩) fun z hz => ?_
    refine ⟨toReal_le_toReal.2 hz.1, ?_⟩
    have := toReal_lt_toReal.2 hz.2
    simpa using this
  window_sub y U hU := by
    obtain ⟨b, hb, hsub⟩ := (nhds_basis_Ico y).mem_iff.1 hU
    refine ⟨toReal b - toReal y, by have := toReal_lt_toReal.2 hb; linarith,
      fun z hz => hsub ⟨?_, ?_⟩⟩
    · exact toReal_le_toReal.1 hz.1
    · rw [← toReal_lt_toReal]; have := hz.2; simp at this ⊢; linarith

/-- The Sorgenfrey line is not linearly orderable: no linear order induces its topology. -/
theorem sorgenfreyLine_not_linearlyOrderable :
    ¬∃ o : LinearOrder SorgenfreyLine, @OrderTopology SorgenfreyLine _ o.toPreorder := by
  rintro ⟨o, ho⟩
  let _ := o
  exact false_of_sorgenfreyLike sorgenfreyLike_sorgenfreyLine

end TopologyByExample.SatV1

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.TightMoreOrdinals
section _Consolidated_011

/-!
# Countable witnesses and sequential limits in ordinal and related spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open _root_.OnePoint

/-- The attached copy of a convergent sequence has a nonconstant limit. -/
theorem HartModifiedCocountable.not_seq_discrete :
    ¬ SequentiallyDiscreteSpace HartModifiedCocountable := by
  intro h
  have ht := OnePoint.tendsto_coe_infty (X := ℕ)
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at ht
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _
    ((continuous_right.tendsto _).comp ht)).exists
  exact OnePoint.coe_ne_infty n (Sum.inr.inj hn)

/-- The real part is dense but its countable subsets are closed. -/
theorem HartModifiedCocountable.not_tight : ¬ CountablyTightSpace HartModifiedCocountable := by
  intro h
  have hd : right ∞ ∈ closure (range left) := by
    by_contra hn
    have hc := countable_of_isClosed_of_ne_univ isClosed_closure
      (fun he ↦ hn (he.symm ▸ mem_univ _))
    exact not_countable_univ (α := ℝ) ((hc.preimage (f := left) Sum.inl_injective).mono
      fun x _ ↦ show left x ∈ closure (range left) from subset_closure (mem_range_self x))
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hd
  have he (y) : right y ∉ C := fun hy ↦ by
    obtain ⟨x,hx⟩ := hs hy
    exact Sum.inl_ne_inr hx
  have hh : IsClosed C := by
    apply isOpen_compl_iff.mp
    intro _
    exact ⟨by simpa using hc, by rw [eq_univ_of_forall (s := right ⁻¹' Cᶜ) he]; exact isOpen_univ⟩
  exact he _ (hh.closure_subset hm)

/-- A point on the top edge sees the interior, but no countable part of it. -/
theorem CohenModifiedPlank.not_tight : ¬ CountablyTightSpace CohenModifiedPlank := by
  intro h
  let A := {x | (toProd x).2 ≠ ⊤}
  have hd : edge ⊥ ∈ closure A := by
    refine mem_closure_iff.mpr fun U ho hm ↦ ?_
    obtain ⟨b, hb⟩ := exists_interior_mem_iInter ⊥ (fun _ ↦ U) fun _ ↦ ho.mem_nhds hm
    exact ⟨_, mem_iInter.mp hb 0, WithTop.coe_ne_top⟩
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hd
  exact hs ((isClosed_of_countable_interior hc fun _ h ↦ hs h).closure_subset hm) rfl

open Prod.Lex in
/-- The final point of the altered long ray misses every bounded initial part. -/
theorem AlteredLongRay.not_tight : ¬ CountablyTightSpace AlteredLongRay := by
  intro h
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ (denseRange_ofLongRay infty)
  have hcount : (ofLongRay ⁻¹' C).Countable := hc.preimage ofLongRay_injective
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable
    (hcount.image fun x ↦ (ofLex x).1)
  obtain ⟨z,hz,hz'⟩ := (mem_closure_iff_nhds_basis' hasBasis_nhds_infty).mp hm
    (Order.succ b) trivial
  obtain ⟨p,rfl⟩ := hs hz'
  exact (Order.lt_succ b).not_ge ((ofLongRay_mem_U.mp hz).1.trans
    (hb ⟨p,hz',rfl⟩))

namespace CofiniteRightRayOmegaOnePlusOne

/-- Countable sets of countable ordinals cannot reach the endpoint. -/
theorem not_tight : ¬ CountablyTightSpace CofiniteRightRayOmegaOnePlusOne := by
  intro h
  have hd : ⊤ ∈ closure (range point) := by
    refine mem_closure_iff.mpr fun U ho hm ↦ ?_
    obtain ⟨a, ha⟩ := contains_tail ho ⟨_, hm⟩
    exact ⟨_, ha a le_rfl, mem_range_self _⟩
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hd
  have hi : Function.Injective point := WithTop.coe_injective
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.preimage hi)
  have ho : IsOpen (Ici (point (Order.succ b)) \ ∅) :=
    isTopologicalBasis.isOpen ⟨_, _, finite_empty, rfl⟩
  obtain ⟨x,hx,hx'⟩ := mem_closure_iff.mp hm _ ho ⟨mem_Ici.mpr le_top, by simp⟩
  obtain ⟨z,rfl⟩ := hs hx'
  exact (Order.lt_succ b).not_ge ((WithTop.coe_le_coe.mp hx.1).trans (hb hx'))

/-- The finite ordinals converge to each term of the sequence. -/
theorem not_unique : ¬ UniqueSequentialLimitsSpace CofiniteRightRayOmegaOnePlusOne := by
  intro h
  let f (n : ℕ) := point (CofiniteLeftRayOmegaOne.nat n)
  have hf : StrictMono f := fun _ _ h ↦
    WithTop.coe_lt_coe.mpr (CofiniteLeftRayOmegaOne.nat_strictMono h)
  have ht (k : ℕ) : Tendsto f atTop (𝓝 (f k)) := by
    apply tendsto_nhds.mpr
    intro U ho hu
    obtain ⟨_, ⟨a,F,hF,rfl⟩,hx,hs⟩ := isTopologicalBasis.exists_subset_of_mem_open hu ho
    obtain ⟨b,hb⟩ := (hF.preimage hf.injective.injOn).bddAbove
    filter_upwards [eventually_ge_atTop k, eventually_gt_atTop b] with n hn hbn
    exact hs ⟨hx.1.trans (hf.monotone hn), fun hm ↦ hbn.not_ge (hb hm)⟩
  exact zero_ne_one (hf.injective (h.eq_of_tendsto (ht 0) (ht 1)))

end CofiniteRightRayOmegaOnePlusOne

/-- Restrict to the first axis and bound the countable set of first coordinates. -/
theorem FiniteSupportOrdinalPower.not_tight : ¬ CountablyTightSpace Space := by
  intro h
  let R := range ((↑) : OmegaOne → OnePoint OmegaOne)
  have hm : axis ∞ ∈ closure (axis '' R) :=
    image_closure_subset_closure_image continuous_axis ⟨∞, OnePoint.denseRange_coe ∞, rfl⟩
  obtain ⟨C, hs, hc, hz⟩ := h.out _ _ hm
  have hn : (ev 0 '' C) ⊆ R := by
    rintro _ ⟨z,hz,rfl⟩
    obtain ⟨x,hx,rfl⟩ := hs hz
    exact hx
  obtain ⟨b,hb⟩ := OmegaOne.bddAbove_of_countable
    ((hc.image (ev 0)).preimage OnePoint.coe_injective)
  have hk : IsClosed (OnePoint.some '' Iic b) :=
    ((OmegaOne.isCompact_Iic b).image continuous_coe).isClosed
  have hk' : ev 0 '' C ⊆ OnePoint.some '' Iic b := by
    intro z hz
    obtain ⟨x,rfl⟩ := hn hz
    exact ⟨x,hb hz,rfl⟩
  exact OnePoint.infty_notMem_image_coe (closure_minimal hk' hk
    (image_closure_subset_closure_image (continuous_ev 0) ⟨axis ∞,hz,ev_axis _⟩))

namespace OmegaOnePlusOneDoubledEndpoint

open WithOrigins

/-- Distinct limits would force a sequence of ordinary points approaching the endpoint. -/
theorem unique : UniqueSequentialLimitsSpace OmegaOnePlusOneDoubledEndpoint := by
  constructor
  intro u x y hx hy
  have ht := (continuous_proj.tendsto _).comp hx
  have he := tendsto_nhds_unique ht ((continuous_proj.tendsto _).comp hy)
  obtain ⟨p,i,rfl⟩ := exists_mk x
  obtain ⟨q,j,rfl⟩ := exists_mk y
  rw [proj_mk, proj_mk] at he
  subst q
  by_cases hp : p = ∞
  · subst p
    by_contra hn
    have ho (k : Bool) : range (chart k) ∈
        𝓝 (mk ∞ k : OmegaOnePlusOneDoubledEndpoint) :=
      (isOpenEmbedding_chart k).isOpen_range.mem_nhds (mem_range_self _)
    have hv := (hx.eventually (ho i)).and (hy.eventually (ho j))
    obtain ⟨n,hn'⟩ := eventually_atTop.1 hv
    have hmem (m : ℕ) :
        (proj ∘ u) (m+n) ∈ range (OnePoint.some : OmegaOne → OnePoint OmegaOne) := by
      obtain ⟨hi,hj⟩ := hn' (m+n) (by omega)
      obtain ⟨r,k,hk⟩ := exists_mk (u (m+n))
      rw [← hk] at hi hj
      rw [Function.comp_apply, ← hk, proj_mk]
      cases r with
      | coe z => exact mem_range_self _
      | infty =>
        have hij : i = j := (origin_mem_range_chart_iff.mp hi).symm.trans
          (origin_mem_range_chart_iff.mp hj)
        exact (hn (hij ▸ rfl)).elim
    exact OnePoint.infty_notMem_range_coe (OmegaOnePlusOne.isSeqClosed_range_coe hmem
      (ht.comp (tendsto_add_atTop_nat n)))
  exact mk_eq_mk_of_ne hp i j

end OmegaOnePlusOneDoubledEndpoint

/-- Positive sequences approach zero in the box topology, but a countable
family of them is avoided by one box about zero. -/
theorem BoxRealPower.not_tight : ¬ CountablyTightSpace Space := by
  intro h
  let z : Space := ⟨fun _ ↦ 0⟩
  let A : Set Space := {x | ∀ i, 0 < x.coord i}
  have hz : z ∈ closure A := by
    refine mem_closure_iff.mpr fun U ho hm ↦ ?_
    obtain ⟨_,⟨V,hV,rfl⟩,hv,hs⟩ := basis.exists_subset_of_mem_open hm ho
    have hh (n : ℕ) : ∃ t ∈ V n, 0 < t := by
      obtain ⟨δ,hd,hd'⟩ := Metric.mem_nhds_iff.mp ((hV n).mem_nhds (show (0 : ℝ) ∈ V n from hv n))
      refine ⟨δ/2, hd' ?_, by positivity⟩
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by positivity : 0 < δ / 2)]
      linarith
    choose f hf hf' using hh
    exact ⟨⟨f⟩, hs hf, hf'⟩
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hz
  have hn : C.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, closure_empty] at hm
    exact hm
  obtain ⟨u,rfl⟩ := hc.exists_eq_range hn
  have ho := isOpen_box (U := fun i ↦ Iio ((u i).coord i)) fun _ ↦ isOpen_Iio
  obtain ⟨p,hp,⟨n,rfl⟩⟩ := mem_closure_iff.mp hm _ ho (fun i ↦ hs (mem_range_self i) i)
  exact (lt_irrefl _ (hp n))

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.TwoOmegaSum
section _Consolidated_012

/-!
# The ordinal `ω · 2` as a convergent sequence plus a discrete sequence

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Order
open scoped Ordinal
namespace TopologyByExample.TwoOmegaSum

/-- The compact initial segment. -/
abbrev Initial := ↥(Iio (ω + 1 : Ordinal.{0}))

/-- The full ordinal subspace. -/
abbrev Space := ↥(Iio (ω * 2 : Ordinal.{0}))

/-- The compact initial segment lies below the full ordinal. -/
theorem initial_le : (ω + 1 : Ordinal.{0}) ≤ ω * 2 := by
  rw [Ordinal.mul_two]
  exact ((add_lt_add_iff_left ω).mpr Ordinal.one_lt_omega0).le

/-- Inclusion of the compact initial segment. -/
def initial : Initial → Space := Set.inclusion (fun _ h ↦ h.trans_le initial_le)

/-- The isolated points beyond the unique limit point. -/
def tail (n : ℕ) : Space := ⟨ω + (n + 1 : ℕ), by
  change (ω : Ordinal.{0}) + (n + 1 : ℕ) < ω * 2
  rw [Ordinal.mul_two]
  exact (add_lt_add_iff_left ω).mpr (Ordinal.natCast_lt_omega0 _)⟩

/-- Combine the two disjoint pieces. -/
def combine : Initial ⊕ ℕ → Space := Sum.elim initial tail

/-- The combined map is injective. -/
theorem combine_injective : Function.Injective combine := by
  intro x y h
  have hv := congrArg Subtype.val h
  cases x with
  | inl x =>
    cases y with
    | inl y => exact congrArg Sum.inl (Subtype.ext hv)
    | inr n =>
      have hn : (ω + 1 : Ordinal.{0}) ≤ ω + (n + 1 : ℕ) :=
        (add_le_add_iff_left ω).mpr (by exact_mod_cast Nat.succ_le_succ (Nat.zero_le n))
      change (x : Ordinal) = ω + (n + 1 : ℕ) at hv
      have hx : (x : Ordinal) < ω + 1 := x.property
      exact (hx.not_ge (by rw [hv]; exact hn)).elim
  | inr n =>
    cases y with
    | inl y =>
      have hn : (ω + 1 : Ordinal.{0}) ≤ ω + (n + 1 : ℕ) :=
        (add_le_add_iff_left ω).mpr (by exact_mod_cast Nat.succ_le_succ (Nat.zero_le n))
      change (ω : Ordinal.{0}) + (n + 1 : ℕ) = (y : Ordinal) at hv
      have hy : (y : Ordinal) < ω + 1 := y.property
      exact (hy.not_ge (by rw [← hv]; exact hn)).elim
    | inr m =>
      have he : (n + 1 : ℕ) = m + 1 := by
        exact_mod_cast add_left_cancel hv
      exact congrArg Sum.inr (Nat.add_right_cancel he)

/-- Every ordinal below `ω · 2` belongs to one of these pieces. -/
theorem combine_surjective : Function.Surjective combine := by
  intro x
  by_cases hx : (x : Ordinal) < ω + 1
  · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
  · have hω : (ω : Ordinal.{0}) ≤ x :=
      le_trans (le_add_of_nonneg_right (zero_le)) (le_of_not_gt hx)
    have he := Ordinal.add_sub_cancel_of_le hω
    have hd : (x : Ordinal) - ω < ω := by
      apply (add_lt_add_iff_left ω).mp
      rw [he]
      have hxlt : (x : Ordinal) < ω * 2 := x.property
      simpa only [Ordinal.mul_two] using hxlt
    obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hd
    cases n with
    | zero =>
      have hzero : (x : Ordinal) = ω := by simpa [hn] using he.symm
      apply (hx ?_).elim
      rw [hzero]
      exact OrdinalSpace.omega0_lt_omega0_add_one
    | succ n =>
      refine ⟨Sum.inr n, Subtype.ext ?_⟩
      change ω + (n + 1 : ℕ) = (x : Ordinal)
      simpa only [hn] using he

/-- Inclusion of the initial segment is an open embedding. -/
theorem isOpenEmbedding_initial : IsOpenEmbedding initial := by
  unfold initial
  apply IsOpenEmbedding.inclusion
  exact isOpen_Iio.preimage
    (continuous_subtypeVal : Continuous (Subtype.val : Space → Ordinal))

/-- Each tail point is isolated in the ordinal subspace. -/
theorem isOpen_singleton_tail (n : ℕ) : IsOpen ({tail n} : Set Space) := by
  have ho : IsOpen ({(ω : Ordinal.{0}) + (n + 1 : ℕ)} : Set Ordinal) := by
    apply SuccOrder.isOpen_singleton_of_not_isSuccLimit
    rw [Nat.cast_add, Nat.cast_one, ← add_assoc, ← Order.succ_eq_add_one]
    exact not_isSuccLimit_succ _
  convert ho.preimage continuous_subtypeVal using 1
  ext x
  simp only [mem_singleton_iff, mem_preimage, Subtype.ext_iff, tail]

/-- The tail map is open. -/
theorem isOpenMap_tail : IsOpenMap tail := by
  intro s _
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨n, hn, rfl⟩
  exact Filter.mem_of_superset ((isOpen_singleton_tail n).mem_nhds (mem_singleton _))
    (singleton_subset_iff.mpr ⟨n, hn, rfl⟩)

/-- The ordinal subspace is the topological sum of its initial segment and tail. -/
def homeomorph : Initial ⊕ ℕ ≃ₜ Space :=
  (Equiv.ofBijective combine ⟨combine_injective, combine_surjective⟩).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨isOpenEmbedding_initial.continuous, continuous_of_discreteTopology⟩)
    (isOpenMap_sum.mpr ⟨isOpenEmbedding_initial.isOpenMap, isOpenMap_tail⟩)

/-- The alternating reciprocal subset is exactly the existing ordinal witness. -/
def alternatingHomeomorph : AlternatingReciprocals.subset ≃ₜ Space :=
  AlternatingReciprocals.homeomorph.trans
    ((Homeomorph.sumComm _ _).trans
      (((FortSpaces.exists_homeomorph_Iio_omega0_add_one (X := ℕ)).choose.sumCongr
        (Homeomorph.refl ℕ)).trans homeomorph))

end TopologyByExample.TwoOmegaSum

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.UltraOrder
section _Consolidated_013

/-!
# Ordering an ultrametrizable space

Refine a nested ball partition while preserving two marked endpoints of
each piece. Discrete orders on the children allow cuts at the endpoints
of neighbouring pieces, making every piece open in the lexicographic
order even if the original metric is incomplete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

universe u

namespace TopologyByExample.UltraOrder

private def Near (A : Type*) [LinearOrder A] :=
  (∀ a b : A, a < b → ∃ p, p < b ∧ ∀ x, x < b → x ≤ p) ∧
  (∀ a b : A, a < b → ∃ p, a < p ∧ ∀ x, a < x → p ≤ x)

private theorem near_discrete (A : Type*) [LinearOrder A] [PredOrder A] [SuccOrder A] : Near A :=
  ⟨fun _ b h ↦ ⟨Order.pred b, Order.pred_lt_of_not_isMin h.not_isMin,
    fun _ ↦ Order.le_pred_of_lt⟩, fun a _ h ↦ ⟨Order.succ a,
    Order.lt_succ_of_not_isMax h.not_isMax, fun _ ↦ Order.succ_le_of_lt⟩⟩

open Sum Sum.Lex in
private theorem near_sum {A B : Type*} [LinearOrder A] [LinearOrder B]
    [NoMaxOrder A] [NoMinOrder B] (ha : Near A) (hb : Near B) : Near (A ⊕ₗ B) := by
  constructor
  · rintro a (b | b) h
    · obtain ⟨c, hc⟩ : ∃ c, c < b := by
        rcases a with a | a
        · exact ⟨a, inl_lt_inl_iff.mp h⟩
        exact (not_inr_lt_inl h).elim
      obtain ⟨p, hp, he⟩ := ha.1 _ _ hc
      refine ⟨toLex (inl p), inl_lt_inl_iff.mpr hp, ?_⟩
      rintro (x | x) hx
      · exact inl_le_inl_iff.mpr (he x (inl_lt_inl_iff.mp hx))
      exact (not_inr_lt_inl hx).elim
    obtain ⟨_, hc⟩ := exists_lt b
    obtain ⟨p, hp, he⟩ := hb.1 _ _ hc
    refine ⟨toLex (inr p), inr_lt_inr_iff.mpr hp, ?_⟩
    rintro (x | x) hx
    · exact inl_le_inr _ _
    exact inr_le_inr_iff.mpr (he x (inr_lt_inr_iff.mp hx))
  rintro (a | a) b h
  · obtain ⟨_, hc⟩ := exists_gt a
    obtain ⟨p, hp, he⟩ := ha.2 _ _ hc
    refine ⟨toLex (inl p), inl_lt_inl_iff.mpr hp, ?_⟩
    rintro (x | x) hx
    · exact inl_le_inl_iff.mpr (he x (inl_lt_inl_iff.mp hx))
    exact inl_le_inr _ _
  obtain ⟨c, hc⟩ : ∃ c, a < c := by
    rcases b with b | b
    · exact (not_inr_lt_inl h).elim
    exact ⟨b, inr_lt_inr_iff.mp h⟩
  obtain ⟨p, hp, he⟩ := hb.2 _ _ hc
  refine ⟨toLex (inr p), inr_lt_inr_iff.mpr hp, ?_⟩
  rintro (x | x) hx
  · exact (not_inr_lt_inl hx).elim
  exact inr_le_inr_iff.mpr (he x (inr_lt_inr_iff.mp hx))

private theorem near_int (A : Type*) [LinearOrder A] : Near (A ×ₗ ℤ) := by
  constructor
  · intro _ b _
    refine ⟨toLex ((ofLex b).1, (ofLex b).2 - 1),
      Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, sub_one_lt _⟩), fun x h ↦ ?_⟩
    rcases Prod.Lex.lt_iff.mp h with hl | ⟨he, hl⟩
    · exact Prod.Lex.le_iff.mpr (Or.inl hl)
    exact Prod.Lex.le_iff.mpr (Or.inr ⟨he, Int.le_sub_one_of_lt hl⟩)
  intro a _ _
  refine ⟨toLex ((ofLex a).1, (ofLex a).2 + 1),
    Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, lt_add_one _⟩), fun x h ↦ ?_⟩
  rcases Prod.Lex.lt_iff.mp h with hl | ⟨he, hl⟩
  · exact Prod.Lex.le_iff.mpr (Or.inl hl)
  exact Prod.Lex.le_iff.mpr (Or.inr ⟨he, Int.add_one_le_of_lt hl⟩)

private def Arranged {A : Type*} (l r : A) : Prop :=
  ∃ _ : LinearOrder A, Near A ∧ (∀ x, l ≤ x) ∧ (∀ x, x ≤ r)

private theorem transport {A B : Type*} [LinearOrder B] [BoundedOrder B] (e : A ≃ B)
    (hn : Near B) (l r : A) (h : l = r → Subsingleton A) : Arranged l r := by
  classical
  let f := e.trans (Equiv.swap (e l) ⊥)
  have fl : f l = ⊥ := Equiv.swap_apply_left _ _
  let g := f.trans (Equiv.swap (f r) ⊤)
  have gr : g r = ⊤ := Equiv.swap_apply_left _ _
  have gl : g l = ⊥ := by
    by_cases he : l = r
    · have := h he
      exact f.symm.injective.subsingleton.elim _ _
    have hn : f l ≠ f r := fun htt ↦ he (f.injective htt)
    change Equiv.swap (f r) ⊤ (f l) = ⊥
    rw [Equiv.swap_apply_of_ne_of_ne hn (fun ht ↦ hn (le_antisymm
      (fl.trans_le bot_le) (le_top.trans_eq ht.symm))), fl]
  let o := LinearOrder.lift' g g.injective
  refine ⟨o, ⟨?_, ?_⟩, fun x ↦ gl.trans_le bot_le,
    fun x ↦ show g x ≤ g r from le_top.trans_eq gr.symm⟩
  · intro a b h
    obtain ⟨p, hp, hs⟩ := hn.1 (g a) (g b) h
    obtain ⟨c, rfl⟩ := g.surjective p
    exact ⟨c, hp, fun x ↦ hs (g x)⟩
  intro a b h
  obtain ⟨p, hp, hs⟩ := hn.2 (g a) (g b) h
  obtain ⟨c, rfl⟩ := g.surjective p
  exact ⟨c, hp, fun x ↦ hs (g x)⟩

open Cardinal in
private theorem arrange {A : Type*} (l r : A) (h : l = r → Subsingleton A) : Arranged l r := by
  classical
  cases finite_or_infinite A with
  | inl hf =>
    let := Fintype.ofFinite A
    have : Nonempty A := ⟨l⟩
    have : NeZero (Fintype.card A) := ⟨Fintype.card_ne_zero⟩
    exact transport (Fintype.equivFin A) (near_discrete _) l r h
  | inr hi =>
    let : LinearOrder A := linearOrderOfSTO WellOrderingRel
    let B := ℕ ⊕ₗ ((A ×ₗ ℤ) ⊕ₗ ℕᵒᵈ)
    have he : #B = #A := by
      change #(ℕ ⊕ ((A × ℤ) ⊕ ℕ)) = #A
      have ha := aleph0_le_mk A
      simp only [mk_sum, mk_prod, mk_nat, mk_int, lift_aleph0, lift_uzero,
        mul_eq_left ha ha aleph0_ne_zero, add_eq_left ha ha, add_eq_right ha ha]
    obtain ⟨e⟩ := Cardinal.eq.mp he.symm
    exact transport e (near_sum (near_discrete ℕ)
      (near_sum (near_int A) (near_discrete ℕᵒᵈ))) l r h

variable {X : Type u}

/-- Prescribed endpoints and immediate neighbours on an arbitrary set.
The endpoints may coincide only in the singleton case. -/
theorem prescribed {A : Type*} (l r : A) (h : l = r → Subsingleton A) :
    ∃ _ : LinearOrder A, (∀ x, l ≤ x) ∧ (∀ x, x ≤ r) ∧
      (∀ a b : A, a < b → ∃ p, p < b ∧ ∀ x, x < b → x ≤ p) ∧
      (∀ a b : A, a < b → ∃ p, a < p ∧ ∀ x, a < x → p ≤ x) := by
  obtain ⟨o, hn, hl, hr⟩ := arrange l r h
  exact ⟨o, hl, hr, hn⟩

private structure Cell (X : Type u) where
  region : Set X
  lo : X
  hi : X
  left : lo ∈ region
  right : hi ∈ region
  sep : lo = hi → region.Subsingleton

private theorem mark (S : Set X) (hs : S.Nonempty) (a b : X)
    (he : a ∈ S → b ∈ S → S.Subsingleton) :
    ∃ C : Cell X, C.region = S ∧ (a ∈ S → C.lo = a) ∧ (b ∈ S → C.hi = b) := by
  obtain ⟨x, hx⟩ := hs
  rcases S.subsingleton_or_nontrivial with h | h
  · exact ⟨⟨S, x, x, hx, hx, fun _ ↦ h⟩, rfl, fun ha ↦ h hx ha, fun hb ↦ h hx hb⟩
  by_cases ha : a ∈ S
  · obtain ⟨y, hy, hn⟩ := h.exists_ne a
    exact ⟨⟨S, a, y, ha, hy, fun e ↦ (hn e.symm).elim⟩, rfl, fun _ ↦ rfl,
      fun hb ↦ (h.not_subsingleton (he ha hb)).elim⟩
  by_cases hb : b ∈ S
  · obtain ⟨y, hy, hn⟩ := h.exists_ne b
    exact ⟨⟨S, y, b, hy, hb, fun e ↦ (hn e).elim⟩, rfl, fun h ↦ (ha h).elim, fun _ ↦ rfl⟩
  obtain ⟨y, hy, hn⟩ := h.exists_ne x
  exact ⟨⟨S, y, x, hy, hx, fun e ↦ (hn e).elim⟩, rfl, fun h ↦ (ha h).elim,
    fun h ↦ (hb h).elim⟩

private structure Split (P : Cell X) where
  I : Type u
  [ord : LinearOrder I]
  idx : X → I
  part : I → Cell X
  inside : ∀ i x, x ∈ (part i).region ↔ x ∈ P.region ∧ idx x = i
  low : ∀ i, idx P.lo ≤ i
  high : ∀ i, i ≤ idx P.hi
  left : (part (idx P.lo)).lo = P.lo
  right : (part (idx P.hi)).hi = P.hi
  near : Near I

attribute [local instance] Split.ord

private structure Basis (X : Type u) [TopologicalSpace X] where
  B : X → ℕ → Set X
  base : ∀ x, (𝓝 x).HasBasis (fun _ ↦ True) (B x)
  mono : ∀ x, Antitone (B x)
  eq : ∀ x y n, y ∈ B x n → B x n = B y n
  op : ∀ x n, IsOpen (B x n)

variable [TopologicalSpace X]

private theorem Basis.self (D : Basis X) (x n) : x ∈ D.B x n :=
  mem_of_mem_nhds ((D.base x).mem_of_mem trivial)

private theorem Basis.refine [T1Space X] (D : Basis X) (n : ℕ) (P : Cell X) :
    ∃ s : Split P, (IsOpen P.region → ∀ i, IsOpen (s.part i).region) ∧
      ∀ i x, x ∈ (s.part i).region → (s.part i).region ⊆ D.B x n := by
  classical
  obtain ⟨k, hkn, hsep⟩ : ∃ k ≥ n, D.B P.lo k = D.B P.hi k → P.region.Subsingleton := by
    by_cases h : P.lo = P.hi
    · exact ⟨n, le_rfl, fun _ ↦ P.sep h⟩
    obtain ⟨j, _, hj⟩ := (D.base P.lo).mem_iff.mp (isOpen_compl_singleton.mem_nhds h)
    exact ⟨max n j, le_max_left _ _, fun he ↦
      (hj (D.mono P.lo (le_max_right _ _) (he.symm ▸ D.self P.hi _)) rfl).elim⟩
  let F := (fun x ↦ D.B x k) '' P.region
  let idx (x) : F := if h : x ∈ P.region then ⟨_, x, h, rfl⟩ else ⟨_, P.lo, P.left, rfl⟩
  have idx_eq (x) (hx : x ∈ P.region) : (idx x).val = D.B x k := by simp [idx, hx]
  let S (i : F) := P.region ∩ i.val
  have he (i : F) (x) : x ∈ S i ↔ x ∈ P.region ∧ idx x = i := by
    constructor
    · rintro ⟨hx, hx'⟩
      refine ⟨hx, Subtype.ext ((idx_eq _ hx).trans ?_)⟩
      obtain ⟨y, _, hy⟩ := i.property
      change D.B y k = i.val at hy
      exact (D.eq y x k (by rw [hy]; exact hx')).symm.trans hy
    rintro ⟨hx, rfl⟩
    exact ⟨hx, (idx_eq x hx).symm ▸ D.self x _⟩
  have hn (i : F) : (S i).Nonempty := by
    obtain ⟨x, hx, hh⟩ := i.property
    exact ⟨x, hx, hh ▸ D.self x k⟩
  have hsub (h : idx P.lo = idx P.hi) : P.region.Subsingleton :=
    hsep ((idx_eq _ P.left).symm.trans ((congrArg Subtype.val h).trans (idx_eq _ P.right)))
  have hs (i) (hl : P.lo ∈ S i) (hr : P.hi ∈ S i) : (S i).Subsingleton :=
    fun _ hx _ hy ↦ hsub (((he i _).mp hl).2.trans ((he i _).mp hr).2.symm) hx.1 hy.1
  choose C hc hl hr using fun i ↦ mark _ (hn i) P.lo P.hi (hs i)
  obtain ⟨o, hlow, hhigh, hnear⟩ := prescribed (idx P.lo) (idx P.hi) fun h ↦ by
    constructor
    intro i j
    obtain ⟨x, hx⟩ := hn i
    obtain ⟨y, hy⟩ := hn j
    exact ((he i x).mp hx).2.symm.trans
      ((congrArg idx (hsub h hx.1 hy.1)).trans ((he j y).mp hy).2)
  let s : Split P := {
    I := F
    ord := o
    idx := idx
    part := C
    inside := fun i x ↦ by rw [hc, he]
    low := hlow
    high := hhigh
    left := hl _ ((he _ _).mpr ⟨P.left, rfl⟩)
    right := hr _ ((he _ _).mpr ⟨P.right, rfl⟩)
    near := hnear }
  refine ⟨s, ?_, ?_⟩
  · intro hp i
    change IsOpen (C i).region
    rw [hc]
    obtain ⟨x, _, hx⟩ := i.property
    exact hp.inter (hx ▸ D.op x k)
  intro i x hx
  change x ∈ (C i).region at hx
  change (C i).region ⊆ _
  rw [hc] at hx ⊢
  obtain ⟨y, _, hy⟩ := i.property
  change D.B y k = i.val at hy
  have hxy : x ∈ D.B y k := by rw [hy]; exact hx.2
  exact inter_subset_right.trans (by rw [← hy, D.eq y x k hxy]; exact D.mono x hkn)

private structure BallTree (D : Basis X) where
  root : Cell X
  full : root.region = univ
  step : ∀ _ : ℕ, ∀ P : Cell X, Split P
  op : ∀ n P, IsOpen P.region → ∀ i, IsOpen ((step n P).part i).region
  small : ∀ n P i x, x ∈ ((step n P).part i).region → ((step n P).part i).region ⊆ D.B x n

namespace BallTree


private def cell {D : Basis X} (T : BallTree D) : ℕ → X → Cell X
  | 0, _ => T.root
  | n+1, x => (T.step n (cell T n x)).part ((T.step n (cell T n x)).idx x)

private theorem mem {D : Basis X} (T : BallTree D) (n : ℕ) (x : X) : x ∈ (cell T n x).region := by
  induction n with
  | zero => simp [cell, T.full]
  | succ n ih => exact ((T.step _ _).inside _ _).mpr ⟨ih, rfl⟩

private theorem nesting {D : Basis X} (T : BallTree D) (x : X) :
    Antitone fun n ↦ (cell T n x).region := by
  apply antitone_nat_of_succ_le
  intro n y hy
  exact (((T.step n (cell T n x)).inside _ y).mp hy).1

private theorem same {D : Basis X} (T : BallTree D) (n : ℕ) (x y : X)
    (h : y ∈ (cell T n x).region) :
    cell T n y = cell T n x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨hy, he⟩ :=
      ((T.step n (cell T n x)).inside ((T.step n (cell T n x)).idx x) y).mp h
    rw [cell, cell, ih hy, he]

private theorem earlier {D : Basis X} (T : BallTree D) {n m : ℕ} {x y}
    (hle : n ≤ m) (he : cell T m x = cell T m y) :
    cell T n x = cell T n y :=
  same T n y x (nesting T y hle (show x ∈ (cell T m y).region from he ▸ mem T m x))

private theorem index_eq {D : Basis X} (T : BallTree D) {n : ℕ} {P : Cell X} {x y : X}
    (hx : cell T n x = P) (h : cell T (n + 1) x = cell T (n + 1) y) :
    (T.step n P).idx x = (T.step n P).idx y := by
  have hy : y ∈ (cell T (n + 1) x).region := h.symm ▸ mem T _ y
  rw [cell, hx] at hy
  exact (((T.step _ _).inside _ _).mp hy).2.symm

private def Before {D : Basis X} (T : BallTree D) (x y : X) : Prop :=
  ∃ n P, cell T n x = P ∧ cell T n y = P ∧ (T.step n P).idx x < (T.step n P).idx y

private theorem trich {D : Basis X} (T : BallTree D) [T1Space X] (x y : X)
    (h : ¬ Before T x y) (k : ¬ Before T y x) : x = y := by
  have e (n) : cell T n x = cell T n y := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have he : (T.step n (cell T n y)).idx x = (T.step n (cell T n y)).idx y :=
        le_antisymm (le_of_not_gt fun he ↦ k ⟨n, _, rfl, ih, he⟩)
          (le_of_not_gt fun he ↦ h ⟨n, _, ih, rfl, he⟩)
      rw [cell, cell, ih, he]
  by_contra hn
  obtain ⟨n, _, hs⟩ := (D.base x).mem_iff.mp (isOpen_compl_singleton.mem_nhds hn)
  have hs' : (cell T (n + 1) x).region ⊆ D.B x n :=
    T.small n _ _ x (mem T (n + 1) x)
  exact hs (hs' ((e _).symm ▸ mem T _ y)) rfl

private theorem transitive {D : Basis X} (T : BallTree D) (x y z : X)
    (h : Before T x y) (k : Before T y z) : Before T x z := by
  obtain ⟨n, P, hx, hy, h⟩ := h
  obtain ⟨m, Q, hy', hz, k⟩ := k
  rcases lt_trichotomy n m with hnm | rfl | hmn
  · have e := earlier T (Nat.succ_le_of_lt hnm) (hy'.trans hz.symm)
    exact ⟨n, P, hx, (earlier T n.le_succ e).symm.trans hy, h.trans_eq (index_eq T hy e)⟩
  · rw [← hy, hy'] at h
    exact ⟨n, Q, (hx.trans hy.symm).trans hy', hz, h.trans k⟩
  have e := earlier T (Nat.succ_le_of_lt hmn) (hx.trans hy.symm)
  have he := (earlier T m.le_succ e).trans hy'
  exact ⟨m, Q, he, hz, (index_eq T he e).trans_lt k⟩

private theorem mark_stays {D : Basis X} (T : BallTree D)
    {n : ℕ} {P : Cell X} {x : X} (hx : cell T n x = P) (m : ℕ) (hm : n ≤ m) :
    (cell T m P.lo).lo = P.lo ∧ (cell T m P.hi).hi = P.hi := by
  subst P
  induction m, hm using Nat.le_induction with
  | base =>
    rw [same T n x _ (cell T n x).left, same T n x _ (cell T n x).right]
    exact ⟨rfl, rfl⟩
  | succ m hm ih =>
    constructor
    · rw [cell]
      exact (congrArg (fun a ↦ ((T.step m (cell T m (cell T n x).lo)).part
        ((T.step m (cell T m (cell T n x).lo)).idx a)).lo) ih.1.symm).trans
          ((T.step _ _).left.trans ih.1)
    rw [cell]
    exact (congrArg (fun a ↦ ((T.step m (cell T m (cell T n x).hi)).part
      ((T.step m (cell T m (cell T n x).hi)).idx a)).hi) ih.2.symm).trans
        ((T.step _ _).right.trans ih.2)

private theorem bounds {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b)
    {n : ℕ} {P : Cell X} {x : X} (hx : cell T n x = P) : P.lo ≤ x ∧ x ≤ P.hi := by
  constructor
  · apply le_of_not_gt
    intro h
    obtain ⟨m, Q, he, he', hm⟩ := (hlt _ _).mp h
    rcases lt_or_ge m n with hmn | hmn
    · have heq : cell T n P.lo = P := by
        subst P
        exact same T _ _ _ (cell T n x).left
      exact hm.ne (index_eq T he (earlier T (Nat.succ_le_of_lt hmn) (hx.trans heq.symm)))
    have hh := (mark_stays T hx m hmn).1
    rw [he'] at hh
    exact hm.not_ge ((congrArg (T.step m Q).idx hh.symm).trans_le ((T.step m Q).low _))
  apply le_of_not_gt
  intro h
  obtain ⟨m, Q, he, he', hm⟩ := (hlt _ _).mp h
  rcases lt_or_ge m n with hmn | hmn
  · have heq : cell T n P.hi = P := by
      subst P
      exact same T _ _ _ (cell T n x).right
    exact hm.ne (index_eq T he (earlier T (Nat.succ_le_of_lt hmn) (heq.trans hx.symm)))
  have hh := (mark_stays T hx m hmn).2
  rw [he] at hh
  exact hm.not_ge (((T.step m Q).high _).trans_eq (congrArg (T.step m Q).idx hh))

private theorem cell_open {D : Basis X} (T : BallTree D) (n : ℕ) (x : X) :
    IsOpen (cell T n x).region := by
  induction n with
  | zero => simp [cell, T.full]
  | succ n ih => exact T.op _ _ ih _

private theorem rays {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b) :
    ‹TopologicalSpace X› ≤ Preorder.topology X := by
  apply le_generateFrom_iff_subset_isOpen.mpr
  rintro _ ⟨x, rfl | rfl⟩
  · apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    obtain ⟨n, P, hx, hy, he⟩ := (hlt x y).mp hy
    refine ⟨_, ?_, cell_open T (n + 1) y, mem T _ _⟩
    intro z hz
    have h := (same T _ _ _ hz).symm
    exact (hlt x z).mpr ⟨n, P, hx, (earlier T n.le_succ h).symm.trans hy,
      he.trans_eq (index_eq T hy h)⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  obtain ⟨n, P, hy, hx, he⟩ := (hlt y x).mp hy
  refine ⟨_, ?_, cell_open T (n + 1) y, mem T _ _⟩
  intro z hz
  have h := same T _ _ _ hz
  have hz' := (earlier T n.le_succ h).trans hy
  exact (hlt z x).mpr ⟨n, P, hz', hx, (index_eq T hz' h).trans_lt he⟩

private theorem cuts {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b)
    {n : ℕ} {P : Cell X} {x : X} (hx : cell T n x = P)
    (i : (T.step n P).I) (y : X) (hy : cell T n y = P) :
    (((T.step n P).part i).hi < y ↔ i < (T.step n P).idx y) ∧
    (y < ((T.step n P).part i).lo ↔ (T.step n P).idx y < i) := by
  let s := T.step n P
  let C := s.part i
  have sub {z} (hz : z ∈ C.region) : cell T n z = P ∧ s.idx z = i := by
    obtain ⟨hz, he⟩ := (s.inside i z).mp hz
    exact ⟨(same T n x z (hx.symm ▸ hz)).trans hx, he⟩
  obtain ⟨ha, hai⟩ := sub C.left
  obtain ⟨hb, hbi⟩ := sub C.right
  have same_bounds (h : s.idx y = i) : C.lo ≤ y ∧ y ≤ C.hi :=
    bounds T hlt (n := n+1) (by rw [cell, hy]; exact congrArg s.part h)
  change (C.hi < y ↔ i < s.idx y) ∧ (y < C.lo ↔ s.idx y < i)
  constructor
  · constructor
    · intro h
      rcases lt_trichotomy i (s.idx y) with he | he | he
      · exact he
      · exact (h.not_ge (same_bounds he.symm).2).elim
      exact (h.not_gt ((hlt _ _).mpr ⟨n, P, hy, hb, he.trans_eq hbi.symm⟩)).elim
    exact fun h ↦ (hlt _ _).mpr ⟨n, P, hb, hy, hbi.trans_lt h⟩
  constructor
  · intro h
    rcases lt_trichotomy (s.idx y) i with he | he | he
    · exact he
    · exact (h.not_ge (same_bounds he).1).elim
    exact (h.not_gt ((hlt _ _).mpr ⟨n, P, ha, hy, hai.trans_lt he⟩)).elim
  exact fun h ↦ (hlt _ _).mpr ⟨n, P, hy, ha, h.trans_eq hai.symm⟩

private theorem order_open {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b) (n : ℕ) (x : X) :
    IsOpen[Preorder.topology X] (cell T n x).region := by
  induction n with
  | zero =>
    rw [cell, T.full]
    exact @isOpen_univ X (Preorder.topology X)
  | succ n ih =>
    let P := cell T n x
    let s := T.step n P
    let i := s.idx x
    have hx : cell T n x = P := rfl
    obtain ⟨U, hu, hl⟩ : ∃ U : Set X, IsOpen[Preorder.topology X] U ∧
        ∀ y, cell T n y = P → (y ∈ U ↔ i ≤ s.idx y) := by
      by_cases h : ∃ j, j < i
      · obtain ⟨j, hj⟩ := h
        obtain ⟨k, hk, hp⟩ := s.near.1 j i hj
        refine ⟨Ioi (s.part k).hi, isOpen_generateFrom_of_mem ⟨_, Or.inl rfl⟩, fun y hy ↦ ?_⟩
        exact ((cuts T hlt hx k y hy).1).trans
          ⟨fun h ↦ le_of_not_gt fun e ↦ h.not_ge (hp _ e), fun h ↦ hk.trans_le h⟩
      exact ⟨univ, @isOpen_univ X (Preorder.topology X), fun y _ ↦
        iff_of_true trivial (le_of_not_gt fun he ↦ h ⟨_, he⟩)⟩
    obtain ⟨V, hv, hr⟩ : ∃ V : Set X, IsOpen[Preorder.topology X] V ∧
        ∀ y, cell T n y = P → (y ∈ V ↔ s.idx y ≤ i) := by
      by_cases h : ∃ j, i < j
      · obtain ⟨j, hj⟩ := h
        obtain ⟨k, hk, hp⟩ := s.near.2 i j hj
        refine ⟨Iio (s.part k).lo, isOpen_generateFrom_of_mem ⟨_, Or.inr rfl⟩, fun y hy ↦ ?_⟩
        exact ((cuts T hlt hx k y hy).2).trans
          ⟨fun h ↦ le_of_not_gt fun e ↦ h.not_ge (hp _ e), fun h ↦ h.trans_lt hk⟩
      exact ⟨univ, @isOpen_univ X (Preorder.topology X), fun y _ ↦
        iff_of_true trivial (le_of_not_gt fun he ↦ h ⟨_, he⟩)⟩
    have he : (cell T (n + 1) x).region = P.region ∩ (U ∩ V) := by
      ext y
      change y ∈ (s.part i).region ↔ y ∈ P.region ∧ y ∈ U ∧ y ∈ V
      rw [s.inside]
      refine and_congr_right fun hy ↦ ?_
      have hy' : cell T n y = P := same T n x y hy
      rw [hl y hy', hr y hy']
      exact ⟨fun h ↦ ⟨h.ge, h.le⟩, fun h ↦ le_antisymm h.2 h.1⟩
    rw [he]
    exact (Preorder.topology X).isOpen_inter _ _ ih
      ((Preorder.topology X).isOpen_inter _ _ hu hv)

private theorem order [T1Space X] {D : Basis X} (T : BallTree D) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  have : IsStrictTotalOrder X (Before T) := {
    irrefl := by
      rintro _ ⟨_, _, _, _, h⟩
      exact lt_irrefl _ h
    trans := transitive T
    trichotomous := trich T }
  let ord := linearOrderOfSTO (Before T)
  have hlt : ∀ a b, a < b ↔ Before T a b := fun _ _ ↦ Iff.rfl
  refine ⟨ord, ⟨le_antisymm (rays T hlt) ?_⟩⟩
  intro W hw
  rw [@isOpen_iff_forall_mem_open X (Preorder.topology X)]
  intro x hx
  obtain ⟨n, _, hs⟩ := (D.base x).mem_iff.mp (hw.mem_nhds hx)
  exact ⟨_, (T.small n _ _ x (mem T (n + 1) x)).trans hs,
    order_open T hlt (n + 1) x, mem T (n + 1) x⟩

end BallTree

/-- Every ultrametrizable space admits a linear order inducing the given topology. -/
theorem linearlyOrderable [UltrametrizableSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    let o : LinearOrder X := linearOrderOfSTO WellOrderingRel
    exact ⟨o, ⟨Subsingleton.elim _ _⟩⟩
  | inr hn =>
    have : MetrizableSpace X := metrizable_of_ultrametrizable
    obtain ⟨B, hb, hm, he, ho⟩ := UltrametrizableSpace.ballBasis (X := X)
    let D : Basis X := ⟨B, hb, hm, he, ho⟩
    obtain ⟨x⟩ := hn
    obtain ⟨P, hp⟩ : ∃ P : Cell X, P.region = univ := by
      rcases (univ : Set X).subsingleton_or_nontrivial with h | ⟨a, ha, b, hb, h⟩
      · exact ⟨⟨univ, x, x, trivial, trivial, fun _ ↦ h⟩, rfl⟩
      exact ⟨⟨univ, a, b, ha, hb, fun e ↦ (h e).elim⟩, rfl⟩
    choose step op small using D.refine
    exact BallTree.order (D := D) ⟨P, hp, step, op, small⟩

end TopologyByExample.UltraOrder

end
end _Consolidated_013
