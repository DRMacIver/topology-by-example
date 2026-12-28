/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.CpJapaneseRoots
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import TopologyByExample.Spaces.ConcentricCircles
import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic

/-!
# An Eberlein compactum that fails to be Japanese at one point

Take a countable power of the Alexandroff duplicate of Cantor space. Keep
the points with at least one outer coordinate and compactify by one point.
Compact sets away from this point are covered by finitely many cylinders
specifying an outer value. Evgenii Pavlov's finite support lemma from `CpJapaneseRoots` lets us choose one outer value
for each coordinate so that truncations of the chosen sequence contradict closure
preservation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Resolved.ProfileJapanese

open AlexandroffDuplicate

private abbrev Bits := ℕ → Bool
private abbrev D := AlexandroffDuplicate Bits
private abbrev T := ℕ → D

private def cyl (i : ℕ × Bits) : Set T := {x | x i.1 = outer i.2}

private theorem cyl_clopen (i : ℕ × Bits) : IsClopen (cyl i) :=
  (isClopen_singleton_outer i.2).preimage (continuous_apply i.1)

private def Y : Set T := ⋃ i, cyl i

private theorem y_open : IsOpen Y := isOpen_iUnion fun i ↦ (cyl_clopen i).isOpen

private local instance : LocallyCompactSpace Y := y_open.locallyCompactSpace

private abbrev X := OnePoint Y

private def cell (i : ℕ × Bits) : Set Y := Subtype.val ⁻¹' cyl i

private theorem cell_mem (x : Y) : ∃ i, x ∈ cell i := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x.val ∈ ⋃ i, cyl i from x.property)
  exact ⟨i, hi⟩

private theorem cell_clopen (i : ℕ × Bits) : IsClopen (cell i) :=
  (cyl_clopen i).preimage continuous_subtypeVal

private theorem cell_compact (i : ℕ × Bits) : IsCompact (cell i) := by
  rw [IsEmbedding.subtypeVal.isCompact_iff, cell, image_preimage_eq_inter_range,
    Subtype.range_coe, inter_eq_left.mpr (show cyl i ⊆ Y from subset_iUnion _ _)]
  exact (cyl_clopen i).isClosed.isCompact

private abbrev Test := ℕ × Option (ℕ × ℕ)

private def digit : Option (ℕ × ℕ) → Set Y
  | none => univ
  | Option.some (j, k) => {x | (AlexandroffDuplicate.fst (x.val j)) k = true}

private theorem digit_clopen : ∀ t, IsClopen (digit t)
  | none => isClopen_univ
  | Option.some (j, k) =>
    (show IsClopen ({true} : Set Bool) from ⟨isClosed_singleton, isOpen_discrete _⟩).preimage
      ((continuous_apply k).comp
        (AlexandroffDuplicate.continuous_fst.comp
          ((continuous_apply j).comp continuous_subtypeVal)))

private def basic (t : Test) (b : Bits) : Set X :=
  (↑) '' (cell (t.1, b) ∩ digit t.2)

private theorem basic_clopen (t : Test) (b : Bits) : IsClopen (basic t b) := by
  have h := (cell_clopen (t.1, b)).inter (digit_clopen t.2)
  exact ⟨(((cell_compact (t.1, b)).inter_right (digit_clopen t.2).isClosed).image
    continuous_coe).isClosed, isOpen_image_coe.mpr h.isOpen⟩

private theorem basic_mem (x : Y) (t : Test) (b : Bits) :
    (x : X) ∈ basic t b ↔ x.val t.1 = outer b ∧ x ∈ digit t.2 :=
  coe_injective.mem_set_image

private theorem basic_unique (z : X) (t : Test) {a b : Bits}
    (ha : z ∈ basic t a) (hb : z ∈ basic t b) : a = b := by
  cases z using OnePoint.rec with
  | infty => exact (infty_notMem_image_coe ha).elim
  | coe x =>
    exact outer_inj.mp (((basic_mem x _ _).mp ha).1.symm.trans ((basic_mem x _ _).mp hb).1)

private theorem basic_exists (x : Y) : ∃ t b, (x : X) ∈ basic t b := by
  obtain ⟨⟨n, b⟩, h⟩ := cell_mem x
  exact ⟨(n, none), b, (basic_mem _ _ _).mpr ⟨h, mem_univ _⟩⟩

private theorem separate (z w : X) (h : ∀ t b, z ∈ basic t b ↔ w ∈ basic t b) : z = w := by
  cases z using OnePoint.rec with
  | infty =>
    cases w using OnePoint.rec with
    | infty => rfl
    | coe y =>
      obtain ⟨t, b, hb⟩ := basic_exists y
      exact (infty_notMem_image_coe ((h t b).mpr hb)).elim
  | coe x =>
    obtain ⟨⟨n, b⟩, hx⟩ := cell_mem x
    cases w using OnePoint.rec with
    | infty =>
      obtain ⟨t, b, hb⟩ := basic_exists x
      exact (infty_notMem_image_coe ((h t b).mp hb)).elim
    | coe y =>
      have he (j : ℕ) (c : Bits) : x.val j = outer c ↔ y.val j = outer c := by
        simpa only [basic_mem, digit, mem_univ, and_true] using h (j, none) c
      have hx' : x.val n = outer b := hx
      have hy' := (he n b).mp hx'
      have hf (j : ℕ) : AlexandroffDuplicate.fst (x.val j) =
          AlexandroffDuplicate.fst (y.val j) := by
        funext k
        apply Bool.eq_iff_iff.mpr
        simpa only [basic_mem, digit, hx', hy', true_and, mem_ofPred_eq] using
          h (n, Option.some (j, k)) b
      refine congrArg OnePoint.some (Subtype.ext (funext fun j ↦ ?_))
      have eq (x y : D) (ht : ∀ a, x = outer a ↔ y = outer a)
          (h' : AlexandroffDuplicate.fst x = AlexandroffDuplicate.fst y) : x = y := by
        induction x using AlexandroffDuplicate.induction with
        | outer a => exact ((ht a).mp rfl).symm
        | inner a =>
          induction y using AlexandroffDuplicate.induction with
          | outer a' => exact (inner_ne_outer _ _ ((ht a').mpr rfl)).elim
          | inner a' => exact congrArg AlexandroffDuplicate.inner h'
      exact eq _ _ (he j) (hf j)

private theorem eberlein : EberleinCompactSpace X := by
  classical
  obtain ⟨code, hc⟩ := exists_injective_nat Test
  let w (i : Test × Bits) := (1 : ℝ) / (code i.1 + 1)
  let f (x : X) (i : Test × Bits) := (basic i.1 i.2).indicator (fun _ ↦ w i) x
  have hw (i) : 0 < w i := by unfold w; positivity
  have hf : Continuous f :=
    continuous_pi fun i ↦ (basic_clopen i.1 i.2).continuous_indicator continuous_const
  have hm (x : X) (i : Test × Bits) : f x i ≠ 0 ↔ x ∈ basic i.1 i.2 := by
    by_cases h : x ∈ basic i.1 i.2 <;> simp [f, h, (hw i).ne']
  refine ⟨inferInstance, inferInstance, Test × Bits, f, (hf.isClosedEmbedding ?_).isEmbedding, ?_⟩
  · intro z w he
    exact separate z w fun t b ↦
      (hm z (t, b)).symm.trans (he.symm ▸ hm w (t, b))
  intro x ε hε
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  have hn (i : Test × Bits) (h : ε ≤ |f x i|) : x ∈ basic i.1 i.2 :=
    (hm x i).mp (abs_pos.mp (hε.trans_le h))
  refine Set.Finite.of_finite_image (f := fun i : Test × Bits ↦ code i.1)
    ((finite_le_nat N).subset ?_) ?_
  · rintro _ ⟨i, hi, rfl⟩
    change ε ≤ |f x i| at hi
    rw [show f x i = w i from indicator_of_mem (hn i hi) _, abs_of_pos (hw i)] at hi
    exact le_of_not_gt fun hgt ↦ hN.not_ge (hi.trans
      (one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hgt.le)))
  rintro ⟨t, a⟩ ha ⟨u, b⟩ hb he
  have := hc he
  change t = u at this
  subst u
  exact Prod.ext rfl (basic_unique x t (hn _ ha) (hn _ hb))

private theorem large : Uncountable Bits := by
  constructor
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Bits
  obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
  have := congrFun hn n
  simp at this

private theorem avoid {A : Type} [Uncountable A] (S : ℕ → A → Finset A) :
    ∃ a : ℕ → A, ∀ n m, n < m → a n ∉ S m (a m) := by
  classical
  let : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  have hn : ¬ SeparableSpace A := by
    intro h
    obtain ⟨D, hc, hd⟩ := exists_countable_dense A
    exact not_countable_univ (α := A) (hc.mono fun x _ ↦
      closure_minimal subset_rfl (isClosed_discrete D) (hd x))
  obtain ⟨R, a, -, ha, hp⟩ := CpJapanese.petals hn (fun n b ↦ insert b (S n b))
  exact ⟨a, fun n m hnm h ↦ ha n (subset_closure (hp n m hnm (a n)
    (Finset.mem_insert_self _ _) (Finset.mem_insert_of_mem h)))⟩

private theorem capture {U : Set X} (ho : IsOpen U) (hp : ∞ ∈ U) :
    ∃ F : Finset Bits, ∀ x : Y, (x : X) ∉ U → ∃ n b, b ∈ F ∧ x.val n = outer b := by
  classical
  have hc := ((isOpen_iff_of_mem' hp).mp ho).1
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover cell (fun i ↦ (cell_clopen i).isOpen)
    (fun y _ ↦ mem_iUnion.mpr (cell_mem y))
  refine ⟨t.image Prod.snd, fun y hy ↦ ?_⟩
  obtain ⟨⟨n, b⟩, h, hm⟩ := mem_iUnion₂.mp (ht hy)
  exact ⟨n, b, Finset.mem_image.mpr ⟨(n, b), h, rfl⟩, hm⟩

private theorem large_character : Cardinal.aleph0 <
    topCharacterAt X (∞ : X) := by
  rw [← not_le, Solutions.TbeOp4634.topCharacterAt_le_aleph0_iff]
  intro h
  obtain ⟨U, ho, hu⟩ := (nhds_basis_opens (∞ : X)).exists_antitone_subbasis
  choose S hs using fun n ↦ capture (ho n).2 (ho n).1
  have : Uncountable Bits := large
  apply not_countable_univ (α := Bits)
  refine (countable_iUnion (fun n ↦ (S n).countable_toSet)).mono ?_
  intro b _
  let x : Y := ⟨fun _ ↦ outer b, mem_iUnion.mpr ⟨(0, b), rfl⟩⟩
  have hx : (∞ : X) ∈ ({(x : X)} : Set X)ᶜ := infty_ne_coe x
  obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds hx)
  obtain ⟨k, c, hc, he⟩ := hs n x fun h ↦ hn h rfl
  exact mem_iUnion.mpr ⟨n, (show b = c from outer_inj.mp he).symm ▸ hc⟩

private theorem not_japanese : ¬ QagtPartQ2.IsJapaneseSpace X := by
  intro h
  obtain ⟨ι, B, hcp, hB, hbase⟩ := h ∞
  have pick (n : ℕ) (b : Bits) : ∃ i, B i ⊆ (basic (n, none) b)ᶜ :=
    hbase _ (basic_clopen _ _).isClosed.isOpen_compl infty_notMem_image_coe
  choose i hi using pick
  choose S hs using fun n b ↦ capture (hB (i n b)).1 (hB (i n b)).2
  have : Uncountable Bits := large
  obtain ⟨a, ha⟩ := avoid S
  let x : Y := ⟨fun n ↦ outer (a n), mem_iUnion.mpr ⟨(0, a 0), rfl⟩⟩
  let y (m : ℕ) : Y := ⟨fun n ↦
    if n < m + 1 then outer (a n) else AlexandroffDuplicate.inner (a n),
    mem_iUnion.mpr ⟨(0, a 0), ite_eq_left (Nat.zero_lt_succ _)⟩⟩
  have ht : Tendsto y atTop (𝓝 x) := by
    apply IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr
    refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop n] with m hm
    exact (ite_eq_left (Nat.lt_succ_of_le hm)).symm
  have hy (m) : (y m : X) ∈ B (i (m + 1) (a (m + 1))) := by
    by_contra hn
    obtain ⟨n, b, hb, he⟩ := hs (m + 1) (a (m + 1)) (y m) hn
    change (if n < m + 1 then outer (a n) else AlexandroffDuplicate.inner (a n)) = outer b at he
    split_ifs at he with h
    · obtain rfl : a n = b := outer_inj.mp he
      exact ha n (m + 1) h hb
    exact inner_ne_outer _ _ he
  let J := range fun m ↦ i m (a m)
  have hx : (x : X) ∈ closure (⋃ j ∈ J, B j) :=
    mem_closure_of_tendsto ((OnePoint.continuous_coe.tendsto x).comp ht)
      (Eventually.of_forall fun m ↦ mem_iUnion₂.mpr ⟨_, mem_range_self (m + 1), hy m⟩)
  rw [hcp J] at hx
  obtain ⟨j, ⟨n, rfl⟩, h⟩ := mem_iUnion₂.mp hx
  exact closure_minimal (hi n (a n)) (basic_clopen _ _).isOpen.isClosed_compl h
    ((basic_mem x _ _).mpr ⟨rfl, mem_univ _⟩)

/-- An Eberlein compactum with a unique point of uncountable character need not be Japanese. -/
public theorem op3449 : ¬ QagtPartQ2.TkachukEberleinUniqueUncountableCharIsJapanese := by
  intro h
  apply not_japanese
  apply h X inferInstance inferInstance eberlein
  refine ⟨∞, large_character, ?_⟩
  intro y hy
  cases y using OnePoint.rec with
  | infty => rfl
  | coe y =>
    refine absurd ?_ (not_le.mpr hy)
    rw [Solutions.TbeOp4634.topCharacterAt_le_aleph0_iff, nhds_coe_eq]
    infer_instance

assert_standard_axioms op3449

end TopologyByExample.OpenProblems.Resolved.ProfileJapanese
