/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Combinatorics.Compactness
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Tall families of countable sets and one-point extensions

Color pairs of binary sequences by their first difference. Iterating this
construction gives countably tight anticompact Lindelöf spaces of size up to
the double power set of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

/-- A hereditary family of countable subsets of finite character meeting every
infinite subset in an infinite member. -/
structure TallFamily (X : Type) where
  /-- The admissible sets. -/
  good : Set X → Prop
  /-- Singletons are admissible. -/
  single : ∀ x, good {x}
  /-- Admissibility passes to subsets. -/
  mono : ∀ {s t}, s ⊆ t → good t → good s
  /-- Admissibility is detected on finite subsets. -/
  localize : ∀ s, (∀ t ⊆ s, t.Finite → good t) → good s
  /-- Members are countable. -/
  count : ∀ {s}, good s → s.Countable
  /-- Tallness. -/
  tall : ∀ s, s.Infinite → ∃ t ⊆ s, t.Infinite ∧ good t

namespace TallFamily

variable {X : Type}

/-- The starting family admits all subsets of the natural numbers. -/
def nat : TallFamily ℕ where
  good _ := True
  single _ := trivial
  mono _ _ := trivial
  localize _ _ := trivial
  count _ := to_countable _
  tall s hs := ⟨s, Subset.rfl, hs, trivial⟩

private theorem wf : WellFounded (WellOrderingRel : X → X → Prop) :=
  WellOrderingRel.isWellOrder.wf

/-- The first coordinate at which a pair differs. -/
def edge (x y : X → Bool) (i : X) : Prop :=
  x i ≠ y i ∧ ∀ j, WellOrderingRel j i → x j = y j

private theorem exists_edge {x y : X → Bool} (h : x ≠ y) : ∃ i, edge x y i := by
  obtain ⟨i, hi, he⟩ := wf.has_min {i | x i ≠ y i} (Function.ne_iff.mp h)
  exact ⟨i, hi, fun j hj ↦ by_contra fun hn ↦ he j hn hj⟩

private theorem edge_unique {x y : X → Bool} {i j : X} (hi : edge x y i) (hj : edge x y j) :
    i = j := by
  rcases trichotomous_of WellOrderingRel i j with h | h | h
  · exact (hi.1 (hj.2 _ h)).elim
  · exact h
  · exact (hj.1 (hi.2 _ h)).elim

/-- Coordinates coloring edges in a given subset. -/
def colors (s : Set (X → Bool)) : Set X := {i | ∃ x ∈ s, ∃ y ∈ s, edge x y i}

/-- Edges of each color pairwise meet. -/
def intersecting (s : Set (X → Bool)) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, ∀ z ∈ s, ∀ w ∈ s, ∀ i, edge x y i → edge z w i →
    x = z ∨ x = w ∨ y = z ∨ y = w

/-- Representatives of each edge color cover all but at most one point. -/
theorem countable_of_colors {s : Set (X → Bool)} (hc : (colors s).Countable)
    (hi : intersecting s) : s.Countable := by
  choose a ha b hb he using (show ∀ i : colors s, ∃ x ∈ s, ∃ y ∈ s, edge x y i.val from
    fun i ↦ i.property)
  let : Countable (colors s) := hc.to_subtype
  let S := range a ∪ range b
  have hsub : (s \ S).Subsingleton := by
    intro x hx y hy
    by_contra hn
    obtain ⟨j, hj⟩ := exists_edge hn
    let i : colors s := ⟨j, x, hx.1, y, hy.1, hj⟩
    rcases hi x hx.1 y hy.1 _ (ha i) _ (hb i) j hj (he i) with h | h | h | h
    · exact hx.2 (Or.inl ⟨i, h.symm⟩)
    · exact hx.2 (Or.inr ⟨i, h.symm⟩)
    · exact hy.2 (Or.inl ⟨i, h.symm⟩)
    · exact hy.2 (Or.inr ⟨i, h.symm⟩)
  exact (hsub.countable.union ((countable_range a).union (countable_range b))).mono
    fun x hx ↦ (em (x ∈ S)).elim Or.inr fun h ↦ Or.inl ⟨hx, h⟩

/-- Both requirements can be checked on finite subsets. -/
theorem localize_colors (H : TallFamily X) (s : Set (X → Bool))
    (h : ∀ t ⊆ s, t.Finite → H.good (colors t) ∧ intersecting t) :
    H.good (colors s) ∧ intersecting s := by
  constructor
  · apply H.localize
    intro A hA hf
    choose a ha b hb he using (show ∀ i : A, ∃ x ∈ s, ∃ y ∈ s, edge x y i.val from
      fun i ↦ hA i.property)
    let : Finite A := hf
    apply H.mono _ (h (range a ∪ range b) (union_subset (range_subset_iff.mpr ha)
      (range_subset_iff.mpr hb)) ((finite_range a).union (finite_range b))).1
    intro i hi
    let j : A := ⟨i, hi⟩
    exact ⟨_, Or.inl (mem_range_self j), _, Or.inr (mem_range_self j), he j⟩
  · intro x hx y hy z hz w hw i hi hj
    have hs : ({x, y, z, w} : Set (X → Bool)) ⊆ s := by
      exact insert_subset hx (insert_subset hy (insert_subset hz (singleton_subset_iff.mpr hw)))
    exact (h _ hs (by simp)).2 x (by simp) y (by simp) z (by simp) w (by simp) i hi hj

private theorem split_set (s : Set (X → Bool)) (hs : s.Infinite) :
    ∃ x ∈ s, ∃ i, ∃ t : {t : Set (X → Bool) // t.Infinite},
      t.val ⊆ s ∧ ∀ y ∈ t.val, edge x y i := by
  obtain ⟨a, ha, b, hb, hab⟩ := hs.nontrivial
  obtain ⟨j, hj⟩ := exists_edge hab
  obtain ⟨i, ⟨x, hx, y, hy, hxy⟩, hmin⟩ := wf.has_min (colors s) ⟨j, a, ha, b, hb, hj⟩
  have both : s ⊆ {z ∈ s | x i ≠ z i} ∪ {z ∈ s | y i ≠ z i} := by
    intro z hz
    by_cases h : x i = z i
    · exact Or.inr ⟨hz, fun g ↦ hxy.1 (h.trans g.symm)⟩
    · exact Or.inl ⟨hz, h⟩
  have aux (v w : X → Bool) (hv : v ∈ s) (hw : w ∈ s) (h : v i ≠ w i) : edge v w i := by
    refine ⟨h, fun k hk ↦ ?_⟩
    by_contra hn
    obtain ⟨l, hl, hle⟩ := wf.has_min {l | v l ≠ w l} ⟨k, hn⟩
    have hed : edge v w l := ⟨hl, fun n hn ↦ by_contra fun g ↦ hle n g hn⟩
    apply hmin l ⟨v, hv, w, hw, hed⟩
    rcases trichotomous_of WellOrderingRel l k with h | h | h
    · exact _root_.trans h hk
    · exact h.symm ▸ hk
    · exact (hle k hn h).elim
  rcases infinite_union.mp (hs.mono both) with h | h
  · exact ⟨x, hx, i, ⟨_, h⟩, fun _ hz ↦ hz.1, fun z hz ↦ aux x z hx hz.1 hz.2⟩
  · exact ⟨y, hy, i, ⟨_, h⟩, fun _ hz ↦ hz.1, fun z hz ↦ aux y z hy hz.1 hz.2⟩

private theorem comb (s : Set (X → Bool)) (hs : s.Infinite) :
    ∃ x : ℕ → X → Bool, ∃ a : ℕ → X, (∀ n, x n ∈ s) ∧ Function.Injective a ∧
      ∀ n m, n < m → edge (x n) (x m) (a n) := by
  let I := {t : Set (X → Bool) // t.Infinite}
  choose v hv i F hF he using (fun t : I ↦ split_set t.val t.property)
  let S : ℕ → I := Nat.rec ⟨s, hs⟩ (fun _ t ↦ F t)
  have hS : Antitone fun n ↦ (S n).val := antitone_nat_of_succ_le fun n ↦ hF (S n)
  have hm (n m : ℕ) (h : n < m) : edge (v (S n)) (v (S m)) (i (S n)) :=
    he _ _ (hS (show n+1 ≤ m from h) (hv _))
  have hn (n m : ℕ) (h : n < m) : i (S n) ≠ i (S m) := by
    intro heq
    have h₁ := (hm n m h).1
    have h₂ := (hm n (m+1) (by omega)).1
    have h₃ := (hm m (m+1) (by omega)).1
    rw [← heq] at h₃
    revert h₁ h₂ h₃
    generalize v (S n) (i (S n)) = a
    generalize v (S m) (i (S n)) = b
    generalize v (S (m+1)) (i (S n)) = c
    decide +revert
  refine ⟨v ∘ S, i ∘ S, fun n ↦ hS (Nat.zero_le n) (hv _), ?_, hm⟩
  intro n m h
  rcases lt_trichotomy n m with hlt | heq | hgt
  · exact (hn _ _ hlt h).elim
  · exact heq
  · exact (hn _ _ hgt h.symm).elim

/-- Thinning the successive splitting coordinates yields an infinite admissible set. -/
theorem tall_colors (H : TallFamily X) (s : Set (X → Bool)) (hs : s.Infinite) :
    ∃ t ⊆ s, t.Infinite ∧ H.good (colors t) ∧ intersecting t := by
  obtain ⟨x, a, hx, ha, he⟩ := comb s hs
  obtain ⟨A, hA, hAi, hg⟩ := H.tall _ (infinite_range_of_injective ha)
  let B := a ⁻¹' A
  have e (n m : ℕ) {i : X} (h : edge (x n) (x m) i) : i = a (min n m) := by
    rcases lt_trichotomy n m with hn | hn | hn
    · rw [min_eq_left hn.le]
      exact edge_unique h (he _ _ hn)
    · exact (h.1 (by rw [hn])).elim
    · rw [min_eq_right hn.le]
      exact edge_unique ⟨h.1.symm, fun j hj ↦ (h.2 j hj).symm⟩ (he _ _ hn)
  have inj : Function.Injective x := by
    intro n m h
    rcases lt_trichotomy n m with hn | hn | hn
    · exact ((he _ _ hn).1 (by rw [h])).elim
    · exact hn
    · exact ((he _ _ hn).1 (by rw [h])).elim
  refine ⟨x '' B, image_subset_iff.mpr (fun i _ ↦ hx i),
    (hAi.preimage hA).image inj.injOn, H.mono ?_ hg, ?_⟩
  · rintro i ⟨_, ⟨n, hn, rfl⟩, _, ⟨m, hm, rfl⟩, hi⟩
    rw [e n m hi]
    rcases min_choice n m with h | h
    · rw [h]; exact hn
    · rw [h]; exact hm
  · rintro _ ⟨n, _, rfl⟩ _ ⟨m, _, rfl⟩ _ ⟨p, _, rfl⟩ _ ⟨q, _, rfl⟩ i hi hj
    have h := ha ((e _ _ hi).symm.trans (e _ _ hj))
    have : n = p ∨ n = q ∨ m = p ∨ m = q := by omega
    exact this.imp (congrArg x) (Or.imp (congrArg x) (Or.imp (congrArg x) (congrArg x)))

/-- Lift an admissibility family to binary functions by first differences. -/
def lift [Nonempty X] (H : TallFamily X) : TallFamily (X → Bool) where
  good s := H.good (colors s) ∧ intersecting s
  single x := by
    have hn : ∀ y ∈ ({x} : Set (X → Bool)), ∀ z ∈ ({x} : Set (X → Bool)), ∀ i, ¬edge y z i := by
      rintro y rfl z rfl i h
      exact h.1 rfl
    refine ⟨H.mono ?_ (H.single (Classical.arbitrary X)),
      fun y hy z hz _ _ _ _ i hi ↦ (hn y hy z hz i hi).elim⟩
    have h : colors {x} = ∅ :=
      eq_empty_of_forall_notMem fun i ⟨y, hy, z, hz, hi⟩ ↦ hn y hy z hz i hi
    exact h ▸ empty_subset _
  mono h hg := by
    refine ⟨H.mono ?_ hg.1, fun x hx y hy z hz w hw ↦ hg.2 x (h hx) y (h hy) z (h hz) w (h hw)⟩
    rintro i ⟨x, hx, y, hy, he⟩
    exact ⟨x, h hx, y, h hy, he⟩
  localize := localize_colors H
  count h := countable_of_colors (H.count h.1) h.2
  tall := tall_colors H

variable (H : TallFamily X)

/-- Colorability by a specified finite palette, each color class admissible. -/
def covered (s : Set X) (n : ℕ) : Prop :=
  ∃ f : X → Fin (n + 1), ∀ i, H.good {x ∈ s | f x = i}

/-- The ideal of finite unions of admissible sets. -/
def small (s : Set X) : Prop := ∃ n, H.covered s n

/-- Singletons require only one color. -/
theorem small_single (x : X) : H.small {x} :=
  ⟨0, fun _ ↦ 0, fun _ ↦ H.mono (fun _ h ↦ h.1) (H.single x)⟩

/-- Restrict the coloring to the smaller set. -/
theorem small_mono {s t : Set X} (h : s ⊆ t) (ht : H.small t) : H.small s := by
  obtain ⟨n, f, hf⟩ := ht
  exact ⟨n, f, fun i ↦ by apply H.mono _ (hf i); exact fun _ g ↦ ⟨h g.1, g.2⟩⟩

/-- A finite union of countable sets is countable. -/
theorem small_count {s : Set X} (hs : H.small s) : s.Countable := by
  obtain ⟨n, f, hf⟩ := hs
  refine (countable_iUnion (t := fun i ↦ {x ∈ s | f x = i}) fun i ↦ H.count (hf i)).mono ?_
  intro x hx
  exact mem_iUnion.mpr ⟨f x, hx, rfl⟩

/-- Use disjoint palettes on a pair of small sets. -/
theorem small_union {s t : Set X} (hs : H.small s) (ht : H.small t) : H.small (s ∪ t) := by
  classical
  obtain ⟨n, f, hf⟩ := hs
  obtain ⟨m, g, hg⟩ := ht
  let r (x : X) : Fin (n+1) ⊕ Fin (m+1) := if x ∈ s then .inl (f x) else .inr (g x)
  let E : Fin (n+1) ⊕ Fin (m+1) ≃ Fin (n+1+(m+1)) := finSumFinEquiv
  refine ⟨n+1+m, E ∘ r, fun i ↦ ?_⟩
  obtain ⟨j, rfl⟩ := E.surjective i
  rcases j with j | j
  · apply H.mono _ (hf j)
    rintro x ⟨_, he⟩
    have he' : r x = Sum.inl j := E.injective he
    by_cases hx : x ∈ s
    · exact ⟨hx, Sum.inl.inj ((ite_eq_left hx).symm.trans he')⟩
    · simp [r, hx] at he'
  · apply H.mono _ (hg j)
    rintro x ⟨h, he⟩
    have he' : r x = Sum.inr j := E.injective he
    by_cases hx : x ∈ s
    · simp [r, hx] at he'
    · exact ⟨h.resolve_left hx, Sum.inr.inj ((ite_eq_right hx).symm.trans he')⟩

/-- Rado selection upgrades finite colorings to a global coloring. -/
theorem covered_of_finite (s : Set X) (n : ℕ)
    (h : ∀ t ⊆ s, t.Finite → H.covered t n) : H.covered s n := by
  choose g hg using fun (t : Set X) (ht : t.Finite) ↦
    h (s ∩ t) inter_subset_left (ht.subset inter_subset_right)
  obtain ⟨f, hf⟩ := Set.Finite.rado_selection g
  refine ⟨f, fun i ↦ H.localize _ fun t ht hfin ↦ ?_⟩
  obtain ⟨u, hu, hsub, he⟩ := hf t hfin
  apply H.mono _ (hg u hu i)
  exact fun x hx ↦ ⟨⟨(ht hx).1, hsub hx⟩, (he x hx).symm.trans (ht hx).2⟩

/-- A countable union of finite obstructions suffices to witness non-membership. -/
theorem exists_countable_not_small {s : Set X} (h : ¬H.small s) :
    ∃ t ⊆ s, t.Countable ∧ ¬H.small t := by
  have hn (n : ℕ) : ∃ t ⊆ s, t.Finite ∧ ¬H.covered t n := by
    by_contra! hh
    exact h ⟨n, H.covered_of_finite s n hh⟩
  choose t ht hf hb using hn
  refine ⟨⋃ n, t n, iUnion_subset ht, countable_iUnion fun n ↦ (hf n).countable, ?_⟩
  rintro ⟨n, f, hgood⟩
  refine hb n ⟨f, fun i ↦ ?_⟩
  apply H.mono _ (hgood i)
  exact fun x hx ↦ ⟨mem_iUnion.mpr ⟨n, hx.1⟩, hx.2⟩

end TallFamily

/-- Isolate the ground set and add a point whose neighborhoods omit only
finite unions of admissible sets. -/
def CombFort {X : Type} (_H : TallFamily X) := Option X

namespace CombFort

variable {X : Type} {H : TallFamily X}

/-- The added point. -/
def p : CombFort H := (none : Option X)

/-- An isolated point. -/
def pt (x : X) : CombFort H := (some x : Option X)

instance : Inhabited (CombFort H) := ⟨p⟩

private theorem cases_pt (x : CombFort H) : x = p ∨ ∃ y, x = pt y := by
  cases (show Option X from x) with
  | none => exact Or.inl rfl
  | some y => exact Or.inr ⟨y, rfl⟩

private theorem inj : Function.Injective (pt (H := H)) := fun _ _ h ↦ Option.some.inj h

private theorem ne_p (x : X) : pt (H := H) x ≠ p := Option.some_ne_none x

variable [Nonempty X]

instance : TopologicalSpace (CombFort H) where
  IsOpen U := p ∈ U → H.small (pt ⁻¹' Uᶜ)
  isOpen_univ _ := H.small_mono (fun _ h ↦ (h trivial).elim)
    (H.small_single (Classical.arbitrary X))
  isOpen_inter U V hu hv hp := by
    rw [compl_inter, preimage_union]
    exact H.small_union (hu hp.1) (hv hp.2)
  isOpen_sUnion S ho hp := by
    obtain ⟨U, hu, hpU⟩ := mem_sUnion.mp hp
    apply H.small_mono _ (ho U hu hpU)
    exact fun _ h hx ↦ h (mem_sUnion.mpr ⟨U, hu, hx⟩)

private theorem off_p {U : Set (CombFort H)} (h : p ∉ U) : IsOpen U :=
  fun hp ↦ (h hp).elim

private theorem isolated (x : X) : IsOpen ({pt (H := H) x} : Set (CombFort H)) :=
  off_p fun h ↦ ne_p x (Eq.symm h)

private theorem isClosed_of_small {U : Set (CombFort H)} (h : H.small (pt ⁻¹' U)) :
    IsClosed U := by
  refine ⟨fun _ ↦ ?_⟩
  rwa [compl_compl]

private theorem closure_iff {U : Set (CombFort H)} (h : p ∉ U) :
    p ∈ closure U ↔ ¬H.small (pt ⁻¹' U) := by
  refine ⟨fun hx hs ↦ h ((isClosed_of_small hs).closure_eq ▸ hx), fun hn ↦ ?_⟩
  by_contra hx
  have ho : IsOpen (closure U)ᶜ := isClosed_closure.isOpen_compl
  have hs := ho hx
  rw [compl_compl] at hs
  exact hn (H.small_mono (preimage_mono subset_closure) hs)

instance : T1Space (CombFort H) where
  t1 x := by
    rcases cases_pt x with rfl | ⟨y, rfl⟩
    · exact ⟨off_p fun h ↦ h rfl⟩
    · exact isClosed_of_small (H.small_mono (fun _ h ↦ inj h) (H.small_single y))

instance [Uncountable X] : AlmostDiscreteSpace (CombFort H) := by
  refine ⟨p, ?_, fun x hx ↦ ?_⟩
  · intro h
    have hs := H.small_count (h rfl)
    exact not_countable_univ (hs.mono fun x _ ↦ ne_p x)
  · obtain ⟨y, rfl⟩ := (cases_pt x).resolve_left hx
    exact isolated y

instance : LindelofSpace (CombFort H) := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  have hv : (U i)ᶜ.Countable := by
    refine ((H.small_count (ho i hi)).image pt).mono ?_
    intro z hz
    obtain ⟨x, rfl⟩ := (cases_pt z).resolve_left fun h ↦ hz (h.symm ▸ hi)
    exact ⟨x, hz, rfl⟩
  obtain ⟨J, hJ, hcov'⟩ := hv.isLindelof.elim_countable_subcover U ho fun z _ ↦ hcov (mem_univ z)
  refine ⟨insert i J, hJ.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hz⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov' hz)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hzj⟩

instance : CountablyTightSpace (CombFort H) := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases h : x ∈ A
  · exact ⟨_, singleton_subset_iff.mpr h, countable_singleton _, subset_closure rfl⟩
  rcases cases_pt x with rfl | ⟨b, rfl⟩
  · obtain ⟨t, ht, hc, hn⟩ := H.exists_countable_not_small ((closure_iff h).mp hx)
    have hs := image_subset_iff.mpr ht
    refine ⟨_, hs, hc.image _, (closure_iff (fun hp ↦ h (hs hp))).mpr ?_⟩
    rwa [preimage_image_eq t inj]
  · obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hx _ (isolated b) rfl
    exact (h ((mem_singleton_iff.mp hy) ▸ hm)).elim

instance : AnticompactSpace (CombFort H) := by
  refine ⟨fun K hk ↦ ?_⟩
  suffices hf : (pt ⁻¹' K).Finite by
    refine ((hf.image pt).insert p).subset fun x hx ↦ ?_
    rcases cases_pt x with rfl | ⟨y, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨y, hx, rfl⟩
  by_contra hn
  obtain ⟨t, ht, hi, hg⟩ := H.tall _ hn
  have hs : H.small t := ⟨0, fun _ ↦ 0, fun _ ↦ H.mono (fun _ h ↦ h.1) hg⟩
  have hc : IsClosed (pt (H := H) '' t) := by
    apply isClosed_of_small
    rwa [preimage_image_eq t inj]
  apply (hi.image (inj (H := H)).injOn)
  apply (hk.of_isClosed_subset hc (image_subset_iff.mpr ht)).finite
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  obtain ⟨y, hy, rfl⟩ := hx
  exact ⟨_, isolated y, inter_eq_left.mpr (singleton_subset_iff.mpr ⟨y, hy, rfl⟩)⟩

private theorem big_range [Uncountable X] (f : X → X) (hf : Function.Injective f) :
    p ∈ closure (range (pt (H := H) ∘ f)) := by
  refine (closure_iff (U := range (pt (H := H) ∘ f)) (fun ⟨x, hx⟩ ↦ ne_p _ hx)).mpr fun h ↦ ?_
  refine not_countable_univ (((H.small_count h).preimage hf).mono ?_)
  exact fun x _ ↦ ⟨x, rfl⟩

private theorem not_ed [Uncountable X] : ¬ExtremallyDisconnected (CombFort H) := by
  intro h
  have hm : #(X ⊕ X) = #X := by rw [mk_sum, lift_id, add_eq_self (aleph0_le_mk _)]
  obtain ⟨e⟩ := Cardinal.eq.mp hm
  let f := e ∘ Sum.inl
  let g := e ∘ Sum.inr
  have ho (v : X → X) : IsOpen (range (pt (H := H) ∘ v)) :=
    off_p fun ⟨x, hx⟩ ↦ ne_p _ hx
  have hd : Disjoint (range (pt (H := H) ∘ f)) (range (pt (H := H) ∘ g)) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    cases e.injective (inj hy)
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd
    (ho f) (ho g)) (big_range f (e.injective.comp Sum.inl_injective))
      (big_range g (e.injective.comp Sum.inr_injective))

variable {Y : Type} [Infinite Y] (G : TallFamily (Y → Bool))

private theorem binary_uncountable : Uncountable (Y → Bool) := by
  apply aleph0_lt_mk_iff.mp
  rw [mk_arrow, mk_bool, lift_id, lift_id]
  exact (aleph0_le_mk Y).trans_lt (cantor _)

/-- On a binary function space over an infinite set, the added point is nonisolated. -/
theorem almost_discrete : AlmostDiscreteSpace (CombFort G) := by
  have := binary_uncountable (Y := Y)
  infer_instance

/-- Splitting the underlying set into two equipotent parts gives disjoint open sets
whose closures both contain the added point. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected (CombFort G) := by
  have := binary_uncountable (Y := Y)
  exact not_ed

private theorem card : #(CombFort G) = 2 ^ #Y := by
  have := binary_uncountable (Y := Y)
  change #(Option (Y → Bool)) = _
  rw [mk_option, add_one_eq (aleph0_le_mk _), mk_arrow, mk_bool, lift_id, lift_id]

/-- First lift, of size continuum. -/
theorem cardinal_one : #(CombFort TallFamily.nat.lift) = 𝔠 := by
  rw [card, mk_nat]
  exact two_power_aleph0

/-- Second lift, of size the power set of the continuum. -/
theorem cardinal_two : #(CombFort TallFamily.nat.lift.lift) = 2 ^ 𝔠 := by
  rw [card, mk_arrow, mk_bool, lift_id, lift_id, mk_nat, two_power_aleph0]

/-- Third lift, exceeding the power set of the continuum. -/
theorem cardinal_three : ¬#(CombFort TallFamily.nat.lift.lift.lift) ≤ 2 ^ 𝔠 := by
  rw [card, mk_arrow, mk_bool, lift_id, lift_id, mk_arrow, mk_bool, lift_id, lift_id,
    mk_nat, two_power_aleph0]
  exact (cantor _).not_ge

end CombFort

end TopologyByExample
