/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Labelled rectangles in the integer lattice

A point has a corner in the integer lattice and a real labelling, zero
sufficiently far to the southwest. Regard it as specifying only the labels
weakly southwest of its corner. Give the preorder of extension its upper
set topology. A spare real coordinate permits injective paths.

Any two points have a common restriction. Every principal open is regular
open, since a missing corner can always be assigned a conflicting label.
On the other hand, imposing two incomparable corners leaves a new corner
free to take infinitely many different labels. This obstructs coherence.

The space is homogeneous under translations of the lattice and of the
labels. It is locally compact and meagre. Its countable power retains
semiregularity and ultraconnectedness but has no compact neighbourhoods.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Rectangles

open FrontierMined Topology.IsUpperSet

private abbrev Grid := ℤ × ℤ

@[ext] private structure X where
  h : Grid
  f : Grid → ℝ
  r : ℝ
  small : ∃ a, ∀ i ≤ a, f i = 0

private instance : Preorder X where
  le x y := x.h ≤ y.h ∧ ∀ i ≤ x.h, x.f i = y.f i
  le_refl x := ⟨le_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k :=
    ⟨h.1.trans k.1, fun i hi ↦ (h.2 i hi).trans (k.2 i (hi.trans h.1))⟩

private instance : TopologicalSpace X := Topology.upperSet _
private instance : Topology.IsUpperSet X := ⟨rfl⟩

private def blank (a : Grid) : X := ⟨a, 0, 0, 0, fun _ _ ↦ rfl⟩

private theorem low (x : X) : ∃ a, blank a ≤ x := by
  obtain ⟨a, ha⟩ := x.small
  exact ⟨a ⊓ x.h, inf_le_right, fun i hi ↦ (ha i (hi.trans inf_le_left)).symm⟩

private theorem down {a b : Grid} (h : a ≤ b) : blank a ≤ blank b :=
  ⟨h, fun _ _ ↦ rfl⟩

private theorem common (x y : X) : ∃ z, z ≤ x ∧ z ≤ y := by
  obtain ⟨a, ha⟩ := low x
  obtain ⟨b, hb⟩ := low y
  exact ⟨blank (a ⊓ b), (down inf_le_left).trans ha, (down inf_le_right).trans hb⟩

private instance : UltraconnectedSpace X := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  obtain ⟨z, hx, hy⟩ := common x y
  exact ⟨z, specializes_iff_le.mpr hx, specializes_iff_le.mpr hy⟩

private theorem cone_open (x : X) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_compact (x : X) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

private instance : LocallyCompactSpace X where
  local_compact_nhds x U hu := by
    obtain ⟨V, h, hv, hx⟩ := mem_nhds_iff.mp hu
    exact ⟨_, (cone_open x).mem_nhds self_mem_Ici,
      fun _ hy ↦ h (isOpen_iff_isUpperSet.mp hv hy hx), cone_compact x⟩

private instance : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace

private theorem change_label (x : X) (a : Grid) (r : ℝ) :
    ∃ y : X, y.h = x.h ⊔ a ∧ y.f = Function.update x.f a r := by
  refine ⟨⟨_, _, 0, ?_⟩, rfl, rfl⟩
  obtain ⟨b, hb⟩ := x.small
  refine ⟨b ⊓ (a.1 - 1, a.2), fun i hi ↦ ?_⟩
  have hne : i ≠ a := by
    rintro rfl
    exact (sub_one_lt _).not_ge (hi.trans inf_le_right).1
  change Function.update x.f a r i = 0
  rw [Function.update_of_ne hne]
  exact hb i (hi.trans inf_le_left)

private theorem cone_regular (x : X) : IsRegularOpen (Ici x) := by
  refine Subset.antisymm ?_ ((cone_open x).subset_interior_iff.mpr subset_closure)
  intro y hy
  have hup (z : X) (hz : y ≤ z) : ∃ w, z ≤ w ∧ x ≤ w := by
    have hc : z ∈ closure (Ici x) := interior_subset
      (isOpen_iff_isUpperSet.mp isOpen_interior hz hy)
    exact mem_closure_iff.mp hc _ (cone_open z) self_mem_Ici
  have hxy : x.h ≤ y.h := by
    by_contra h
    obtain ⟨z, he, hf⟩ := change_label y x.h (x.f x.h + 1)
    have hyz : y ≤ z := by
      refine ⟨he.symm ▸ le_sup_left, fun i hi ↦ ?_⟩
      rw [hf, Function.update_of_ne (show i ≠ x.h from fun e ↦ h (e ▸ hi))]
    obtain ⟨w, hz, hx⟩ := hup z hyz
    have hd := (hz.2 x.h (he.symm ▸ le_sup_right)).trans (hx.2 x.h le_rfl).symm
    rw [hf, Function.update_self] at hd
    exact (lt_add_one _).ne' hd
  obtain ⟨w, h₁, h₂⟩ := hup y le_rfl
  exact ⟨hxy, fun i hi ↦ (h₂.2 i hi).trans (h₁.2 i (hi.trans hxy)).symm⟩

private instance : SemiregularSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  exact fun x U hx hu ↦ ⟨_, cone_regular x, self_mem_Ici,
    fun _ hy ↦ isOpen_iff_isUpperSet.mp hu hy hx⟩


private theorem height {x y : X} (h : x ≤ y) : x.h ≤ y.h := h.1

private theorem agree {x y : X} (h : x ≤ y) (i : Grid) (hi : i ≤ x.h) :
    x.f i = y.f i := h.2 i hi

private theorem grid_sub {a b c : Grid} (h : a ≤ b + c) : a - c ≤ b :=
  ⟨sub_le_iff_le_add.mpr h.1, sub_le_iff_le_add.mpr h.2⟩

private def shift (x y z : X) : X where
  h := z.h + (y.h - x.h)
  f i := z.f (i - (y.h - x.h)) - x.f (i - (y.h - x.h)) + y.f i
  r := z.r - x.r + y.r
  small := by
    obtain ⟨a, ha⟩ := x.small
    obtain ⟨b, hb⟩ := y.small
    obtain ⟨c, hc⟩ := z.small
    refine ⟨b ⊓ ((a ⊓ c) + (y.h - x.h)), fun i hi ↦ ?_⟩
    have hs := grid_sub (hi.trans inf_le_right)
    rw [ha _ (hs.trans inf_le_left), hb _ (hi.trans inf_le_left), hc _ (hs.trans inf_le_right)]
    simp

private theorem shift_cont (x y : X) : Continuous (shift x y) := by
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_isUpperSet.mpr
  intro z w h hz
  refine isOpen_iff_isUpperSet.mp hu (show shift x y z ≤ shift x y w from ?_) hz
  refine ⟨⟨add_le_add_left (height h).1 _, add_le_add_left (height h).2 _⟩, fun i hi ↦ ?_⟩
  have he := agree h _ (grid_sub (show i ≤ z.h + (y.h - x.h) from hi))
  simp only [shift, he]

private theorem shift_inv (x y : X) : Function.LeftInverse (shift y x) (shift x y) := by
  intro z
  have h (i : Grid) : i - (x.h - y.h) - (y.h - x.h) = i := by abel
  apply X.ext
  · dsimp [shift]; abel
  · funext i
    simp [shift, h]
  · simp [shift]

private instance : HomogeneousSpace X where
  out x y := by
    refine ⟨{
      toFun := shift x y
      invFun := shift y x
      left_inv := shift_inv x y
      right_inv := shift_inv y x
      continuous_toFun := shift_cont x y
      continuous_invFun := shift_cont y x }, ?_⟩
    change shift x y x = y
    apply X.ext
    · dsimp [shift]; abel
    · funext i; simp [shift]
    · simp [shift]

private def slice (a : Grid) (r : ℝ) : Set X := {x | a ≤ x.h ∧ x.f a = r}

private theorem slice_open (a : Grid) (r : ℝ) : IsOpen (slice a r) :=
  isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ ⟨k.1.trans (height h), (agree h a k.1).symm.trans k.2⟩

private theorem marked (a : Grid) (r : ℝ) :
    ∃ y ∈ slice a r, ∀ b ≤ a, b ≠ a → blank b ≤ y := by
  obtain ⟨y, hy, hf⟩ := change_label (blank a) a r
  have he : y.h = a := hy.trans (sup_idem _)
  refine ⟨y, ⟨he.ge, by rw [hf, Function.update_self]⟩, fun b hb hn ↦
    ⟨hb.trans he.ge, fun i hi ↦ ?_⟩⟩
  have hne : i ≠ a := fun h ↦ hn (le_antisymm hb (h ▸ hi))
  rw [hf, Function.update_of_ne hne]
  rfl

private theorem not_ccc : ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hn (r) : (slice 0 r).Nonempty := (marked 0 r).imp fun _ h ↦ h.1
  have hs : (range (slice 0)).Countable := by
    apply h
    · rintro _ ⟨r, rfl⟩
      exact ⟨slice_open _ _, hn r⟩
    · rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hrs
      exact disjoint_left.mpr fun _ hr ht ↦ hrs (congrArg (slice 0) (hr.2.symm.trans ht.2))
  have hi : Function.Injective (slice 0) := by
    intro r s he
    obtain ⟨x, hx⟩ := hn r
    exact hx.2.symm.trans (show x ∈ slice 0 s from he ▸ hx).2
  exact not_countable_univ (by simpa using hs.preimage hi)

private theorem not_irred : ¬PreirreducibleSpace X :=
  fun _ ↦ not_ccc countableChainCondition_of_preirreducibleSpace

private theorem not_extreme : ¬ExtremallyDisconnected X :=
  fun _ ↦ not_irred preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

private theorem not_regular : ¬RegularSpace X := by
  intro h
  have : IndiscreteTopology X := indiscreteTopology_of_ultraconnectedSpace_of_r0Space
  exact not_irred inferInstance

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  let a : Grid := (1, 0)
  let b : Grid := (0, 1)
  let c := a ⊔ b
  have hk := h.isCompact_inter _ _ (cone_compact (blank a)) (IsOpen.isSaturated (cone_open _))
    (cone_compact (blank b)) (IsOpen.isSaturated (cone_open _))
  have hc : Ici (blank a) ∩ Ici (blank b) ⊆ ⋃ r, slice c r :=
    fun x hx ↦ mem_iUnion.mpr ⟨x.f c, sup_le hx.1.1 hx.2.1, rfl⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ (slice_open c) hc
  obtain ⟨r, hr⟩ := Infinite.exists_notMem_finset s
  obtain ⟨y, hy, hY⟩ := marked c r
  obtain ⟨t, ht, ht'⟩ := mem_iUnion₂.mp (hs (show y ∈ Ici (blank a) ∩ Ici (blank b) from
    ⟨hY a le_sup_left (by decide), hY b le_sup_right (by decide)⟩))
  exact hr ((ht'.2.symm.trans hy.2) ▸ ht)


private instance : SigmaCompactSpace X where
  isSigmaCompact_univ := by
    have he : (⋃ a, Ici (blank a)) = Set.univ :=
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr (low x)
    rw [← he]
    exact isSigmaCompact_iUnion_of_isCompact _ fun a ↦ cone_compact (blank a)

private theorem not_closed_compact {K : Set X} (hk : IsCompact K) (hc : IsClosed K)
    (hn : K.Nonempty) : False := by
  obtain ⟨x, hx⟩ := hn
  let U (n : ℤ) := {y : X | n ≤ y.h.1}
  have ho (n) : IsOpen (U n) :=
    isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ le_trans k (height h).1
  have hcov : K ⊆ ⋃ n, U n := fun y _ ↦ mem_iUnion.mpr ⟨y.h.1, le_refl y.h.1⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ ho hcov
  obtain ⟨m, hm⟩ := s.finite_toSet.bddBelow
  obtain ⟨y, hy, hk'⟩ := common x (blank (m-1, 0))
  have hys : x ⤳ y := specializes_iff_le.mpr hy
  obtain ⟨n, hn, hny⟩ := mem_iUnion₂.mp (hs (hys.mem_closed hc hx))
  exact (sub_one_lt m).not_ge ((hm hn).trans (le_trans hny hk'.1.1))

private theorem not_relative : ¬LocallyRelativelyCompactSpace X := by
  intro h
  obtain ⟨U, _, hx, hu⟩ := h.exists_isOpen_isCompact_closure (blank 0)
  exact not_closed_compact hu isClosed_closure ⟨_, subset_closure hx⟩

private theorem not_baire : ¬BaireSpace X := by
  intro h
  let U (n : ℤ) := {x : X | n < x.h.1}
  have ho (n) : IsOpen (U n) :=
    isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ lt_of_lt_of_le k (height h).1
  have hd (n) : Dense (U n) := by
    refine dense_iff_inter_open.mpr ?_
    rintro V hv ⟨x, hx⟩
    let y := { x with h := x.h ⊔ (n + 1, 0) }
    have hy : x ≤ y := ⟨le_sup_left, fun _ _ ↦ rfl⟩
    exact ⟨y, isOpen_iff_isUpperSet.mp hv hy hx,
      lt_of_lt_of_le (lt_add_one n) (show (n+1, 0) ≤ y.h from le_sup_right).1⟩
  have : Nonempty X := ⟨blank 0⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact (lt_irrefl x.h.1) (mem_iInter.mp hx x.h.1)

private abbrev Y := ℕ → X

private instance : UltraconnectedSpace Y := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  choose z hx hy using fun n ↦ common (x n) (y n)
  exact ⟨z, specializes_pi.mpr fun n ↦ specializes_iff_le.mpr (hx n),
    specializes_pi.mpr fun n ↦ specializes_iff_le.mpr (hy n)⟩

private instance : SemiregularSpace Y := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsRegularOpen.isOpen h) ?_⟩
  intro x U hx hu
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp hu x hx
  let W (i : ℕ) := Ici (x i)
  refine ⟨Set.pi (s : Set ℕ) W, IsRegularOpen.pi s.finite_toSet (fun _ _ ↦ cone_regular _),
    fun _ _ ↦ self_mem_Ici, fun y hy ↦ hs ?_⟩
  exact fun i hi ↦ isOpen_iff_isUpperSet.mp (hv i hi).1 (hy i hi) (hv i hi).2

private theorem not_weak : ¬WeaklyLocallyCompactSpace Y := by
  classical
  intro h
  let x : Y := fun _ ↦ blank 0
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hx
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho _ hx
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  have he : (fun y : Y ↦ y i) '' K = univ := by
    refine eq_univ_of_forall fun a ↦ ⟨Function.update x i a, hU (hs ?_), Function.update_self ..⟩
    intro k hk
    rw [Function.update_of_ne (show k ≠ i from fun e ↦ hi (e ▸ hk))]
    exact (hu k hk).2
  have hk' := hk.image (continuous_apply i)
  rw [he] at hk'
  exact not_closed_compact hk' isClosed_univ ⟨blank 0, trivial⟩


private theorem arcs {Z : Type} [TopologicalSpace Z] [UltraconnectedSpace Z]
    (tag : Z → ℝ) (change : Z → ℝ → Z) (he : ∀ z r, tag (change z r) = r)
    (hs : ∀ z r, change z r ⤳ z ∧ z ⤳ change z r) : InjectivelyPathConnectedSpace Z where
  exists_injective_path x y hxy := by
    classical
    obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
    let r (t : I) := (max (tag x) (tag y) + 1) + t.val
    let f (t : I) := change (p t) (r t)
    have hi : Function.Injective f := by
      intro s t h
      have h' := congrArg tag h
      simp only [f, he, r, add_right_inj] at h'
      exact Subtype.ext h'
    have h₁ (t : I) : f t ≠ x := by
      intro h
      have h' := congrArg tag h
      simp only [f, he, r] at h'
      linarith [le_max_left (tag x) (tag y), t.property.1]
    have h₂ (t : I) : f t ≠ y := by
      intro h
      have h' := congrArg tag h
      simp only [f, he, r] at h'
      linarith [le_max_right (tag x) (tag y), t.property.1]
    let g (t : I) := if t = 0 then x else if t = 1 then y else f t
    have hg : Continuous g := by
      refine continuous_def.mpr fun U hu ↦ ?_
      convert hu.preimage p.continuous using 1
      ext t
      by_cases ht : t = 0
      · simp [ht, g]
      by_cases ht' : t = 1
      · simp [ht', g]
      simp only [mem_preimage, g, ite_eq_right ht, ite_eq_right ht']
      exact ⟨(hs _ _).2.mem_open hu, (hs _ _).1.mem_open hu⟩
    refine ⟨⟨⟨g, hg⟩, by simp [g], by simp [g]⟩, ?_⟩
    intro t u e
    change g t = g u at e
    unfold g at e
    split at e <;> split at e
    all_goals grind only

private def retag (x : X) (r : ℝ) := { x with r }

private theorem below (x : X) (r : ℝ) : x ≤ retag x r :=
  ⟨le_rfl, fun _ _ ↦ rfl⟩

private theorem above (x : X) (r : ℝ) : retag x r ≤ x :=
  ⟨le_rfl, fun _ _ ↦ rfl⟩

private instance : InjectivelyPathConnectedSpace X :=
  arcs X.r retag (fun _ _ ↦ rfl) fun x r ↦
    ⟨specializes_iff_le.mpr (below x r), specializes_iff_le.mpr (above _ r)⟩

private instance : LocallyInjectivelyPathConnectedSpace X where
  exists_open x U hu hx := by
    refine ⟨Ici x, cone_open x, self_mem_Ici, fun _ h ↦ isOpen_iff_isUpperSet.mp hu h hx, ?_⟩
    have : UltraconnectedSpace (Ici x) := by
      refine ultraconnectedSpace_iff_exists_specializes.mpr fun y z ↦
        ⟨⟨x, self_mem_Ici⟩, (subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr y.property),
          (subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr z.property)⟩
    exact arcs (fun z ↦ z.val.r)
      (fun z r ↦ ⟨retag z.val r, le_trans z.property (below z.val r)⟩)
      (fun _ _ ↦ rfl) fun z r ↦
        ⟨(subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr (below z.val r)),
          (subtype_specializes_iff _ _).mpr (specializes_iff_le.mpr (above _ r))⟩

public section

/-- TBE-OP-7208. Semiregular, ultraconnected, not weakly locally compact. -/
theorem op7208 : Curated100Frontier7208 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-8960. Arc-connected, semiregular, not coherent. -/
theorem op8960 : Curated100Frontier8960 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9744. Locally arc-connected, semiregular, not coherent. -/
theorem op9744 : Curated100Frontier9744 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9763. Homogeneous, ultraconnected, not CCC. -/
theorem op9763 : Curated100Frontier9763 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_ccc⟩

/-- TBE-OP-10331. Homogeneous, ultraconnected, not hyperconnected. -/
theorem op10331 : Curated100Frontier10331 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_irred⟩

/-- TBE-OP-10353. Core compact, semiregular, not Baire. -/
theorem op10353 : Curated100Frontier10353 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_baire⟩

/-- TBE-OP-10493. Locally compact, semiregular, not Baire. -/
theorem op10493 : Curated100Frontier10493 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_baire⟩

/-- TBE-OP-10535. Semiregular, $σ$-compact, not locally relatively compact. -/
theorem op10535 : Curated100Frontier10535 :=
  ⟨X, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_relative⟩

/-- TBE-OP-10543. Alexandrov, semiregular, not Baire. -/
theorem op10543 : Curated100Frontier10543 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_baire⟩

/-- TBE-OP-10629. Homogeneous, semiregular, not completely regular. -/
theorem op10629 : Curated100Frontier10629 :=
  ⟨X, inferInstance, inferInstance, inferInstance, (fun _ ↦ not_regular inferInstance)⟩

/-- TBE-OP-10700. Homogeneous, strongly connected, not CCC. -/
theorem op10700 : Curated100Frontier10700 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_ccc⟩

/-- TBE-OP-10783. Homogeneous, semiregular, not coherent. -/
theorem op10783 : Curated100Frontier10783 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10855. Homogeneous, semiregular, not regular. -/
theorem op10855 : Curated100Frontier10855 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_regular⟩

/-- TBE-OP-10921. Alexandrov, homogeneous, not extremally disconnected. -/
theorem op10921 : Curated100Frontier10921 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_extreme⟩

end

end TopologyByExample.OpenProblems.Solutions.Rectangles
