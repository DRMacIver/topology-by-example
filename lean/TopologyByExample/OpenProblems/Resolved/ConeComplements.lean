/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.HereditaryCovering

/-!
# A hereditarily separable semi-Hausdorff space of large weight

Let `μ` be the least cardinal with more than continuum many functions `μ → {0, 1}`, and take a
well-ordered set `Y` of such functions, of the order type of the successor of the continuum. The
initial parts of these functions give at most continuum many cones in `Y`. A neighbourhood of a
point `y` of `Y` contains the points `z ≤ y` outside finitely many cones that do not contain `y`. If
the cones used for the points of an infinite sequence were bounded in number and contained all
earlier points, the tree of the sequence would have too few branching levels, so `Y` is
hereditarily separable. The initial segments of `Y` force a large weight.

A countable set of isolated points is added. An independent family of its subsets, indexed by the
cones, makes the complements of the cones regular open sets, and these separate the points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ConeComplements

/-! ### Branching in binary trees -/

section Tree

variable {I : Type*} [LinearOrder I] [WellFoundedLT I]

/-- The first place at which two functions differ. -/
private def First (i : I) (a b : I → Bool) : Prop := a i ≠ b i ∧ ∀ j < i, a j = b j

private theorem exists_first {a b : I → Bool} {i : I} (h : a i ≠ b i) : ∃ j ≤ i, First j a b := by
  obtain ⟨j, hj, hm⟩ := wellFounded_lt.has_min {j | a j ≠ b j} ⟨i, h⟩
  exact ⟨j, not_lt.1 (hm i h), hj, fun k hk ↦ by_contra fun h' ↦ hm k h' hk⟩

/-- In an infinite sequence of functions the numbers of places at which a function branches off
from earlier ones are not bounded. -/
private theorem branching {y : ℕ → I → Bool} (hy : Function.Injective y) (n : ℕ) :
    ∀ J : Set ℕ, J.Infinite → ¬ ∀ k ∈ J, ∃ F : Finset I, F.card ≤ n ∧
      ∀ j ∈ J, j < k → ∃ i ∈ F, First i (y j) (y k) := by
  induction n with
  | zero =>
    intro J hJ h
    obtain ⟨j, hj⟩ := hJ.nonempty
    obtain ⟨k, hk, hjk⟩ := hJ.exists_gt j
    obtain ⟨F, hF, h⟩ := h k hk
    obtain ⟨i, hi, -⟩ := h j hj hjk
    rw [Finset.card_eq_zero.1 (Nat.le_zero.1 hF)] at hi
    exact Finset.notMem_empty _ hi
  | succ n ih =>
    intro J hJ h
    have hne : {i | ∃ j ∈ J, ∃ k ∈ J, First i (y j) (y k)}.Nonempty := by
      obtain ⟨j, hj⟩ := hJ.nonempty
      obtain ⟨k, hk, hjk⟩ := hJ.exists_gt j
      obtain ⟨i, hi⟩ := Function.ne_iff.1 (hy.ne hjk.ne)
      obtain ⟨l, -, hl⟩ := exists_first hi
      exact ⟨l, j, hj, k, hk, hl⟩
    obtain ⟨i, ⟨j, hj, k, hk, hjk⟩, hm⟩ := wellFounded_lt.has_min _ hne
    have hbelow (a) (ha : a ∈ J) (b) (hb : b ∈ J) (l : I) (hl : l < i) : y a l = y b l := by
      by_contra hab
      obtain ⟨p, hp, hpab⟩ := exists_first hab
      exact hm p ⟨a, ha, b, hb, hpab⟩ (hp.trans_lt hl)
    obtain ⟨b, hb⟩ : ∃ b, {a ∈ J | y a i = b}.Infinite := by
      by_contra hfin
      simp only [not_exists, not_infinite] at hfin
      refine hJ (((hfin true).union (hfin false)).subset fun a ha ↦ ?_)
      rcases h : y a i
      · exact Or.inr ⟨ha, h⟩
      · exact Or.inl ⟨ha, h⟩
    obtain ⟨m, hmJ, hmb⟩ : ∃ m ∈ J, y m i ≠ b := by
      by_cases h : y j i = b
      · exact ⟨k, hk, fun h' ↦ hjk.1 (h.trans h'.symm)⟩
      · exact ⟨j, hj, h⟩
    refine ih ({a ∈ J | y a i = b} \ Iic m) (hb.sdiff (finite_Iic m)) fun k hk ↦ ?_
    obtain ⟨F, hF, h'⟩ := h k hk.1.1
    have hiF : i ∈ F := by
      obtain ⟨l, hl, hl'⟩ := h' m hmJ (not_le.1 hk.2)
      have hmk : y m i ≠ y k i := fun h ↦ hmb (h.trans hk.1.2)
      rcases lt_trichotomy l i with hli | rfl | hli
      · exact (hl'.1 (hbelow m hmJ k hk.1.1 l hli)).elim
      · exact hl
      · exact (hmk (hl'.2 i hli)).elim
    refine ⟨F.erase i, by rw [Finset.card_erase_of_mem hiF]; omega, fun j hj hjk ↦ ?_⟩
    obtain ⟨l, hl, hl'⟩ := h' j hj.1.1 hjk
    refine ⟨l, Finset.mem_erase.2 ⟨?_, hl⟩, hl'⟩
    rintro rfl
    exact hl'.1 (hj.1.2.trans hk.1.2.symm)

/-- An initial part of a function, with its last value. -/
private abbrev Part (I : Type*) [LinearOrder I] : Type _ := Σ i : I, (Iio i → Bool) × Bool

private def cone (t : Part I) : Set (I → Bool) := {y | (∀ j, y j.val = t.2.1 j) ∧ y t.1 = t.2.2}

/-- The functions in a cone branch off at one place from a function outside it. -/
private theorem exists_place {t : Part I} {a : I → Bool} (ha : a ∉ cone t) :
    ∃ i, ∀ b ∈ cone t, First i b a := by
  by_cases hne : (cone t).Nonempty
  · obtain ⟨c, hc⟩ := hne
    have hle (b) (hb : b ∈ cone t) (j : I) (hj : j ≤ t.1) : b j = c j := by
      rcases hj.lt_or_eq with hj | rfl
      · exact (hb.1 ⟨j, hj⟩).trans (hc.1 ⟨j, hj⟩).symm
      · exact hb.2.trans hc.2.symm
    obtain ⟨j, hj, hja⟩ : ∃ j ≤ t.1, c j ≠ a j := by
      by_contra h
      push Not at h
      exact ha ⟨fun j ↦ (h j j.property.le).symm.trans (hc.1 j), (h _ le_rfl).symm.trans hc.2⟩
    obtain ⟨i, hi, hia⟩ := exists_first hja
    refine ⟨i, fun b hb ↦ ⟨?_, fun k hk ↦ ?_⟩⟩
    · rw [hle b hb i (hi.trans hj)]
      exact hia.1
    · rw [hle b hb k (hk.le.trans (hi.trans hj))]
      exact hia.2 k hk
  · by_cases h : Nonempty I
    · exact ⟨h.some, fun b hb ↦ (hne ⟨b, hb⟩).elim⟩
    · exact (h ⟨t.1⟩).elim

omit [WellFoundedLT I] in
private theorem exists_cone {a b : I → Bool} (h : a ≠ b) :
    ∃ t : Part I, b ∈ cone t ∧ a ∉ cone t := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h
  exact ⟨⟨i, fun j ↦ b j, b i⟩, ⟨fun _ ↦ rfl, rfl⟩, fun ha ↦ hi ha.2⟩

end Tree

/-! ### The index sets -/

private theorem exists_large : {κ : Cardinal.{0} | 𝔠 < 2 ^ κ}.Nonempty := ⟨𝔠, cantor 𝔠⟩

/-- The least cardinal with more than continuum many binary functions. -/
private noncomputable def mu : Cardinal.{0} := sInf {κ : Cardinal.{0} | 𝔠 < 2 ^ κ}

private abbrev I : Type := mu.ord.ToType
private abbrev Y : Type := (Order.succ 𝔠 : Cardinal.{0}).ord.ToType
private abbrev T : Type := Part I

private theorem mk_T : #T ≤ 𝔠 := by
  have h (i : I) : #((Iio i → Bool) × Bool) ≤ 𝔠 := by
    have h₁ : #(Iio i) < mu := by
      simpa using Cardinal.mk_Iio_lt i (by simp)
    have h₂ : (2 : Cardinal.{0}) ^ #(Iio i) ≤ 𝔠 := not_lt.1 (notMem_of_lt_csInf' h₁)
    have h₃ : #((Iio i → Bool) × Bool) = 2 ^ #(Iio i) * 2 := by simp
    rw [h₃]
    exact (mul_le_mul' h₂ (nat_lt_continuum 2).le).trans continuum_mul_self.le
  rw [mk_sigma]
  refine (sum_le_sum _ (fun _ ↦ 𝔠) h).trans ?_
  rw [sum_const', mk_ord_toType]
  exact (mul_le_mul' (csInf_le' (cantor 𝔠)) le_rfl).trans continuum_mul_self.le

private theorem exists_branches : Nonempty (Y ↪ (I → Bool)) := by
  rw [← Cardinal.le_def]
  have h : 𝔠 < 2 ^ mu := csInf_mem exists_large
  simpa using Order.succ_le_of_lt h

private noncomputable def g : Y ↪ (I → Bool) := exists_branches.some

private theorem exists_codes : Nonempty (T ↪ (ℕ → Bool)) := by
  rw [← Cardinal.le_def]
  simpa using mk_T

private noncomputable def code : T ↪ (ℕ → Bool) := exists_codes.some

private abbrev W : Type := ℕ × Finset (List Bool)

private def trace (a : ℕ → Bool) (n : ℕ) : List Bool := (List.range n).map a

/-- An independent family of sets of isolated points. -/
private def E (t : T) : Set W := {w | trace (code t) w.1 ∈ w.2}

private theorem trace_ne {a b : ℕ → Bool} (h : a ≠ b) : ∃ N, ∀ n ≥ N, trace a n ≠ trace b n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h
  refine ⟨i + 1, fun n hn h ↦ hi ?_⟩
  exact List.map_inj_left.1 h i (List.mem_range.2 hn)

private theorem independent {s : Finset T} {t : T} (ht : t ∉ s) (F : Finset W) :
    ∃ w, (∀ r ∈ s, w ∈ E r) ∧ w ∉ F ∧ w ∉ E t := by
  classical
  have h (r : T) : ∃ N, r ∈ s → ∀ n ≥ N, trace (code r) n ≠ trace (code t) n := by
    by_cases hr : r ∈ s
    · obtain ⟨N, hN⟩ := trace_ne (code.injective.ne (ne_of_mem_of_not_mem hr ht))
      exact ⟨N, fun _ ↦ hN⟩
    · exact ⟨0, fun h ↦ (hr h).elim⟩
  choose N hN using h
  set n := s.sup N + F.sup Prod.fst + 1
  refine ⟨⟨n, s.image fun r ↦ trace (code r) n⟩, fun r hr ↦
    show trace (code r) n ∈ s.image _ from Finset.mem_image.2 ⟨r, hr, rfl⟩,
    fun hw ↦ ?_, fun hw ↦ ?_⟩
  · have := Finset.le_sup (f := Prod.fst) hw
    simp only [n] at this
    omega
  · obtain ⟨r, hr, h⟩ := Finset.mem_image.1 (show trace (code t) n ∈ s.image _ from hw)
    have := Finset.le_sup (f := N) hr
    exact hN r hr n (by omega) h

/-! ### The space -/

/-- The isolated points and the branches. -/
private inductive Space : Type
  | iso (w : W)
  | br (y : Y)

open Space

/-- The basic neighbourhood of a branch. -/
private def Nb (y : Y) (s : Finset T) (F : Finset W) : Set Space := {p | match p with
  | iso w => (∀ t ∈ s, w ∈ E t) ∧ w ∉ F
  | br z => z ≤ y ∧ ∀ t ∈ s, g z ∉ cone t}

private theorem Nb_anti (y : Y) {s s' : Finset T} {F F' : Finset W} (hs : s ⊆ s') (hF : F ⊆ F') :
    Nb y s' F' ⊆ Nb y s F := by
  rintro (w | z) ⟨h₁, h₂⟩
  · exact ⟨fun t ht ↦ h₁ t (hs ht), fun h ↦ h₂ (hF h)⟩
  · exact ⟨h₁, fun t ht ↦ h₂ t (hs ht)⟩

private instance : TopologicalSpace Space where
  IsOpen U := ∀ y, br y ∈ U → ∃ s F, (∀ t ∈ s, g y ∉ cone t) ∧ Nb y s F ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅, ∅, by simp, subset_univ _⟩
  isOpen_inter U V hU hV := by
    classical
    intro y hy
    obtain ⟨s, F, hs, h⟩ := hU y hy.1
    obtain ⟨s', F', hs', h'⟩ := hV y hy.2
    refine ⟨s ∪ s', F ∪ F', fun t ht ↦ (Finset.mem_union.1 ht).elim (hs t) (hs' t),
      subset_inter ((Nb_anti y Finset.subset_union_left Finset.subset_union_left).trans h)
        ((Nb_anti y Finset.subset_union_right Finset.subset_union_right).trans h')⟩
  isOpen_sUnion S hS := by
    rintro y ⟨U, hU, hy⟩
    obtain ⟨s, F, hs, h⟩ := hS U hU y hy
    exact ⟨s, F, hs, h.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    ∀ y, br y ∈ U → ∃ s F, (∀ t ∈ s, g y ∉ cone t) ∧ Nb y s F ⊆ U := Iff.rfl

private theorem isOpen_iso (w : W) : IsOpen {iso w} := isOpen_iff.2 fun _ hy ↦ by cases hy

private theorem isClosed_iso (w : W) : IsClosed {iso w} := by
  refine ⟨isOpen_iff.2 fun y _ ↦ ⟨∅, {w}, by simp, ?_⟩⟩
  rintro p hp rfl
  exact hp.2 (Finset.mem_singleton_self w)

/-! ### Separation by regular open sets -/

/-- The complement of finitely many cones, with the corresponding isolated points. -/
private def G (s : Finset T) (F : Finset W) : Set Space := {p | match p with
  | iso w => (∀ t ∈ s, w ∈ E t) ∧ w ∉ F
  | br z => ∀ t ∈ s, g z ∉ cone t}

private theorem isRegularOpen_G (s : Finset T) (F : Finset W) : IsRegularOpen (G s F) := by
  have hiso (w : W) (h : iso w ∈ closure (G s F)) : iso w ∈ G s F := by
    obtain ⟨_, rfl, h⟩ := mem_closure_iff.1 h _ (isOpen_iso w) rfl
    exact h
  have ho : IsOpen (G s F) := isOpen_iff.2 fun y hy ↦ ⟨s, F, hy, by
    rintro (w | z) h
    · exact h
    · exact h.2⟩
  refine (interior_maximal subset_closure ho).antisymm' ?_
  rintro (w | y) hp
  · exact hiso w (interior_subset hp)
  · obtain ⟨s', F', hs', h⟩ := isOpen_iff.1 isOpen_interior y hp
    refine fun t ht ↦ hs' t (by_contra fun ht' ↦ ?_)
    obtain ⟨w, h₁, h₂, h₃⟩ := independent ht' F'
    exact h₃ ((hiso w (interior_subset (h (show iso w ∈ Nb y s' F' from ⟨h₁, h₂⟩)))).1 t ht)

private instance : SemiHausdorffSpace Space := by
  constructor
  rintro (w | y) p hp
  · refine ⟨{iso w}, ?_, rfl, fun h ↦ hp h.symm⟩
    rw [IsRegularOpen, (isClosed_iso w).closure_eq, (isOpen_iso w).interior_eq]
  · rcases p with w | z
    · exact ⟨G ∅ {w}, isRegularOpen_G _ _, by simp [G], by simp [G]⟩
    · obtain ⟨t, hz, hy⟩ := exists_cone (g.injective.ne fun h : y = z ↦ hp (congrArg br h))
      refine ⟨G {t} ∅, isRegularOpen_G _ _, ?_, fun h ↦ h t (Finset.mem_singleton_self t) hz⟩
      intro r hr
      rwa [Finset.mem_singleton.1 hr]

/-! ### Weight and separability -/

private theorem not_weight : ¬ WeightAtMostContinuum Space := by
  rintro ⟨B, hB, hc⟩
  have hW (y : Y) : IsOpen {p | ∀ z, p = br z → z ≤ y} := isOpen_iff.2 fun x hx ↦ by
    refine ⟨∅, ∅, by simp, ?_⟩
    rintro _ h z rfl
    exact h.1.trans (hx x rfl)
  have h (y : Y) : ∃ b ∈ B, br y ∈ b ∧ b ⊆ {p | ∀ z, p = br z → z ≤ y} :=
    hB.exists_subset_of_mem_open (fun z hz ↦ by cases hz; exact le_rfl) (hW y)
  choose b hb hyb hbW using h
  have hinj : Function.Injective fun y ↦ (⟨b y, hb y⟩ : B) := fun y z h ↦ by
    have h : b y = b z := congrArg Subtype.val h
    exact (hbW z (h ▸ hyb y) y rfl).antisymm (hbW y (h.symm ▸ hyb z) z rfl)
  have h₁ := (mk_le_of_injective hinj).trans hc
  rw [mk_ord_toType] at h₁
  exact (Order.lt_succ 𝔠).not_ge h₁

/-- The points of `S` with a neighbourhood that avoids `D` and uses at most `n` cones. -/
private def Bad (S : Set Y) (n : ℕ) (D : Finset Y) : Set Y := {y ∈ S | ∃ s : Finset T,
  s.card ≤ n ∧ (∀ t ∈ s, g y ∉ cone t) ∧ ∀ z ∈ D, z ≤ y → ∃ t ∈ s, g z ∈ cone t}

private theorem exists_not_bad (S : Set Y) (n : ℕ) : ∃ D : Finset Y, ↑D ⊆ S ∧ Bad S n D = ∅ := by
  classical
  by_contra h
  push Not at h
  have h' (D : Finset Y) : ∃ y, ↑D ⊆ S → y ∈ Bad S n D ∧ ∀ z ∈ Bad S n D, y ≤ z := by
    by_cases hD : ↑D ⊆ S
    · obtain ⟨y, hy, hm⟩ := wellFounded_lt.has_min _ (h D hD)
      exact ⟨y, fun _ ↦ ⟨hy, fun z hz ↦ not_lt.1 (hm z hz)⟩⟩
    · by_cases hY : Nonempty Y
      · exact ⟨hY.some, fun h ↦ (hD h).elim⟩
      · exact (hD fun y ↦ (hY ⟨y⟩).elim).elim
  choose f hf using h'
  obtain ⟨D, hD₀, hDs⟩ : ∃ D : ℕ → Finset Y, D 0 = ∅ ∧ ∀ k, D (k + 1) = insert (f (D k)) (D k) :=
    ⟨fun k ↦ Nat.rec ∅ (fun _ D ↦ insert (f D) D) k, rfl, fun _ ↦ rfl⟩
  have hDS (k : ℕ) : (D k : Set Y) ⊆ S := by
    induction k with
    | zero => simp [hD₀]
    | succ k ih =>
      rw [hDs, Finset.coe_insert]
      exact insert_subset (hf _ ih).1.1 ih
  have hDm : Monotone D := monotone_nat_of_le_succ fun k ↦ by
    rw [hDs]
    exact Finset.subset_insert _ _
  set x : ℕ → Y := fun k ↦ f (D k)
  have hxD {j k : ℕ} (hjk : j < k) : x j ∈ D k :=
    hDm (Nat.succ_le_of_lt hjk) (by rw [Nat.succ_eq_add_one, hDs]; exact Finset.mem_insert_self _ _)
  have hle {j k : ℕ} (hjk : j < k) : x j ≤ x k := by
    refine (hf _ (hDS j)).2 _ ?_
    obtain ⟨h₁, s, h₂, h₃, h₄⟩ := (hf _ (hDS k)).1
    exact ⟨h₁, s, h₂, h₃, fun z hz ↦ h₄ z (hDm hjk.le hz)⟩
  have hx (k : ℕ) : ∃ s : Finset T, s.card ≤ n ∧ (∀ t ∈ s, g (x k) ∉ cone t) ∧
      ∀ j < k, ∃ t ∈ s, g (x j) ∈ cone t := by
    obtain ⟨_, s, h₂, h₃, h₄⟩ := (hf _ (hDS k)).1
    exact ⟨s, h₂, h₃, fun j hj ↦ h₄ _ (hxD hj) (hle hj)⟩
  have hne {j k : ℕ} (hjk : j < k) : g (x j) ≠ g (x k) := fun h ↦ by
    obtain ⟨s, -, h₃, h₄⟩ := hx k
    obtain ⟨t, ht, htj⟩ := h₄ j hjk
    exact h₃ t ht (h ▸ htj)
  have hinj : Function.Injective fun k ↦ g (x k) := fun j k h ↦ by
    rcases lt_trichotomy j k with hjk | hjk | hjk
    · exact (hne hjk h).elim
    · exact hjk
    · exact (hne hjk h.symm).elim
  refine branching hinj n univ infinite_univ fun k _ ↦ ?_
  obtain ⟨s, h₂, h₃, h₄⟩ := hx k
  have hp (t : T) : ∃ i : I, t ∈ s → ∀ b ∈ cone t, First i b (g (x k)) := by
    by_cases ht : t ∈ s
    · obtain ⟨i, hi⟩ := exists_place (h₃ t ht)
      exact ⟨i, fun _ ↦ hi⟩
    · exact ⟨t.1, fun h ↦ (ht h).elim⟩
  choose i hi using hp
  refine ⟨s.image i, Finset.card_image_le.trans h₂, fun j _ hjk ↦ ?_⟩
  obtain ⟨t, ht, htj⟩ := h₄ j hjk
  exact ⟨i t, Finset.mem_image_of_mem _ ht, hi t ht _ htj⟩

private instance : HereditarilySeparableSpace Space := by
  refine hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  choose D hDS hD using exists_not_bad (br ⁻¹' S)
  refine ⟨iso '' (iso ⁻¹' S) ∪ ⋃ n, br '' (D n : Set Y), ?_, ?_, ?_⟩
  · refine union_subset (image_preimage_subset _ _) (iUnion_subset fun n ↦ ?_)
    exact image_subset_iff.2 (hDS n)
  · exact ((to_countable _).image _).union
      (countable_iUnion fun n ↦ (D n).countable_toSet.image _)
  · rintro (w | y) hp
    · exact subset_closure (Or.inl (mem_image_of_mem _ hp))
    · refine mem_closure_iff.2 fun U hU hyU ↦ ?_
      obtain ⟨s, F, hs, h⟩ := isOpen_iff.1 hU y hyU
      by_contra hne
      refine (eq_empty_iff_forall_notMem.1 (hD s.card)) y ⟨hp, s, le_rfl, hs, fun z hz hzy ↦ ?_⟩
      by_contra hzs
      push Not at hzs
      exact hne ⟨br z, h ⟨hzy, hzs⟩, Or.inr (mem_iUnion.2 ⟨_, mem_image_of_mem _ hz⟩)⟩

open FrontierMined in
/-- A hereditarily separable semi-Hausdorff space can have weight greater than the continuum. -/
theorem op11429 : RankedTriple0695 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_weight⟩

end TopologyByExample.OpenProblems.Resolved.ConeComplements
