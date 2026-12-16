/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Order.WellFoundedSet
public import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
import all TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CoSober.Bundle01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle06
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Bundle01
public import TopologyByExample.Spaces.CompleteQBranchingTree.Bundle01
public import TopologyByExample.Spaces.DomainTheory.Bundle02
public import TopologyByExample.Spaces.General.Bundle10
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.GroupsAndActions.Bundle04
public import TopologyByExample.Spaces.GroupsAndActions.Bundle07
public import TopologyByExample.Spaces.Kulesza.Bundle01
public import TopologyByExample.Spaces.MooreLSpace.Bundle01
public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle07
public import TopologyByExample.Spaces.RealAndMetric.Bundle10
import all TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Spaces.SetTheoretic.Bundle06
public import TopologyByExample.Spaces.VanMillPolBaire.Bundle01
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.DomainTheory.Bundle02
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle21
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle06
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle13
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.General.Bundle26`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.AntipodalSequences
section _Consolidated_001

/-!
# Nonzero real sequences modulo sign

The punctured product of countably many real lines contracts by shifting to the right
and then interpolating to the first basis vector. The sign action makes the projection
to its orbit space a double covering, giving an aspherical space with fundamental
group of order two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.AntipodalSequences

/-- The punctured space of real sequences, with the product subspace topology. -/
abbrev Punctured := {v : ℕ → ℝ // v ≠ 0}

private def shift (v : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 => v n

private theorem continuous_shift : Continuous shift := by
  apply continuous_pi
  rintro (_ | n)
  · exact continuous_const
  · exact continuous_apply n

private theorem shift_ne (v : Punctured) : shift v.val ≠ 0 := by
  intro he
  exact v.property (funext fun n ↦ congrFun he (n + 1))

private def first : Punctured :=
  ⟨fun i ↦ if i = 0 then 1 else 0, fun h ↦ by simpa using congrFun h 0⟩

/-- The first basis vector is a nonzero sequence. -/
theorem punctured_nonempty : Nonempty Punctured := ⟨first⟩

private theorem toShift_ne (t : I) (v : Punctured) :
    (1 - t.val) • v.val + t.val • shift v.val ≠ 0 := by
  by_cases h : t.val = 1
  · simpa [h] using shift_ne v
  have hn : (1 - t.val) ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  intro he
  apply v.property
  funext n
  induction n with
  | zero => simpa [shift, hn] using congrFun he 0
  | succ n ih =>
    change v.val n = 0 at ih
    simpa [shift, hn, ih] using congrFun he (n + 1)

private theorem toFirst_ne (t : I) (v : Punctured) :
    (1 - t.val) • shift v.val + t.val • first.val ≠ 0 := by
  by_cases h : t.val = 0
  · simpa [h] using shift_ne v
  intro he
  exact h (by simpa [shift, first] using congrFun he 0)

/-- The shift allows a contraction of the punctured product through nonzero sequences. -/
theorem punctured_contractible : ContractibleSpace Punctured := by
  let S : C(Punctured, Punctured) :=
    ⟨fun v ↦ ⟨shift v.val, shift_ne v⟩, (continuous_shift.comp continuous_subtypeVal).subtype_mk _⟩
  let H : (ContinuousMap.id Punctured).Homotopy S := {
    toFun := fun z ↦ ⟨_, toShift_ne z.1 z.2⟩
    continuous_toFun := by
      apply Continuous.subtype_mk
      have := continuous_shift
      fun_prop
    map_zero_left := fun v ↦ Subtype.ext (by simp)
    map_one_left := fun v ↦ Subtype.ext (by simp [S])
  }
  let K : S.Homotopy (ContinuousMap.const Punctured first) := {
    toFun := fun z ↦ ⟨_, toFirst_ne z.1 z.2⟩
    continuous_toFun := by
      apply Continuous.subtype_mk
      have := continuous_shift
      fun_prop
    map_zero_left := fun v ↦ Subtype.ext (by simp [S])
    map_one_left := fun v ↦ Subtype.ext (by simp)
  }
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨first, ⟨H.trans K⟩⟩

/-- The antipode of a nonzero real sequence. -/
def opposite (v : Punctured) : Punctured := ⟨-v.val, neg_ne_zero.mpr v.property⟩

private theorem continuous_opposite : Continuous opposite :=
  continuous_subtypeVal.neg.subtype_mk _

private theorem opposite_opposite (v : Punctured) : opposite (opposite v) = v :=
  Subtype.ext (neg_neg _)

private theorem sign_cases (g : Multiplicative (ZMod 2)) :
    g = 1 ∨ g = Multiplicative.ofAdd (1 : ZMod 2) := by
  exact (zmod2_eq_zero_or_one g.toAdd).imp (fun h ↦ Multiplicative.toAdd.injective h)
    (fun h ↦ Multiplicative.toAdd.injective h)

/-- The order-two action generated by simultaneous sign reversal. -/
scoped instance signAction : MulAction (Multiplicative (ZMod 2)) Punctured where
  smul g v := if g.toAdd = 0 then v else opposite v
  one_smul v := ite_eq_left rfl
  mul_smul g h v := by
    change (if (g * h).toAdd = 0 then v else opposite v) =
      (if g.toAdd = 0 then (if h.toAdd = 0 then v else opposite v)
        else opposite (if h.toAdd = 0 then v else opposite v))
    rcases sign_cases g with rfl | rfl <;> rcases sign_cases h with rfl | rfl <;>
      simp [opposite_opposite, show (1 : ZMod 2) + 1 = 0 by decide]

/-- Real sequences other than zero modulo simultaneous reversal of all signs. -/
abbrev Space := Quotient (MulAction.orbitRel (Multiplicative (ZMod 2)) Punctured)

/-- Send a nonzero sequence to its unordered antipodal pair. -/
def project : Punctured → Space := Quotient.mk _

/-- The sign quotient has exactly the indicated fibres. -/
theorem project_eq_iff {x y : Punctured} :
    project x = project y ↔ x = y ∨ x = opposite y := by
  unfold project
  rw [Quotient.eq'']
  change x ∈ MulAction.orbit (Multiplicative (ZMod 2)) y ↔ _
  constructor
  · rintro ⟨g, hg⟩
    rcases sign_cases g with rfl | rfl
    · exact Or.inl (hg.symm.trans (one_smul _ _))
    · exact Or.inr (hg.symm.trans (ite_eq_right one_ne_zero))
  · rintro (rfl | rfl)
    · exact ⟨1, one_smul _ _⟩
    · exact ⟨Multiplicative.ofAdd (1 : ZMod 2), ite_eq_right one_ne_zero⟩

/-- The two sign choices form a covering, locally separated by any nonzero coordinate. -/
theorem quotient_covering : IsQuotientCoveringMap project (Multiplicative (ZMod 2)) where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    rcases sign_cases g with rfl | rfl
    · simp only [one_smul]
      exact continuous_id
    · change Continuous (fun v ↦ if (1 : ZMod 2) = 0 then v else opposite v)
      simpa using continuous_opposite
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint e := by
    obtain ⟨n, hn⟩ := Function.ne_iff.mp e.property
    change e.val n ≠ 0 at hn
    let A : Set Punctured := {x | 0 < x.val n * e.val n}
    have ho : IsOpen A := isOpen_lt continuous_const
      (((continuous_apply n).comp continuous_subtypeVal).mul continuous_const)
    refine ⟨A, ho.mem_nhds (mul_self_pos.mpr hn), fun g h ↦ ?_⟩
    rcases sign_cases g with rfl | rfl
    · rfl
    · obtain ⟨_, ⟨x, hx, rfl⟩, hy⟩ := h
      change 0 < x.val n * e.val n at hx
      change 0 < (if (1 : ZMod 2) = 0 then x else opposite x).val n * e.val n at hy
      simp only [one_ne_zero, ↓reduceIte, opposite, Pi.neg_apply, neg_mul] at hy
      exact False.elim ((neg_neg_of_pos hx).not_ge hy.le)

/-- An antipodal pair exists. -/
theorem nonempty : Nonempty Space := ⟨project first⟩

/-- The first two basis vectors give distinct antipodal pairs. -/
theorem nontrivial : Nontrivial Space := by
  let second : Punctured := ⟨shift first.val, shift_ne first⟩
  refine ⟨⟨project first, project second, fun h ↦ ?_⟩⟩
  rcases project_eq_iff.mp h with he | he <;>
    simpa [first, second, shift, opposite] using congrFun (congrArg Subtype.val he) 0

/-- There are at least two nonzero sequences. -/
theorem punctured_nontrivial : Nontrivial Punctured := by
  have := nontrivial
  exact quotient_covering.surjective.nontrivial

private theorem pathConnected : PathConnectedSpace Space := by
  have := punctured_contractible
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- The space of antipodal pairs is path connected. -/
theorem path_connected : PathPreconnectedSpace Space :=
  ⟨pathConnected.joined⟩

/-- The orbit relation is closed, so the open quotient is Hausdorff. -/
theorem hausdorff : T2Space Space := by
  apply (t2Space_iff_of_isOpenQuotientMap quotient_covering.isOpenQuotientMap).mpr
  simp only [project_eq_iff]
  exact (isClosed_eq continuous_fst continuous_snd).union
    (isClosed_eq continuous_fst (continuous_opposite.comp continuous_snd))

private theorem polish : PolishSpace Punctured := by
  have ho : IsOpen {v : ℕ → ℝ | v ≠ 0} := isOpen_ne_fun continuous_id continuous_const
  exact ho.polishSpace

/-- Removing the origin from the Polish space of all sequences gives a Polish space. -/
theorem punctured_polish : SeparableSpace Punctured ∧ IsCompletelyMetrizableSpace Punctured := by
  have := polish
  exact ⟨inferInstance, inferInstance⟩

/-- Open images of a countable base form a countable base for the quotient. -/
theorem second_countable : SecondCountableTopology Space := by
  have := polish
  exact quotient_covering.isOpenQuotientMap.secondCountableTopology

/-- The universal cover is contractible, so all higher homotopy groups vanish. -/
theorem aspherical : AsphericalSpace Space := by
  have := punctured_contractible
  have : AsphericalSpace Punctured := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    quotient_covering.isCoveringMap quotient_covering.surjective

/-- The fundamental group at each basepoint is cyclic of order two. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* Multiplicative (ZMod 2)) := by
  have := punctured_contractible
  have : SimplyConnectedSpace Punctured := CWComplexes.contractible_simplyConnected
  obtain ⟨v, hv⟩ := quotient_covering.surjective x
  exact ⟨(quotient_covering.fundamentalGroupEquiv (x := x) ⟨v, hv⟩).trans
    MulOpposite.opMulEquiv.symm⟩

/-- Each fundamental group is finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.1

/-- Each fundamental group is abelian. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.1

/-- Sign reversal represents an element of order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.1

/-- The integral first homology has an element of order two. -/
theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.2.1

/-- The integral first homology is nontrivial. -/
theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.1

end TopologyByExample.AntipodalSequences

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ColumnRefinement
section _Consolidated_002

/-!
# A refinement by disjoint columns and small deletions

The columns meet every old nonempty open even after a small deletion. A dense set
outside the columns forces maps to regular spaces to respect the old topology.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.ColumnRefinement

open TopologicalSpace

/-- Cantor space labels the columns as well as the points of each column at one level. -/
abbrev C := ℕ → Bool

/-- Data placing the disjoint levels and one reserved Cantor copy. -/
structure Frame (X : Type) [TopologicalSpace X] where
  /-- A countable dense set outside the columns. -/
  R : Set X
  /-- Countability of the reserved dense set. -/
  countable : R.Countable
  /-- Density in the old topology. -/
  dense : Dense R
  /-- A reserved Cantor copy. -/
  d : C ↪ X
  /-- Continuity on the reserved copy. -/
  cont : Continuous d
  /-- All levels with their labels. -/
  e : (ℕ × C × C) ↪ X
  /-- The levels avoid the dense set. -/
  avoid : ∀ z, e z ∉ R
  /-- The levels avoid the reserved copy. -/
  miss : ∀ z, e z ∉ range d
  /-- Every nonempty open contains whole levels arbitrarily far out. -/
  late : ∀ U : Set X, IsOpen U → U.Nonempty → ∀ N : ℕ, ∃ j ≥ N, ∀ b t, e (j, b, t) ∈ U

private theorem cantor_large {s : Set C} (h : s.Countable) : ∃ t, t ∉ s := by
  have he : #C = 𝔠 := by simp [C]
  by_contra! hs
  have : Countable C := countable_univ_iff.mp (h.mono fun t _ ↦ hs t)
  have hle := Cardinal.mk_le_aleph0 (α := C)
  rw [he] at hle
  exact aleph0_lt_continuum.not_ge hle

namespace Frame

variable {X : Type} [τ : TopologicalSpace X] (p : Frame X)

/-- A column contains all points of one label at every level. -/
def column (b : C) : Set X := {x | ∃ j t, p.e (j, b, t) = x}

/-- Deletions have countable traces on the reserved copy and on each column
at every sufficiently late level. -/
def Small (s : Set X) : Prop :=
  (p.d ⁻¹' s).Countable ∧
    ∃ N, ∀ j ≥ N, ∀ b, {t | p.e (j, b, t) ∈ s}.Countable

theorem small_of_countable {s : Set X} (h : s.Countable) : p.Small s := by
  refine ⟨h.preimage p.d.injective, 0, fun j _ b ↦ ?_⟩
  apply h.preimage (f := fun t ↦ p.e (j, b, t))
  intro u v huv
  exact (Prod.mk.inj (Prod.mk.inj (p.e.injective huv)).2).2

variable {p}

theorem Small.mono {s t : Set X} (h : p.Small s) (ht : t ⊆ s) : p.Small t := by
  obtain ⟨hd, N, hN⟩ := h
  exact ⟨hd.mono (preimage_mono ht), N, fun j hj b ↦ (hN j hj b).mono fun _ h ↦ ht h⟩

theorem Small.union {s t : Set X} (h : p.Small s) (g : p.Small t) : p.Small (s ∪ t) := by
  obtain ⟨hd, N, hN⟩ := h
  obtain ⟨gd, M, gM⟩ := g
  exact ⟨hd.union gd, max N M, fun j hj b ↦
    (hN j (le_of_max_le_left hj) b).union (gM j (le_of_max_le_right hj) b)⟩

variable (p)

theorem column_unique {x : X} {a b : C} (ha : x ∈ p.column a) (hb : x ∈ p.column b) :
    a = b := by
  obtain ⟨i, u, hu⟩ := ha
  obtain ⟨j, v, hv⟩ := hb
  exact (Prod.mk.inj (Prod.mk.inj (p.e.injective (hu.trans hv.symm))).2).1

/-- A basic neighborhood at a column point may be restricted to its column. -/
@[instance_reducible]
def topology : TopologicalSpace X where
  IsOpen V := ∀ x ∈ V, ∃ U E, IsOpen[τ] U ∧ x ∈ U ∧ p.Small E ∧ x ∉ E ∧
    ∀ y ∈ U, y ∉ E → (∀ b, x ∈ p.column b → y ∈ p.column b) → y ∈ V
  isOpen_univ x _ :=
    ⟨univ, ∅, isOpen_univ, mem_univ x, p.small_of_countable countable_empty,
      notMem_empty x, fun y _ _ _ ↦ mem_univ y⟩
  isOpen_inter S T hS hT x hx := by
    obtain ⟨U, E, hU, hxU, hE, hxE, h⟩ := hS x hx.1
    obtain ⟨V, F, hV, hxV, hF, hxF, g⟩ := hT x hx.2
    exact ⟨U ∩ V, E ∪ F, hU.inter hV, ⟨hxU, hxV⟩, hE.union hF, not_or.mpr ⟨hxE, hxF⟩,
      fun y hy hne hyb ↦ ⟨h y hy.1 (fun e ↦ hne (.inl e)) hyb,
        g y hy.2 (fun e ↦ hne (.inr e)) hyb⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨U, E, hU, hxU, hE, hxE, h⟩ := hS s hs x hxs
    exact ⟨U, E, hU, hxU, hE, hxE, fun y hy hne hyb ↦ ⟨s, hs, h y hy hne hyb⟩⟩

theorem finer : p.topology ≤ τ :=
  fun _ h x hx ↦ ⟨_, ∅, h, hx, p.small_of_countable countable_empty,
    notMem_empty x, fun _ hy _ _ ↦ hy⟩

theorem isOpen_column (b : C) : IsOpen[p.topology] (p.column b) :=
  fun x hx ↦ ⟨univ, ∅, isOpen_univ, mem_univ x, p.small_of_countable countable_empty,
    notMem_empty x, fun _ _ _ h ↦ h b hx⟩

theorem isClosed_small {s : Set X} (h : p.Small s) : IsClosed[p.topology] s :=
  @IsClosed.mk X p.topology s fun x hx ↦
    ⟨univ, s, isOpen_univ, mem_univ x, h, hx, fun _ _ hy _ ↦ hy⟩

theorem isDiscrete_small {s : Set X} (h : p.Small s) : @IsDiscrete X p.topology s := by
  exact (@isDiscrete_iff_forall_mem_exists_isClosed X p.topology s).mpr fun t ht ↦
    ⟨t, p.isClosed_small (h.mono ht), inter_eq_self_of_subset_left ht⟩

theorem anticompact : @AnticompactSpace X p.topology := by
  refine @AnticompactSpace.mk X p.topology ?_
  intro K hK
  by_contra h
  obtain ⟨s, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite h
  have hsmall := p.small_of_countable hc
  exact hi (@IsCompact.finite X p.topology s
    (@IsCompact.of_isClosed_subset X p.topology K s hK (p.isClosed_small hsmall) hs)
    (p.isDiscrete_small hsmall))

theorem exists_column_point {U E : Set X} (hU : IsOpen U) (hne : U.Nonempty)
    (hE : p.Small E) (b : C) : ∃ y ∈ U, y ∉ E ∧ y ∈ p.column b := by
  obtain ⟨-, N, hN⟩ := hE
  obtain ⟨j, hj, he⟩ := p.late U hU hne N
  obtain ⟨t, ht⟩ := cantor_large (hN j hj b)
  exact ⟨_, he b t, ht, j, t, rfl⟩

/-- Every basic neighborhood meets any old open meeting its old part, even
after an additional small deletion from that open. -/
theorem spread {V : Set X} (hV : IsOpen[p.topology] V) {x : X} (hx : x ∈ V) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ W E, IsOpen W → (U ∩ W).Nonempty → p.Small E →
      ∃ y ∈ V, y ∈ W ∧ y ∉ E := by
  classical
  obtain ⟨U, F, hU, hxU, hF, -, h⟩ := hV x hx
  refine ⟨U, hU, hxU, fun W E hW hne hE ↦ ?_⟩
  obtain ⟨b, hb⟩ : ∃ b, ∀ c, x ∈ p.column c → b = c := by
    by_cases he : ∃ b, x ∈ p.column b
    · obtain ⟨b, hb⟩ := he
      exact ⟨b, fun _ hc ↦ p.column_unique hb hc⟩
    exact ⟨fun _ ↦ false, fun c hc ↦ (he ⟨c, hc⟩).elim⟩
  obtain ⟨y, hy, hyE, hyb⟩ := p.exists_column_point (hU.inter hW) hne (hF.union hE) b
  exact ⟨y, h y hy.1 (fun hf ↦ hyE (.inl hf)) (fun c hc ↦ hb c hc ▸ hyb),
    hy.2, fun he ↦ hyE (.inr he)⟩

theorem uncolumned {V : Set X} (hV : IsOpen[p.topology] V) {x : X}
    (hx : x ∈ V) (hr : x ∉ range p.e) :
    ∃ U E, IsOpen U ∧ x ∈ U ∧ p.Small E ∧ U \ E ⊆ V := by
  obtain ⟨U, E, hU, hxU, hE, -, h⟩ := hV x hx
  refine ⟨U, E, hU, hxU, hE, fun y hy ↦ h y hy.1 hy.2 ?_⟩
  rintro b ⟨j, t, ht⟩
  exact (hr ⟨_, ht⟩).elim

/-- Around each point of a refined open, the closure contains the dense set
inside an old neighborhood of the point. -/
theorem dense_trace {V : Set X} (hV : IsOpen[p.topology] V) {x : X} (hx : x ∈ V) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ U ∩ p.R ⊆ closure[p.topology] V := by
  obtain ⟨U, hU, hxU, h⟩ := p.spread hV hx
  refine ⟨U, hU, hxU, fun r hr ↦ (@mem_closure_iff X p.topology r V).mpr ?_⟩
  intro W hW hrW
  have hne : r ∉ range p.e := by
    rintro ⟨z, rfl⟩
    exact p.avoid z hr.2
  obtain ⟨A, E, hA, hrA, hE, hsub⟩ := p.uncolumned hW hrW hne
  obtain ⟨y, hy, hyA, hyE⟩ := h A E hA ⟨r, hr.1, hrA⟩ hE
  exact ⟨y, hsub ⟨hyA, hyE⟩, hy⟩

private theorem map_dense_trace {Z : Type*} [TopologicalSpace Z] {f : X → Z}
    (hf : Continuous[p.topology, _] f) {x : X} {V : Set Z} (hV : V ∈ 𝓝 (f x))
    (hcl : IsClosed V) : ∃ U, IsOpen U ∧ x ∈ U ∧ U ∩ p.R ⊆ f ⁻¹' V := by
  have ho : IsOpen[p.topology] (f ⁻¹' interior V) :=
    @IsOpen.preimage X Z p.topology _ f hf _ isOpen_interior
  obtain ⟨U, hU, hx, ht⟩ := p.dense_trace ho (show x ∈ _ from mem_interior_iff_mem_nhds.mpr hV)
  have hc : IsClosed[p.topology] (f ⁻¹' V) := @IsClosed.preimage X Z p.topology _ f hf _ hcl
  exact ⟨U, hU, hx, ht.trans (@closure_minimal X p.topology _ _
    (preimage_mono interior_subset) hc)⟩

/-- The refinement leaves unchanged all continuous maps to regular spaces. -/
theorem continuous_old {Z : Type*} [TopologicalSpace Z] [RegularSpace Z] {f : X → Z}
    (hf : Continuous[p.topology, _] f) : Continuous f := by
  refine continuous_def.mpr fun O hO ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, hV, hc, hVO⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds (show f x ∈ O from hx))
  obtain ⟨U, hU, hxU, ht⟩ := p.map_dense_trace hf hV hc
  refine ⟨U, fun y hy ↦ hVO ?_, hU, hxU⟩
  by_contra h
  obtain ⟨W, hW, hw, hWV⟩ := exists_mem_nhds_isClosed_subset
    (hc.isOpen_compl.mem_nhds (show f y ∈ Vᶜ from h))
  obtain ⟨A, hA, hyA, ha⟩ := p.map_dense_trace hf hW hw
  obtain ⟨r, ⟨hrU, hrA⟩, hr⟩ := p.dense.inter_open_nonempty _ (hU.inter hA) ⟨y, hy, hyA⟩
  exact hWV (ha ⟨hrA, hr⟩) (ht ⟨hrU, hr⟩)

theorem continuous_self [RegularSpace X] {f : X → X}
    (hf : Continuous[p.topology, p.topology] f) : Continuous f :=
  p.continuous_old (@Continuous.comp X X X p.topology p.topology τ f id
    (@continuous_id_of_le X p.topology τ p.finer) hf)

theorem fixedPointProperty [RegularSpace X] [FixedPointProperty X] :
    @FixedPointProperty X p.topology :=
  @FixedPointProperty.mk X p.topology fun f hf ↦
    FixedPointProperty.out f (p.continuous_self hf)

theorem rigidSpace [RegularSpace X] [RigidSpace X] : @RigidSpace X p.topology := by
  refine @RigidSpace.mk X p.topology fun h ↦ ?_
  have hc := @Frame.continuous_self X τ p _
  have hr := @RigidSpace.out X τ inferInstance
  let := p.topology
  let g : @Homeomorph X X τ τ := @Homeomorph.mk X X τ τ h.toEquiv
    (hc h.continuous) (hc h.symm.continuous)
  apply Homeomorph.toEquiv_injective
  exact congrArg (@Homeomorph.toEquiv X X τ τ) (hr g)

theorem pseudocompactSpace [CompactSpace X] : @PseudocompactSpace X p.topology := by
  refine @PseudocompactSpace.mk X p.topology fun f ↦ ?_
  have h := isCompact_range (p.continuous_old (@ContinuousMap.continuous X ℝ p.topology _ f))
  exact ⟨h.bddAbove, h.bddBelow⟩

theorem submetrizableSpace [MetrizableSpace X] : @SubmetrizableSpace X p.topology :=
  @SubmetrizableSpace.of_le X p.topology τ p.finer inferInstance

section Existence

variable [IsCompletelyMetrizableSpace X] [PerfectSpace X]

private theorem copy {R U : Set X} (hR : R.Countable) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ d : C ↪ X, Continuous d ∧ range d ⊆ U ∧ Disjoint (range d) R := by
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨x, hx⟩ := hne
  obtain ⟨V, hV, hxV, hVU⟩ := (isCompact_singleton (x := x)).exists_isOpen_closure_subset
    (by rw [nhdsSet_singleton]; exact hU.mem_nhds hx)
  obtain ⟨f, hfV, hfc, hfi⟩ := hV.perfect_closure.exists_nat_bool_injection
    (Set.Nonempty.closure ⟨x, hxV (mem_singleton x)⟩)
  obtain ⟨g, hgc, hgi, hgf, hgR⟩ :=
    ScaleSets.exists_cantor_copy_avoiding_countable f hfc hfi hR
  exact ⟨⟨g, hgi⟩, hgc, hgf.trans (hfV.trans hVU), hgR⟩

/-- Place a frame around any specified countable dense set. Each new copy
avoids the closed union of the reserved copy and all earlier levels. -/
theorem exists_frame [Nonempty X] [SecondCountableTopology X] {R : Set X}
    (hR : R.Countable) (hd : Dense R) : ∃ p : Frame X, p.R = R := by
  classical
  obtain ⟨d, hdc, -, hdR⟩ := copy hR isOpen_univ univ_nonempty
  obtain ⟨B, hb⟩ := exists_seq_basis X
  let U (j : ℕ) := if (B j).Nonempty then B j else univ
  have hu (j : ℕ) : IsOpen (U j) ∧ (U j).Nonempty := by
    unfold U
    split
    · exact ⟨hb.isOpen (mem_range_self _), by assumption⟩
    · exact ⟨isOpen_univ, univ_nonempty⟩
  let State := {s : Set X // IsClosed s ∧ Disjoint s R}
  have step (j : ℕ) (s : State) :
      ∃ f : C ↪ X, Continuous f ∧ range f ⊆ U j \ s.val ∧ Disjoint (range f) R := by
    obtain ⟨x, hx, hr⟩ := hd.inter_open_nonempty _ (hu j).1 (hu j).2
    exact copy hR ((hu j).1.sdiff s.property.1)
      ⟨x, hx, fun hs ↦ disjoint_left.mp s.property.2 hs hr⟩
  choose f hfc hfu hfr using step
  let S : ℕ → State := Nat.rec ⟨range d, (isCompact_range hdc).isClosed, hdR⟩
    (fun j s ↦ ⟨s.val ∪ range (f j s), s.property.1.union (isCompact_range (hfc j s)).isClosed,
      disjoint_union_left.mpr ⟨s.property.2, hfr j s⟩⟩)
  have hmono : Monotone (fun j ↦ (S j).val) :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have heq : #(C × C) = #C := by simp [C, mk_prod, continuum_mul_self]
  let code := (Cardinal.eq.mp heq).some
  let e (j : ℕ) (z : C × C) := f j (S j) (code z)
  have hmem (j : ℕ) (z : C × C) : e j z ∈ U j \ (S j).val :=
    hfu j (S j) (mem_range_self _)
  have hprev {i j : ℕ} (h : i < j) (z : C × C) : e i z ∈ (S j).val :=
    hmono (show i + 1 ≤ j from h) (Or.inr (mem_range_self _))
  have hinj : Function.Injective (fun z : ℕ × C × C ↦ e z.1 z.2) := by
    rintro ⟨i, x⟩ ⟨j, y⟩ (h : e i x = e j y)
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact ((hmem j y).2 (h ▸ hprev hij x)).elim
    · exact congrArg (Prod.mk i) (code.injective ((f i (S i)).injective h))
    · exact ((hmem i x).2 (h.symm ▸ hprev hji y)).elim
  refine ⟨⟨R, hR, hd, d, hdc, ⟨_, hinj⟩, ?_, ?_, ?_⟩, rfl⟩
  · exact fun z ↦ disjoint_left.mp (hfr z.1 (S z.1)) (mem_range_self _)
  · exact fun z h ↦ (hmem z.1 z.2).2 (hmono (Nat.zero_le z.1) h)
  intro V hV hne N
  obtain ⟨x, hx, hr⟩ := hd.inter_open_nonempty V hV hne
  have hx' : x ∈ V \ (S N).val :=
    ⟨hx, fun hs ↦ disjoint_left.mp (S N).property.2 hs hr⟩
  obtain ⟨_, ⟨j, rfl⟩, hxB, hB⟩ :=
    hb.exists_subset_of_mem_open hx' (hV.sdiff (S N).property.1)
  have hsub (z : C × C) : e j z ∈ V \ (S N).val := by
    apply hB
    simpa only [U, ite_eq_left (show (B j).Nonempty from ⟨x, hxB⟩)] using (hmem j z).1
  refine ⟨j, le_of_not_gt (fun h ↦ ?_), fun b t ↦ (hsub (b, t)).1⟩
  exact (hsub default).2 (hprev h default)

end Existence

/-- The rigid dendrite admits a frame missing a countable dispersion set. -/
theorem rigidDendrite_frame :
    ∃ p : Frame RigidDendrite, IsTotallyDisconnected p.Rᶜ := by
  have := RigidDendrite.compactSpace
  have := RigidDendrite.metrizableSpace
  let := metrizableSpaceMetric RigidDendrite
  have := RigidDendrite.nontrivial
  have := RigidDendrite.connectedSpace
  have := RigidDendrite.secondCountableTopology
  obtain ⟨D, hD, ht⟩ := RigidDendrite.hasCountableDispersionSet.exists_set
  obtain ⟨R, hR, hd⟩ := exists_countable_dense RigidDendrite
  obtain ⟨p, hp⟩ := exists_frame (hR.union hD) (hd.mono subset_union_left)
  refine ⟨p, ?_⟩
  rw [hp]
  exact fun s hs ↦ ht s (hs.trans (compl_subset_compl.mpr subset_union_right))

/-- Cantor space admits a frame. -/
theorem cantor_frame : Nonempty (Frame C) := by
  obtain ⟨R, hR, hd⟩ := exists_countable_dense C
  obtain ⟨p, -⟩ := exists_frame hR hd
  exact ⟨p⟩

theorem cardinal_eq_continuum [SecondCountableTopology X] [T0Space X] (q : Frame X) :
    #X = 𝔠 := by
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  simpa [C] using Cardinal.mk_le_of_injective q.d.injective

theorem not_countablyTight : ¬@CountablyTightSpace X p.topology := by
  intro ht
  let x := p.d default
  have hx : x ∈ closure[p.topology] ({x}ᶜ) := by
    refine (@mem_closure_iff X p.topology x _).mpr fun V hV hxV ↦ ?_
    obtain ⟨U, hU, hxU, h⟩ := p.spread hV hxV
    obtain ⟨y, hy, -, hne⟩ :=
      h U {x} hU ⟨x, hxU, hxU⟩ (p.small_of_countable (countable_singleton x))
    exact ⟨y, hy, hne⟩
  obtain ⟨s, hs, hc, hx'⟩ := @CountablyTightSpace.out X p.topology ht _ x hx
  have he := @IsClosed.closure_eq X p.topology s (p.isClosed_small (p.small_of_countable hc))
  exact hs (he ▸ hx' : x ∈ s) rfl

/-- Every old neighborhood obtained from an uncolumned point lies in the
refined closure of the original open set. -/
theorem closure_at {V : Set X} (hV : IsOpen[p.topology] V) {x : X} (hx : x ∈ V)
    (hr : x ∉ range p.e) : ∃ U, IsOpen U ∧ x ∈ U ∧ U ⊆ closure[p.topology] V := by
  obtain ⟨U, E, hU, hxU, hE, hsub⟩ := p.uncolumned hV hx hr
  refine ⟨U, hU, hxU, fun y hy ↦ (@mem_closure_iff X p.topology y V).mpr ?_⟩
  intro W hW hyW
  obtain ⟨A, -, hyA, h⟩ := p.spread hW hyW
  obtain ⟨z, hz, hzU, hzE⟩ := h U E hU ⟨y, hyA, hy⟩ hE
  exact ⟨z, hz, hsub ⟨hzU, hzE⟩⟩

theorem not_semiregular [PerfectSpace X] [T1Space X] :
    ¬@SemiregularSpace X p.topology := by
  intro hs
  let x := p.d default
  have hn : x ∉ range p.e := by
    rintro ⟨z, hz⟩
    exact p.miss z ⟨default, hz.symm⟩
  let E := p.R \ {x}
  have hE := p.isClosed_small (p.small_of_countable (p.countable.mono
    (show E ⊆ p.R from sdiff_subset)))
  have hb := @SemiregularSpace.isTopologicalBasis X p.topology hs
  obtain ⟨V, hv, hx, hsub⟩ :=
    @IsTopologicalBasis.exists_subset_of_mem_open X p.topology _ hb x Eᶜ
      (fun h ↦ h.2 rfl) (@IsClosed.isOpen_compl X p.topology _ hE)
  have hV := @IsTopologicalBasis.isOpen X p.topology V _ hb hv
  obtain ⟨U, hU, hxU, hUV⟩ := p.closure_at hV hx hn
  have hUV' : U ⊆ V := by
    change @interior X p.topology (closure[p.topology] V) = V at hv
    exact (@interior_maximal X p.topology _ U hUV (p.finer _ hU)).trans hv.subset
  obtain ⟨y, hy, hne⟩ := preperfect_iff_nhds.mp hU.preperfect x hxU U (hU.mem_nhds hxU)
  obtain ⟨r, ⟨hr, hrx⟩, hrR⟩ := p.dense.inter_open_nonempty _ (hU.sdiff isClosed_singleton)
    ⟨y, hy.1, hne⟩
  exact hsub (hUV' hr) ⟨hrR, hrx⟩

theorem not_ccc :
    ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen[p.topology] s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  have hmem (b : C) : p.e (0, b, default) ∈ p.column b := ⟨_, _, rfl⟩
  have hc : (range p.column).Countable := by
    apply h
    · rintro _ ⟨b, rfl⟩
      exact ⟨p.isOpen_column b, _, hmem b⟩
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact disjoint_left.mpr fun _ ha hb ↦ hab (congrArg p.column (p.column_unique ha hb))
  have hi : Function.Injective p.column := fun a b hab ↦
    p.column_unique (hmem a) (hab ▸ hmem a : p.e (0, a, default) ∈ p.column b)
  obtain ⟨b, hb⟩ := cantor_large (hc.preimage hi)
  exact hb (mem_range_self b)

private theorem small_diagonal {ι : Type} (label : ι ↪ C) (f : ι → X)
    (hf : ∀ i, f i ∈ p.column (label i)) : p.Small (range f) := by
  refine ⟨countable_empty.mono ?_, 0, fun j _ b ↦ Set.Subsingleton.countable ?_⟩
  · rintro t ⟨i, hi⟩
    obtain ⟨j, u, hu⟩ := hf i
    exact (p.miss _ ⟨t, (hu.trans hi).symm⟩).elim
  rintro t ⟨i, hi⟩ u ⟨k, hk⟩
  have eq {l : ι} {v : C} (h : f l = p.e (j, b, v)) : label l = b :=
    p.column_unique (hf l) ⟨j, v, h.symm⟩
  obtain rfl := label.injective ((eq hi).trans (eq hk).symm)
  exact (Prod.mk.inj (Prod.mk.inj (p.e.injective (hi.symm.trans hk))).2).2

/-- A basis indexed by at most continuum many labels can be punctured once
per label, defeating the neighborhood basis at a point outside all columns. -/
theorem not_weightAtMostContinuum : ¬@WeightAtMostContinuum X p.topology := by
  classical
  intro h
  obtain ⟨B, hB, hcard⟩ := @WeightAtMostContinuum.out X p.topology h
  let x := p.d default
  have hx : x ∉ range p.e := by
    rintro ⟨z, hz⟩
    exact p.miss z ⟨default, hz.symm⟩
  let I := {s : B // x ∈ s.val}
  have hi : #I ≤ #C := by
    refine (mk_le_of_injective (Subtype.val_injective (p := fun s : B ↦ x ∈ s.val))).trans ?_
    simpa [C] using hcard
  let label := (show Nonempty (I ↪ C) from hi).some
  have pick (i : I) : ∃ y ∈ i.val.val, y ∈ p.column (label i) := by
    have ho := @IsTopologicalBasis.isOpen X p.topology _ _ hB i.val.property
    obtain ⟨U, E, hU, hxU, hE, hsub⟩ := p.uncolumned ho i.property hx
    obtain ⟨y, hy, hyE, hyb⟩ := p.exists_column_point hU ⟨x, hxU⟩ hE (label i)
    exact ⟨y, hsub ⟨hy, hyE⟩, hyb⟩
  choose f hf hg using pick
  have hc := p.isClosed_small (p.small_diagonal label f hg)
  have hx' : x ∈ (range f)ᶜ := by
    rintro ⟨i, hi'⟩
    obtain ⟨j, u, hu⟩ := hg i
    exact hx ⟨_, hu.trans hi'⟩
  obtain ⟨s, hs, hxs, hsub⟩ := @IsTopologicalBasis.exists_subset_of_mem_open X p.topology _ hB
    x _ hx' (@IsClosed.isOpen_compl X p.topology _ hc)
  let i : I := ⟨⟨s, hs⟩, hxs⟩
  exact hsub (hf i) (mem_range_self i)

/-- The points at a specified level, indexed by column and position within it. -/
def level (n : ℕ) : Set X := range (fun z : C × C ↦ p.e (n, z))

theorem small_level (n : ℕ) : p.Small (p.level n) := by
  refine ⟨countable_empty.mono ?_, n + 1, fun j hj b ↦ countable_empty.mono ?_⟩
  · rintro t ⟨z, hz⟩
    exact (p.miss _ ⟨t, hz.symm⟩).elim
  · rintro t ⟨z, hz⟩
    exact ((Nat.ne_of_lt hj) (Prod.mk.inj (p.e.injective hz)).1).elim

theorem not_lindelof : ¬@LindelofSpace X p.topology := by
  intro h
  have hc := p.isClosed_small (p.small_level 0)
  have hd := p.isDiscrete_small (p.small_level 0)
  have hl := @IsClosed.isLindelof X p.topology _ h hc
  have he := @IsLindelof.countable_of_isDiscrete X p.topology _ hl hd
  have hi : Function.Injective (fun t : C ↦ p.e (0, default, t)) :=
    fun _ _ ht ↦ (Prod.mk.inj (Prod.mk.inj (p.e.injective ht)).2).2
  obtain ⟨t, ht⟩ := cantor_large (he.preimage hi)
  exact ht ⟨(default, t), rfl⟩

theorem nowhereDense_small {s : Set X} (hs : p.Small s) : @IsNowhereDense X p.topology s := by
  apply (@IsClosed.isNowhereDense_iff X p.topology s (p.isClosed_small hs)).mpr
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  obtain ⟨U, hU, hxU, h⟩ := p.spread (@isOpen_interior X p.topology s) hx
  obtain ⟨y, hy, -, hne⟩ := h U s hU ⟨x, hxU, hxU⟩ hs
  exact hne (@interior_subset X p.topology s y hy)

theorem nowhereDense_copy [T2Space X] : @IsNowhereDense X p.topology (range p.d) := by
  have hclosed : IsClosed[p.topology] (range p.d) :=
    @IsClosed.mk X p.topology _ (p.finer _ (isCompact_range p.cont).isClosed.isOpen_compl)
  apply (@IsClosed.isNowhereDense_iff X p.topology _ hclosed).mpr
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  have hn : x ∉ range p.e := by
    rintro ⟨z, rfl⟩
    exact p.miss z (@interior_subset X p.topology _ _ hx)
  obtain ⟨U, E, hU, hxU, hE, hsub⟩ :=
    p.uncolumned (@isOpen_interior X p.topology _) hx hn
  obtain ⟨y, hy, hyE, j, t, rfl⟩ := p.exists_column_point hU ⟨x, hxU⟩ hE default
  exact p.miss _ (@interior_subset X p.topology _ _ (hsub ⟨hy, hyE⟩))

/-- The reserved copy, the levels and their complement form a countable cover
by nowhere dense sets. -/
theorem meagre [T2Space X] : @IsMeagre X p.topology univ := by
  let S := (range p.d ∪ ⋃ n, p.level n)ᶜ
  have hs : p.Small S := by
    refine ⟨countable_empty.mono ?_, 0, fun j _ b ↦ countable_empty.mono ?_⟩
    · exact fun t ht ↦ (ht (.inl (mem_range_self t))).elim
    exact fun t ht ↦ (ht (.inr (mem_iUnion.mpr ⟨j, (b, t), rfl⟩))).elim
  have hd := p.nowhereDense_copy
  have he := fun n ↦ p.nowhereDense_small (p.small_level n)
  have hr := p.nowhereDense_small hs
  let := p.topology
  have h := (hd.isMeagre.union (isMeagre_iUnion fun n ↦ (he n).isMeagre)).union hr.isMeagre
  exact h.mono (fun x _ ↦ Classical.em (x ∈ _))

private theorem baire_pick (G : ℕ → Set C) (ho : ∀ n, IsOpen (G n))
    (hd : ∀ n, Dense (G n)) {E : Set C} (hE : E.Countable) :
    ∃ z ∉ E, ∀ n, z ∈ G n := by
  have : Countable E := hE
  let W : ℕ ⊕ E → Set C := Sum.elim G fun t ↦ {t.val}ᶜ
  have how : ∀ i, IsOpen (W i) := by
    rintro (n | e)
    · exact ho n
    exact isOpen_compl_singleton
  have hdw : ∀ i, Dense (W i) := by
    rintro (n | e)
    · exact hd n
    exact dense_compl_singleton e.val
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen how hdw).nonempty
  exact ⟨z, fun he ↦ mem_iInter.mp hz (.inr ⟨z, he⟩) rfl, fun n ↦ mem_iInter.mp hz (.inl n)⟩

private theorem cover_trace {V : Set X} (hV : IsOpen[p.topology] V) {x : C}
    (hx : p.d x ∈ V) :
    ∃ W A : Set C, IsOpen W ∧ x ∈ W ∧ A.Countable ∧ W \ A ⊆ p.d ⁻¹' V := by
  have hn : p.d x ∉ range p.e := by
    rintro ⟨z, hz⟩
    exact p.miss z ⟨x, hz.symm⟩
  obtain ⟨U, E, hU, hxU, hE, hsub⟩ := p.uncolumned hV hx hn
  exact ⟨p.d ⁻¹' U, p.d ⁻¹' E, hU.preimage p.cont, hxU, hE.1, fun _ h ↦ hsub h⟩

/-- Delete tails of a countable dense set on the reserved Cantor copy. In
any open refinement, Baire category forces one point into members refining
arbitrarily late stages of the cover. -/
theorem not_countablyMetacompact : ¬@CountablyMetacompactSpace X p.topology := by
  classical
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense C
  have : Countable D := hc
  obtain ⟨code, hi⟩ := Countable.exists_injective_nat D
  let U (n : ℕ) : Set X := {x | ∀ i : D, p.d i.val = x → code i ≤ n}
  have ho (n : ℕ) : IsOpen[p.topology] (U n) := by
    have hs : (U n)ᶜ ⊆ p.d '' D := by
      intro x hx
      by_contra hn
      exact hx fun i he ↦ (hn ⟨i.val, i.property, he⟩).elim
    have hcl := p.isClosed_small (p.small_of_countable ((hc.image p.d).mono hs))
    simpa only [compl_compl] using (@IsClosed.isOpen_compl X p.topology _ hcl)
  have hcov : ⋃₀ range U = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ p.d '' D
    · obtain ⟨z, hz, rfl⟩ := hx
      let i : D := ⟨z, hz⟩
      refine ⟨U (code i), mem_range_self _, fun j hj ↦ ?_⟩
      exact le_of_eq (congrArg code (Subtype.ext (p.d.injective hj)))
    exact ⟨U 0, mem_range_self _, fun i he ↦ (hx ⟨i.val, i.property, he⟩).elim⟩
  obtain ⟨V, hv, hvcover, hfin, href⟩ :=
    @CountablyMetacompactSpace.pointFinite_refinement X p.topology h (range U)
      (countable_range _) (forall_mem_range.mpr ho) hcov
  have bound (v : V) : ∃ n, v.val ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := href v.val v.property
    exact ⟨n, hs⟩
  choose m hm using bound
  have pick (i : D) : ∃ v : V, p.d i.val ∈ v.val := by
    obtain ⟨s, hs, hmem⟩ := show p.d i.val ∈ ⋃₀ V from hvcover.symm ▸ mem_univ _
    exact ⟨⟨s, hs⟩, hmem⟩
  choose v hh using pick
  choose W A hw hwmem ha hsub using fun i ↦
    p.cover_trace (hv _ (v i).property) (hh i)
  let G (n : ℕ) := ⋃ i : D, ⋃ (_ : n < code i), W i
  have hgo (n : ℕ) : IsOpen (G n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hw i
  have hgd (n : ℕ) : Dense (G n) := by
    have hf : (code ⁻¹' Iic n).Finite := (finite_Iic n).preimage hi.injOn
    apply (hd.sdiff_finite (hf.image Subtype.val)).mono
    intro z hz
    let i : D := ⟨z, hz.1⟩
    have hlt : n < code i := lt_of_not_ge fun he ↦ hz.2 ⟨i, he, rfl⟩
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hlt, hwmem i⟩⟩
  obtain ⟨z, hz, hzg⟩ := baire_pick G hgo hgd (countable_iUnion ha)
  obtain ⟨n, hn⟩ := ((hfin (p.d z)).image m).bddAbove
  obtain ⟨i, hzi⟩ := mem_iUnion.mp (hzg n)
  obtain ⟨hlt, hzW⟩ := mem_iUnion.mp hzi
  have hmem : p.d z ∈ (v i).val := hsub i ⟨hzW, fun he ↦ hz (mem_iUnion.mpr ⟨i, he⟩)⟩
  exact hlt.not_ge ((hm (v i) (hh i) i rfl).trans (hn ⟨v i, hmem, rfl⟩))


end Frame

end TopologyByExample.ColumnRefinement

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.CountableRank
section _Consolidated_003

/-!
# A countable ordinal space of infinite Cantor–Bendixson rank

The first point surviving each finite derivative of the space of
countable ordinals already belongs to a common countable open interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableRank

/-- Every finite derivative of the first uncountable ordinal is nonempty. -/
theorem nonempty (n : ℕ) : (cbDerivedSetIter n (univ : Set OmegaOne)).Nonempty :=
  ne_empty_iff_nonempty.mp fun h ↦ OmegaOne.not_finiteRank ⟨n, h⟩

/-- The least countable ordinal surviving the nth derivative. -/
def first (n : ℕ) : OmegaOne :=
  wellFounded_lt.min _ (nonempty n)

/-- The supremum of the countably many chosen ordinals. -/
def bound : OmegaOne := sSup (range first)

/-- The closed initial segment ending at this supremum. -/
abbrev Space := ↥(Iic bound)

private theorem first_le (n : ℕ) : first n ≤ bound :=
  le_csSup (OmegaOne.bddAbove_of_countable (countable_range first)) (mem_range_self _)

/-- A bounded initial segment is countable. -/
theorem countable : Countable Space := (OmegaOne.countable_Iic bound).to_subtype

/-- The inherited topology is the order topology of a well-order. -/
theorem ordinal : OrdinalTopologySpace Space :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- Open subspaces inherit all points of finite derived sets which they contain. -/
theorem finite_derivative {X : Type*} [TopologicalSpace X] {U : Set X}
    (ho : IsOpen U) (n : ℕ) : Subtype.val ⁻¹' cbDerivedSetIter n (univ : Set X) ⊆
    cbDerivedSetIter n (univ : Set U) := by
  induction n with
  | zero => exact subset_univ _
  | succ n ih =>
    intro x hx
    rw [cbDerivedSetIter] at hx ⊢
    refine ⟨ih hx.1, closure_mono ?_
      (ho.isOpenMap_subtypeVal.preimage_closure_subset_closure_preimage hx.2)⟩
    exact fun y hy ↦ ⟨ih hy.1, fun he ↦ hy.2 (congrArg Subtype.val he)⟩

/-- Every finite derivative of the chosen interval remains nonempty. -/
theorem infinite_rank : ¬FiniteCantorBendixsonRankSpace Space := by
  rintro ⟨n, hn⟩
  let x : Space := ⟨first n, first_le n⟩
  have hx : x ∈ cbDerivedSetIter n (univ : Set Space) :=
    finite_derivative (OmegaOne.isOpen_Iic _) n (wellFounded_lt.min_mem _ (nonempty n))
  exact hn.subset hx

/-- A finite T₀ space would have finite rank. -/
theorem infinite : Infinite Space :=
  not_finite_iff_infinite.mp fun _ ↦
    infinite_rank finiteCantorBendixsonRankSpace_of_finite_of_t0Space

/-- The interval has exactly countably many points. -/
theorem size : Cardinal.mk Space = Cardinal.aleph0 := by
  have := countable
  have := infinite
  exact Cardinal.mk_eq_aleph0 _

end TopologyByExample.CountableRank

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CubeIsolatedPoint
section _Consolidated_004

/-!
# Two compact nonmetrizable Cantor cubes with an isolated point

Adjoin a point to the cube indexed by a free ultrafilter and to the cube indexed by
the subsets of the real line. The former fails countable dense homogeneity, while
the latter has no countable dense set. Each new point is fixed by every homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Cardinal
open TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.CubeIsolatedPoint

variable {ι : Type} [Infinite ι]

/-- An infinite Boolean cube is homeomorphic to its countable power. -/
theorem power_equiv : Nonempty ((ι → Bool) ≃ₜ (ℕ → ι → Bool)) := by
  obtain ⟨e⟩ : Nonempty (ι ≃ ℕ × ι) := by
    rw [← Cardinal.eq, mk_prod, mk_nat, lift_id, lift_id, aleph0_mul_mk_eq]
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) e).trans Homeomorph.piCurry⟩

/-- An infinite Boolean cube has no isolated points. -/
theorem crowded : ¬HasIsolatedPoint (ι → Bool) := by
  obtain ⟨e⟩ := power_equiv (ι := ι)
  exact fun h ↦ PolishSpaces.piNat_not_hasIsolatedPoint
    ((Homeomorph.hasIsolatedPoint_iff e).mp h)

private theorem not_torsion : ¬TorsionHomeomorphismGroup ((ι → Bool) ⊕ Unit) := by
  obtain ⟨e⟩ := power_equiv (ι := ι)
  exact sum_unit_not_torsion fun h ↦ countablePower_not_torsion
    ((Homeomorph.torsionHomeomorphismGroup_iff e).mp h)

omit [Infinite ι] in
private theorem slh : StronglyLocallyHomogeneousSpace ((ι → Bool) ⊕ Unit) := by
  obtain ⟨g, hg⟩ := PolishSpaces.bool_admitsTopologicalGroupStructure.out
  have : AdmitsTopologicalGroupStructure (ι → Bool) := ⟨⟨inferInstance, inferInstance⟩⟩
  have : BihomogeneousSpace (ι → Bool) := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace (ι → Bool) := PolishSpaces.bihomogeneous_homogeneous
  exact sum_unit_slh_iff.mpr
    (ClopenTranslationSwap.stronglyLocallyHomogeneousSpace_of_zeroDimensional HomogeneousSpace.out)

open PolishSpaces TbeOp5061.UltrafilterCantorCube in
/-- A compact nonmetrizable strongly locally homogeneous space with the homeomorphism
fixed-point property that fails countable dense homogeneity. -/
theorem exists_not_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      ¬CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X := by
  have : Infinite Idx := Infinite.of_injective coordSeq (by
    intro m n h
    exact Set.singleton_injective (compl_injective (congrArg Subtype.val h)))
  have hno : ¬HasIsolatedPoint Cube := crowded
  refine ⟨Cube ⊕ Unit, inferInstance, inferInstance, not_torsion, sum_unit_not_homogeneous hno,
    sum_unit_hfpp hno, CubeIsolatedPoint.slh, fun h ↦ not_cdh ((sum_unit_cdh_iff hno).mp h),
    inferInstance, inferInstance, sum_unit_not_metrizable ?_⟩
  intro hm
  let := metrizableSpaceMetric Cube
  have : SecondCountableTopology Cube := EMetric.secondCountable_of_sigmaCompact Cube
  exact not_cdh
    (compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous
      hno)

/-- A compact nonmetrizable strongly locally homogeneous space with the homeomorphism
fixed-point property that is countable dense homogeneous. -/
theorem exists_cdh :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T0Space X ∧ ¬TorsionHomeomorphismGroup X ∧ ¬HomogeneousSpace X ∧
      HomeomorphismFixedPointProperty X ∧ StronglyLocallyHomogeneousSpace X ∧
      CountableDenseHomogeneousSpace X ∧ T2Space X ∧ CompactSpace X ∧ ¬MetrizableSpace X := by
  have hno : ¬HasIsolatedPoint CantorCubeTwoToC.Space := crowded
  have hns : ¬SeparableSpace CantorCubeTwoToC.Space :=
    fun _ ↦ CantorCubeTwoToC.not_weightAtMostContinuum
      CompactHausdorff.separable_regular_weightAtMostContinuum
  have : CountableDenseHomogeneousSpace CantorCubeTwoToC.Space :=
    not_separable_countableDenseHomogeneous hns
  refine ⟨CantorCubeTwoToC.Space ⊕ Unit, inferInstance, inferInstance, not_torsion,
    sum_unit_not_homogeneous hno, sum_unit_hfpp hno, slh, sum_unit_cdh, inferInstance,
    inferInstance, sum_unit_not_metrizable ?_⟩
  intro hm
  let := metrizableSpaceMetric CantorCubeTwoToC.Space
  have : SecondCountableTopology CantorCubeTwoToC.Space :=
    EMetric.secondCountable_of_sigmaCompact _
  exact hns inferInstance

end TopologyByExample.CubeIsolatedPoint

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CuratedPruningPass2Spaces
section _Consolidated_005

/-!
# Curated-100 pruning pass 2 spaces

Five elementary counterexample spaces resolving size-2 curated-100 pairs:

1. `TopologyByExample.ContinuumSequentialFan`: the sequential fan of cardinality $\mathfrak{c}$,
   witnessing `cardinality-c, ~weight-at-most-c`.
2. `TopologyByExample.OmegaOneArensFort`: the $\omega_1$-Arens–Fort space, witnessing
   `p-space, ~radial`.
3. `TopologyByExample.RigidSupercontinuumUpperSetSum`: disjoint union of initial upper-set chains
   over a well-order of cardinality $2^{2^{\mathfrak{c}}}$, witnessing
   `~countable-chain-condition, rigid`, `~cardinality-at-most-2-to-c, rigid`, and
   `rigid, ~weight-at-most-c`.
4. `TopologyByExample.RigidNonCountablyTight`: one-point Lindelöfication of the $\omega_1$-indexed
   disjoint union of initial upper-set chains, witnessing `~countable-tightness, rigid`.
5. `TopologyByExample.RigidNonCoherent`: two-limit-point extension of the $\mathbb{N}$-indexed
   disjoint union of finite upper-set chains (one limit on all tails, one on even tails),
   witnessing `~coherent, rigid`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

/-! ### 1. Continuum sequential fan (`cardinality-c, ~weight-at-most-c`) -/

/-- The sequential fan of cardinality `𝔠`: a central point `pt` together with isolated points
`leaf r n` (`r : ℝ`, `n : ℕ`), where neighbourhoods of `pt` contain a cofinite tail in every
real-indexed column. -/
inductive ContinuumSequentialFan : Type
  | pt
  | leaf (r : ℝ) (n : ℕ)

namespace ContinuumSequentialFan

instance instTopologicalSpace : TopologicalSpace ContinuumSequentialFan where
  IsOpen U := pt ∈ U → ∃ f : ℝ → ℕ, ∀ r n, f r ≤ n → leaf r n ∈ U
  isOpen_univ _ := ⟨fun _ ↦ 0, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hs ht hmem := by
    obtain ⟨f, hf⟩ := hs hmem.1
    obtain ⟨g, hg⟩ := ht hmem.2
    exact ⟨fun r ↦ max (f r) (g r), fun r n hn ↦
      ⟨hf r n (le_trans (le_max_left _ _) hn), hg r n (le_trans (le_max_right _ _) hn)⟩⟩
  isOpen_sUnion _ hS hmem := by
    obtain ⟨U, hUS, hU⟩ := hmem
    obtain ⟨f, hf⟩ := hS U hUS hU
    exact ⟨f, fun r n hn ↦ ⟨U, hUS, hf r n hn⟩⟩

instance instNonempty : Nonempty ContinuumSequentialFan := ⟨pt⟩

instance instNontrivial : Nontrivial ContinuumSequentialFan :=
  ⟨⟨pt, leaf 0 0, by simp⟩⟩

theorem isOpen_singleton_leaf (r : ℝ) (n : ℕ) :
    IsOpen ({leaf r n} : Set ContinuumSequentialFan) := by
  intro h; cases h

theorem isClosed_singleton_leaf (r : ℝ) (n : ℕ) :
    IsClosed ({leaf r n} : Set ContinuumSequentialFan) := by
  rw [← isOpen_compl_iff]
  intro _
  refine ⟨fun _ ↦ n + 1, fun r' n' hn' heq ↦ ?_⟩
  have h1 : n' = n := by cases heq; rfl
  have h2 : n + 1 ≤ n' := hn'
  omega

instance instT2Space : T2Space ContinuumSequentialFan where
  t2 x y hxy := by
    cases x with
    | pt =>
      cases y with
      | pt => exact absurd rfl hxy
      | leaf r n =>
        exact ⟨{leaf r n}ᶜ, {leaf r n}, (isClosed_singleton_leaf r n).isOpen_compl,
          isOpen_singleton_leaf r n, by simp, rfl, disjoint_compl_left⟩
    | leaf r n =>
      exact ⟨{leaf r n}, {leaf r n}ᶜ, isOpen_singleton_leaf r n,
        (isClosed_singleton_leaf r n).isOpen_compl, rfl, fun h ↦ hxy (Eq.symm h),
        disjoint_compl_right⟩

theorem card_eq_continuum : Cardinal.mk ContinuumSequentialFan = Cardinal.continuum := by
  let e : ContinuumSequentialFan ≃ Option (ℝ × ℕ) :=
    { toFun := fun x ↦ match x with | pt => none | leaf r n => some (r, n)
      invFun := fun o ↦ match o with | none => pt | some (r, n) => leaf r n
      left_inv := fun x ↦ by cases x <;> rfl
      right_inv := fun o ↦ by cases o with | none => rfl | some p => cases p; rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_option]
  have h1 : Cardinal.mk (ℝ × ℕ) = Cardinal.continuum := by
    rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.mk_denumerable,
      Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
        Cardinal.aleph0_ne_zero]
  rw [h1, Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)]

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum ContinuumSequentialFan := by
  rintro ⟨B, hB, hBcard⟩
  let B0 : Set (Set ContinuumSequentialFan) := {U ∈ B | pt ∈ U}
  have hB0_ne : Nonempty B0 := by
    obtain ⟨U, hUB, hpt, _⟩ := hB.mem_nhds_iff.mp (isOpen_univ.mem_nhds (trivial : pt ∈ univ))
    exact ⟨⟨U, hUB, hpt⟩⟩
  have hB0_card : Cardinal.mk B0 ≤ Cardinal.mk (univ : Set ℝ) := by
    calc Cardinal.mk B0 ≤ Cardinal.mk B := Cardinal.mk_le_mk_of_subset fun _ h ↦ h.1
      _ ≤ Cardinal.continuum := hBcard
      _ = Cardinal.mk ℝ := Cardinal.mk_real.symm
      _ = Cardinal.mk (univ : Set ℝ) := (Cardinal.mk_univ (α := ℝ)).symm
  obtain ⟨S, _, hS⟩ := Cardinal.le_mk_iff_exists_subset.mp hB0_card
  obtain ⟨eB⟩ := Cardinal.eq.mp hS
  let emb : B0 → ℝ := fun b ↦ (eB.symm b).val
  have hemb_inj : Function.Injective emb := Subtype.val_injective.comp eB.symm.injective
  have hsurj : ∃ g : ℝ → B0, Function.Surjective g := by
    classical
    obtain ⟨b₀⟩ := hB0_ne
    refine ⟨fun r ↦ if h : ∃ b : B0, emb b = r then Classical.choose h else b₀, fun b ↦ ?_⟩
    refine ⟨emb b, ?_⟩
    have hex : ∃ b' : B0, emb b' = emb b := ⟨b, rfl⟩
    simp only [hex, ↓reduceDIte]
    exact hemb_inj (Classical.choose_spec hex)
  obtain ⟨g, hg⟩ := hsurj
  have hcol : ∀ r : ℝ, ∃ m : ℕ, leaf r m ∈ (g r).val := fun r ↦ by
    have hUo : IsOpen (g r).val := hB.isOpen (g r).property.1
    obtain ⟨f, hf⟩ := hUo (g r).property.2
    exact ⟨f r, hf r (f r) le_rfl⟩
  choose m hm using hcol
  let W : Set ContinuumSequentialFan :=
    {pt} ∪ {q | ∃ r n, q = leaf r n ∧ m r + 1 ≤ n}
  have hWo : IsOpen W := fun _ ↦ ⟨fun r ↦ m r + 1, fun r n hn ↦ Or.inr ⟨r, n, rfl, hn⟩⟩
  obtain ⟨U, hUB, hptU, hUW⟩ := hB.mem_nhds_iff.mp (hWo.mem_nhds (Or.inl rfl))
  obtain ⟨r, hr⟩ := hg ⟨U, hUB, hptU⟩
  have hmem : leaf r (m r) ∈ U := by
    have := hm r
    rwa [hr] at this
  rcases hUW hmem with h1 | ⟨r', n', heq, hle⟩
  · cases h1
  · cases heq
    omega

theorem not_pSpace : ¬ PSpace ContinuumSequentialFan := by
  intro hP
  let U : ℕ → Set ContinuumSequentialFan := fun k ↦
    {pt} ∪ {q | ∃ r n, q = leaf r n ∧ k ≤ n}
  have hUo : ∀ k, IsOpen (U k) := fun k _ ↦
    ⟨fun _ ↦ k, fun r n hn ↦ Or.inr ⟨r, n, rfl, hn⟩⟩
  have hG : IsOpen (⋂ k : ℕ, U k) :=
    hP.isOpen_of_isGδ _ (IsGδ.iInter_of_isOpen hUo)
  have hpt : pt ∈ ⋂ k : ℕ, U k := mem_iInter.mpr fun _ ↦ Or.inl rfl
  obtain ⟨f, hf⟩ := hG hpt
  have hmem := mem_iInter.mp (hf 0 (f 0) le_rfl) (f 0 + 1)
  rcases hmem with h1 | ⟨_, _, heq, hle⟩
  · cases h1
  · cases heq
    omega

end ContinuumSequentialFan

/-! ### 2. $\omega_1$-Arens–Fort space (`p-space, ~radial`) -/

/-- The `ω₁`-Arens–Fort space: a limit point `pt` with isolated points `leaf α β`
(`α, β : OmegaOne`), where neighbourhoods of `pt` omit only countably many `β` for all but
countably many `α`. -/
inductive OmegaOneArensFort : Type
  | pt
  | leaf (α β : OmegaOne)

namespace OmegaOneArensFort

instance instTopologicalSpace : TopologicalSpace OmegaOneArensFort where
  IsOpen U := pt ∈ U →
    ∃ E : Set OmegaOne, E.Countable ∧
      ∀ α ∉ E, ({β : OmegaOne | leaf α β ∉ U}).Countable
  isOpen_univ _ := ⟨∅, countable_empty, fun _ _ ↦ by simp⟩
  isOpen_inter s t hs ht hmem := by
    obtain ⟨Es, hEsc, hFs⟩ := hs hmem.1
    obtain ⟨Et, hEtc, hFt⟩ := ht hmem.2
    refine ⟨Es ∪ Et, hEsc.union hEtc, fun α hα ↦ ?_⟩
    have hsub : {β : OmegaOne | leaf α β ∉ s ∩ t} ⊆
        {β : OmegaOne | leaf α β ∉ s} ∪ {β : OmegaOne | leaf α β ∉ t} := by
      intro β hβ
      by_cases h1 : leaf α β ∈ s
      · exact Or.inr fun h2 ↦ hβ ⟨h1, h2⟩
      · exact Or.inl h1
    exact ((hFs α fun h ↦ hα (Or.inl h)).union (hFt α fun h ↦ hα (Or.inr h))).mono hsub
  isOpen_sUnion S hS hmem := by
    obtain ⟨U, hUS, hU⟩ := hmem
    obtain ⟨E, hEc, hF⟩ := hS U hUS hU
    refine ⟨E, hEc, fun α hα ↦ (hF α hα).mono ?_⟩
    intro β hβ hUβ
    exact hβ ⟨U, hUS, hUβ⟩

instance instNonempty : Nonempty OmegaOneArensFort := ⟨pt⟩

instance instNontrivial : Nontrivial OmegaOneArensFort :=
  ⟨⟨pt, leaf ⊥ ⊥, by simp⟩⟩

theorem isOpen_singleton_leaf (α β : OmegaOne) :
    IsOpen ({leaf α β} : Set OmegaOneArensFort) := by
  intro h; cases h

theorem isClosed_singleton_leaf (α β : OmegaOne) :
    IsClosed ({leaf α β} : Set OmegaOneArensFort) := by
  rw [← isOpen_compl_iff]
  intro _
  refine ⟨{α}, countable_singleton _, fun α' hα' ↦ ?_⟩
  have hempty : {β' : OmegaOne | leaf α' β' ∉ ({leaf α β} : Set OmegaOneArensFort)ᶜ} = ∅ := by
    ext β'
    simp only [mem_ofPred_eq, mem_compl_iff, not_not, mem_singleton_iff, mem_empty_iff_false,
      iff_false]
    intro heq
    cases heq
    exact hα' rfl
  rw [hempty]
  exact countable_empty

instance instT2Space : T2Space OmegaOneArensFort where
  t2 x y hxy := by
    cases x with
    | pt =>
      cases y with
      | pt => exact absurd rfl hxy
      | leaf α β =>
        exact ⟨{leaf α β}ᶜ, {leaf α β}, (isClosed_singleton_leaf α β).isOpen_compl,
          isOpen_singleton_leaf α β, by simp, rfl, disjoint_compl_left⟩
    | leaf α β =>
      exact ⟨{leaf α β}, {leaf α β}ᶜ, isOpen_singleton_leaf α β,
        (isClosed_singleton_leaf α β).isOpen_compl, rfl, fun h ↦ hxy (Eq.symm h),
        disjoint_compl_right⟩

instance instPSpace : PSpace OmegaOneArensFort := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨S, hSo, hSc, rfl⟩ := hs
  intro hmem
  have hspec : ∀ U : S, ∃ E : Set OmegaOne, E.Countable ∧
      ∀ α ∉ E, ({β : OmegaOne | leaf α β ∉ U.val}).Countable := fun U ↦
    hSo U.val U.property (hmem U.val U.property)
  choose E hEc hF using hspec
  have : Countable S := hSc.to_subtype
  refine ⟨⋃ U : S, E U, countable_iUnion hEc, fun α hα ↦ ?_⟩
  have hsub : {β : OmegaOne | leaf α β ∉ ⋂₀ S} ⊆
      ⋃ U : S, {β : OmegaOne | leaf α β ∉ U.val} := by
    intro β hβ
    simp only [mem_ofPred_eq, mem_sInter, not_forall] at hβ
    obtain ⟨U, hUS, hUβ⟩ := hβ
    exact mem_iUnion.mpr ⟨⟨U, hUS⟩, hUβ⟩
  refine (countable_iUnion fun U : S ↦ hF U α fun h ↦ hα (mem_iUnion.mpr ⟨U, h⟩)).mono hsub

theorem not_radialSpace : ¬ RadialSpace OmegaOneArensFort := by
  intro hR
  let A : Set OmegaOneArensFort := {q | q ≠ pt}
  have hcl : (pt : OmegaOneArensFort) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hpt
    obtain ⟨E, hEc, hF⟩ := hUo hpt
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hEc
    have hα' : Order.succ α ∉ E := fun h ↦
      not_lt_of_ge (hα h) (Order.lt_succ α)
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hF (Order.succ α) hα')
    have hβ' : leaf (Order.succ α) (Order.succ β) ∈ U := by
      by_contra hnot
      exact not_lt_of_ge (hβ hnot) (Order.lt_succ β)
    exact ⟨leaf (Order.succ α) (Order.succ β), hβ', by simp [A]⟩
  obtain ⟨S, hSne, hSlo, hSwf, hSA, hStend⟩ := hR.out A pt hcl
  let : Nonempty S := hSne
  let : LinearOrder S := hSlo
  let : WellFoundedLT S := hSwf
  have hnot_cofinal : ∀ C : Set S, C.Countable → ∃ s : S, ∀ c ∈ C, c < s := by
    intro C hCc
    have hUo : IsOpen ((Subtype.val '' C)ᶜ : Set OmegaOneArensFort) := by
      intro _
      refine ⟨∅, countable_empty, fun α _ ↦ ?_⟩
      have hsub : {β : OmegaOne | leaf α β ∉ (Subtype.val '' C)ᶜ} ⊆
          (fun s : S ↦ match s.val with | leaf _ β => β | pt => ⊥) '' C := by
        rintro β hβ
        simp only [mem_ofPred_eq, mem_compl_iff, not_not] at hβ
        obtain ⟨c, hcC, hce⟩ := hβ
        exact ⟨c, hcC, by simp [hce]⟩
      exact (hCc.image _).mono hsub
    have hpt_mem : (pt : OmegaOneArensFort) ∈ (Subtype.val '' C)ᶜ := by
      rintro ⟨c, _, hc⟩
      exact hSA c.property hc
    obtain ⟨s, hs⟩ := eventually_atTop.mp (hStend.eventually (hUo.mem_nhds hpt_mem))
    refine ⟨s, fun c hcC ↦ ?_⟩
    by_contra hle
    push Not at hle
    exact hs c hle ⟨c, hcC, rfl⟩
  have hcol_bdd : ∀ α : OmegaOne, ∃ b : S, ∀ t : S, b ≤ t →
      ∀ β : OmegaOne, t.val ≠ leaf α β := by
    intro α
    let U : Set OmegaOneArensFort := {q | ∀ β : OmegaOne, q ≠ leaf α β}
    have hUo : IsOpen U := fun _ ↦ ⟨{α}, countable_singleton α, fun α' hα' ↦ by
      have hempty : {β : OmegaOne | leaf α' β ∉ U} = ∅ := by
        ext β
        simp only [mem_ofPred_eq, U, not_forall, not_not, mem_empty_iff_false, iff_false,
          not_exists]
        intro β' heq
        cases heq
        exact hα' rfl
      rw [hempty]
      exact countable_empty⟩
    have hptU : (pt : OmegaOneArensFort) ∈ U := fun _ h ↦ by cases h
    exact eventually_atTop.mp (hStend.eventually (hUo.mem_nhds hptU))
  choose b hb using hcol_bdd
  let step : ∀ α : OmegaOne, (∀ γ, γ < α → S) → S := fun α prev ↦
    let C : Set S := insert (b α) (range fun γ : Set.Iio α ↦ prev γ.val γ.property)
    have hCc : C.Countable := by
      have : Countable (Set.Iio α) := (OmegaOne.countable_Iio α).to_subtype
      exact (countable_range _).insert _
    Classical.choose (hnot_cofinal C hCc)
  let g : OmegaOne → S := WellFounded.fix (wellFounded_lt (α := OmegaOne)) step
  have hg_spec : ∀ α : OmegaOne,
      b α < g α ∧ ∀ γ < α, g γ < g α := by
    intro α
    have hfix : g α = step α (fun γ _ ↦ g γ) := WellFounded.fix_eq _ step α
    have hlt := Classical.choose_spec (hnot_cofinal
      (insert (b α) (range fun γ : Set.Iio α ↦ g γ.val))
      (by
        have : Countable (Set.Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact (countable_range _).insert _))
    rw [hfix]
    refine ⟨hlt (b α) (mem_insert _ _), fun γ hγα ↦
      hlt (g γ) (mem_insert_of_mem _ ⟨⟨γ, hγα⟩, rfl⟩)⟩
  have hg_mono : StrictMono g := fun _ _ h ↦ (hg_spec _).2 _ h
  let T : Set OmegaOneArensFort := range (fun α ↦ (g α).val)
  have hTc_open : IsOpen Tᶜ := by
    intro _
    refine ⟨∅, countable_empty, fun α _ ↦ ?_⟩
    have hsub : {β : OmegaOne | leaf α β ∉ Tᶜ} ⊆
        (fun γ : Set.Iio α ↦ match (g γ.val).val with | leaf _ β => β | pt => ⊥) '' univ := by
      intro β hβ
      simp only [mem_ofPred_eq, mem_compl_iff, not_not, T, mem_range] at hβ
      obtain ⟨γ, hγ⟩ := hβ
      have hγα : γ < α := by
        by_contra hle
        push Not at hle
        have hbg : b α ≤ g γ := le_of_lt (lt_of_lt_of_le (hg_spec α).1 (hg_mono.monotone hle))
        exact hb α (g γ) hbg β hγ
      exact ⟨⟨γ, hγα⟩, trivial, by simp [hγ]⟩
    have : Countable (Set.Iio α) := (OmegaOne.countable_Iio α).to_subtype
    exact (countable_univ.image _).mono hsub
  have hptTc : (pt : OmegaOneArensFort) ∈ Tᶜ := by
    rintro ⟨α, hα⟩
    exact hSA (g α).property hα
  obtain ⟨s, hs⟩ := eventually_atTop.mp (hStend.eventually (hTc_open.mem_nhds hptTc))
  cases hsv : s.val with
  | pt => exact hSA s.property hsv
  | leaf α β =>
    have hs_lt_b : s < b α := by
      by_contra hle
      push Not at hle
      exact hb α s hle β hsv
    have hs_le_g : s ≤ g α := le_of_lt (hs_lt_b.trans (hg_spec α).1)
    exact hs (g α) hs_le_g ⟨α, rfl⟩

end OmegaOneArensFort

/-! ### Shared helper: disjoint union of initial upper-set chains over a well-order -/

/-- The disjoint union of initial segments `Set.Iic α` (`α : ι`), where each fiber carries the
upper-set topology. -/
structure UpperSetSigma (ι : Type*) [LinearOrder ι] : Type _ where
  /-- Index of the fiber. -/
  idx : ι
  /-- Element of the initial segment `Set.Iic idx`. -/
  el : Set.Iic idx

namespace UpperSetSigma

variable {ι : Type*} [LinearOrder ι]

@[ext]
theorem ext {p q : UpperSetSigma ι} (h1 : p.idx = q.idx) (h2 : p.el.val = q.el.val) : p = q := by
  cases p with | mk i₁ e₁ =>
  cases q with | mk i₂ e₂ =>
  dsimp only at h1 h2
  subst h1
  congr 1
  exact Subtype.ext h2

instance instTopologicalSpace : TopologicalSpace (UpperSetSigma ι) where
  IsOpen U := ∀ {α : ι} {β γ : Set.Iic α},
    UpperSetSigma.mk α β ∈ U → β ≤ γ → UpperSetSigma.mk α γ ∈ U
  isOpen_univ _ _ := trivial
  isOpen_inter _ _ hs ht := fun {_ _ _} h hle ↦ ⟨hs h.1 hle, ht h.2 hle⟩
  isOpen_sUnion _ hS := fun {_ _ _} ⟨U, hUS, hU⟩ hle ↦ ⟨U, hUS, hS U hUS hU hle⟩

theorem isOpen_fiber (α : ι) : IsOpen {p : UpperSetSigma ι | p.idx = α} := by
  rintro α' β γ h _
  exact h

theorem isClosed_fiber (α : ι) : IsClosed {p : UpperSetSigma ι | p.idx = α} := by
  rw [← isOpen_compl_iff]
  rintro α' β γ h _
  exact h

theorem isPreconnected_fiber (α : ι) : IsPreconnected {p : UpperSetSigma ι | p.idx = α} := by
  intro U V hUo hVo _ ⟨x, hxF, hxU⟩ ⟨y, hyF, hyV⟩
  cases x with | mk α₁ β₁ =>
  cases y with | mk α₂ β₂ =>
  change α₁ = α at hxF
  change α₂ = α at hyF
  subst α₁; subst α₂
  let top : UpperSetSigma ι := ⟨α, ⟨α, le_rfl⟩⟩
  have htopU : top ∈ U := hUo hxU β₁.property
  have htopV : top ∈ V := hVo hyV β₂.property
  exact ⟨top, rfl, htopU, htopV⟩

theorem connectedComponent_eq_fiber (p : UpperSetSigma ι) :
    connectedComponent p = {q : UpperSetSigma ι | q.idx = p.idx} := by
  refine Subset.antisymm ?_ ?_
  · have hcl : IsClopen {q : UpperSetSigma ι | q.idx = p.idx} :=
      ⟨isClosed_fiber p.idx, isOpen_fiber p.idx⟩
    exact hcl.connectedComponent_subset rfl
  · exact (isPreconnected_fiber p.idx).subset_connectedComponent rfl

theorem isOpen_principal (p : UpperSetSigma ι) :
    IsOpen {q : UpperSetSigma ι | q.idx = p.idx ∧ p.el.val ≤ q.el.val} := by
  rintro α β γ ⟨h1, h2⟩ hβγ
  exact ⟨h1, h2.trans hβγ⟩

/-- Specialization order on `UpperSetSigma ι`. -/
theorem mem_open_iff_le (p q : UpperSetSigma ι) :
    (∀ U : Set (UpperSetSigma ι), IsOpen U → p ∈ U → q ∈ U) ↔
      q.idx = p.idx ∧ p.el.val ≤ q.el.val := by
  constructor
  · intro h
    exact h _ (isOpen_principal p) ⟨rfl, le_rfl⟩
  · rintro ⟨h, hle⟩ U hUo hpU
    cases p with | mk α₁ β₁ =>
    cases q with | mk α₂ β₂ =>
    dsimp only at h hle
    subst h
    exact hUo hpU hle

instance instT0Space : T0Space (UpperSetSigma ι) where
  t0 x y hxy := by
    have h1 : ∀ U : Set (UpperSetSigma ι), IsOpen U → x ∈ U → y ∈ U := fun U hUo hxU ↦
      mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds hxU)
    have h2 : ∀ U : Set (UpperSetSigma ι), IsOpen U → y ∈ U → x ∈ U := fun U hUo hyU ↦
      mem_of_mem_nhds (hxy ▸ hUo.mem_nhds hyU)
    obtain ⟨h1eq, h1le⟩ := (mem_open_iff_le x y).mp h1
    obtain ⟨_, h2le⟩ := (mem_open_iff_le y x).mp h2
    exact ext h1eq.symm (le_antisymm h1le h2le)

instance instAlexandrovDiscrete : AlexandrovDiscrete (UpperSetSigma ι) where
  isOpen_sInter _ hS := fun h hle U hUS ↦ hS U hUS (h U hUS) hle

/-- Every self-homeomorphism of `UpperSetSigma ι` (for well-founded `ι`) is the identity. -/
theorem homeo_eq_id [WellFoundedLT ι] (e : UpperSetSigma ι ≃ₜ UpperSetSigma ι)
    (p : UpperSetSigma ι) : e p = p := by
  cases p with | mk α β =>
  have hcomp : ∀ x : UpperSetSigma ι, (e x).idx = (e ⟨x.idx, ⟨x.idx, le_rfl⟩⟩).idx := fun x ↦ by
    have hx : x ∈ connectedComponent ⟨x.idx, ⟨x.idx, le_rfl⟩⟩ := by
      rw [connectedComponent_eq_fiber]; rfl
    have hex : e x ∈ connectedComponent (e ⟨x.idx, ⟨x.idx, le_rfl⟩⟩) := by
      exact e.continuous.image_connectedComponent_subset _ ⟨x, hx, rfl⟩
    rw [connectedComponent_eq_fiber] at hex
    exact hex
  let α' : ι := (e ⟨α, ⟨α, le_rfl⟩⟩).idx
  have hle_iff : ∀ x y : Set.Iic α, x ≤ y ↔ (e ⟨α, x⟩).el.val ≤ (e ⟨α, y⟩).el.val :=
    fun x y ↦ by
      constructor
      · intro hxy
        have h1 : ∀ U, IsOpen U → (⟨α, x⟩ : UpperSetSigma ι) ∈ U → ⟨α, y⟩ ∈ U :=
          (mem_open_iff_le ⟨α, x⟩ ⟨α, y⟩).mpr ⟨rfl, hxy⟩
        have h2 : ∀ V, IsOpen V → e ⟨α, x⟩ ∈ V → e ⟨α, y⟩ ∈ V :=
          fun V hVo hxV ↦ h1 (e ⁻¹' V) (hVo.preimage e.continuous) hxV
        exact ((mem_open_iff_le (e ⟨α, x⟩) (e ⟨α, y⟩)).mp h2).2
      · intro hxy
        have hx1 : (e ⟨α, x⟩).idx = α' := hcomp ⟨α, x⟩
        have hy1 : (e ⟨α, y⟩).idx = α' := hcomp ⟨α, y⟩
        have h2 : ∀ V, IsOpen V → e ⟨α, x⟩ ∈ V → e ⟨α, y⟩ ∈ V :=
          (mem_open_iff_le (e ⟨α, x⟩) (e ⟨α, y⟩)).mpr ⟨hy1.trans hx1.symm, hxy⟩
        have h1 : ∀ U, IsOpen U → (⟨α, x⟩ : UpperSetSigma ι) ∈ U → ⟨α, y⟩ ∈ U :=
          fun U hUo hxU ↦ by
            have := h2 (e.symm ⁻¹' U) (hUo.preimage e.symm.continuous) (by simpa using hxU)
            simpa using this
        exact ((mem_open_iff_le ⟨α, x⟩ ⟨α, y⟩).mp h1).2
  have hmem_inv : ∀ y : Set.Iic α', (e.symm ⟨α', y⟩).idx = α := fun y ↦ by
    have h1 : (⟨α', y⟩ : UpperSetSigma ι) ∈ connectedComponent (e ⟨α, ⟨α, le_rfl⟩⟩) := by
      rw [connectedComponent_eq_fiber]; rfl
    have h2 : e.symm ⟨α', y⟩ ∈ connectedComponent (e.symm (e ⟨α, ⟨α, le_rfl⟩⟩)) :=
      e.symm.continuous.image_connectedComponent_subset _ ⟨⟨α', y⟩, h1, rfl⟩
    rw [e.symm_apply_apply, connectedComponent_eq_fiber] at h2
    exact h2
  let toF : Set.Iic α → Set.Iic α' := fun x ↦
    ⟨(e ⟨α, x⟩).el.val, le_of_le_of_eq (e ⟨α, x⟩).el.property (hcomp ⟨α, x⟩)⟩
  let invF : Set.Iic α' → Set.Iic α := fun y ↦
    ⟨(e.symm ⟨α', y⟩).el.val, le_of_le_of_eq (e.symm ⟨α', y⟩).el.property (hmem_inv y)⟩
  have hleft : Function.LeftInverse invF toF := fun x ↦ by
    apply Subtype.ext
    change (e.symm ⟨α', toF x⟩).el.val = x.val
    have h1 : (⟨α', toF x⟩ : UpperSetSigma ι) = e ⟨α, x⟩ :=
      ext (hcomp ⟨α, x⟩).symm rfl
    rw [h1, e.symm_apply_apply]
  have hright : Function.RightInverse invF toF := fun y ↦ by
    apply Subtype.ext
    change (e ⟨α, invF y⟩).el.val = y.val
    have h1 : (⟨α, invF y⟩ : UpperSetSigma ι) = e.symm ⟨α', y⟩ := ext (hmem_inv y).symm rfl
    rw [h1, e.apply_symm_apply]
  have htoF_le : ∀ x : Set.Iic α, x.val ≤ (toF x).val := by
    intro x
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      by_contra hlt
      push Not at hlt
      let x' : Set.Iic α := ⟨(toF x).val, le_trans (le_of_lt hlt) x.property⟩
      have hx'_lt : x' < x := hlt
      have h1 : x'.val ≤ (toF x').val := ih x' hx'_lt
      have h2 : (toF x').val < (toF x).val := by
        by_contra hge
        push Not at hge
        exact not_lt_of_ge ((hle_iff x x').mpr hge) hx'_lt
      exact not_lt_of_ge h1 h2
  have hinvF_le : ∀ y : Set.Iic α', y.val ≤ (invF y).val := by
    intro y
    induction y using WellFoundedLT.induction with
    | ind y ih =>
      by_contra hlt
      push Not at hlt
      let y' : Set.Iic α' := ⟨(invF y).val, le_trans (le_of_lt hlt) y.property⟩
      have hy'_lt : y' < y := hlt
      have h1 : y'.val ≤ (invF y').val := ih y' hy'_lt
      have h2 : (invF y').val < (invF y).val := by
        by_contra hge
        push Not at hge
        have : (toF (invF y)).val ≤ (toF (invF y')).val := (hle_iff (invF y) (invF y')).mp hge
        rw [hright y, hright y'] at this
        exact not_lt_of_ge this hy'_lt
      exact not_lt_of_ge h1 h2
  have hα_eq : α' = α :=
    le_antisymm ((hinvF_le ⟨α', le_rfl⟩).trans (invF ⟨α', le_rfl⟩).property)
      ((htoF_le ⟨α, le_rfl⟩).trans (toF ⟨α, le_rfl⟩).property)
  have hel_eq : (toF β).val = β.val := by
    apply le_antisymm
    · have := hinvF_le (toF β)
      rwa [hleft β] at this
    · exact htoF_le β
  exact ext ((hcomp ⟨α, β⟩).trans hα_eq) hel_eq

/-- If `ι` is well-founded, `UpperSetSigma ι` is rigid. -/
theorem rigidSpace [WellFoundedLT ι] : RigidSpace (UpperSetSigma ι) :=
  ⟨fun e ↦ Homeomorph.ext (homeo_eq_id e)⟩

end UpperSetSigma

/-! ### 3. Rigid supercontinuum upper-set sum -/

/-- A well-ordered type of cardinality `2 ^ (2 ^ 𝔠)` in `Type 0`. -/
structure SupercontinuumWellOrder : Type where
  /-- Underlying subset of `Set (Set ℝ)`. -/
  val : Set (Set (Set ℝ))

namespace SupercontinuumWellOrder

/-- First distinct element of `SupercontinuumWellOrder`. -/
def zero : SupercontinuumWellOrder := ⟨∅⟩

/-- Second distinct element of `SupercontinuumWellOrder`. -/
def one : SupercontinuumWellOrder := ⟨Set.univ⟩

theorem zero_ne_one : zero ≠ one := fun h ↦ Set.empty_ne_univ (congrArg val h)

open scoped Classical in
noncomputable instance instLinearOrder : LinearOrder SupercontinuumWellOrder :=
  linearOrderOfSTO WellOrderingRel

instance instWellFoundedLT : WellFoundedLT SupercontinuumWellOrder :=
  ⟨(IsWellOrder.wf (α := SupercontinuumWellOrder) (r := WellOrderingRel)).apply⟩

theorem card_gt : (2 : Cardinal) ^ Cardinal.continuum < Cardinal.mk SupercontinuumWellOrder := by
  let e : SupercontinuumWellOrder ≃ Set (Set (Set ℝ)) :=
    { toFun := val, invFun := mk, left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e]
  calc (2 : Cardinal) ^ Cardinal.continuum
      = 2 ^ Cardinal.mk ℝ := by rw [Cardinal.mk_real]
    _ = Cardinal.mk (Set ℝ) := (Cardinal.mk_set (α := ℝ)).symm
    _ < 2 ^ Cardinal.mk (Set ℝ) := Cardinal.cantor _
    _ = Cardinal.mk (Set (Set ℝ)) := (Cardinal.mk_set (α := Set ℝ)).symm
    _ < 2 ^ Cardinal.mk (Set (Set ℝ)) := Cardinal.cantor _
    _ = Cardinal.mk (Set (Set (Set ℝ))) := (Cardinal.mk_set (α := Set (Set ℝ))).symm

end SupercontinuumWellOrder

/-- Disjoint union of initial upper-set chains over a well-order of cardinality `2 ^ (2 ^ 𝔠)`. -/
abbrev RigidSupercontinuumUpperSetSum : Type := UpperSetSigma SupercontinuumWellOrder

namespace RigidSupercontinuumUpperSetSum

/-- Top element of fiber `α`. -/
def topOf (α : SupercontinuumWellOrder) : RigidSupercontinuumUpperSetSum :=
  ⟨α, ⟨α, mem_Iic.mpr le_rfl⟩⟩

instance instNonempty : Nonempty RigidSupercontinuumUpperSetSum :=
  ⟨topOf SupercontinuumWellOrder.zero⟩

instance instNontrivial : Nontrivial RigidSupercontinuumUpperSetSum :=
  ⟨⟨topOf SupercontinuumWellOrder.zero, topOf SupercontinuumWellOrder.one,
    fun h ↦ SupercontinuumWellOrder.zero_ne_one (congrArg UpperSetSigma.idx h)⟩⟩

instance instRigidSpace : RigidSpace RigidSupercontinuumUpperSetSum :=
  UpperSetSigma.rigidSpace

theorem not_cardinalityAtMostTwoToContinuum :
    ¬ (Cardinal.mk RigidSupercontinuumUpperSetSum ≤ (2 : Cardinal) ^ Cardinal.continuum) := by
  intro hle
  have hinj : Function.Injective topOf := fun _ _ h ↦ congrArg UpperSetSigma.idx h
  have h1 : Cardinal.mk SupercontinuumWellOrder ≤ Cardinal.mk RigidSupercontinuumUpperSetSum :=
    Cardinal.mk_le_of_injective hinj
  exact not_lt_of_ge (h1.trans hle) SupercontinuumWellOrder.card_gt

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum RigidSupercontinuumUpperSetSum := by
  rintro ⟨B, hB, hBcard⟩
  have hpick : ∀ α : SupercontinuumWellOrder,
      ∃ U ∈ B, topOf α ∈ U ∧
        U ⊆ {p : RigidSupercontinuumUpperSetSum | p.idx = α} := fun α ↦ by
    have hfib : IsOpen {p : RigidSupercontinuumUpperSetSum | p.idx = α} :=
      UpperSetSigma.isOpen_fiber α
    obtain ⟨U, hUB, hmem, hsub⟩ := hB.mem_nhds_iff.mp
      (hfib.mem_nhds (rfl : (topOf α).idx = α))
    exact ⟨U, hUB, hmem, hsub⟩
  choose f hfB hfmem hfsub using hpick
  have hfinj : Function.Injective (fun α ↦ (⟨f α, hfB α⟩ : B)) := by
    intro α₁ α₂ h
    have heq : f α₁ = f α₂ := congrArg Subtype.val h
    have hmem : topOf α₁ ∈ f α₂ := heq ▸ hfmem α₁
    exact hfsub α₂ hmem
  have h1 : Cardinal.mk SupercontinuumWellOrder ≤ Cardinal.continuum :=
    (Cardinal.mk_le_of_injective hfinj).trans hBcard
  have h2 : Cardinal.continuum < (2 : Cardinal) ^ Cardinal.continuum :=
    Cardinal.cantor Cardinal.continuum
  exact not_lt_of_ge h1 (h2.trans SupercontinuumWellOrder.card_gt)

theorem not_countableChainCondition :
    ¬ (∀ S : Set (Set RigidSupercontinuumUpperSetSum),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let S : Set (Set RigidSupercontinuumUpperSetSum) :=
    range fun α : SupercontinuumWellOrder ↦ {p : RigidSupercontinuumUpperSetSum | p.idx = α}
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨α, rfl⟩
    exact ⟨UpperSetSigma.isOpen_fiber α, ⟨topOf α, rfl⟩⟩) (by
    rintro _ ⟨α₁, rfl⟩ _ ⟨α₂, rfl⟩ hne
    rw [Function.onFun, id, id, Set.disjoint_left]
    intro p hp1 hp2
    exact hne (by rw [← hp1, hp2]))
  have hinj : Function.Injective (fun α : SupercontinuumWellOrder ↦
      (⟨{p : RigidSupercontinuumUpperSetSum | p.idx = α}, ⟨α, rfl⟩⟩ : S)) := by
    intro α₁ α₂ h
    have heq : {p : RigidSupercontinuumUpperSetSum | p.idx = α₁} =
        {p : RigidSupercontinuumUpperSetSum | p.idx = α₂} := congrArg Subtype.val h
    have hmem : topOf α₁ ∈ {p : RigidSupercontinuumUpperSetSum | p.idx = α₂} := by
      rw [← heq]
      rfl
    exact hmem
  have : Countable S := hSc.to_subtype
  have h1 : Cardinal.mk SupercontinuumWellOrder ≤ Cardinal.aleph0 :=
    (Cardinal.mk_le_of_injective hinj).trans Cardinal.mk_le_aleph0
  have h2 : Cardinal.aleph0 < (2 : Cardinal) ^ Cardinal.continuum :=
    lt_of_le_of_lt Cardinal.aleph0_le_continuum (Cardinal.cantor Cardinal.continuum)
  exact not_lt_of_ge h1 (h2.trans SupercontinuumWellOrder.card_gt)

theorem not_preconnectedSpace : ¬ PreconnectedSpace RigidSupercontinuumUpperSetSum := by
  intro hconn
  let F : Set RigidSupercontinuumUpperSetSum := {p | p.idx = SupercontinuumWellOrder.zero}
  have hcl : IsClopen F := ⟨UpperSetSigma.isClosed_fiber _, UpperSetSigma.isOpen_fiber _⟩
  rcases isClopen_iff.mp hcl with he | hu
  · have hmem : topOf SupercontinuumWellOrder.zero ∈ F := rfl
    rw [he] at hmem
    exact hmem
  · have hmem : topOf SupercontinuumWellOrder.one ∈ F := by
      rw [hu]; trivial
    exact SupercontinuumWellOrder.zero_ne_one hmem.symm

theorem not_t1Space : ¬ T1Space RigidSupercontinuumUpperSetSum := by
  intro hT1
  obtain ⟨α, β, hlt⟩ : ∃ α β : SupercontinuumWellOrder, β < α := by
    by_cases h : SupercontinuumWellOrder.zero < SupercontinuumWellOrder.one
    · exact ⟨SupercontinuumWellOrder.one, SupercontinuumWellOrder.zero, h⟩
    · exact ⟨SupercontinuumWellOrder.zero, SupercontinuumWellOrder.one,
        lt_of_le_of_ne (not_lt.mp h) SupercontinuumWellOrder.zero_ne_one.symm⟩
  let p : RigidSupercontinuumUpperSetSum := ⟨α, ⟨β, mem_Iic.mpr (le_of_lt hlt)⟩⟩
  let q : RigidSupercontinuumUpperSetSum := topOf α
  have hpo : IsOpen ({q}ᶜ : Set RigidSupercontinuumUpperSetSum) :=
    (isClosed_singleton (x := q)).isOpen_compl
  have hpmem : p ∈ ({q}ᶜ : Set RigidSupercontinuumUpperSetSum) := by
    intro heq
    have h1 : β = α := congrArg (fun x : RigidSupercontinuumUpperSetSum ↦ x.el.val) heq
    exact ne_of_lt hlt h1
  have hqmem : q ∈ ({q}ᶜ : Set RigidSupercontinuumUpperSetSum) :=
    hpo hpmem (le_of_lt hlt)
  exact hqmem rfl

end RigidSupercontinuumUpperSetSum

/-! ### 4. Rigid non-countably-tight space (`~countable-tightness, rigid`) -/

/-- One-point Lindelöfication of `UpperSetSigma OmegaOne`: `pt` has neighbourhoods omitting
only countably many fibers. -/
inductive RigidNonCountablyTight : Type
  | pt
  | fiber (p : UpperSetSigma OmegaOne)

namespace RigidNonCountablyTight

instance instTopologicalSpace : TopologicalSpace RigidNonCountablyTight where
  IsOpen U :=
    @IsOpen (UpperSetSigma OmegaOne) _ (fiber ⁻¹' U) ∧
    (pt ∈ U → ∃ E : Set OmegaOne, E.Countable ∧
      ∀ p : UpperSetSigma OmegaOne, p.idx ∉ E → fiber p ∈ U)
  isOpen_univ := ⟨@isOpen_univ (UpperSetSigma OmegaOne) _,
    fun _ ↦ ⟨∅, countable_empty, fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hs ht :=
    ⟨@IsOpen.inter (UpperSetSigma OmegaOne) _ _ _ hs.1 ht.1, fun h ↦ by
      obtain ⟨Es, hEsc, hFs⟩ := hs.2 h.1
      obtain ⟨Et, hEtc, hFt⟩ := ht.2 h.2
      exact ⟨Es ∪ Et, hEsc.union hEtc, fun p hp ↦
        ⟨hFs p fun h' ↦ hp (Or.inl h'), hFt p fun h' ↦ hp (Or.inr h')⟩⟩⟩
  isOpen_sUnion _ hS :=
    ⟨by
      rw [preimage_sUnion]
      exact @isOpen_biUnion (UpperSetSigma OmegaOne) _ _ _ _ fun U hUS ↦ (hS U hUS).1,
     fun ⟨U, hUS, hU⟩ ↦ by
      obtain ⟨E, hEc, hF⟩ := (hS U hUS).2 hU
      exact ⟨E, hEc, fun p hp ↦ ⟨U, hUS, hF p hp⟩⟩⟩

instance instNonempty : Nonempty RigidNonCountablyTight := ⟨pt⟩

instance instNontrivial : Nontrivial RigidNonCountablyTight :=
  ⟨⟨pt, fiber ⟨⊥, ⟨⊥, mem_Iic.mpr le_rfl⟩⟩, by simp⟩⟩

theorem fiber_injective : Function.Injective fiber := fun _ _ h ↦ by cases h; rfl

theorem isOpenEmbedding_fiber : IsOpenEmbedding fiber := by
  refine ⟨⟨?_, fiber_injective⟩, ?_⟩
  · refine { eq_induced := ?_ }
    ext U
    constructor
    · intro hUo
      refine ⟨fiber '' U, ⟨?_, fun h ↦ ?_⟩, preimage_image_eq U fiber_injective⟩
      · rwa [preimage_image_eq U fiber_injective]
      · obtain ⟨_, _, h2⟩ := h; cases h2
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.1
  · refine ⟨fun {_ _ _} _ _ ↦ ⟨_, rfl⟩, fun h ↦ ?_⟩
    obtain ⟨_, h2⟩ := h; cases h2

theorem has_smallest_open_iff (x : RigidNonCountablyTight) :
    (∃ U : Set RigidNonCountablyTight, IsOpen U ∧ x ∈ U ∧
        ∀ V : Set RigidNonCountablyTight, IsOpen V → x ∈ V → U ⊆ V) ↔
      x ≠ pt := by
  constructor
  · rintro ⟨U, hUo, hxU, hmin⟩ rfl
    obtain ⟨E, hEc, hF⟩ := hUo.2 hxU
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hEc
    let α' : OmegaOne := Order.succ α
    have hα' : α' ∉ E := fun h ↦ not_lt_of_ge (hα h) (Order.lt_succ α)
    let V : Set RigidNonCountablyTight :=
      {q | ∀ p : UpperSetSigma OmegaOne, q = fiber p → p.idx ≠ α'}
    have hVo : IsOpen V := by
      refine ⟨?_, fun _ ↦ ⟨{α'}, countable_singleton α', fun p hp _ heq ↦ by
        cases heq; exact hp⟩⟩
      have hpre : fiber ⁻¹' V = {p : UpperSetSigma OmegaOne | p.idx = α'}ᶜ := by
        ext p; simp [V]
      change @IsOpen (UpperSetSigma OmegaOne) _ (fiber ⁻¹' V)
      rw [hpre]
      exact (UpperSetSigma.isClosed_fiber α').isOpen_compl
    have hptV : (pt : RigidNonCountablyTight) ∈ V := fun _ h ↦ by cases h
    have hmem : fiber ⟨α', ⟨α', mem_Iic.mpr le_rfl⟩⟩ ∈ U :=
      hF ⟨α', ⟨α', mem_Iic.mpr le_rfl⟩⟩ hα'
    exact (hmin V hVo hptV hmem) ⟨α', ⟨α', mem_Iic.mpr le_rfl⟩⟩ rfl rfl
  · intro hne
    cases x with
    | pt => exact absurd rfl hne
    | fiber p =>
      let W : Set (UpperSetSigma OmegaOne) := {q | q.idx = p.idx ∧ p.el.val ≤ q.el.val}
      refine ⟨fiber '' W, isOpenEmbedding_fiber.isOpenMap W (UpperSetSigma.isOpen_principal p),
        ⟨p, ⟨rfl, le_rfl⟩, rfl⟩, fun V hVo hpV ↦ ?_⟩
      rintro _ ⟨q, hqW, rfl⟩
      exact (UpperSetSigma.mem_open_iff_le p q).mpr hqW (fiber ⁻¹' V) hVo.1 hpV

instance instRigidSpace : RigidSpace RigidNonCountablyTight := by
  refine ⟨fun e ↦ ?_⟩
  have he_pt : e pt = pt := by
    by_contra hne
    obtain ⟨U, hUo, hmem, hmin⟩ := (has_smallest_open_iff (e pt)).mpr hne
    have h2 : ∃ W : Set RigidNonCountablyTight, IsOpen W ∧ pt ∈ W ∧
        ∀ V, IsOpen V → pt ∈ V → W ⊆ V :=
      ⟨e ⁻¹' U, hUo.preimage e.continuous, hmem, fun V hVo hptV x hx ↦ by
        have hsub := hmin (e.symm ⁻¹' V) (hVo.preimage e.symm.continuous) (by simpa using hptV)
        simpa using hsub hx⟩
    exact (has_smallest_open_iff pt).mp h2 rfl
  have he_fib : ∀ p : UpperSetSigma OmegaOne, ∃ q, e (fiber p) = fiber q := fun p ↦ by
    cases h : e (fiber p) with
    | pt =>
      have : fiber p = pt := e.injective (h.trans he_pt.symm)
      cases this
    | fiber q => exact ⟨q, rfl⟩
  have hes_fib : ∀ q : UpperSetSigma OmegaOne, ∃ p, e.symm (fiber q) = fiber p := fun q ↦ by
    cases h : e.symm (fiber q) with
    | pt =>
      have := congrArg e h
      simp [he_pt] at this
    | fiber p => exact ⟨p, rfl⟩
  let f : UpperSetSigma OmegaOne → UpperSetSigma OmegaOne :=
    fun p ↦ Classical.choose (he_fib p)
  let g : UpperSetSigma OmegaOne → UpperSetSigma OmegaOne :=
    fun q ↦ Classical.choose (hes_fib q)
  have hf : ∀ p, fiber (f p) = e (fiber p) := fun p ↦ (Classical.choose_spec (he_fib p)).symm
  have hg : ∀ q, fiber (g q) = e.symm (fiber q) := fun q ↦ (Classical.choose_spec (hes_fib q)).symm
  let e' : UpperSetSigma OmegaOne ≃ₜ UpperSetSigma OmegaOne :=
    { toFun := f
      invFun := g
      left_inv := fun p ↦ fiber_injective (by rw [hg, hf, e.symm_apply_apply])
      right_inv := fun q ↦ fiber_injective (by rw [hf, hg, e.apply_symm_apply])
      continuous_toFun := by
        rw [isOpenEmbedding_fiber.isInducing.continuous_iff]
        have hcomp : fiber ∘ f = e ∘ fiber := funext hf
        rw [hcomp]
        exact e.continuous.comp isOpenEmbedding_fiber.continuous
      continuous_invFun := by
        rw [isOpenEmbedding_fiber.isInducing.continuous_iff]
        have hcomp : fiber ∘ g = e.symm ∘ fiber := funext hg
        rw [hcomp]
        exact e.symm.continuous.comp isOpenEmbedding_fiber.continuous }
  ext x
  cases x with
  | pt => exact he_pt
  | fiber p =>
    have hfp : f p = p := UpperSetSigma.homeo_eq_id e' p
    rw [← hf p, hfp]
    rfl

theorem not_countablyTightSpace : ¬ CountablyTightSpace RigidNonCountablyTight := by
  intro hCT
  let A : Set RigidNonCountablyTight := range fiber
  have hcl : (pt : RigidNonCountablyTight) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hpt
    obtain ⟨E, hEc, hF⟩ := hUo.2 hpt
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hEc
    have hα' : Order.succ α ∉ E := fun h ↦ not_lt_of_ge (hα h) (Order.lt_succ α)
    exact ⟨fiber ⟨Order.succ α, ⟨Order.succ α, mem_Iic.mpr le_rfl⟩⟩, hF _ hα', ⟨_, rfl⟩⟩
  obtain ⟨C, hCA, hCc, hptC⟩ := hCT.out A pt hcl
  let E : Set OmegaOne := (fun x : RigidNonCountablyTight ↦
    match x with | fiber p => p.idx | pt => ⊥) '' C
  have hEc : E.Countable := hCc.image _
  let U : Set RigidNonCountablyTight :=
    {x | ∀ p : UpperSetSigma OmegaOne, x = fiber p → p.idx ∉ E}
  have hUo : IsOpen U := by
    refine ⟨?_, fun _ ↦ ⟨E, hEc, fun p hp _ heq ↦ by cases heq; exact hp⟩⟩
    rintro α β γ h _ p heq
    cases heq
    exact h ⟨α, β⟩ rfl
  have hptU : (pt : RigidNonCountablyTight) ∈ U := fun _ h ↦ by cases h
  obtain ⟨x, hxU, hxC⟩ := mem_closure_iff.mp hptC U hUo hptU
  obtain ⟨p, rfl⟩ := hCA hxC
  exact hxU p rfl ⟨fiber p, hxC, rfl⟩

instance instT0Space : T0Space RigidNonCountablyTight where
  t0 x y hxy := by
    cases x with
    | pt =>
      cases y with
      | pt => rfl
      | fiber p =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hpt : (pt : RigidNonCountablyTight) ∈ range fiber :=
          mem_of_mem_nhds (hxy ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hpt; cases h
    | fiber p =>
      cases y with
      | pt =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hpt : (pt : RigidNonCountablyTight) ∈ range fiber :=
          mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hpt; cases h
      | fiber q =>
        have h1 : Inseparable p q := by
          change 𝓝 p = 𝓝 q
          rw [isOpenEmbedding_fiber.isInducing.nhds_eq_comap,
            isOpenEmbedding_fiber.isInducing.nhds_eq_comap]
          exact congrArg (Filter.comap fiber) hxy
        exact congrArg fiber (UpperSetSigma.instT0Space.t0 h1)

theorem not_alexandrovDiscrete : ¬ AlexandrovDiscrete RigidNonCountablyTight := by
  intro hA
  have hsmall : ∃ U : Set RigidNonCountablyTight, IsOpen U ∧ pt ∈ U ∧
      ∀ V, IsOpen V → pt ∈ V → U ⊆ V := by
    let S : Set (Set RigidNonCountablyTight) := {V | IsOpen V ∧ pt ∈ V}
    exact ⟨⋂₀ S, hA.isOpen_sInter S fun _ h ↦ h.1, fun _ h ↦ h.2,
      fun V hVo hptV ↦ sInter_subset_of_mem ⟨hVo, hptV⟩⟩
  exact (has_smallest_open_iff pt).mp hsmall rfl

end RigidNonCountablyTight

/-! ### 5. Rigid non-coherent space (`~coherent, rigid`) -/

/-- Two-limit-point extension of `UpperSetSigma ℕ`:
`limAll` has neighbourhoods containing all fibers `n ≥ N`, while `limEven` has neighbourhoods
containing all even fibers `2 * n ≥ N`. -/
inductive RigidNonCoherent : Type
  | limAll
  | limEven
  | fiber (p : UpperSetSigma ℕ)

namespace RigidNonCoherent

instance instTopologicalSpace : TopologicalSpace RigidNonCoherent where
  IsOpen U :=
    @IsOpen (UpperSetSigma ℕ) _ (fiber ⁻¹' U) ∧
    (limAll ∈ U → ∃ N : ℕ, ∀ p : UpperSetSigma ℕ, N ≤ p.idx → fiber p ∈ U) ∧
    (limEven ∈ U → ∃ N : ℕ, ∀ p : UpperSetSigma ℕ, N ≤ p.idx → Even p.idx → fiber p ∈ U)
  isOpen_univ := ⟨@isOpen_univ (UpperSetSigma ℕ) _,
    fun _ ↦ ⟨0, fun _ _ ↦ trivial⟩, fun _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hs ht :=
    ⟨@IsOpen.inter (UpperSetSigma ℕ) _ _ _ hs.1 ht.1,
     fun h ↦ by
      obtain ⟨N₁, hN₁⟩ := hs.2.1 h.1
      obtain ⟨N₂, hN₂⟩ := ht.2.1 h.2
      exact ⟨max N₁ N₂, fun p hp ↦
        ⟨hN₁ p (le_trans (le_max_left _ _) hp), hN₂ p (le_trans (le_max_right _ _) hp)⟩⟩,
     fun h ↦ by
      obtain ⟨N₁, hN₁⟩ := hs.2.2 h.1
      obtain ⟨N₂, hN₂⟩ := ht.2.2 h.2
      exact ⟨max N₁ N₂, fun p hp hev ↦
        ⟨hN₁ p (le_trans (le_max_left _ _) hp) hev, hN₂ p (le_trans (le_max_right _ _) hp) hev⟩⟩⟩
  isOpen_sUnion _ hS :=
    ⟨by
      rw [preimage_sUnion]
      exact @isOpen_biUnion (UpperSetSigma ℕ) _ _ _ _ fun U hUS ↦ (hS U hUS).1,
     fun ⟨U, hUS, hU⟩ ↦ by
      obtain ⟨N, hN⟩ := (hS U hUS).2.1 hU
      exact ⟨N, fun p hp ↦ ⟨U, hUS, hN p hp⟩⟩,
     fun ⟨U, hUS, hU⟩ ↦ by
      obtain ⟨N, hN⟩ := (hS U hUS).2.2 hU
      exact ⟨N, fun p hp hev ↦ ⟨U, hUS, hN p hp hev⟩⟩⟩

instance instNonempty : Nonempty RigidNonCoherent := ⟨limAll⟩

instance instNontrivial : Nontrivial RigidNonCoherent :=
  ⟨⟨limAll, limEven, by simp⟩⟩

theorem fiber_injective : Function.Injective fiber := fun _ _ h ↦ by cases h; rfl

theorem isOpenEmbedding_fiber : IsOpenEmbedding fiber := by
  refine ⟨⟨?_, fiber_injective⟩, ?_⟩
  · refine { eq_induced := ?_ }
    ext U
    constructor
    · intro hUo
      refine ⟨fiber '' U, ⟨?_, fun h ↦ ?_, fun h ↦ ?_⟩, preimage_image_eq U fiber_injective⟩
      · rwa [preimage_image_eq U fiber_injective]
      · obtain ⟨_, _, h2⟩ := h; cases h2
      · obtain ⟨_, _, h2⟩ := h; cases h2
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.1
  · refine ⟨fun {_ _ _} _ _ ↦ ⟨_, rfl⟩, fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨_, h2⟩ := h; cases h2
    · obtain ⟨_, h2⟩ := h; cases h2

theorem has_smallest_open_iff (x : RigidNonCoherent) :
    (∃ U : Set RigidNonCoherent, IsOpen U ∧ x ∈ U ∧
        ∀ V : Set RigidNonCoherent, IsOpen V → x ∈ V → U ⊆ V) ↔
      x ≠ limAll ∧ x ≠ limEven := by
  constructor
  · rintro ⟨U, hUo, hxU, hmin⟩
    refine ⟨?_, ?_⟩
    · rintro rfl
      obtain ⟨N, hN⟩ := hUo.2.1 hxU
      let V : Set RigidNonCoherent := {q | ∀ p : UpperSetSigma ℕ, q = fiber p → N + 1 ≤ p.idx}
      have hVo : IsOpen V :=
        ⟨fun {α β γ} h _ p heq ↦ by cases heq; exact h ⟨α, β⟩ rfl,
         fun _ ↦ ⟨N + 1, fun p hp _ heq ↦ by cases heq; exact hp⟩,
         fun _ ↦ ⟨N + 1, fun p hp _ _ heq ↦ by cases heq; exact hp⟩⟩
      let pN : UpperSetSigma ℕ := ⟨N, ⟨N, mem_Iic.mpr le_rfl⟩⟩
      have hmem : fiber pN ∈ U := hN pN le_rfl
      have hle : N + 1 ≤ N := hmin V hVo (fun _ h ↦ by cases h) hmem pN rfl
      omega
    · rintro rfl
      obtain ⟨N, hN⟩ := hUo.2.2 hxU
      let V : Set RigidNonCoherent := {q | ∀ p : UpperSetSigma ℕ, q = fiber p → 2 * N + 2 ≤ p.idx}
      have hVo : IsOpen V :=
        ⟨fun {α β γ} h _ p heq ↦ by cases heq; exact h ⟨α, β⟩ rfl,
         fun _ ↦ ⟨2 * N + 2, fun p hp _ heq ↦ by cases heq; exact hp⟩,
         fun _ ↦ ⟨2 * N + 2, fun p hp _ _ heq ↦ by cases heq; exact hp⟩⟩
      let p2N : UpperSetSigma ℕ := ⟨2 * N, ⟨2 * N, mem_Iic.mpr le_rfl⟩⟩
      have hmem : fiber p2N ∈ U :=
        hN p2N (by change N ≤ 2 * N; omega) ⟨N, by change 2 * N = N + N; omega⟩
      have hle : 2 * N + 2 ≤ 2 * N := hmin V hVo (fun _ h ↦ by cases h) hmem p2N rfl
      omega
  · rintro ⟨h1, h2⟩
    cases x with
    | limAll => exact absurd rfl h1
    | limEven => exact absurd rfl h2
    | fiber p =>
      let W : Set (UpperSetSigma ℕ) := {q | q.idx = p.idx ∧ p.el.val ≤ q.el.val}
      refine ⟨fiber '' W, isOpenEmbedding_fiber.isOpenMap W (UpperSetSigma.isOpen_principal p),
        ⟨p, ⟨rfl, le_rfl⟩, rfl⟩, fun V hVo hpV ↦ ?_⟩
      rintro _ ⟨q, hqW, rfl⟩
      exact (UpperSetSigma.mem_open_iff_le p q).mpr hqW (fiber ⁻¹' V) hVo.1 hpV

instance instRigidSpace : RigidSpace RigidNonCoherent := by
  refine ⟨fun e ↦ ?_⟩
  have hlim_mem : ∀ x : RigidNonCoherent,
      (x = limAll ∨ x = limEven) ↔ (e x = limAll ∨ e x = limEven) := fun x ↦ by
    have hiff : ∀ y, (y = limAll ∨ y = limEven) ↔
        ¬ (∃ U : Set RigidNonCoherent, IsOpen U ∧ y ∈ U ∧
            ∀ V, IsOpen V → y ∈ V → U ⊆ V) := fun y ↦ by
      rw [has_smallest_open_iff]
      tauto
    rw [hiff x, hiff (e x)]
    constructor <;> intro h ⟨U, hUo, hmem, hmin⟩
    · apply h
      exact ⟨e ⁻¹' U, hUo.preimage e.continuous, hmem, fun V hVo hxV z hz ↦ by
        have hsub := hmin (e.symm ⁻¹' V) (hVo.preimage e.symm.continuous) (by simpa using hxV)
        simpa using hsub hz⟩
    · apply h
      exact ⟨e.symm ⁻¹' U, hUo.preimage e.symm.continuous, by simpa using hmem,
        fun V hVo hexV z hz ↦ by
          have hsub := hmin (e ⁻¹' V) (hVo.preimage e.continuous) hexV
          have := hsub hz
          simpa using this⟩
  have he_fib : ∀ p : UpperSetSigma ℕ, ∃ q, e (fiber p) = fiber q := fun p ↦ by
    cases h : e (fiber p) with
    | limAll =>
      rcases (hlim_mem (fiber p)).mpr (Or.inl h) with h' | h' <;> cases h'
    | limEven =>
      rcases (hlim_mem (fiber p)).mpr (Or.inr h) with h' | h' <;> cases h'
    | fiber q => exact ⟨q, rfl⟩
  have hes_fib : ∀ q : UpperSetSigma ℕ, ∃ p, e.symm (fiber q) = fiber p := fun q ↦ by
    cases h : e.symm (fiber q) with
    | limAll =>
      have : e limAll = fiber q := by have := congrArg e h; simpa using this.symm
      rcases (hlim_mem limAll).mp (Or.inl rfl) with h' | h' <;> rw [this] at h' <;> cases h'
    | limEven =>
      have : e limEven = fiber q := by have := congrArg e h; simpa using this.symm
      rcases (hlim_mem limEven).mp (Or.inr rfl) with h' | h' <;> rw [this] at h' <;> cases h'
    | fiber p => exact ⟨p, rfl⟩
  let f : UpperSetSigma ℕ → UpperSetSigma ℕ := fun p ↦ Classical.choose (he_fib p)
  let g : UpperSetSigma ℕ → UpperSetSigma ℕ := fun q ↦ Classical.choose (hes_fib q)
  have hf : ∀ p, fiber (f p) = e (fiber p) := fun p ↦ (Classical.choose_spec (he_fib p)).symm
  have hg : ∀ q, fiber (g q) = e.symm (fiber q) := fun q ↦ (Classical.choose_spec (hes_fib q)).symm
  let e' : UpperSetSigma ℕ ≃ₜ UpperSetSigma ℕ :=
    { toFun := f
      invFun := g
      left_inv := fun p ↦ fiber_injective (by rw [hg, hf, e.symm_apply_apply])
      right_inv := fun q ↦ fiber_injective (by rw [hf, hg, e.apply_symm_apply])
      continuous_toFun := by
        rw [isOpenEmbedding_fiber.isInducing.continuous_iff]
        have hcomp : fiber ∘ f = e ∘ fiber := funext hf
        rw [hcomp]
        exact e.continuous.comp isOpenEmbedding_fiber.continuous
      continuous_invFun := by
        rw [isOpenEmbedding_fiber.isInducing.continuous_iff]
        have hcomp : fiber ∘ g = e.symm ∘ fiber := funext hg
        rw [hcomp]
        exact e.symm.continuous.comp isOpenEmbedding_fiber.continuous }
  have he_on_fib : ∀ p : UpperSetSigma ℕ, e (fiber p) = fiber p := fun p ↦ by
    have hfp : f p = p := UpperSetSigma.homeo_eq_id e' p
    rw [← hf p, hfp]
  let OddFib : Set RigidNonCoherent := {q | ∃ p : UpperSetSigma ℕ, q = fiber p ∧ Odd p.idx}
  have hlimAll_cl : limAll ∈ closure OddFib := by
    rw [mem_closure_iff]
    intro U hUo hmem
    obtain ⟨N, hN⟩ := hUo.2.1 hmem
    let pOdd : UpperSetSigma ℕ := ⟨2 * N + 1, ⟨2 * N + 1, mem_Iic.mpr le_rfl⟩⟩
    refine ⟨fiber pOdd, hN pOdd (by change N ≤ 2 * N + 1; omega), ⟨pOdd, rfl, ⟨N, rfl⟩⟩⟩
  have hlimEven_ncl : limEven ∉ closure OddFib := by
    rw [mem_closure_iff]
    push Not
    let U : Set RigidNonCoherent :=
      {q | q = limEven ∨ ∃ p : UpperSetSigma ℕ, q = fiber p ∧ Even p.idx}
    refine ⟨U, ⟨?_, fun h ↦ ?_, fun _ ↦ ⟨0, fun p _ hev ↦ Or.inr ⟨p, rfl, hev⟩⟩⟩, Or.inl rfl, ?_⟩
    · rintro α β γ (h | ⟨p, hp, hev⟩) _
      · cases h
      · cases hp
        exact Or.inr ⟨⟨α, γ⟩, rfl, hev⟩
    · rcases h with h | ⟨_, h, _⟩ <;> cases h
    · ext x
      simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
      rintro (rfl | ⟨p, rfl, hev⟩) ⟨q, hq, hodd⟩
      · cases hq
      · cases hq
        exact (Nat.not_even_iff_odd.mpr hodd) hev
  have he_limAll : e limAll = limAll := by
    rcases (hlim_mem limAll).mp (Or.inl rfl) with h | h
    · exact h
    · exfalso
      have hcl : e limAll ∈ closure (e '' OddFib) :=
        image_closure_subset_closure_image e.continuous ⟨limAll, hlimAll_cl, rfl⟩
      have himg : e '' OddFib = OddFib := by
        ext x
        constructor
        · rintro ⟨_, ⟨p, rfl, hodd⟩, rfl⟩
          exact ⟨p, he_on_fib p, hodd⟩
        · rintro ⟨p, rfl, hodd⟩
          exact ⟨fiber p, ⟨p, rfl, hodd⟩, he_on_fib p⟩
      rw [h, himg] at hcl
      exact hlimEven_ncl hcl
  have he_limEven : e limEven = limEven := by
    rcases (hlim_mem limEven).mp (Or.inr rfl) with h | h
    · exact absurd (e.injective (h.trans he_limAll.symm)) (by simp)
    · exact h
  ext x
  cases x with
  | limAll => exact he_limAll
  | limEven => exact he_limEven
  | fiber p => exact he_on_fib p

theorem not_coherentSpace : ¬ CoherentSpace RigidNonCoherent := by
  intro hC
  let K₁ : Set RigidNonCoherent := {q | q ≠ limEven}
  let K₂ : Set RigidNonCoherent :=
    {q | q = limEven ∨ ∃ p : UpperSetSigma ℕ, q = fiber p ∧ Even p.idx}
  have hK₁o : IsOpen K₁ :=
    ⟨(fun {_ _ _} _ _ h ↦ by cases h), fun _ ↦ ⟨0, fun _ _ h ↦ by cases h⟩,
     fun h ↦ absurd rfl h⟩
  have hK₂o : IsOpen K₂ := by
    refine ⟨?_, fun h ↦ ?_, fun _ ↦ ⟨0, fun p _ hev ↦ Or.inr ⟨p, rfl, hev⟩⟩⟩
    · rintro α β γ (h | ⟨p, hp, hev⟩) _
      · cases h
      · cases hp
        exact Or.inr ⟨⟨α, γ⟩, rfl, hev⟩
    · rcases h with h | ⟨_, h, _⟩ <;> cases h
  have hfin_lt : ∀ N : ℕ, {p : UpperSetSigma ℕ | p.idx < N}.Finite := fun N ↦ by
    have hsub : {p : UpperSetSigma ℕ | p.idx < N} ⊆
        ⋃ n ∈ Finset.range N, (fun b : Set.Iic n ↦ (⟨n, b⟩ : UpperSetSigma ℕ)) '' univ := by
      intro p hp
      exact mem_iUnion₂.mpr ⟨p.idx, Finset.mem_range.mpr hp, ⟨p.el, trivial, rfl⟩⟩
    refine ((Finset.finite_toSet _).biUnion fun n _ ↦ ?_).subset hsub
    have : Finite (Set.Iic n) := (Set.finite_Iic n).to_subtype
    exact finite_univ.image _
  have hK₁c : IsCompact K₁ := by
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (by simp [K₁] : limAll ∈ K₁))
    obtain ⟨N, hN⟩ := (hUo i₀).2.1 hi₀
    have hfin : (fiber '' {p : UpperSetSigma ℕ | p.idx < N}).Finite := (hfin_lt N).image fiber
    have hfin_cov : fiber '' {p : UpperSetSigma ℕ | p.idx < N} ⊆ ⋃ i, U i := by
      rintro _ ⟨p, _, rfl⟩
      exact hcov (by simp [K₁])
    obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo hfin_cov
    classical
    refine ⟨insert i₀ t, fun q hqK₁ ↦ ?_⟩
    cases q with
    | limAll => exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    | limEven => exact absurd rfl hqK₁
    | fiber p =>
      by_cases hlt : p.idx < N
      · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨p, hlt, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hN p (not_lt.mp hlt)⟩
  have hK₂c : IsCompact K₂ := by
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (Or.inl rfl : limEven ∈ K₂))
    obtain ⟨N, hN⟩ := (hUo i₀).2.2 hi₀
    have hfin : (fiber '' {p : UpperSetSigma ℕ | p.idx < N ∧ Even p.idx}).Finite := by
      have hsub : {p : UpperSetSigma ℕ | p.idx < N ∧ Even p.idx} ⊆ {p | p.idx < N} :=
        fun _ h ↦ h.1
      exact ((hfin_lt N).subset hsub).image fiber
    have hfin_cov : fiber '' {p : UpperSetSigma ℕ | p.idx < N ∧ Even p.idx} ⊆ ⋃ i, U i := by
      rintro _ ⟨p, ⟨_, hev⟩, rfl⟩
      exact hcov (Or.inr ⟨p, rfl, hev⟩)
    obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo hfin_cov
    classical
    refine ⟨insert i₀ t, fun q hqK₂ ↦ ?_⟩
    rcases hqK₂ with rfl | ⟨p, rfl, hev⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hlt : p.idx < N
      · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨p, ⟨hlt, hev⟩, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hN p (not_lt.mp hlt) hev⟩
  have hK₁s : IsSaturated K₁ := by
    ext x; simp only [saturation, mem_sInter]
    exact ⟨fun h ↦ h K₁ ⟨hK₁o, Subset.rfl⟩, fun hx _ hU ↦ hU.2 hx⟩
  have hK₂s : IsSaturated K₂ := by
    ext x; simp only [saturation, mem_sInter]
    exact ⟨fun h ↦ h K₂ ⟨hK₂o, Subset.rfl⟩, fun hx _ hU ↦ hU.2 hx⟩
  have hinter : IsCompact (K₁ ∩ K₂) := hC.isCompact_inter K₁ K₂ hK₁c hK₁s hK₂c hK₂s
  let U : ℕ → Set RigidNonCoherent := fun n ↦ fiber '' {p : UpperSetSigma ℕ | p.idx = 2 * n}
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    isOpenEmbedding_fiber.isOpenMap _ (UpperSetSigma.isOpen_fiber (2 * n))
  have hcov : K₁ ∩ K₂ ⊆ ⋃ n : ℕ, U n := by
    rintro q ⟨hq1, rfl | ⟨p, rfl, ⟨n, hn⟩⟩⟩
    · exact absurd rfl hq1
    · exact mem_iUnion.mpr ⟨n, ⟨p, by change p.idx = 2 * n; omega, rfl⟩⟩
  obtain ⟨t, ht⟩ := hinter.elim_finite_subcover U hUo hcov
  let m : ℕ := t.sup id + 1
  let p2m : UpperSetSigma ℕ := ⟨2 * m, ⟨2 * m, mem_Iic.mpr le_rfl⟩⟩
  have hm_mem : fiber p2m ∈ K₁ ∩ K₂ :=
    ⟨by simp [K₁], Or.inr ⟨p2m, rfl, ⟨m, by change 2 * m = m + m; omega⟩⟩⟩
  obtain ⟨n, hnt, ⟨p, hp, heq⟩⟩ := mem_iUnion₂.mp (ht hm_mem)
  cases heq
  have hle : n ≤ t.sup id := Finset.le_sup (f := id) hnt
  have hp' : 2 * m = 2 * n := hp
  omega

instance instT0Space : T0Space RigidNonCoherent where
  t0 x y hxy := by
    cases x with
    | limAll =>
      cases y with
      | limAll => rfl
      | limEven =>
        let U : Set RigidNonCoherent := {q | q ≠ limEven}
        have hUo : IsOpen U :=
          ⟨(fun {_ _ _} _ _ h ↦ by cases h), fun _ ↦ ⟨0, fun _ _ h ↦ by cases h⟩,
           fun h ↦ absurd rfl h⟩
        have hmem : limEven ∈ U := mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds (by simp [U]))
        exact absurd rfl hmem
      | fiber p =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hmem : limAll ∈ range fiber := mem_of_mem_nhds (hxy ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hmem; cases h
    | limEven =>
      cases y with
      | limAll =>
        let U : Set RigidNonCoherent := {q | q ≠ limEven}
        have hUo : IsOpen U :=
          ⟨(fun {_ _ _} _ _ h ↦ by cases h), fun _ ↦ ⟨0, fun _ _ h ↦ by cases h⟩,
           fun h ↦ absurd rfl h⟩
        have hmem : limEven ∈ U := mem_of_mem_nhds (hxy ▸ hUo.mem_nhds (by simp [U]))
        exact absurd rfl hmem
      | limEven => rfl
      | fiber p =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hmem : limEven ∈ range fiber := mem_of_mem_nhds (hxy ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hmem; cases h
    | fiber p =>
      cases y with
      | limAll =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hmem : limAll ∈ range fiber := mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hmem; cases h
      | limEven =>
        have hUo : IsOpen (range fiber) := isOpenEmbedding_fiber.isOpen_range
        have hmem : limEven ∈ range fiber := mem_of_mem_nhds (hxy.symm ▸ hUo.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, h⟩ := hmem; cases h
      | fiber q =>
        have h1 : Inseparable p q := by
          change 𝓝 p = 𝓝 q
          rw [isOpenEmbedding_fiber.isInducing.nhds_eq_comap,
            isOpenEmbedding_fiber.isInducing.nhds_eq_comap]
          exact congrArg (Filter.comap fiber) hxy
        exact congrArg fiber (UpperSetSigma.instT0Space.t0 h1)

end RigidNonCoherent

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CuratedPruningPass3Spaces
section _Consolidated_006

/-!
# Curated-100 pruning pass 3 spaces

1. `TopologyByExample.RigidBetaNat`: a rigid space containing a topological copy of
   $\beta\mathbb{N}$, obtained by attaching a finite upper-set chain of length $n + 1$ at each
   principal ultrafilter $n \in \mathbb{N} \subset \beta\mathbb{N}$. Witnesses
   `contains-beta-nat, rigid`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

/-! ### Rigid space containing $\beta\mathbb{N}$ (`contains-beta-nat, rigid`) -/

/-- A rigid space containing an embedded copy of `βℕ`: free ultrafilters `free u` together with
`UpperSetSigma ℕ`, where `fib ⟨n, ⟨0, _⟩⟩` represents the principal ultrafilter `pure n`. -/
inductive RigidBetaNat : Type
  | free (u : {u : Ultrafilter ℕ // ∀ n : ℕ, u ≠ pure n})
  | fib (p : UpperSetSigma ℕ)

namespace RigidBetaNat

/-- Canonical embedding of `Ultrafilter ℕ` into `RigidBetaNat`. -/
noncomputable def emb (u : Ultrafilter ℕ) : RigidBetaNat :=
  letI := Classical.propDecidable
  if h : ∃ n : ℕ, u = pure n then
    let n := Classical.choose h
    fib ⟨n, ⟨0, mem_Iic.mpr (Nat.zero_le n)⟩⟩
  else
    free ⟨u, fun n hn ↦ h ⟨n, hn⟩⟩

theorem emb_pure (n : ℕ) : emb (pure n) = fib ⟨n, ⟨0, mem_Iic.mpr (Nat.zero_le n)⟩⟩ := by
  unfold emb
  have hex : ∃ m : ℕ, (pure n : Ultrafilter ℕ) = pure m := ⟨n, rfl⟩
  simp only [hex, ↓reduceDIte]
  have hEq : Classical.choose hex = n := Ultrafilter.pure_injective (Classical.choose_spec hex).symm
  congr 1
  exact UpperSetSigma.ext hEq rfl

theorem emb_free (u : {u : Ultrafilter ℕ // ∀ n : ℕ, u ≠ pure n}) : emb u.val = free u := by
  unfold emb
  have hne : ¬ ∃ n : ℕ, u.val = pure n := by
    rintro ⟨n, hn⟩
    exact u.property n hn
  simp only [hne, ↓reduceDIte]

theorem emb_injective : Function.Injective emb := by
  intro u v huv
  by_cases hu : ∃ n : ℕ, u = pure n
  · obtain ⟨n, rfl⟩ := hu
    rw [emb_pure] at huv
    by_cases hv : ∃ m : ℕ, v = pure m
    · obtain ⟨m, rfl⟩ := hv
      rw [emb_pure] at huv
      cases huv
      rfl
    · have hv' : ∀ m : ℕ, v ≠ pure m := fun m hm ↦ hv ⟨m, hm⟩
      rw [emb_free ⟨v, hv'⟩] at huv
      cases huv
  · have hu' : ∀ n : ℕ, u ≠ pure n := fun n hn ↦ hu ⟨n, hn⟩
    rw [emb_free ⟨u, hu'⟩] at huv
    by_cases hv : ∃ m : ℕ, v = pure m
    · obtain ⟨m, rfl⟩ := hv
      rw [emb_pure] at huv
      cases huv
    · have hv' : ∀ m : ℕ, v ≠ pure m := fun m hm ↦ hv ⟨m, hm⟩
      rw [emb_free ⟨v, hv'⟩] at huv
      cases huv
      rfl

theorem fib_injective : Function.Injective fib := fun _ _ h ↦ by cases h; rfl

/-- Open sets are those whose preimage in `UpperSetSigma ℕ` is open and whose preimage in
`Ultrafilter ℕ` under `emb` is open. -/
instance instTopologicalSpace : TopologicalSpace RigidBetaNat where
  IsOpen U :=
    @IsOpen (UpperSetSigma ℕ) _ (fib ⁻¹' U) ∧ IsOpen (emb ⁻¹' U)
  isOpen_univ := ⟨@isOpen_univ (UpperSetSigma ℕ) _, isOpen_univ⟩
  isOpen_inter _ _ hs ht :=
    ⟨@IsOpen.inter (UpperSetSigma ℕ) _ _ _ hs.1 ht.1, hs.2.inter ht.2⟩
  isOpen_sUnion _ hS :=
    ⟨by
      rw [preimage_sUnion]
      exact @isOpen_biUnion (UpperSetSigma ℕ) _ _ _ _ fun U hUS ↦ (hS U hUS).1,
     by
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2⟩

instance instNonempty : Nonempty RigidBetaNat :=
  ⟨fib ⟨0, ⟨0, mem_Iic.mpr le_rfl⟩⟩⟩

instance instNontrivial : Nontrivial RigidBetaNat :=
  ⟨⟨fib ⟨0, ⟨0, mem_Iic.mpr le_rfl⟩⟩, fib ⟨1, ⟨0, mem_Iic.mpr (Nat.zero_le 1)⟩⟩,
    fun h ↦ by cases h⟩⟩

/-- Lift an open set `W ⊆ Ultrafilter ℕ` to an open set of `RigidBetaNat` whose `emb`-preimage
is `W`. -/
def liftOpen (W : Set (Ultrafilter ℕ)) : Set RigidBetaNat :=
  {x | match x with
    | free u => u.val ∈ W
    | fib p => (pure p.idx : Ultrafilter ℕ) ∈ W}

theorem emb_preimage_liftOpen (W : Set (Ultrafilter ℕ)) : emb ⁻¹' liftOpen W = W := by
  ext u
  by_cases hu : ∃ n : ℕ, u = pure n
  · obtain ⟨n, rfl⟩ := hu
    simp [liftOpen, emb_pure]
  · have hu' : ∀ n : ℕ, u ≠ pure n := fun n hn ↦ hu ⟨n, hn⟩
    change emb u ∈ liftOpen W ↔ u ∈ W
    rw [emb_free ⟨u, hu'⟩]
    rfl

theorem isOpen_liftOpen {W : Set (Ultrafilter ℕ)} (hW : IsOpen W) : IsOpen (liftOpen W) := by
  refine ⟨?_, by rw [emb_preimage_liftOpen]; exact hW⟩
  rintro α β γ h _
  exact h

theorem isEmbedding_emb : IsEmbedding emb := by
  refine ⟨{ eq_induced := ?_ }, emb_injective⟩
  ext W
  constructor
  · intro hW
    exact ⟨liftOpen W, isOpen_liftOpen hW, emb_preimage_liftOpen W⟩
  · rintro ⟨U, hU, rfl⟩
    exact hU.2

instance instContainsBetaNat : ContainsBetaNat RigidBetaNat :=
  ⟨⟨emb, isEmbedding_emb⟩⟩

theorem isOpenEmbedding_fib : IsOpenEmbedding fib := by
  refine ⟨⟨{ eq_induced := ?_ }, fib_injective⟩, ?_⟩
  · ext U
    constructor
    · intro hUo
      refine ⟨fib '' U, ⟨?_, ?_⟩, preimage_image_eq U fib_injective⟩
      · rwa [preimage_image_eq U fib_injective]
      · have hsub : emb ⁻¹' (fib '' U) ⊆ range (pure : ℕ → Ultrafilter ℕ) := by
          intro u hu
          by_cases h : ∃ n : ℕ, u = pure n
          · obtain ⟨n, rfl⟩ := h; exact ⟨n, rfl⟩
          · exfalso
            have h' : ∀ n : ℕ, u ≠ pure n := fun n hn ↦ h ⟨n, hn⟩
            rw [mem_preimage, emb_free ⟨u, h'⟩] at hu
            obtain ⟨_, _, hc⟩ := hu; cases hc
        have hopen_sing : ∀ u ∈ emb ⁻¹' (fib '' U), IsOpen ({u} : Set (Ultrafilter ℕ)) := by
          intro u hu
          obtain ⟨n, rfl⟩ := hsub hu
          have h1 : ({pure n} : Set (Ultrafilter ℕ)) = {v : Ultrafilter ℕ | ({n} : Set ℕ) ∈ v} := by
            ext v
            simp only [mem_singleton_iff, mem_ofPred_eq]
            constructor
            · rintro rfl; exact rfl
            · intro hmem
              exact Ultrafilter.eq_of_le (le_pure_iff.mpr hmem)
          rw [h1]
          exact ultrafilter_isOpen_basic {n}
        rw [isOpen_iff_forall_mem_open]
        intro u hu
        exact ⟨{u}, singleton_subset_iff.mpr hu, hopen_sing u hu, rfl⟩
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.1
  · refine ⟨fun {_ _ _} _ _ ↦ ⟨_, rfl⟩, ?_⟩
    have hpre : emb ⁻¹' range fib = range (pure : ℕ → Ultrafilter ℕ) := by
      ext u
      constructor
      · intro hu
        by_cases h : ∃ n : ℕ, u = pure n
        · obtain ⟨n, rfl⟩ := h; exact ⟨n, rfl⟩
        · exfalso
          have h' : ∀ n : ℕ, u ≠ pure n := fun n hn ↦ h ⟨n, hn⟩
          rw [mem_preimage, emb_free ⟨u, h'⟩] at hu
          obtain ⟨_, hc⟩ := hu; cases hc
      · rintro ⟨n, rfl⟩
        rw [mem_preimage, emb_pure]
        exact ⟨_, rfl⟩
    rw [hpre]
    rw [isOpen_iff_forall_mem_open]
    rintro _ ⟨n, rfl⟩
    refine ⟨{pure n}, singleton_subset_iff.mpr ⟨n, rfl⟩, ?_, rfl⟩
    have h1 : ({pure n} : Set (Ultrafilter ℕ)) = {v : Ultrafilter ℕ | ({n} : Set ℕ) ∈ v} := by
      ext v
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact rfl
      · intro hmem; exact Ultrafilter.eq_of_le (le_pure_iff.mpr hmem)
    rw [h1]
    exact ultrafilter_isOpen_basic {n}

/-- A point of `RigidBetaNat` has a finite open neighbourhood iff it lies in `range fib`. -/
theorem has_finite_open_iff (x : RigidBetaNat) :
    (∃ U : Set RigidBetaNat, IsOpen U ∧ x ∈ U ∧ U.Finite) ↔ x ∈ range fib := by
  constructor
  · rintro ⟨U, hUo, hxU, hUfin⟩
    cases x with
    | fib p => exact ⟨p, rfl⟩
    | free u =>
      exfalso
      have hu_open : IsOpen (emb ⁻¹' U) := hUo.2
      have hu_mem : u.val ∈ emb ⁻¹' U := by
        rw [mem_preimage, emb_free u]; exact hxU
      have hfin_pre : (emb ⁻¹' U).Finite := hUfin.preimage emb_injective.injOn
      let S : Set (Ultrafilter ℕ) := (emb ⁻¹' U) ∩ range (pure : ℕ → Ultrafilter ℕ)
      have hSfin : S.Finite := hfin_pre.subset inter_subset_left
      have hScl : IsClosed S := hSfin.isClosed
      have hu_not_S : u.val ∉ S := fun h ↦ by
        obtain ⟨n, hn⟩ := h.2
        exact u.property n hn.symm
      obtain ⟨v, ⟨hvU, hvS⟩, n, rfl⟩ :=
        Dense.inter_open_nonempty denseRange_pure ((emb ⁻¹' U) ∩ Sᶜ)
          (hu_open.inter hScl.isOpen_compl) ⟨u.val, hu_mem, hu_not_S⟩
      exact hvS ⟨hvU, ⟨n, rfl⟩⟩
  · rintro ⟨p, rfl⟩
    let F : Set (UpperSetSigma ℕ) := {q | q.idx = p.idx}
    have hFfin : F.Finite := by
      have hsub : F ⊆ (fun b : Set.Iic p.idx ↦ (⟨p.idx, b⟩ : UpperSetSigma ℕ)) '' univ := by
        intro q hq
        cases q with | mk i e =>
        change i = p.idx at hq
        subst i
        exact ⟨e, trivial, rfl⟩
      have : Finite (Set.Iic p.idx) := (Set.finite_Iic p.idx).to_subtype
      exact (finite_univ.image _).subset hsub
    exact ⟨fib '' F, isOpenEmbedding_fib.isOpenMap F (UpperSetSigma.isOpen_fiber p.idx),
      ⟨p, rfl, rfl⟩, hFfin.image fib⟩

instance instRigidSpace : RigidSpace RigidBetaNat := by
  refine ⟨fun e ↦ ?_⟩
  have hfib_iff : ∀ x : RigidBetaNat, x ∈ range fib ↔ e x ∈ range fib := fun x ↦ by
    rw [← has_finite_open_iff, ← has_finite_open_iff]
    constructor
    · rintro ⟨U, hUo, hxU, hUfin⟩
      exact ⟨e '' U, e.isOpenMap U hUo, ⟨x, hxU, rfl⟩, hUfin.image e⟩
    · rintro ⟨V, hVo, hexV, hVfin⟩
      exact ⟨e ⁻¹' V, hVo.preimage e.continuous, hexV, hVfin.preimage e.injective.injOn⟩
  have he_fib : ∀ p : UpperSetSigma ℕ, ∃ q, fib q = e (fib p) := fun p ↦
    (hfib_iff (fib p)).mp ⟨p, rfl⟩
  have hes_fib : ∀ q : UpperSetSigma ℕ, ∃ p, fib p = e.symm (fib q) := fun q ↦ by
    have h1 : e (e.symm (fib q)) ∈ range fib := by simp
    exact (hfib_iff (e.symm (fib q))).mpr h1
  let f : UpperSetSigma ℕ → UpperSetSigma ℕ := fun p ↦ Classical.choose (he_fib p)
  let g : UpperSetSigma ℕ → UpperSetSigma ℕ := fun q ↦ Classical.choose (hes_fib q)
  have hf : ∀ p, fib (f p) = e (fib p) := fun p ↦ Classical.choose_spec (he_fib p)
  have hg : ∀ q, fib (g q) = e.symm (fib q) := fun q ↦ Classical.choose_spec (hes_fib q)
  let e' : UpperSetSigma ℕ ≃ₜ UpperSetSigma ℕ :=
    { toFun := f
      invFun := g
      left_inv := fun p ↦ fib_injective (by rw [hg, hf, e.symm_apply_apply])
      right_inv := fun q ↦ fib_injective (by rw [hf, hg, e.apply_symm_apply])
      continuous_toFun := by
        rw [isOpenEmbedding_fib.isInducing.continuous_iff]
        have hcomp : fib ∘ f = e ∘ fib := funext hf
        rw [hcomp]
        exact e.continuous.comp isOpenEmbedding_fib.continuous
      continuous_invFun := by
        rw [isOpenEmbedding_fib.isInducing.continuous_iff]
        have hcomp : fib ∘ g = e.symm ∘ fib := funext hg
        rw [hcomp]
        exact e.symm.continuous.comp isOpenEmbedding_fib.continuous }
  have he_on_fib : ∀ p : UpperSetSigma ℕ, e (fib p) = fib p := fun p ↦ by
    have hfp : f p = p := UpperSetSigma.homeo_eq_id e' p
    rw [← hf p, hfp]
  ext x
  cases x with
  | fib p => exact he_on_fib p
  | free u =>
    cases h : e (free u) with
    | fib q =>
      have : free u ∈ range fib := (hfib_iff (free u)).mpr ⟨q, h.symm⟩
      obtain ⟨_, hc⟩ := this; cases hc
    | free v =>
      by_contra hne
      have huv : u.val ≠ v.val := fun heq ↦ hne (congrArg free (Subtype.ext heq.symm))
      obtain ⟨W₁, W₂, hW₁o, hW₂o, huW₁, hvW₂, hdisj⟩ := t2_separation huv
      let U₁ := liftOpen W₁
      let U₂ := liftOpen W₂
      have hU₁o : IsOpen U₁ := isOpen_liftOpen hW₁o
      have hU₂o : IsOpen U₂ := isOpen_liftOpen hW₂o
      have hu_mem : free u ∈ U₁ ∩ e ⁻¹' U₂ := ⟨huW₁, by rw [mem_preimage, h]; exact hvW₂⟩
      have hpre_o : IsOpen (emb ⁻¹' (U₁ ∩ e ⁻¹' U₂)) :=
        (hU₁o.inter (hU₂o.preimage e.continuous)).2
      have hu_pre : u.val ∈ emb ⁻¹' (U₁ ∩ e ⁻¹' U₂) := by
        rw [mem_preimage, emb_free u]; exact hu_mem
      obtain ⟨_, ⟨h1, h2⟩, n, rfl⟩ :=
        Dense.inter_open_nonempty denseRange_pure _ hpre_o ⟨u.val, hu_pre⟩
      have h1' : (pure n : Ultrafilter ℕ) ∈ W₁ := by
        simpa [U₁, liftOpen, emb_pure] using h1
      have h2' : (pure n : Ultrafilter ℕ) ∈ W₂ := by
        have he_pure : e (emb (pure n)) = emb (pure n) := by
          rw [emb_pure]; exact he_on_fib _
        have h2'' : emb (pure n) ∈ U₂ := by rwa [mem_preimage, he_pure] at h2
        simpa [U₂, liftOpen, emb_pure] using h2''
      exact Set.disjoint_left.mp hdisj h1' h2'

instance instT0Space : T0Space RigidBetaNat where
  t0 x y hxy := by
    cases x with
    | fib p =>
      cases y with
      | fib q =>
        have h1 : Inseparable p q := by
          change 𝓝 p = 𝓝 q
          rw [isOpenEmbedding_fib.isInducing.nhds_eq_comap,
            isOpenEmbedding_fib.isInducing.nhds_eq_comap]
          exact congrArg (Filter.comap fib) hxy
        exact congrArg fib (UpperSetSigma.instT0Space.t0 h1)
      | free v =>
        have hmem : free v ∈ range fib :=
          mem_of_mem_nhds (hxy.symm ▸ isOpenEmbedding_fib.isOpen_range.mem_nhds ⟨p, rfl⟩)
        obtain ⟨_, hc⟩ := hmem; cases hc
    | free u =>
      cases y with
      | fib q =>
        have hmem : free u ∈ range fib :=
          mem_of_mem_nhds (hxy ▸ isOpenEmbedding_fib.isOpen_range.mem_nhds ⟨q, rfl⟩)
        obtain ⟨_, hc⟩ := hmem; cases hc
      | free v =>
        by_contra hne
        have huv : u.val ≠ v.val := fun heq ↦ hne (congrArg free (Subtype.ext heq))
        obtain ⟨W₁, W₂, hW₁o, _, huW₁, hvW₂, hdisj⟩ := t2_separation huv
        have hmem : free v ∈ liftOpen W₁ :=
          mem_of_mem_nhds (hxy.symm ▸ (isOpen_liftOpen hW₁o).mem_nhds huW₁)
        exact Set.disjoint_left.mp hdisj hmem hvW₂

theorem not_t1Space : ¬ T1Space RigidBetaNat := by
  intro hT1
  let p : RigidBetaNat := fib ⟨1, ⟨0, mem_Iic.mpr (Nat.zero_le 1)⟩⟩
  let q : RigidBetaNat := fib ⟨1, ⟨1, mem_Iic.mpr le_rfl⟩⟩
  have hqo : IsOpen ({q}ᶜ : Set RigidBetaNat) := (isClosed_singleton (x := q)).isOpen_compl
  have hpmem : p ∈ ({q}ᶜ : Set RigidBetaNat) := fun h ↦ by
    have h1 : (0 : ℕ) = 1 := congrArg (fun x : UpperSetSigma ℕ ↦ x.el.val) (fib_injective h)
    omega
  have hqmem : q ∈ ({q}ᶜ : Set RigidBetaNat) := hqo.1 hpmem (Nat.zero_le 1)
  exact hqmem rfl

theorem not_preconnectedSpace : ¬ PreconnectedSpace RigidBetaNat := by
  intro hconn
  let F : Set RigidBetaNat := liftOpen {v : Ultrafilter ℕ | ({0} : Set ℕ) ∈ v}
  have hWcl : IsClopen {v : Ultrafilter ℕ | ({0} : Set ℕ) ∈ v} := by
    refine ⟨?_, ultrafilter_isOpen_basic {0}⟩
    rw [← isOpen_compl_iff]
    have hcomp : ({v : Ultrafilter ℕ | ({0} : Set ℕ) ∈ v})ᶜ =
        {v : Ultrafilter ℕ | ({0} : Set ℕ)ᶜ ∈ v} := by
      ext v
      simp only [mem_compl_iff, mem_ofPred_eq, Ultrafilter.compl_mem_iff_notMem]
    rw [hcomp]
    exact ultrafilter_isOpen_basic {0}ᶜ
  have hFcl : IsClopen F := by
    refine ⟨?_, isOpen_liftOpen hWcl.isOpen⟩
    rw [← isOpen_compl_iff]
    have hcomp : Fᶜ = liftOpen ({v : Ultrafilter ℕ | ({0} : Set ℕ) ∈ v}ᶜ) := by
      ext x; cases x <;> rfl
    rw [hcomp]
    exact isOpen_liftOpen hWcl.isClosed.isOpen_compl
  rcases isClopen_iff.mp hFcl with he | hu
  · have hmem : fib ⟨0, ⟨0, mem_Iic.mpr le_rfl⟩⟩ ∈ F := by
      change ({0} : Set ℕ) ∈ (pure 0 : Ultrafilter ℕ); exact rfl
    rw [he] at hmem; exact hmem
  · have hmem : fib ⟨1, ⟨0, mem_Iic.mpr (Nat.zero_le 1)⟩⟩ ∈ F := by rw [hu]; trivial
    change (1 : ℕ) = 0 at hmem
    omega

end RigidBetaNat

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.HalfDouble
section _Consolidated_007

/-!
# Doubling a cut point on one side

Let `R` be a connected Hausdorff space and `p` a point whose complement splits into two disjoint
nonempty open sets `A` and `B`. Add a twin of `p` whose neighbourhoods are the twin together with
the traces on `A` of the neighbourhoods of `p`. The new space is `T₁`; the only pair of points
without disjoint neighbourhoods is `p` and its twin, and deleting `p` disconnects the space while
deleting the twin does not, so every self-homeomorphism fixes both and restricts to a
self-homeomorphism of `R`. Hence rigidity passes from `R` to the new space, and so does local
arc connectedness. A compact connected set through `p` on the side of `A` and its copy through the
twin are compact, but their intersection misses the limit point `p`, so the space is not
coherent.

Applied to the component of a vertex of the rigid CW-complex, with `A` one of the branches at the
vertex, this gives a rigid, locally arc connected space that is not coherent.

The declarations are in the namespace `TopologyByExample.HalfDouble`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HalfDouble

/-- The space `R` with a twin of `p` attached on the side of `A`. -/
inductive Space {R : Type} (p : R) (A : Set R) : Type
  | base (r : R) : Space p A
  | twin : Space p A

variable {R : Type} {p : R} {A : Set R}

open Space

open scoped Classical in
/-- The closed half `insert p A` mapped into the new space, with `p` sent to the twin. -/
noncomputable def lift (s : (insert p A : Set R)) : Space p A :=
  if s.val = p then twin else base s.val

/-- The point `p` of the closed half goes to the twin. -/
theorem lift_of_eq {s : (insert p A : Set R)} (h : s.val = p) : lift s = twin := by
  simp [lift, h]

/-- A point of `A` goes to its copy in `R`. -/
theorem lift_of_ne {s : (insert p A : Set R)} (h : s.val ≠ p) : lift s = base s.val := by
  simp [lift, h]

/-- The inclusion of `R` is injective. -/
theorem base_injective : Function.Injective (base : R → Space p A) :=
  fun _ _ h ↦ Space.base.inj h

/-- A point of the closed half other than `p` lies in `A`. -/
theorem mem_A_of_ne {s : (insert p A : Set R)} (h : s.val ≠ p) : s.val ∈ A :=
  (mem_insert_iff.mp s.property).resolve_left h

/-- Collapse the twin back onto `p`. -/
def toBase : Space p A → R
  | base r => r
  | twin => p

variable [TopologicalSpace R]

/-- The topology: a set is open when both its traces on `R` and on the closed half are open. -/
noncomputable instance instTopologicalSpace : TopologicalSpace (Space p A) :=
  coinduced (base : R → Space p A) ‹_› ⊔ coinduced (lift (p := p) (A := A)) inferInstance

/-- Openness is tested on `R` and on the closed half. -/
theorem isOpen_iff {O : Set (Space p A)} :
    IsOpen O ↔ IsOpen (base ⁻¹' O) ∧ IsOpen (lift (p := p) (A := A) ⁻¹' O) := by
  exact Iff.rfl

/-- The inclusion of `R` is continuous. -/
theorem continuous_base : Continuous (base : R → Space p A) :=
  continuous_iff_coinduced_le.mpr le_sup_left

/-- The map from the closed half, sending `p` to the twin, is continuous. -/
theorem continuous_lift : Continuous (lift (p := p) (A := A)) :=
  continuous_iff_coinduced_le.mpr le_sup_right

/-- Collapsing the twin onto `p` is continuous. -/
theorem continuous_toBase : Continuous (toBase (p := p) (A := A)) := by
  rw [continuous_def]
  intro U hU
  refine isOpen_iff.mpr ⟨hU, ?_⟩
  have : lift (p := p) (A := A) ⁻¹' (toBase ⁻¹' U) = Subtype.val ⁻¹' U := by
    ext s
    by_cases h : s.val = p
    · simp [lift_of_eq h, toBase, h]
    · simp [lift_of_ne h, toBase]
  rw [this]
  exact hU.preimage continuous_subtypeVal

/-- The hypotheses on the point `p` and the side `A`: `A` is open, `p ∉ A`, `insert p A` is
closed, and both `A` and the complement of `insert p A` are nonempty. -/
structure Hyp (p : R) (A : Set R) : Prop where
  /-- The side `A` is open. -/
  isOpenA : IsOpen A
  /-- The point `p` is not in `A`. -/
  notMem : p ∉ A
  /-- The closed half `insert p A` is closed. -/
  isClosedHalf : IsClosed (insert p A)
  /-- The other side is nonempty. -/
  complNonempty : (insert p A)ᶜ.Nonempty
  /-- The side `A` is nonempty. -/
  nonempty : A.Nonempty

/-- The inclusion of `R` is an open map. -/
theorem isOpenMap_base (H : Hyp p A) : IsOpenMap (base : R → Space p A) := by
  intro U hU
  refine isOpen_iff.mpr ⟨by rwa [preimage_image_eq _ base_injective], ?_⟩
  have : lift (p := p) (A := A) ⁻¹' (base '' U) = Subtype.val ⁻¹' (U ∩ A) := by
    ext s
    by_cases h : s.val = p
    · simp only [mem_preimage, lift_of_eq h, mem_image, reduceCtorEq, and_false,
        exists_false, false_iff, mem_inter_iff, not_and]
      intro _
      rw [h]
      exact H.notMem
    · simp only [mem_preimage, lift_of_ne h, mem_image, Space.base.injEq, exists_eq_right,
        mem_inter_iff, iff_self_and]
      exact fun _ ↦ mem_A_of_ne h
  rw [this]
  exact (hU.inter H.isOpenA).preimage continuous_subtypeVal

/-- The inclusion of `R` is an open embedding. -/
theorem isOpenEmbedding_base (H : Hyp p A) : IsOpenEmbedding (base : R → Space p A) :=
  .of_continuous_injective_isOpenMap continuous_base base_injective (isOpenMap_base H)

/-- The basic neighbourhood of the twin coming from a neighbourhood `V` of `p`. -/
def twinNbhd (p : R) (A : Set R) (V : Set R) : Set (Space p A) :=
  insert twin (base '' (V ∩ A))

/-- The twin together with the trace on `A` of an open set containing `p` is open. -/
theorem isOpen_twinNbhd (H : Hyp p A) {V : Set R} (hV : IsOpen V) (hp : p ∈ V) :
    IsOpen (twinNbhd p A V) := by
  refine isOpen_iff.mpr ⟨?_, ?_⟩
  · have : base ⁻¹' twinNbhd p A V = V ∩ A := by
      ext r
      simp [twinNbhd]
    rw [this]
    exact hV.inter H.isOpenA
  · have : lift (p := p) (A := A) ⁻¹' twinNbhd p A V = Subtype.val ⁻¹' V := by
      ext s
      by_cases h : s.val = p
      · simp only [mem_preimage, lift_of_eq h, twinNbhd, mem_insert_iff, true_or, true_iff]
        rw [h]
        exact hp
      · simp only [mem_preimage, lift_of_ne h, twinNbhd, mem_insert_iff, reduceCtorEq,
          mem_image, Space.base.injEq, exists_eq_right, mem_inter_iff, false_or,
          and_iff_left_iff_imp]
        exact fun _ ↦ mem_A_of_ne h
    rw [this]
    exact hV.preimage continuous_subtypeVal

/-- A point of `R` other than `p` and any other point of the new space have disjoint
neighbourhoods. -/
theorem separatedNhds_base [T2Space R] (H : Hyp p A) {r : R} (hr : r ≠ p) {w : Space p A}
    (hw : w ≠ base r) : SeparatedNhds {base r} {w} := by
  cases w with
  | base r' =>
    have hne : r ≠ r' := fun h ↦ hw (h ▸ rfl)
    obtain ⟨U, V, hU, hV, hrU, hrV, hUV⟩ := t2_separation hne
    exact ⟨base '' U, base '' V, isOpenMap_base H U hU, isOpenMap_base H V hV,
      singleton_subset_iff.mpr (mem_image_of_mem _ hrU),
      singleton_subset_iff.mpr (mem_image_of_mem _ hrV),
      (disjoint_image_iff base_injective).mpr hUV⟩
  | twin =>
    obtain ⟨U, V, hU, hV, hrU, hpV, hUV⟩ := t2_separation hr
    refine ⟨base '' U, twinNbhd p A V, isOpenMap_base H U hU,
      isOpen_twinNbhd H hV hpV, singleton_subset_iff.mpr (mem_image_of_mem _ hrU),
      singleton_subset_iff.mpr (mem_insert _ _), ?_⟩
    rw [twinNbhd, disjoint_insert_right]
    refine ⟨fun ⟨_, _, h⟩ ↦ (nomatch h), ?_⟩
    exact (disjoint_image_iff base_injective).mpr (hUV.mono_right inter_subset_left)

/-- The new space is `T₁`. -/
theorem t1Space [T1Space R] (H : Hyp p A) : T1Space (Space p A) := by
  refine ⟨fun z ↦ ?_⟩
  rw [← isOpen_compl_iff]
  cases z with
  | base r =>
    refine isOpen_iff.mpr ⟨?_, ?_⟩
    · have : base ⁻¹' ({base r}ᶜ : Set (Space p A)) = {r}ᶜ := by
        ext x
        simp
      rw [this]
      exact isOpen_compl_singleton
    · have : lift (p := p) (A := A) ⁻¹' {base r}ᶜ = Subtype.val ⁻¹' ({r}ᶜ ∪ {p}) := by
        ext s
        by_cases h : s.val = p
        · simp [lift_of_eq h, h]
        · simp [lift_of_ne h, h]
      rw [this]
      by_cases hr : r = p
      · rw [hr, compl_union_self, preimage_univ]
        exact isOpen_univ
      · rw [union_eq_left.mpr (singleton_subset_iff.mpr (Ne.symm hr))]
        exact isOpen_compl_singleton.preimage continuous_subtypeVal
  | twin =>
    have : ({twin}ᶜ : Set (Space p A)) = base '' univ := by
      ext z
      cases z <;> simp
    rw [this]
    exact isOpenMap_base H _ isOpen_univ

/-- In a connected space, `p` lies in the closure of `A`. -/
theorem mem_closure_A [PreconnectedSpace R] (H : Hyp p A) : p ∈ closure A := by
  by_contra h
  have hcl : IsClosed A := by
    refine closure_subset_iff_isClosed.mp fun x hx ↦ ?_
    rcases mem_insert_iff.mp (closure_minimal (subset_insert p A) H.isClosedHalf hx) with
      rfl | hx'
    · exact (h hx).elim
    · exact hx'
  obtain ⟨a, ha⟩ := H.nonempty
  rcases isClopen_iff.mp ⟨hcl, H.isOpenA⟩ with h0 | h1
  · exact (h0 ▸ ha : a ∈ (∅ : Set R))
  · obtain ⟨b, hb⟩ := H.complNonempty
    exact hb (mem_insert_of_mem p (h1 ▸ mem_univ b))

/-- The twin and `p` have no disjoint neighbourhoods. -/
theorem not_separatedNhds_twin [PreconnectedSpace R] (H : Hyp p A) :
    ¬ SeparatedNhds {(twin : Space p A)} {base p} := by
  rintro ⟨U, V, hU, hV, hTU, hpV, hUV⟩
  obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.mp (isOpen_iff.mp hU).right
  have hpW : p ∈ W := by
    have : (⟨p, mem_insert p A⟩ : (insert p A : Set R)) ∈ lift ⁻¹' U := by
      rw [mem_preimage, lift_of_eq rfl]
      exact hTU rfl
    rw [← hWU] at this
    exact this
  have hV' : IsOpen (base ⁻¹' V) := (isOpen_iff.mp hV).left
  obtain ⟨x, ⟨hxW, hxV⟩, hxA⟩ := _root_.mem_closure_iff.mp (mem_closure_A H) _
    (hW.inter hV') ⟨hpW, hpV rfl⟩
  have hxp : x ≠ p := fun h ↦ H.notMem (h ▸ hxA)
  have hxU : base x ∈ U := by
    have : (⟨x, mem_insert_of_mem p hxA⟩ : (insert p A : Set R)) ∈ lift ⁻¹' U := by
      rw [← hWU]
      exact hxW
    rwa [mem_preimage, lift_of_ne hxp] at this
  exact hUV.le_bot ⟨hxU, hxV⟩

/-- Deleting `p` disconnects the new space. -/
theorem not_isPreconnected_compl_base (H : Hyp p A) :
    ¬ IsPreconnected ({base p}ᶜ : Set (Space p A)) := by
  intro hpc
  obtain ⟨b, hb⟩ := H.complNonempty
  have hbp : b ≠ p := fun h ↦ hb (h ▸ mem_insert p A)
  obtain ⟨_, ⟨-, h1, h2⟩⟩ := hpc (base '' (insert p A)ᶜ) (twinNbhd p A univ)
    (isOpenMap_base H _ H.isClosedHalf.isOpen_compl) (isOpen_twinNbhd H isOpen_univ trivial)
    (by
      intro z hz
      cases z with
      | base r =>
        have hr : r ≠ p := fun h ↦ hz (h ▸ rfl)
        by_cases hrA : r ∈ A
        · exact Or.inr (mem_insert_of_mem _ ⟨r, ⟨trivial, hrA⟩, rfl⟩)
        · refine Or.inl ⟨r, ?_, rfl⟩
          rintro (h | h)
          · exact hr h
          · exact hrA h
      | twin => exact Or.inr (mem_insert _ _))
    ⟨base b, fun h ↦ hbp (base_injective h), b, hb, rfl⟩
    ⟨twin, fun h ↦ (nomatch h), mem_insert _ _⟩
  obtain ⟨r, hr, rfl⟩ := h1
  rcases h2 with h | ⟨r', ⟨-, hr'⟩, h⟩
  · exact nomatch h
  · obtain rfl := base_injective h
    exact hr (mem_insert_of_mem p hr')

omit [TopologicalSpace R] in
/-- Deleting the twin leaves the copy of `R`. -/
theorem compl_twin : ({twin}ᶜ : Set (Space p A)) = range base := by
  ext z
  cases z <;> simp

/-- A homeomorphism sends a point without a Hausdorff partner to the twin or to `p`. -/
theorem homeomorph_mem_of_not_separated [T2Space R] (H : Hyp p A) (h : Space p A ≃ₜ Space p A)
    {z w : Space p A} (hzw : z ≠ w) (hn : ¬ SeparatedNhds {z} {w}) :
    h z = twin ∨ h z = base p := by
  by_contra hc
  push Not at hc
  obtain ⟨hc1, hc2⟩ := hc
  obtain ⟨r, hr⟩ : ∃ r, h z = base r := by
    cases hhz : h z with
    | base r => exact ⟨r, rfl⟩
    | twin => exact (hc1 hhz).elim
  have hrp : r ≠ p := fun e ↦ hc2 (hr.trans (e ▸ rfl))
  have hsep := separatedNhds_base H hrp (w := h w) (by
    rw [← hr]
    exact fun e ↦ hzw (h.injective e).symm)
  rw [← hr] at hsep
  have hpre := hsep.preimage h.continuous
  rw [← image_singleton, ← image_singleton, h.preimage_image, h.preimage_image] at hpre
  exact hn hpre

/-- Every self-homeomorphism fixes the twin. -/
theorem homeomorph_twin [T2Space R] [PreconnectedSpace R] (H : Hyp p A)
    (h : Space p A ≃ₜ Space p A) : h twin = twin := by
  rcases homeomorph_mem_of_not_separated H h (z := twin) (w := base p) (fun e ↦ (nomatch e))
    (not_separatedNhds_twin H) with e | e
  · exact e
  · refine (not_isPreconnected_compl_base H ?_).elim
    have himg := (compl_twin (p := p) (A := A) ▸ isPreconnected_range continuous_base).image h
      h.continuous.continuousOn
    rwa [h.image_compl, image_singleton, e] at himg

/-- A self-homeomorphism maps the copy of `R` into itself. -/
theorem base_toBase_homeomorph [T2Space R] [PreconnectedSpace R] (H : Hyp p A)
    (h : Space p A ≃ₜ Space p A) (r : R) : base (toBase (h (base r))) = h (base r) := by
  have hne : h (base r) ≠ twin := by
    intro e
    rw [← homeomorph_twin H h] at e
    exact nomatch h.injective e
  cases hh : h (base r) with
  | base r' => rfl
  | twin => exact (hne hh).elim

/-- Rigidity passes from `R` to the new space. -/
theorem rigidSpace [T2Space R] [PreconnectedSpace R] [RigidSpace R] (H : Hyp p A) :
    RigidSpace (Space p A) := by
  refine ⟨fun h ↦ ?_⟩
  let g : R ≃ₜ R :=
    { toFun := fun r ↦ toBase (h (base r))
      invFun := fun r ↦ toBase (h.symm (base r))
      left_inv := fun r ↦ by
        change toBase (h.symm (base (toBase (h (base r))))) = r
        rw [base_toBase_homeomorph H h, h.symm_apply_apply]
        rfl
      right_inv := fun r ↦ by
        change toBase (h (base (toBase (h.symm (base r))))) = r
        rw [base_toBase_homeomorph H h.symm, h.apply_symm_apply]
        rfl
      continuous_toFun := continuous_toBase.comp (h.continuous.comp continuous_base)
      continuous_invFun := continuous_toBase.comp (h.symm.continuous.comp continuous_base) }
  have hg : g = Homeomorph.refl R := RigidSpace.out g
  ext z
  cases z with
  | base r =>
    rw [← base_toBase_homeomorph H h r]
    have : toBase (h (base r)) = r := congrArg (fun f : R ≃ₜ R ↦ f r) hg
    rw [this]
    rfl
  | twin => exact homeomorph_twin H h

/-- The retraction of `R` onto the closed half `insert p A`, collapsing the rest to `p`. -/
noncomputable def retractHalf (p : R) (A : Set R) (r : R) : (insert p A : Set R) := by
  classical
  exact if hr : r ∈ insert p A then ⟨r, hr⟩ else ⟨p, mem_insert p A⟩

omit [TopologicalSpace R] in
open scoped Classical in
/-- The value of the retraction onto the closed half. -/
theorem retractHalf_val (r : R) :
    (retractHalf p A r).val = if r ∈ insert p A then r else p := by
  classical
  by_cases hr : r ∈ insert p A <;> simp [retractHalf, hr]

omit [TopologicalSpace R] in
/-- The retraction fixes the closed half. -/
theorem retractHalf_of_mem {r : R} (hr : r ∈ insert p A) : (retractHalf p A r).val = r := by
  classical
  simp [retractHalf, hr]

omit [TopologicalSpace R] in
/-- The retraction sends a point to itself or to `p`. -/
theorem retractHalf_eq_or (r : R) : (retractHalf p A r).val = r ∨ (retractHalf p A r).val = p := by
  classical
  by_cases hr : r ∈ insert p A
  · exact Or.inl (retractHalf_of_mem hr)
  · right
    simp [retractHalf, hr]

/-- The retraction onto the closed half is continuous. -/
theorem continuous_retractHalf (H : Hyp p A) : Continuous (retractHalf p A) := by
  classical
  refine continuous_induced_rng.mpr ?_
  change Continuous fun r ↦ (retractHalf p A r).val
  simp_rw [retractHalf_val]
  refine continuous_if ?_ continuous_id.continuousOn continuous_const.continuousOn
  intro r hr
  have hr' : r ∉ A := by
    intro hrA
    have : r ∈ interior (insert p A) :=
      interior_mono (subset_insert p A) (by rwa [H.isOpenA.interior_eq])
    exact hr.right this
  have hrc : r ∈ insert p A := by
    have := hr.left
    exact H.isClosedHalf.closure_eq ▸ this
  rcases mem_insert_iff.mp hrc with rfl | h
  · rfl
  · exact (hr' h).elim

omit [TopologicalSpace R] in
/-- A continuous map of the unit interval inside `F` joins its endpoints in `F`. -/
theorem joinedIn_of_map {X : Type*} [TopologicalSpace X] {F : Set X} {x y : X}
    {γ : unitInterval → X} (hγ : Continuous γ) (h0 : γ 0 = x) (h1 : γ 1 = y)
    (hF : ∀ s, γ s ∈ F) : JoinedIn F x y := by
  subst h0 h1
  exact ⟨⟨⟨γ, hγ⟩, rfl, rfl⟩, hF⟩

/-- The basic neighbourhoods of the twin are Hausdorff. -/
theorem t2Space_twinNbhd [T2Space R] (H : Hyp p A) (V : Set R) :
    T2Space (twinNbhd p A V) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hxy' : x.val ≠ y.val := fun e ↦ hxy (Subtype.ext e)
  obtain ⟨U₁, U₂, hU₁, hU₂, hx, hy, hd⟩ : SeparatedNhds {x.val} {y.val} := by
    rcases x.property with hx | ⟨a', ⟨-, ha'⟩, hxa⟩
    · rcases y.property with hy | ⟨b', ⟨-, hb'⟩, hyb⟩
      · exact (hxy' (hx.trans hy.symm)).elim
      · rw [← hyb]
        exact (separatedNhds_base H (fun e ↦ H.notMem (e ▸ hb'))
          (by rw [hyb]; exact fun e ↦ hxy' e)).symm
    · rw [← hxa]
      exact separatedNhds_base H (fun e ↦ H.notMem (e ▸ ha'))
        (by rw [hxa]; exact fun e ↦ hxy' e.symm)
  exact ⟨Subtype.val ⁻¹' U₁, Subtype.val ⁻¹' U₂, hU₁.preimage continuous_subtypeVal,
    hU₂.preimage continuous_subtypeVal, hx rfl, hy rfl, hd.preimage _⟩

/-- The basic neighbourhood of the twin over a path-connected set is path connected.
-/
theorem isPathConnected_twinNbhd (H : Hyp p A) {V : Set R} (hpV : p ∈ V)
    (hV : IsPathConnected V) : IsPathConnected (twinNbhd p A V) := by
  refine ⟨twin, mem_insert _ _, fun {y} hy ↦ ?_⟩
  rcases hy with rfl | ⟨x, ⟨hxV, hxA⟩, rfl⟩
  · exact JoinedIn.refl (mem_insert _ _)
  have hxp : x ≠ p := fun h ↦ H.notMem (h ▸ hxA)
  obtain ⟨δ, hδ⟩ := hV.joinedIn x hxV p hpV
  let γ : unitInterval → (insert p A : Set R) := fun s ↦ retractHalf p A (δ s)
  have hγ : Continuous γ := (continuous_retractHalf H).comp δ.continuous
  refine (joinedIn_of_map (γ := fun s ↦ lift (γ s)) (continuous_lift.comp hγ) ?_ ?_ ?_).symm
  · have : (γ 0).val = x := by
      simp only [γ, δ.source, retractHalf_of_mem (mem_insert_of_mem p hxA)]
    rw [lift_of_ne (this ▸ hxp), this]
  · have : (γ 1).val = p := by
      simp only [γ, δ.target, retractHalf_of_mem (mem_insert p A)]
    exact lift_of_eq this
  · intro s
    by_cases hs : (γ s).val = p
    · rw [lift_of_eq hs]
      exact mem_insert _ _
    · rw [lift_of_ne hs]
      refine mem_insert_of_mem _ ⟨(γ s).val, ⟨?_, mem_A_of_ne hs⟩, rfl⟩
      rcases retractHalf_eq_or (p := p) (A := A) (δ s) with e | e
      · change (retractHalf p A (δ s)).val ∈ V
        rw [e]
        exact hδ s
      · exact (hs e).elim

/-- Local arc connectedness passes from `R` to the new space. -/
theorem locallyArcConnectedSpace [T2Space R] [LocallyArcConnectedSpace R] (H : Hyp p A) :
    LocallyArcConnectedSpace (Space p A) := by
  refine ⟨fun z U hU hz ↦ ?_⟩
  cases z with
  | base r =>
    obtain ⟨W, hW, hrW, hWU, hWa⟩ := LocallyArcConnectedSpace.exists_open r (base ⁻¹' U)
      (hU.preimage (isOpenEmbedding_base H).continuous) hz
    exact ⟨base '' W, (isOpenEmbedding_base H).isOpenMap W hW, mem_image_of_mem base hrW,
      image_subset_iff.mpr hWU,
      (Homeomorph.arcConnectedSpace_iff
        ((isOpenEmbedding_base H).isEmbedding.homeomorphImage W)).mp hWa⟩
  | twin =>
    obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.mp (isOpen_iff.mp hU).right
    have hpW : p ∈ W := by
      have : (⟨p, mem_insert p A⟩ : (insert p A : Set R)) ∈ lift ⁻¹' U := by
        rw [mem_preimage, lift_of_eq rfl]
        exact hz
      rw [← hWU] at this
      exact this
    obtain ⟨V, hV, hpV, hVW, hVa⟩ := LocallyArcConnectedSpace.exists_open p W hW hpW
    refine ⟨twinNbhd p A V, isOpen_twinNbhd H hV hpV, mem_insert _ _, ?_, ?_⟩
    · rintro _ (rfl | ⟨x, ⟨hxV, hxA⟩, rfl⟩)
      · exact hz
      · have hxp : x ≠ p := fun h ↦ H.notMem (h ▸ hxA)
        have : (⟨x, mem_insert_of_mem p hxA⟩ : (insert p A : Set R)) ∈ lift ⁻¹' U := by
          rw [← hWU]
          exact hVW hxV
        rwa [mem_preimage, lift_of_ne hxp] at this
    · have := t2Space_twinNbhd H V
      have hVp : IsPathConnected V := by
        have := hVa
        have : Nonempty V := ⟨⟨p, hpV⟩⟩
        have : PathConnectedSpace V := PathPreconnectedSpace.pathConnectedSpace
        exact isPathConnected_iff_pathConnectedSpace.mpr inferInstance
      have : PathConnectedSpace (twinNbhd p A V) :=
        isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_twinNbhd H hpV hVp)
      have : InjectivelyPathConnectedSpace (twinNbhd p A V) :=
        injectivelyPathConnectedSpace_of_t2_pathPreconnected
      exact .of_injectivelyPathConnectedSpace

/-- The new space is not coherent. -/
theorem not_coherentSpace [T2Space R] [PathConnectedSpace R] (H : Hyp p A) :
    ¬ CoherentSpace (Space p A) := by
  intro hcoh
  have := t1Space H
  obtain ⟨a, ha⟩ := H.nonempty
  have hap : a ≠ p := fun h ↦ H.notMem (h ▸ ha)
  obtain ⟨δ⟩ := PathConnectedSpace.joined a p
  let γ : unitInterval → (insert p A : Set R) := fun s ↦ retractHalf p A (δ s)
  have hγ : Continuous γ := (continuous_retractHalf H).comp δ.continuous
  let K : Set R := range fun s ↦ (γ s).val
  have hKc : IsConnected K := isConnected_range (continuous_subtypeVal.comp hγ)
  have haK : a ∈ K := ⟨0, by simp [γ, retractHalf_of_mem (mem_insert_of_mem p ha)]⟩
  have hpK : p ∈ K := ⟨1, by simp [γ, retractHalf_of_mem (mem_insert p A)]⟩
  have hcl : p ∈ closure (K \ {p}) := by
    by_contra hn
    obtain ⟨x, hxK, hxu, hxv⟩ := hKc.isPreconnected _ _ isClosed_closure.isOpen_compl
      isOpen_compl_singleton (fun x _ ↦ by
        by_cases hx : x = p
        · exact Or.inl (hx ▸ hn)
        · exact Or.inr hx) ⟨p, hpK, hn⟩ ⟨a, haK, hap⟩
    exact hxu (subset_closure ⟨hxK, hxv⟩)
  let K₁ : Set (Space p A) := range fun s ↦ base (γ s).val
  let K₂ : Set (Space p A) := range fun s ↦ lift (γ s)
  have hK₁ : IsCompact K₁ :=
    isCompact_range (continuous_base.comp (continuous_subtypeVal.comp hγ))
  have hK₂ : IsCompact K₂ := isCompact_range (continuous_lift.comp hγ)
  have hint := hcoh.isCompact_inter K₁ K₂ hK₁ (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    hK₂ (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  have himg : toBase '' (K₁ ∩ K₂) = K \ {p} := by
    ext x
    constructor
    · rintro ⟨_, ⟨⟨s, rfl⟩, t, ht⟩, rfl⟩
      change lift (γ t) = base (γ s).val at ht
      by_cases hp : (γ t).val = p
      · rw [lift_of_eq hp] at ht
        exact nomatch ht
      · rw [lift_of_ne hp] at ht
        refine ⟨⟨s, rfl⟩, ?_⟩
        change toBase (base (γ s).val) ≠ p
        rw [← base_injective ht]
        exact hp
    · rintro ⟨⟨s, rfl⟩, hx⟩
      exact ⟨base (γ s).val, ⟨⟨s, rfl⟩, s, lift_of_ne hx⟩, rfl⟩
  have hclosed : IsClosed (K \ {p}) := by
    rw [← himg]
    exact (hint.image continuous_toBase).isClosed
  exact (hclosed.closure_eq ▸ hcl).right rfl

end TopologyByExample.HalfDouble

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.OpenProblemFrontierSpaces
section _Consolidated_008

/-!
# Canonical spaces integrated from solved frontier and sharpness open problems

This module exposes canonical space types and verified property declarations from solved open
problems in `TopologyByExample.OpenProblems.Solutions`:

1. `MooreZfcLSpace`: Moore's ZFC L-space (`TBE-OP-4824`) — perfectly normal, hereditarily
   Lindelöf, not separable.
2. `CountableCofinalityOrdinalsSpace`: ordinals `≤ ω₁ · ω` of countable cofinality
   (`TBE-OP-4831`, `TBE-OP-4833`) — Hausdorff, completely normal, sequentially compact, not weakly
   locally compact.
3. `SeqCompactTychonoffCorkscrew`: sequentially compact Tychonoff corkscrew (`TBE-OP-4834`,
   `TBE-OP-4869`) — regular, `T₁`, sequentially compact, not completely regular.
4. `SigmaProductCantorCubePowersetReals`: σ-product of `2^(Set ℝ)` (`TBE-OP-4852`, `TBE-OP-4859`,
   `TBE-OP-4860`) — Hausdorff, ccc, Fréchet–Urysohn, cardinality and weight exceeding `𝔠`.
5. `LexOmegaOneIntTop`: lexicographic `ω₁ × ℤ` with top point (`TBE-OP-4855`) — linearly
   orderable, hereditarily paracompact, not first countable.
6. `KuleszaSpace`: Kulesza's space (`TBE-OP-4856`) — metrizable, zero-dimensional, not linearly
   orderable.
7. `DeletedRatNiemytzkiCorkscrew` (`TBE-OP-4861`, `TBE-OP-4868`) — regular, Hausdorff, separable,
   first countable, not completely regular.
8. `SeqCompactNonUrysohnHausdorff`: `ω₁ × (ℕ ∪ {∞})` with two poles (`TBE-OP-4873`,
   `TBE-OP-4874`) — Hausdorff, sequentially compact, not Urysohn.
9. `vanDouwen_kcSpace`: KC property for existing `van-douwen-space` (`TBE-OP-4893`).
10. `UncountableJohnstoneDcpo`: `ω₁`-variant of Johnstone's dcpo (`TBE-OP-0427`, `TBE-OP-4897`) —
    `T₀`, well-filtered, Scott space, not sober.
11. `CompleteQBranchingTree`: complete `ℚ`-branching metric tree (`TBE-OP-4904`, `TBE-OP-4906`) —
    Polish, nowhere locally compact, not σ-compact, fixed-point property.
12. `CompactT1HomogeneousNonBihomogeneousInt`: compact `T₁` homogeneous non-bihomogeneous space on
    `ℤ` (`TBE-OP-4927`).
13. `VanMillPolBaireSpace`: van Mill–Pol Baire space whose countable power is not Baire
    (`TBE-OP-4934`, `TBE-OP-4937`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions

namespace TopologyByExample.OpenProblemFrontierSpaces

/-! ### 1. Moore's ZFC L-space (TBE-OP-4824) -/

/-- The chosen `ℤ`-independent family of points on the circle used in Moore's ZFC L-space. -/
def mooreZ : OmegaOne → AddCircle (1 : ℝ) :=
  MooreLSpace.exists_linearIndependent_omegaOne.choose

theorem mooreZ_linearIndependent : LinearIndependent ℤ mooreZ :=
  MooreLSpace.exists_linearIndependent_omegaOne.choose_spec

/-- Moore's ZFC L-space. -/
abbrev MooreZfcLSpace : Type :=
  MooreLSpace.MooreSpace mooreZ
    (MooreLSpace.osc TopologyByExample.OmegaOne.coherentSeq MooreLSpace.lowerTrace)

/-- Moore's ZFC L-space is regular. -/
theorem mooreZfcLSpace_regular : RegularSpace MooreZfcLSpace := inferInstance

/-- Moore's ZFC L-space is hereditarily Lindelöf. -/
theorem mooreZfcLSpace_hereditarilyLindelof : HereditarilyLindelofSpace MooreZfcLSpace :=
  MooreLSpace.hereditarilyLindelofSpace mooreZ _ mooreZ_linearIndependent
    (MooreLSpace.oscHypothesis_of _ _ MooreLSpace.coherentFTO_coherentSeq
      MooreLSpace.lowerTraceAxioms)
    MooreLSpace.uniformKronecker

/-- Moore's ZFC L-space is perfectly normal. -/
theorem mooreZfcLSpace_perfectlyNormal : PerfectlyNormalSpace MooreZfcLSpace :=
  (MooreLSpace.perfectlyNormal_not_separable_lindelof mooreZ _ mooreZ_linearIndependent
    (MooreLSpace.oscHypothesis_of _ _ MooreLSpace.coherentFTO_coherentSeq
      MooreLSpace.lowerTraceAxioms)
    MooreLSpace.uniformKronecker).1

/-- Moore's ZFC L-space is not separable. -/
theorem mooreZfcLSpace_not_separable : ¬ SeparableSpace MooreZfcLSpace :=
  (MooreLSpace.perfectlyNormal_not_separable_lindelof mooreZ _ mooreZ_linearIndependent
    (MooreLSpace.oscHypothesis_of _ _ MooreLSpace.coherentFTO_coherentSeq
      MooreLSpace.lowerTraceAxioms)
    MooreLSpace.uniformKronecker).2.1

/-- Moore's ZFC L-space is nonempty. -/
theorem mooreZfcLSpace_nonempty : Nonempty MooreZfcLSpace := ⟨⟨(⊥ : OmegaOne)⟩⟩

/-! ### 2. Countable-cofinality ordinals ≤ ω₁ · ω (TBE-OP-4831, TBE-OP-4833) -/

/-- The ordinals `α ≤ ω₁ · ω` of countable cofinality. -/
abbrev CountableCofinalityOrdinalsSpace : Type := CountableCofinalityOrdinals.Space

instance : Nonempty CountableCofinalityOrdinalsSpace :=
  ⟨CountableCofinalityOrdinals.homeomorph.symm ⟨0, zero_le, by simp⟩⟩

/-- `CountableCofinalityOrdinalsSpace` is not weakly locally compact. -/
theorem countableCofinalityOrdinals_not_wlc :
    ¬ WeaklyLocallyCompactSpace CountableCofinalityOrdinalsSpace :=
  CountableCofinalityOrdinals.not_weaklyLocallyCompactSpace

/-! ### 3. Sequentially compact Tychonoff corkscrew (TBE-OP-4834, TBE-OP-4869) -/

/-- The sequentially compact Tychonoff corkscrew. -/
abbrev SeqCompactTychonoffCorkscrew : Type :=
  RegularNotCompletelyRegular.SquareCorkscrew.Corkscrew

/-- `SeqCompactTychonoffCorkscrew` is regular. -/
theorem seqCompactTychonoffCorkscrew_regular : RegularSpace SeqCompactTychonoffCorkscrew :=
  RegularNotCompletelyRegular.SquareCorkscrew.regularSpace

/-- `SeqCompactTychonoffCorkscrew` is sequentially compact. -/
theorem seqCompactTychonoffCorkscrew_seqCompact : SeqCompactSpace SeqCompactTychonoffCorkscrew :=
  RegularNotCompletelyRegular.SquareCorkscrew.seqCompactSpace

/-- `SeqCompactTychonoffCorkscrew` is not completely regular. -/
theorem seqCompactTychonoffCorkscrew_not_completelyRegular :
    ¬ CompletelyRegularSpace SeqCompactTychonoffCorkscrew :=
  RegularNotCompletelyRegular.SquareCorkscrew.not_completelyRegularSpace

/-! ### 4. σ-product of Cantor cube 2^(Set ℝ) (TBE-OP-4852, TBE-OP-4859, TBE-OP-4860) -/

/-- The σ-product of the Cantor cube indexed by `Set ℝ`. -/
abbrev SigmaProductCantorCubePowersetReals : Type :=
  SigmaProductCantorCube.SigmaProduct (Set ℝ)

/-- `SigmaProductCantorCubePowersetReals` satisfies the countable chain condition. -/
theorem sigmaProductCantorCube_ccc :
    ∀ S : Set (Set SigmaProductCantorCubePowersetReals),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  SigmaProductCantorCube.ccc

/-- `SigmaProductCantorCubePowersetReals` has cardinality strictly greater than `𝔠`. -/
theorem sigmaProductCantorCube_not_cardLeC :
    ¬ (#SigmaProductCantorCubePowersetReals ≤ 𝔠) :=
  SigmaProductCantorCube.not_cardinalityAtMostContinuum

/-- `SigmaProductCantorCubePowersetReals` has weight strictly greater than `𝔠`. -/
theorem sigmaProductCantorCube_not_weightLeC :
    ¬ WeightAtMostContinuum SigmaProductCantorCubePowersetReals :=
  SigmaProductCantorCube.not_weightAtMostContinuum

/-! ### 5. Lexicographic ω₁ × ℤ with top point (TBE-OP-4855) -/

/-- The lexicographic order `ω₁ × ℤ` with a top point adjoined, in its order topology. -/
abbrev LexOmegaOneIntTop : Type := TbeOp4855.Space

/-- `LexOmegaOneIntTop` is linearly orderable. -/
theorem lexOmegaOneIntTop_linearlyOrderable :
    ∃ o : LinearOrder LexOmegaOneIntTop, @OrderTopology LexOmegaOneIntTop _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- `LexOmegaOneIntTop` is hereditarily paracompact. -/
theorem lexOmegaOneIntTop_hereditarilyParacompact :
    HereditarilyParacompactSpace LexOmegaOneIntTop :=
  TbeOp4855.hereditarilyParacompactSpace

/-- `LexOmegaOneIntTop` is not first countable. -/
theorem lexOmegaOneIntTop_not_firstCountable : ¬ FirstCountableTopology LexOmegaOneIntTop :=
  TbeOp4855.not_firstCountableTopology

/-! ### 6. Kulesza's space (TBE-OP-4856) -/

/-- Kulesza's metrizable zero-dimensional space with `Ind > 0`. -/
abbrev KuleszaSpace : Type := Kulesza.KuleszaSpace

/-- Kulesza's space is metrizable. -/
theorem kuleszaSpace_metrizable : MetrizableSpace KuleszaSpace := Kulesza.metrizableSpace

/-- Kulesza's space is zero-dimensional. -/
theorem kuleszaSpace_zeroDimensional : ZeroDimensionalSpace KuleszaSpace :=
  Kulesza.zeroDimensionalSpace

/-- Kulesza's space is not linearly orderable. -/
theorem kuleszaSpace_not_linearlyOrderable :
    ¬ ∃ o : LinearOrder KuleszaSpace, @OrderTopology KuleszaSpace _ o.toPreorder := by
  rintro ⟨o, ho⟩
  exact Kulesza.not_clopenSeparated
    (@Kulesza.clopenSeparated_of_orderTopology KuleszaSpace _ o ho Kulesza.zeroDimensionalSpace)

/-- Kulesza's space is not weakly locally compact: every basic neighbourhood of the constant-`⊥`
sequence leaves cofinitely many coordinates free to take all successor ordinals in `ω₁`, which is
unbounded and hence cannot lie inside a compact subset. -/
theorem kuleszaSpace_not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace KuleszaSpace := by
  intro hwlc
  let z0 : KuleszaSpace := ⟨fun _ ↦ ⊥, by
    refine ⟨Order.not_isSuccLimit_bot, fun k hk ↦ (Order.not_isSuccLimit_bot hk).elim⟩⟩
  obtain ⟨K, hKc, hKmem⟩ := hwlc.exists_compact_mem_nhds z0
  obtain ⟨V, hVK, hVo, hz0V⟩ := mem_nhds_iff.mp hKmem
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
  obtain ⟨I, u, hu, huW⟩ := isOpen_pi_iff.mp hWo z0.val hz0V
  let m : ℕ := I.sup id + 1
  have hm_notMem : m ∉ I :=
    fun hm ↦ Nat.not_lt_of_ge (Finset.le_sup (f := id) hm) (Nat.lt_succ_self _)
  have himg : IsCompact ((fun w : KuleszaSpace ↦ w.val m) '' K) :=
    hKc.image (Kulesza.continuous_coord m)
  obtain ⟨s, hs⟩ := himg.elim_finite_subcover (fun γ : OmegaOne ↦ Set.Iio γ)
    (fun _ ↦ isOpen_Iio) (fun α _ ↦ mem_iUnion.mpr ⟨Order.succ α, Order.lt_succ α⟩)
  let bound : OmegaOne := s.sup id
  let a : ℕ → OmegaOne := fun i ↦ if i = m then Order.succ bound else ⊥
  have ha_mem : a ∈ Kulesza.kSet := by
    refine ⟨by simp [a, m],
      fun k hk ↦ by
        dsimp [a] at hk
        split_ifs at hk
        · exact (Order.not_isSuccLimit_succ _ hk).elim
        · exact (Order.not_isSuccLimit_bot hk).elim⟩
  have haW : a ∈ W := huW fun i hi ↦ by
    have hne : i ≠ m := fun heq ↦ hm_notMem (heq ▸ hi)
    simpa [a, hne] using (hu i hi).2
  have hbound_mem : Order.succ bound ∈ (fun w : KuleszaSpace ↦ w.val m) '' K :=
    ⟨⟨a, ha_mem⟩, hVK haW, by simp [a]⟩
  obtain ⟨γ, hγs, hlt⟩ := mem_iUnion₂.mp (hs hbound_mem)
  exact not_lt_of_ge (le_trans (Finset.le_sup (f := id) hγs) (Order.le_succ bound)) hlt

/-! ### 7. Deleted rational Bernstein–Niemytzki corkscrew (TBE-OP-4861, TBE-OP-4868) -/

/-- The deleted rational Bernstein–Niemytzki corkscrew. -/
abbrev DeletedRatNiemytzkiCorkscrew : Type :=
  TopologyByExample.S2MillerRefinements.DeletedRatNiemytzkiCorkscrew

/-- `DeletedRatNiemytzkiCorkscrew` is not completely regular. -/
theorem deletedRatNiemytzkiCorkscrew_not_completelyRegular :
    ¬ CompletelyRegularSpace DeletedRatNiemytzkiCorkscrew :=
  TopologyByExample.S2MillerRefinements.DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace

/-- `DeletedRatNiemytzkiCorkscrew` is first countable. -/
theorem deletedRatNiemytzkiCorkscrew_firstCountable :
    FirstCountableTopology DeletedRatNiemytzkiCorkscrew :=
  inferInstance

/-! ### 8. Sequentially compact non-Urysohn Hausdorff space (TBE-OP-4873, TBE-OP-4874) -/

/-- `ω₁ × (ℕ ∪ {∞})` with two poles adjoined. -/
abbrev SeqCompactNonUrysohnHausdorff : Type := T2NotUrysohnSeqCompact.Pt

/-- `SeqCompactNonUrysohnHausdorff` is not Urysohn. -/
theorem seqCompactNonUrysohnHausdorff_not_urysohn :
    ¬ T25Space SeqCompactNonUrysohnHausdorff :=
  T2NotUrysohnSeqCompact.not_t25Space

/-- `SeqCompactNonUrysohnHausdorff` is a Baire space. -/
theorem seqCompactNonUrysohnHausdorff_baire :
    BaireSpace SeqCompactNonUrysohnHausdorff :=
  T2NotUrysohnSeqCompact.baireSpace

/-- `SeqCompactTychonoffCorkscrew` is not first countable. -/
theorem seqCompactTychonoffCorkscrew_not_firstCountable :
    ¬ FirstCountableTopology SeqCompactTychonoffCorkscrew :=
  RegularNotCompletelyRegular.SquareCorkscrew.not_firstCountableTopology

/-! ### 9. KC property of Van Douwen's space (TBE-OP-4893) -/

/-- Van Douwen's space is a KC-space (every compact subset is closed). -/
theorem vanDouwen_kcSpace :
    KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  CoSober.VanDouwen.kcSpace TopologyByExample.MADSlicing.labelledFamily

/-! ### 10. Uncountable Johnstone dcpo (TBE-OP-0427, TBE-OP-4897) -/

/-- The `ω₁`-variant of Johnstone's dcpo with its Scott topology. -/
structure UncountableJohnstoneDcpo : Type where
  /-- The underlying point of `TbeOp0427.UncountableJohnstone`. -/
  val : TbeOp0427.UncountableJohnstone

namespace UncountableJohnstoneDcpo

instance : TopologicalSpace UncountableJohnstoneDcpo :=
  TopologicalSpace.induced UncountableJohnstoneDcpo.val
    TbeOp0427.UncountableJohnstone.scottTopology

attribute [local instance] TbeOp0427.UncountableJohnstone.scottTopology

/-- Canonical homeomorphism with `TbeOp0427.UncountableJohnstone`. -/
def homeomorphVal : UncountableJohnstoneDcpo ≃ₜ TbeOp0427.UncountableJohnstone where
  toFun := UncountableJohnstoneDcpo.val
  invFun := UncountableJohnstoneDcpo.mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

/-- `UncountableJohnstoneDcpo` is a Scott space. -/
theorem scottTopologySpace : ScottTopologySpace UncountableJohnstoneDcpo := by
  have h : ScottTopologySpace TbeOp0427.UncountableJohnstone :=
    ScottBridge.scottTopologySpace TbeOp0427.UncountableJohnstone.isScottTopology_scottTopology
  exact (Homeomorph.scottTopologySpace_iff homeomorphVal).2 h

/-- `UncountableJohnstoneDcpo` is `T₀`. -/
theorem t0Space : T0Space UncountableJohnstoneDcpo := by
  have : T0Space TbeOp0427.UncountableJohnstone :=
    ScottBridge.t0Space TbeOp0427.UncountableJohnstone.isScottTopology_scottTopology
  exact homeomorphVal.isEmbedding.t0Space

/-- `UncountableJohnstoneDcpo` is well-filtered. -/
theorem wellFilteredSpace : WellFilteredSpace UncountableJohnstoneDcpo := by
  have h : WellFilteredSpace TbeOp0427.UncountableJohnstone :=
    TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace.1
      TbeOp0427.UncountableJohnstone.isWellFilteredSpace
  exact (Homeomorph.wellFilteredSpace_iff homeomorphVal).2 h

/-- `UncountableJohnstoneDcpo` is not sober. -/
theorem not_soberSpace : ¬ SoberSpace UncountableJohnstoneDcpo := fun h ↦
  TbeOp0427.UncountableJohnstone.not_isSoberSpace
    (ScottBool.isSoberSpace_iff_soberSpace.2 ((Homeomorph.soberSpace_iff homeomorphVal).1 h))

/-- `UncountableJohnstoneDcpo` is uncountable. -/
theorem not_countable : ¬ Countable UncountableJohnstoneDcpo := fun h ↦ by
  let _ : Countable UncountableJohnstoneDcpo := h
  exact TbeOp0427.UncountableJohnstone.not_countable homeomorphVal.symm.injective.countable

/-- `UncountableJohnstoneDcpo` is not compact. -/
theorem not_compactSpace : ¬ CompactSpace UncountableJohnstoneDcpo := fun h ↦ by
  let _ : CompactSpace UncountableJohnstoneDcpo := h
  apply TbeOp0427.UncountableJohnstone.not_compactSpace
  rw [← isCompact_univ_iff, ← homeomorphVal.range_coe]
  exact isCompact_range homeomorphVal.continuous

/-- `UncountableJohnstoneDcpo` is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace UncountableJohnstoneDcpo := fun h ↦
  TbeOp0427.UncountableJohnstone.not_coherentSpace
    ((Homeomorph.coherentSpace_iff homeomorphVal).1 h)

/-- `UncountableJohnstoneDcpo` is a Baire space. -/
theorem baireSpace : BaireSpace UncountableJohnstoneDcpo :=
  have := TbeOp0427.UncountableJohnstone.baireSpace
  homeomorphVal.isOpenEmbedding.baireSpace

instance : Nonempty UncountableJohnstoneDcpo :=
  ⟨⟨.top ⊥⟩⟩

end UncountableJohnstoneDcpo

/-! ### 11. Complete ℚ-branching metric tree (TBE-OP-4904, TBE-OP-4906) -/

/-- The complete metric tree with countable branching at every rational interior point. -/
abbrev CompleteQBranchingTree : Type := BranchingTree.Space

/-- `CompleteQBranchingTree` has the fixed-point property. -/
theorem completeQBranchingTree_fpp : FixedPointProperty CompleteQBranchingTree :=
  BranchingTree.fixedPointProperty

/-- `CompleteQBranchingTree` is nowhere locally compact. -/
theorem completeQBranchingTree_nowhereLocallyCompact :
    NowhereLocallyCompactSpace CompleteQBranchingTree :=
  BranchingTree.nowhereLocallyCompact

/-- `CompleteQBranchingTree` is not σ-compact. -/
theorem completeQBranchingTree_not_sigmaCompact : ¬ SigmaCompactSpace CompleteQBranchingTree :=
  BranchingTree.not_sigmaCompact

/-! ### 12. Compact T₁ homogeneous non-bihomogeneous space on ℤ (TBE-OP-4927) -/

/-- Compact `T₁` homogeneous non-bihomogeneous space on `ℤ`. -/
abbrev CompactT1HomogeneousNonBihomogeneousInt : Type := TbeOp4927.Space

/-- `CompactT1HomogeneousNonBihomogeneousInt` is not bihomogeneous. -/
theorem compactT1HomogeneousNonBihomogeneousInt_not_bihomogeneous :
    ¬ BihomogeneousSpace CompactT1HomogeneousNonBihomogeneousInt :=
  TbeOp4927.not_bihomogeneous

/-! ### 13. van Mill–Pol Baire space with non-Baire countable power (TBE-OP-4934, TBE-OP-4937) -/

/-- The chosen stationary subset `B ⊆ ω₁` from the Ulam partition used in the van Mill–Pol
Baire space. -/
def vanMillPolStationary : Set OmegaOne :=
  FirstCountableCorsonNonEberlein.exists_ulam_partition.choose

theorem vanMillPolStationary_isStationary :
    FirstCountableCorsonNonEberlein.IsStationary vanMillPolStationary :=
  FirstCountableCorsonNonEberlein.exists_ulam_partition.choose_spec.choose_spec.1

theorem vanMillPolStationary_compl_isStationary :
    FirstCountableCorsonNonEberlein.IsStationary vanMillPolStationaryᶜ := by
  obtain ⟨A, -, hA, hdisj, -⟩ := FirstCountableCorsonNonEberlein.exists_ulam_partition.choose_spec
  exact fun C hC ↦
    (hA 0 C hC).mono (inter_subset_inter_right _ fun _ hx ↦ disjoint_left.1 (hdisj 0).symm hx)

/-- The van Mill–Pol Baire space `SupSpace B ⊕ SupSpace Bᶜ` whose countable power is not Baire. -/
abbrev VanMillPolBaireSpace : Type :=
  StationaryBaire.SupSpace vanMillPolStationary ⊕ StationaryBaire.SupSpace vanMillPolStationaryᶜ

/-- `VanMillPolBaireSpace` is a Baire space. -/
theorem vanMillPolBaireSpace_baire : BaireSpace VanMillPolBaireSpace :=
  baireSpace_sum_iff.2
    ⟨StationaryBaire.baireSpace_supSpace vanMillPolStationary_isStationary,
     StationaryBaire.baireSpace_supSpace vanMillPolStationary_compl_isStationary⟩

/-- The countable power of `VanMillPolBaireSpace` is not a Baire space. -/
theorem vanMillPolBaireSpace_countablePower_not_baire :
    ¬ BaireSpace (ℕ → VanMillPolBaireSpace) :=
  StationaryBaire.not_baireSpace_pi_sum
    (StationaryBaire.unbounded_of_isStationary vanMillPolStationary_isStationary)
    (StationaryBaire.unbounded_of_isStationary vanMillPolStationary_compl_isStationary)
    disjoint_compl_right

end TopologyByExample.OpenProblemFrontierSpaces

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.BasicSeparation
section _Consolidated_009

/-!
# Separation properties of frontier examples

Moore's L-space embeds into a product of countable spaces. Its noncompactness
follows from the oscillation theorem and the uniform Kronecker theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.BasicSeparation

open OpenProblemFrontierSpaces OpenProblems.Solutions Topology TopologicalSpace Set

/-- The excluded point adds one point to the two ordinary points. -/
theorem excludedPoint_finite : Finite (OpenExtension Bool) := by
  unfold OpenExtension
  infer_instance

/-- Changing the topology does not change the cardinality. -/
theorem indiscreteNat_not_finite : ¬ Finite (WithTopology ℕ ⊤) := by
  have : Infinite (WithTopology ℕ ⊤) := (WithTopology.equiv ℕ ⊤).infinite_iff.mpr inferInstance
  exact Infinite.not_finite

theorem vanMillPol_metrizable : MetrizableSpace VanMillPolBaireSpace := by
  have h (S : Set OmegaOne) : MetrizableSpace (StationaryBaire.SupSpace S) := by
    have : MetrizableSpace (ℕ → StationaryBaire.DOmega) :=
      metrizableSpace_pi_nat_iff.mpr inferInstance
    exact (IsEmbedding.subtypeVal (p := fun f ↦ StationaryBaire.seqSup f ∈ S)).metrizableSpace
  exact metrizableSpace_sum_iff.mpr ⟨h _, h _⟩

theorem vanMillPol_not_completelyMetrizable :
    ¬IsCompletelyMetrizableSpace VanMillPolBaireSpace := by
  intro h
  have := isCompletelyMetrizableSpace_pi_nat_iff.mpr h
  exact vanMillPolBaireSpace_countablePower_not_baire inferInstance

open StationaryBaire in
theorem vanMillPol_not_separable : ¬SeparableSpace VanMillPolBaireSpace := by
  intro h
  have := (separableSpace_sum_iff.mp h).1
  let f (x : SupSpace vanMillPolStationary) := x.val 0
  have hf : Function.Surjective f := by
    intro y
    obtain ⟨g, hg, hs⟩ := exists_mem_cyl
      (unbounded_of_isStationary vanMillPolStationary_isStationary) [DOmega.toOmega y]
    exact ⟨⟨g, hs⟩, DOmega.toOmega.injective (hg 0 (by simp))⟩
  have hsep := hf.denseRange.separableSpace ((continuous_apply 0).comp continuous_subtypeVal)
  have := separableSpace_iff_countable.mp hsep
  exact not_countable_univ (α := OmegaOne)
    (DOmega.toOmega.surjective.range_eq ▸ countable_range DOmega.toOmega)

theorem vanMillPol_zeroDimensional : ZeroDimensionalSpace VanMillPolBaireSpace := by
  have h (S : Set OmegaOne) : ZeroDimensionalSpace (StationaryBaire.SupSpace S) :=
    zeroDimensionalSpace_of_isInducing
      (IsInducing.subtypeVal (t := {f | StationaryBaire.seqSup f ∈ S}))
  exact zeroDimensionalSpace_sum_iff.mpr ⟨h _, h _⟩

theorem sigmaProduct_zeroDimensional : ZeroDimensionalSpace SigmaProductCantorCubePowersetReals :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

open Spaces.DeletedFortCube in
theorem deletedFortCube_not_firstCountable : ¬FirstCountableTopology Space := by
  intro h
  let : Uncountable DiscreteReal :=
    Function.Injective.uncountable (f := DiscreteReal.mk) (fun _ _ e ↦ congrArg DiscreteReal.val e)
  let f : OnePoint DiscreteReal → Space := fun t ↦
    ⟨fun i ↦ if i = 0 then t else ↑(DiscreteReal.mk 0), 1, by simp⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases hi : i = 0
    · simp only [ite_eq_left hi]
      exact continuous_id
    · simp only [ite_eq_right hi]
      exact continuous_const
  exact FortSpaces.not_firstCountableTopology (X := DiscreteReal)
    (IsEmbedding.of_leftInverse (f := fun p : Space ↦ p.val 0) (g := f)
      (by intro t; simp [f])
      ((continuous_apply _).comp continuous_subtypeVal) hf).firstCountableTopology

open MooreLSpace

private theorem moore_t2 {z : Ω → UnitAddCircle} (c : Ω → Ω → ℕ)
    (hz : LinearIndependent ℤ z) : T2Space (MooreSpace z c) := by
  refine IsEmbedding.t2Space (f := embed z c) ⟨isInducing_embed z c, ?_⟩
  have hne (x y : MooreSpace z c) (hlt : x.toΩ < y.toΩ) : embed z c x ≠ embed z c y := by
    intro e
    exact nsmul_ne_zero_of_linearIndependent hz x.toΩ (Nat.succ_ne_zero (c x.toΩ y.toΩ))
      (by simpa [embed, point, hlt] using congrFun e.symm x.toΩ)
  rintro ⟨x⟩ ⟨y⟩ e
  rcases lt_trichotomy x y with h | rfl | h
  · exact (hne _ _ h e).elim
  · rfl
  · exact (hne _ _ h e.symm).elim

theorem mooreZfcLSpace_t2 : T2Space MooreZfcLSpace :=
  moore_t2 _ mooreZ_linearIndependent

private theorem moore_zeroDimensional (z : Ω → UnitAddCircle) (c : Ω → Ω → ℕ) :
    ZeroDimensionalSpace (MooreSpace z c) := by
  let S (α : Ω) := range fun n : ℕ ↦ n • z α
  let : ∀ α, ZeroDimensionalSpace (S α) := fun α ↦ by
    have := (countable_range fun n : ℕ ↦ n • z α).to_subtype
    exact CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum
      (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum)
  have h (x : MooreSpace z c) (α : Ω) : embed z c x α ∈ S α := by
    unfold embed point
    split
    · exact ⟨_, rfl⟩
    · exact ⟨0, zero_smul _ _⟩
  let f : MooreSpace z c → ∀ α, S α := fun x α ↦ ⟨_, h x α⟩
  have hf : Continuous f := continuous_pi fun α ↦
    ((continuous_apply α).comp (isInducing_embed z c).continuous).subtype_mk _
  exact zeroDimensionalSpace_of_isInducing (IsInducing.of_comp hf
    (continuous_pi (fun α ↦ continuous_subtypeVal.comp (continuous_apply α)))
    (isInducing_embed z c))

theorem mooreZfcLSpace_zeroDimensional : ZeroDimensionalSpace MooreZfcLSpace :=
  moore_zeroDimensional _ _

private theorem moore_not_compact (z : Ω → UnitAddCircle) (c : Ω → Ω → ℕ)
    (hz : LinearIndependent ℤ z) (hc : OscHypothesis c) : ¬CompactSpace (MooreSpace z c) := by
  intro h
  let p (α : Ω) (x : MooreSpace z c) := embed z c x α
  have hkr (α : Ω) : ∃ N : ℕ, ∀ u : UnitAddCircle, ∃ m ≤ N,
      u + m • z α ∉ range (p α) := by
    have hclosed : IsClosed (range (p α)) :=
      (isCompact_range ((continuous_apply α).comp (isInducing_embed z c).continuous)).isClosed
    have hmiss : -z α ∉ range (p α) := by
      rintro ⟨x, hx⟩
      have hn (n : ℕ) : n • z α ≠ -z α := by
        intro he
        apply nsmul_ne_zero_of_linearIndependent hz α (Nat.succ_ne_zero n)
        rw [succ_nsmul, he, neg_add_cancel]
      simp only [p, embed, point] at hx
      split at hx
      · exact hn _ hx
      · exact hn 0 (by simpa using hx)
    let a : Fin 1 → Ω := fun _ ↦ α
    obtain ⟨N, hN⟩ := uniformKronecker 1 (z ∘ a) (hz.comp _ (Function.injective_of_subsingleton a))
      _ (hclosed.isOpen_compl.preimage (continuous_apply (0 : Fin 1))) ⟨fun _ ↦ -z α, hmiss⟩
    refine ⟨N, fun u ↦ ?_⟩
    obtain ⟨m, hm, hmu⟩ := hN fun _ ↦ u
    exact ⟨m, hm, hmu⟩
  choose N hN using hkr
  obtain ⟨n, hn⟩ := exists_not_bddAbove_fiber not_bddAbove_univ N
  let A : Set (Fin 1 → Ω) := {a | N (a 0) = n}
  have hA (γ : Ω) : ∃ a ∈ A, ∀ i, γ < a i := by
    obtain ⟨α, hα, hγα⟩ := not_bddAbove_iff.mp hn γ
    exact ⟨fun _ ↦ α, hα.2, fun _ ↦ hγα⟩
  obtain ⟨a, ha, b, -, hab, hcb⟩ := hc 1 A univ hA (not_bddAbove_iff.mp not_bddAbove_univ) n
  obtain ⟨m, hm, hmu⟩ := hN (a 0) ((c (a 0) (b 0) + 1) • z (a 0))
  change N (a 0) = n at ha
  rw [ha] at hm
  let i : Fin (n + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  refine hmu ⟨⟨b i⟩, ?_⟩
  simp only [p, embed, point, ite_eq_left (hab 0 i), hcb 0 i]
  rw [add_right_comm, add_nsmul]

theorem mooreZfcLSpace_not_compact : ¬CompactSpace MooreZfcLSpace :=
  moore_not_compact _ _ mooreZ_linearIndependent
    (oscHypothesis_of _ _ coherentFTO_coherentSeq lowerTraceAxioms)

end TopologyByExample.BasicSeparation

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.CorkscrewFunctions
section _Consolidated_010

/-!
# Separation by functions on two corkscrews

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CorkscrewFunctions

open OpenProblemFrontierSpaces (SeqCompactTychonoffCorkscrew)

theorem seq_not_functionallyHausdorff :
    ¬ FunctionallyHausdorffSpace SeqCompactTychonoffCorkscrew := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro he; cases he)
  exact hf (OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.ideal_values_eq
    f.continuous)


/-- Countable neighbourhoods in a regular Hausdorff space can be shrunk to clopen ones. -/
theorem exists_clopen_of_countable {X : Type*} [TopologicalSpace X] [RegularSpace X] [T1Space X]
    {x : X} {U : Set X} (hU : U ∈ 𝓝 x) (hc : U.Countable) :
    ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨K, hxK, hK, hKU⟩ := exists_mem_nhds_isClosed_subset hU
  have := (hc.mono hKU).to_subtype
  let p : K := ⟨x, mem_of_mem_nhds hxK⟩
  let W : Set K := Subtype.val ⁻¹' interior K
  have hW : IsOpen W := isOpen_interior.preimage continuous_subtypeVal
  have hp : p ∈ W := mem_interior_iff_mem_nhds.mpr hxK
  obtain ⟨f, h0, h1, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := p)) hW.isClosed_compl (disjoint_singleton_left.mpr (not_not.mpr hp))
  obtain ⟨t, ht, ht'⟩ : ∃ t ∈ Ioo (0 : ℝ) 1, t ∉ range f := by
    apply not_subset.mp
    intro h
    have he := (countable_range f).mono h
    norm_num at he
  let A := f ⁻¹' Iio t
  have hA : IsOpen A := isOpen_Iio.preimage f.continuous
  have hAc : IsClosed A := by
    have he : A = f ⁻¹' Iic t := Set.ext fun y ↦
      ⟨fun hy ↦ (show f y < t from hy).le, fun hy ↦ lt_of_le_of_ne hy
        (fun he ↦ ht' ⟨y, he⟩)⟩
    rw [he]
    exact isClosed_Iic.preimage f.continuous
  have hAW : A ⊆ W := by
    intro y hy
    by_contra hn
    have hlt : f y < t := hy
    rw [show f y = 1 from h1 hn] at hlt
    exact ht.2.not_ge hlt.le
  refine ⟨Subtype.val '' A, ⟨hK.isClosedEmbedding_subtypeVal.isClosedMap _ hAc, ?_⟩,
    ⟨p, ?_, rfl⟩, image_subset_iff.mpr fun y _ ↦ hKU y.property⟩
  · obtain ⟨V, hV, hVA⟩ := isOpen_induced_iff.mp hA
    have he : Subtype.val '' A = V ∩ interior K := by
      refine Subset.antisymm (image_subset_iff.mpr fun y hy ↦
        ⟨(Set.ext_iff.mp hVA _).mpr hy, hAW hy⟩) ?_
      exact fun y hy ↦ ⟨⟨y, interior_subset hy.2⟩,
        (Set.ext_iff.mp hVA _).mp hy.1, rfl⟩
    rw [he]
    exact hV.inter isOpen_interior
  · change f p < t
    rw [show f p = 0 from h0 rfl]
    exact ht.1

open S2MillerRefinements S2MillerRefinements.RatNiemytzki

private theorem level_countable (p : RatNiemytzki) :
    ∃ U : Set RatNiemytzki, IsOpen U ∧ p ∈ U ∧ U.Countable := by
  let A := {x : ℝ | axisPt x ≠ p}
  refine ⟨(axisPt '' A)ᶜ, (isClosed_axisPt_image A).isOpen_compl,
    fun ⟨x, hx, he⟩ ↦ hx he, (countable_upperRat.insert p).mono ?_⟩
  intro q hq
  by_cases hn : q.val.toPlane.2 = 0
  · have he : q = axisPt q.val.toPlane.1 := Subtype.ext (Niemytzki.eq_axisPt hn)
    exact Or.inl (by_contra fun h ↦ hq ⟨_, he ▸ h, he.symm⟩)
  · exact Or.inr (lt_of_le_of_ne q.val.snd_nonneg (Ne.symm hn))

open DoubleJones.Data.DeletedSpace

private theorem ordinary_countable {x : DeletedRatNiemytzkiCorkscrew}
    (hx : x ≠ pos ratNiemytzkiGluing) : ∃ V ∈ 𝓝 x, Set.Countable V := by
  let d := ratNiemytzkiGluing
  obtain ⟨u, hu⟩ := d.surjective_quotient x.val
  cases u with
  | neg => exact (x.property hu.symm).elim
  | pos => exact (hx (Subtype.ext hu.symm)).elim
  | layer n p =>
    obtain ⟨U, hU, hp, hc⟩ := level_countable p
    let V := ⋃ j : ℤ, chart d j '' U
    have ho : IsOpen V := by
      apply DoubleJones.Data.DeletedSpace.isOpen_iff.mpr
      constructor
      · intro j
        have he : chart d j ⁻¹' V = U := by
          ext q
          refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion.mpr ⟨j, mem_image_of_mem _ h⟩⟩
          obtain ⟨k, y, hy, he⟩ := mem_iUnion.mp h
          exact (DoubleJones.Space.point.inj (congrArg Subtype.val he)).2 ▸ hy
        rwa [he]
      · intro h
        obtain ⟨j, y, _, he⟩ := mem_iUnion.mp h
        cases congrArg Subtype.val he
    exact ⟨V, ho.mem_nhds (mem_iUnion.mpr ⟨n, p, hp, Subtype.ext hu⟩),
      countable_iUnion fun _ ↦ hc.image _⟩

theorem deleted_totallySeparated : TotallySeparatedSpace DeletedRatNiemytzkiCorkscrew := by
  have sep (x y : DeletedRatNiemytzkiCorkscrew) (hx : x ≠ pos ratNiemytzkiGluing)
      (hne : x ≠ y) : ∃ V, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
    obtain ⟨U, hU, hc⟩ := ordinary_countable hx
    obtain ⟨V, hV, hxV, hs⟩ := exists_clopen_of_countable
      (Filter.inter_mem hU (isClosed_singleton.isOpen_compl.mem_nhds hne))
      (hc.mono inter_subset_left)
    exact ⟨V, hV, hxV, fun h ↦ (hs h).2 rfl⟩
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  by_cases hx : x = pos ratNiemytzkiGluing
  · obtain ⟨V, hV, hy, hxV⟩ := sep y x (hx ▸ hxy.symm) hxy.symm
    exact ⟨Vᶜ, hV.compl, hxV, not_not.mpr hy⟩
  · exact sep x y hx hxy

end TopologyByExample.CorkscrewFunctions

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.CubeCovering
section _Consolidated_011

/-!
# Normality of the deleted Fort cube and compact covers of finite supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.Spaces.DeletedFortCube

/-- Two coordinate axes are disjoint closed sets with no disjoint open neighbourhoods. -/
public theorem not_normalSpace : ¬ NormalSpace Space := by
  classical
  intro h
  have : Uncountable DiscreteReal := uncountable_discreteReal
  let A (i : Fin 3) : Set Space := {x | ∀ j, j ≠ i → x.val j = ∞}
  have hc (i : Fin 3) : IsClosed (A i) := by
    unfold A
    simp only [ofPred_forall]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply j).comp continuous_subtypeVal) continuous_const
  have hd : Disjoint (A 0) (A 1) := by
    refine disjoint_left.mpr fun x h₀ h₁ ↦ ?_
    obtain ⟨j,hj⟩ := x.property
    by_cases h : j = 0
    · subst j
      exact hj (h₁ 0 (by decide))
    exact hj (h₀ j h)
  obtain ⟨U,V,hu,hv,ha,hb,hdj⟩ := normal_separation (hc 0) (hc 1) hd
  have hm (i : Fin 3) (a : DiscreteReal) : axis i a ∈ A i :=
    fun j hj ↦ by simp [axis,hj]
  choose E he hE using fun a ↦ axis_box hu (ha (hm 0 a))
  choose F hf hF using fun a ↦ axis_box hv (hb (hm 1 a))
  obtain ⟨g,hg⟩ := free_triple (fun a ↦ E a ∪ F a) fun a ↦ (he a).union (hf a)
  exact disjoint_left.mp hdj (hE (g 0) g rfl fun j hj h ↦ hg 0 j hj (Or.inl h))
    (hF (g 1) g rfl fun j hj h ↦ hg 1 j hj (Or.inr h))

end TopologyByExample.Spaces.DeletedFortCube

namespace TopologyByExample.OpenProblemFrontierSpaces

open OpenProblems.Solutions.SigmaProductCantorCube

/-- Bounding the size of the support exhausts the finite-support cube by compact sets. -/
public theorem sigmaCompact_sigmaProduct (ι : Type*) : SigmaCompactSpace (SigmaProduct ι) := by
  classical
  let K (n : ℕ) : Set (ι → Bool) :=
    {x | ∀ S : Set ι, S.Finite → S ⊆ {i | x i = true} → S.ncard ≤ n}
  have hk (n : ℕ) : IsClosed (K n) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    change ¬ (∀ S : Set ι, S.Finite → S ⊆ {i | x i = true} → S.ncard ≤ n) at hx
    push Not at hx
    obtain ⟨S,hs,hsub,hc⟩ := hx
    refine ⟨⋂ i ∈ S, {y | y i = true},fun y hy h ↦ hc.not_ge
      (h S hs fun i hi ↦ mem_iInter₂.mp hy i hi),?_,mem_iInter₂.mpr fun i hi ↦ hsub hi⟩
    exact hs.isOpen_biInter fun i _ ↦
      (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ι ↦ Bool) i)
  have hsub (n : ℕ) : K n ⊆ SigmaProduct ι := by
    intro x hx
    by_contra h
    obtain ⟨S,hs,hf,hc⟩ := Set.Infinite.exists_subset_ncard_eq
      (show {i | x i = true}.Infinite from h) (n+1)
    exact (Nat.not_succ_le_self n) (by simpa only [hc] using hx S hf hs)
  let L (n : ℕ) := (Subtype.val : SigmaProduct ι → ι → Bool) ⁻¹' K n
  have he : (⋃ n, L n) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨{i | x.val i = true}.ncard,?_⟩
    exact fun _ _ hs ↦ ncard_le_ncard hs x.property
  apply isSigmaCompact_univ_iff.mp
  rw [← he]
  apply isSigmaCompact_iUnion
  intro n
  apply IsCompact.isSigmaCompact
  rw [IsInducing.subtypeVal.isCompact_iff, image_preimage_eq_inter_range,
    Subtype.range_val,inter_eq_left.mpr (hsub n)]
  exact (hk n).isCompact

/-- The finite-support cube on the powerset of the reals is σ-compact. -/
public theorem sigmaCompact_powerset : SigmaCompactSpace SigmaProductCantorCubePowersetReals :=
  sigmaCompact_sigmaProduct _

end TopologyByExample.OpenProblemFrontierSpaces

end _Consolidated_011

-- Source: TopologyByExample.Spaces.PuncturedTori
section _Consolidated_012

/-!
# A two-manifold with infinitely many homeomorphism orbits

For compact Hausdorff spaces with a basis of neighbourhoods connected
after deleting their centre, recover the number of punctures in a dense
cofinite subspace. Apply this to tori punctured along one meridian.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.PuncturedTori

section Complements

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open neighbourhoods which stay preconnected on deleting their centre form a basis. -/
def PuncturedBasis (T : Type*) [TopologicalSpace T] : Prop :=
  ∀ x : T, ∀ U : Set T, IsOpen U → x ∈ U →
    ∃ V : Set T, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsPreconnected (V \ {x})

private theorem send_complement [CompactSpace X] [T2Space Y] {A : Set X} {B : Set Y}
    (h : (Aᶜ : Set X) ≃ₜ (Bᶜ : Set Y)) {U : Set X} (hu : IsOpen U) (ha : A ⊆ U) :
    ∃ W : Set Y, IsOpen W ∧ B ⊆ W ∧ ∀ x : (Aᶜ : Set X), (h x).val ∈ W → x.val ∈ U := by
  let K : Set (Aᶜ : Set X) := Subtype.val ⁻¹' Uᶜ
  have hk : IsCompact K := by
    rw [IsEmbedding.subtypeVal.isCompact_iff]
    unfold K
    rw [image_preimage_eq_of_subset (by rw [Subtype.range_val]; exact compl_subset_compl.mpr ha)]
    exact hu.isClosed_compl.isCompact
  let f : (Aᶜ : Set X) → Y := Subtype.val ∘ h
  have hc := hk.image (continuous_subtypeVal.comp h.continuous)
  refine ⟨(f '' K)ᶜ, hc.isClosed.isOpen_compl, ?_, ?_⟩
  · rintro _ hb ⟨x, _, rfl⟩
    exact (h x).property hb
  · intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩

private theorem unique_piece {ι : Type*} {V : ι → Set X} {T : Set X}
    (ho : ∀ i, IsOpen (V i)) (hd : Pairwise fun i j ↦ Disjoint (V i) (V j))
    (ht : IsPreconnected T) (hs : T ⊆ ⋃ i, V i) {i j : ι}
    (hi : (T ∩ V i).Nonempty) (hj : (T ∩ V j).Nonempty) : i = j := by
  by_contra hne
  let W := ⋃ k, ⋃ (_ : i ≠ k), V k
  have hw : IsOpen W := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ ho _
  have hu : T ⊆ V i ∪ W := by
    intro x hx
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hs hx)
    by_cases e : i = k
    · exact Or.inl (e.symm ▸ hk)
    · exact Or.inr (mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨e, hk⟩⟩)
  obtain ⟨x, hx, hx'⟩ := hj
  obtain ⟨z, _, hz, hz'⟩ := ht _ _ (ho i) hw hu hi
    ⟨x, hx, mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hne, hx'⟩⟩⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp hz'
  obtain ⟨e, hz''⟩ := mem_iUnion.mp hk
  exact disjoint_left.mp (hd e) hz hz''

private theorem card_le [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    {A : Set X} {B : Set Y} (ha : A.Finite) (hb : B.Finite)
    (hd : Dense Aᶜ) (hp : PuncturedBasis Y) (h : (Aᶜ : Set X) ≃ₜ (Bᶜ : Set Y)) :
    A.ncard ≤ B.ncard := by
  obtain ⟨U, hu, hud⟩ := ha.t2_separation
  let V : A → Set X := fun a ↦ U a.val
  have hver (a : A) : IsOpen (V a) := (hu _).2
  have hdis : Pairwise fun a b ↦ Disjoint (V a) (V b) :=
    fun a b hab ↦ hud a.property b.property (fun he ↦ hab (Subtype.ext he))
  obtain ⟨O, ho, hbo, hj⟩ := send_complement h (isOpen_iUnion hver) (by
    intro a ha'
    exact mem_iUnion.mpr ⟨⟨a, ha'⟩, (hu a).1⟩)
  have hbasis (b : B) := hp b.val (O \ (B \ {b.val}))
    (ho.sdiff (hb.sdiff).isClosed) ⟨hbo b.property, fun e ↦ e.2 rfl⟩
  choose W hw hw' hwo hc using hbasis
  let T : B → Set X := fun b ↦
    (Subtype.val ∘ h.symm) '' (Subtype.val ⁻¹' (W b \ {b.val}))
  have ht (b : B) : IsPreconnected (T b) := by
    apply IsPreconnected.image _ _ (continuous_subtypeVal.comp h.symm.continuous).continuousOn
    rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_of_subset]
    · exact hc b
    rw [Subtype.range_val]
    exact fun y hy hy' ↦ (hwo b hy.1).2 ⟨hy', hy.2⟩
  have hts (b : B) : T b ⊆ ⋃ a, V a := by
    rintro _ ⟨y, hy, rfl⟩
    apply hj (h.symm y)
    rw [h.apply_symm_apply]
    exact (hwo b hy.1).1
  obtain ⟨P, hp', hap, hk⟩ := send_complement h.symm (isOpen_iUnion hw) (by
    intro b hb'
    exact mem_iUnion.mpr ⟨⟨b, hb'⟩, hw' _⟩)
  have hit (a : A) : ∃ b : B, (T b ∩ V a).Nonempty := by
    obtain ⟨x, ⟨hx, hx'⟩, hx''⟩ := hd.inter_open_nonempty _ (hp'.inter (hver a))
      ⟨a.val, hap a.property, (hu _).1⟩
    let y := h ⟨x, hx''⟩
    have he : (h.symm y).val = x := by simp [y]
    obtain ⟨b, hb'⟩ := mem_iUnion.mp (hk y (by rwa [he]))
    refine ⟨b, x, ⟨y, ⟨hb', ?_⟩, he⟩, hx'⟩
    intro hn
    exact y.property ((mem_singleton_iff.mp hn).symm ▸ b.property)
  choose f hf using hit
  have := hb.to_subtype
  rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq]
  apply Nat.card_le_card_of_injective f
  intro i j e
  exact unique_piece hver hdis (ht (f i)) (hts _) (hf i) (by rw [e]; exact hf j)

/-- A homeomorphism between dense cofinite subspaces preserves the number of missing points. -/
theorem card_eq [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    {A : Set X} {B : Set Y} (ha : A.Finite) (hb : B.Finite)
    (hda : Dense Aᶜ) (hdb : Dense Bᶜ) (hp : PuncturedBasis X) (hq : PuncturedBasis Y)
    (h : (Aᶜ : Set X) ≃ₜ (Bᶜ : Set Y)) : A.ncard = B.ncard :=
  le_antisymm (card_le ha hb hda hq h) (card_le hb ha hdb hp h.symm)

end Complements

private theorem circle_dense (x : Circle) : Dense ({x}ᶜ : Set Circle) := by
  rw [dense_compl_singleton_iff_not_open]
  intro h
  have h' := (show IsClopen {x} from ⟨isClosed_singleton, h⟩).eq_univ (singleton_nonempty _)
  have he (y : Circle) : y = x := mem_singleton_iff.mp (by rw [h']; exact mem_univ _)
  exact Circle.one_ne_neg_one ((he 1).trans (he (-1)).symm)

/-- Open rectangles of connected arcs give connected punctured neighbourhoods on the torus. -/
theorem torus_basis : PuncturedBasis (Circle × Circle) := by
  rintro ⟨x, y⟩ O ho hxy
  obtain ⟨P, hp, Q, hq, hpq⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds hxy)
  obtain ⟨U, ⟨hu, hx, hc⟩, hup⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hp
  obtain ⟨V, ⟨hv, hy, hd⟩, hvq⟩ := (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp hq
  refine ⟨U ×ˢ V, hu.prod hv, ⟨hx, hy⟩, (prod_mono hup hvq).trans hpq, ?_⟩
  obtain ⟨a, ha, ha'⟩ := (circle_dense x).inter_open_nonempty _ hu ⟨x, hx⟩
  obtain ⟨b, hb, hb'⟩ := (circle_dense y).inter_open_nonempty _ hv ⟨y, hy⟩
  have col (s : Circle) (hs : s ∈ U) (hsx : s ≠ x) :
      {s} ×ˢ V ⊆ (U ×ˢ V) \ {(x, y)} := by
    rintro ⟨z, t⟩ ⟨hz, ht⟩
    change z = s at hz
    subst z
    exact ⟨⟨hs, ht⟩, fun e ↦ hsx (congrArg Prod.fst e)⟩
  have row (t : Circle) (ht : t ∈ V) (hty : t ≠ y) :
      U ×ˢ {t} ⊆ (U ×ˢ V) \ {(x, y)} := by
    rintro ⟨s, z⟩ ⟨hs, hz⟩
    change z = t at hz
    subst z
    exact ⟨⟨hs, ht⟩, fun e ↦ hty (congrArg Prod.snd e)⟩
  apply isPreconnected_of_forall (a, b)
  rintro ⟨s, t⟩ ⟨⟨hs, ht⟩, hst⟩
  by_cases he : s = x
  · have hty : t ≠ y := fun h ↦ hst (Prod.ext he h)
    exact ⟨_, union_subset (col a ha ha') (row t ht hty), Or.inl ⟨rfl, hb⟩, Or.inr ⟨hs, rfl⟩,
      (isPreconnected_singleton.prod hd.2).union (a, t) ⟨rfl, ht⟩ ⟨ha, rfl⟩
        (hc.2.prod isPreconnected_singleton)⟩
  · exact ⟨_, union_subset (row b hb hb') (col s hs he), Or.inl ⟨ha, rfl⟩, Or.inr ⟨rfl, ht⟩,
      (hc.2.prod isPreconnected_singleton).union (s, b) ⟨hs, rfl⟩ ⟨rfl, hb⟩
        (isPreconnected_singleton.prod hd.2)⟩

/-- A fixed sequence of distinct points on one meridian. -/
def mark (k : ℕ) : Circle × Circle :=
  (1, (@Infinite.natEmbedding Circle Circle.infinite) k)

/-- The first n punctures. -/
def holes (n : ℕ) : Set (Circle × Circle) :=
  range (fun i : Fin n ↦ mark i.val)

private theorem holes_finite (n : ℕ) : (holes n).Finite := finite_range _

private theorem holes_card (n : ℕ) : (holes n).ncard = n := by
  have hi : Function.Injective (fun i : Fin n ↦ mark i.val) := fun i j e ↦
    Fin.ext ((@Infinite.natEmbedding Circle Circle.infinite).injective (congrArg Prod.snd e))
  exact (ncard_range_of_injective hi).trans (Nat.card_fin _)

/-- The torus with n punctures. -/
abbrev Torus (n : ℕ) := ↥(holes n)ᶜ

/-- The manifold formed by the countable sum of the punctured tori. -/
abbrev Space := Σ n : ℕ, Torus n

private theorem avoids (n : ℕ) : {1}ᶜ ×ˢ (univ : Set Circle) ⊆ (holes n)ᶜ := by
  rintro _ hx ⟨i, rfl⟩
  exact hx.1 rfl

private theorem dense (n : ℕ) : Dense (holes n)ᶜ :=
  ((circle_dense 1).prod dense_univ).mono (avoids n)

/-- The once-punctured circle times a circle is a dense connected subset of every summand. -/
theorem connected (n : ℕ) : ConnectedSpace (Torus n) := by
  apply isConnected_iff_connectedSpace.mp
  have hs := (_root_.Circle.isPathConnected_compl_singleton 1).isConnected.prod
    (isConnected_univ (α := Circle))
  apply hs.subset_closure (avoids n)
  exact fun _ _ ↦ ((circle_dense 1).prod dense_univ) _

/-- The compactification by finitely many punctures distinguishes the summands. -/
theorem distinguish {m n : ℕ} (h : Torus m ≃ₜ Torus n) : m = n := by
  have he := card_eq (holes_finite m) (holes_finite n) (dense m) (dense n) torus_basis torus_basis h
  rwa [holes_card, holes_card] at he

/-- The sum is a Hausdorff second-countable two-manifold. -/
theorem manifold : LocalModels.Manifold false Space := by
  refine ⟨⟨2, ?_⟩, inferInstance, inferInstance⟩
  rintro ⟨n, z⟩
  have h := ((LocalModels.circle.out z.val.1).prod (LocalModels.circle.out z.val.2)).change
    _root_.Homeomorph.finTwoArrow.symm
  have ha : LocalModels.At z (Fin 2 → ℝ) :=
    LocalModels.At.pull (holes_finite n).isClosed.isOpen_compl.isOpenEmbedding_subtypeVal h
  exact ha.push IsOpenEmbedding.sigmaMk

private def point (n : ℕ) : Space :=
  ⟨n, (connected n).toNonempty.some⟩

/-- Distinct indices give distinct points. -/
theorem nontrivial : Nontrivial Space :=
  ⟨point 0, point 1, fun e ↦ Nat.zero_ne_one (congrArg Sigma.fst e)⟩

private def component (n : ℕ) : Set Space := range (Sigma.mk n)

private theorem maps_component (h : Space ≃ₜ Space) (x : Space) :
    h '' component x.1 ⊆ component (h x).1 := by
  have := connected x.1
  have hc : IsPreconnected (component x.1) := isPreconnected_range continuous_sigmaMk
  have hm : h x ∈ h '' component x.1 := ⟨x, ⟨x.2, rfl⟩, rfl⟩
  exact ((hc.image h h.continuous.continuousOn).subset_connectedComponent hm).trans
    (isClopen_range_sigmaMk.connectedComponent_subset ⟨(h x).2, rfl⟩)

/-- Every homeomorphism preserves each summand. -/
theorem preserves (h : Space ≃ₜ Space) (x : Space) : x.1 = (h x).1 := by
  have he : h '' component x.1 = component (h x).1 := by
    refine Subset.antisymm (maps_component h x) ?_
    have hs := maps_component h.symm (h x)
    rw [h.symm_apply_apply] at hs
    exact fun y hy ↦ ⟨h.symm y, hs ⟨y, hy, rfl⟩, h.apply_symm_apply y⟩
  have e (n : ℕ) : Torus n ≃ₜ component n := IsEmbedding.sigmaMk.toHomeomorph
  exact distinguish (((e x.1).trans (h.image _)).trans
    ((_root_.Homeomorph.setCongr he).trans (e (h x).1).symm))

/-- A finite set meets only finitely many of the invariant summands. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨n, hn⟩ := (hs.image Sigma.fst).bddAbove
  obtain ⟨s, hs', u, hu⟩ := he (point (n+1))
  have hm : s.1 ≤ n := hn ⟨s, hs', rfl⟩
  rw [preserves u s, hu] at hm
  exact Nat.not_succ_le_self n hm

end TopologyByExample.PuncturedTori

end

end _Consolidated_012
