/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledLevels
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.StarCovering
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Order.Interval.Set.Infinite

/-!
# Staircase rows

Give each row of a grid the upper topology on the natural numbers. Add a pair
of points for each sequence of rows, approached along higher and higher tails
of the successive rows. Singletons at each fixed height form a locally finite
family, while nonempty open sets in infinitely many distinct rows never do.
A pair attached to each individual row joins it to a common sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.StaircaseRows

/-- There is one label for each row and one for each sequence of rows. -/
inductive Label
  | row (r : ℝ)
  | stairs (s : ℕ → ℝ)

/-- A grid and one pair of points for each label. -/
inductive Space
  | grid (r : ℝ) (n : ℕ)
  | base (l : Label) (b : Bool)

open Space Label

instance : Nontrivial Space := ⟨grid 0 0, grid 0 1, by simp⟩

/-- Grid points share the label of their row. -/
def label : Space → Label
  | grid r _ => row r
  | base l _ => l

/-- The two points of a pair have distinct heights below the grid. -/
def height : Space → ℕ
  | grid _ n => n + 2
  | base _ false => 0
  | base _ true => 1

/-- An individual row uses only the common sequence as an extra approach. -/
def incident : Label → ℕ → ℝ
  | row _ => fun _ ↦ 0
  | stairs s => s

/-- A tail of a row of the grid. -/
def tail (r : ℝ) (n : ℕ) : Set Space := {x | ∃ m ≥ n, x = grid r m}

/-- A basic neighbourhood of a pair. -/
def block (l : Label) (k : ℕ) : Set Space :=
  {x | label x = l ∨ x ∈ tail 0 k ∨ ∃ i ≥ k, x ∈ tail (incident l i) i}

/-- Grid points have a least neighbourhood, and pairs use decreasing blocks. -/
def basic : Space → ℕ → Set Space
  | grid r n, _ => tail r n
  | base l _, k => block l k

theorem mem_tail (r : ℝ) (n : ℕ) : grid r n ∈ tail r n := ⟨n, le_rfl, rfl⟩

theorem mem_basic (x : Space) (k : ℕ) : x ∈ basic x k := by
  cases x with
  | grid r n => exact mem_tail r n
  | base _ _ => exact Or.inl rfl

theorem tail_antitone (r : ℝ) : Antitone (tail r) := by
  rintro k m h _ ⟨n, hn, rfl⟩
  exact ⟨n, h.trans hn, rfl⟩

private theorem basic_mono {x : Space} {k m : ℕ} (h : k ≤ m) : basic x m ⊆ basic x k := by
  cases x with
  | grid _ _ => exact subset_rfl
  | base l _ =>
    rintro y (e | hy | ⟨i, hi, hy⟩)
    · exact Or.inl e
    · exact Or.inr (Or.inl (tail_antitone _ h hy))
    exact Or.inr (Or.inr ⟨i, h.trans hi, hy⟩)

instance : TopologicalSpace Space where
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

theorem isOpen_tail (r : ℝ) (n : ℕ) : IsOpen (tail r n) := by
  rintro _ ⟨m, hm, rfl⟩
  exact ⟨0, tail_antitone _ hm⟩

theorem isOpen_block (l : Label) (k : ℕ) : IsOpen (block l k) := by
  rintro y (hy | ⟨m, hm, rfl⟩ | ⟨i, hi, m, hm, rfl⟩)
  · cases y with
    | grid r n =>
      refine ⟨0, ?_⟩
      rintro _ ⟨j, _, rfl⟩
      exact Or.inl hy
    | base j _ =>
      obtain rfl : j = l := hy
      exact ⟨k, subset_rfl⟩
  · exact ⟨0, fun _ h ↦ Or.inr (Or.inl (tail_antitone _ hm h))⟩
  exact ⟨0, fun _ h ↦ Or.inr (Or.inr ⟨i, hi, tail_antitone _ hm h⟩)⟩

theorem isOpen_basic (x : Space) (k : ℕ) : IsOpen (basic x k) := by
  cases x with
  | grid r n => exact isOpen_tail r n
  | base l _ => exact isOpen_block l k

theorem basic_mem_nhds (x : Space) (k : ℕ) : basic x k ∈ 𝓝 x :=
  (isOpen_basic x k).mem_nhds (mem_basic x k)

theorem hasBasis_nhds (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨k, _, h⟩ ↦ mem_of_superset (basic_mem_nhds x k) h⟩⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨k, hk⟩ := ho _ hx
  exact ⟨k, trivial, hk.trans hv⟩

instance : FirstCountableTopology Space :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

theorem tail_subset_of_mem {U : Set Space} (ho : IsOpen U) {r : ℝ} {n : ℕ}
    (hx : grid r n ∈ U) : tail r n ⊆ U := by
  obtain ⟨_, h⟩ := ho _ hx
  exact h

theorem isCompact_tail (r : ℝ) (n : ℕ) : IsCompact (tail r n) := by
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc (mem_tail r n))
  exact ⟨{a}, fun _ h ↦ mem_iUnion₂.mpr ⟨a, Finset.mem_singleton_self _,
    tail_subset_of_mem (ho a) ha h⟩⟩

/-- Once the pair is covered only finitely many additional tails are needed. -/
theorem isCompact_block (l : Label) (k : ℕ) : IsCompact (block l k) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc (show base l false ∈ block l k from Or.inl rfl))
  obtain ⟨m, hm⟩ := ho a _ ha
  let T := tail 0 k ∪ ⋃ i ∈ Ico k m, tail (incident l i) i
  have ht : IsCompact T :=
    (isCompact_tail _ _).union ((finite_Ico _ _).isCompact_biUnion fun i _ ↦ isCompact_tail _ _)
  have hs : T ⊆ block l k := by
    rintro x (hx | hx)
    · exact Or.inr (Or.inl hx)
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp hx
    exact Or.inr (Or.inr ⟨i, hi.1, hy⟩)
  obtain ⟨t, h⟩ := ht.elim_finite_subcover U ho (hs.trans hc)
  refine ⟨insert a t, fun x hx ↦ ?_⟩
  have he : x ∈ block l m ∨ x ∈ T := by
    rcases hx with e | h' | ⟨i, hi, hy⟩
    · exact Or.inl (Or.inl e)
    · exact Or.inr (Or.inl h')
    rcases lt_or_ge i m with h' | h'
    · exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨i, ⟨hi, h'⟩, hy⟩))
    exact Or.inl (Or.inr (Or.inr ⟨i, h', hy⟩))
  rcases he with he | he
  · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self _ _, hm he⟩
  obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp (h he)
  exact mem_iUnion₂.mpr ⟨b, Finset.mem_insert_of_mem hb, hxb⟩

theorem isCompact_basic (x : Space) (k : ℕ) : IsCompact (basic x k) := by
  cases x with
  | grid r n => exact isCompact_tail r n
  | base l _ => exact isCompact_block l k

instance : PrespectralSpace Space where
  isTopologicalBasis := isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hu ↦ by
    obtain ⟨k, hk⟩ := hu x hx
    exact ⟨_, ⟨isOpen_basic x k, isCompact_basic x k⟩, mem_basic x k, hk⟩

theorem countable_tail (r : ℝ) (n : ℕ) : (tail r n).Countable := by
  apply (countable_range (grid r)).mono
  rintro _ ⟨m, _, rfl⟩
  exact mem_range_self m

private theorem countable_label (l : Label) : {x | label x = l}.Countable := by
  let r : ℝ := match l with
    | row t => t
    | stairs _ => 0
  apply ((countable_range (base l)).union (countable_range (grid r))).mono
  rintro (⟨t, n⟩ | ⟨j, b⟩) h
  · obtain rfl : row t = l := h
    exact Or.inr ⟨n, rfl⟩
  obtain rfl : j = l := h
  exact Or.inl (mem_range_self b)

theorem countable_block (l : Label) (k : ℕ) : (block l k).Countable := by
  have hc := countable_iUnion fun i ↦ countable_tail (incident l i) i
  apply ((countable_label l).union ((countable_tail 0 k).union hc)).mono
  rintro y (hy | hy | ⟨i, _, hi⟩)
  · exact Or.inl hy
  · exact Or.inr (Or.inl hy)
  exact Or.inr (Or.inr (mem_iUnion.mpr ⟨i, hi⟩))

instance : LocallyCountableSpace Space where
  out x := by
    refine ⟨_, basic_mem_nhds x 0, ?_⟩
    cases x with
    | grid r n => exact countable_tail r n
    | base l _ => exact countable_block l 0

theorem specializes_base (b : Bool) (x : Space) : x ⤳ base (label x) b := by
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨k, hk⟩ := ho _ hx
  exact hk (Or.inl rfl)

/-- Each point has a distinct specialization in its pair. -/
theorem limitPointCompact : ∀ S : Set Space, S.Infinite → ∃ z, AccPt z (𝓟 S) := by
  intro S hs
  obtain ⟨x, hx⟩ := hs.nonempty
  have ha : ∃ b : Bool, x ≠ base (label x) b := by
    cases x with
    | grid _ _ => exact ⟨false, by simp⟩
    | base l b => exact ⟨!b, by cases b <;> simp [label]⟩
  obtain ⟨b, hb⟩ := ha
  refine ⟨base (label x) b, accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  exact ⟨x, ⟨specializes_iff_pure.mp (specializes_base b x) hu, hx⟩, hb⟩

theorem tendsto_zero_row (l : Label) (b : Bool) :
    Tendsto (grid 0) atTop (𝓝 (base l b)) := by
  apply (hasBasis_nhds _).tendsto_right_iff.mpr
  intro k _
  exact (eventually_ge_atTop k).mono fun n hn ↦ Or.inr (Or.inl ⟨n, hn, rfl⟩)

instance : StronglyConnectedSpace Space where
  apply_eq_apply f x y := by
    have h (l : Label) : Tendsto (f ∘ grid 0) atTop (𝓝 (f (base l false))) :=
      (f.continuous.tendsto _).comp (tendsto_zero_row l false)
    exact ((specializes_base false x).map f.continuous).eq.trans
      ((tendsto_nhds_unique (h _) (h _)).trans
        ((specializes_base false y).map f.continuous).eq.symm)

theorem dense_grid : Dense (range fun i : ℝ × ℕ ↦ grid i.1 i.2) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  cases x with
  | grid r n => exact ⟨_, hx, (r, n), rfl⟩
  | base l b =>
    obtain ⟨k, hk⟩ := ho _ hx
    exact ⟨grid 0 k, hk (Or.inr (Or.inl (mem_tail _ _))), (0, k), rfl⟩

theorem smallDensity : Cardinals.density Space ≤ 𝔠 := by
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr
    ⟨_, dense_grid, mk_range_le.trans ?_⟩
  rw [mk_prod, mk_real, mk_nat, lift_id, lift_id, continuum_mul_aleph0]

theorem not_denseIsolatedPoints : ¬ DenseIsolatedPoints Space := by
  intro h
  obtain ⟨_, ⟨n, _, rfl⟩, ho⟩ :=
    dense_iff_inter_open.mp h _ (isOpen_tail 0 0) ⟨_, mem_tail _ _⟩
  have he : grid 0 (n + 1) = grid 0 n :=
    tail_subset_of_mem ho (mem_singleton _) ⟨_, n.le_succ, rfl⟩
  exact Nat.succ_ne_self n (grid.inj he).2

private theorem full_star {U : Set (Set Space)} (ho : ∀ V ∈ U, IsOpen V)
    (hu : ⋃₀ U = Set.univ) {S : Set Space} (h : range (grid 0) ⊆ S) :
    StarCover.star S U = Set.univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp
    (show base (label x) false ∈ ⋃₀ U by rw [hu]; exact mem_univ _)
  obtain ⟨k, hk⟩ := ho V hv _ hx
  exact StarCover.mem_star.mpr ⟨V, hv, hk (Or.inl rfl), grid 0 k, h (mem_range_self _),
    hk (Or.inr (Or.inl (mem_tail _ _)))⟩

/-- The common row has full star in every cover. -/
theorem stronglyStarLindelof : StarCover.StronglyStarLindelof Space := by
  intro U ho hu
  exact ⟨range (grid 0), countable_range _, full_star ho hu subset_rfl⟩

/-- One cover member containing the common row has full star. -/
theorem starCompact : StarCover.StarCompact Space := by
  intro U ho hu
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp
    (show base (row 0) false ∈ ⋃₀ U by rw [hu]; exact mem_univ _)
  obtain ⟨k, hk⟩ := ho V hv _ hx
  refine ⟨{V}, singleton_subset_iff.mpr hv, finite_singleton _, ?_⟩
  rw [sUnion_singleton]
  exact full_star ho hu (range_subset_iff.mpr fun n ↦ hk (Or.inl rfl))

private theorem near (x : Space) (k : ℕ) :
    {y | label y = label x ∨ k < height y} ∈ 𝓝 x := by
  apply mem_of_superset (basic_mem_nhds x k)
  cases x with
  | grid r n =>
    rintro _ ⟨m, _, rfl⟩
    exact Or.inl rfl
  | base l b =>
    rintro _ (e | ⟨m, hm, rfl⟩ | ⟨i, hi, m, hm, rfl⟩)
    · exact Or.inl e
    · exact Or.inr (Nat.lt_succ_of_le (Nat.le_succ_of_le hm))
    exact Or.inr (Nat.lt_succ_of_le (Nat.le_succ_of_le (hi.trans hm)))

private theorem eq_of_label_height {x y : Space}
    (hl : label y = label x) (hh : height y = height x) : y = x := by
  rcases x with ⟨r, n⟩ | ⟨l, _ | _⟩ <;> rcases y with ⟨t, m⟩ | ⟨j, _ | _⟩ <;>
    simp_all [height, label]

instance : SigmaLocallyFiniteNetwork Space :=
  LabelledLevels.network label height near fun _ _ hl hh ↦
    (eq_of_label_height hl hh) ▸ specializes_rfl

instance : SigmaDiscreteSpace Space := by
  refine ⟨fun k ↦ {x | height x = k}, eq_univ_of_forall fun x ↦
    mem_iUnion.mpr ⟨height x, rfl⟩, fun k ↦ isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  intro x hx
  obtain ⟨U, hs, ho, hm⟩ := mem_nhds_iff.mp (near x k)
  refine ⟨U, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hm, hx⟩)⟩
  rintro y ⟨hy, hy'⟩
  exact eq_of_label_height ((hs hy).resolve_right (not_lt.mpr (le_of_eq hy')))
    (Eq.trans hy' (Eq.symm hx))

instance : CountablyMetacompactSpace Space where
  pointFinite_refinement U hc ho hu := by
    have hall (l : Label) : ∃ u : U, base l false ∈ u.val := by
      obtain ⟨u, h, hm⟩ := mem_sUnion.mp (show base l false ∈ ⋃₀ U by rw [hu]; exact mem_univ _)
      exact ⟨⟨u, h⟩, hm⟩
    choose f hf using hall
    have := hc.to_subtype
    obtain ⟨n, hn⟩ := Countable.exists_injective_nat U
    let V (u : U) := u.val ∩ interior {x | f (label x) = u ∨ n u < height x}
    refine ⟨range V, ?_, eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
    · rintro _ ⟨u, rfl⟩
      exact (ho _ u.property).inter isOpen_interior
    · let u := f (label x)
      refine mem_sUnion.mpr ⟨V u, mem_range_self _, specializes_iff_forall_open.mp
        (specializes_base false x) _ (ho _ u.property) (hf _), mem_interior_iff_mem_nhds.mpr ?_⟩
      exact mem_of_superset (near x (n u)) fun _ h ↦ h.imp_left (congrArg f)
    · intro x
      have ht : (insert (f (label x)) (n ⁻¹' Iio (height x))).Finite :=
        ((finite_Iio _).preimage hn.injOn).insert _
      apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      apply (ht.image V).subset
      rintro _ ⟨⟨_, u, rfl⟩, hx, rfl⟩
      have he : f (label x) = u ∨ n u < height x := interior_subset hx.2
      exact ⟨u, he.imp_left Eq.symm, rfl⟩
    · rintro _ ⟨u, rfl⟩
      exact ⟨u.val, u.property, inter_subset_left⟩

/-- A locally finite family of nonempty open sets can refine only finitely many
distinct rows, since a pair sees every open tail on all late rows of its sequence. -/
theorem finite_rows {B : Set (Set Space)}
    (hb : ∀ V ∈ B, IsOpen V ∧ V.Nonempty) (hl : LocallyFinite fun V : B ↦ V.val) :
    {r | ∃ V : B, V.val ⊆ tail r 0}.Finite := by
  let D := {r | ∃ V : B, V.val ⊆ tail r 0}
  by_contra hi
  let t := Set.Infinite.natEmbedding D hi
  let s : ℕ → ℝ := fun i ↦ (t i).val
  have hs : Function.Injective s := Subtype.val_injective.comp t.injective
  have hv (i : ℕ) : ∃ V : B, V.val ⊆ tail (s i) 0 := (t i).property
  choose V hV using hv
  have he (i : ℕ) : ∃ j, grid (s i) j ∈ (V i).val := by
    obtain ⟨x, hx⟩ := (hb _ (V i).property).2
    obtain ⟨j, _, rfl⟩ := hV i hx
    exact ⟨j, hx⟩
  have hinj : Function.Injective V := by
    intro i j h
    obtain ⟨m, hm⟩ := he i
    obtain ⟨_, _, h'⟩ := hV j (h ▸ hm)
    exact hs (grid.inj h').1
  obtain ⟨U, hu, hf⟩ := hl (base (stairs s) false)
  obtain ⟨k, _, hk⟩ := (hasBasis_nhds _).mem_iff.mp hu
  apply Ici_infinite k
  apply (hf.preimage hinj.injOn).subset
  intro i hi
  obtain ⟨j, hj⟩ := he i
  refine ⟨grid (s i) (max i j), tail_subset_of_mem (hb _ (V i).property).1 hj
    ⟨_, le_max_right _ _, rfl⟩, ?_⟩
  exact hk (Or.inr (Or.inr ⟨i, hi, _, le_max_left _ _, rfl⟩))

/-- Countably many locally finite layers cannot refine the uncountable set of rows. -/
theorem not_sigmaLocallyFinitePiBase : ¬ SigmaLocallyFinitePiBase Space := by
  rintro ⟨B, hb, hl⟩
  have hf (n : ℕ) : {r | ∃ V : B n, V.val ⊆ tail r 0}.Finite :=
    finite_rows (fun V hv ↦ hb.1 V (mem_iUnion.mpr ⟨n, hv⟩)) (hl n)
  apply not_countable_univ (α := ℝ)
  apply (countable_iUnion fun n ↦ (hf n).countable).mono
  intro r _
  obtain ⟨V, hv, hs⟩ := hb.2 _ (isOpen_tail r 0) ⟨_, mem_tail _ _⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact mem_iUnion.mpr ⟨n, ⟨V, hn⟩, hs⟩

end TopologyByExample.StaircaseRows
