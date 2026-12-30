/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.TorontoStudyFibres
import Mathlib.Analysis.Real.Cardinality

/-!
# A line of common limits

Given a point `x` of a countable space, isolate all points and add a copy of the real line.
Every nonempty open part of the line requires almost all of each set converging to `x`.
Labelling the line by these sets, with each label occurring densely, gives a symmetric
system of balls. The topology is Fréchet–Urysohn and has a countable network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type}

/-- A discrete copy of `X` and a line of limits for the sets converging to `x`. -/
inductive LimitLine (x : X)
  /-- An isolated point. -/
  | pt (a : X)
  /-- A point on the line. -/
  | line (r : ℝ)

namespace LimitLine

variable {x : X}

instance : Nontrivial (LimitLine x) := ⟨pt x, line 0, by nofun⟩

/-- A set described by its two traces. -/
def parts (A : Set X) (B : Set ℝ) : Set (LimitLine x) :=
  {p | match p with
       | pt a => a ∈ A
       | line r => r ∈ B}

variable [TopologicalSpace X]

instance : TopologicalSpace (LimitLine x) where
  IsOpen U := IsOpen (line ⁻¹' U) ∧
    ∀ r, line r ∈ U → ∀ A, Converges x A → (A \ pt ⁻¹' U).Finite
  isOpen_univ := ⟨isOpen_univ, fun _ _ A _ ↦ by rw [preimage_univ, sdiff_univ]; exact finite_empty⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun r hr A ha ↦ ?_⟩
    rw [preimage_inter, sdiff_inter]
    exact (hu.2 r hr.1 A ha).union (hv.2 r hr.2 A ha)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro r ⟨U, hu, hr⟩ A ha
    exact (hs U hu |>.2 r hr A ha).subset
      (sdiff_subset_sdiff Subset.rfl (preimage_mono (subset_sUnion_of_mem hu)))

/-- Openness requires a relatively open trace on the line. If this trace is nonempty,
the other trace must almost contain every set converging to `x`. -/
theorem isOpen_iff {U : Set (LimitLine x)} :
    IsOpen U ↔ IsOpen (line ⁻¹' U) ∧
      ∀ r, line r ∈ U → ∀ A, Converges x A → (A \ pt ⁻¹' U).Finite :=
  Iff.rfl

/-- The copy of `X` consists of isolated points. -/
theorem isOpen_pt (a : X) : IsOpen ({pt a} : Set (LimitLine x)) := by
  refine ⟨?_, fun _ h ↦ nomatch h⟩
  convert isOpen_empty (X := ℝ) using 1
  exact eq_empty_of_forall_notMem fun _ h ↦ nomatch h

/-- A neighbourhood of `x` on the discrete side suffices for any open trace on the line. -/
theorem isOpen_parts {A : Set X} {B : Set ℝ} (ha : A ∈ 𝓝 x) (hb : IsOpen B) :
    IsOpen (parts A B : Set (LimitLine x)) :=
  ⟨hb, fun _ _ _ h ↦ h _ ha⟩

/-- The line has its ordinary topology. -/
theorem embedding_line : IsEmbedding (line : ℝ → LimitLine x) := by
  refine ⟨⟨TopologicalSpace.ext_iff.mpr fun B ↦ ?_⟩, fun _ _ h ↦ line.inj h⟩
  change IsOpen B ↔ ∃ U : Set (LimitLine x), IsOpen U ∧ line ⁻¹' U = B
  refine ⟨fun hb ↦ ⟨_, isOpen_parts univ_mem hb, rfl⟩, ?_⟩
  rintro ⟨U, hu, rfl⟩
  exact hu.1

/-- Test convergence to a point of the line separately on the two sides. -/
theorem converges_iff {r : ℝ} {S : Set (LimitLine x)} :
    Converges (line r) S ↔ Converges x (pt ⁻¹' S) ∧ Converges r (line ⁻¹' S) := by
  constructor
  · intro h
    constructor
    · intro U hu
      exact (h _ ((isOpen_parts hu isOpen_univ).mem_nhds (show r ∈ univ from trivial))).preimage
        (show Injective (pt : X → LimitLine x) from fun _ _ e ↦ pt.inj e).injOn
    · intro V hv
      obtain ⟨W, hw, ho, hr⟩ := mem_nhds_iff.mp hv
      have h' := (h _ ((isOpen_parts univ_mem ho).mem_nhds hr)).preimage
        (show Injective (line : ℝ → LimitLine x) from fun _ _ e ↦ line.inj e).injOn
      exact h'.subset (sdiff_subset_sdiff Subset.rfl hw)
  · rintro ⟨ha, hb⟩ U hu
    obtain ⟨V, hv, ho, hr⟩ := mem_nhds_iff.mp hu
    have hp := ho.2 r hr _ ha
    have hl := hb _ (ho.1.mem_nhds hr)
    refine ((hp.image (pt : X → LimitLine x)).union (hl.image line)).subset ?_
    rintro (a | t) h
    · exact Or.inl ⟨a, ⟨h.1, fun hv' ↦ h.2 (hv hv')⟩, rfl⟩
    · exact Or.inr ⟨t, ⟨h.1, fun hv' ↦ h.2 (hv hv')⟩, rfl⟩

/-- An injective sequence drawn from a set converging to `x` tends to every point of the line. -/
theorem tendsto_pt {A : Set X} (ha : Converges x A) {u : ℕ → X}
    (hi : Injective u) (hu : ∀ n, u n ∈ A) (r : ℝ) :
    Tendsto (fun n ↦ pt (u n)) atTop (𝓝 (line r : LimitLine x)) := by
  refine tendsto_def.mpr fun U hU ↦ ?_
  obtain ⟨V, hv, ho, hr⟩ := mem_nhds_iff.mp hU
  have ht := ((ho.2 r hr A ha).preimage hi.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at ht
  exact ht.mono fun n hn ↦ hv (by_contra fun h ↦ hn ⟨hu n, h⟩)

/-- At a point of the line, either the real trace accumulates there or some converging
set meets the discrete trace infinitely often. -/
theorem frechet : FrechetUrysohnSpace (LimitLine x) := by
  constructor
  rintro S (a | r) hs
  · obtain ⟨_, h, hm⟩ := mem_closure_iff.mp hs _ (isOpen_pt a) rfl
    exact ⟨fun _ ↦ pt a, fun _ ↦ (mem_singleton_iff.mp h) ▸ hm, tendsto_const_nhds⟩
  by_cases h : r ∈ closure (line ⁻¹' S)
  · obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
    exact ⟨_, hu, (embedding_line.continuous.tendsto r).comp ht⟩
  have hex : ∃ A, Converges x A ∧ (A ∩ pt ⁻¹' S).Infinite := by
    by_contra! hf
    let V : Set (LimitLine x) := parts (pt ⁻¹' S)ᶜ (closure (line ⁻¹' S))ᶜ
    have ho : IsOpen V := by
      refine ⟨isClosed_closure.isOpen_compl, fun _ _ A ha ↦ ?_⟩
      exact (hf A ha).subset fun _ hz ↦ ⟨hz.1, not_not.mp hz.2⟩
    obtain ⟨a | t, hv, ht⟩ := mem_closure_iff.mp hs V ho h
    · exact hv ht
    exact hv (subset_closure ht)
  obtain ⟨A, ha, hi⟩ := hex
  let e := hi.natEmbedding _
  exact ⟨_, fun n ↦ (e n).property.2, tendsto_pt ha
    (Subtype.val_injective.comp e.injective) (fun n ↦ (e n).property.1) r⟩

variable [Countable X]

/-- Singletons on the discrete side and the countable basis of the line form a network. -/
theorem countableNetwork : CountableNetwork (LimitLine x) := by
  refine ⟨_, (countable_range fun a ↦ ({pt a} : Set (LimitLine x))).union
    ((countable_countableBasis ℝ).image (Set.image line)), ?_⟩
  rintro (a | r) U ho hx
  · exact ⟨_, Or.inl (mem_range_self a), rfl, singleton_subset_iff.mpr hx⟩
  obtain ⟨V, hv, hr, hV⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx ho.1
  exact ⟨_, Or.inr (mem_image_of_mem _ hv), mem_image_of_mem _ hr, image_subset_iff.mpr hV⟩

/-- Both the real line and the remaining countable set are σ-compact. -/
theorem sigmaCompact : SigmaCompactSpace (LimitLine x) := by
  let K : Option X → Set (LimitLine x)
    | none => range line
    | some a => {pt a}
  have h : (⋃ i, K i) = univ := by
    apply eq_univ_of_forall
    rintro (a | r)
    · exact mem_iUnion.mpr ⟨some a, rfl⟩
    · exact mem_iUnion.mpr ⟨none, mem_range_self r⟩
  rw [← isSigmaCompact_univ_iff, ← h]
  refine isSigmaCompact_iUnion K ?_
  rintro (_ | a)
  · exact isSigmaCompact_range embedding_line.continuous
  · exact isCompact_singleton.isSigmaCompact

open Cardinal hiding univ

/-- The sets converging to a point in a countable space can label the line so that
every label occurs densely. -/
theorem labels (x : X) :
    ∃ L : ℝ → Set X, (∀ r, Converges x (L r)) ∧ ∀ A, Converges x A → Dense (L ⁻¹' {A}) := by
  let I := {A : Set X | Converges x A}
  let B := {U : countableBasis ℝ // U.val.Nonempty}
  have h : #(B × I) ≤ 𝔠 := by
    have hI : #I ≤ 𝔠 := by
      refine (mk_set_le I).trans ?_
      rw [mk_set, ← two_power_aleph0]
      exact power_le_power_left two_ne_zero mk_le_aleph0
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) hI).trans
      (mul_eq_self aleph0_le_continuum).le
  obtain ⟨f, hi, hf⟩ := TorontoStudy.distinct_choices (fun p : B × I ↦ p.1.val.val) (by
    intro p
    obtain ⟨r, hr⟩ := p.1.property
    obtain ⟨a, b, ⟨ha, hb⟩, ht⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      ((isOpen_of_mem_countableBasis p.1.val.property).mem_nhds hr)
    exact (h.trans_eq (mk_Ioo_real (ha.trans hb)).symm).trans (mk_le_mk_of_subset ht))
  let L : ℝ → I := extend f Prod.snd (fun _ ↦ ⟨∅, fun _ _ ↦ finite_empty.subset sdiff_subset⟩)
  refine ⟨fun r ↦ (L r).val, fun r ↦ (L r).property, fun A ha ↦ ?_⟩
  refine (isBasis_countableBasis ℝ).dense_iff.mpr fun U hu hn ↦ ?_
  let p : B × I := (⟨⟨U, hu⟩, hn⟩, ⟨A, ha⟩)
  exact ⟨f p, hf p, congrArg Subtype.val (show L (f p) = p.2 from hi.extend_apply _ _ _)⟩

/-- The relation at level `n` uses ordinary symmetric balls on the line. Between the
two sides an edge remains if the point belongs to the label and its index is at least `n`. -/
private def balls (L : ℝ → Set X) (i : X → ℕ) (B : ℕ → ℝ → Set ℝ)
    (n : ℕ) : LimitLine x → Set (LimitLine x)
  | pt a => parts {b | a = b} {r | a ∈ L r ∧ n ≤ i a}
  | line r => parts {a | a ∈ L r ∧ n ≤ i a} (B n r)

/-- A dense occurrence of each label forces the full open-set test. -/
theorem symmetrizable : Develop.Symmetrizable (LimitLine x) := by
  obtain ⟨L, hc, hL⟩ := labels x
  obtain ⟨i, hi⟩ := Countable.exists_injective_nat X
  have : Develop.Developable ℝ := Develop.metric
  have : Develop.Semi ℝ := Develop.semi
  obtain ⟨B, hr, hs, ha, hd, ho⟩ := (Develop.symm (X := ℝ)).out
  refine ⟨balls L i B, ?_, ?_, ?_, ?_, ?_⟩
  · rintro n (a | r)
    · exact rfl
    · exact hr n r
  · rintro n (a | r) (b | s) h
    · exact Eq.symm h
    · exact h
    · exact h
    · exact hs n r s h
  · rintro (a | r) m n h (b | s) h'
    · exact h'
    · exact ⟨h'.1, h.trans h'.2⟩
    · exact ⟨h'.1, h.trans h'.2⟩
    · exact ha r h h'
  · rintro (a | r) (b | s) h
    · exact congrArg pt (h 0)
    · exact (Nat.not_succ_le_self _ (h (i a + 1)).2).elim
    · exact (Nat.not_succ_le_self _ (h (i b + 1)).2).elim
    · exact congrArg line (hd r s h)
  intro U
  constructor
  · rintro h (a | r) hx
    · refine ⟨i a + 1, ?_⟩
      rintro (b | s) hb
      · exact (show a = b from hb) ▸ hx
      · exact (Nat.not_succ_le_self _ hb.2).elim
    obtain ⟨n, hn⟩ := (ho _).mp h.1 r hx
    obtain ⟨m, hm⟩ := ((h.2 r hx _ (hc r)).image i).bddAbove
    refine ⟨max n (m + 1), ?_⟩
    rintro (b | s) hb
    · by_contra hn'
      exact (Nat.not_succ_le_self m) (((le_max_right _ _).trans hb.2).trans
        (hm (mem_image_of_mem _ ⟨hb.1, hn'⟩)))
    · exact hn (ha r (le_max_left _ _) hb)
  intro h
  have hv : IsOpen (line ⁻¹' U) := by
    refine (ho _).mpr fun r hr' ↦ ?_
    obtain ⟨n, hn⟩ := h _ hr'
    exact ⟨n, fun _ hs' ↦ hn hs'⟩
  refine ⟨hv, fun r hr' A hA ↦ ?_⟩
  obtain ⟨s, hs', he⟩ := (hL A hA).inter_open_nonempty _ hv ⟨r, hr'⟩
  obtain ⟨n, hn⟩ := h _ hs'
  refine ((finite_Iio n).preimage hi.injOn).subset fun a ha' ↦ ?_
  change i a < n
  refine lt_of_not_ge fun hge ↦ ?_
  exact ha'.2 (hn (show pt a ∈ balls L i B n (line s : LimitLine x) from
    ⟨(show L s = A from he).symm ▸ ha'.1, hge⟩))

end LimitLine

end TopologyByExample.Alpha
