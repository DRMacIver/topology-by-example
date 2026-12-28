/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.RegularDiagonal
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Golomb sheets joined at the even integers

Arbitrarily many sheets can share the common closure points of basic progressions.
The disjoint odd parts witness failure of local countability conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.GolombSheets

open ArithProgSpace GolombSpace

/-- The set of indices has cardinality strictly greater than two to the continuum. -/
abbrev Index := Set (Set (Set ℕ))

/-- Even integers have a single representative. -/
@[ext] structure Space where
  /-- Projection to the Golomb space. -/
  num : GolombSpace
  /-- Sheet of an odd integer. -/
  sheet : Index
  /-- All sheets agree at each even integer. -/
  common : num ∉ odds → sheet = ∅

open Space

/-- Map from a single sheet. -/
def incl (i : Index) (x : GolombSpace) : Space := by
  classical
  exact ⟨x, if x ∈ odds then i else ∅, fun h ↦ ite_eq_right h⟩

@[simp] theorem num_incl (i : Index) (x : GolombSpace) : num (incl i x) = x := rfl

theorem sheet_incl {x : GolombSpace} (hx : x ∈ odds) (i : Index) : sheet (incl i x) = i := by
  simp [incl, hx]

theorem incl_eq {x : GolombSpace} (hx : x ∉ odds) (i j : Index) : incl i x = incl j x := by
  simp [incl, hx]

@[simp] theorem incl_num (z : Space) : incl z.sheet z.num = z := by
  refine Space.ext ?_ ?_
  · rfl
  by_cases h : z.num ∈ odds
  · exact sheet_incl h _
  exact ((incl z.sheet z.num).common h).trans (z.common h).symm

instance : TopologicalSpace Space where
  IsOpen U := ∀ i, IsOpen (incl i ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hu hv i := (hu i).inter (hv i)
  isOpen_sUnion S h i := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ h _ hu i

instance : Nonempty Space := ⟨incl ∅ one⟩

instance : Nontrivial Space :=
  ⟨incl ∅ one, incl ∅ (mk 2 two_pos), fun h ↦
    absurd (congrArg (fun z ↦ z.num.val) h) (by simp [one])⟩

theorem continuous_incl (i : Index) : Continuous (incl i) :=
  continuous_def.mpr fun _ h ↦ h i

theorem continuous_num : Continuous num := continuous_def.mpr fun _ ho _ ↦ ho

/-- The odd part of a sheet. -/
def part (i : Index) : Set Space := {z | z.num ∈ odds ∧ z.sheet = i}

theorem isOpen_part (i : Index) : IsOpen (part i) := by
  intro j
  by_cases hj : j = i
  · have he : incl j ⁻¹' part i = odds := Set.ext fun _ ↦
      ⟨fun h ↦ h.1, fun h ↦ ⟨h, (sheet_incl h j).trans hj⟩⟩
    rw [he]
    exact isOpen_odds
  have he : incl j ⁻¹' part i = ∅ := eq_empty_of_forall_notMem fun _ h ↦
    hj ((sheet_incl h.1 j).symm.trans h.2)
  rw [he]
  exact isOpen_empty

theorem incl_mem_part (i : Index) : incl i one ∈ part i :=
  ⟨mem_prog_self _ _, sheet_incl (mem_prog_self _ _) _⟩

private theorem num_eq {x y : Space} (h : y.num = x.num)
    (hy : x.num ∈ odds → y ∈ closure (part x.sheet)) : y = x := by
  refine Space.ext h ?_
  by_cases ho : x.num ∈ odds
  · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hy ho) _ (isOpen_part y.sheet)
      ⟨h.symm ▸ ho, rfl⟩
    exact hz.2.symm.trans hz'.2
  exact (y.common (h.symm ▸ ho)).trans (x.common ho).symm

/-- The number separates all fibres, and the sheet alone suffices within a fibre. -/
theorem closedPseudocharacter : CountableClosedPseudocharacter Space := by
  classical
  intro x
  let T := {y : GolombSpace // y ≠ x.num}
  choose U V hu hv hxu hyv hd using fun y : T ↦ t2_separation y.property.symm
  let W (y : T) := num ⁻¹' U y
  let S := if x.num ∈ odds then part x.sheet else univ
  have hs : IsOpen S ∧ x ∈ S := by
    unfold S
    split
    · exact ⟨isOpen_part _, ‹_›, rfl⟩
    · exact ⟨isOpen_univ, mem_univ _⟩
  have hall : ∀ A ∈ insert S (range W), IsOpen A ∧ ({x} : Set Space) ⊆ A := by
    rintro _ (rfl | ⟨y, rfl⟩)
    · exact ⟨hs.1, singleton_subset_iff.mpr hs.2⟩
    exact ⟨(hu y).preimage continuous_num, singleton_subset_iff.mpr (hxu y)⟩
  refine ⟨_, (countable_range W).insert S, hall, Subset.antisymm ?_ ?_⟩
  · intro y hy
    refine num_eq ?_ ?_
    · by_contra he
      let z : T := ⟨y.num, he⟩
      obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp
        (mem_iInter₂.mp hy (W z) (mem_insert_of_mem _ (mem_range_self z)))
        _ ((hv z).preimage continuous_num) (hyv z)
      exact disjoint_left.mp (hd z) hw' hw
    intro ho
    simpa only [S, ite_eq_left ho] using mem_iInter₂.mp hy S (mem_insert _ _)
  intro y hy
  exact mem_iInter₂.mpr fun A hA ↦ subset_closure ((hall _ hA).2 hy)

instance : T2Space Space := closedPseudocharacter.t2

/-- A common even multiple lies in the closures of progressions from any sheets. -/
instance : SuperconnectedSpace Space := by
  constructor
  intro S hs _ ho
  have := hs.to_subtype
  let := Fintype.ofFinite S
  choose x hx using fun U : S ↦ (ho U U.property).2
  choose a ha _ hsub using fun U : S ↦
    (ho U U.property).1 (x U).sheet (x U).num (show incl (x U).sheet (x U).num ∈ U.val by
      simpa using hx U)
  let y : GolombSpace := mk (2 * ∏ U, a U)
    (Nat.mul_pos two_pos (Finset.prod_pos fun U _ ↦ ha U))
  have hy : y ∉ odds := by simp [mem_odds, y]
  refine ⟨incl ∅ y, fun U hu ↦ ?_⟩
  let i : S := ⟨U, hu⟩
  rw [incl_eq hy ∅ (x i).sheet]
  refine closure_minimal (hsub i |>.trans (preimage_mono subset_closure))
    (isClosed_closure.preimage (continuous_incl (x i).sheet)) ?_
  exact GolombSpace.mem_closure_prog_of_dvd (ha i) (x i).num
    (dvd_mul_of_dvd_right (Finset.dvd_prod_of_mem a (Finset.mem_univ i)) 2)

/-- Fibres of the projection to the positive integers. -/
def fibre (x : GolombSpace) : Set Space := num ⁻¹' {x}

theorem isClosed_fibre (x : GolombSpace) : IsClosed (fibre x) :=
  isClosed_singleton.preimage continuous_num

theorem isDiscrete_fibre (x : GolombSpace) : IsDiscrete (fibre x) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun z hz ↦ ?_
  have he : z.num = x := hz
  by_cases ho : z.num ∈ odds
  · refine ⟨part z.sheet, isOpen_part _, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨⟨ho, rfl⟩, hz⟩)⟩
    rintro y ⟨hy, hy'⟩
    exact Space.ext ((show y.num = x from hy').trans he.symm) hy.2
  refine ⟨univ, isOpen_univ, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨mem_univ _, hz⟩)⟩
  exact fun y hy ↦ num_eq ((show y.num = x from hy.2).trans he.symm)
    fun h ↦ (ho h).elim

instance : SigmaClosedDiscreteSpace Space := by
  obtain ⟨f, hf⟩ := exists_surjective_nat GolombSpace
  refine ⟨fun n ↦ fibre (f n), eq_univ_of_forall ?_,
    fun n ↦ ⟨isClosed_fibre _, isDiscrete_fibre _⟩⟩
  intro z
  obtain ⟨n, hn⟩ := hf z.num
  exact mem_iUnion.mpr ⟨n, hn.symm⟩

private theorem large : 2 ^ 𝔠 < #Index := by
  unfold Index
  rw [mk_set, mk_set, mk_set, mk_nat, two_power_aleph0]
  exact cantor _

private theorem large' : 𝔠 < #Index := (cantor _).trans large

private theorem fibre_one_large : #Index ≤ #(fibre one) := by
  let f : Index → fibre one := fun i ↦ ⟨incl i one, rfl⟩
  refine mk_le_of_injective (f := f) fun i j he ↦ ?_
  exact (incl_mem_part i).2.symm.trans ((congrArg (fun z ↦ z.val.sheet) he).trans
    (incl_mem_part j).2)

/-- The copies of the number one form a large closed discrete subspace. -/
theorem closedDiscrete : ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨fibre one, isClosed_fibre _, isDiscrete_fibre _, large'.le.trans fibre_one_large⟩

/-- Even the fibre of one exceeds two to the continuum. -/
theorem not_small : ¬ #Space ≤ 2 ^ 𝔠 :=
  fun h ↦ large.not_ge (fibre_one_large.trans ((mk_set_le _).trans h))

/-- A dense set meets the odd part of every sheet. -/
theorem not_smallDensity : ¬ Cardinals.density Space ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  have hs : Function.Surjective (fun z : D ↦ z.val.sheet) := by
    intro i
    obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _ (isOpen_part i) ⟨_, incl_mem_part i⟩
    exact ⟨⟨z, hz'⟩, hz.2⟩
  exact large'.not_ge ((mk_le_of_surjective hs).trans hn)

/-- The common point over the number two. -/
def joint : Space := incl ∅ (mk 2 two_pos)

theorem joint_mem (i : Index) : joint ∈ closure (part i) := by
  have he : joint = incl i (mk 2 two_pos) := incl_eq (by simp [mem_odds]) _ _
  rw [he]
  have h : odds ⊆ incl i ⁻¹' part i := fun x hx ↦ ⟨hx, sheet_incl hx _⟩
  exact closure_minimal (h.trans (preimage_mono subset_closure))
    (isClosed_closure.preimage (continuous_incl i))
    (GolombSpace.mem_closure_prog_of_dvd two_pos one (dvd_refl 2))

private theorem all_sheets {U : Set Space} (h : U ∈ 𝓝 joint) (i : Index) :
    (U ∩ part i).Nonempty := (mem_closure_iff_nhds.mp (joint_mem i)) U h

private theorem uncountable_index : ¬ (univ : Set Index).Countable := by
  intro h
  have hle := mk_le_aleph0_iff.mpr (countable_univ_iff.mp h)
  exact large'.not_ge (hle.trans aleph0_le_continuum)

/-- Pairwise disjoint odd parts meet every neighbourhood of the common point. -/
theorem not_locallyCCC : ¬ LocallyCCCSpace Space := by
  intro h
  obtain ⟨U, hu, hc⟩ := h.out joint
  let P (i : Index) : Set U := Subtype.val ⁻¹' part i
  have hn (i : Index) : (P i).Nonempty := by
    obtain ⟨z, hz, hz'⟩ := all_sheets hu i
    exact ⟨⟨z, hz⟩, hz'⟩
  have hi : Function.Injective P := by
    intro i j he
    obtain ⟨z, hz⟩ := hn i
    exact (show z.val.sheet = i from hz.2).symm.trans (show z ∈ P j from he ▸ hz).2
  have hp : (range P).PairwiseDisjoint id := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact disjoint_left.mpr fun z hz hz' ↦ he (congrArg P (hz.2.symm.trans hz'.2))
  have hl := hc (range P) (forall_mem_range.mpr fun i ↦
    ⟨(isOpen_part i).preimage continuous_subtypeVal, hn i⟩) hp
  exact uncountable_index (by simpa only [preimage_range] using hl.preimage hi)

/-- A Lindelöf neighbourhood could meet each fibre only countably often. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Space := by
  intro h
  obtain ⟨U, hu, hl⟩ := h.out joint
  have hc : U.Countable := by
    refine (countable_iUnion fun x ↦ (hl.inter_right (isClosed_fibre x)).countable_of_isDiscrete
      ((isDiscrete_fibre x).mono inter_subset_right)).mono ?_
    exact fun z hz ↦ mem_iUnion.mpr ⟨z.num, hz, rfl⟩
  refine uncountable_index ((hc.image sheet).mono fun i _ ↦ ?_)
  obtain ⟨z, hz, hz'⟩ := all_sheets hu i
  exact ⟨z, hz, hz'.2⟩

/-- A cover of the common copy meets every nonempty open set. -/
instance : WeaklyLindelofSpace Space := by
  constructor
  intro C ho hc
  choose U hu hmem using fun x : GolombSpace ↦ StarCover.covered hc (incl ∅ x)
  refine ⟨range U, range_subset_iff.mpr hu, countable_range _, dense_iff_inter_open.mpr ?_⟩
  rintro V hv ⟨z, hz⟩
  obtain ⟨a, ha, _, hsub⟩ := hv z.sheet z.num (show incl z.sheet z.num ∈ V by simpa using hz)
  let y : GolombSpace := mk (2 * a) (Nat.mul_pos two_pos ha)
  have hy : incl ∅ y ∈ closure V := by
    rw [incl_eq (x := y) (by simp [mem_odds, y]) ∅ z.sheet]
    exact closure_minimal (hsub.trans (preimage_mono subset_closure))
      (isClosed_closure.preimage (continuous_incl z.sheet))
      (GolombSpace.mem_closure_prog_of_dvd ha z.num (dvd_mul_left _ _))
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hy _ (ho _ (hu y)) (hmem y)
  exact ⟨x, hx', mem_sUnion.mpr ⟨_, mem_range_self y, hx⟩⟩

/-- The fibre of one requires a separate point on each sheet. -/
theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof Space := by
  intro h
  let C := insert (fibre one)ᶜ (range part)
  have ho : ∀ U ∈ C, IsOpen U := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact (isClosed_fibre _).isOpen_compl
    exact isOpen_part _
  have hc : ⋃₀ C = Set.univ := by
    refine eq_univ_of_forall fun z ↦ mem_sUnion.mpr ?_
    by_cases he : z.num = one
    · refine ⟨part z.sheet, mem_insert_of_mem _ (mem_range_self _), ?_, rfl⟩
      rw [he]
      exact mem_prog_self _ _
    exact ⟨_, mem_insert _ _, he⟩
  obtain ⟨A, ha, hs⟩ := h C ho hc
  have hac : A.Countable := ha
  refine uncountable_index ((hac.image sheet).mono fun i _ ↦ ?_)
  have hi : incl i one ∈ StarCover.star A C := hs.symm ▸ mem_univ _
  obtain ⟨U, hu, hm, z, hz, hz'⟩ := StarCover.mem_star.mp hi
  rcases hu with rfl | ⟨j, rfl⟩
  · exact (hm rfl).elim
  exact ⟨z, hz, hz'.2.trans (hm.2.symm.trans (incl_mem_part i).2)⟩

/-- Finite selections from different sheets have closed union. -/
theorem not_fanTightness : ¬ FanTightness .fin Space := by
  intro h
  let f : ℕ → Index := fun n ↦ {{{n}}}
  have hi : Function.Injective f := by
    intro n m he
    simpa only [f, singleton_eq_singleton_iff] using he
  obtain ⟨B, hb, hf, hs⟩ := h.out joint (fun n ↦ part (f n)) fun n ↦ joint_mem _
  have he {i : Index} {x : GolombSpace} {n : ℕ} (hx : incl i x ∈ B n) : i = f n :=
    (sheet_incl (hb n hx).1 i).symm.trans (hb n hx).2
  have hcl : IsClosed (⋃ n, B n) := by
    rw [← isOpen_compl_iff]
    intro i
    rw [preimage_compl]
    refine isOpen_compl_iff.mpr (Set.Finite.isClosed ?_)
    by_cases hm : i ∈ range f
    · obtain ⟨n, rfl⟩ := hm
      have hfin : (B n).Finite := hf n
      refine (hfin.image num).subset fun x hx ↦ ?_
      obtain ⟨m, hm⟩ := mem_iUnion.mp hx
      obtain rfl := hi (he hm)
      exact ⟨_, hm, rfl⟩
    refine finite_empty.subset fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact (hm ⟨n, (he hn).symm⟩).elim
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcl.closure_eq.subset hs)
  have : joint.num ∈ odds := (hb n hn).1
  simp [joint, mem_odds] at this

/-- Even the closures of countably many suitably chosen neighbourhoods miss a copy of one. -/
theorem not_almostLindelof : ¬ AlmostLindelofSpace Space := by
  intro h
  have hex (z : Space) : ∃ U : Set Space, IsOpen U ∧ z ∈ U ∧
      ∀ i, incl i one ∈ closure U → z.sheet = i := by
    by_cases he : z.num = one
    · have ho : z.num ∈ odds := he.symm ▸ mem_prog_self _ _
      refine ⟨part z.sheet, isOpen_part _, ⟨ho, rfl⟩, fun i hi ↦ ?_⟩
      obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hi _ (isOpen_part i) (incl_mem_part i)
      exact hw'.2.symm.trans hw.2
    obtain ⟨U, V, hu, hv, hz, ho, hd⟩ := t2_separation he
    refine ⟨num ⁻¹' U, hu.preimage continuous_num, hz, fun i hi ↦ ?_⟩
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hi _ (hv.preimage continuous_num) ho
    exact (disjoint_left.mp hd hw' hw).elim
  choose U hu hz he using hex
  obtain ⟨s, hs, hc⟩ := ClosureCover.elim (b := .countable) h U hu (fun z ↦ ⟨z, hz z⟩)
  refine uncountable_index (((show s.Countable from hs).image sheet).mono fun i _ ↦ ?_)
  obtain ⟨z, hz, hi⟩ := hc (incl i one)
  exact ⟨z, hz, he z i hi⟩

end TopologyByExample.GolombSheets
