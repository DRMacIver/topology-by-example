/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BinaryChevron
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Data.Set.Card

/-!
# Full branches of binary trees

In the finite-coordinate topology, the top level carries the ordinary
product topology independently of the height. It can therefore contain
a copy of the Stone–Čech compactification of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BinaryChevron

universe u
variable {I : Type u} [LinearOrder I] {whole : Bool}

/-- The node at the top of a full branch. -/
def branch (f : I → Bool) : Tree I whole :=
  ⟨fun i ↦ some (f i), fun _ _ _ _ ↦ nofun⟩

/-- A branch stopped just before `i`. -/
def before (i : I) (f : I → Bool) : Tree I whole where
  val j := if j < i then some (f j) else none
  initial := by
    intro j k hjk hk
    have hki : k < i := by_contra fun hn ↦ hk (ite_eq_right hn)
    rw [ite_eq_left (hjk.trans_lt hki)]
    nofun

/-- Full branches have no strict extensions. -/
theorem mem_avoid_branch (f : I → Bool) (y : Tree I whole) : y ∈ avoid (branch f) :=
  fun h ↦ Tree.ext (funext fun i ↦ h i nofun)

/-- Whenever each observation involves only finitely many coordinates, the top level
carries the Cantor cube topology. In particular this holds for the ordinary Cantor tree. -/
theorem isEmbedding_branch (h : whole = false ∨ ∀ i : I, (Iic i).Finite) :
    IsEmbedding (branch : (I → Bool) → Tree I whole) := by
  refine ⟨isInducing_iff_nhds.mpr fun f ↦ le_antisymm ?_ ?_,
    fun a b e ↦ funext fun i ↦ Option.some.inj (congrArg (fun x ↦ x.val i) e)⟩
  · apply Tendsto.le_comap
    apply tendsto (he := Eventually.of_forall fun _ ↦ mem_avoid_branch f _)
    intro i _
    have hs : {j | observes whole i j}.Finite := by
      rcases h with h | h
      · exact (finite_singleton i).subset fun j hj ↦
          hj.resolve_right fun hk ↦ Bool.false_ne_true (h.symm.trans hk.1)
      · exact (h i).subset fun _ hj ↦ hj.elim le_of_eq And.right
    refine (eventually_all_finite hs).mpr fun j _ ↦ ?_
    have ht := (continuous_apply j : Continuous fun g : I → Bool ↦ g j).tendsto f
    rw [nhds_discrete Bool, tendsto_pure] at ht
    exact ht.mono fun _ he ↦ congrArg some he
  · apply tendsto_id'.mp
    rw [tendsto_pi_nhds]
    intro i
    rw [nhds_discrete Bool, tendsto_pure]
    exact mem_comap.mpr ⟨_, (isOpen_at (whole := whole) i (A := {some (f i)}) nofun).mem_nhds
      rfl, fun _ h' ↦ Option.some.inj h'⟩

/-- The finite-coordinate topology contains `βℕ` whenever the index set has at least
continuum many coordinates. -/
theorem containsBetaNat {J : Type} [LinearOrder J] (h : whole = false) (hJ : 𝔠 ≤ #J) :
    ContainsBetaNat (Tree J whole) := by
  have hle : #(Set ℕ) ≤ #J := by
    rwa [mk_set, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ : Nonempty (Set ℕ ↪ J) := hle
  let extend (f : Set ℕ → Bool) (j : J) := f (invFun e j)
  have he : IsEmbedding extend := by
    refine (Continuous.isClosedEmbedding (continuous_pi fun j ↦ continuous_apply (invFun e j))
      fun a b hab ↦ funext fun s ↦ ?_).isEmbedding
    have heq := congrFun hab (e s)
    rwa [leftInverse_invFun e.injective s] at heq
  obtain ⟨g, hg⟩ := (containsBetaNat_pi Bool.false_ne_true).out
  exact ⟨_, (isEmbedding_branch (Or.inl h)).comp (he.comp hg)⟩

/-- A convenient well-order of size continuum. -/
abbrev Index := (𝔠 : Cardinal.{0}).ord.ToType

/-- The cardinality of the chosen order. -/
theorem mk_index : #Index = 𝔠 := mk_ord_toType _

/-- A fixed tree containing the canonical ultrafilter space. -/
theorem index_containsBetaNat : ContainsBetaNat (Tree Index false) :=
  containsBetaNat rfl mk_index.ge

/-- If all initial segments preceding a point were finite, their sizes would embed
the order into the natural numbers. -/
theorem exists_infinite_Iio [Uncountable I] : ∃ i : I, (Iio i).Infinite := by
  by_contra he
  have hf (i : I) : (Iio i).Finite := by_contra fun h ↦ he ⟨i, h⟩
  have h : StrictMono (fun i : I ↦ (Iio i).ncard) :=
    fun _ j hij ↦ ncard_lt_ncard (Iio_ssubset_Iio hij) (hf j)
  exact not_countable (α := I) h.injective.countable

/-- Finitely many tests cannot distinguish a full branch from the branch stopped
before an infinite predecessor set, as limits of one sequence of single-bit changes. -/
theorem not_uniqueSequentialLimits (h : whole = false) (hI : ∃ i : I, (Iio i).Infinite) :
    ¬ UniqueSequentialLimitsSpace (Tree I whole) := by
  subst whole
  intro hu
  obtain ⟨i, hi⟩ := hI
  let e : ℕ ↪ Iio i := hi.natEmbedding _
  let g (n : ℕ) (j : I) := decide (j = (e n).val)
  let f : I → Bool := fun _ ↦ false
  let u (n : ℕ) := (branch (g n) : Tree I false)
  have matchBit (j : I) : ∀ᶠ n in atTop, (u n).val j = some false := by
    by_cases h' : ∃ m, j = (e m).val
    · obtain ⟨m, rfl⟩ := h'
      refine (eventually_gt_atTop m).mono fun n hn ↦ congrArg some ?_
      exact decide_eq_false fun he ↦ hn.ne (e.injective (Subtype.ext he))
    exact Eventually.of_forall fun n ↦ congrArg some
      (decide_eq_false fun he ↦ h' ⟨n, he⟩)
  have ht : Tendsto u atTop (𝓝 (branch f)) := by
    refine tendsto (fun j _ ↦ (matchBit j).mono fun n hn k hk ↦ ?_)
      (Eventually.of_forall fun _ ↦ mem_avoid_branch f _)
    have hkj := hk.resolve_right fun h' ↦ Bool.false_ne_true h'.1
    subst k
    exact hn
  have hb : Tendsto u atTop (𝓝 (before i f)) := by
    refine tendsto (fun j hj ↦ (matchBit j).mono fun n hn k hk ↦ ?_)
      (Eventually.of_forall fun n he ↦ ?_)
    · have hkj := hk.resolve_right fun h' ↦ Bool.false_ne_true h'.1
      subst k
      have hji : j < i := by_contra fun hh ↦ hj (ite_eq_right hh)
      exact hn.trans (ite_eq_left hji).symm
    · have hlt : (e n).val < i := (e n).property
      have hm : (before i f : Tree I false).val (e n).val = some false := ite_eq_left hlt
      have hne := he (e n).val (hm ▸ (by nofun : some false ≠ none))
      have ht' : (u n).val (e n).val = some true := congrArg some (decide_eq_true rfl)
      exact (Bool.false_ne_true (Option.some.inj (hm.symm.trans (hne.symm.trans ht')))).elim
  have eq := congrArg (fun x : Tree I false ↦ x.val i) (hu.eq_of_tendsto ht hb)
  exact (show some false ≠ none by nofun) (eq.trans (ite_eq_right (lt_irrefl i)))

end TopologyByExample.BinaryChevron
