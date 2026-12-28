/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Theorems.UniverseProperties.SouslinTree
import TopologyByExample.Theorems.SparseTwin002
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.Order.LeftRightNhds
import Mathlib.Topology.Order.Separable

/-!
# Ordered spaces with functionally countable deleted square

Under the Souslin hypothesis such spaces are separable. The main observation is that the
deleted square detects disjoint intervals, and even jumps in the order of the isolated points.
We apply the Souslin hypothesis twice, first to the isolated points in their own order topology,
then to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.OpenProblems.Resolved.OrderedDeleted

open SuslinLine QagtPartQ3

variable {I X : Type} [TopologicalSpace X]

private theorem countable_of_discrete_family [CompletelyRegularSpace X]
    (hc : IsFunctionallyCountable X) (U : I → Set X) (ho : ∀ i, IsOpen (U i))
    (hn : ∀ i, (U i).Nonempty) (hd : TopologyByExample.IsDiscreteFamily U) : Countable I := by
  classical
  choose x hx using hn
  choose f hf h0 h1 using fun i ↦ CompletelyRegularSpace.completely_regular (x i) _
    (ho i).isClosed_compl (not_not.mpr (hx i))
  have hcount (v : I → ℝ) : (range v).Countable := by
    let g (i : I) (y : X) := v i * (1 - (f i y : ℝ))
    have hgc (i : I) : Continuous (g i) :=
      continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hf i)))
    have hs (i : I) : support (g i) ⊆ U i := by
      intro y hy
      by_contra h
      exact hy (by simp [g, h1 i h])
    have hsum : Continuous fun y ↦ ∑ᶠ i, g i y :=
      continuous_finsum hgc (hd.locallyFinite.subset hs)
    refine (hc ⟨_, hsum⟩).mono ?_
    rintro _ ⟨i, rfl⟩
    refine ⟨x i, ?_⟩
    change ∑ᶠ j, g j (x i) = v i
    rw [finsum_eq_single _ i]
    · simp [g, h0]
    · intro j hji
      by_contra h
      exact disjoint_left.mp (hd.pairwiseDisjoint hji) (hs _ h) (hx i)
  rcases Embedding.total I ℝ with h | h
  · obtain ⟨e⟩ := h
    apply countable_univ_iff.mp
    simpa only [preimage_range] using (hcount e).preimage e.injective
  · obtain ⟨e⟩ := h
    have he := hcount (invFun e)
    rw [(leftInverse_invFun e.injective).surjective.range_eq] at he
    exact (not_countable_univ he).elim

variable [LinearOrder X] [OrderTopology X]

private abbrev P (X : Type) := {p : X × X | p.1 ≠ p.2}

/-- Open sets in the deleted square with nonoverlapping pair intervals form a discrete family. -/
private theorem countable_of_separated (hc : IsFunctionallyCountable (P X)) (U : I → Set (P X))
    (ho : ∀ i, IsOpen (U i)) (hn : ∀ i, (U i).Nonempty)
    (hlt : ∀ i, ∀ p ∈ U i, p.val.1 < p.val.2)
    (hs : ∀ i j, i ≠ j → ∀ p ∈ U i, ∀ q ∈ U j,
      p.val.2 ≤ q.val.1 ∨ q.val.2 ≤ p.val.1) : Countable I := by
  refine countable_of_discrete_family hc U ho hn fun p ↦ ?_
  rcases lt_or_gt_of_ne p.property with hp | hp
  · obtain ⟨A, B, ha, hb, hap, hbp, h⟩ := isOpen_prod_iff.mp
      (isOpen_lt (continuous_fst (X := X) (Y := X)) continuous_snd) _ _ hp
    refine ⟨Subtype.val ⁻¹' (A ×ˢ B), (ha.prod hb).preimage continuous_subtypeVal,
      ⟨hap, hbp⟩, ?_⟩
    rintro i j ⟨x, ⟨hxa, hxb⟩, hx⟩ ⟨y, ⟨hya, hyb⟩, hy⟩
    by_contra hij
    rcases hs i j hij x hx y hy with hl | hl
    · exact hl.not_gt (h (show (y.val.1, x.val.2) ∈ A ×ˢ B from ⟨hya, hxb⟩))
    · exact hl.not_gt (h (show (x.val.1, y.val.2) ∈ A ×ˢ B from ⟨hxa, hyb⟩))
  · refine ⟨{p : P X | p.val.2 < p.val.1},
      isOpen_lt (continuous_snd.comp continuous_subtypeVal)
        (continuous_fst.comp continuous_subtypeVal), hp, ?_⟩
    rintro i j ⟨x, h, hx⟩ -
    exact ((hlt i x hx).not_gt h).elim

/-- Convexity separates the intervals spanned by pairs belonging to disjoint convex sets. -/
private theorem nonoverlap {Y : Type} [LinearOrder Y] {A B : Set Y}
    (ha : A.OrdConnected) (hb : B.OrdConnected) (hd : Disjoint A B)
    {a b c d : Y} (ha' : a ∈ A) (hb' : b ∈ A) (hc' : c ∈ B) (hd' : d ∈ B) :
    b ≤ c ∨ d ≤ a := by
  by_contra! h
  rcases le_total a c with hac | hca
  · exact disjoint_left.mp hd (ha.out ha' hb' ⟨hac, h.1.le⟩) hc'
  · exact disjoint_left.mp hd ha' (hb.out hc' hd' ⟨hca, h.2.le⟩)

/-- It suffices to test disjoint families of nontrivial open convex sets and isolated points. -/
private theorem ccc_of_convex {Y : Type} [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y]
    (hi : {y : Y | IsOpen ({y} : Set Y)}.Countable)
    (h : ∀ {J : Type} (U : J → Set Y), (∀ i, IsOpen (U i)) → (∀ i, (U i).OrdConnected) →
      (∀ i, (U i).Nontrivial) → Pairwise (fun i j ↦ Disjoint (U i) (U j)) → Countable J) :
    OpenCcc Y := by
  classical
  intro F hF hd
  choose x hx using fun i : F ↦ (hF i.val i.property).2
  choose U ho hc hm hu using fun i : F ↦
    exists_isOpen_ordConnected_mem_subset (hF i.val i.property).1 (hx i)
  have hd' : Pairwise (fun i j ↦ Disjoint (U i) (U j)) := fun i j hij ↦
    (hd i.property j.property (fun h ↦ hij (Subtype.ext h))).mono (hu i) (hu j)
  have inj : Injective x := fun i j h ↦ by
    by_contra hne
    exact disjoint_left.mp (hd' hne) (hm i) (h.symm ▸ hm j)
  let A := {i : F | (U i).Nontrivial}
  have ha : A.Countable := countable_coe_iff.mp
    (h (fun i : A ↦ U i.val) (fun _ ↦ ho _) (fun _ ↦ hc _) (fun i ↦ i.property)
      fun _ _ hij ↦ hd' (fun h ↦ hij (Subtype.ext h)))
  apply countable_coe_iff.mp
  apply countable_univ_iff.mp
  refine (ha.union (hi.preimage inj)).mono fun i _ ↦ or_iff_not_imp_left.mpr fun hn ↦ ?_
  have hs : (U i).Subsingleton := not_nontrivial_iff.mp hn
  change IsOpen {x i}
  rw [← hs.eq_singleton_of_mem (hm i)]
  exact ho i

private theorem ccc_of_countable_isolated (hc : IsFunctionallyCountable (P X))
    (hi : {x : X | IsOpen ({x} : Set X)}.Countable) : OpenCcc X := by
  refine ccc_of_convex hi fun {J} U ho hcon hn hd ↦ ?_
  let V (i : J) := {p : P X | p.val.1 ∈ U i ∧ p.val.2 ∈ U i ∧ p.val.1 < p.val.2}
  refine countable_of_separated hc V (fun i ↦ ?_) (fun i ↦ ?_) (fun _ _ h ↦ h.2.2)
    (fun i j hij _ hp _ hq ↦ nonoverlap (hcon i) (hcon j) (hd hij) hp.1 hp.2.1 hq.1 hq.2.1)
  · exact ((ho i).preimage (continuous_fst.comp continuous_subtypeVal)).inter
      (((ho i).preimage (continuous_snd.comp continuous_subtypeVal)).inter
        (isOpen_lt (continuous_fst.comp continuous_subtypeVal)
          (continuous_snd.comp continuous_subtypeVal)))
  · obtain ⟨x, hx, y, hy, h⟩ := (hn i).exists_lt
    exact ⟨⟨(x, y), h.ne⟩, hx, hy, h⟩

variable {Y : Type} [LinearOrder Y]

private theorem countable_pairs (hc : IsFunctionallyCountable (P X)) {e : Y → X}
    (he : StrictMono e) (ho : ∀ y, IsOpen ({e y} : Set X))
    (a b : I → Y) (h : ∀ i, a i < b i) (hs : ∀ i j, i ≠ j → b i ≤ a j ∨ b j ≤ a i) :
    Countable I := by
  let p (i : I) : P X := ⟨(e (a i), e (b i)), (he (h i)).ne⟩
  refine countable_of_separated hc (fun i ↦ {p i}) (fun i ↦ ?_) (fun i ↦ singleton_nonempty _)
    (by rintro i _ rfl; exact he (h i)) ?_
  · convert ((ho (a i)).prod (ho (b i))).preimage
      (continuous_subtypeVal (p := fun x : X × X ↦ x.1 ≠ x.2)) using 1
    ext x
    simp [p, ← Subtype.val_inj, Prod.ext_iff]
  · rintro i j hij _ rfl _ rfl
    exact (hs i j hij).imp (fun h ↦ he.monotone h) (fun h ↦ he.monotone h)

private theorem countable_jumps (hc : IsFunctionallyCountable (P X)) {e : Y → X}
    (he : StrictMono e) (ho : ∀ y, IsOpen ({e y} : Set X)) :
    {y : Y | ∃ z, y ⋖ z}.Countable := by
  let A := {y : Y | ∃ z, y ⋖ z}
  choose z hz using fun y : A ↦ y.property
  refine countable_coe_iff.mp (countable_pairs hc he ho Subtype.val z
    (fun y ↦ (hz y).lt) fun i j hij ↦ ?_)
  rcases lt_or_gt_of_ne (show i.val ≠ j.val from fun h ↦ hij (Subtype.ext h)) with h | h
  · exact Or.inl (not_lt.mp fun h1 ↦ h.not_ge ((hz i).le_of_lt h1))
  · exact Or.inr (not_lt.mp fun h1 ↦ h.not_ge ((hz j).le_of_lt h1))

private theorem isolated_ccc [TopologicalSpace Y] [OrderTopology Y]
    (hc : IsFunctionallyCountable (P X)) {e : Y → X}
    (he : StrictMono e) (ho : ∀ y, IsOpen ({e y} : Set X)) : OpenCcc Y := by
  have hj := countable_jumps hc he ho
  refine ccc_of_convex ?_ fun {J} U _ hcon hn hd ↦ ?_
  · refine ((countable_isTop Y).union hj).mono fun y hy ↦ nhdsGT_eq_bot_iff.mp ?_
    rw [← notMem_closure_iff_nhdsWithin_eq_bot]
    intro h
    obtain ⟨x, hx, hxy⟩ := mem_closure_iff.mp h {y} hy rfl
    exact hxy.ne (mem_singleton_iff.mp hx).symm
  · choose a ha b hb hab using fun i ↦ (hn i).exists_lt
    exact countable_pairs hc he ho a b hab fun i j hij ↦
      nonoverlap (hcon i) (hcon j) (hd hij) (ha i) (hb i) (ha j) (hb j)

/-- A countable dense set, augmented by left endpoints of jumps, meets all half-open intervals. -/
private theorem cuts [TopologicalSpace Y] [OrderTopology Y] [Nonempty Y]
    (h : ¬ ExistsBinarySouslinTree) (hc : IsFunctionallyCountable (P X)) {e : Y → X}
    (he : StrictMono e) (ho : ∀ y, IsOpen ({e y} : Set X)) :
    ∃ d : ℕ → Y, ∀ a b, a < b → ∃ n, a ≤ d n ∧ d n < b := by
  have hs : SeparableSpace Y := by
    by_contra hn
    exact h (existsBinarySouslinTree_of_not_separable (isolated_ccc hc he ho) hn)
  obtain ⟨D, hD, hd⟩ := hs.exists_countable_dense
  obtain ⟨d, heq⟩ := (hD.union (countable_jumps hc he ho)).exists_eq_range
    (hd.nonempty.mono subset_union_left)
  refine ⟨d, fun a b hab ↦ ?_⟩
  by_cases hne : (Ioo a b).Nonempty
  · obtain ⟨c, hc, h'⟩ := hd.exists_mem_open isOpen_Ioo hne
    have hmem : c ∈ D ∪ {y : Y | ∃ z, y ⋖ z} := Or.inl hc
    rw [heq] at hmem
    obtain ⟨n, rfl⟩ := hmem
    exact ⟨n, h'.1.le, h'.2⟩
  · have hj : a ⋖ b := ⟨hab, fun c h₁ h₂ ↦ hne ⟨c, h₁, h₂⟩⟩
    have hmem : a ∈ D ∪ {y : Y | ∃ z, y ⋖ z} := Or.inr ⟨b, hj⟩
    rw [heq] at hmem
    obtain ⟨n, rfl⟩ := hmem
    exact ⟨n, le_rfl, hab⟩

omit [LinearOrder X] [OrderTopology X] in
private theorem countable_code (hc : IsFunctionallyCountable (P X))
    (f : X → ℕ → Bool) (hf : Continuous f) : (range f).Countable := by
  obtain ⟨g, -, hg, hinj⟩ :=
    (isClosed_univ (X := ℝ)).exists_nat_bool_injection_of_not_countable not_countable_univ
  rcases subsingleton_or_nontrivial X with h | h
  · exact countable_range _
  have hcount := hc ⟨fun p ↦ g (f p.val.1),
    hg.comp (hf.comp (continuous_fst.comp continuous_subtypeVal))⟩
  refine (hcount.preimage hinj).mono ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy⟩ := exists_ne x
  exact ⟨⟨(x, y), hy.symm⟩, rfl⟩

/-- The isolated points, in their own order topology, have countably many clopen cuts in
the ambient space that distinguish them. -/
private theorem countable_isolated (h : ¬ ExistsBinarySouslinTree)
    (hc : IsFunctionallyCountable (P X)) {e : Y → X}
    (he : StrictMono e) (ho : ∀ y, IsOpen ({e y} : Set X)) : Countable Y := by
  classical
  rcases isEmpty_or_nonempty Y with hY | hY
  · infer_instance
  let : TopologicalSpace Y := Preorder.topology Y
  have : OrderTopology Y := ⟨rfl⟩
  obtain ⟨d, hd⟩ := cuts h hc he ho
  let f (x : X) (n : ℕ) : Bool := decide (x ≤ e (d n))
  have hf : Continuous f := by
    refine continuous_pi fun n ↦ (continuous_bool_rng true).mpr ?_
    have hi : IsClopen (Iic (e (d n))) := by
      refine ⟨isClosed_Iic, ?_⟩
      rw [← Iio_union_right]
      exact isOpen_Iio.union (ho _)
    convert hi using 1
    ext x
    simp [f]
  have hne {a b} (hab : a < b) : f (e a) ≠ f (e b) := by
    obtain ⟨n, ha, hb⟩ := hd a b hab
    intro hn
    have h' := congrFun hn n
    simp [f, he.monotone ha, (he hb).not_ge] at h'
  have hinj : Injective (f ∘ e) := by
    intro a b heq
    rcases lt_trichotomy a b with hab | hab | hab
    · exact (hne hab heq).elim
    · exact hab
    · exact (hne hab heq.symm).elim
  exact countable_univ_iff.mp (((countable_code hc f hf).preimage hinj).mono
    fun y _ ↦ mem_range_self _)

/-- TBE-OP-3172, the affirmative direction under the Souslin hypothesis. -/
public theorem op3172 (h : ¬ ExistsBinarySouslinTree) :
    TkachukLotsPuncturedSquareFuncCountableSeparable := by
  rintro Z _ ⟨o, ho⟩ hc
  by_contra hn
  apply h
  refine existsBinarySouslinTree_of_not_separable (ccc_of_countable_isolated hc ?_) hn
  let A := {z : Z | IsOpen ({z} : Set Z)}
  exact countable_coe_iff.mp (countable_isolated h hc
    (e := (Subtype.val : A → Z)) (fun _ _ h ↦ h) (fun z ↦ z.property))

end TopologyByExample.OpenProblems.Resolved.OrderedDeleted
