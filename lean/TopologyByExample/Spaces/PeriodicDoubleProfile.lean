/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PeriodicDouble
public import TopologyByExample.Theorems.DoubleAspherical
public import TopologyByExample.Theorems.ProjectionEuler
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Spaces.DyadicSubgroup
import TopologyByExample.Spaces.HigmanDismantling
import TopologyByExample.Spaces.TowerEulerTransfer
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.DoubleGenerators
import TopologyByExample.Theorems.DoubleGroup
import TopologyByExample.Theorems.DoubleHomology
import TopologyByExample.Theorems.HomotopyMore
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.SparseTwin031

/-!
# A periodic double of Higman's group

Take two copies of the product of the opposite four-block order with the Khalimsky line and
join them along the infinite cyclic cover of a Baumslag–Solitar block. The integers act with
finitely many orbits, and every point has a neighbourhood consisting of points on at most three
consecutive levels. The space is therefore countable, locally finite and finite-dimensional.

The fundamental group is the double of Higman's group along a dyadic subgroup, so it is
finitely generated and torsion-free. The homology of the covering appears shifted up by a
degree. In particular the second homology group is not finitely generated, but the rational
homology is that of a two-sphere.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set Topology

namespace TopologyByExample.PeriodicDouble

open FinitePoset FinitePoset.HigmanAspherical GroupTheory CWComplexes IndependentProjection

/-- Two copies of the product joined along the covering of the block. -/
abbrev Space : Type := OpenDouble.Space attach

/-! ### Homotopy and homology -/

private theorem base_contractible : ContractibleSpace KhalimskyLine := HomotopyMore.khalimsky

private theorem base_path : PathConnectedSpace Base := by
  have := base_contractible
  infer_instance

private theorem base_asph : AsphericalSpace Base := by
  have := base_contractible
  exact asphericalSpace_of_homotopyEquiv
    (prodHomotopyEquivOfContractibleRight (X := hopCode.Space) (Y := KhalimskyLine))

private theorem base_acyclic : AcyclicSpace Base := by
  have := base_contractible
  exact (acyclicSpace_iff_of_homotopyEquiv
    (prodHomotopyEquivOfContractibleRight (X := hopCode.Space) (Y := KhalimskyLine))).mpr
      hop_acyclic

private theorem base_group (z : Base) :
    Nonempty (HigmanGroup ≃* FundamentalGroup Base z) := by
  have := base_contractible
  let e := prodHomotopyEquivOfContractibleRight (X := hopCode.Space) (Y := KhalimskyLine)
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  let F : FundamentalGroup Base z ≃* FundamentalGroup hopCode.Space (e z) :=
    E.fullyFaithfulFunctor.mulEquivEnd (FundamentalGroupoid.mk z)
  exact ⟨(hopPi1 (e z)).symm.trans F.symm⟩

private theorem base_local : LocalHomotopy.LocalContractible Base :=
  LocalHomotopy.local_of_alexandrov

private theorem cover_local : LocalHomotopy.LocalContractible PeriodicBlock.Space :=
  LocalHomotopy.local_of_alexandrov

attribute [local instance] base_path base_asph base_acyclic

instance pathConnected : PathConnectedSpace Space := OpenDouble.pathConnected attach

theorem nonempty : Nonempty Space := pathConnected.nonempty

theorem aspherical : AsphericalSpace Space :=
  OpenDouble.aspherical attach base_local cover_local attach_injective

/-- The labelled order covers the block, the attaching map is injective on fundamental groups,
and the group of the double is the resulting amalgam. -/
theorem group_amalgam (t : PeriodicBlock.Space) :
    IsCoveringMap (EdgePath.LabelledCover.projMap PeriodicBlock.cocycle) ∧
      Injective (FundamentalGroup.map attach t) ∧
      Nonempty (FundamentalGroup Space (OpenDouble.bridge attach t) ≃*
        Monoid.PushoutI (fun _ : Bool ↦ FundamentalGroup.map attach t)) :=
  ⟨EdgePath.LabelledCover.isCoveringMap _, attach_injective t,
    OpenDouble.fundamentalGroup attach base_local cover_local t⟩

private theorem group_properties :
    FinitelyGeneratedFundamentalGroupSpace Space ∧ TorsionFreeFundamentalGroupSpace Space := by
  obtain ⟨e⟩ := base_group (attach PeriodicBlock.point)
  have := DyadicDouble.fg
  have : Group.FG (FundamentalGroup Base (attach PeriodicBlock.point)) :=
    Group.fg_of_surjective (f := e.toMonoidHom) e.surjective
  have : IsMulTorsionFree (FundamentalGroup Base (attach PeriodicBlock.point)) :=
    e.symm.injective.isMulTorsionFree e.symm.toMonoidHom
  exact OpenDouble.of_amalgam _ (attach_injective PeriodicBlock.point) _
    (group_amalgam PeriodicBlock.point).2.2.some

theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  group_properties.1

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace Space :=
  group_properties.2

theorem trivialFirst : TrivialFirstHomologySpace Space := OpenDouble.trivialFirst attach

private theorem cover_tf : TorsionFreeHomologySpace PeriodicBlock.Space := by
  refine ⟨fun n x k hk h ↦ ?_⟩
  obtain ⟨e⟩ := PeriodicBlock.tower n
  apply e.injective
  rw [map_zero]
  exact CircleTower.torsionFree.out _ _ k hk (by rw [← map_nsmul, h, map_zero])

private theorem cover_infinite : ¬ FinitelyGeneratedHomologySpace PeriodicBlock.Space := by
  intro h
  obtain ⟨N, hN⟩ := h.bounded
  refine CircleTower.infinite ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (PeriodicBlock.tower n).some.symm.injective.subsingleton
  · have := h.fg n
    exact Module.Finite.equiv (PeriodicBlock.tower n).some

theorem torsionFreeHomology : TorsionFreeHomologySpace Space :=
  OpenDouble.torsionFreeHomology attach (hy := cover_tf)

theorem not_finitelyGeneratedHomology : ¬ FinitelyGeneratedHomologySpace Space :=
  OpenDouble.not_fgHomology attach cover_infinite

/-- All homology in degrees at least two comes from the circle tower. -/
theorem shifted (n : ℕ) (hn : 1 ≤ n) :
    Nonempty (SingularHomology ℤ Space (n + 1) ≃ₗ[ℤ] SingularHomology ℤ CircleTower.Space n) :=
  ⟨(OpenDouble.homologyShift attach ℤ base_acyclic.vanish n hn).trans
    (PeriodicBlock.tower n).some⟩

/-- The rational Betti numbers are those of a two-sphere. -/
theorem euler : HasEuler Space 2 := by
  have hq : RationallyAcyclicSpace Base := acyclic_rationallyAcyclic
  let e₀ := pathConnectedSingularHomologyZeroEquiv (X := Space) ℚ
  have h₁ := OpenDouble.first_subsingleton attach ℚ (hq.vanish 1 le_rfl)
  obtain ⟨e⟩ := CircleTower.rational_one (PeriodicBlock.tower 1)
  let e₂ := (OpenDouble.homologyShift attach ℚ hq.vanish 1 le_rfl).trans e
  have hv (n : ℕ) (hn : 3 ≤ n) : Subsingleton (SingularHomology ℚ Space n) := by
    obtain _ | _ | k := n
    · omega
    · omega
    obtain ⟨a⟩ := PeriodicBlock.tower (k + 1)
    have := CircleTower.vanish ℚ (k + 1) (by omega)
    exact ((OpenDouble.homologyShift attach ℚ hq.vanish (k + 1) (Nat.succ_pos k)).trans
      (rationalHomologyEquivOfIntegral k a)).injective.subsingleton
  refine ⟨3, hv, ?_, ?_⟩
  · rintro (_ | _ | _ | n)
    · exact Module.Finite.equiv e₀.symm
    · change Subsingleton (SingularHomology ℚ Space 1) at h₁
      infer_instance
    · exact Module.Finite.equiv e₂.symm
    · have := hv (n + 3) (by omega)
      infer_instance
  · change Subsingleton (SingularHomology ℚ Space 1) at h₁
    norm_num [Finset.sum_range_succ, e₀.finrank_eq, e₂.finrank_eq,
      Module.finrank_self, Module.finrank_zero_of_subsingleton]

theorem finiteRational : FiniteRationalHomology Space := exists_hasEuler_iff.mp ⟨2, euler⟩

theorem not_eulerZero : ¬ EulerCharacteristicZeroSpace Space :=
  fun h ↦ (by decide : (2 : ℤ) ≠ 0) (euler.unique (hasEuler_zero_iff.mpr h))

/-! ### Levels -/

/-- The level of a point, read off the Khalimsky line. -/
def level : Space → ℤ
  | ⟨.inl (_, x)⟩ => x.2.toInt
  | ⟨.inr t⟩ => (position t).toInt

/-- The part of a point other than its level. -/
def tag : Space → (Bool × hopCode.Space) ⊕ PeriodicBlock.Block
  | ⟨.inl (i, x)⟩ => .inl (i, x.1)
  | ⟨.inr t⟩ => .inr t.proj

theorem level_tag_injective : Injective fun z ↦ (level z, tag z) := by
  rintro ⟨⟨i, q, k⟩ | ⟨x, a⟩⟩ ⟨⟨j, r, l⟩ | ⟨y, b⟩⟩ h
  · simp only [level, tag, Prod.mk.injEq, Sum.inl.injEq] at h
    obtain ⟨h, rfl, rfl⟩ := h
    obtain rfl : k = l := KhalimskyLine.ext h
    rfl
  · simp [tag] at h
  · simp [tag] at h
  · obtain rfl : x = y := Sum.inr.inj (congrArg Prod.snd h)
    have hl : (position ⟨x, a⟩).toInt = (position ⟨x, b⟩).toInt := congrArg Prod.fst h
    simp only [position, add_left_inj] at hl
    obtain rfl : a = b := Multiplicative.toAdd.injective (by omega)
    rfl

/-- The least open set containing a point. -/
def least : Space → Set Space
  | ⟨.inl (i, x)⟩ => {z | match z with
      | ⟨.inl (j, y)⟩ => i = j ∧ x ≤ y
      | ⟨.inr t⟩ => x ≤ attach t}
  | ⟨.inr t⟩ => {z | match z with
      | ⟨.inl _⟩ => False
      | ⟨.inr u⟩ => t ≤ u}

theorem isOpen_least (z : Space) : IsOpen (least z) := by
  rcases z with ⟨⟨i, x⟩ | t⟩
  · refine (OpenDouble.isOpen_iff attach).mpr ⟨fun j ↦ ?_, ?_, fun j t h ↦ h.2⟩
    · by_cases h : i = j
      · exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
          fun a b hab ha ↦ ⟨h, ha.2.trans hab⟩)
      · convert isOpen_empty
        exact eq_empty_of_forall_notMem fun y hy ↦ h hy.1
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦
        le_trans ha (Topology.IsUpperSet.monotone_iff_continuous.mpr attach.continuous hab)
  · refine (OpenDouble.isOpen_iff attach).mpr ⟨fun _ ↦ ?_, ?_, fun _ _ h ↦ h.elim⟩
    · exact isOpen_empty
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦ le_trans ha hab

theorem mem_least (z : Space) : z ∈ least z := by
  rcases z with ⟨⟨i, x⟩ | t⟩
  · exact ⟨rfl, le_rfl⟩
  · exact le_refl t

private theorem close {k l : KhalimskyLine} (h : k ≤ l) : |l.toInt - k.toInt| ≤ 1 := by
  rw [KhalimskyLine.le_def] at h
  rw [abs_le]
  omega

theorem level_close {z w : Space} (h : w ∈ least z) : |level w - level z| ≤ 1 := by
  rcases z with ⟨⟨i, x⟩ | t⟩ <;> rcases w with ⟨⟨j, y⟩ | u⟩
  · exact close h.2.2
  · exact close (show x ≤ attach u from h).2
  · exact h.elim
  · exact close (position_mono h)

theorem countable : Countable Space := level_tag_injective.countable

/-- The number of points on three consecutive levels is bounded. -/
private theorem slab (m : ℤ) : {z : Space | |level z - m| ≤ 1}.Finite ∧
    {z : Space | |level z - m| ≤ 1}.ncard ≤
      (Icc (-1 : ℤ) 1 ×ˢ (univ : Set ((Bool × hopCode.Space) ⊕ PeriodicBlock.Block))).ncard := by
  let g : Space → ℤ × ((Bool × hopCode.Space) ⊕ PeriodicBlock.Block) := fun z ↦ (level z - m, tag z)
  have hg : Injective g := fun a b h ↦ level_tag_injective (by
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    exact Prod.ext (by change level a - m = level b - m at h1; exact sub_left_injective h1) h2)
  have hf : (Icc (-1 : ℤ) 1 ×ˢ
      (univ : Set ((Bool × hopCode.Space) ⊕ PeriodicBlock.Block))).Finite :=
    (finite_Icc _ _).prod finite_univ
  have hm : MapsTo g {z : Space | |level z - m| ≤ 1} (Icc (-1 : ℤ) 1 ×ˢ univ) :=
    fun z hz ↦ ⟨abs_le.mp hz, trivial⟩
  exact ⟨Finite.of_injOn hm hg.injOn hf, ncard_le_ncard_of_injOn g hm hg.injOn hf⟩

theorem locallyFinite : LocallyFiniteSpace Space :=
  ⟨fun z ↦ ⟨least z, (isOpen_least z).mem_nhds (mem_least z),
    (slab (level z)).1.subset fun _ h ↦ level_close h⟩⟩

theorem t0 : T0Space Space := by
  refine t0Space_iff_not_inseparable _ |>.mpr fun z w hne h ↦ hne ?_
  have hz : w ∈ least z := (h.mem_open_iff (isOpen_least z)).mp (mem_least z)
  have hw : z ∈ least w := (h.mem_open_iff (isOpen_least w)).mpr (mem_least w)
  rcases z with ⟨⟨i, x⟩ | t⟩ <;> rcases w with ⟨⟨j, y⟩ | u⟩
  · obtain rfl : i = j := hz.1
    obtain rfl : x = y := le_antisymm hz.2 hw.2
    rfl
  · exact hw.elim
  · exact hz.elim
  · obtain rfl : t = u := le_antisymm hz hw
    rfl

theorem finiteDimensional : FiniteDimensionalSpace Space := by
  refine ⟨(Icc (-1 : ℤ) 1 ×ˢ
    (univ : Set ((Bool × hopCode.Space) ⊕ PeriodicBlock.Block))).ncard, fun m U hu hc ↦ ?_⟩
  choose f hf using fun x ↦ mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hc]; trivial)
  refine ⟨fun i ↦ U i ∩ ⋃ x, ⋃ _ : f x = i, least x,
    fun i ↦ (hu i).inter (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_least _),
    fun _ ↦ inter_subset_left, eq_univ_of_forall fun x ↦
      mem_iUnion.mpr ⟨f x, hf x, mem_iUnion₂.mpr ⟨x, rfl, mem_least x⟩⟩, fun y ↦ ?_⟩
  obtain ⟨hy, hn⟩ := slab (level y)
  refine ((ncard_le_ncard ?_ (hy.image f)).trans ((ncard_image_le hy).trans hn)).trans
    (Nat.le_succ _)
  intro i hi
  obtain ⟨x, he, hx⟩ := mem_iUnion₂.mp hi.2
  exact ⟨x, by rw [mem_ofPred_eq, abs_sub_comm]; exact level_close hx, he⟩

/-- Intersecting a cover with least neighbourhoods gives a point-finite refinement. -/
theorem metacompact : MetacompactSpace Space := by
  refine ⟨fun U hu hc ↦ ?_⟩
  choose f hf hx using fun x ↦ mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
  let V (x : Space) := f x ∩ least x
  refine ⟨range V, forall_mem_range.mpr fun x ↦ (hu _ (hf x)).inter (isOpen_least x), ?_, ?_, ?_⟩
  · rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hx x, mem_least x⟩
  · intro y
    refine (((slab (level y)).1.image V).preimage
      (f := (Subtype.val : range V → Set Space)) Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, x, rfl⟩ hy
    exact ⟨x, by rw [mem_ofPred_eq, abs_sub_comm]; exact level_close hy.2, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨f x, hf x, inter_subset_left⟩

/-! ### The action of the integers -/

private def lineShift (n : ℤ) (k : KhalimskyLine) : KhalimskyLine := ⟨k.toInt + 2 * n⟩

private def coverShift (n : ℤ) (t : PeriodicBlock.Space) : PeriodicBlock.Space :=
  ⟨t.proj, .ofAdd n * t.coord⟩

private def shift (n : ℤ) : Space → Space
  | ⟨.inl (i, x)⟩ => ⟨.inl (i, x.1, lineShift n x.2)⟩
  | ⟨.inr t⟩ => ⟨.inr (coverShift n t)⟩

private theorem line_continuous (n : ℤ) : Continuous (lineShift n) :=
  Topology.IsUpperSet.monotone_iff_continuous.mp fun a b h ↦ by
    rw [KhalimskyLine.le_def] at h ⊢
    simp only [lineShift]
    omega

private theorem cover_continuous (n : ℤ) : Continuous (coverShift n) :=
  Topology.IsUpperSet.monotone_iff_continuous.mp fun a b h ↦ by
    have h := (EdgePath.LabelledCover.le_iff _ a b).mp h
    exact (EdgePath.LabelledCover.le_iff _ _ _).mpr ⟨h.1, (mul_assoc _ _ _).trans (congrArg _ h.2)⟩

private theorem attach_shift (n : ℤ) (t : PeriodicBlock.Space) :
    attach (coverShift n t) = ((attach t).1, lineShift n (attach t).2) := by
  refine Prod.ext rfl (KhalimskyLine.ext ?_)
  change (position (coverShift n t)).toInt = (position t).toInt + 2 * n
  by_cases h : Low t.proj <;> simp [position, coverShift, h] <;> ring

private theorem shift_continuous (n : ℤ) : Continuous (shift n) := by
  refine continuous_def.mpr fun U h ↦ (OpenDouble.isOpen_iff attach).mpr
    ⟨fun i ↦ ?_, ?_, fun i t ht ↦ ?_⟩
  · exact (h.1 i).preimage (continuous_id.prodMap (line_continuous n))
  · exact h.2.1.preimage (cover_continuous n)
  · apply h.2.2 i (coverShift n t)
    rw [attach_shift]
    exact ht

private theorem shift_shift (n : ℤ) (z : Space) : shift (-n) (shift n z) = z := by
  rcases z with ⟨⟨i, q, k⟩ | ⟨x, a⟩⟩
  · simp [shift, lineShift]
  · simp [shift, coverShift]

private def translate (n : ℤ) : Space ≃ₜ Space where
  toFun := shift n
  invFun := shift (-n)
  left_inv := shift_shift n
  right_inv z := by simpa using shift_shift (-n) z
  continuous_toFun := shift_continuous n
  continuous_invFun := shift_continuous (-n)

/-- The points on three consecutive levels meet every orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := by
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨_, (slab 0).1, fun z ↦ ?_⟩
  have hl (n : ℤ) : level (shift n z) = level z + 2 * n := by
    rcases z with ⟨⟨i, q, k⟩ | t⟩
    · rfl
    · exact congrArg (fun x : Base ↦ x.2.toInt) (attach_shift n t)
  refine ⟨translate (-(level z / 2)) z, ?_, translate (level z / 2), ?_⟩
  · change |level (shift _ z) - 0| ≤ 1
    rw [hl, abs_le]
    omega
  · have h := shift_shift (-(level z / 2)) z
    rwa [neg_neg] at h

end TopologyByExample.PeriodicDouble
