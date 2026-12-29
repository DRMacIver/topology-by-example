/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinApexLayers
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.StarCovering
import Mathlib.Analysis.Real.Cardinality

/-!
# Levels of pairs with two common end points

At each height take a pair of indistinguishable points for every real label.
Selected pairs have an additional isolated point. The isolated points over
zero converge to every pair. There is also a final pair whose neighbourhoods
contain all sufficiently high levels, giving no Lindelöf neighbourhood there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TwinApex

/-- Labels with an isolated point, including zero at every level. -/
abbrev Tags (R : Set ℝ) := {i : ℝ × ℕ // i.1 ∈ insert 0 R}

/-- The final pair is indexed by `none`. -/
inductive Point (R : Set ℝ)
  | tip (i : Tags R)
  | base (i : Option (ℝ × ℕ)) (b : Bool)

open Point

/-- Only the common sequence consists of isolated points. -/
abbrev Sparse := Point ∅

/-- Every pair at a finite level has an isolated point. -/
abbrev Full := Point univ

variable {R : Set ℝ}

instance : Nontrivial (Point R) :=
  ⟨base none true, base none false, by simp⟩

/-- Points of a block have a common label. -/
def label : Point R → Option (ℝ × ℕ)
  | tip i => some i.val
  | base i _ => i

/-- The final pair is at height zero for the purposes of numbering the levels. -/
def height (x : Point R) : ℕ :=
  match label x with
  | none => 0
  | some i => i.2 + 1

/-- The isolated points with real coordinate zero. -/
def spine (n : ℕ) : Point R := tip ⟨(0, n), Or.inl rfl⟩

/-- Each pair sees its whole block and a tail of the common sequence.
The final pair sees all the points in the high levels. -/
def basic (x : Point R) (k : ℕ) : Set (Point R) :=
  match x with
  | tip i => {tip i}
  | base i _ => {y | label y = i ∨ k < height y ∧ (i = none ∨ y ∈ range spine)}

theorem mem_basic (x : Point R) (k : ℕ) : x ∈ basic x k := by
  cases x
  · exact rfl
  · exact Or.inl rfl

private theorem basic_mono {x : Point R} {k m : ℕ} (h : k ≤ m) :
    basic x m ⊆ basic x k := by
  cases x
  · exact subset_rfl
  rintro y (e | ⟨hy, he⟩)
  · exact Or.inl e
  exact Or.inr ⟨h.trans_lt hy, he⟩

instance : TopologicalSpace (Point R) where
  IsOpen U := ∀ x ∈ U, ∃ k, basic x k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono (le_max_left _ _)).trans hm)
      ((basic_mono (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨k, hk⟩ := h U hu x hxu
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_basic (x : Point R) (k : ℕ) : IsOpen (basic x k) := by
  intro y hy
  refine ⟨k, ?_⟩
  cases y with
  | tip i => exact singleton_subset_iff.mpr hy
  | base j b =>
    cases x with
    | tip i => cases hy
    | base i a =>
      rcases hy with e | ⟨h, hi | ⟨n, he⟩⟩
      · obtain rfl : j = i := e
        exact subset_rfl
      · rintro z (hz | ⟨hz, -⟩)
        · have he : height z = height (base j b : Point R) := by
            unfold height
            rw [hz, label]
          exact Or.inr ⟨he.symm ▸ h, Or.inl hi⟩
        exact Or.inr ⟨hz, Or.inl hi⟩
      · cases he

theorem basic_mem_nhds (x : Point R) (k : ℕ) : basic x k ∈ 𝓝 x :=
  (isOpen_basic x k).mem_nhds (mem_basic x k)

theorem hasBasis_nhds (x : Point R) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨k, _, h⟩ ↦ mem_of_superset (basic_mem_nhds x k) h⟩⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨k, hk⟩ := ho x hx
  exact ⟨k, trivial, hk.trans hv⟩

instance : FirstCountableTopology (Point R) :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

theorem isOpen_tip (i : Tags R) : IsOpen ({tip i} : Set (Point R)) :=
  isOpen_basic (tip i) 0

theorem specializes_base (b : Bool) (x : Point R) : x ⤳ base (label x) b := by
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨k, hk⟩ := ho _ hx
  exact hk (Or.inl rfl)

/-- Every point has a specialization different from itself. -/
theorem limitPointCompact : ∀ S : Set (Point R), S.Infinite → ∃ z, AccPt z (𝓟 S) := by
  intro S hs
  obtain ⟨x, hx⟩ := hs.nonempty
  have ha : ∃ b : Bool, x ≠ base (label x) b := by
    cases x with
    | tip i => exact ⟨false, by simp⟩
    | base i b => exact ⟨!b, by cases b <;> simp [label]⟩
  obtain ⟨b, hb⟩ := ha
  refine ⟨base (label x) b, accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  exact ⟨x, ⟨specializes_iff_pure.mp (specializes_base b x) hu, hx⟩, hb⟩

private theorem spine_mem_basic (i : Option (ℝ × ℕ)) (b : Bool) {k m : ℕ} (hm : k ≤ m) :
    spine m ∈ basic (base i b : Point R) k :=
  Or.inr ⟨Nat.lt_succ_of_le hm, Or.inr (mem_range_self _)⟩

theorem tendsto_spine (i : Option (ℝ × ℕ)) (b : Bool) :
    Tendsto spine atTop (𝓝 (base i b : Point R)) := by
  apply (hasBasis_nhds _).tendsto_right_iff.mpr
  intro k _
  exact (eventually_ge_atTop k).mono fun _ hm ↦ spine_mem_basic _ _ hm

instance : StronglyConnectedSpace (Point R) where
  apply_eq_apply f x y := by
    have h (i : Option (ℝ × ℕ)) :
        Tendsto (f ∘ spine) atTop (𝓝 (f (base i false))) :=
      (f.continuous.tendsto _).comp (tendsto_spine i false)
    exact ((specializes_base false x).map f.continuous).eq.trans
      ((tendsto_nhds_unique (h _) (h _)).trans
        ((specializes_base false y).map f.continuous).eq.symm)

theorem dense_tips : Dense (range (tip : Tags R → Point R)) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  obtain ⟨k, hk⟩ := ho _ hx
  cases x with
  | tip i => exact ⟨tip i, hx, mem_range_self _⟩
  | base i b => exact ⟨spine k, hk (spine_mem_basic i b le_rfl), mem_range_self _⟩

theorem denseIsolatedPoints : DenseIsolatedPoints (Point R) :=
  dense_tips.mono (range_subset_iff.mpr fun i ↦ isOpen_tip i)

private theorem full_star {U : Set (Set (Point R))} (ho : ∀ V ∈ U, IsOpen V)
    (hu : ⋃₀ U = Set.univ) {S : Set (Point R)} (k : ℕ) (h : ∀ m ≥ k, spine m ∈ S) :
    StarCover.star S U = Set.univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp
    (show base (label x) false ∈ ⋃₀ U by rw [hu]; exact mem_univ _)
  obtain ⟨n, hn⟩ := ho V hv _ hx
  exact StarCover.mem_star.mpr ⟨V, hv, hn (Or.inl rfl), spine (max k n),
    h _ (le_max_left _ _), hn (spine_mem_basic _ _ (le_max_right _ _))⟩

/-- The common sequence has full star for every open cover. -/
theorem stronglyStarLindelof : StarCover.StronglyStarLindelof (Point R) := by
  intro U ho hu
  exact ⟨range spine, countable_range _, full_star ho hu 0 fun _ _ ↦ mem_range_self _⟩

/-- A member containing an end point has full star. -/
theorem starCompact : StarCover.StarCompact (Point R) := by
  intro U ho hu
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp
    (show base none false ∈ ⋃₀ U by rw [hu]; exact mem_univ _)
  obtain ⟨k, hk⟩ := ho V hv _ hx
  refine ⟨{V}, singleton_subset_iff.mpr hv, finite_singleton _, ?_⟩
  rw [sUnion_singleton]
  exact full_star ho hu k fun _ hm ↦ hk (spine_mem_basic _ _ hm)

private theorem finite_block (i : Option (ℝ × ℕ)) :
    {x : Point R | label x = i}.Finite := by
  let T := {x : Point R | label x = i ∧ x ∈ range tip}
  have ht : T.Subsingleton := by
    rintro _ ⟨hx, a, rfl⟩ _ ⟨hy, b, rfl⟩
    exact congrArg tip (Subtype.ext (Option.some.inj (hx.trans hy.symm)))
  apply ((finite_range (base i : Bool → Point R)).union ht.finite).subset
  rintro (a | ⟨j, b⟩) h
  · exact Or.inr ⟨h, mem_range_self _⟩
  obtain rfl : j = i := h
  exact Or.inl (mem_range_self _)

private theorem near (x : Point R) (k : ℕ) :
    {y | label y = label x ∨ k < height y} ∈ 𝓝 x := by
  apply mem_of_superset (basic_mem_nhds x k)
  cases x with
  | tip i => exact singleton_subset_iff.mpr (Or.inl rfl)
  | base i b => exact fun _ hy ↦ hy.imp_right And.left

instance : CountablyMetacompactSpace (Point R) :=
  (finite_block_levels label height finite_block near).1

instance : SigmaLocallyFiniteNetwork (Point R) :=
  (finite_block_levels label height finite_block near).2.1

instance : SigmaDiscreteSpace (Point R) :=
  (finite_block_levels label height finite_block near).2.2.1

/-- Every neighbourhood of either end point contains an entire uncountable level. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace (Point R) := by
  intro h
  obtain ⟨U, hu, hl⟩ := h.out (base none false)
  obtain ⟨k, _, hk⟩ := (hasBasis_nhds _).mem_iff.mp hu
  let f (r : ℝ) : Point R := base (some (r, k)) false
  have hf : Function.Injective f := by
    intro r s he
    exact congrArg Prod.fst (Option.some.inj (base.inj he).1)
  have hc := (finite_block_levels label height finite_block near).2.2.2 U hl
  apply not_countable_univ (α := ℝ)
  apply (hc.preimage hf).mono
  intro r _
  exact hk (show f r ∈ basic (base none false) k from
    Or.inr ⟨Nat.lt_succ_self k, Or.inl rfl⟩)

instance : SeparableSpace Sparse := by
  have hc : Countable (Tags ∅) := by
    refine Function.Injective.countable (f := fun i : Tags ∅ ↦ i.val.2) ?_
    rintro ⟨⟨r, n⟩, hr⟩ ⟨⟨s, m⟩, hs⟩ he
    simp only [mem_insert_iff, notMem_empty, or_false] at hr hs
    exact Subtype.ext (Prod.ext (hr.trans hs.symm) he)
  exact ⟨_, countable_range _, dense_tips⟩

theorem smallDensity : Cardinals.density Full ≤ 𝔠 := by
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr
    ⟨_, dense_tips, mk_range_le.trans ?_⟩
  apply (mk_le_of_injective (Subtype.val_injective (p := fun i : ℝ × ℕ ↦
    i.1 ∈ insert (0 : ℝ) Set.univ))).trans
  rw [mk_prod, mk_real, mk_nat, lift_id, lift_id, continuum_mul_aleph0]

/-- With all the tips present, the uncountable level contains an uncountable family
of open singletons. -/
theorem not_locallyCCC : ¬ LocallyCCCSpace Full := by
  intro h
  obtain ⟨U, hu, hc⟩ := h.out (base none false)
  obtain ⟨k, _, hk⟩ := (hasBasis_nhds _).mem_iff.mp hu
  let t (r : ℝ) : Tags univ := ⟨(r, k), Or.inr (mem_univ _)⟩
  let P (r : ℝ) : Set U := Subtype.val ⁻¹' {tip (t r)}
  have hn (r : ℝ) : (P r).Nonempty :=
    ⟨⟨tip (t r), hk (Or.inr ⟨Nat.lt_succ_self k, Or.inl rfl⟩)⟩, rfl⟩
  have he {r s : ℝ} {x : U} (hr : x ∈ P r) (hs : x ∈ P s) : r = s :=
    congrArg (fun i : Tags univ ↦ i.val.1)
      (tip.inj ((show x.val = tip (t r) from hr).symm.trans hs))
  have hi : Function.Injective P := by
    intro r s hrs
    obtain ⟨x, hx⟩ := hn r
    exact he hx (hrs ▸ hx)
  have hd : (range P).PairwiseDisjoint id := by
    rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
    exact disjoint_left.mpr fun _ hr hs ↦ hne (congrArg P (he hr hs))
  have hp := hc (range P) (forall_mem_range.mpr fun r ↦
    ⟨(isOpen_tip _).preimage continuous_subtypeVal, hn r⟩) hd
  exact not_countable_univ (α := ℝ) (by simpa only [preimage_range] using hp.preimage hi)

end TopologyByExample.TwinApex
