/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderPairs
public import TopologyByExample.Theorems.OmegaOneShrinking
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import all TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Shrinking open covers of generalized ordered spaces

Decompose into clopen classes whose bounded intervals have finite convex covers.
In each direction either a sequence of successive intervals suffices or one can
cover a tail by shrinking to closed initial intervals of the tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OrderedShrinking

variable {X ι : Type*} [TopologicalSpace X] {U : ι → Set X} {A B : Set X}

private def SaturatedCover (U : ι → Set X) : Prop :=
  ∀ G : Set X, IsOpen G → (∀ x ∈ G, ∀ y ∈ G, ∃ i, x ∈ U i ∧ y ∈ U i) → ∃ i, G ⊆ U i

private def Covered (U : ι → Set X) (A : Set X) : Prop :=
  ∃ C : ι → Set X, (∀ i, IsClosed (C i) ∧ C i ⊆ U i) ∧ (A ⊆ ⋃ i, C i) ∧
    (SaturatedCover U → LocallyFinite C)

private theorem combine (ha : Covered U A) (hb : Covered U B) {T : Set X}
    (ht : T ⊆ A ∪ B) : Covered U T := by
  obtain ⟨F, hf, hfa, hlf⟩ := ha
  obtain ⟨G, hg, hgb, hlg⟩ := hb
  refine ⟨fun i ↦ F i ∪ G i,
    fun i ↦ ⟨(hf i).1.union (hg i).1, union_subset (hf i).2 (hg i).2⟩, ?_, ?_⟩
  · rw [iUnion_union_distrib]
    exact ht.trans (union_subset_union hfa hgb)
  · intro hs x
    obtain ⟨V, hv, hv'⟩ := hlf hs x
    obtain ⟨W, hw, hw'⟩ := hlg hs x
    refine ⟨V ∩ W, inter_mem hv hw, (hv'.union hw').subset ?_⟩
    rintro i ⟨y, hy, hvy, hwy⟩
    exact hy.imp (fun h ↦ ⟨y, h, hvy⟩) (fun h ↦ ⟨y, h, hwy⟩)

private theorem finite [NormalSpace X] (ho : ∀ i, IsOpen (U i)) (ha : IsClosed A)
    {s : Set ι} (hs : s.Finite) (hc : ∀ x ∈ A, ∃ i ∈ s, x ∈ U i) : Covered U A := by
  classical
  let V i := if i ∈ s then U i else ∅
  have hv (i : ι) : IsOpen (V i) ∧ V i ⊆ U i := by
    by_cases h : i ∈ s
    · simp [V, h, ho]
    · simp [V, h]
  have hf (x : X) (_ : x ∈ A) : {i | x ∈ V i}.Finite := by
    refine hs.subset fun i hi ↦ ?_
    by_contra hn
    simp [V, hn] at hi
  have hu : A ⊆ ⋃ i, V i := by
    intro x hx
    obtain ⟨i, hi, hxi⟩ := hc x hx
    exact mem_iUnion.mpr ⟨i, by simpa [V, hi] using hxi⟩
  obtain ⟨W, hw, _, hwu⟩ :=
    exists_subset_iUnion_closure_subset ha (fun i ↦ (hv i).1) hf hu
  refine ⟨fun i ↦ closure (W i), fun i ↦ ⟨isClosed_closure, (hwu i).trans (hv i).2⟩,
    hw.trans (iUnion_mono fun _ ↦ subset_closure), fun _ _ ↦ ⟨univ, univ_mem, hs.subset ?_⟩⟩
  rintro i ⟨y, hy, _⟩
  by_contra hn
  have := hwu i hy
  simp [V, hn] at this

private theorem glue {κ : Type*} {T : κ → Set X}
    (ht : ∀ j, IsClosed (T j)) (hl : LocallyFinite T) (ha : A ⊆ ⋃ j, T j)
    (hc : ∀ j, Covered U (T j)) : Covered U A := by
  unfold Covered at hc
  choose C hcl hcov hloc using hc
  refine ⟨fun i ↦ ⋃ j, T j ∩ C j i, fun i ↦ ⟨?_, ?_⟩, fun x hx ↦ ?_, ?_⟩
  · exact (hl.subset fun j ↦ inter_subset_left (t := C j i)).isClosed_iUnion
      (fun j ↦ (ht j).inter (hcl j i).1)
  · exact iUnion_subset fun j ↦ inter_subset_right.trans (hcl j i).2
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (ha hx)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov j hj)
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, hj, hi⟩⟩
  · intro hs x
    obtain ⟨V, hv, hf⟩ := hl x
    choose W hw hw' using fun j ↦ hloc j hs x
    let J := {j | (T j ∩ V).Nonempty}
    refine ⟨V ∩ ⋂ j ∈ J, W j, inter_mem hv ((biInter_mem hf).mpr fun j _ ↦ hw j),
      (hf.biUnion fun j _ ↦ hw' j).subset ?_⟩
    rintro i ⟨y, hy, hvy, hwy⟩
    obtain ⟨j, hj, hji⟩ := mem_iUnion.mp hy
    have hj' : j ∈ J := ⟨y, hj, hvy⟩
    exact mem_iUnion₂.mpr ⟨j, hj', y, hji, mem_iInter₂.mp hwy j hj'⟩

section Order

variable [LinearOrder X] [ClosedIicTopology X] [ClosedIciTopology X]

/-- A closed set with a least element can be covered by closed shrinkings whenever
each initial interval ending at one of its points is contained in a single member. -/
theorem initial_intervals (ha : IsClosed A) {c : X} (hc : IsLeast A c)
    (hu : ∀ y ∈ A, ∃ i, Icc c y ⊆ U i) :
    ∃ C : ι → Set X, (∀ i, IsClosed (C i) ∧ C i ⊆ U i) ∧ A ⊆ ⋃ i, C i := by
  classical
  by_cases h : ∃ i, A ⊆ U i
  · obtain ⟨j, hj⟩ := h
    refine ⟨fun i ↦ if i = j then A else ∅, fun i ↦ ?_, ?_⟩
    · by_cases he : i = j
      · simpa [he] using And.intro ha hj
      · simp [he]
    · exact fun x hx ↦ mem_iUnion.mpr ⟨j, by simpa using hx⟩
  obtain ⟨E, he, _, hw, hcof⟩ :=
    CompactHausdorff.exists_cofinal_wellFounded A ⟨c, hc.1⟩
  have hfail (i : ι) : {e : E | ¬ Icc c e.val ⊆ U i}.Nonempty := by
    by_contra hn
    refine h ⟨i, fun x hx ↦ ?_⟩
    obtain ⟨e, he', hxe⟩ := hcof x hx
    by_contra hxi
    exact hn ⟨⟨e, he'⟩, fun hs ↦ hxi (hs ⟨hc.2 hx, hxe⟩)⟩
  have hmin (i : ι) := hw.has_min _ (hfail i)
  choose m hm hm' using hmin
  have hsub (i : ι) (e : E) (hlt : e < m i) : Icc c e.val ⊆ U i :=
    Classical.byContradiction fun hn ↦ hm' i e hn hlt
  have hub (y : X) (hy : y ∈ A) : ∃ i, y < (m i).val := by
    obtain ⟨e, he', hye⟩ := hcof y hy
    obtain ⟨i, hi⟩ := hu e (he he')
    exact ⟨i, hye.trans_lt (lt_of_not_ge fun hn ↦ hm i
      ((Icc_subset_Icc_right hn).trans hi))⟩
  let R (i : ι) := range m ∩ Iio (m i)
  let P (i : ι) := ∃ b, IsGreatest (R i) b
  refine ⟨fun i ↦ if h : P i then Icc c h.choose.val else ∅, fun i ↦ ?_, fun y hy ↦ ?_⟩
  · dsimp only
    split
    next hp => exact ⟨(isClosed_Ici.inter isClosed_Iic), hsub i hp.choose hp.choose_spec.1.2⟩
    next => exact ⟨isClosed_empty, empty_subset _⟩
  · obtain ⟨j, hj⟩ := hub y hy
    obtain ⟨k, hk⟩ := hub (m j).val (he (m j).property)
    obtain ⟨_, ⟨⟨i, rfl⟩, hji⟩, hleast⟩ :=
      hw.has_min (range m ∩ Ioi (m j)) ⟨m k, mem_range_self k, hk⟩
    have hp : P i := by
      refine ⟨m j, ⟨mem_range_self j, hji⟩, fun b hb ↦ le_of_not_gt fun hlt ↦ ?_⟩
      exact hleast b ⟨hb.1, hlt⟩ hb.2
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rw [dite_eq_left hp]
    exact ⟨hc.2 hy, hj.le.trans (hp.choose_spec.2 ⟨mem_range_self j, hji⟩)⟩

private def FinCover (V : X → Set X) (T : Set X) : Prop :=
  ∃ s : Set X, s.Finite ∧ ∀ z ∈ T, ∃ x ∈ s, z ∈ V x

omit [ClosedIicTopology X] [ClosedIciTopology X] [TopologicalSpace X] in
private theorem cofinal {V : X → Set X} (hv : ∀ x, OrdConnected (V x))
    {x : ℕ → X} (hx : StrictMono x) {y : X} (hf : FinCover V (Icc (x 0) y))
    (hn : ∀ n a, ¬ Icc (x n) (x (n + 1)) ⊆ V a) : ∃ n, y < x n := by
  by_contra! h
  obtain ⟨s, hs, hcov⟩ := hf
  choose f hfs hf using fun n ↦ hcov (x n) ⟨hx.monotone (Nat.zero_le n), h n⟩
  have he {m n : ℕ} (hlt : m < n) (heq : f m = f n) : False := by
    refine hn m (f n) ?_
    exact (Icc_subset_Icc_right (hx.monotone hlt)).trans
      ((hv _).out (heq ▸ hf m) (hf n))
  have : Finite s := hs.to_subtype
  obtain ⟨m, n, hne, heq⟩ :=
    Finite.exists_ne_map_eq_of_infinite (fun n ↦ (⟨f n, hfs n⟩ : s))
  have heq' : f m = f n := congrArg Subtype.val heq
  exact hne.lt_or_gt.elim (fun h ↦ he h heq') (fun h ↦ he h heq'.symm)

variable [NormalSpace X]

private theorem tail (ho : ∀ i, IsOpen (U i)) (ha : IsClosed A) {c : X}
    (hc : IsLeast A c) (hu : ∀ y ∈ A, ∃ i, Icc c y ⊆ U i) : Covered U A := by
  by_cases hs : SaturatedCover U
  swap
  · obtain ⟨C, hC, hcov⟩ := initial_intervals ha hc hu
    exact ⟨C, hC, hcov, fun h ↦ absurd h hs⟩
  by_cases hm : ∃ m ∈ A, ∀ x ∈ A, x ≤ m
  · obtain ⟨m, hm, hmax⟩ := hm
    obtain ⟨i, hi⟩ := hu m hm
    exact finite ho ha (finite_singleton i)
      (fun x hx ↦ ⟨i, rfl, hi ⟨hc.2 hx, hmax x hx⟩⟩)
  push Not at hm
  let G := ⋃ y ∈ A, Ioo c y
  have hg : IsOpen G := isOpen_biUnion fun _ _ ↦ isOpen_Ioi.inter isOpen_Iio
  obtain ⟨i, hi⟩ := hs G hg (by
    intro x hx y hy
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hx
    obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.mp hy
    obtain ⟨i, hi⟩ := hu (max a b) (max_choice a b |>.elim (fun h ↦ h.symm ▸ ha)
      (fun h ↦ h.symm ▸ hb))
    exact ⟨i, hi ⟨hxa.1.le, hxa.2.le.trans (le_max_left _ _)⟩,
      hi ⟨hyb.1.le, hyb.2.le.trans (le_max_right _ _)⟩⟩)
  obtain ⟨j, hj⟩ := hu c hc.1
  refine finite ho ha ((finite_singleton j).insert i) fun x hx ↦ ?_
  rcases (hc.2 hx).eq_or_lt with h | h
  · subst x
    exact ⟨j, Or.inr rfl, hj ⟨le_rfl, le_rfl⟩⟩
  obtain ⟨y, hy, hxy⟩ := hm x hx
  exact ⟨i, Or.inl rfl, hi (mem_iUnion₂.mpr ⟨y, hy, h, hxy⟩)⟩

private theorem half (ho : ∀ i, IsOpen (U i)) {V : X → Set X}
    (hv : ∀ x, OrdConnected (V x)) (hvu : ∀ x, ∃ i, V x ⊆ U i)
    (ha : IsClosed A) {p : X} (hp : IsLeast A p)
    (hf : ∀ y ∈ A, FinCover V (Icc p y)) : Covered U A := by
  classical
  choose f hfu using hvu
  have small {D : Set X} (hd : IsClosed D) (y : X) (hy : y ∈ A) (hdy : D ⊆ Icc p y) :
      Covered U D := by
    obtain ⟨s, hs, hs'⟩ := hf y hy
    refine finite ho hd (hs.image f) fun z hz ↦ ?_
    obtain ⟨x, hx, hzx⟩ := hs' z (hdy hz)
    exact ⟨f x, mem_image_of_mem f hx, hfu x hzx⟩
  by_cases h : ∃ c ∈ A, ∀ y ∈ A ∩ Ici c, ∃ i, Icc c y ⊆ U i
  · obtain ⟨c, hc, htail⟩ := h
    refine combine (small (isClosed_Ici.inter isClosed_Iic) c hc (Subset.refl _))
      (tail ho (ha.inter isClosed_Ici) ⟨⟨hc, le_rfl⟩, fun _ hy ↦ hy.2⟩ htail)
      (fun z hz ↦ ?_)
    exact (le_total z c).imp (fun hz' ↦ ⟨hp.2 hz, hz'⟩) (fun hz' ↦ ⟨hz, hz'⟩)
  have step (x : A) : ∃ y : A, x.val < y.val ∧ ∀ i, ¬ Icc x.val y.val ⊆ U i := by
    have hn : ¬ ∀ y ∈ A ∩ Ici x.val, ∃ i, Icc x.val y ⊆ U i :=
      fun he ↦ h ⟨x.val, x.property, he⟩
    push Not at hn
    obtain ⟨y, ⟨hy, hxy⟩, hny⟩ := hn
    refine ⟨⟨y, hy⟩, lt_of_le_of_ne hxy (fun he ↦ ?_), hny⟩
    change x.val = y at he
    subst y
    obtain ⟨s, _, hs⟩ := hf x.val x.property
    obtain ⟨a, _, ha⟩ := hs x.val ⟨hp.2 x.property, le_rfl⟩
    exact hny (f a) (by simpa using hfu a ha)
  choose g hgt hbad using step
  let w (n : ℕ) := g^[n] ⟨p, hp.1⟩
  let x n := (w n).val
  have hstep (n : ℕ) : w (n + 1) = g (w n) := Function.iterate_succ_apply' _ _ _
  have hx : StrictMono x := strictMono_nat_of_lt_succ fun n ↦ by
    simpa only [x, hstep] using hgt (w n)
  have hub (y : X) (hy : y ∈ A) : ∃ n, y < x n := by
    apply cofinal hv hx (hf y hy)
    intro n a hsub
    apply hbad (w n) (f a)
    simpa only [x, hstep] using hsub.trans (hfu a)
  let D n := A ∩ Icc (x n) (x (n + 1))
  have hd (n : ℕ) : IsClosed (D n) := ha.inter (isClosed_Ici.inter isClosed_Iic)
  refine glue hd ?_ ?_ (fun n ↦ small (hd n) (x (n + 1)) (w _).property ?_)
  · intro z
    by_cases hz : z ∈ A
    · obtain ⟨n, hn⟩ := hub z hz
      refine ⟨Iio (x n), isOpen_Iio.mem_nhds hn, (Set.finite_Iio n).subset ?_⟩
      rintro k ⟨y, hy, hy'⟩
      exact hx.lt_iff_lt.mp (hy.2.1.trans_lt hy')
    · refine ⟨Aᶜ, ha.isOpen_compl.mem_nhds hz, finite_empty.subset ?_⟩
      rintro k ⟨y, hy, hy'⟩
      exact (hy' hy.1).elim
  · intro z hz
    have hn := hub z hz
    have hn' := Nat.find_spec hn
    cases he : Nat.find hn with
    | zero =>
      rw [he] at hn'
      exact (not_lt_of_ge (hp.2 hz) hn').elim
    | succ n =>
      rw [he] at hn'
      exact mem_iUnion.mpr ⟨n, hz,
        le_of_not_gt (Nat.find_min hn (by rw [he]; exact Nat.lt_succ_self n)), hn'.le⟩
  · exact fun _ hz ↦ ⟨hp.2 hz.1, hz.2.2⟩

private theorem pieces (ho : ∀ i, IsOpen (U i)) {V : X → Set X}
    (hv : ∀ x, OrdConnected (V x)) (hvu : ∀ x, ∃ i, V x ⊆ U i)
    (ha : IsClosed A) {p : X} (hp : p ∈ A)
    (hf : ∀ y ∈ A, FinCover V (uIcc p y)) : Covered U A := by
  have hr : Covered U (A ∩ Ici p) := by
    apply half ho hv hvu (ha.inter isClosed_Ici) ⟨⟨hp, le_rfl⟩, fun _ hy ↦ hy.2⟩
    exact fun y hy ↦ by simpa only [uIcc_of_le hy.2] using hf y hy.1
  have hl : Covered U (A ∩ Iic p) := by
    have : NormalSpace Xᵒᵈ := (inferInstance : NormalSpace X)
    apply half (X := Xᵒᵈ) (U := fun i ↦ OrderDual.ofDual ⁻¹' U i) ho
      (V := fun x ↦ OrderDual.ofDual ⁻¹' V x) (fun x ↦ (hv x).dual) hvu
      (A := OrderDual.ofDual ⁻¹' (A ∩ Iic p)) (ha.inter isClosed_Iic)
      (p := OrderDual.toDual p) ⟨⟨hp, le_rfl⟩, fun _ hy ↦ hy.2⟩
    intro y hy
    obtain ⟨s, hs, hcov⟩ := hf (OrderDual.ofDual y) hy.1
    refine ⟨s, hs, fun z hz ↦ hcov (OrderDual.ofDual z) ?_⟩
    rw [uIcc_of_ge hy.2]
    exact ⟨hz.2, hz.1⟩
  exact combine hl hr fun z hz ↦ (le_total z p).imp (fun h ↦ ⟨hz, h⟩) (fun h ↦ ⟨hz, h⟩)

private theorem partition (ho : ∀ i, IsOpen (U i)) {V : X → Set X}
    (hn : ∀ x, V x ∈ 𝓝 x) (hv : ∀ x, OrdConnected (V x))
    (hvu : ∀ x, ∃ i, V x ⊆ U i) : Covered U univ := by
  let R (x y : X) := FinCover V (uIcc x y)
  have near (x : X) (y : X) (hy : y ∈ V x) : R x y := by
    refine ⟨{x}, finite_singleton _, fun z hz ↦ ⟨x, rfl, ?_⟩⟩
    exact (hv x).uIcc_subset (mem_of_mem_nhds (hn x)) hy hz
  have trans {x y z : X} (hxy : R x y) (hyz : R y z) : R x z := by
    obtain ⟨s, hs, hs'⟩ := hxy
    obtain ⟨t, ht, ht'⟩ := hyz
    refine ⟨s ∪ t, hs.union ht, fun a ha ↦ ?_⟩
    rcases uIcc_subset_uIcc_union_uIcc (b := y) ha with h | h
    · obtain ⟨b, hb, hab⟩ := hs' a h
      exact ⟨b, Or.inl hb, hab⟩
    · obtain ⟨b, hb, hab⟩ := ht' a h
      exact ⟨b, Or.inr hb, hab⟩
  let S : Setoid X := ⟨R, fun x ↦ near x x (mem_of_mem_nhds (hn x)),
    fun {x y} h ↦ by simpa only [R, uIcc_comm y x] using h, trans⟩
  let q : X → Quotient S := Quotient.mk S
  let T (j : Quotient S) := {x | q x = j}
  have top (j : Quotient S) : IsOpen (T j) := by
    refine isOpen_iff_mem_nhds.mpr (fun x hx ↦ mem_of_superset (hn x) fun y hy ↦ ?_)
    have he : q x = q y := Quotient.sound (near x y hy)
    exact he.symm.trans hx
  have cl (j : Quotient S) : IsClosed (T j) := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦
      mem_of_superset ((top (q x)).mem_nhds (show x ∈ T (q x) from rfl)) fun y hy hy' ↦ ?_)
    exact hx (Eq.trans (Eq.symm hy) hy')
  refine glue cl ?_ (fun x _ ↦ mem_iUnion.mpr ⟨q x, rfl⟩) (fun j ↦ ?_)
  · refine fun x ↦ ⟨T (q x), (top _).mem_nhds rfl, (finite_singleton (q x)).subset ?_⟩
    rintro j ⟨y, hy, hy'⟩
    exact Eq.trans (Eq.symm hy) hy'
  · obtain ⟨x, hx⟩ := Quotient.exists_rep j
    exact pieces ho hv hvu (cl j) hx (fun _ hy ↦ Quotient.exact (Eq.trans hx (Eq.symm hy)))

end Order

private theorem covered [h : GeneralizedOrderedSpace X] (ho : ∀ i, IsOpen (U i))
    (hu : ∀ x, ∃ i, x ∈ U i) : Covered U univ := by
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  obtain ⟨o, hv⟩ := h.out
  have : ClosedIicTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Iic]; exact SatV1.isOpen_Ioi_of_convex_nhds hv a)⟩
  have : ClosedIciTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Ici]; exact SatV1.isOpen_Iio_of_convex_nhds hv a)⟩
  have hn (x : X) : ∃ V ∈ 𝓝 x, OrdConnected V ∧ ∃ i, V ⊆ U i := by
    obtain ⟨i, hxi⟩ := hu x
    obtain ⟨v, hv', hc, hs⟩ := hv x (U i) ((ho i).mem_nhds hxi)
    exact ⟨v, hv', hc, i, hs⟩
  choose V hn hc hs using hn
  exact partition ho hn hc hs

/-- Every generalized ordered space is shrinking. -/
theorem shrinking [GeneralizedOrderedSpace X] : ShrinkingSpace X := by
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  apply SatV2.shrinkingSpace_of_closed
  intro U ho hu
  obtain ⟨C, hcl, hcov, _⟩ := covered (fun u : U ↦ ho u.val u.property) (by
    intro x
    obtain ⟨u, hU, hxu⟩ := mem_sUnion.mp (hu.ge (mem_univ x))
    exact ⟨⟨u, hU⟩, hxu⟩)
  classical
  refine ⟨fun u ↦ if h : u ∈ U then C ⟨u, h⟩ else ∅, fun u h ↦ ?_, fun x ↦ ?_⟩
  · simpa only [dite_eq_left h] using hcl ⟨u, h⟩
  · obtain ⟨u, hu⟩ := mem_iUnion.mp (hcov (mem_univ x))
    exact ⟨u.val, u.property, by simpa only [dite_eq_left u.property] using hu⟩

/-- On a generalized ordered space a diagonal neighbourhood admits a locally
finite closed cover subordinate to the family of open sets whose square it contains. -/
theorem squares [GeneralizedOrderedSpace X] {R : X → X → Prop} (hr : DiagonalNeighbourhood R) :
    ∃ C : {G : Set X // IsOpen G ∧ ∀ x ∈ G, ∀ y ∈ G, R x y} → Set X,
      LocallyFinite C ∧ (⋃ i, C i) = univ ∧ ∀ i, IsClosed (C i) ∧ C i ⊆ i.val := by
  let I := {G : Set X // IsOpen G ∧ ∀ x ∈ G, ∀ y ∈ G, R x y}
  let U (i : I) := i.val
  have hc (x : X) : ∃ i, x ∈ U i := by
    obtain ⟨V, hv, hx, hv'⟩ := hr x
    exact ⟨⟨V, hv, hv'⟩, hx⟩
  have hs : SaturatedCover U := by
    intro G hg h
    have hg' (x : X) (hx : x ∈ G) (y : X) (hy : y ∈ G) : R x y := by
      obtain ⟨i, hxi, hyi⟩ := h x hx y hy
      exact i.property.2 x hxi y hyi
    exact ⟨⟨G, hg, hg'⟩, Subset.refl _⟩
  obtain ⟨C, hcl, hcov, hloc⟩ := covered (fun i : I ↦ i.property.1) hc
  exact ⟨C, hloc hs, univ_subset_iff.mp hcov, hcl⟩

/-- Every generalized ordered space is strongly collectionwise normal. -/
theorem stronglyCollectionwiseNormal [GeneralizedOrderedSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  constructor
  intro R hr
  obtain ⟨C, hl, hc, hcl⟩ := squares hr
  let S (x y : X) := (∀ i, x ∈ C i → y ∈ i.val) ∧ (∀ i, y ∈ C i → x ∈ i.val)
  refine ⟨S, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · have hn := hl.iInter_compl_mem_nhds (fun i ↦ (hcl i).1) x
    have hm : (⋂ i ∈ {i | x ∈ C i}, i.val) ∈ 𝓝 x :=
      (biInter_mem (hl.point_finite x)).mpr
        (fun i hi ↦ i.property.1.mem_nhds ((hcl i).2 hi))
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp (inter_mem hn hm)
    have h (y : X) (hy : y ∈ V) (z : X) (hz : z ∈ V) (i) (hi : y ∈ C i) : z ∈ i.val := by
      have hx' : x ∈ C i := by
        by_contra hxi
        exact mem_iInter₂.mp (hv hy).1 i hxi hi
      exact mem_iInter₂.mp (hv hz).2 i hx'
    exact ⟨V, ho, hx, fun y hy z hz ↦ ⟨h y hy z hz, h z hz y hy⟩⟩
  · obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc y
    exact i.property.2 x (hxy.2 i hi) z (hyz.1 i hi)

end TopologyByExample.OrderedShrinking
