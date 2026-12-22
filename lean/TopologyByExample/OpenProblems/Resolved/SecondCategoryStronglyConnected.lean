/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Baire.BaireMeasurable
public import TopologyByExample.OpenProblems.Resolved.CorkscrewSequences
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# A strongly connected Urysohn space of the second category that is not Baire

Let `U` be the set of sequences of natural numbers that start with `0` or are eventually constant.
Let `Z` be a nontrivial strongly connected `T₃` space, with two different points `a` and `b`. For
each pair `(σ, τ)` of finite sequences add a copy of `Z` in which `a` is also the limit of the
sequences `σ ⌢ n ⌢ c ⌢ c ⌢ …`, and `b` that of the sequences `τ ⌢ n ⌢ d ⌢ d ⌢ …`, as `n → ∞`. The
numbers `c` and `d` code the pair and the side.

* The points `a` and `b` of a copy have neighbourhoods given by restrictions on finitely many terms
  of the sequences. The tails keep them apart, and no other point `a` or `b` is in the closure of
  two disjoint sets of this kind. The space is a Urysohn space.
* A continuous real function is constant on every copy of `Z`, and takes nearly equal values near
  any two given points of `U`. It is therefore constant.
* The sequences starting with `0` form an open copy of the Baire space, and those starting
  with `1` a countable open set without isolated points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SecondCategoryStronglyConnected

/-- The sequences that start with `0` or are eventually constant. -/
def Base : Set (ℕ → ℕ) := {x | x 0 = 0 ∨ ∃ c, ∀ᶠ i in atTop, x i = c}

/-- The indices of the added points. -/
abbrev Pair : Type := List ℕ × List ℕ

/-- One of the two finite sequences of a pair. -/
def side (p : Pair) : Bool → List ℕ
  | false => p.1
  | true => p.2

/-- The number coding a pair and a side. -/
def code (p : Pair) (e : Bool) : ℕ := Encodable.encode (p, e)

theorem code_injective {p q : Pair} {e e' : Bool} (h : code p e = code q e') :
    (p, e) = (q, e') :=
  Encodable.encode_injective h

/-- The sequences converging to an added point. -/
def seq (p : Pair) (e : Bool) (n i : ℕ) : ℕ :=
  if h : i < (side p e).length then (side p e)[i] else
    if i = (side p e).length then n else code p e

theorem seq_of_lt {p : Pair} {e : Bool} {i : ℕ} (n : ℕ) (h : i < (side p e).length) :
    seq p e n i = (side p e)[i] := by simp [seq, h]

theorem seq_length (p : Pair) (e : Bool) (n : ℕ) : seq p e n (side p e).length = n := by
  simp [seq]

theorem seq_of_gt {p : Pair} {e : Bool} {i : ℕ} (n : ℕ) (h : (side p e).length < i) :
    seq p e n i = code p e := by simp [seq, h.not_gt, h.ne']

theorem seq_mem (p : Pair) (e : Bool) (n : ℕ) : seq p e n ∈ Base :=
  Or.inr ⟨code p e, (eventually_gt_atTop _).mono fun _ h ↦ seq_of_gt n h⟩

/-- The sequences converging to an added point, as points of the base set. -/
def pt (p : Pair) (e : Bool) (n : ℕ) : Base := ⟨seq p e n, seq_mem p e n⟩

/-- The strongly connected space added for every pair. -/
abbrev Z : Type := CorkscrewSequences.CorkscrewSeqs

instance : Nontrivial Z := by
  by_contra h
  have := not_nontrivial_iff_subsingleton.mp h
  exact CorkscrewSequences.not_baireSpace_corkscrewSeqs inferInstance

/-- Two different points. -/
def pole : Bool → Z
  | false => (exists_pair_ne Z).choose
  | true => (exists_pair_ne Z).choose_spec.choose

theorem pole_injective : Function.Injective pole := by
  have h : pole false ≠ pole true := (exists_pair_ne Z).choose_spec.choose_spec
  rintro (_ | _) (_ | _) h' <;> first | rfl | exact (h h').elim | exact (h h'.symm).elim

/-- The base set with the added spaces. -/
def Space : Type := Base ⊕ Pair × Z

/-- The inclusion of the base set. -/
def inl (x : Base) : Space := Sum.inl x

/-- The inclusions of the added spaces. -/
def inr (p : Pair) (z : Z) : Space := Sum.inr (p, z)

theorem inl_injective : Function.Injective inl := Sum.inl_injective

instance : TopologicalSpace Space where
  IsOpen W := IsOpen (inl ⁻¹' W) ∧ (∀ p, IsOpen (inr p ⁻¹' W)) ∧
    ∀ p e, inr p (pole e) ∈ W → ∀ᶠ n in atTop, inl (pt p e n) ∈ W
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun _ _ _ ↦
    Eventually.of_forall fun _ ↦ mem_univ _⟩
  isOpen_inter A B hA hB := ⟨hA.1.inter hB.1, fun p ↦ (hA.2.1 p).inter (hB.2.1 p),
    fun p e hp ↦ (hA.2.2 p e hp.1).and (hB.2.2 p e hp.2)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun p ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun A hA ↦ (hS A hA).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun A hA ↦ (hS A hA).2.1 p
    · rintro p e ⟨A, hA, hp⟩
      exact ((hS A hA).2.2 p e hp).mono fun n hn ↦ ⟨A, hA, hn⟩

theorem isOpen_iff {W : Set Space} : IsOpen W ↔
    IsOpen (inl ⁻¹' W) ∧ (∀ p, IsOpen (inr p ⁻¹' W)) ∧
      ∀ p e, inr p (pole e) ∈ W → ∀ᶠ n in atTop, inl (pt p e n) ∈ W := Iff.rfl

theorem isOpen_image {V : Set Base} (hV : IsOpen V) : IsOpen (inl '' V) := by
  have h (p : Pair) (z : Z) : inr p z ∉ inl '' V := by
    rintro ⟨x, -, hx⟩
    exact Sum.inl_ne_inr hx
  refine isOpen_iff.mpr ⟨by rwa [preimage_image_eq _ inl_injective], fun p ↦ ?_, fun p e hp ↦
    (h p _ hp).elim⟩
  rw [show inr p ⁻¹' (inl '' V) = ∅ from eq_empty_of_forall_notMem (h p)]
  exact isOpen_empty

theorem continuous_inl : Continuous inl := continuous_def.mpr fun _ hW ↦ (isOpen_iff.mp hW).1

theorem continuous_inr (p : Pair) : Continuous (inr p) :=
  continuous_def.mpr fun _ hW ↦ (isOpen_iff.mp hW).2.1 p

theorem tendsto_pt (p : Pair) (e : Bool) :
    Tendsto (fun n ↦ inl (pt p e n)) atTop (𝓝 (inr p (pole e))) :=
  tendsto_nhds.mpr fun _ hW hp ↦ (isOpen_iff.mp hW).2.2 p e hp

/-- The points of the base set that agree with a sequence to a given length. -/
def cyl (x : ℕ → ℕ) (L : ℕ) : Set Base := {y | ∀ i < L, y.val i = x i}

theorem isOpen_cyl (x : ℕ → ℕ) (L : ℕ) : IsOpen (cyl x L) := by
  have h : cyl x L = Subtype.val ⁻¹' PiNat.cylinder x L := by
    ext y; simp [cyl, PiNat.mem_cylinder_iff]
  rw [h]
  exact (PiNat.isOpen_cylinder (fun _ : ℕ ↦ ℕ) x L).preimage continuous_subtypeVal

theorem exists_cyl {V : Set Base} (hV : IsOpen V) {x : Base} (hx : x ∈ V) :
    ∃ L, cyl x.val L ⊆ V := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨_, ⟨y, L, rfl⟩, hxy, hL⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ ↦ ℕ)).exists_subset_of_mem_open hx hW
  refine ⟨L, fun z hz ↦ hL (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_)⟩
  exact (hz i hi).trans (PiNat.mem_cylinder_iff.mp hxy i hi)

/-! ### Separation -/

/-- The points of the base set whose first terms are in given sets. -/
def box (A : ℕ → Set ℕ) (L : ℕ) : Set Base := {y | ∀ i < L, y.val i ∈ A i}

theorem isClopen_box (A : ℕ → Set ℕ) (L : ℕ) : IsClopen (box A L) := by
  constructor
  · refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)
    exact ⟨cyl x.val L, fun y hy h ↦ hx fun i hi ↦ hy i hi ▸ h i hi, isOpen_cyl _ _, fun _ _ ↦ rfl⟩
  · refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    exact ⟨cyl x.val L, fun y hy i hi ↦ hy i hi ▸ hx i hi, isOpen_cyl _ _, fun _ _ ↦ rfl⟩

/-- The sets of numbers that contain almost all or almost no numbers. -/
def Decided (A : Set ℕ) : Prop := (∀ᶠ n in atTop, n ∈ A) ∨ ∀ᶠ n in atTop, n ∉ A

theorem decided_singleton (m : ℕ) : Decided {m} :=
  Or.inr ((eventually_gt_atTop m).mono fun _ h ↦ h.ne')

/-- A sequence converging to an added point is eventually inside or eventually outside a box. -/
theorem decided_box {A : ℕ → Set ℕ} (hA : ∀ i, Decided (A i)) (L : ℕ) (p : Pair) (e : Bool) :
    (∀ᶠ n in atTop, pt p e n ∈ box A L) ∨ ∀ᶠ n in atTop, pt p e n ∉ box A L := by
  have h (i : ℕ) : (∀ᶠ n in atTop, seq p e n i ∈ A i) ∨ ∀ᶠ n in atTop, seq p e n i ∉ A i := by
    by_cases hi : i = (side p e).length
    · subst hi
      simpa only [seq_length, Decided] using hA (side p e).length
    · have hc (n : ℕ) : seq p e n i = seq p e 0 i := by simp [seq, hi]
      simp only [hc]
      by_cases hm : seq p e 0 i ∈ A i
      · exact Or.inl (Eventually.of_forall fun _ ↦ hm)
      · exact Or.inr (Eventually.of_forall fun _ ↦ hm)
  by_cases hall : ∃ i < L, ∀ᶠ n in atTop, seq p e n i ∉ A i
  · obtain ⟨i, hi, hn⟩ := hall
    exact Or.inr (hn.mono fun n hn' hb ↦ hn' (hb i hi))
  · exact Or.inl ((eventually_all_finite (finite_Iio L)).mpr fun i hi ↦
      (h i).resolve_right fun hn ↦ hall ⟨i, hi, hn⟩)

/-- A box with a subset of each of the added spaces. -/
def join (U : Set Base) (K : Pair → Set Z) : Set Space :=
  {a | Sum.elim (· ∈ U) (fun q ↦ q.2 ∈ K q.1) a}

theorem isOpen_join {U : Set Base} {K : Pair → Set Z} (hU : IsOpen U) (hK : ∀ p, IsOpen (K p))
    (h : ∀ p e, pole e ∈ K p → ∀ᶠ n in atTop, pt p e n ∈ U) : IsOpen (join U K) :=
  isOpen_iff.mpr ⟨hU, hK, h⟩

theorem closure_join {U : Set Base} {K C : Pair → Set Z} (hU : IsClosed U)
    (hC : ∀ p, IsClosed (C p)) (hKC : ∀ p, K p ⊆ C p) : closure (join U K) ⊆
      join U fun p ↦ C p ∪ pole '' {e | ∃ᶠ n in atTop, pt p e n ∈ U} := by
  refine closure_minimal ?_ (isOpen_compl_iff.mp ?_)
  · rintro (x | ⟨p, z⟩) hx
    · exact hx
    · exact Or.inl (hKC p hx)
  · refine isOpen_iff.mpr ⟨hU.isOpen_compl, fun p ↦ ?_, fun p e hp ↦ ?_⟩
    · exact isOpen_compl_iff.mpr ((hC p).union
        ((toFinite {e | ∃ᶠ n in atTop, pt p e n ∈ U}).image pole).isClosed)
    exact not_frequently.mp fun hf ↦ hp (Or.inr ⟨e, hf, rfl⟩)

/-- Disjoint boxes with sets in the added spaces that have disjoint closures. -/
theorem separate {A B : ℕ → Set ℕ} {L : ℕ} {K K' : Pair → Set Z} (hA : ∀ i, Decided (A i))
    (hB : ∀ i, Decided (B i)) (hAB : ∃ i < L, Disjoint (A i) (B i))
    (hK : ∀ p, IsOpen (K p)) (hK' : ∀ p, IsOpen (K' p))
    (h : ∀ p e, pole e ∈ closure (K p) → ∀ᶠ n in atTop, pt p e n ∈ box A L)
    (h' : ∀ p e, pole e ∈ closure (K' p) → ∀ᶠ n in atTop, pt p e n ∈ box B L)
    (hd : ∀ p, Disjoint (closure (K p)) (closure (K' p))) {a b : Space}
    (ha : a ∈ join (box A L) K) (hb : b ∈ join (box B L) K') :
    ∃ u : Set Space, IsOpen u ∧ a ∈ u ∧ ∃ v : Set Space, IsOpen v ∧ b ∈ v ∧
      Disjoint (closure u) (closure v) := by
  have hbox : Disjoint (box A L) (box B L) := by
    obtain ⟨i, hi, hi'⟩ := hAB
    exact disjoint_left.mpr fun y hy hy' ↦ disjoint_left.mp hi' (hy i hi) (hy' i hi)
  have hf {p : Pair} {e : Bool} (h₁ : ∀ᶠ n in atTop, pt p e n ∈ box A L)
      (h₂ : ∀ᶠ n in atTop, pt p e n ∈ box B L) : False := by
    obtain ⟨n, hn, hn'⟩ := (h₁.and h₂).exists
    exact disjoint_left.mp hbox hn hn'
  have hev {A : ℕ → Set ℕ} (hA : ∀ i, Decided (A i)) {p : Pair} {e : Bool}
      (h : ∃ᶠ n in atTop, pt p e n ∈ box A L) : ∀ᶠ n in atTop, pt p e n ∈ box A L :=
    (decided_box hA L p e).resolve_right h
  refine ⟨_, isOpen_join (isClopen_box A L).isOpen hK fun p e hp ↦ h p e (subset_closure hp), ha,
    _, isOpen_join (isClopen_box B L).isOpen hK' fun p e hp ↦ h' p e (subset_closure hp), hb, ?_⟩
  refine Disjoint.mono
    (closure_join (isClopen_box A L).isClosed (fun _ ↦ isClosed_closure) fun _ ↦ subset_closure)
    (closure_join (isClopen_box B L).isClosed (fun _ ↦ isClosed_closure) fun _ ↦ subset_closure) ?_
  refine disjoint_left.mpr ?_
  rintro (x | ⟨p, z⟩) hx hx'
  · exact disjoint_left.mp hbox hx hx'
  · rcases hx with hx | ⟨e, he, hez⟩ <;> rcases hx' with hx' | ⟨e', he', hez'⟩
    · exact disjoint_left.mp (hd p) hx hx'
    · subst hez'
      exact hf (h p e' hx) (hev hB he')
    · subst hez
      exact hf (hev hA he) (h' p e hx')
    · obtain rfl := pole_injective (hez.trans hez'.symm)
      exact hf (hev hA he) (hev hB he')

/-- The restrictions on the terms of the sequences near an added point. -/
def near (p : Pair) (e : Bool) (k i : ℕ) : Set ℕ :=
  if h : i < (side p e).length then {(side p e)[i]} else
    if i = (side p e).length then Ici k else {code p e}

theorem decided_near (p : Pair) (e : Bool) (k i : ℕ) : Decided (near p e k i) := by
  unfold near
  split_ifs
  · exact decided_singleton _
  · exact Or.inl (eventually_ge_atTop k)
  · exact decided_singleton _

theorem eventually_near (p : Pair) (e : Bool) (k L : ℕ) :
    ∀ᶠ n in atTop, pt p e n ∈ box (near p e k) L := by
  filter_upwards [eventually_ge_atTop k] with n hn i _
  change seq p e n i ∈ near p e k i
  unfold seq near
  split_ifs
  · exact rfl
  · exact hn
  · exact rfl

/-- A set in one of the added spaces. -/
def only (p : Pair) (W : Set Z) (q : Pair) : Set Z := {z | q = p ∧ z ∈ W}

theorem isOpen_only {p : Pair} {W : Set Z} (hW : IsOpen W) (q : Pair) : IsOpen (only p W q) := by
  by_cases h : q = p
  · simpa [only, h] using hW
  · simp [only, h]

theorem closure_only {p q : Pair} {W : Set Z} {z : Z} (hz : z ∈ closure (only p W q)) :
    q = p ∧ z ∈ closure W := by
  by_cases h : q = p
  · exact ⟨h, by simpa [only, h] using hz⟩
  · simp [only, h] at hz

/-- Near an added space, the closure of a set that misses one of the poles is controlled by the
sequence for the other. -/
theorem eventually_only {p : Pair} {e : Bool} {W : Set Z} (hW : pole (!e) ∉ closure W) (k L : ℕ)
    (q : Pair) (e' : Bool) (h : pole e' ∈ closure (only p W q)) :
    ∀ᶠ n in atTop, pt q e' n ∈ box (near p e k) L := by
  obtain ⟨rfl, hz⟩ := closure_only h
  obtain rfl : e' = e := by
    by_contra hne
    exact hW ((Bool.eq_not.mpr hne) ▸ hz)
  exact eventually_near _ _ _ _

theorem exists_open_closure {z w : Z} (h : z ≠ w) : ∃ W : Set Z, IsOpen W ∧ z ∈ W ∧ w ∉ closure W :=
  let ⟨u, hz, hu, _, hw, _, hd⟩ := exists_open_nhds_disjoint_closure h
  ⟨u, hu, hz, fun h ↦ disjoint_left.mp hd h (subset_closure hw)⟩

theorem separate_inl_inr (x : Base) (p : Pair) (z : Z) :
    ∃ u : Set Space, IsOpen u ∧ inl x ∈ u ∧ ∃ v : Set Space, IsOpen v ∧ inr p z ∈ v ∧
      Disjoint (closure u) (closure v) := by
  obtain ⟨e, he⟩ : ∃ e, z ≠ pole (!e) := by
    by_contra! h
    exact Bool.noConfusion (pole_injective ((h true).symm.trans (h false)))
  obtain ⟨W, hW, hz, hWe⟩ := exists_open_closure he
  let j := (side p e).length
  refine separate (A := fun i ↦ {x.val i}) (B := near p e (x.val j + 1)) (L := j + 1)
    (K := fun _ ↦ ∅) (K' := only p W) (fun _ ↦ decided_singleton _) (decided_near _ _ _)
    ⟨j, j.lt_succ_self, ?_⟩ (fun _ ↦ isOpen_empty) (isOpen_only hW) (by simp)
    (eventually_only hWe _ _) (by simp) (fun _ _ ↦ rfl) ⟨rfl, hz⟩
  simp [near, j]

theorem separate_inr_inr {p q : Pair} {e e' : Bool} (hne : (p, e) ≠ (q, e')) {z w : Z}
    (hz : z ≠ pole (!e)) (hw : w ≠ pole (!e')) (hzw : p = q → z ≠ w) :
    ∃ u : Set Space, IsOpen u ∧ inr p z ∈ u ∧ ∃ v : Set Space, IsOpen v ∧ inr q w ∈ v ∧
      Disjoint (closure u) (closure v) := by
  obtain ⟨W, hW, hzW, hWe⟩ := exists_open_closure hz
  obtain ⟨W', hW', hwW, hWe'⟩ := exists_open_closure hw
  obtain ⟨V, V', hV, hV', hzV, hwV, hd⟩ : ∃ V V' : Set Z, IsOpen V ∧ IsOpen V' ∧ z ∈ V ∧ w ∈ V' ∧
      (p = q → Disjoint (closure V) (closure V')) := by
    by_cases h : p = q
    · obtain ⟨u, hu, ho, v, hv, ho', hd⟩ := exists_open_nhds_disjoint_closure (hzw h)
      exact ⟨u, v, ho, ho', hu, hv, fun _ ↦ hd⟩
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, mem_univ _, mem_univ _, fun h' ↦ (h h').elim⟩
  let j := max (side p e).length (side q e').length + 1
  have hj : (side p e).length < j := Nat.lt_succ_of_le (le_max_left _ _)
  have hj' : (side q e').length < j := Nat.lt_succ_of_le (le_max_right _ _)
  refine separate (A := near p e 0) (B := near q e' 0) (L := j + 1)
    (K := only p (W ∩ V)) (K' := only q (W' ∩ V')) (decided_near _ _ _) (decided_near _ _ _)
    ⟨j, j.lt_succ_self, ?_⟩ (isOpen_only (hW.inter hV)) (isOpen_only (hW'.inter hV'))
    (eventually_only (fun h ↦ hWe (closure_mono inter_subset_left h)) _ _)
    (eventually_only (fun h ↦ hWe' (closure_mono inter_subset_left h)) _ _) (fun r ↦ ?_)
    ⟨rfl, hzW, hzV⟩ ⟨rfl, hwW, hwV⟩
  · simp only [near, hj.not_gt, hj'.not_gt, hj.ne', hj'.ne', dite_false, ite_false,
      disjoint_singleton]
    exact fun h ↦ hne (code_injective h)
  · refine disjoint_left.mpr fun y hy hy' ↦ ?_
    have h := closure_only hy
    have h' := closure_only hy'
    exact disjoint_left.mp (hd (h.1.symm.trans h'.1)) (closure_mono inter_subset_right h.2)
      (closure_mono inter_subset_right h'.2)

theorem t25_iff {a b : Space} (h : ∃ u : Set Space, IsOpen u ∧ a ∈ u ∧ ∃ v : Set Space, IsOpen v ∧
    b ∈ v ∧ Disjoint (closure u) (closure v)) :
    Disjoint ((𝓝 a).lift' closure) ((𝓝 b).lift' closure) := by
  obtain ⟨u, hu, ha, v, hv, hb, hd⟩ := h
  exact Filter.disjoint_iff.mpr ⟨_, mem_lift' (hu.mem_nhds ha), _, mem_lift' (hv.mem_nhds hb), hd⟩

instance : T25Space Space := by
  refine ⟨fun a b hab ↦ ?_⟩
  rcases a with x | ⟨p, z⟩ <;> rcases b with y | ⟨q, w⟩
  · have hxy : x.val ≠ y.val := fun h ↦ hab (congrArg _ (Subtype.ext h))
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hxy
    exact t25_iff (separate (A := fun i ↦ {x.val i}) (B := fun i ↦ {y.val i}) (L := i + 1)
      (K := fun _ ↦ ∅) (K' := fun _ ↦ ∅) (fun _ ↦ decided_singleton _)
      (fun _ ↦ decided_singleton _) ⟨i, i.lt_succ_self, disjoint_singleton.mpr hi⟩
      (fun _ ↦ isOpen_empty) (fun _ ↦ isOpen_empty) (by simp) (by simp) (by simp)
      (fun _ _ ↦ rfl) fun _ _ ↦ rfl)
  · exact t25_iff (separate_inl_inr x q w)
  · exact (t25_iff (separate_inl_inr y p z)).symm
  · have hzw : p = q → z ≠ w := fun h h' ↦ hab (by rw [h, h'])
    by_cases hpq : p = q
    · subst hpq
      have hzw := hzw rfl
      by_cases h : z ≠ pole true ∧ w ≠ pole false
      · exact t25_iff (separate_inr_inr (e := false) (e' := true) (by simp) h.1 h.2 fun _ ↦ hzw)
      · have h' : z ≠ pole false ∧ w ≠ pole true := by
          have hp : pole false ≠ pole true := fun h ↦ Bool.noConfusion (pole_injective h)
          constructor
          · rintro rfl
            exact h ⟨hp, hzw.symm⟩
          · rintro rfl
            exact h ⟨hzw, hp.symm⟩
        exact t25_iff <|
          separate_inr_inr (e := true) (e' := false) (by simp) h'.1 h'.2 fun _ ↦ hzw
    · have he (z : Z) : ∃ e, z ≠ pole (!e) := by
        by_contra! h
        exact Bool.noConfusion (pole_injective ((h true).symm.trans (h false)))
      obtain ⟨e, he₁⟩ := he z
      obtain ⟨e', he₂⟩ := he w
      exact t25_iff (separate_inr_inr (fun h ↦ hpq (Prod.mk.inj h).1) he₁ he₂ hzw)

/-! ### Real functions and category -/

/-- The first terms of a sequence. -/
def initial (x : ℕ → ℕ) (L : ℕ) : List ℕ := List.ofFn fun i : Fin L ↦ x i

theorem pt_mem_cyl {p : Pair} {e : Bool} {x : ℕ → ℕ} {L : ℕ} (h : side p e = initial x L) (n : ℕ) :
    pt p e n ∈ cyl x L := by
  intro i hi
  have hl : i < (side p e).length := by rw [h]; simpa [initial] using hi
  refine (seq_of_lt n hl).trans ?_
  simp [h, initial]

/-- Every continuous real function is constant. -/
instance : StronglyConnectedSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  have hcopy (p : Pair) (z w : Z) : f (inr p z) = f (inr p w) :=
    StronglyConnectedSpace.apply_eq_apply (f.comp ⟨inr p, continuous_inr p⟩) z w
  have hbase (x y : Base) : f (inl x) = f (inl y) := by
    refine eq_of_forall_dist_le fun ε hε ↦ ?_
    have hc : Continuous fun z ↦ f (inl z) := f.continuous.comp continuous_inl
    have hn (z : Base) : ∃ L, ∀ w ∈ cyl z.val L, dist (f (inl w)) (f (inl z)) < ε / 2 :=
      exists_cyl (Metric.isOpen_ball.preimage hc)
        (show z ∈ _ ⁻¹' Metric.ball (f (inl z)) (ε / 2) from Metric.mem_ball_self (half_pos hε))
    obtain ⟨L, hL⟩ := hn x
    obtain ⟨M, hM⟩ := hn y
    let p : Pair := (initial x.val L, initial y.val M)
    have h₁ : dist (f (inr p (pole false))) (f (inl x)) ≤ ε / 2 :=
      le_of_tendsto (((f.continuous.tendsto _).comp (tendsto_pt p false)).dist tendsto_const_nhds)
        (Eventually.of_forall fun n ↦ (hL _ (pt_mem_cyl rfl n)).le)
    have h₂ : dist (f (inr p (pole true))) (f (inl y)) ≤ ε / 2 :=
      le_of_tendsto (((f.continuous.tendsto _).comp (tendsto_pt p true)).dist tendsto_const_nhds)
        (Eventually.of_forall fun n ↦ (hM _ (pt_mem_cyl rfl n)).le)
    rw [hcopy p (pole true) (pole false)] at h₂
    have h := dist_triangle_left (f (inl x)) (f (inl y)) (f (inr p (pole false)))
    linarith
  let z : Base := ⟨fun _ ↦ 0, Or.inl rfl⟩
  have h (a : Space) : f a = f (inl z) := by
    rcases a with x | ⟨p, w⟩
    · exact hbase x z
    · refine (hcopy p w (pole false)).trans ?_
      refine tendsto_nhds_unique ((f.continuous.tendsto _).comp (tendsto_pt p false)) ?_
      exact tendsto_const_nhds.congr fun n ↦ hbase z _
  exact fun a b ↦ (h a).trans (h b).symm

/-- The open copy of the Baire space. -/
def copy (x : ℕ → ℕ) : Space := inl ⟨fun i ↦ Nat.casesOn i 0 x, Or.inl rfl⟩

theorem continuous_copy : Continuous copy := by
  refine continuous_inl.comp (Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _)
  cases i with
  | zero => exact continuous_const
  | succ i => exact continuous_apply i

theorem isOpenMap_copy : IsOpenMap copy := by
  intro V hV
  have h : copy '' V = inl '' {x | x.val 0 = 0 ∧ (fun i ↦ x.val (i + 1)) ∈ V} := by
    ext a
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨_, ⟨rfl, hx⟩, rfl⟩
    · rintro ⟨x, ⟨h₀, hx⟩, rfl⟩
      refine ⟨_, hx, congrArg inl (Subtype.ext (funext fun i ↦ ?_))⟩
      cases i with
      | zero => exact h₀.symm
      | succ i => rfl
  rw [h]
  refine isOpen_image (IsOpen.and ?_ (hV.preimage ?_))
  · exact (isOpen_discrete {0}).preimage ((continuous_apply 0).comp continuous_subtypeVal)
  · exact continuous_pi fun i ↦ (continuous_apply (i + 1)).comp continuous_subtypeVal

/-- The space is of the second category. -/
theorem not_isMeagre_univ : ¬ IsMeagre (univ : Set Space) := fun h ↦
  not_isMeagre_of_isOpen isOpen_univ univ_nonempty
    (h.preimage_of_isOpenMap continuous_copy isOpenMap_copy)

theorem countable_eventuallyConst : {x : ℕ → ℕ | ∃ c, ∀ᶠ i in atTop, x i = c}.Countable := by
  have h : {x : ℕ → ℕ | ∃ c, ∀ᶠ i in atTop, x i = c} ⊆
      range fun p : List ℕ × ℕ ↦ fun i ↦ p.1.getD i p.2 := by
    rintro x ⟨c, hc⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp hc
    refine ⟨(initial x N, c), funext fun i ↦ ?_⟩
    by_cases hi : i < N
    · simp [initial, List.getD, hi]
    · simp [initial, List.getD, hi, hN i (not_lt.mp hi)]
  exact (countable_range _).mono h

/-- Points of the base set are not isolated. -/
theorem not_isOpen_singleton (x : Base) : ¬ IsOpen ({inl x} : Set Space) := by
  intro h
  have h' : IsOpen ({x} : Set Base) := by
    have := (isOpen_iff.mp h).1
    rwa [← image_singleton, preimage_image_eq _ inl_injective] at this
  obtain ⟨L, hL⟩ := exists_cyl h' (mem_singleton x)
  let p : Pair := (initial x.val L, [])
  have h (n : ℕ) : pt p false n = x := hL (pt_mem_cyl rfl n)
  have h₁ := congrArg (fun y : Base ↦ y.val (side p false).length) ((h 0).trans (h 1).symm)
  simp only [pt, seq_length] at h₁
  omega

/-- The space is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace Space := by
  intro _
  let D : Set Base := {x | x.val 0 = 1}
  have hD : D.Countable := by
    refine (countable_eventuallyConst.preimage Subtype.val_injective).mono fun x hx ↦ ?_
    exact x.property.resolve_left fun h ↦ by
      have h' : x.val 0 = 1 := hx
      omega
  have hDo : IsOpen D :=
    (isOpen_discrete {1}).preimage ((continuous_apply 0).comp continuous_subtypeVal)
  have hd := dense_biInter_of_isOpen (S := D) (f := fun x ↦ ({inl x}ᶜ : Set Space))
    (fun _ _ ↦ isOpen_compl_singleton) hD
    fun x _ ↦ dense_compl_singleton_iff_not_open.mpr (not_isOpen_singleton x)
  obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := hd.inter_open_nonempty _ (isOpen_image hDo)
    ⟨_, ⟨fun _ ↦ 1, Or.inr ⟨1, Eventually.of_forall fun _ ↦ rfl⟩⟩, rfl, rfl⟩
  exact mem_iInter₂.mp h x hx rfl

/-- A strongly connected Urysohn space of the second category need not be a Baire space. -/
theorem exists_t25_stronglyConnected_secondCategory_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ T25Space X ∧ StronglyConnectedSpace X ∧
      ¬ IsMeagre (univ : Set X) ∧ ¬ BaireSpace X :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, not_isMeagre_univ,
    not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.SecondCategoryStronglyConnected
