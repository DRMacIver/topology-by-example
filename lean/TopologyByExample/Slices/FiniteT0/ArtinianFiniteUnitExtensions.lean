/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Theorems.CutPoints
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import Mathlib.Tactic.TypeStar

/-!
# Cut points and point stabilizers in finite spaces with new maximal points

Adding a leaf above each minimum produces a cut point in a connected poset.
Adding two above every point also gives a nonidentity symmetry fixing any
specified point. Adding just one above every point preserves the symmetry
group and its point stabilizers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set Decoration FastCap

/-- Every point has a nontrivial stabilizer. -/
def Stabilizers (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X

/-- A finite T₀ model with prescribed cut-point and point-stabilizer signs. -/
def Realises (r : Slices.Row 32) (cut stab : Bool) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X),
    (∀ i, (coordinate i).holds X ↔ r i = true) ∧
    (HasCutPoint X ↔ cut = true) ∧ (Stabilizers X ↔ stab = true)

variable {X : Type} [PartialOrder X]

/-- A leaf attached at a minimal point becomes clopen on deletion of that point. -/
theorem cut_of_minimum [Nontrivial X] {S : Set X} {x : X} (hx : IsMin x) (hs : x ∈ S) :
    HasCutPoint (Decoration X S) ↔ PreconnectedSpace (Decoration X S) := by
  refine ⟨fun h ↦ h.toPreconnectedSpace, fun _ ↦ ⟨of x, ?_⟩⟩
  intro hp
  let t : S := ⟨x, hs⟩
  let A := ({of x}ᶜ : Set (Decoration X S))
  let z : A := ⟨top t, fun he ↦ not_top_le_of t x (le_of_eq he)⟩
  have hz : IsMin z := by
    rintro ⟨y | u, hy⟩ hle
    · exact (hy (congrArg of (le_antisymm (of_le_top.mp hle) (hx (of_le_top.mp hle))))).elim
    · exact top_le_top.mpr (top_le_top.mp hle).symm
  have hz' : IsMax z := fun _ hle ↦ isMax_top t hle
  have hc : IsClopen ({z} : Set A) :=
    ⟨(FiniteT0.isClosed_singleton_iff_isMin z).mpr hz,
      (FiniteT0.isOpen_singleton_iff_isMax z).mpr hz'⟩
  rcases preconnectedSpace_iff_clopen.mp
      (isPreconnected_iff_preconnectedSpace.mp hp) {z} hc with he | he
  · exact (Set.singleton_nonempty z).ne_empty he
  obtain ⟨y, hy⟩ := exists_ne x
  let w : A := ⟨of y, fun e ↦ hy (of_injective e)⟩
  have hw : w ∈ ({z} : Set A) := he.symm ▸ mem_univ _
  exact not_top_le_of t y (le_of_eq (congrArg Subtype.val (mem_singleton_iff.mp hw).symm))

/-- The twin leaves at a different point supply a nontrivial stabilizer. -/
theorem twin_stabilizers [Nontrivial X] : Stabilizers (Twins.Space X) := by
  classical
  have move (x : X) :
      toHomeomorph (Twins.flip x) (Twins.flip_ok x) ≠ Homeomorph.refl _ := by
    intro he
    have eq : Twins.flip x (Twins.leaf x false) = Twins.leaf x false :=
      DFunLike.congr_fun he _
    rw [Twins.flip_leaf, ite_eq_left rfl] at eq
    exact Bool.false_ne_true (Twins.leaf_inj eq).2.symm
  intro z
  revert z
  apply Twins.cases
  · intro x
    exact ⟨_, Twins.flip_base x x, move x⟩
  intro x b
  obtain ⟨y, hy⟩ := exists_ne x
  refine ⟨_, ?_, move y⟩
  change Twins.flip y (Twins.leaf x b) = Twins.leaf x b
  rw [Twins.flip_leaf, ite_eq_right hy.symm]

private theorem minimum [Finite X] [Nonempty X] : ∃ x : X, IsMin x := by
  obtain ⟨x, -, hx⟩ := Finite.exists_le_maximal (α := Xᵒᵈ) (p := fun _ ↦ True)
    (a := OrderDual.toDual (Classical.arbitrary X)) trivial
  exact ⟨OrderDual.ofDual x, fun _ h ↦ hx.2 trivial h⟩

/-- In the twin decoration, the cut-point sign equals the connectedness sign. -/
theorem twin_cut [Finite X] [Nontrivial X] :
    HasCutPoint (Twins.Space X) ↔ PreconnectedSpace (Twins.Space X) := by
  obtain ⟨x, hx⟩ := minimum (X := X)
  let : Nontrivial (Twins.First X) :=
    Function.Injective.nontrivial (of_injective (P := X) (S := univ))
  exact cut_of_minimum (isMin_of.mpr hx) (Twins.old x)

variable {r : Slices.Row 32} {cut stab : Bool}

/-- Appending a pair of leaves over each point gives a semiregular model
with all point stabilizers nontrivial. -/
theorem twins (hr : r ∈ realisedRows) (hn : r 8 = false) (he : r 11 = false) :
    Realises (Twins.twinRow r) (r 13) true := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  have : Nontrivial A := by
    by_contra! hs
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  have hs := Twins.twin_agrees h hn he
  exact ⟨Twins.Space A, inferInstance, inferInstance, t0Space_of_isUpperSet,
    hs, twin_cut.trans (hs 13), iff_of_true twin_stabilizers rfl⟩

namespace Single

/-- One extra maximal point over every point. -/
abbrev Space (X : Type) := Decoration X univ

private def lift (f : Equiv.Perm X) : Equiv.Perm (Space X) := extend f (fun _ ↦ Iff.rfl)

private theorem lift_ok {f : Equiv.Perm X} (hf : PreservesOrder f) :
    PreservesOrder (lift f) := preservesOrder_extend _ hf

private theorem restrict {g : Equiv.Perm (Space X)} (hg : PreservesOrder g) :
    ∃ f : Equiv.Perm X, PreservesOrder f ∧ g = lift f := by
  obtain ⟨f, hf, hh, _⟩ :=
    Rigidify.restrict (Rigidify.maps_old (fun _ _ ↦ trivial)) hg
  refine ⟨f, hf, Equiv.ext ?_⟩
  rintro (x | t)
  · exact hh x
  obtain ⟨u, hu, hu'⟩ := Rigidify.leaves hg hf hh t
  exact hu.trans (congrArg top (Subtype.ext hu'.symm))

/-- The old maximum and its new leaf have the same maximal upper bounds. -/
theorem not_semi [Finite X] [Nonempty X] : ¬ SemiregularSpace (Space X) := by
  intro h
  obtain ⟨m, -, hm⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True)
    (a := Classical.arbitrary X) trivial
  have hmax : IsMax m := fun _ hle ↦ hm.2 trivial hle
  let t : (univ : Set X) := ⟨m, trivial⟩
  apply not_top_le_of t m
  apply FiniteT0.semiregularSpace_iff_common_upper_bounds.mp h
  intro z hz
  refine ⟨top t, le_rfl, ?_⟩
  cases z with
  | of p => exact of_le_top.mpr (hmax (of_le_of.mp hz))
  | top p => exact top_le_top.mpr (Subtype.ext (hmax.eq_of_le (of_le_top.mp hz)).symm)

private theorem fix_iff {f : Equiv.Perm X} (x : Space X) :
    lift f x = x ↔ f ((collapse univ).r x) = (collapse univ).r x := by
  cases x with
  | of x => exact of_injective.eq_iff
  | top x => exact ⟨fun h ↦ congrArg Subtype.val (top.inj h),
      fun h ↦ congrArg top (Subtype.ext h)⟩

/-- A permutation of the old points determines its extension uniquely. -/
theorem rigid : OrderRigid (Space X) ↔ OrderRigid X := by
  constructor
  · exact fun h f hf x ↦ of_injective (h _ (lift_ok hf) (of x))
  intro h g hg x
  obtain ⟨f, hf, rfl⟩ := restrict hg
  exact (fix_iff x).mpr (h f hf _)

/-- Extending all symmetries preserves commutativity. -/
theorem abelian : OrderAutomorphismsCommute (Space X) ↔ OrderAutomorphismsCommute X := by
  constructor
  · exact fun h f g hf hg x ↦ of_injective (h _ _ (lift_ok hf) (lift_ok hg) (of x))
  intro h u v hu hv x
  obtain ⟨f, hf, rfl⟩ := restrict hu
  obtain ⟨g, hg, rfl⟩ := restrict hv
  cases x with
  | of x => exact congrArg of (h _ _ hf hg x)
  | top t => exact congrArg top (Subtype.ext (h _ _ hf hg t))

/-- A symmetry fixes a leaf precisely when it fixes its support. -/
theorem hfpp : OrderAutomorphismFixedPointProperty (Space X) ↔
    OrderAutomorphismFixedPointProperty X := by
  constructor
  · intro h f hf
    obtain ⟨x, hx⟩ := h _ (lift_ok hf)
    exact ⟨_, (fix_iff x).mp hx⟩
  intro h g hg
  obtain ⟨f, hf, rfl⟩ := restrict hg
  obtain ⟨x, hx⟩ := h f hf
  exact ⟨of x, congrArg of hx⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- The stabilizer of a new leaf is the stabilizer of the associated old point. -/
theorem stabilizers : Stabilizers (Space X) ↔ Stabilizers X := by
  constructor
  · intro h x
    obtain ⟨u, hu, hne⟩ := h (of x)
    obtain ⟨f, hf, he⟩ := restrict (preservesOrder_toEquiv u)
    refine ⟨toHomeomorph f hf, of_injective ((DFunLike.congr_fun he (of x)).symm.trans hu), ?_⟩
    intro h'
    apply hne
    exact Homeomorph.ext fun z ↦ (DFunLike.congr_fun he z).trans
      ((fix_iff z).mpr (DFunLike.congr_fun h' _))
  intro h z
  obtain ⟨u, hu, hne⟩ := h ((collapse univ).r z)
  refine ⟨toHomeomorph _ (lift_ok (preservesOrder_toEquiv u)), (fix_iff z).mpr hu, ?_⟩
  intro he
  exact hne (Homeomorph.ext fun x ↦ of_injective (DFunLike.congr_fun he (of x)))

end Single

/-- One new leaf at every point forces failure of semiregularity and makes
the cut-point sign equal to the connectedness sign, preserving stabilizers. -/
theorem single (hr : Realises r cut stab) (hn : r 8 = false) (he : r 11 = false) :
    Realises (capRow r) (r 13) stab := by
  obtain ⟨A, _, _, _, h, _, hs⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  have : Nontrivial A := by
    by_contra! hs
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  obtain ⟨x, hx⟩ := minimum (X := A)
  have h' := decorated (S := univ) h hn he
    (Single.rigid.trans (rigidSpace_iff.symm.trans (h 6)))
    (Single.abelian.trans (abelianHomeomorphismGroup_iff.symm.trans (h 7)))
    (iff_of_false Single.not_semi Bool.false_ne_true)
    (Single.hfpp.trans (homeomorphismFixedPointProperty_iff.symm.trans (h 20)))
  exact ⟨Single.Space A, inferInstance, inferInstance, t0Space_of_isUpperSet,
    h', (cut_of_minimum hx trivial).trans (h' 13), Single.stabilizers.trans hs⟩

/-- A nonempty rigid model has trivial point stabilizers. -/
theorem rigid (hr : r ∈ realisedRows) (hn : r 8 = false) (hg : r 6 = true) :
    ∃ c, Realises r c false ∧ (c = true → r 13 = true) := by
  classical
  obtain ⟨A, _, _, _, h⟩ := hr
  have : Nonempty A := by
    by_contra! hs
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  have g : RigidSpace A := (h 6).mpr hg
  have hn' : ¬ Stabilizers A := by
    intro hc
    obtain ⟨_, _, he⟩ := hc (Classical.arbitrary A)
    exact he (g.out _)
  exact ⟨decide (HasCutPoint A),
    ⟨A, inferInstance, inferInstance, inferInstance, h, decide_eq_true_iff.symm,
      iff_of_false hn' Bool.false_ne_true⟩,
    fun hc ↦ (h 13).mp (of_decide_eq_true hc).toPreconnectedSpace⟩

/-- Produce twin leaves, then optionally attach single leaves to destroy
semiregularity. The group is abelian precisely for rigid input. -/
theorem twinsWord {w v : ℕ} {c : Bool} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧
      w.testBit 13 = c ∧ (if v.testBit 10 then Twins.word w else Compact.cap (Twins.word w)) = v) :
    Realises (wordRow32 v) c true := by
  obtain ⟨hn, he, rfl, h⟩ := hc
  have ht := twins hr hn he
  split at h
  · rw [← h, ← funext (Twins.word_eq w)]
    exact ht
  rw [← h, ← funext (Compact.cap_eq _), ← funext (Twins.word_eq w)]
  exact single ht rfl rfl

/-- Attach one leaf over every original point of a rigid model. -/
theorem singleRigidWord {w v : ℕ} {c : Bool} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 6 = true ∧
      w.testBit 13 = c ∧ Compact.cap w = v) :
    Realises (wordRow32 v) c false := by
  obtain ⟨hn, he, hg, rfl, rfl⟩ := hc
  obtain ⟨_, h, _⟩ := rigid hr hn hg
  rw [← funext (Compact.cap_eq _)]
  exact single h hn he

/-- A disconnected rigid model needs no change. -/
theorem rigidDisconnectedWord {w : ℕ} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 6 = true ∧ w.testBit 13 = false) :
    Realises (wordRow32 w) false false := by
  obtain ⟨c, h, he⟩ := rigid hr hc.1 hc.2.1
  cases c with
  | false => exact h
  | true => exact (Bool.false_ne_true (hc.2.2.symm.trans (he rfl))).elim

end TopologyByExample.FinitePoset.Extended
