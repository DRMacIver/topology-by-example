/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RemainderAlmostP
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.FeebleCompactness
import TopologyByExample.Theorems.CompactOmegaResolvable

/-!
# A dense-level refinement of the Stone–Čech remainder of ℕ

Split the remainder into countably many dense levels with a first level
larger than the continuum. At each point retain only the higher levels
of its original neighbourhoods, together with the point itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ mk

namespace TopologyByExample.RemainderLevels

open StoneCechRemainder

/-- The original compact space. -/
abbrev Y := StoneCechRemainder

/-- A countable partition into dense sets with a large first part. -/
theorem partition : ∃ l : Y → ℕ, (∀ i, Dense {y | l y = i}) ∧ 𝔠 < #{y | l y = 0} := by
  classical
  obtain ⟨D, hd, hp⟩ := OmegaResolvableSpace.of_locallyCompact not_hasIsolatedPoint
  let c (y : Y) := if h : ∃ i, y ∈ D i then h.choose else 0
  have hc (n : ℕ) : Dense {y | c y = n} := by
    apply (hd n).mono
    intro y hy
    have h : ∃ i, y ∈ D i := ⟨n, hy⟩
    change c y = n
    rw [show c y = h.choose by simp [c, h]]
    exact by_contra fun hne ↦ disjoint_left.mp (hp hne) h.choose_spec hy
  obtain ⟨m, hm⟩ : ∃ m, 𝔠 < #{y | c y = m} := by
    by_contra! hk
    have hh := (mk_iUnion_le (fun n ↦ {y | c y = n})).trans (mul_le_of_le
      aleph0_le_continuum (by simpa using aleph0_le_continuum) (ciSup_le' hk))
    rw [show (⋃ n, {y | c y = n}) = univ from eq_univ_iff_forall.mpr
      (fun y ↦ mem_iUnion.mpr ⟨c y, rfl⟩), mk_univ, StoneCechRemainder.cardinality] at hh
    exact (Cardinal.cantor _).not_ge hh
  let e := Equiv.swap m 0
  refine ⟨e ∘ c, fun n ↦ (hc (e.symm n)).mono ?_, hm.trans_le (mk_le_mk_of_subset ?_)⟩
  · exact fun _ hy ↦ e.eq_symm_apply.mp hy
  · intro y hy
    change e (c y) = 0
    rw [show c y = m from hy]
    exact Equiv.swap_apply_left _ _

/-- The chosen partition. -/
def level : Y → ℕ := partition.choose

/-- Each level is dense in the compact topology. -/
theorem dense_level (n : ℕ) : Dense {y | level y = n} :=
  partition.choose_spec.1 n

/-- The points of the refinement. -/
structure Space where
  /-- The corresponding point of the remainder. -/
  val : Y

open Space

instance : Infinite Space :=
  Infinite.of_injective mk (fun _ _ h ↦ congrArg val h)

/-- The points of the nth level. -/
def layer (n : ℕ) := {x : Space | level x.val = n}

/-- All points of levels strictly higher than n. -/
def tail (n : ℕ) := {x : Space | n < level x.val}

instance : TopologicalSpace Space where
  IsOpen W := ∀ x ∈ W, ∃ U : Set Y, IsOpen U ∧ x.val ∈ U ∧
    val ⁻¹' U ∩ tail (level x.val) ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter _ _ hv hw x hx := by
    obtain ⟨A, ha, hxA, hs⟩ := hv x hx.1
    obtain ⟨B, hb, hxB, ht⟩ := hw x hx.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hxA, hxB⟩, fun _ hy ↦
      ⟨hs ⟨hy.1.1, hy.2⟩, ht ⟨hy.1.2, hy.2⟩⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hu, hs⟩ := h W hw x hm
    exact ⟨U, ho, hu, hs.trans (subset_sUnion_of_mem hw)⟩

/-- A refined open neighbourhood contains a trace on all higher levels. -/
theorem trace {W : Set Space} (ho : IsOpen W) {x : Space} (hx : x ∈ W) :
    ∃ U : Set Y, IsOpen U ∧ x.val ∈ U ∧ val ⁻¹' U ∩ tail (level x.val) ⊆ W :=
  ho x hx

/-- The new topology refines the original one. -/
theorem continuous_val : Continuous val :=
  continuous_def.mpr fun U ho _ hx ↦ ⟨U, ho, hx, inter_subset_left⟩

/-- The projection to the original space is injective. -/
theorem val_injective : Function.Injective val :=
  fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h

instance : T2Space Space := T2Space.of_injective_continuous val_injective continuous_val

/-- Every tail is open. -/
theorem open_tail (n : ℕ) : IsOpen (tail n) :=
  fun _ hx ↦ ⟨univ, isOpen_univ, trivial, fun _ hy ↦ Nat.lt_trans hx hy.2⟩

/-- Every point can be isolated from the points at the same or lower levels. -/
theorem open_insert (x : Space) : IsOpen (insert x (tail (level x.val))) := by
  rintro y (rfl | hy)
  · exact ⟨univ, isOpen_univ, trivial, fun _ hz ↦ .inr hz.2⟩
  · exact ⟨univ, isOpen_univ, trivial, fun _ hz ↦ .inr (Nat.lt_trans hy hz.2)⟩

/-- Each level is a discrete subspace. -/
theorem discrete_layer (n : ℕ) : IsDiscrete (layer n) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, open_insert x, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨.inl rfl, hx⟩)⟩
  rintro y ⟨rfl | hy, hy'⟩
  · rfl
  · exact False.elim ((ne_of_lt hy) ((show level x.val = n from hx).trans
      (show level y.val = n from hy').symm))

/-- The first layer is closed. -/
theorem closed_first : IsClosed (layer 0) := by
  rw [show layer 0 = (tail 0)ᶜ by ext x; simp [layer, tail]]
  exact (open_tail 0).isClosed_compl

/-- The first layer has size larger than the continuum. -/
theorem large_first : 𝔠 < #(layer 0) := by
  refine partition.choose_spec.2.trans_le
    (mk_le_of_injective (f := fun y ↦ (⟨mk y.val, y.property⟩ : layer 0)) ?_)
  exact fun _ _ h ↦ Subtype.ext (congrArg (val ∘ Subtype.val) h)

/-- The levels are discrete with closed finite initial segments. -/
theorem weaklySigmaDiscrete : WeaklySigmaDiscreteSpace Space := by
  refine ⟨layer, discrete_layer, ?_, eq_univ_iff_forall.mpr fun x ↦
    mem_iUnion.mpr ⟨level x.val, rfl⟩⟩
  rintro (_ | n)
  · simp
  · rw [show (⋃ i < n + 1, layer i) = (tail n)ᶜ by ext x; simp [layer, tail]]
    exact (open_tail n).isClosed_compl

/-- The closure of a trace on the higher levels contains the whole old open set. -/
theorem mem_closure_of_trace {V : Set Y} {W : Set Space} {n : ℕ} (hv : IsOpen V)
    (hs : val ⁻¹' V ∩ tail n ⊆ W) {x : Space} (hx : x.val ∈ V) : x ∈ closure W := by
  refine mem_closure_iff.mpr fun O ho hxO ↦ ?_
  obtain ⟨U, hu, hU, hsub⟩ := trace ho hxO
  let m := max n (level x.val)
  obtain ⟨y, ⟨hy, hy'⟩, hd⟩ := (dense_level (m + 1)).inter_open_nonempty _
    (hu.inter hv) ⟨x.val, hU, hx⟩
  change level y = m + 1 at hd
  have ht : m < level y := hd.symm ▸ Nat.lt_succ_self m
  exact ⟨mk y, hsub ⟨hy, lt_of_le_of_lt (le_max_right _ _) ht⟩,
    hs ⟨hy', lt_of_le_of_lt (le_max_left _ _) ht⟩⟩

/-- Finitely many closures from any open cover suffice. -/
theorem hClosed : HClosedSpace Space := by
  refine ⟨inferInstance, fun 𝒰 ho hc ↦ ?_⟩
  choose W hw hx using fun x : Y ↦
    mem_sUnion.mp (hc.symm ▸ mem_univ (mk x) : mk x ∈ ⋃₀ 𝒰)
  choose V hv hm hs using fun x ↦ trace (ho (W x) (hw x)) (hx x)
  obtain ⟨s, ht⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨W '' (s : Set Y), image_subset_iff.mpr (fun x _ ↦ hw x), s.finite_toSet.image _,
    fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (ht (mem_univ x.val))
  exact ⟨W y, mem_image_of_mem _ hy, mem_closure_of_trace (hv y) (hs y) hxy⟩

/-- A nonempty Gδ contains a nonempty open trace above one of the levels. -/
theorem almostP : AlmostPSpace Space := by
  rintro A hg ⟨x, hx⟩
  obtain ⟨W, hw, rfl⟩ := hg.eq_iInter_nat
  choose U hu hxU hs using fun n ↦ trace (hw n) (mem_iInter.mp hx n)
  have hn := StoneCechRemainder.almostP _ (IsGδ.iInter_of_isOpen hu)
    ⟨x.val, mem_iInter.mpr hxU⟩
  obtain ⟨y, hy, hj⟩ := (dense_level (level x.val + 1)).inter_open_nonempty _
    isOpen_interior hn
  have hsub : val ⁻¹' interior (⋂ n, U n) ∩ tail (level x.val) ⊆ ⋂ n, W n :=
    fun _ hz ↦ mem_iInter.mpr fun n ↦ hs n ⟨mem_iInter.mp (interior_subset hz.1) n, hz.2⟩
  refine ⟨mk y, interior_maximal hsub
    ((isOpen_interior.preimage continuous_val).inter (open_tail _)) ⟨hy, ?_⟩⟩
  change level x.val < level y
  rw [show level y = level x.val + 1 from hj]
  exact Nat.lt_succ_self _

/-- Each tail meets every nonempty open set. -/
theorem dense_tail (n : ℕ) : Dense (tail n) :=
  fun _ ↦ mem_closure_of_trace isOpen_univ (n := n) inter_subset_right trivial

/-- The countable family of dense open tails has empty intersection. -/
theorem not_baire : ¬ BaireSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := (h.baire_property tail open_tail dense_tail).nonempty
  exact Nat.lt_irrefl _ (mem_iInter.mp hx (level x.val))

/-- No nonempty open set has closure contained in the first tail. -/
theorem not_quasiRegular : ¬ QuasiRegularSpace Space := by
  intro h
  obtain ⟨W, ho, ⟨x, hx⟩, hs⟩ := h _ (open_tail 0) (dense_tail 0).nonempty
  obtain ⟨U, hu, hm, ht⟩ := trace ho hx
  obtain ⟨y, hy, hd⟩ := (dense_level 0).inter_open_nonempty _ hu ⟨x.val, hm⟩
  have hh := hs (mem_closure_of_trace hu ht (x := mk y) hy)
  exact (ne_of_lt hh) (show level y = 0 from hd).symm

/-- Each nonempty open set reaches beyond every level. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  rintro ⟨x, hx⟩
  obtain ⟨y, rfl, hy⟩ :=
    (dense_tail (level x.val)).inter_open_nonempty _ hx (singleton_nonempty x)
  exact Nat.lt_irrefl _ hy

/-- The space has cardinality two to the continuum. -/
theorem cardinality : #Space = 2 ^ 𝔠 :=
  (Cardinal.mk_congr (⟨val, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩ : Space ≃ Y)).trans
    StoneCechRemainder.cardinality

/-- The first level witnesses the existence of a large closed discrete set. -/
theorem closedDiscrete : ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨_, closed_first, discrete_layer 0, large_first.le⟩

end TopologyByExample.RemainderLevels
