/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Spaces.UltraHeights
public import TopologyByExample.Theorems.LuzinSets
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.MoreCompressions

/-!
# A Dowker space with a continuous injection into the line

The Luzin levels and separation argument are inspired by Juhász, Kunen
and Rudin. Here diamond chooses two convergent sequences at each point,
forcing simultaneous closure whenever two levels have the same region of
condensation. Initial segments are clopen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Order
open scoped Cardinal

namespace TopologyByExample.LuzinLevels

open OrdinalCombinatorics

/-- Countable ordinal ranks. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal is the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

variable (h : Diamond)

/-- Points at countable ordinal ranks and finite heights. -/
structure Space (_h : Diamond) where
  /-- The ordinal rank. -/
  rank : OrdinalCombinatorics.OmegaOne
  /-- The finite height. -/
  ht : ℕ
  /-- Number in a dense set of labels. -/
  num : ℕ

instance : Nontrivial (Space h) := ⟨⟨⊥,0,0⟩, ⟨⊥,1,0⟩, by simp⟩

/-- A countable basis without empty members exists. -/
theorem basis_exists :
    ∃ B : ℕ → Set ℝ, (∀ i, IsOpen (B i)) ∧ (∀ i, (B i).Nonempty) ∧
      ∀ (x : ℝ) U, IsOpen U → x ∈ U → ∃ i, x ∈ B i ∧ B i ⊆ U := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis ℝ
  let T := {s ∈ B | s.Nonempty}
  obtain ⟨V, hv, hx, _⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : ℝ)) isOpen_univ
  obtain ⟨f, hf⟩ := (hc.mono (show T ⊆ B from sep_subset _ _)).exists_eq_range
    ⟨V, hv, 0, hx⟩
  have hm (n : ℕ) : f n ∈ T := hf.symm ▸ mem_range_self n
  refine ⟨f, fun i ↦ hb.isOpen (hm i).1, fun i ↦ (hm i).2, fun x U ho hu ↦ ?_⟩
  obtain ⟨s, hs, hx, hsub⟩ := hb.exists_subset_of_mem_open hu ho
  obtain ⟨i,rfl⟩ : s ∈ range f := hf ▸ (show s ∈ T from ⟨hs, x, hx⟩)
  exact ⟨i,hx,hsub⟩

/-- A countable basis of nonempty open subsets of the line. -/
def B := basis_exists.choose

private theorem card : Cardinal.mk (Space h) = Cardinal.aleph 1 := by
  let e : Space h ≃ Stage × ℕ × ℕ :=
    ⟨fun x ↦ (x.rank,x.ht,x.num), fun y ↦ ⟨y.1,y.2.1,y.2.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_eq_aleph0 (ℕ × ℕ),
    Cardinal.lift_id, Cardinal.lift_id, RudinDowker.cardinal_index]
  simp

/-- Points on two sides can be coded below the first uncountable ordinal. -/
theorem code_exists : Nonempty ((Bool × Space h) ↪ Stage) := by
  change Cardinal.mk (Bool × Space h) ≤ Cardinal.mk Stage
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, card, RudinDowker.cardinal_index]
  simp only [Cardinal.mk_fintype, Fintype.card_bool, Nat.cast_ofNat, CharP.cast_eq_zero, zero_add]
  rw [Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph _)
    ((show (2 : Cardinal) ≤ Cardinal.aleph0 by simp).trans (Cardinal.aleph0_le_aleph _)) (by simp)]

/-- Coding points with one of two tags. -/
def code := (code_exists h).some

private theorem countable_initial (a : Stage) : {x : Space h | x.rank ≤ a}.Countable := by
  apply MapsTo.countable_of_injOn (f := fun x : Space h ↦ (x.rank,x.ht,x.num))
    (t := Iic a ×ˢ (univ : Set (ℕ × ℕ))) (fun x hx ↦ ⟨hx, trivial⟩)
  · rintro ⟨u,v,w⟩ _ ⟨u',v',w'⟩ _ he
    simpa using he
  obtain ⟨b,hb⟩ := exists_gt a
  exact ((to_countable (Iio b)).mono (Iic_subset_Iio.mpr hb)).prod (to_countable _)

/-- Distinct real labels, dense at each rank and height, meeting every
closed nowhere dense set only countably often. -/
structure Labels where
  /-- Projection to the ordinary line. -/
  val : Space h → ℝ
  /-- No two points have the same label. -/
  inj : Injective val
  /-- Density on every block. -/
  dense : ∀ a n, DenseRange fun k ↦ val ⟨a,n,k⟩
  /-- The Luzin condition for closed nowhere dense sets. -/
  luzin : ∀ F : Set ℝ, IsClosed F → IsNowhereDense F → (val ⁻¹' F).Countable

/-- Diamond permits a simultaneous choice of all the labels. -/
theorem exists_labels : Nonempty (Labels h) := by
  obtain ⟨e⟩ : Nonempty (Stage ≃ OmegaOne) := Cardinal.eq.mp (by
    rw [OrdinalCardinalities.omegaOne, RudinDowker.cardinal_index]
    simp)
  obtain ⟨f,hf⟩ := LuzinCH.exists_enumeration (X := ℝ) h.continuum_hypothesis
  let F := f ∘ e
  have hf : Surjective F := hf.comp e.surjective
  let M (x : Space h) := ⋃ a ∈ Iic x.rank, (F a).val
  have hc (a : Stage) : (Iic a).Countable := by
    obtain ⟨b,hb⟩ := exists_gt a
    exact (to_countable (Iio b)).mono (Iic_subset_Iio.mpr hb)
  let U (x : Space h) := B x.num \ M x
  have hu (x) : Cardinal.mk (Space h) ≤ Cardinal.mk (U x) := by
    rw [card, Cardinal.aleph_one_le_iff]
    apply lt_of_not_ge
    intro hle
    have : Countable (U x) := Cardinal.mk_le_aleph0_iff.mp hle
    apply not_isMeagre_of_isOpen (basis_exists.choose_spec.1 x.num)
      (basis_exists.choose_spec.2.1 x.num)
    have hm : IsMeagre (M x) := isMeagre_biUnion (hc _) fun i _ ↦ (F i).property.2.isMeagre
    exact (hm.union (LuzinCH.isMeagre_of_countable (to_countable (U x)))).mono
      fun y hy ↦ (em (y ∈ M x)).imp_right fun hn ↦ ⟨hy, hn⟩
  obtain ⟨f, hi, hu⟩ := UltraHeights.representatives U hu
  refine ⟨f,hi,fun a n y ↦ mem_closure_iff.mpr ?_, fun S hs hd ↦ ?_⟩
  · intro V hv hy
    obtain ⟨i, _, hs⟩ := basis_exists.choose_spec.2.2 y V hv hy
    exact ⟨_, hs (hu ⟨a,n,i⟩).1, mem_range_self i⟩
  obtain ⟨a, ha⟩ := hf ⟨S,hs,hd⟩
  have he : (F a).val = S := congrArg Subtype.val ha
  apply (countable_initial h a).mono
  intro x hx
  change x.rank ≤ a
  exact le_of_not_gt fun hlt ↦ (hu x).2 (mem_iUnion₂.mpr ⟨a, hlt.le, he.symm ▸ hx⟩)

/-- Use the same labels throughout. -/
def labels : Labels h := Classical.choice (exists_labels h)

/-- The real coordinate of a point. -/
def label (x : Space h) := (labels h).val x

/-- A sequence with no increase in rank or height, converging to the
prescribed real label and escaping all earlier initial segments. -/
def Suitable (x : Space h) (u : ℕ → Space h) : Prop :=
  Tendsto (label h ∘ u) atTop (𝓝 (label h x)) ∧
  (∀ k, (u k).rank ≤ x.rank ∧ (u k).ht ≤ x.ht) ∧
    ∀ b < x.rank, ∀ᶠ k in atTop, b < (u k).rank

/-- Earlier points guessed on a given side. -/
def read (x : Space h) (j : Bool) : Set (Space h) :=
  {y | y.rank < x.rank ∧ code h (j,y) ∈ h.some.guess x.rank}

/-- Use a guessed sequence if possible. -/
theorem seq_exists (x : Space h) (j : Bool) :
    ∃ u, Suitable h x u ∧ ((∃ v, Suitable h x v ∧ range v ⊆ read h x j) →
        range u ⊆ read h x j) := by
  by_cases he : ∃ v, Suitable h x v ∧ range v ⊆ read h x j
  · exact ⟨_, he.choose_spec.1, fun _ ↦ he.choose_spec.2⟩
  exact ⟨fun _ ↦ x, ⟨tendsto_const_nhds, fun _ ↦ ⟨le_rfl,le_rfl⟩,
    fun _ h ↦ Eventually.of_forall fun _ ↦ h⟩, fun h ↦ (he h).elim⟩

/-- The chosen sequence on a given side. -/
def strand (x : Space h) (j : Bool) := (seq_exists h x j).choose

private theorem spec (x : Space h) (j : Bool) : Suitable h x (strand h x j) :=
  (seq_exists h x j).choose_spec.1

instance : TopologicalSpace (Space h) where
  IsOpen S := ∀ x ∈ S, ∀ j, ∀ᶠ i in atTop, strand h x j i ∈ S
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx j := (hu x hx.1 j).and (hv x hx.2 j)
  isOpen_sUnion S hs x hx j := by
    obtain ⟨U,hu,hx⟩ := hx
    exact (hs U hu x hx j).mono fun _ hi ↦ mem_sUnion_of_mem hi hu

private theorem conv (x : Space h) (j : Bool) :
    Tendsto (strand h x j) atTop (𝓝 x) :=
  tendsto_nhds.mpr fun _ hu hx ↦ hu x hx j

/-- The projection to the line is continuous. -/
theorem cont : Continuous (label h) :=
  continuous_def.mpr fun _ ho x hx j ↦ (spec h x j).1 (ho.mem_nhds hx)

instance : T2Space (Space h) := T2Space.of_injective_continuous (labels h).inj (cont h)

/-- The subspace topology on the real labels is a separable compression. -/
theorem compression : SeparableCompression (Space h) := by
  exact SeparableCompression.of_injection (cont h) (labels h).inj

private theorem initial (a : Stage) : IsClopen {x : Space h | x.rank ≤ a} := by
  constructor
  · apply isOpen_compl_iff.mp
    intro x hx j
    exact ((spec h x j).2.2 a (lt_of_not_ge hx)).mono fun _ h ↦ h.not_ge
  intro x hx j
  exact Eventually.of_forall fun k ↦ ((spec h x j).2.1 k).1.trans hx

private theorem bounded (A : Set (Space h)) (ha : A.Countable) :
    ∃ a : Stage, A ⊆ {x : Space h | x.rank ≤ a} := by
  obtain ⟨a,hb⟩ := exists_bound_of_countable (ha.image Space.rank)
  exact ⟨a, fun x hx ↦ (show x.rank < a from hb (mem_image_of_mem _ hx)).le⟩

/-- The points of the set up to a prescribed height in a region. -/
def part (A : Set (Space h)) (n : ℕ) (U : Set ℝ) :=
  {x ∈ A | x.ht ≤ n ∧ label h x ∈ U}

private def small (A : Set (Space h)) (n : ℕ) :=
  ⋃ i : ℕ, ⋃ (_ : (part h A n (B i)).Countable), B i

private def region (A : Set (Space h)) (n : ℕ) := (closure (small h A n))ᶜ

private theorem few (A : Set (Space h)) (n) :
    (part h A n (region h A n)ᶜ).Countable := by
  let F := small h A n
  have ho : IsOpen F := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
    basis_exists.choose_spec.1 i
  have hf : IsClosed (closure F \ F) := isClosed_closure.sdiff ho
  have hd : IsNowhereDense (closure F \ F) := by
    rw [IsNowhereDense, hf.closure_eq]
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (interior_subset hx).1 _
      isOpen_interior hx
    exact (interior_subset hy).2 hyf
  have hc : (part h A n F).Countable := by
    apply (countable_iUnion fun i : ℕ ↦ countable_iUnion
      fun hi : (part h A n (B i)).Countable ↦ hi).mono
    rintro x ⟨hx, hn, ht⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp ht
    exact mem_iUnion₂.mpr ⟨i, hi, hx, hn, hxi⟩
  apply (hc.union ((labels h).luzin _ hf hd)).mono
  rintro x ⟨hx, hn, he⟩
  by_cases hF : label h x ∈ F
  · exact Or.inl ⟨hx, hn, hF⟩
  exact Or.inr ⟨not_not.mp he,hF⟩

private theorem hit (A : Set (Space h)) (n : ℕ) (W : Set ℝ) (hW : W ⊆ region h A n)
    (i) (hi : B i ⊆ W) : ¬ (part h A n (B i)).Countable := by
  intro hc
  obtain ⟨x,hx⟩ := basis_exists.choose_spec.2.1 i
  exact hW (hi hx) (subset_closure (mem_iUnion₂.mpr ⟨i,hc,hx⟩))

private theorem use_guess (x : Space h) (j : Bool) (hx : IsSuccLimit x.rank)
    (hu : ∀ a < x.rank, ∀ V : Set ℝ, IsOpen V → label h x ∈ V →
      ∃ y ∈ read h x j, a < y.rank ∧ y.ht ≤ x.ht ∧ label h y ∈ V) :
    range (strand h x j) ⊆ read h x j := by
  apply (seq_exists h x j).choose_spec.2
  let L := (exists_ladder ⟨x.rank,hx⟩).some
  let r (i : ℕ) : ℝ := 1 / (i + 1)
  choose u hm hr ht he using fun i ↦ hu _ (L.below i) (Metric.ball (label h x) (r i))
    Metric.isOpen_ball (Metric.mem_ball_self (by unfold r; positivity))
  refine ⟨u, ⟨Metric.tendsto_nhds.mpr ?_, fun i ↦ ⟨(hm i).1.le, ht i⟩, ?_⟩,
    range_subset_iff.mpr hm⟩
  · intro ε hε
    have h₀ : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    filter_upwards [h₀.eventually (gt_mem_nhds hε)] with i hi
    exact lt_trans (Metric.mem_ball.mp (he i)) hi
  intro b hb
  obtain ⟨i,hi⟩ := L.cofinal b hb
  filter_upwards [eventually_ge_atTop i] with k hk
  exact (hi.trans_le (L.strictMono.monotone hk)).trans (hr k)

private theorem witnesses (A : Bool → Set (Space h)) (n : Bool → ℕ)
    (W : Set ℝ) (hs : ∀ j i, B i ⊆ W → ¬(part h (A j) (n j) (B i)).Countable) (b : Stage) :
    ∃ f : Stage, ∀ j i, B i ⊆ W → ∃ y ∈ part h (A j) (n j) (B i),
      b < y.rank ∧ y.rank < f ∧ code h (j,y) < f := by
  have he (p : Bool × {i : ℕ // B i ⊆ W}) :
      ∃ y ∈ part h (A p.1) (n p.1) (B p.2.val), b < y.rank := by
    by_contra! hn
    exact hs p.1 _ p.2.property ((countable_initial h b).mono fun _ hx ↦
      hn _ hx)
  choose y hy hb using he
  obtain ⟨c,hc⟩ := exists_bound_of_countable
    ((countable_range fun p ↦ (y p).rank).union (countable_range fun p ↦ code h (p.1,y p)))
  refine ⟨c, fun j i hi ↦ ?_⟩
  let p : Bool × {i : ℕ // B i ⊆ W} := (j,⟨i,hi⟩)
  exact ⟨y p, hy p, hb p, hc (Or.inl (mem_range_self p)), hc (Or.inr (mem_range_self p))⟩

/-- Two sets with a common open region of condensation at bounded heights
have a common limit at any prescribed greater or equal height. -/
theorem simultaneous (A : Bool → Set (Space h)) (n : Bool → ℕ)
    (m : ℕ) (hm : ∀ j, n j ≤ m) (W : Set ℝ) (ho : IsOpen W) (hw : W.Nonempty)
    (hs : ∀ j i, B i ⊆ W → ¬(part h (A j) (n j) (B i)).Countable) :
    ∃ x : Space h, x.ht = m ∧ ∀ j, x ∈ closure (A j) := by
  choose f hf using witnesses h A n W hs
  have hcf : Order.cof Stage ≠ Cardinal.aleph0 := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hC : IsClub {a : Stage | ∀ b < a, f b < a} :=
    IsClub.diag hcf fun b ↦ isClub_Ioi (f b)
  let D := code h '' {p | p.2 ∈ A p.1}
  obtain ⟨a, ha, hc, hal⟩ := h.some.stationary D (hC.inter hcf isClub_limitStages)
  obtain ⟨k,hk⟩ := (labels h).dense a m |>.exists_mem_open ho hw
  let x : Space h := ⟨a,m,k⟩
  have he (j) : range (strand h x j) ⊆ read h x j := by
    apply use_guess h x j hal
    intro b hb V hv hx
    obtain ⟨i, _, hi⟩ := basis_exists.choose_spec.2.2 (label h x) _
      (hv.inter ho) ⟨hx,hk⟩
    obtain ⟨y, hy, hb', hr, he⟩ := hf b j i (hi.trans inter_subset_right)
    have hh := hc b hb
    refine ⟨y, ⟨hr.trans hh, ?_⟩, hb', hy.2.1.trans (hm j), (hi hy.2.2).1⟩
    change code h (j,y) ∈ h.some.guess a
    rw [ha]
    exact ⟨mem_image_of_mem _ (show (j,y) ∈ {p | p.2 ∈ A p.1} from hy.1), he.trans hh⟩
  refine ⟨x, rfl, fun j ↦ mem_closure_of_tendsto (conv h _ j) ?_⟩
  apply Eventually.of_forall
  intro i
  have hD : code h (j,strand h x j i) ∈ D ∩ Iio a :=
    ha ▸ (show code h (j,strand h x j i) ∈ h.some.guess a from (he j (mem_range_self i)).2)
  exact ((code h).injective.mem_set_image).mp hD.1

private structure Pair where
  left : Set (Space h)
  right : Set (Space h)
  cl : IsClosed left
  cr : IsClosed right
  dis : Disjoint left right

private def packet (x : Space h) (j : Bool) := insert x (range (strand h x j))

private theorem extend_left (P : Pair h) (x : Space h) (j : Bool) (hx : x ∉ P.right) :
    ∃ Q : Pair h, P.left ⊆ Q.left ∧ P.right ⊆ Q.right ∧
      packet h x j ⊆ Q.left ∪ Q.right := by
  let u := strand h x j
  classical
  let v (i) := if u i ∈ P.right then x else u i
  have he : Tendsto v atTop (𝓝 x) := by
    apply (conv h x j).congr'
    filter_upwards [(conv h x j).eventually (P.cr.isOpen_compl.mem_nhds hx)] with i hi
    exact (ite_eq_right (show u i ∉ P.right from hi)).symm
  have hd : Disjoint (insert x (range v)) P.right := by
    apply disjoint_left.mpr
    rintro _ (rfl | ⟨i,rfl⟩) hy
    · exact hx hy
    unfold v at hy
    split at hy
    · exact hx hy
    contradiction
  refine ⟨⟨_, _, P.cl.union he.isCompact_insert_range.isClosed, P.cr,
    disjoint_union_left.mpr ⟨P.dis,hd⟩⟩, subset_union_left, subset_rfl, ?_⟩
  rintro _ (rfl | ⟨i,rfl⟩)
  · exact Or.inl (Or.inr (mem_insert _ _))
  by_cases h : u i ∈ P.right
  · exact Or.inr h
  exact Or.inl (Or.inr (mem_insert_of_mem _ (mem_range.mpr ⟨i,ite_eq_right h⟩)))

private theorem extend (P : Pair h) (x : Space h) (j : Bool) :
    ∃ Q : Pair h, P.left ⊆ Q.left ∧ P.right ⊆ Q.right ∧
      packet h x j ⊆ Q.left ∪ Q.right := by
  by_cases hx : x ∈ P.right
  · obtain ⟨Q,hr,hl,hs⟩ := extend_left h ⟨_,_,P.cr,P.cl,P.dis.symm⟩ x j
      (fun hy ↦ disjoint_left.mp P.dis hy hx)
    exact ⟨⟨_,_,Q.cr,Q.cl,Q.dis.symm⟩,hl,hr,hs.trans (le_of_eq (union_comm _ _))⟩
  exact extend_left h P x j hx

private theorem separate_initial (a : Stage) (P : Pair h) :
    ∃ U V, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      (∀ x, x.rank ≤ a → x ∈ P.left → x ∈ U) ∧ (∀ x, x.rank ≤ a → x ∈ P.right → x ∈ V) := by
  let D := {x : Space h | x.rank ≤ a}
  have hc : (D ×ˢ (univ : Set Bool)).Countable := (countable_initial h a).prod (to_countable _)
  obtain ⟨f,hf⟩ := hc.exists_eq_range ⟨(⟨a,0,0⟩,true), (show a ≤ a from le_rfl),trivial⟩
  choose g hl hr hs using fun n Q ↦ extend h Q (f n).1 (f n).2
  let p (n : ℕ) : Pair h := Nat.rec P g n
  have hL : Monotone fun n ↦ (p n).left := monotone_nat_of_le_succ fun i ↦ hl i _
  have hR : Monotone fun n ↦ (p n).right := monotone_nat_of_le_succ fun i ↦ hr i _
  let U := ⋃ n, (p n).left
  let V := ⋃ n, (p n).right
  have hd : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    obtain ⟨k,hk⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (p (max i k)).dis (hL (le_max_left _ _) hi) (hR (le_max_right _ _) hk)
  have cover (x : Space h) (hx : x ∈ D) (j) :
      ∃ n, packet h x j ⊆ (p n).left ∪ (p n).right := by
    obtain ⟨i,hi⟩ : (x,j) ∈ range f := hf ▸ (show (x,j) ∈ D ×ˢ univ from ⟨hx,trivial⟩)
    have hi' := hs i (p i)
    rw [hi] at hi'
    exact ⟨i+1,hi'⟩
  refine ⟨D ∩ U, D ∩ V, ?_, ?_,
    hd.mono inter_subset_right inter_subset_right, ?_, ?_⟩
  · intro x hx j
    obtain ⟨n,hn⟩ := cover x hx.1 j
    have he : x ∉ (p n).right := fun h ↦ disjoint_left.mp hd hx.2 (mem_iUnion.mpr ⟨n,h⟩)
    filter_upwards [(conv h x j).eventually ((p n).cr.isOpen_compl.mem_nhds he)] with i hi
    exact ⟨((spec h x j).2.1 i).1.trans hx.1,
      mem_iUnion.mpr ⟨n, (hn (mem_insert_of_mem _ (mem_range_self i))).resolve_right hi⟩⟩
  · intro x hx j
    obtain ⟨n,hn⟩ := cover x hx.1 j
    have he : x ∉ (p n).left := fun h ↦ disjoint_left.mp hd (mem_iUnion.mpr ⟨n,h⟩) hx.2
    filter_upwards [(conv h x j).eventually ((p n).cl.isOpen_compl.mem_nhds he)] with i hi
    exact ⟨((spec h x j).2.1 i).1.trans hx.1,
      mem_iUnion.mpr ⟨n, (hn (mem_insert_of_mem _ (mem_range_self i))).resolve_left hi⟩⟩
  · exact fun x hx h ↦ ⟨hx, mem_iUnion.mpr ⟨0,h⟩⟩
  exact fun x hx h ↦ ⟨hx, mem_iUnion.mpr ⟨0,h⟩⟩

private def side (A : Set (Space h)) := ⋃ n, region h A n

private theorem open_side (A : Set (Space h)) : IsOpen (side h A) :=
  isOpen_iUnion fun _ ↦ isClosed_closure.isOpen_compl

private theorem outside (A : Set (Space h)) : (A \ label h ⁻¹' side h A).Countable := by
  apply (countable_iUnion (few h A)).mono
  rintro x ⟨hx,hn⟩
  exact mem_iUnion.mpr ⟨x.ht, hx, le_rfl, fun hc ↦ hn (mem_iUnion.mpr ⟨x.ht, hc⟩)⟩

private theorem side_disjoint (P : Pair h) : Disjoint (side h P.left) (side h P.right) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨n,hn⟩ := mem_iUnion.mp hx
  obtain ⟨m,hm⟩ := mem_iUnion.mp hy
  let A : Bool → Set (Space h) := fun b ↦ if b then P.left else P.right
  let N : Bool → ℕ := fun b ↦ if b then n else m
  let W := region h P.left n ∩ region h P.right m
  have ho : IsOpen W := isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl
  obtain ⟨y,_,hY⟩ := simultaneous h A N (max n m)
    (by
      rintro (_|_)
      · exact le_max_right _ _
      · exact le_max_left _ _) W ho ⟨x,hn,hm⟩
    (fun j ↦ hit h _ _ _ (by
      cases j
      · exact inter_subset_right
      · exact inter_subset_left))
  exact disjoint_left.mp P.dis (P.cl.closure_subset (hY true)) (P.cr.closure_subset (hY false))

/-- Countable exceptions are handled on a clopen initial segment. -/
theorem normal : NormalSpace (Space h) := by
  constructor
  intro H K hc hd he
  let P : Pair h := ⟨H,K,hc,hd,he⟩
  obtain ⟨a,ha⟩ := bounded h _ ((outside h H).union (outside h K))
  obtain ⟨U,V,hu,hv,hdis,hH,hK⟩ := separate_initial h a P
  let D := {x : Space h | x.rank ≤ a}
  let W (A : Set (Space h)) := Dᶜ ∩ label h ⁻¹' side h A
  have ho (A) : IsOpen (W A) :=
    (initial h a).isClosed.isOpen_compl.inter ((open_side h A).preimage (cont h))
  refine ⟨(U ∩ D) ∪ W H, (V ∩ D) ∪ W K, (hu.inter (initial h a).isOpen).union (ho _),
    (hv.inter (initial h a).isOpen).union (ho _), ?_, ?_, ?_⟩
  · intro x hx
    by_cases hx' : x ∈ D
    · exact Or.inl ⟨hH _ hx' hx,hx'⟩
    exact Or.inr ⟨hx',by_contra fun hn ↦ hx' (ha (Or.inl ⟨hx,hn⟩))⟩
  · intro x hx
    by_cases hx' : x ∈ D
    · exact Or.inl ⟨hK _ hx' hx,hx'⟩
    exact Or.inr ⟨hx',by_contra fun hn ↦ hx' (ha (Or.inr ⟨hx,hn⟩))⟩
  apply disjoint_left.mpr
  rintro x (hx|hx) (hy|hy)
  · exact disjoint_left.mp hdis hx.1 hy.1
  · exact hy.1 hx.2
  · exact hx.1 hy.2
  exact disjoint_left.mp (side_disjoint h P) hx.2 hy.2

private theorem lower (m : ℕ) (U : Set (Space h)) (hu : IsOpen U)
    (hm : ∀ x, m ≤ x.ht → x ∈ U) : {x : Space h | x.ht = 0 ∧ x ∉ U}.Countable := by
  have hn : ¬(region h Uᶜ 0).Nonempty := by
    intro hw
    obtain ⟨x,hx,ha⟩ := simultaneous h (fun _ ↦ Uᶜ) (fun _ ↦ 0) m
      (fun _ ↦ Nat.zero_le _) _ isClosed_closure.isOpen_compl hw
      (fun _ ↦ hit h _ _ _ Subset.rfl)
    exact hu.isClosed_compl.closure_subset (ha true) (hm x hx.ge)
  apply (few h Uᶜ 0).mono
  intro x hx
  exact ⟨hx.2,hx.1.le,fun hh ↦ hn ⟨_,hh⟩⟩

/-- Open supersets of the tails must have a common point at height zero. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace (Space h) := by
  intro hc
  let F (n : ℕ) := {x : Space h | n ≤ x.ht}
  have hf (n) : IsClosed (F n) := by
    apply isOpen_compl_iff.mp
    intro x hx j
    exact Eventually.of_forall fun i hi ↦ hx (hi.trans ((spec h x j).2.1 i).2)
  have he : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun x hx ↦
    Nat.not_succ_le_self _ (mem_iInter.mp hx (x.ht+1))
  obtain ⟨U,hu,ht,hn⟩ := exists_open_supersets_of_countablyMetacompactSpace F hf
    (fun _ _ h _ hx ↦ h.trans hx) he
  obtain ⟨a,ha⟩ := bounded h _ (countable_iUnion fun i ↦ lower h i (U i) (hu i)
    (fun _ hx ↦ ht i hx))
  obtain ⟨b,hb⟩ := exists_gt a
  apply eq_empty_iff_forall_notMem.mp hn (⟨b,0,0⟩ : Space h)
  exact mem_iInter.mpr fun i ↦ by_contra fun hi ↦ hb.not_ge (ha (mem_iUnion.mpr ⟨i,rfl,hi⟩))

/-- All but countably many points lie over open regions where the
set up to some finite height has uncountable traces. -/
theorem regions (A : Set (Space h)) : ∃ V : ℕ → Set ℝ, (∀ n, IsOpen (V n)) ∧
    (A \ label h ⁻¹' (⋃ n, V n)).Countable ∧
    ∀ n i, B i ⊆ V n → ¬ (part h A n (B i)).Countable :=
  ⟨region h A, fun _ ↦ isClosed_closure.isOpen_compl, outside h A,
    fun n ↦ hit h A n _ Subset.rfl⟩

/-- The portions of two disjoint closed sets on any bounded initial
segment have disjoint open neighbourhoods. -/
theorem segments (a : Stage) :
    IsClopen {x : Space h | x.rank ≤ a} ∧
    ∀ H K : Set (Space h), IsClosed H → IsClosed K → Disjoint H K →
      ∃ U V, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
        (∀ x, x.rank ≤ a → x ∈ H → x ∈ U) ∧ (∀ x, x.rank ≤ a → x ∈ K → x ∈ V) :=
  ⟨initial h a, fun H K hc hd he ↦ separate_initial h a ⟨H,K,hc,hd,he⟩⟩

end TopologyByExample.LuzinLevels
