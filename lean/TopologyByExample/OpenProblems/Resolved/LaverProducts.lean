/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Theorems.HittingPrinciples
import TopologyByExample.OpenProblems.DefinitionBridges
import TopologyByExample.OpenProblems.Resolved.LaverHurewicz
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Hurewicz products under the Laver principles

For TBE-OP-0205, prove the positive consistency direction from the Laver principles by a direct
argument. In the Laver model the result for subspaces of the Cantor space is Theorem 1.1 of
D. D. Repovš and L. Zdomskyy, *On the interplay between productively Menger and productively
Hurewicz spaces in models of 𝔟 = 𝔡*, Topology Appl. 371 (2025), 109372.
Code the two ways a point can miss an open rectangle by one bit. If a product
fails to be Hurewicz, these finite strings of bits support an ω-hitting family
with no hitting subfamily of size below the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.LaverProducts

open Alpha SelectionPrinciples LaverChains Set Filter Cardinal

/-- The first coordinate specifies a cover. The maximum of the second
coordinate gives the number of rectangles tested in that cover. -/
private abbrev Test := ℕ × Finset ℕ

private def depth (d : Test) := d.2.sup id

private theorem finite_depth (n k : ℕ) :
    {d : Test | d.1 = n ∧ depth d ≤ k}.Finite := by
  refine ((Finset.range (k + 1)).powerset.finite_toSet.image (Prod.mk n)).subset ?_
  rintro ⟨m, w⟩ ⟨h, hd⟩
  change m = n at h
  subst m
  refine ⟨w, Finset.mem_powerset.mpr fun i hi ↦ Finset.mem_range.mpr ?_, rfl⟩
  exact Nat.lt_succ_of_le ((Finset.le_sup (f := id) hi).trans hd)

/-- Transfer the hitting principle from the naturals to the tests. -/
private theorem small_hitting (hp : LaverPrinciples) {H : Set (Set Test)} (h : OmegaHitting H) :
    ∃ G ⊆ H, #G < CardinalCharacteristics.boundingNumber ∧ Hitting G := by
  obtain ⟨_⟩ := nonempty_denumerable Test
  let e := Denumerable.eqv Test
  let T (s : H) := e '' s.val
  have ht : OmegaHitting (range T) := by
    intro A hA
    obtain ⟨s, hs, hi⟩ := h (fun i ↦ e ⁻¹' A i) (fun i ↦ (hA i).preimage (fun x _ ↦ e.surjective x))
    refine ⟨_, mem_range_self (⟨s, hs⟩ : H), fun i ↦ ?_⟩
    exact ((hi i).image e.injective.injOn).mono (by
      rintro _ ⟨d, hd, rfl⟩
      exact ⟨hd.1, mem_image_of_mem e hd.2⟩)
  obtain ⟨I, hI, f, hf⟩ := hp.1.smallHittingSubfamilies.select ht
  refine ⟨range fun i ↦ (f i).val, range_subset_iff.mpr fun i ↦ (f i).property,
    (mk_range_le.trans hI).trans_lt (lt_of_le_of_ne
      CardinalCharacteristics.aleph_one_le_boundingNumber (Ne.symm hp.2)), fun A hA ↦ ?_⟩
  obtain ⟨i, hi⟩ := hf _ (hA.image e.injective.injOn)
  refine ⟨_, mem_range_self i, Infinite.of_image e (hi.mono ?_)⟩
  rintro _ ⟨⟨d, hd, rfl⟩, z, hz, he⟩
  exact ⟨d, ⟨hd, e.injective he ▸ hz⟩, rfl⟩

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private structure Rectangles (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] where
  A : ℕ → ℕ → Set X
  B : ℕ → ℕ → Set Y
  openA : ∀ n j, IsOpen (A n j)
  openB : ∀ n j, IsOpen (B n j)
  cover : ∀ n (p : X × Y), ∃ j, p.1 ∈ A n j ∧ p.2 ∈ B n j

private theorem rectangles [LindelofSpace (X × Y)] [Nonempty (X × Y)]
    {W : ℕ → ℕ → Set (X × Y)} (hw : IsDescending W) :
    ∃ R : Rectangles X Y, ∀ n j, ∃ m, R.A n j ×ˢ R.B n j ⊆ W n m := by
  choose m hm using hw.covers
  choose A B hA hB ha hb hsub using fun n (p : X × Y) ↦
    isOpen_prod_iff.mp (hw.isOpen n (m n p)) p.1 p.2 (hm n p)
  choose S hs hc using fun n ↦ isLindelof_univ.elim_countable_subcover
    (fun p ↦ A n p ×ˢ B n p) (fun p ↦ (hA n p).prod (hB n p))
    (fun p _ ↦ mem_iUnion.mpr ⟨p, ha n p, hb n p⟩)
  have hn (n : ℕ) : (S n).Nonempty := by
    obtain ⟨p⟩ := ‹Nonempty (X × Y)›
    obtain ⟨q, hq, -⟩ := mem_iUnion₂.mp (hc n (mem_univ p))
    exact ⟨q, hq⟩
  choose e he using fun n ↦ (hs n).exists_eq_range (hn n)
  refine ⟨⟨fun n j ↦ A n (e n j), fun n j ↦ B n (e n j), fun _ _ ↦ hA _ _,
    fun _ _ ↦ hB _ _, fun n p ↦ ?_⟩, fun n j ↦ ⟨m n (e n j), hsub n (e n j)⟩⟩
  obtain ⟨q, hq, hp⟩ := mem_iUnion₂.mp (hc n (mem_univ p))
  obtain ⟨j, rfl⟩ : q ∈ range (e n) := he n ▸ hq
  exact ⟨j, hp⟩

namespace Rectangles

variable (R : Rectangles X Y)

/-- A test records which coordinate misses the indicated rectangle. -/
private def cell (d : Test) (p : X × Y) : Prop :=
  ∀ j < depth d, (j ∈ d.2 → p.1 ∉ R.A d.1 j) ∧ (j ∉ d.2 → p.2 ∉ R.B d.1 j)

private theorem cell_of_misses (n m : ℕ) (p : X × Y)
    (h : ∀ j < m, p ∉ R.A n j ×ˢ R.B n j) :
    ∃ d : Test, d.1 = n ∧ depth d = m ∧ R.cell d p := by
  classical
  let w := (Finset.range m).filter fun j ↦ p.1 ∉ R.A n j
  let d : Test := (n, insert m w)
  have hd : depth d = m := by
    change (insert m w).sup id = m
    rw [Finset.sup_insert]
    refine max_eq_left ?_
    apply Finset.sup_le
    intro j hj
    exact (Finset.mem_range.mp (Finset.mem_filter.mp hj).1).le
  refine ⟨d, rfl, hd, fun j hj ↦ ?_⟩
  rw [hd] at hj
  constructor
  · intro hmem
    exact (Finset.mem_filter.mp ((Finset.mem_insert.mp hmem).resolve_left hj.ne)).2
  intro hmem hy
  exact hmem (Finset.mem_insert_of_mem (Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr hj, fun hx ↦ h j hj ⟨hx, hy⟩⟩))

/-- Take a limit of finite strings along an infinite subset of a single row. -/
private theorem limit_bits (S : Set Test) (n : ℕ)
    (hs : {d ∈ S | d.1 = n}.Infinite) :
    ∃ T : Set ℕ, ∀ k : ℕ,
      {d ∈ S | d.1 = n ∧ k < depth d ∧ ∀ j ≤ k, (j ∈ d.2 ↔ j ∈ T)}.Infinite := by
  let F := cofinite ⊓ 𝓟 {d ∈ S | d.1 = n}
  have : F.NeBot := hs.cofinite_inf_principal_neBot
  let u := Ultrafilter.of F
  have hc : (u : Filter Test) ≤ cofinite := (Ultrafilter.of_le F).trans inf_le_left
  have hu : {d ∈ S | d.1 = n} ∈ (u : Filter Test) :=
    le_principal_iff.mp ((Ultrafilter.of_le F).trans inf_le_right)
  let T := {j : ℕ | {d : Test | j ∈ d.2} ∈ u}
  have ha (j : ℕ) : ∀ᶠ d in (u : Filter Test), j ∈ d.2 ↔ j ∈ T := by
    rcases u.mem_or_compl_mem {d : Test | j ∈ d.2} with h | h
    · filter_upwards [show {d : Test | j ∈ d.2} ∈ (u : Filter Test) from h] with d hd
      exact iff_of_true hd h
    filter_upwards [show {d : Test | j ∈ d.2}ᶜ ∈ (u : Filter Test) from h] with d hd
    exact iff_of_false hd (fun hT ↦ compl_notMem (f := (u : Filter Test)) hT h)
  refine ⟨T, fun k ↦ ?_⟩
  have h : ∀ᶠ d in (u : Filter Test), d ∈ S ∧ d.1 = n ∧ k < depth d ∧
      ∀ j ≤ k, (j ∈ d.2 ↔ j ∈ T) := by
    filter_upwards [hu, hc (finite_depth n k).compl_mem_cofinite,
      (eventually_all_finite (finite_Iic k)).mpr fun j _ ↦ ha j] with d hd hdk haj
    exact ⟨hd.1, hd.2, lt_of_not_ge (fun hl ↦ hdk ⟨hd.2, hl⟩), haj⟩
  exact fun hfin ↦ compl_notMem (f := (u : Filter Test)) h (hc hfin.compl_mem_cofinite)

private def excludes (V : ℕ → Set X) (W : ℕ → Set Y) (k : ℕ) (d : Test) : Prop :=
  ∀ p, R.cell d p → (∃ j ≤ k, p.1 ∈ V j) → (∃ j ≤ k, p.2 ∈ W j) → False

/-- A limit string describes covers on the two sides, at least one of which covers
its entire factor. Any finite choices there exclude infinitely many tests. -/
private theorem vertical (S : Set Test) (n : ℕ) (hs : {d ∈ S | d.1 = n}.Infinite) :
    ∃ (V : ℕ → Set X) (W : ℕ → Set Y), (∀ j, IsOpen (V j)) ∧ (∀ j, IsOpen (W j)) ∧
      (∀ x, ∃ j, x ∈ V j) ∧ (∀ y, ∃ j, y ∈ W j) ∧
      ∀ k, {d ∈ S | d.1 = n ∧ R.excludes V W k d}.Infinite := by
  classical
  obtain ⟨T, ht⟩ := limit_bits S n hs
  by_cases h : ∀ x, ∃ j ∈ T, x ∈ R.A n j
  · refine ⟨fun j ↦ if j ∈ T then R.A n j else ∅, fun _ ↦ univ,
      fun j ↦ ?_, fun _ ↦ isOpen_univ, fun x ↦ ?_, fun y ↦ ⟨0, mem_univ y⟩,
      fun k ↦ (ht k).mono ?_⟩
    · dsimp only
      split
      · exact R.openA _ _
      exact isOpen_empty
    · obtain ⟨j, hj, hx⟩ := h x
      exact ⟨j, by simpa only [ite_eq_left hj]⟩
    rintro d ⟨hd, hn, hk, he⟩
    refine ⟨hd, hn, ?_⟩
    rintro p hp ⟨j, hj, hx⟩ -
    dsimp only at hx
    split at hx
    · exact (hp j (hj.trans_lt hk)).1 ((he j hj).mpr ‹j ∈ T›) (hn.symm ▸ hx)
    exact hx
  push Not at h
  obtain ⟨x, hx⟩ := h
  refine ⟨fun _ ↦ univ, fun j ↦ if j ∈ T then ∅ else R.B n j,
    fun _ ↦ isOpen_univ, fun j ↦ ?_, fun z ↦ ⟨0, mem_univ z⟩, fun y ↦ ?_,
    fun k ↦ (ht k).mono ?_⟩
  · dsimp only
    split
    · exact isOpen_empty
    exact R.openB _ _
  · obtain ⟨j, ha, hb⟩ := R.cover n (x, y)
    exact ⟨j, by simpa only [ite_eq_right (show j ∉ T from fun hj ↦ hx j hj ha)] using hb⟩
  rintro d ⟨hd, hn, hk, he⟩
  refine ⟨hd, hn, ?_⟩
  rintro p hp - ⟨j, hj, hy⟩
  dsimp only at hy
  split at hy
  · exact hy
  exact (hp j (hj.trans_lt hk)).2 (mt (he j hj).mp ‹j ∉ T›) (hn.symm ▸ hy)

/-- The tests in a family member must all miss a fixed point of the cover,
apart from cells which eventually exclude each given point of the product. -/
private def family (U : ℕ → ℕ → Set (X × Y)) : Set (Set Test) :=
  {J | ∃ z, ∀ p, ∀ᶠ n in atTop, ∀ d ∈ J, d.1 = n →
    z ∉ U n (depth d) ∨ ¬ R.cell d p}

private def largeRows (S : Set Test) : Prop := ∀ k : ℕ, ∃ d ∈ S, k ≤ d.1

/-- No single choice bounds this sequence of covers. -/
private def unbounded (U : ℕ → ℕ → Set (X × Y)) : Prop :=
  ∀ f : ℕ → ℕ, ∃ z, ∀ k, ∃ n ≥ k, z ∉ U n (f n)

/-- For challenges meeting arbitrarily late rows, one point can witness
infinitely many misses in every such challenge simultaneously. -/
private theorem horizontal {U : ℕ → ℕ → Set (X × Y)} (hu : IsDescending U)
    (h : unbounded U) (S : ℕ → Set Test) :
    ∃ z, ∀ i, largeRows (S i) → {d ∈ S i | z ∉ U d.1 (depth d)}.Infinite := by
  classical
  choose! d hd he using fun i k (hi : largeRows (S i)) ↦ hi k
  let f (k : ℕ) := (Finset.range (k + 1)).sup fun i ↦ depth (d i k)
  obtain ⟨z, hz⟩ := h f
  refine ⟨z, fun i hi hfin ↦ ?_⟩
  obtain ⟨b, hb⟩ := (hfin.image Prod.fst).bddAbove
  obtain ⟨n, hn, hzn⟩ := hz (max i (b + 1))
  have hm : depth (d i n) ≤ f n := Finset.le_sup (f := fun j ↦ depth (d j n))
    (Finset.mem_range.mpr (Nat.lt_succ_of_le ((le_max_left _ _).trans hn)))
  have hm' := he i n hi
  have hbad : z ∉ U (d i n).1 (depth (d i n)) :=
    fun hx ↦ hzn (hu.mono n hm (hu.anti _ hm' hx))
  have hle := hb ⟨d i n, ⟨hd i n hi, hbad⟩, rfl⟩
  exact (Nat.not_succ_le_self b) ((((le_max_right _ _).trans hn).trans hm').trans hle)

private theorem choose_covers (S : Set Test) (hs : S.Infinite) :
    ∃ (n : ℕ) (V : ℕ → Set X) (W : ℕ → Set Y), (∀ j, IsOpen (V j)) ∧
      (∀ j, IsOpen (W j)) ∧ (∀ x, ∃ j, x ∈ V j) ∧ (∀ y, ∃ j, y ∈ W j) ∧
      (¬ largeRows S → ∀ k, {d ∈ S | d.1 = n ∧ R.excludes V W k d}.Infinite) := by
  by_cases h : largeRows S
  · exact ⟨0, fun _ ↦ univ, fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ isOpen_univ,
      fun x ↦ ⟨0, mem_univ x⟩, fun y ↦ ⟨0, mem_univ y⟩, fun h' ↦ (h' h).elim⟩
  have hn : ∃ n, {d ∈ S | d.1 = n}.Infinite := by
    by_contra! hfin
    unfold largeRows at h
    push Not at h
    obtain ⟨b, hb⟩ := h
    refine hs (((finite_Iio b).biUnion (fun n _ ↦ hfin n)).subset ?_)
    exact fun d hd ↦ mem_iUnion₂.mpr ⟨d.1, hb d hd, hd, rfl⟩
  obtain ⟨n, hn⟩ := hn
  obtain ⟨V, W, hv, hw, hx, hy, hsep⟩ := R.vertical S n hn
  exact ⟨n, V, W, hv, hw, hx, hy, fun _ ↦ hsep⟩

/-- The Hurewicz selections handle the challenges in single rows, while the
failure of the product selection handles those meeting arbitrarily late rows. -/
private theorem omega_hitting (hx : Hurewicz X) (hy : Hurewicz Y)
    {U : ℕ → ℕ → Set (X × Y)} (hu : IsDescending U) (h : unbounded U) :
    OmegaHitting (R.family U) := by
  intro S hs
  obtain ⟨z, hz⟩ := horizontal hu h S
  choose n V W hv hw hvc hwc hs' using fun i ↦ R.choose_covers (S i) (hs i)
  obtain ⟨f, hf⟩ := hx.exists_bound V hv hvc
  obtain ⟨g, hg⟩ := hy.exists_bound W hw hwc
  let k (i : ℕ) := max (f i) (g i)
  let J := {d : Test | z ∉ U d.1 (depth d) ∨
    ∃ i, d.1 = n i ∧ R.excludes (V i) (W i) (k i) d}
  refine ⟨J, ⟨z, fun p ↦ ?_⟩, fun i ↦ ?_⟩
  · obtain ⟨b, hb⟩ := eventually_atTop.mp ((hf p.1).and (hg p.2))
    filter_upwards [eventually_gt_atTop ((Finset.range b).sup n)] with m hm d hd he
    rcases hd with hd | ⟨i, hi, hsep⟩
    · exact Or.inl (by rw [← he]; exact hd)
    have hbi : b ≤ i := by
      by_contra! hib
      apply hm.not_ge
      rw [← he, hi]
      exact Finset.le_sup (f := n) (Finset.mem_range.mpr hib)
    obtain ⟨⟨j, hj, hj'⟩, l, hl, hl'⟩ := hb i hbi
    exact Or.inr fun hcell ↦ hsep p hcell ⟨j, hj.trans (le_max_left _ _), hj'⟩
      ⟨l, hl.trans (le_max_right _ _), hl'⟩
  by_cases hi : largeRows (S i)
  · refine (hz i hi).mono ?_
    rintro d ⟨hd, hmiss⟩
    exact ⟨hd, Or.inl hmiss⟩
  refine (hs' i hi (k i)).mono ?_
  rintro d ⟨hd, hsep⟩
  exact ⟨hd, Or.inr ⟨i, hsep⟩⟩

/-- Given bounds on all the witness points, find one point which belongs to
a cell at those depths in arbitrarily late rows. -/
private theorem escape {U : ℕ → ℕ → Set (X × Y)} (hu : IsDescending U) (h : unbounded U)
    (hr : ∀ n j, ∃ m, R.A n j ×ˢ R.B n j ⊆ U n m) (g : ℕ → ℕ) :
    ∃ p, {d : Test | R.cell d p ∧ depth d = g d.1}.Infinite := by
  choose m hm using hr
  let f (n : ℕ) := (Finset.range (g n)).sup (m n)
  obtain ⟨p, hp⟩ := h f
  refine ⟨p, fun hfin ↦ ?_⟩
  obtain ⟨b, hb⟩ := (hfin.image Prod.fst).bddAbove
  obtain ⟨n, hn, hpn⟩ := hp (b + 1)
  obtain ⟨d, hd, he, hc⟩ := R.cell_of_misses n (g n) p fun j hj hmem ↦
    hpn (hu.mono n (Finset.le_sup (f := m n) (Finset.mem_range.mpr hj)) (hm n j hmem))
  exact hn.not_gt (Nat.lt_succ_of_le (hb ⟨d, ⟨hc, he.trans (congrArg g hd).symm⟩, hd⟩))

private theorem no_small_hitting {U : ℕ → ℕ → Set (X × Y)} (hu : IsDescending U)
    (h : unbounded U) (hr : ∀ n j, ∃ m, R.A n j ×ˢ R.B n j ⊆ U n m)
    {G : Set (Set Test)} (hs : G ⊆ R.family U)
    (hg : #G < CardinalCharacteristics.boundingNumber) : ¬ Hitting G := by
  intro hh
  choose z hz using fun J : G ↦ hs J.property
  choose f hf using fun (J : G) n ↦ hu.covers n (z J)
  obtain ⟨g, hg'⟩ := CardinalCharacteristics.isEventuallyBounded_of_cardinal_lt
    (F := range f) (mk_range_le.trans_lt hg)
  obtain ⟨p, hp⟩ := R.escape hu h hr g
  obtain ⟨J, hj, hi⟩ := hh _ hp
  let j : G := ⟨J, hj⟩
  obtain ⟨b, hb⟩ := eventually_atTop.mp ((hz j p).and (hg' _ (mem_range_self j)))
  refine hi (((finite_Iio b).biUnion fun n _ ↦ finite_depth n (g n)).subset ?_)
  rintro d ⟨⟨hc, hd⟩, hjd⟩
  refine mem_iUnion₂.mpr ⟨d.1, ?_, rfl, hd.le⟩
  change d.1 < b
  apply lt_of_not_ge
  intro hbd
  obtain ⟨ha, he⟩ := hb d.1 hbd
  exact (ha d hjd rfl).resolve_right (not_not.mpr hc) (hu.mono d.1 (he.trans hd.ge) (hf j d.1))

end Rectangles

/-- Under the two Laver principles, a Lindelöf product of two Hurewicz
spaces is Hurewicz. -/
public theorem product (hp : LaverPrinciples) [LindelofSpace (X × Y)]
    (hx : Hurewicz X) (hy : Hurewicz Y) : Hurewicz (X × Y) := by
  apply hurewicz_of_boundedCovers
  apply boundedCovers_of_descending
  intro U hu
  by_contra h
  have hn : Rectangles.unbounded U := by
    intro f
    by_contra! hf
    exact h ⟨f, fun z ↦ eventually_atTop.mpr (hf z)⟩
  obtain ⟨p, -⟩ := hn id
  have : Nonempty (X × Y) := ⟨p⟩
  obtain ⟨R, hr⟩ := rectangles hu
  obtain ⟨G, hs, hg, hh⟩ := small_hitting hp (R.omega_hitting hx hy hu hn)
  exact R.no_small_hitting hu hn hr hs hg hh

/-- The positive side of TBE-OP-0205 in the Laver model. -/
public theorem op205 (hp : LaverPrinciples) :
    SelectionAndReals.HurewiczConsistentlyProductive := by
  intro X Y hx hy
  exact isHurewiczSpace_iff_hurewicz.mpr (product hp
    (isHurewiczSpace_iff_hurewicz.mp hx) (isHurewiczSpace_iff_hurewicz.mp hy))

end TopologyByExample.OpenProblems.Resolved.LaverProducts
