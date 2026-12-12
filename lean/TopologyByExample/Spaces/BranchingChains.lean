/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableScottSobriety
public import TopologyByExample.Spaces.ManyChainsTop

/-!
# A countable coherent sober Scott space which is not Baire

For each finite subset s of the naturals take an increasing chain converging
to its own tip. Its nth point also lies below the tips labelled by inserting
one number at least n into s. Each tip is approached by other tips, while
compact sets can meet only finitely many chains away from their tips.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample.BranchingChains

/-- Each branch has countably many ordinary points and one tip. -/
inductive Point
  | tip (s : Finset ℕ)
  | pt (s : Finset ℕ) (n : ℕ)


open Point

instance : Countable Point := by
  let f : Point → Finset ℕ × Option ℕ
    | tip s => (s, none)
    | pt s n => (s, some n)
  have hf : Function.Injective f := by
    intro a b
    cases a <;> cases b <;> simp [f]
  exact hf.countable

instance : Nontrivial Point := ⟨tip ∅, pt ∅ 0, by simp⟩

/-- The order on the branching chains. -/
def rel : Point → Point → Prop
  | tip s, tip t => s = t
  | tip _, pt _ _ => False
  | pt s n, pt t m => s = t ∧ n ≤ m
  | pt s n, tip t => t = s ∨ ∃ k ≥ n, t = insert k s

variable {s t : Finset ℕ} {n m : ℕ} {x y z : Point}

private theorem rel_self (x : Point) : rel x x := by cases x <;> simp [rel]

private theorem rel_trans (h : rel x y) (g : rel y z) : rel x z := by
  cases x <;> cases y <;> cases z <;> simp only [rel] at *
  · exact h.trans g
  · rw [← g]
    exact h
  · obtain ⟨rfl, h⟩ := h
    exact g.imp_right fun ⟨k, hk, he⟩ ↦ ⟨k, h.trans hk, he⟩
  · exact ⟨h.1.trans g.1, h.2.trans g.2⟩

private theorem rel_antisymm (h : rel x y) (g : rel y x) : x = y := by
  cases x <;> cases y <;> simp only [rel] at *
  · exact congrArg tip h
  · rw [h.1, le_antisymm h.2 g.2]

private theorem rel_all {x : Point} (h : ∀ n, rel (pt s n) x) : rel (tip s) x := by
  cases x with
  | pt t m => exact (Nat.not_succ_le_self m (h (m+1)).2).elim
  | tip t =>
    rcases h (t.sup id + 1) with he | ⟨k, hk, ht⟩
    · exact he.symm
    have hle : k ≤ t.sup id := Finset.le_sup (f := id) (ht ▸ Finset.mem_insert_self _ _ : k ∈ t)
    omega

/-- An upper set is open when it contains a point of each chain whose tip it contains. -/
instance : TopologicalSpace Point where
  IsOpen U := (∀ x ∈ U, ∀ y, rel x y → y ∈ U) ∧ (∀ s, tip s ∈ U → ∃ n, pt s n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun _ hx _ h ↦ ⟨hu.1 _ hx.1 _ h, hv.1 _ hx.2 _ h⟩, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 s hs.1
    obtain ⟨m, hm⟩ := hv.2 s hs.2
    exact ⟨max n m, hu.1 _ hn _ ⟨rfl, le_max_left _ _⟩, hv.1 _ hm _ ⟨rfl, le_max_right _ _⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun _ ⟨u, hu, hx⟩ _ h ↦ ⟨u, hu, (hs u hu).1 _ hx _ h⟩, ?_⟩
    rintro s ⟨u, hu, hx⟩
    obtain ⟨n, hn⟩ := (hs u hu).2 s hx
    exact ⟨n, u, hu, hn⟩

/-- The order is the specialisation order of this topology. -/
theorem spec_iff : SpecLE x y ↔ rel x y := by
  rw [specLE_iff_forall_isOpen]
  refine ⟨fun h ↦ ?_, fun g _ ho hx ↦ ho.1 _ hx _ g⟩
  have ho : IsOpen {z | ¬rel z y} := by
    refine ⟨fun a ha b hab hby ↦ ha (rel_trans hab hby), fun s hs ↦ ?_⟩
    exact not_forall.mp (fun g ↦ hs (rel_all g))
  by_contra hn
  exact h _ ho hn (rel_self y)

instance : T0Space Point := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  rel_antisymm (spec_iff.mp (specLE_iff_specializes.mpr h.symm.specializes))
    (spec_iff.mp (specLE_iff_specializes.mpr h.specializes))

private theorem directed_sup {D : Set Point} (hne : D.Nonempty) (hd : DirectedOn SpecLE D)
    (hx : IsSpecLUB D x) (hn : x ∉ D) :
    ∃ s, x = tip s ∧ ∀ n, ∃ m ≥ n, pt s m ∈ D := by
  have no (s) : tip s ∉ D := by
    intro hs
    have he : x = tip s := by
      have h := spec_iff.mp (hx.1 _ hs)
      cases x with
      | pt _ _ => contradiction
      | tip t => exact congrArg tip (Eq.symm h)
    exact hn (he.symm ▸ hs)
  obtain ⟨a, ha⟩ := hne
  cases a with
  | tip s => exact (no s ha).elim
  | pt s k =>
    have sub (d) (h : d ∈ D) : ∃ j, d = pt s j := by
      obtain ⟨b, hb, h₁, h₂⟩ := hd _ ha _ h
      cases b with
      | tip t => exact (no t hb).elim
      | pt t m =>
        have h₃ : s = t := (spec_iff.mp h₁).1
        subst t
        cases d with
        | tip t => exact (no t h).elim
        | pt t n => exact ⟨n, by rw [(show t = s from (spec_iff.mp h₂).1)]⟩
    have late (n) : ∃ m ≥ n, pt s m ∈ D := by
      by_contra! g
      have hf : {j | pt s j ∈ D}.Finite := (finite_lt_nat n).subset fun j hj ↦
        lt_of_not_ge fun h ↦ g j h hj
      obtain ⟨l, hl, hmax⟩ := hf.exists_maximal ⟨k, ha⟩
      have he : x = pt s l := SpecLE.antisymm (hx.2 _ (by
        intro d h
        obtain ⟨j, rfl⟩ := sub d h
        exact spec_iff.mpr ⟨rfl, le_of_not_gt fun h' ↦ h'.not_ge (hmax h h'.le)⟩)) (hx.1 _ hl)
      exact hn (he.symm ▸ hl)
    refine ⟨s, SpecLE.antisymm (hx.2 _ ?_) (spec_iff.mpr (rel_all ?_)), late⟩
    · intro d h
      obtain ⟨j, rfl⟩ := sub d h
      exact spec_iff.mpr (Or.inl rfl)
    · intro n
      obtain ⟨m, hm, h⟩ := late n
      exact rel_trans (y := pt s m) ⟨rfl, hm⟩ (spec_iff.mp (hx.1 _ h))

/-- Every directed set without a greatest element is cofinal in a single chain. -/
instance : ScottTopologySpace Point where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd a ha hu ↦ ?_⟩
      by_cases h : a ∈ D
      · exact ⟨_, h, hu⟩
      obtain ⟨s, rfl, hs⟩ := directed_sup hn hd ha h
      obtain ⟨n, hn⟩ := ho.2 s hu
      obtain ⟨m, hm, hD⟩ := hs n
      exact ⟨_, hD, ho.1 _ hn _ ⟨rfl, hm⟩⟩
    · rintro ⟨hu, hd⟩
      refine ⟨fun _ hx _ h ↦ isSaturated_iff_forall_specLE.mp hu _ hx _ (spec_iff.mpr h),
        fun s hs ↦ ?_⟩
      have hdir : DirectedOn SpecLE (range (pt s)) := by
        rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
        exact ⟨_, mem_range_self (max i j), spec_iff.mpr ⟨rfl, le_max_left _ _⟩,
          spec_iff.mpr ⟨rfl, le_max_right _ _⟩⟩
      have hl : IsSpecLUB (range (pt s)) (tip s) := by
        constructor
        · rintro _ ⟨n, rfl⟩
          exact spec_iff.mpr (Or.inl rfl)
        · exact fun _ h ↦ spec_iff.mpr (rel_all fun n ↦ spec_iff.mp (h _ (mem_range_self n)))
      obtain ⟨_, ⟨n, rfl⟩, hh⟩ := hd _ (range_nonempty _) hdir _ hl hs
      exact ⟨n, hh⟩

/-- The index of a point. -/
def index : Point → Finset ℕ
  | tip s => s
  | pt s _ => s

private theorem below_tip (x : Point) : rel x (tip (index x)) := by
  cases x <;> simp [rel, index]

private theorem spread {U : Set Point} (ho : IsOpen U) (hne : U.Nonempty) (S : Set (Finset ℕ))
    (hf : S.Finite) : ∃ t ∉ S, ∃ i, pt t i ∈ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨n, hn⟩ := ho.2 _ (ho.1 _ hx _ (below_tip x))
  obtain ⟨k, hk⟩ := (hf.biUnion fun s _ ↦ s.finite_toSet).bddAbove
  let t := insert (max n (k+1)) (index x)
  have ht : t ∉ S := fun h ↦ (Nat.not_succ_le_self k)
    ((le_max_right _ _).trans (hk (mem_iUnion₂.mpr ⟨t, h, Finset.mem_insert_self _ _⟩)))
  exact ⟨t, ht, ho.2 t (ho.1 _ hn _ (Or.inr ⟨_, le_max_left _ _, rfl⟩))⟩

/-- No finite set generates a neighbourhood by taking its upward closure. -/
theorem not_coreCompact : ¬CoreCompactSpace Point := by
  intro h
  obtain ⟨V, hv, hx, hw⟩ :=
    h.exists_wayBelowOpen univ isOpen_univ (tip ∅) trivial
  obtain ⟨F, hf, -, hs⟩ := CountableScott.finite_approximation isOpen_univ countable_univ hw
  obtain ⟨t, ht, n, hn⟩ := spread hv ⟨_, hx⟩ _ (hf.image index)
  obtain ⟨x, hxf, hxt⟩ := mem_saturation_iff.mp (hs hn)
  apply ht
  refine ⟨x, hxf, ?_⟩
  cases x with
  | tip _ => exact (spec_iff.mp hxt).elim
  | pt _ _ => exact (spec_iff.mp hxt).1

/-- Every singleton is nowhere dense, so the space is meagre in itself. -/
theorem not_baire : ¬BaireSpace Point := by
  intro h
  apply not_isMeagre_univ_of_baireSpace (X := Point)
  rw [← iUnion_of_singleton Point]
  refine isMeagre_iUnion fun x ↦ IsNowhereDense.isMeagre ?_
  change interior (closure {x}) = ∅
  by_contra hn
  obtain ⟨a, ha⟩ := Set.ne_empty_iff_nonempty.mp hn
  have hu : IsOpen (interior (closure {x})) := isOpen_interior
  have hh := hu.1 a ha _ (below_tip a)
  have eq (s : Finset ℕ) (hs : tip s ∈ interior (closure {x})) : s = index x := by
    have le := spec_iff.mp (interior_subset hs)
    cases x with
    | pt _ _ => exact le.elim
    | tip _ => exact le
  obtain ⟨s, hs, k, hk⟩ := spread hu ⟨_, hh⟩ _ (finite_singleton (index x))
  exact hs (eq s (hu.1 _ hk _ (Or.inl rfl)))

/-- Only finitely many chains can meet a compact set away from their tips. -/
theorem finite_chains {K : Set Point} (hk : IsCompact K) :
    {s | ∃ n, pt s n ∈ K}.Finite := by
  classical
  let S := {s | ∃ n, pt s n ∈ K}
  let f (s : Finset ℕ) := if h : s ∈ S then Exists.choose h else 0
  let U (F : Finset (Finset ℕ)) := {x | ∀ s n, x = pt s n → s ∈ F ∨ f s < n}
  have ho F : IsOpen (U F) := by
    refine ⟨fun a ha b hab ↦ ?_, fun s _ ↦ ⟨f s + 1, ?_⟩⟩
    · rintro t m rfl
      cases a with
      | tip _ => exact hab.elim
      | pt s n =>
        obtain ⟨rfl, hle⟩ := hab
        exact (ha s n rfl).imp_right fun h ↦ h.trans_le hle
    · rintro t k he
      cases he
      exact Or.inr (Nat.lt_succ_self _)
  have cov : K ⊆ ⋃ F, U F := by
    intro a _
    refine mem_iUnion.mpr ⟨{index a}, ?_⟩
    rintro s n rfl
    exact Or.inl (Finset.mem_singleton_self _)
  have dir : Directed (· ⊆ ·) U := by
    intro F G
    refine ⟨F ∪ G, fun x hx s n he ↦ ?_, fun x hx s n he ↦ ?_⟩
    · exact (hx s n he).imp_left (Finset.mem_union_left _)
    · exact (hx s n he).imp_left (Finset.mem_union_right _)
  obtain ⟨F, hf⟩ := hk.elim_directed_cover U ho cov dir
  refine F.finite_toSet.subset fun s hs ↦ ?_
  have hm : pt s (f s) ∈ K := by
    unfold f
    rw [dite_eq_left hs]
    exact Exists.choose_spec hs
  exact (hf hm s _ rfl).resolve_right (lt_irrefl _)

/-- There is a nonmaximal point on every branch. -/
theorem not_compact : ¬ CompactSpace Point := by
  intro h
  apply Set.infinite_univ (α := Finset ℕ)
  exact (finite_chains isCompact_univ).subset fun s _ ↦ ⟨0, trivial⟩

/-- All tips above a point satisfy the specified predicate. -/
private def liftTips (P : Finset ℕ → Prop) : Set Point :=
  {x | ∀ t, rel x (tip t) → P t}

private theorem open_liftTips {P : Finset ℕ → Prop}
    (h : ∀ s, P s → ∃ n, ∀ k ≥ n, P (insert k s)) : IsOpen (liftTips P) := by
  refine ⟨fun _ hx _ hxy t ht ↦ hx t (rel_trans hxy ht), fun s hs ↦ ?_⟩
  obtain ⟨n, hn⟩ := h s (hs s rfl)
  refine ⟨n, fun t ht ↦ ?_⟩
  rcases ht with rfl | ⟨k, hk, rfl⟩
  · exact hs _ rfl
  · exact hn k hk

/-- Distinct tips have disjoint open neighbourhoods in the whole space. -/
theorem separate_tips (hne : s ≠ t) :
    ∃ U V : Set Point, IsOpen U ∧ IsOpen V ∧ tip s ∈ U ∧ tip t ∈ V ∧ Disjoint U V := by
  obtain ⟨k, hk⟩ : ∃ k, ¬(k ∈ s ↔ k ∈ t) := not_forall.mp (fun h ↦ hne (Finset.ext h))
  let U (a : Finset ℕ) := liftTips (fun b ↦ k ∈ a ↔ k ∈ b)
  have ho (a) : IsOpen (U a) := by
    refine open_liftTips fun b hb ↦ ⟨k+1, fun l hl ↦ ?_⟩
    simpa [ne_of_lt (show k < l from hl)] using hb
  have hm (a) : tip a ∈ U a := fun b he ↦ by rw [show a = b from he]
  exact ⟨U s, U t, ho s, ho t, hm s, hm t, disjoint_left.mpr fun a ha hb ↦
    hk ((ha _ (below_tip a)).trans (hb _ (below_tip a)).symm)⟩

instance : T2Space (range tip) where
  t2 := by
    rintro ⟨_, s, rfl⟩ ⟨_, t, rfl⟩ hne
    obtain ⟨U, V, ho, hv, hs, ht, hd⟩ := separate_tips (s := s) (t := t)
      (fun h ↦ hne (Subtype.ext (congrArg tip h)))
    exact ⟨_, _, ho.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal, hs, ht,
      hd.preimage _⟩

private theorem compact_tips_above (x : Point) :
    IsCompact {y | ∃ t, y = tip t ∧ rel x (tip t)} := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ⟨_, rfl, below_tip x⟩)
  obtain ⟨n, hn⟩ := (ho i).2 _ hi
  have part : IsCompact ({y | ∃ t, y = tip t ∧ rel x (tip t)} ∩
      (fun k ↦ tip (insert k (index x))) '' Iio n) :=
    (((finite_lt_nat n).image _).inter_of_right _).isCompact
  obtain ⟨F, hF⟩ := part.elim_finite_subcover U ho (inter_subset_left.trans hc)
  refine ⟨insert i F, ?_⟩
  rintro y hy
  have small : y ∈ (fun k ↦ tip (insert k (index x))) '' Iio n →
      y ∈ ⋃ j ∈ insert i F, U j := by
    intro h
    obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hF ⟨hy, h⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hj'⟩
  obtain ⟨t, rfl, ht⟩ := hy
  cases x with
  | tip s =>
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, (show s = t from ht) ▸ hi⟩
  | pt s m =>
    rcases ht with rfl | ⟨k, -, rfl⟩
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
    rcases lt_or_ge k n with hk | hk
    · exact small ⟨k, hk, rfl⟩
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, (ho i).1 _ hn _ (Or.inr ⟨k, hk, rfl⟩)⟩

/-- The maximal points in any compact saturated subset form a compact set. -/
theorem compact_tips {K : Set Point} (hk : IsCompact K) (hs : IsSaturated K) :
    IsCompact (K ∩ range tip) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  let V (F : Finset ι) := liftTips fun t ↦ tip t ∈ ⋃ i ∈ F, U i
  have hv (F) : IsOpen (V F) := by
    apply open_liftTips
    intro s h
    have op := isOpen_biUnion (s := (F : Set ι)) fun i _ ↦ ho i
    obtain ⟨n, hn⟩ := op.2 s h
    exact ⟨n, fun k hk ↦ op.1 _ hn _ (Or.inr ⟨k, hk, rfl⟩)⟩
  have cover : K ⊆ ⋃ F, V F := by
    intro x hx
    obtain ⟨F, hf⟩ := (compact_tips_above x).elim_finite_subcover U ho (by
      rintro _ ⟨t, rfl, ht⟩
      exact hc ⟨isSaturated_iff_forall_specLE.mp hs _ hx _ (spec_iff.mpr ht), mem_range_self _⟩)
    exact mem_iUnion.mpr ⟨F, fun t ht ↦ hf ⟨t, rfl, ht⟩⟩
  have hm : Monotone V := by
    intro F G h a ha t ht
    obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (ha t ht)
    exact mem_iUnion₂.mpr ⟨i, h hi, hu⟩
  obtain ⟨F, hf⟩ := hk.elim_directed_cover V hv cover hm.directed_le
  refine ⟨F, ?_⟩
  rintro _ ⟨hx, t, rfl⟩
  exact hf hx t rfl

instance : CoherentSpace Point where
  isCompact_inter K L hk hs hl ht := by
    have aux (A : Set Point) (ha : IsCompact A) (hu : IsSaturated A) :
        IsCompact ((Subtype.val : range tip → Point) ⁻¹' A) := by
      rw [IsInducing.subtypeVal.isCompact_iff, image_preimage_eq_inter_range,
        Subtype.range_val]
      exact compact_tips ha hu
    have hm : IsCompact ((K ∩ L) ∩ range tip) := by
      rw [← Subtype.range_val (s := range tip), ← image_preimage_eq_inter_range, preimage_inter]
      exact ((aux K hk hs).inter_right (aux L hl ht).isClosed).image continuous_subtypeVal
    let S := {s | ∃ n, pt s n ∈ K}
    have hf : S.Finite := finite_chains hk
    let A := K ∩ L
    have he : A = (A ∩ range tip) ∪ ⋃ s ∈ S, A ∩ range (pt s) := by
      refine Subset.antisymm ?_ (union_subset inter_subset_left
        (iUnion₂_subset fun _ _ ↦ inter_subset_left))
      intro a ha
      cases a with
      | tip s => exact Or.inl ⟨ha, mem_range_self _⟩
      | pt s n => exact Or.inr (mem_iUnion₂.mpr ⟨s, ⟨n, ha.1⟩, ha, n, rfl⟩)
    change IsCompact A
    rw [he]
    exact hm.union (hf.isCompact_biUnion fun s _ ↦ compact_inter_range_of_specLE A (pt s)
      (fun _ _ h ↦ spec_iff.mpr ⟨rfl, h⟩))

/-- An irreducible closed set has at most one tip. A point below no such
tip gives a maximal ordinary point that can be removed while preserving
closedness, so its closure already fills the set. -/
instance : SoberSpace Point where
  toT0Space := inferInstance
  sober {F} hi hc := by
    have low {x y} (hy : y ∈ F) (hxy : rel x y) : x ∈ F :=
      closure_minimal (singleton_subset_iff.mpr hy) hc (spec_iff.mpr hxy)
    by_cases all : ∀ x ∈ F, ∃ s, tip s ∈ F ∧ rel x (tip s)
    · obtain ⟨a, ha⟩ := hi.nonempty
      obtain ⟨s, hs, -⟩ := all a ha
      refine ⟨tip s, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hs) hc) ?_⟩
      intro x hx
      obtain ⟨t, ht, hxt⟩ := all x hx
      by_cases he : s = t
      · exact spec_iff.mpr (he.symm ▸ hxt)
      obtain ⟨U, V, hu, hv, hsu, htv, hd⟩ := separate_tips he
      obtain ⟨z, -, hz⟩ := hi.isPreirreducible U V hu hv ⟨_, hs, hsu⟩ ⟨_, ht, htv⟩
      exact (disjoint_left.mp hd hz.1 hz.2).elim
    push Not at all
    obtain ⟨x, hx, hnt⟩ := all
    cases x with
    | tip s => exact (hnt s hx rfl).elim
    | pt s n =>
      obtain ⟨m, hm⟩ := hc.isOpen_compl.2 s (fun h ↦ hnt s h (Or.inl rfl))
      have hf : {j | pt s j ∈ F}.Finite := (finite_lt_nat m).subset fun j hj ↦
        lt_of_not_ge fun h ↦ hm (low hj ⟨rfl, h⟩)
      obtain ⟨l, hl, hmax⟩ := hf.exists_maximal ⟨n, hx⟩
      have hnl : n ≤ l := le_of_not_gt fun h ↦ h.not_ge (hmax hx h.le)
      have hrem : IsClosed (F \ {pt s l}) := by
        rw [← isOpen_compl_iff]
        refine ⟨fun a ha b hab ⟨hb, hne⟩ ↦ ha ⟨low hb hab, ?_⟩, fun t ht ↦ ?_⟩
        · rintro rfl
          cases b with
          | tip u => exact hnt u hb (rel_trans (y := pt s l) ⟨rfl, hnl⟩ hab)
          | pt u v =>
            obtain ⟨rfl, hlv⟩ := hab
            exact hne (congrArg (pt s) (le_antisymm (hmax hb hlv) hlv))
        · obtain ⟨j, hj⟩ := hc.isOpen_compl.2 t (fun h ↦ ht ⟨h, by simp⟩)
          exact ⟨j, fun he ↦ hj he.1⟩
      refine ⟨pt s l, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hl) hc) ?_⟩
      refine ((isPreirreducible_iff_isClosed_union_isClosed.mp hi.isPreirreducible) _ _
        isClosed_closure hrem ?_).resolve_right (fun hs ↦ (hs hl).2 rfl)
      intro y hy
      by_cases he : y = pt s l
      · exact Or.inl (he.symm ▸ subset_closure (mem_singleton _))
      exact Or.inr ⟨hy, he⟩

end TopologyByExample.BranchingChains
