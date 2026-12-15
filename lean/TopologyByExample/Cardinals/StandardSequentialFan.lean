/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOnePoint
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Operators.CorePowerTransfers
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The sequential fan and its countable powers

Choosing a tail in every spoke identifies the character of the vertex
with the dominating number. A countable cofinal family of compact
subsets controls the point at infinity. The powers retain countable
networks and countable π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter TopologicalSpace CardinalCharacteristics

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Local bases pull back along an inducing map. -/
theorem character_le_inducing {f : X → Y} (hf : IsInducing f) : character X ≤ character Y := by
  rw [character_le_iff (aleph0_le_character Y)]
  intro x
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff
    (X := Y) (aleph0_le_character _)).mp le_rfl (f x)
  refine ⟨preimage f '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨(ho _ hu).1.preimage hf.continuous, (ho _ hu).2⟩
  intro U hu hx
  obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp hu
  obtain ⟨b, hm, hs⟩ := hr _ hv hx
  exact ⟨_, mem_image_of_mem _ hm, preimage_mono hs⟩

/-- Discretizing the factors gives a second-countable space mapping
continuously onto the given countable power. -/
theorem networkWeight_countable_power (X : Type) [TopologicalSpace X] [Countable X] :
    networkWeight (ℕ → X) ≤ ℵ₀ := by
  let e : WithDiscreteTopology X ≃ X := WithTopology.equiv X ⊥
  have : Countable (WithDiscreteTopology X) := e.injective.countable
  let f (x : ℕ → WithDiscreteTopology X) (i : ℕ) := e (x i)
  have hc : Continuous f := continuous_pi (fun i ↦ continuous_of_discreteTopology.comp
    (continuous_apply i))
  have hs : Function.Surjective f := fun x ↦ ⟨fun i ↦ e.symm (x i), funext fun _ ↦
    e.apply_symm_apply _⟩
  exact (networkWeight_le_of_surjective hc hs).trans
    ((networkWeight_le_weight _).trans_eq (weight_eq_aleph0_iff.mpr inferInstance))

/-- A dense set of isolated points supplies a π-base of finite cylinders. -/
theorem piWeight_power_of_isolated {D : Set X} (hd : Dense D) (ho : ∀ d ∈ D, IsOpen ({d} : Set X))
    {κ : Cardinal} (hk : ℵ₀ ≤ κ) (hb : #D ≤ κ) : piWeight (ℕ → X) ≤ κ := by
  classical
  let C (p : ℕ × D) := {f : ℕ → X | f p.1 = p.2.val}
  let B (F : Finset (ℕ × D)) := ⋂ p ∈ F, C p
  rw [piWeight_le_iff hk]
  refine ⟨{b ∈ range B | b.Nonempty}, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨⟨F, rfl⟩, hn⟩
    exact ⟨isOpen_biInter_finset fun p _ ↦ (ho _ p.2.property).preimage
      (continuous_apply p.1 : Continuous fun z : ℕ → X ↦ z p.1), hn⟩
  · intro U hu ⟨x, hx⟩
    obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hu x hx
    choose y hy hy' using fun i : F ↦ hd.inter_open_nonempty _
      (hv i i.property).1 ⟨_, (hv i i.property).2⟩
    let g (i : F) : ℕ × D := (i.val, ⟨y i, hy' i⟩)
    let S := Finset.univ.image g
    refine ⟨B S, ⟨mem_range_self _, ?_⟩, fun z hz ↦ hs ?_⟩
    · refine ⟨fun i ↦ if hi : i ∈ F then y ⟨i, hi⟩ else x i, ?_⟩
      apply mem_iInter₂.mpr
      intro p hp
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hp
      simp [C, g, j.property]
    intro i hi
    have he : z i = y ⟨i, hi⟩ := mem_iInter₂.mp hz _ (Finset.mem_image_of_mem g
      (Finset.mem_univ (⟨i, hi⟩ : F)))
    exact he.symm ▸ hy ⟨i, hi⟩
  exact (mk_le_mk_of_subset (sep_subset _ _)).trans
    (mk_range_le.trans ((mk_le_of_surjective List.toFinset_surjective).trans
      ((mk_list_le_max _).trans (max_le hk (by
        rw [mk_prod, lift_id, lift_id, mk_nat]
        exact (mul_le_mul' hk hb).trans_eq (mul_eq_self hk))))))

/-- Membership in a point of a countable product can be tested by
countably many single-coordinate neighbourhoods. -/
theorem pseudocharacter_countable_power (X : Type) [TopologicalSpace X] [T1Space X]
    [Countable X] : pseudocharacter (ℕ → X) ≤ ℵ₀ := by
  rw [pseudocharacter_le_iff le_rfl]
  intro x
  let I := {p : ℕ × X // x p.1 ≠ p.2}
  let B (p : I) := {z : ℕ → X | z p.val.1 ≠ p.val.2}
  refine ⟨range B, ?_, ?_, mk_range_le.trans mk_le_aleph0⟩
  · rintro _ ⟨p, rfl⟩
    exact isClosed_singleton.isOpen_compl.preimage
      (continuous_apply p.val.1 : Continuous fun z : ℕ → X ↦ z p.val.1)
  apply Subset.antisymm _ (singleton_subset_iff.mpr ?_)
  · intro z hz
    rw [mem_singleton_iff]
    funext i
    by_contra h
    exact mem_sInter.mp hz _ (mem_range_self (f := B) ⟨(i, z i), Ne.symm h⟩) rfl
  apply mem_sInter.mpr
  rintro _ ⟨p, rfl⟩
  exact p.property

namespace Fan

open SequentialFan _root_.OnePoint

private def tailSet (g : ℕ → ℕ) : Set SequentialFan :=
  {x | ∀ m n, x = pt m n → g m ≤ n}

private theorem tail_mem {g : ℕ → ℕ} {m n : ℕ} : pt m n ∈ tailSet g ↔ g m ≤ n := by
  refine ⟨fun h ↦ h m n rfl, fun h i j he ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := pt_inj.mp he
  exact h

private theorem tail_open (g : ℕ → ℕ) : IsOpen (tailSet g) :=
  isOpen_of_vertex_mem fun m ↦ (finite_Iio (g m)).subset fun _ h ↦
    lt_of_not_ge fun he ↦ h (tail_mem.mpr he)

private theorem vertex_tail (g : ℕ → ℕ) : vertex ∈ tailSet g :=
  fun _ _ h ↦ (vertex_ne_pt _ _ h).elim

private theorem tail_subset {U : Set SequentialFan} (hu : IsOpen U) (hx : vertex ∈ U) :
    ∃ g, tailSet g ⊆ U := by
  choose f hf using fun m ↦ (SequentialFan.isOpen_iff.mp hu hx m).bddAbove
  refine ⟨fun m ↦ f m + 1, fun z hz ↦ ?_⟩
  rcases eq_vertex_or_exists_pt z with rfl | ⟨m, n, rfl⟩
  · exact hx
  by_contra hn
  exact Nat.not_succ_le_self _ ((tail_mem.mp hz).trans (hf m hn))

private theorem lower : dominatingNumber ≤ character SequentialFan := by
  obtain ⟨B, ho, hr, hb⟩ :=
    (character_le_iff (aleph0_le_character SequentialFan)).mp le_rfl vertex
  choose g hg using fun b : B ↦ tail_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range g)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro f
  obtain ⟨b, h, hs⟩ := hr _ (tail_open f) (vertex_tail _)
  exact ⟨_, mem_range_self ⟨b, h⟩, Eventually.of_forall fun _ ↦
    tail_mem.mp (hs (hg ⟨b, h⟩ (tail_mem.mpr le_rfl)))⟩

theorem character_eq : character SequentialFan = dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ?_ lower
  rw [character_le_iff hk]
  intro x
  by_cases he : x = vertex
  · subst x
    obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
    let b (p : ℕ × F) := tailSet (fun i ↦ max p.1 (p.2.val i))
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨tail_open _, vertex_tail _⟩
    · intro U ho hx
      obtain ⟨g, hg⟩ := tail_subset ho hx
      obtain ⟨f, hf, hh⟩ := hd g
      obtain ⟨j, hj⟩ := eventually_atTop.mp hh
      let m := (Finset.range j).sup g
      refine ⟨_, mem_range_self (m, ⟨f, hf⟩), fun y hy ↦ hg ?_⟩
      intro i k he
      refine le_trans ?_ (hy i k he)
      rcases lt_or_ge i j with h | h
      · exact le_max_of_le_left (Finset.le_sup (f := g) (Finset.mem_range.mpr h))
      exact le_max_of_le_right (hj i h)
    rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]
  exact ⟨{{x}}, by simpa using isOpen_singleton_of_ne he,
    fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
    (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩

theorem character_opc : character (OnePoint SequentialFan) = dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ?_ (lower.trans (character_le_onePoint _))
  rw [character_le_iff hk]
  intro x
  cases x with
  | coe x =>
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp character_eq.le x
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    let b (n : ℕ) := (OnePoint.some '' initialSpines n)ᶜ
    refine ⟨range b, ?_, ?_, mk_range_le.trans (mk_nat.trans_le hk)⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨OnePoint.isOpen_compl_image_coe.mpr
        ⟨isClosed_of_vertex_mem (vertex_mem_initialSpines _), isCompact_initialSpines _⟩,
        OnePoint.infty_notMem_image_coe⟩
    intro U hu hx
    obtain ⟨n, hn⟩ := exists_spine_bound_of_isCompact ((OnePoint.isOpen_iff_of_mem hx).mp hu).2
    refine ⟨_, mem_range_self n, fun z hz ↦ ?_⟩
    cases z with
    | infty => exact hx
    | coe y => exact by_contra fun h ↦ hz (mem_image_of_mem _ (hn h))

theorem character_rat : character (SequentialFan × ℚ) = dominatingNumber := by
  rw [character_prod, character_eq, character_eq_aleph0_iff.mpr inferInstance]
  exact max_eq_left (aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber)

private instance countable_opc : Countable (OnePoint SequentialFan) :=
  inferInstanceAs (Countable (Option SequentialFan))

private instance noncompact : NoncompactSpace SequentialFan := by
  constructor
  intro h
  obtain ⟨n, hn⟩ := exists_spine_bound_of_isCompact h
  exact (lt_irrefl n) (pt_mem_initialSpines.mp (hn (mem_univ (pt n 0))))

private theorem dense_spokes : Dense ({vertex}ᶜ : Set SequentialFan) := by
  rw [dense_iff_inter_open]
  intro U hu ⟨x, hx⟩
  by_cases he : x = vertex
  · obtain ⟨g, hg⟩ := tail_subset hu (he ▸ hx)
    exact ⟨pt 0 (g 0), hg (tail_mem.mpr le_rfl), pt_ne_vertex _ _⟩
  exact ⟨x, hx, he⟩

theorem piWeight_power : piWeight (ℕ → SequentialFan) ≤ ℵ₀ :=
  piWeight_power_of_isolated dense_spokes
    (fun _ h ↦ isOpen_singleton_of_ne h) le_rfl mk_le_aleph0

theorem piWeight_power_opc : piWeight (ℕ → OnePoint SequentialFan) ≤ ℵ₀ := by
  refine piWeight_power_of_isolated (OnePoint.denseRange_coe.dense_image
    OnePoint.continuous_coe dense_spokes) ?_ le_rfl mk_le_aleph0
  rintro _ ⟨z, hz, rfl⟩
  rw [← image_singleton, OnePoint.isOpen_image_coe]
  exact isOpen_singleton_of_ne hz

private theorem weight_bound [Countable X] (h : character X = dominatingNumber) :
    weight (ℕ → X) ≤ dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  exact weight_power_le (mk_nat.trans_le hk) ((weight_le_max_card_character _).trans
    (max_le ((card_le_iff hk).mpr (mk_le_aleph0.trans hk)) h.le))

theorem weight_power : weight (ℕ → SequentialFan) ≤ dominatingNumber :=
  weight_bound character_eq

theorem weight_power_opc : weight (ℕ → OnePoint SequentialFan) ≤ dominatingNumber :=
  weight_bound character_opc

theorem character_power : dominatingNumber ≤ character (ℕ → SequentialFan) :=
  lower.trans (character_le_inducing CorePowerTransfers.isEmbedding_const_nat.isInducing)

theorem character_power_opc : dominatingNumber ≤ character (ℕ → OnePoint SequentialFan) :=
  character_opc.ge.trans (character_le_inducing CorePowerTransfers.isEmbedding_const_nat.isInducing)

theorem networkWeight_power : networkWeight (ℕ → SequentialFan) ≤ ℵ₀ :=
  networkWeight_countable_power _

theorem networkWeight_power_opc : networkWeight (ℕ → OnePoint SequentialFan) ≤ ℵ₀ :=
  networkWeight_countable_power _

theorem pseudocharacter_power_opc : pseudocharacter (ℕ → OnePoint SequentialFan) ≤ ℵ₀ :=
  pseudocharacter_countable_power _

assert_standard_axioms character_eq
assert_standard_axioms weight_power_opc
assert_standard_axioms piWeight_power_opc

end Fan

end TopologyByExample.Cardinals.Standard
