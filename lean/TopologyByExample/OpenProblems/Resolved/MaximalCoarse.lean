/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Algebra.Group.Pointwise.Set.Finite
import Mathlib.Algebra.CharP.Two
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Data.Finsupp.Fintype

/-!
# A maximal coarse structure on a Boolean group under CH

On a countable Boolean group, build a proper group ideal by processing relations one at a
time. Every relation acquires bounded displacements, or maps a bounded set onto a large set
in at least one direction. In the latter case adjoining it as an entourage makes the space
bounded. Applying the same dichotomy to the square of an unbounded set shows that every
unbounded set is large, which gives indiscreteness.

At a countable stage, a finite subgroup grows while avoiding a growing bounded set. Each
step protects a translate of one member of a cofinal family. This ensures that the union
of the finite subgroups can be added to the ideal without making the group bounded.

Both results are due to O. I. Protasova, *Maximal balleans*, Appl. Gen. Topol. 7 (2006),
Examples 4.2 and 4.3.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set
open scoped Pointwise Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MaximalCoarse

open QagtPartQ3

private abbrev G := Multiplicative (ℕ →₀ ZMod 2)
private abbrev Fam := Set (Set G)
private abbrev Edge := Set (G × G)

local instance : Countable G :=
  (Multiplicative.toAdd : G ≃ _).injective.countable

private theorem square (x : G) : x * x = 1 :=
  Multiplicative.toAdd.injective (Finsupp.ext fun _ ↦ CharTwo.add_self_eq_zero _)

private theorem cancel (x y : G) : x * (x * y) = y := by rw [← mul_assoc, square, one_mul]

private theorem cancel' (x y : G) : x * y * y = x := by rw [mul_assoc, square, mul_one]

private structure Proper (I : Fam) : Prop where
  fin : ∀ {A : Set G}, A.Finite → A ∈ I
  sub : ∀ {A B : Set G}, A ∈ I → B ⊆ A → B ∈ I
  union : ∀ {A B : Set G}, A ∈ I → B ∈ I → A ∪ B ∈ I
  mul : ∀ {A B : Set G}, A ∈ I → B ∈ I → A * B ∈ I
  proper : Set.univ ∉ I

private def Based (I : Fam) : Prop :=
  ∃ C : Fam, C.Countable ∧ C ⊆ I ∧ ∀ A ∈ I, ∃ B ∈ C, A ⊆ B

private def Ready (I : Fam) : Prop := Proper I ∧ Based I

private def small : Fam := {A | A.Finite}

private theorem start : Ready small := by
  refine ⟨⟨fun h ↦ h, fun h h' ↦ h.subset h', fun h h' ↦ h.union h',
    fun h h' ↦ h.mul h', infinite_univ⟩, small, ?_, Subset.rfl, fun A h ↦ ⟨A, h, Subset.rfl⟩⟩
  refine (countable_range (fun s : Finset G ↦ (s : Set G))).mono ?_
  intro A h
  exact ⟨h.toFinset, h.coe_toFinset⟩

variable {I : Fam}

private theorem outside (hi : Proper I) {A : Set G} (ha : A ∈ I) : ∃ g, g ∉ A := by
  by_contra! h
  exact hi.proper (hi.sub ha fun x _ ↦ h x)

private theorem enumerate (hi : Ready I) :
    ∃ B : ℕ → Set G, (∀ n, B n ∈ I) ∧ ∀ A ∈ I, ∃ n, A ⊆ B n := by
  obtain ⟨C, hc, hs, hb⟩ := hi.2
  obtain ⟨A, ha, _⟩ := hb _ (hi.1.fin finite_empty)
  have : Nonempty C := ⟨⟨A, ha⟩⟩
  have : Countable C := hc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat C
  refine ⟨fun n ↦ (e n).val, fun n ↦ hs (e n).property, fun D hd ↦ ?_⟩
  obtain ⟨B, hb', h⟩ := hb D hd
  obtain ⟨n, hn⟩ := he ⟨B, hb'⟩
  exact ⟨n, by change D ⊆ (e n).val; rw [hn]; exact h⟩

private theorem combine {ι : Type} [LinearOrder ι] [Nonempty ι] {J : ι → Fam} (hm : Monotone J)
    (hr : ∀ i, Proper (J i)) : Proper (⋃ i, J i) := by
  have h := (inferInstance : Nonempty ι)
  have both {A B} (ha : A ∈ ⋃ i, J i) (hb : B ∈ ⋃ i, J i) :
      ∃ i, A ∈ J i ∧ B ∈ J i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp ha
    obtain ⟨k, hk⟩ := mem_iUnion.mp hb
    exact ⟨max j k, hm (le_max_left _ _) hj, hm (le_max_right _ _) hk⟩
  refine ⟨fun ha ↦ mem_iUnion.mpr ⟨h.some, (hr _).fin ha⟩, ?_, ?_, ?_, ?_⟩
  · intro A B ha hs
    obtain ⟨i, hi⟩ := mem_iUnion.mp ha
    exact mem_iUnion.mpr ⟨i, (hr i).sub hi hs⟩
  · intro A B ha hb
    obtain ⟨i, hi, hj⟩ := both ha hb
    exact mem_iUnion.mpr ⟨i, (hr i).union hi hj⟩
  · intro A B ha hb
    obtain ⟨i, hi, hj⟩ := both ha hb
    exact mem_iUnion.mpr ⟨i, (hr i).mul hi hj⟩
  intro hu
  obtain ⟨i, hi⟩ := mem_iUnion.mp hu
  exact (hr i).proper hi

private theorem limit {ι : Type} [LinearOrder ι] [Countable ι] {J : ι → Fam} (hm : Monotone J)
    (hr : ∀ i, Ready (J i)) : ∃ I : Fam, Ready I ∧ ∀ i, J i ⊆ I := by
  by_cases h : Nonempty ι
  · refine ⟨⋃ i, J i, ⟨combine hm fun i ↦ (hr i).1, ?_⟩, fun i ↦ subset_iUnion J i⟩
    choose C hc hs hb using fun i ↦ (hr i).2
    refine ⟨⋃ i, C i, countable_iUnion hc, iUnion_mono hs, fun A ha ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp ha
    obtain ⟨B, hb, hsub⟩ := hb i A hi
    exact ⟨B, mem_iUnion.mpr ⟨i, hb⟩, hsub⟩
  exact ⟨small, start, fun i ↦ (h ⟨i⟩).elim⟩

private theorem enlarge (hi : Ready I) {H : Set G} (ho : 1 ∈ H) (hm : H * H ⊆ H)
    (hp : ∀ B ∈ I, ¬ Set.univ ⊆ B * H) :
    ∃ J : Fam, Ready J ∧ I ⊆ J ∧ H ∈ J := by
  let J := {A : Set G | ∃ B ∈ I, A ⊆ B * H}
  have hs : I ⊆ J := fun A ha ↦ ⟨A, ha, subset_mul_left A ho⟩
  refine ⟨J, ⟨⟨fun h ↦ hs (hi.1.fin h), ?_, ?_, ?_, ?_⟩, ?_⟩, hs, ?_⟩
  · rintro A B ⟨D, hd, ha⟩ h
    exact ⟨D, hd, h.trans ha⟩
  · rintro A B ⟨D, hd, ha⟩ ⟨E, he, hb⟩
    exact ⟨D ∪ E, hi.1.union hd he, union_subset
      (ha.trans (mul_subset_mul_right subset_union_left))
      (hb.trans (mul_subset_mul_right subset_union_right))⟩
  · rintro A B ⟨D, hd, ha⟩ ⟨E, he, hb⟩
    refine ⟨D * E, hi.1.mul hd he, (mul_subset_mul ha hb).trans ?_⟩
    rw [mul_mul_mul_comm]
    exact mul_subset_mul_left hm
  · rintro ⟨B, hb, h⟩
    exact hp B hb h
  · obtain ⟨C, hc, hs, hb⟩ := hi.2
    refine ⟨(fun B ↦ B * H) '' C, hc.image _, ?_, ?_⟩
    · rintro _ ⟨B, hB, rfl⟩
      exact ⟨B, hs hB, Subset.rfl⟩
    rintro A ⟨B, hB, ha⟩
    obtain ⟨D, hd, h⟩ := hb B hB
    exact ⟨D * H, mem_image_of_mem _ hd, ha.trans (mul_subset_mul_right h)⟩
  exact ⟨{1}, hi.1.fin (finite_singleton _), subset_mul_right H (mem_singleton _)⟩

private def pair (x : G) : Set G := {1, x}

private theorem pair_closed (x : G) : pair x * pair x ⊆ pair x := by
  rintro _ ⟨a, (ha | ha), b, (hb | hb), rfl⟩ <;>
    subst a b <;> simp [pair, square]

private structure State (I : Fam) where
  H : Set G
  one : 1 ∈ H
  closed : H * H ⊆ H
  fin : H.Finite
  forbid : Set G
  small : forbid ∈ I
  disj : Disjoint H forbid

private def Admits (I : Fam) (R : G → G → Prop) : Prop :=
  ∀ F ∈ I, ∃ x y : G, R x y ∧ x ∉ F ∧ y ∉ F ∧ x * y ∉ F

private theorem grow (hi : Proper I) (s : State I) {B : Set G} (hb : B ∈ I)
    {R : G → G → Prop} (hr : Admits I R) :
    ∃ t : State I, s.H ⊆ t.H ∧ s.forbid ⊆ t.forbid ∧
      (∃ z : G, B * {z} ⊆ t.forbid) ∧ ∃ x ∈ t.H, ∃ y ∈ t.H, R x y := by
  obtain ⟨z, hz⟩ := outside hi (hi.mul hb (hi.fin s.fin))
  let T := s.forbid ∪ B * {z}
  have ht : T ∈ I := hi.union s.small (hi.mul hb (hi.fin (finite_singleton _)))
  have hd : Disjoint s.H T := by
    refine disjoint_left.mpr fun g hg h ↦ ?_
    rcases h with h | ⟨b, hB, w, hw, rfl⟩
    · exact disjoint_left.mp s.disj hg h
    subst w
    exact hz ⟨b, hB, b * z, hg, cancel b z⟩
  obtain ⟨x, y, hxy, hx, hy, hp⟩ := hr _ (hi.mul (hi.fin s.fin) ht)
  let K := s.H * pair x * pair y
  have hk : K * K ⊆ K := by
    unfold K
    rw [mul_mul_mul_comm, mul_mul_mul_comm s.H (pair x)]
    exact mul_subset_mul (mul_subset_mul s.closed (pair_closed x)) (pair_closed y)
  have hsub : s.H * pair x ⊆ K := subset_mul_left _ (show 1 ∈ pair y from Or.inl rfl)
  have hsub' : s.H ⊆ K := (subset_mul_left _ (show 1 ∈ pair x from Or.inl rfl)).trans hsub
  have hfin : K.Finite :=
    (s.fin.mul ((finite_singleton x).insert 1)).mul ((finite_singleton y).insert 1)
  have hd' : Disjoint K T := by
    have aux (a b : G) (ha : a ∈ s.H) (hb : b ∉ s.H * T) : a * b ∉ T :=
      fun h ↦ hb ⟨a, ha, a * b, h, cancel a b⟩
    refine disjoint_left.mpr ?_
    rintro _ ⟨_, ⟨a, ha, b, hb, rfl⟩, c, hc, rfl⟩
    rcases hb with h | h <;> rcases hc with k | k <;>
      subst b c
    · simpa only [mul_one] using disjoint_left.mp hd ha
    · simpa only [mul_one] using aux a y ha hy
    · simpa only [mul_one] using aux a x ha hx
    simpa only [mul_assoc] using aux a (x * y) ha hp
  refine ⟨⟨K, hsub' s.one, hk, hfin, T, ht, hd'⟩, hsub', subset_union_left,
    ⟨z, subset_union_right⟩, x, hsub ?_, y, ?_, hxy⟩
  · exact ⟨1, s.one, x, Or.inr rfl, one_mul x⟩
  exact ⟨1, subset_mul_left _ (show 1 ∈ pair x from Or.inl rfl) s.one,
    y, Or.inr rfl, one_mul y⟩

private theorem adjoin (hi : Ready I) {R : G → G → G → Prop}
    (hr : ∀ g, Admits I (R g)) :
    ∃ J : Fam, Ready J ∧ I ⊆ J ∧
      ∃ H ∈ J, ∀ g, ∃ x ∈ H, ∃ y ∈ H, R g x y := by
  obtain ⟨B, hb, hc⟩ := enumerate hi
  obtain ⟨e, he⟩ := exists_surjective_nat G
  let init : State I := ⟨{1}, rfl, by simp, finite_singleton _, ∅, hi.1.fin finite_empty,
    disjoint_empty _⟩
  choose next ht ht' hz hp using fun n (s : State I) ↦ grow hi.1 s (hb n) (hr (e n))
  let u : ℕ → State I := Nat.rec init next
  have hm : Monotone (fun n ↦ (u n).H) := monotone_nat_of_le_succ fun n ↦ ht n (u n)
  have hm' : Monotone (fun n ↦ (u n).forbid) :=
    monotone_nat_of_le_succ fun n ↦ ht' n (u n)
  let H := ⋃ n, (u n).H
  have hu : H * H ⊆ H := by
    rintro _ ⟨a, ha, b, hb, rfl⟩
    obtain ⟨i, h⟩ := mem_iUnion.mp ha
    obtain ⟨j, h'⟩ := mem_iUnion.mp hb
    exact mem_iUnion.mpr ⟨max i j, (u _).closed
      (mul_mem_mul (hm (le_max_left _ _) h) (hm (le_max_right _ _) h'))⟩
  have hprop : ∀ A ∈ I, ¬ Set.univ ⊆ A * H := by
    intro A ha hall
    obtain ⟨n, hn⟩ := hc A ha
    obtain ⟨z, hz'⟩ := hz n (u n)
    obtain ⟨a, h, b, h', hab⟩ := hall (mem_univ z)
    obtain ⟨m, hb'⟩ := mem_iUnion.mp h'
    have hmem : b ∈ (u (n + 1)).forbid := by
      apply hz'
      exact ⟨a, hn h, z, rfl, by change a * b = z at hab; rw [← hab]; exact cancel a b⟩
    exact disjoint_left.mp (u (max m (n + 1))).disj
      (hm (le_max_left _ _) hb') (hm' (le_max_right _ _) hmem)
  obtain ⟨J, hj, hs, hH⟩ := enlarge hi (mem_iUnion.mpr ⟨0, (u 0).one⟩) hu hprop
  refine ⟨J, hj, hs, H, hH, fun g ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he g
  obtain ⟨x, hx, y, hy, hxy⟩ := hp n (u n)
  exact ⟨x, mem_iUnion.mpr ⟨n + 1, hx⟩, y, mem_iUnion.mpr ⟨n + 1, hy⟩, hxy⟩

private def Large (I : Fam) (A : Set G) : Prop :=
  ∃ D ∈ I, Set.univ ⊆ A * D

private theorem make_large (hi : Ready I) {A : Set G} (ha : A ∉ I) :
    ∃ J : Fam, Ready J ∧ I ⊆ J ∧ Large J A := by
  have hr (g : G) : Admits I (fun x _ ↦ g * x ∈ A) := by
    intro F hf
    have hfg := hi.1.fin (finite_singleton g)
    obtain ⟨a, h, hn⟩ := not_subset.mp (show ¬ A ⊆ F * {g} from
      fun hs ↦ ha (hi.1.sub (hi.1.mul hf hfg) hs))
    let x := g * a
    obtain ⟨y, hy⟩ := outside hi.1 (hi.1.union hf (hi.1.mul (hi.1.fin (finite_singleton x)) hf))
    exact ⟨x, y, by simpa only [x, cancel] using h,
      fun h' ↦ hn ⟨x, h', g, rfl, (mul_comm x g).trans (cancel g a)⟩,
      fun h' ↦ hy (Or.inl h'), fun h' ↦ hy (Or.inr ⟨x, rfl, x * y, h', cancel x y⟩)⟩
  obtain ⟨J, hj, hs, H, hH, hall⟩ := adjoin hi hr
  refine ⟨J, hj, hs, H, hH, fun g _ ↦ ?_⟩
  obtain ⟨x, hx, _, _, ha'⟩ := hall g
  exact ⟨g * x, ha', x, hx, cancel' g x⟩

private def disp (E : Edge) : Set G := {z | ∃ a b, (a, b) ∈ E ∧ a * b = z}

private def move (E : Edge) (B : Set G) : Set G := {b | ∃ a ∈ B, (a, b) ∈ E}

private def flip (E : Edge) : Edge := {p | (p.2, p.1) ∈ E}

private def Spreads (I : Fam) (E : Edge) : Prop := ∃ B ∈ I, Large I (move E B)

private def Decided (I : Fam) (E : Edge) : Prop :=
  disp E ∈ I ∨ Spreads I E ∨ Spreads I (flip E)

private theorem spread_mono {J : Fam} {E : Edge} (h : I ⊆ J) : Spreads I E → Spreads J E :=
  fun ⟨B, hb, D, hd, he⟩ ↦ ⟨B, h hb, D, h hd, he⟩

private theorem step (hi : Ready I) (E : Edge) : ∃ J : Fam, Ready J ∧ I ⊆ J ∧ Decided J E := by
  by_cases h : disp E ∈ I
  · exact ⟨I, hi, Subset.rfl, Or.inl h⟩
  by_cases hf : ∀ B ∈ I, move E B ∈ I
  case neg =>
    push Not at hf
    obtain ⟨B, hb, hB⟩ := hf
    obtain ⟨J, hj, hs, hL⟩ := make_large hi hB
    exact ⟨J, hj, hs, Or.inr (Or.inl ⟨B, hs hb, hL⟩)⟩
  by_cases hb : ∀ B ∈ I, move (flip E) B ∈ I
  case neg =>
    push Not at hb
    obtain ⟨B, hb, hB⟩ := hb
    obtain ⟨J, hj, hs, hL⟩ := make_large hi hB
    exact ⟨J, hj, hs, Or.inr (Or.inr ⟨B, hs hb, hL⟩)⟩
  have hr (g : G) : Admits I (fun x y ↦ (x, g * y) ∈ E) := by
    intro F hF
    let Z := {g} * F
    have hz : Z ∈ I := hi.1.mul (hi.1.fin (finite_singleton _)) hF
    have hZ (a : G) (ha : g * a ∈ F) : a ∈ Z := ⟨g, rfl, _, ha, cancel g a⟩
    have hd := hi.1.union (hi.1.mul hF (hf F hF))
      (hi.1.union (hi.1.mul (hb Z hz) hz) hz)
    obtain ⟨_, ⟨a, b, he, rfl⟩, hn⟩ := not_subset.mp (fun hs ↦ h (hi.1.sub hd hs))
    refine ⟨a, g * b, by simpa only [cancel] using he, ?_, ?_, ?_⟩
    · exact fun ha ↦ hn (Or.inl (mul_mem_mul ha ⟨a, ha, he⟩))
    · exact fun h' ↦ hn (Or.inr (Or.inl (mul_mem_mul ⟨b, hZ _ h', he⟩ (hZ _ h'))))
    rw [mul_left_comm]
    exact fun h' ↦ hn (Or.inr (Or.inr (hZ _ h')))
  obtain ⟨J, hj, hs, H, hH, hall⟩ := adjoin hi hr
  refine ⟨J, hj, hs, Or.inr (Or.inl ⟨H, hH, H, hH, fun g _ ↦ ?_⟩)⟩
  obtain ⟨x, hx, y, hy, hxy⟩ := hall g
  exact ⟨g * y, ⟨x, hx, hxy⟩, y, hy, cancel' g y⟩

open Cardinal in
private theorem build (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ I : Fam, Proper I ∧ ∀ E : Edge, Decided I E := by
  classical
  let W := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hw : #W = ℵ₁ := mk_ord_toType _
  have hc (w : W) : Countable (Iio w) := by
    apply mk_le_aleph0_iff.mp
    apply lt_aleph_one_iff.mp
    exact (mk_Iio_lt w (by rw [hw, Ordinal.type_toType])).trans_eq hw
  have he : #Edge = #W := by rw [hw, ← ch, Edge, mk_set, mk_eq_aleph0, two_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  let good (i : W) (p : ∀ j : W, j < i → Fam) :=
    (∀ j h, Ready (p j h)) ∧ Monotone (fun j : Iio i ↦ p j.val j.property)
  have extend (i : W) (p : ∀ j : W, j < i → Fam) :
      ∃ I : Fam, Ready I ∧ Decided I (e i) ∧ (good i p → ∀ j h, p j h ⊆ I) := by
    by_cases h : good i p
    · have := hc i
      obtain ⟨A, ha, hs⟩ := limit h.2 (fun j ↦ h.1 j.val j.property)
      obtain ⟨J, hj, hJ, hd⟩ := step ha (e i)
      exact ⟨J, hj, hd, fun _ j h ↦ (hs ⟨j, h⟩).trans hJ⟩
    obtain ⟨J, hj, _, hd⟩ := step start (e i)
    exact ⟨J, hj, hd, fun h' ↦ (h h').elim⟩
  let J : W → Fam := WellFoundedLT.fix fun i p ↦ (extend i p).choose
  have spec (i : W) : Ready (J i) ∧ Decided (J i) (e i) ∧
      (good i (fun j _ ↦ J j) → ∀ j < i, J j ⊆ J i) := by
    have eq : J i = (extend i fun j _ ↦ J j).choose := by
      conv_lhs => unfold J
      rw [WellFoundedLT.fix_eq]
    rw [eq]
    exact (extend i fun j _ ↦ J j).choose_spec
  have hprev (i : W) : ∀ j < i, J j ⊆ J i := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      refine (spec i).2.2 ⟨fun j _ ↦ (spec j).1, ?_⟩
      intro j k hjk
      rcases hjk.eq_or_lt with h | h
      · subst k
        exact Subset.rfl
      exact ih k.val k.property j.val h
  have hm : Monotone J := by
    intro i j hij
    rcases hij.eq_or_lt with h | h
    · rw [h]
    exact hprev j i h
  have : Nonempty W := (aleph0_le_mk_iff.mp ((aleph0_le_aleph _).trans_eq hw.symm)).nonempty
  refine ⟨⋃ i, J i, combine hm (fun i ↦ (spec i).1.1), fun E ↦ ?_⟩
  obtain ⟨i, rfl⟩ := e.surjective E
  have hs := subset_iUnion J i
  exact (spec i).2.1.imp (fun h ↦ hs h) (Or.imp (spread_mono hs) (spread_mono hs))

private theorem group_ideal (hi : Proper I) : IsGroupIdeal I := by
  refine ⟨eq_univ_of_forall fun g ↦ mem_sUnion.mpr
    ⟨{g}, hi.fin (finite_singleton _), rfl⟩, fun _ h _ h' ↦ hi.sub h h',
    fun _ ha _ hb ↦ hi.union ha hb, ?_, ?_⟩
  · intro A ha
    refine hi.sub ha ?_
    rintro _ ⟨x, hx, rfl⟩
    change x⁻¹ ∈ A
    rwa [← eq_inv_of_mul_eq_one_right (square x)]
  intro A ha B hb
  refine hi.sub (hi.mul ha hb) ?_
  rintro _ ⟨x, hx, y, hy, rfl⟩
  exact mul_mem_mul hx hy

private theorem unbounded (hi : Proper I) : IsUnboundedCoarse (groupIdealCoarse I) := by
  rintro ⟨A, ha, _, h⟩
  refine hi.proper (hi.sub ha fun g _ ↦ ?_)
  obtain ⟨x, hx, he⟩ := h (mem_univ (1, g))
  change g = x * 1 at he
  rwa [he, mul_one]

private theorem controlled (hi : Proper I) {E : Edge} (he : disp E ∈ I) :
    E ∈ groupIdealCoarse I := by
  refine ⟨{1} ∪ disp E, hi.union (hi.fin (finite_singleton _)) he, Or.inl rfl, ?_⟩
  rintro ⟨x, y⟩ hxy
  exact ⟨x * y, Or.inr ⟨x, y, hxy, rfl⟩, ((mul_comm (x * y) x).trans (cancel x y)).symm⟩

private def translations (B : Set G) : Edge := {p | p.1 * p.2 ∈ B}

private theorem translations_mem (hi : Proper I) {B : Set G} (hb : B ∈ I) :
    translations B ∈ groupIdealCoarse I := by
  apply controlled hi
  apply hi.sub hb
  rintro _ ⟨a, b, h, rfl⟩
  exact h

private def comp (E F : Edge) : Edge := {p | ∃ z, (p.1, z) ∈ E ∧ (z, p.2) ∈ F}

private theorem bounded_extension (hi : Proper I) {𝒞 : Set Edge} (hc : IsCoarseStructureOn G 𝒞)
    (hs : groupIdealCoarse I ⊆ 𝒞) {E : Edge} (he : E ∈ 𝒞) (h : Spreads I E) :
    ¬ IsUnboundedCoarse 𝒞 := by
  obtain ⟨B, hb, D, hd, hall⟩ := h
  let W := comp (translations B) (comp E (translations D))
  have hw : W ∈ 𝒞 := hc.2.2.2.2.1 _ (hs (translations_mem hi hb)) _
    (hc.2.2.2.2.1 _ he _ (hs (translations_mem hi hd)))
  have reach (g : G) : (1, g) ∈ W := by
    obtain ⟨y, ⟨x, hx, hxy⟩, d, hD, hy⟩ := hall (mem_univ g)
    change y * d = g at hy
    refine ⟨x, ?_, y, hxy, ?_⟩
    · change 1 * x ∈ B
      rwa [one_mul]
    change y * g ∈ D
    rwa [← hy, cancel]
  intro hu
  exact hu (hc.2.1 _ (hc.2.2.2.2.1 _ (hc.2.2.2.1 _ hw) _ hw) _
    (fun p _ ↦ ⟨1, reach p.1, reach p.2⟩))

/-- Under CH the countable Boolean group has a maximal unbounded coarse structure
coming from a group ideal (TBE-OP-0680). -/
public theorem maximal (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BanakhProtasovExistsMaximalCoarseGroupZfc := by
  obtain ⟨I, hi, hall⟩ := build ch
  refine ⟨G, inferInstance, I, group_ideal hi, unbounded hi, fun 𝒞 hc hs ↦ ?_⟩
  obtain ⟨E, he, hn⟩ := not_subset.mp hs.2
  rcases hall E with h | h | h
  · exact (hn (controlled hi h)).elim
  · exact bounded_extension hi hc hs.1 he h
  exact bounded_extension hi hc hs.1 (hc.2.2.2.1 _ he) h

private theorem large_of_unbounded (hi : Proper I) (hall : ∀ E, Decided I E)
    {A : Set G} (ha : A ∉ I) : Large I A := by
  have hn : A.Nonempty := ne_empty_iff_nonempty.mp (fun h ↦ ha (h ▸ hi.fin finite_empty))
  obtain ⟨a, ha'⟩ := hn
  have aux {E : Edge} (h : ∀ x y, (x, y) ∈ E → y ∈ A) (he : Spreads I E) : Large I A := by
    obtain ⟨B, _, D, hd, hc⟩ := he
    refine ⟨D, hd, hc.trans (mul_subset_mul_right ?_)⟩
    rintro y ⟨x, _, hxy⟩
    exact h x y hxy
  rcases hall (A ×ˢ A) with h | h | h
  · refine (ha (hi.sub (hi.mul (hi.fin (finite_singleton a)) h) ?_)).elim
    exact fun y hy ↦ ⟨a, rfl, a * y, ⟨a, y, ⟨ha', hy⟩, rfl⟩, cancel a y⟩
  · exact aux (E := A ×ˢ A) (fun _ _ h ↦ h.2) h
  exact aux (E := flip (A ×ˢ A)) (fun _ _ h ↦ h.1) h

/-- The same group ideal gives an indiscrete unbounded coarse group (TBE-OP-1164). -/
public theorem indiscrete (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BanakhProtasovExistsIndiscreteCoarseGroupZfc := by
  obtain ⟨I, hi, hall⟩ := build ch
  refine ⟨G, inferInstance, I, group_ideal hi, unbounded hi, fun A ha ↦ ?_⟩
  obtain ⟨D, hd, hD⟩ := large_of_unbounded hi hall ha
  obtain ⟨g, hg⟩ := outside hi hd
  refine ⟨translations ({g} * D), translations_mem hi
    (hi.mul (hi.fin (finite_singleton _)) hd), fun B hb ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := not_subset.mp (fun hs ↦ ha (hi.sub hb hs))
  obtain ⟨y, hy, d, hd', he⟩ := hD (mem_univ (x * g))
  change y * d = x * g at he
  refine ⟨x, hx, hx', y, hy, ?_, ?_⟩
  · rintro rfl
    exact hg ((mul_left_cancel he : d = g) ▸ hd')
  change x * y ∈ {g} * D
  have he' : y = x * (g * d) := by rw [← mul_assoc, ← he, cancel']
  rw [he', cancel]
  exact mul_mem_mul (mem_singleton _) hd'

end TopologyByExample.OpenProblems.Resolved.MaximalCoarse
