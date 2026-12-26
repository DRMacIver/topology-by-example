/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TameRecursion
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.Sequences
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Sets with finitely many accumulation points in the Cantor group

A set `A` in the Cantor group is called *few* if there is a finite set such that every open set
containing it contains all but finitely many points of `A`. We collect elementary facts on these
sets. We then attach to each homeomorphism `g` that fixes `0` and moves points by infinitely many
different amounts a generic sequence, whose closure has infinitely many accumulation points, in
such a way that the image of the sequence of `g` has only few points in common with any translate
of any of the sequences.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TamePieces

/-! ### Cylinders -/

/-- The points that agree with `a` in the first `n` coordinates. -/
@[expose] public def cyl (n : ℕ) (a : C) : Set C := {x | ∀ k < n, x k = a k}

public theorem mem_cyl (n : ℕ) (a : C) : a ∈ cyl n a := fun _ _ ↦ rfl

public theorem isClopen_cyl (n : ℕ) (a : C) : IsClopen (cyl n a) := by
  have h : cyl n a = ⋂ k ∈ Finset.range n, (fun x : ℕ → ZMod 2 ↦ x k) ⁻¹' {a k} := by
    ext x
    exact ⟨fun h ↦ mem_iInter₂.2 fun k hk ↦ h k (Finset.mem_range.1 hk),
      fun h k hk ↦ mem_iInter₂.1 h k (Finset.mem_range.2 hk)⟩
  rw [h]
  exact isClopen_biInter_finset fun k _ ↦
    (isClopen_discrete {a k}).preimage (continuous_apply k : Continuous fun x : ℕ → ZMod 2 ↦ x k)

public theorem exists_cyl_subset {U : Set C} (hU : IsOpen U) {a : C} (ha : a ∈ U) :
    ∃ n, cyl n a ⊆ U := by
  obtain ⟨I, u, hu, h⟩ := isOpen_pi_iff.1 (show IsOpen (X := ℕ → ZMod 2) U from hU) a ha
  refine ⟨I.sup id + 1, fun x hx ↦ h fun k hk ↦ ?_⟩
  rw [hx k (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))]
  exact (hu k hk).2

public theorem cyl_anti {m n : ℕ} (h : m ≤ n) {a b : C} (hb : b ∈ cyl m a) : cyl n b ⊆ cyl m a :=
  fun _ hx k hk ↦ (hx k (hk.trans_le h)).trans (hb k hk)

public theorem exists_uniform {K O : Set C} (hK : IsCompact K) (hO : IsOpen O) (h : K ⊆ O) :
    ∃ n, ∀ w ∈ K, cyl n w ⊆ O := by
  choose! m hm using fun w (hw : w ∈ K) ↦ exists_cyl_subset hO (h hw)
  obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover (fun w ↦ cyl (m w) w)
    fun _ _ ↦ (isClopen_cyl _ _).isOpen.mem_nhds (mem_cyl _ _)
  refine ⟨t.sup m, fun w hw ↦ ?_⟩
  obtain ⟨v, hv, hwv⟩ := mem_iUnion₂.1 (ht hw)
  exact (cyl_anti (Finset.le_sup hv) hwv).trans (hm v (htK v hv))

/-! ### Few points -/

/-- A finite set attracts all but finitely many points of `A`. -/
@[expose] public def Few (A : Set C) : Prop :=
  ∃ F : Set C, F.Finite ∧ ∀ U, IsOpen U → F ⊆ U → (A \ U).Finite

public theorem Few.mono {A B : Set C} (h : Few B) (hAB : A ⊆ B) : Few A := by
  obtain ⟨F, hF, h⟩ := h
  exact ⟨F, hF, fun U hU hFU ↦ (h U hU hFU).subset (sdiff_subset_sdiff_left hAB)⟩

public theorem Few.union {A B : Set C} (hA : Few A) (hB : Few B) : Few (A ∪ B) := by
  obtain ⟨F, hF, h⟩ := hA
  obtain ⟨F', hF', h'⟩ := hB
  refine ⟨F ∪ F', hF.union hF', fun U hU hFU ↦ ?_⟩
  rw [union_sdiff_distrib]
  exact (h U hU (subset_union_left.trans hFU)).union (h' U hU (subset_union_right.trans hFU))

public theorem few_of_finite {A : Set C} (h : A.Finite) : Few A :=
  ⟨∅, finite_empty, fun _ _ _ ↦ h.subset sdiff_subset⟩

public theorem few_biUnion {ι : Type*} {J : Set ι} (hJ : J.Finite) {A : ι → Set C}
    (h : ∀ i ∈ J, Few (A i)) : Few (⋃ i ∈ J, A i) := by
  induction J, hJ using Set.Finite.induction_on with
  | empty => simpa using few_of_finite finite_empty
  | insert _ _ ih =>
    rw [biUnion_insert]
    exact (h _ (mem_insert _ _)).union (ih fun i hi ↦ h i (mem_insert_of_mem _ hi))

public theorem Few.image {A : Set C} (h : Few A) (g : C ≃ₜ C) : Few (g '' A) := by
  obtain ⟨F, hF, h⟩ := h
  refine ⟨g '' F, hF.image g, fun U hU hFU ↦ ?_⟩
  refine ((h (g ⁻¹' U) (hU.preimage g.continuous) (image_subset_iff.1 hFU)).image g).subset ?_
  rintro _ ⟨⟨a, ha, rfl⟩, h'⟩
  exact ⟨a, ⟨ha, h'⟩, rfl⟩

public theorem few_of_tendsto {u : ℕ → C} {x : C} (h : Tendsto u atTop (𝓝 x)) (N : ℕ) :
    Few (u '' Ici N ∪ {x}) := by
  refine ⟨{x}, finite_singleton x, fun U hU hxU ↦ ?_⟩
  obtain ⟨M, hM⟩ := eventually_atTop.1 (h.eventually (hU.mem_nhds (hxU rfl)))
  refine ((finite_Iio M).image u).subset ?_
  rintro _ ⟨⟨n, -, rfl⟩ | rfl, h'⟩
  · exact ⟨n, not_le.1 fun hn ↦ h' (hM n hn), rfl⟩
  · exact (h' (hxU rfl)).elim

public theorem Few.closure {A : Set C} (h : Few A) : Few (closure A) := by
  obtain ⟨F, hF, h⟩ := h
  refine ⟨F, hF, fun U hU hFU ↦ ?_⟩
  obtain ⟨V, hV, hFV, hVU⟩ := normal_exists_closure_subset hF.isClosed hU hFU
  refine (h V hV hFV).subset ?_
  rintro x ⟨hx, hxU⟩
  have h1 : A ⊆ _root_.closure V ∪ A \ V := fun a ha ↦ by
    by_cases hav : a ∈ V
    · exact .inl (subset_closure hav)
    · exact .inr ⟨ha, hav⟩
  have h2 := closure_minimal h1 (isClosed_closure.union (h V hV hFV).isClosed) hx
  exact h2.resolve_left fun h3 ↦ hxU (hVU h3)

public theorem Few.countable {A : Set C} (h : Few A) : A.Countable := by
  obtain ⟨F, hF, h⟩ := h
  have hopen : ∀ n, IsOpen (⋃ w ∈ F, cyl n w) := fun n ↦
    isOpen_biUnion fun w _ ↦ (isClopen_cyl n w).isOpen
  have h1 : A ⊆ F ∪ ⋃ n : ℕ, A \ ⋃ w ∈ F, cyl n w := by
    intro a ha
    by_cases haF : a ∈ F
    · exact .inl haF
    · obtain ⟨n, hn⟩ := exists_uniform hF.isCompact (isOpen_compl_singleton (x := a))
        fun w hw hwa ↦ haF (hwa ▸ hw)
      refine .inr (mem_iUnion.2 ⟨n, ha, fun h2 ↦ ?_⟩)
      obtain ⟨w, hw, haw⟩ := mem_iUnion₂.1 h2
      exact hn w hw haw rfl
  refine (hF.countable.union (countable_iUnion fun n ↦ ?_)).mono h1
  exact (h _ (hopen n) fun w hw ↦ mem_biUnion hw (mem_cyl n w)).countable

/-- A set that accumulates at infinitely many points is not few. -/
public theorem not_few {A : Set C} {y : ℕ → C} (hy : Injective y)
    (h : ∀ n, ∀ U, IsOpen U → y n ∈ U → (A ∩ U).Infinite) : ¬ Few A := by
  rintro ⟨F, hF, h'⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (infinite_range_of_injective hy).exists_notMem_finite hF
  obtain ⟨U, V, hU, hV, hFU, hyV, hd⟩ := normal_separation hF.isClosed
    (isClosed_singleton (x := y n)) (disjoint_singleton_right.2 hn)
  refine h n V hV (hyV rfl) ((h' U hU hFU).subset ?_)
  exact fun a ha ↦ ⟨ha.1, fun haU ↦ disjoint_left.1 hd haU ha.2⟩

/-! ### The sequences -/

/-- The homeomorphisms that fix `0` and move points by infinitely many amounts. -/
@[expose] public def Wild : Type :=
  {g : C ≃ₜ C // g 0 = 0 ∧ (range fun x ↦ x + g x).Infinite}

private theorem exists_centres (s : Wild) : ∃ (y : ℕ → C) (l : C),
    Injective (fun n ↦ y n + s.val (y n)) ∧ Tendsto y atTop (𝓝 l) := by
  let e := s.property.2.natEmbedding
  choose y hy using fun n ↦ (e n).property
  obtain ⟨l, φ, hφ, hl⟩ := CompactSpace.tendsto_subseq y
  refine ⟨y ∘ φ, l, fun m n h ↦ hφ.injective (e.injective (Subtype.ext ?_)), hl⟩
  rw [← hy, ← hy]
  exact h

private theorem mk_wild : Cardinal.mk Wild ≤ Cardinal.continuum := by
  have h1 : Injective fun s : Wild ↦ fun n : ℕ ↦ s.val (TopologicalSpace.denseSeq C n) := by
    intro s s' h
    refine Subtype.ext (Homeomorph.ext fun x ↦ ?_)
    exact congrFun ((TopologicalSpace.denseRange_denseSeq C).equalizer s.val.continuous
      s'.val.continuous h) x
  refine (Cardinal.mk_le_of_injective h1).trans ?_
  rw [← Cardinal.power_def, mk_C, Cardinal.mk_nat, Cardinal.continuum_power_aleph0]

private theorem exists_data : ∃ (y : Wild → ℕ → C) (l : Wild → C) (z : Wild → ℕ → C),
    (∀ s, Injective fun n ↦ y s n + s.val (y s n)) ∧ (∀ s, Tendsto (y s) atTop (𝓝 (l s))) ∧
      (∀ s i, ∀ k < i, z s i k = y s i.unpair.1 k) ∧ (∀ s, Injective (z s)) ∧
      (∀ s n, ∀ i < n, ∀ j < n, ∀ k < n, s.val (z s n) ≠ z s i + s.val (z s j) + z s k ∧
        z s n ≠ s.val (z s i) + s.val (z s j) + z s k) ∧
      ∀ s s', s ≠ s' → (∀ i k l l', i ≠ k → z s i + z s k ≠ s'.val (z s' l) + s'.val (z s' l')) ∨
        ∀ i k l l', i ≠ k → s'.val (z s' i) + s'.val (z s' k) ≠ z s l + z s l' := by
  choose y l hy hl using exists_centres
  obtain ⟨z, h1, h2, h3, h4⟩ := exists_family mk_wild (fun s ↦ s.val) (fun s ↦ s.val.injective)
    fun s i ↦ y s i.unpair.1
  exact ⟨y, l, z, hy, hl, h1, h2, h3, h4⟩

/-- The sequence belonging to a homeomorphism. -/
public noncomputable def seq : Wild → ℕ → C := exists_data.choose_spec.choose_spec.choose

variable (s : Wild)

private noncomputable def cent : ℕ → C := exists_data.choose s

private theorem cent_inj : Injective fun n ↦ cent s n + s.val (cent s n) :=
  exists_data.choose_spec.choose_spec.choose_spec.1 s

private theorem cent_tendsto : Tendsto (cent s) atTop (𝓝 (exists_data.choose_spec.choose s)) :=
  exists_data.choose_spec.choose_spec.choose_spec.2.1 s

private theorem seq_mem (i : ℕ) : seq s i ∈ cyl i (cent s i.unpair.1) :=
  exists_data.choose_spec.choose_spec.choose_spec.2.2.1 s i

public theorem seq_injective : Injective (seq s) :=
  exists_data.choose_spec.choose_spec.choose_spec.2.2.2.1 s

private theorem seq_rel {n i j k : ℕ} (hi : i < n) (hj : j < n) (hk : k < n) :
    s.val (seq s n) ≠ seq s i + s.val (seq s j) + seq s k ∧
      seq s n ≠ s.val (seq s i) + s.val (seq s j) + seq s k :=
  exists_data.choose_spec.choose_spec.choose_spec.2.2.2.2.1 s n i hi j hj k hk

private theorem seq_cross {s s' : Wild} (h : s ≠ s') :
    (∀ i k l l', i ≠ k → seq s i + seq s k ≠ s'.val (seq s' l) + s'.val (seq s' l')) ∨
      ∀ i k l l', i ≠ k → s'.val (seq s' i) + s'.val (seq s' k) ≠ seq s l + seq s l' :=
  exists_data.choose_spec.choose_spec.choose_spec.2.2.2.2.2 s s' h

private theorem few_cent : Few (closure (range (cent s))) := by
  refine ((few_of_tendsto (cent_tendsto s) 0).mono ?_).closure
  rintro _ ⟨n, rfl⟩
  exact .inl ⟨n, Nat.zero_le n, rfl⟩

/-- The accumulation points of the sequence are few. -/
public theorem few_closure_seq : Few (closure (range (seq s)) \ range (seq s)) := by
  refine (few_cent s).mono fun x ⟨hx, hxs⟩ ↦ ?_
  by_contra hxc
  obtain ⟨n, hn⟩ := exists_uniform isClosed_closure.isCompact (isOpen_compl_singleton (x := x))
    fun w hw hwx ↦ hxc (hwx ▸ hw)
  have h1 : cyl n x ∩ range (seq s) ⊆ seq s '' Iio n := by
    rintro _ ⟨h2, i, rfl⟩
    refine ⟨i, mem_Iio.2 (not_le.1 fun hi ↦ ?_), rfl⟩
    refine hn _ (subset_closure (mem_range_self i.unpair.1)) (a := x) (fun k hk ↦ ?_) rfl
    rw [← h2 k hk, seq_mem s i k (hk.trans_le hi)]
  have h3 : x ∈ closure (cyl n x ∩ range (seq s)) :=
    (isClopen_cyl n x).isOpen.inter_closure ⟨mem_cyl n x, hx⟩
  have h4 := closure_minimal h1 ((finite_Iio n).image _).isClosed h3
  exact hxs (image_subset_range _ _ h4)

/-- The sequence accumulates at infinitely many points. -/
public theorem not_few_seq : ¬ Few (range (seq s)) := by
  have hi : Injective (cent s) := fun m n h ↦ cent_inj s (by simp only [h])
  refine not_few hi fun n U hU hn ↦ ?_
  obtain ⟨N, hN⟩ := exists_cyl_subset hU hn
  have h1 : Injective fun m ↦ seq s (Nat.pair n (N + m)) := fun a b h ↦ by
    have h2 := congrArg Nat.unpair (seq_injective s h)
    simp only [Nat.unpair_pair, Prod.mk.injEq] at h2
    omega
  refine (infinite_range_of_injective h1).mono ?_
  rintro _ ⟨m, rfl⟩
  refine ⟨mem_range_self _, hN fun k hk ↦ ?_⟩
  have h3 := seq_mem s (Nat.pair n (N + m)) k
    (hk.trans_le ((Nat.le_add_right N m).trans (Nat.right_le_pair _ _)))
  rwa [Nat.unpair_pair] at h3

/-- The terms that are moved by a fixed amount are few. -/
private theorem few_level (t : C) : Few {x | x ∈ range (seq s) ∧ x + s.val x = t} := by
  have hd : Continuous fun x : C ↦ x + s.val x := continuous_id.add s.val.continuous
  refine ⟨closure (range (cent s)) ∩ {x | x + s.val x = t}, ?_, fun U hU hFU ↦ ?_⟩
  · have h1 : ({n | cent s n + s.val (cent s n) = t}).Subsingleton := fun m hm n hn ↦
      cent_inj s (hm.trans hn.symm)
    refine ((h1.finite.image (cent s)).union (finite_singleton
      (exists_data.choose_spec.choose s))).subset ?_
    rintro x ⟨hx, hxt⟩
    have h2 : range (cent s) ⊆ range (cent s) ∪ {exists_data.choose_spec.choose s} :=
      subset_union_left
    have h3 : IsClosed (range (cent s) ∪ {exists_data.choose_spec.choose s}) := by
      rw [union_comm]
      exact (cent_tendsto s).isCompact_insert_range.isClosed
    rcases closure_minimal h2 h3 hx with ⟨n, rfl⟩ | h4
    · exact .inl ⟨n, hxt, rfl⟩
    · exact .inr h4
  · obtain ⟨n, hn⟩ := exists_uniform (K := closure (range (cent s)))
      (O := U ∪ {x | x + s.val x ≠ t}) isClosed_closure.isCompact
      (hU.union (isOpen_ne.preimage hd)) fun w hw ↦ by
        by_cases h : w + s.val w = t
        · exact .inl (hFU ⟨hw, h⟩)
        · exact .inr h
    refine ((finite_Iio n).image (seq s)).subset ?_
    rintro _ ⟨⟨⟨i, rfl⟩, hi⟩, hiU⟩
    refine ⟨i, mem_Iio.2 (not_le.1 fun hni ↦ ?_), rfl⟩
    rcases hn _ (subset_closure (mem_range_self i.unpair.1))
      (fun k hk ↦ seq_mem s i k (hk.trans_le hni)) with h | h
    · exact hiU h
    · exact h hi

private theorem eq_of_add {p q a b t : C} (h : p + t = a) (h' : q + t = b) : p + q = a + b := by
  subst h h'
  rw [add_add_add_comm, add_self, add_zero]

/-- The image of the sequence of `s` meets every translate of every sequence in few points. -/
public theorem few_inter (s' : Wild) (t : C) :
    Few {x | x ∈ s.val '' range (seq s) ∧ x + t ∈ range (seq s')} := by
  by_cases hs : s' = s
  · subst hs
    have hfin : {i | ∃ j, i ≠ j ∧ s'.val (seq s' i) + t = seq s' j}.Finite := by
      by_contra hinf
      obtain ⟨i₀, j₀, -, h₀⟩ := Set.Infinite.nonempty hinf
      obtain ⟨k, ⟨l, hkl, hk⟩, hlt⟩ := Set.Infinite.exists_gt hinf (max i₀ j₀)
      have hi : i₀ < k := (le_max_left _ _).trans_lt hlt
      have hj : j₀ < k := (le_max_right _ _).trans_lt hlt
      have h1 := eq_of_add hk h₀
      rcases lt_or_gt_of_ne hkl with h | h
      · refine (seq_rel s' h (hi.trans h) (hj.trans h)).2 ?_
        rw [h1, add_assoc, add_self, add_zero]
      · refine (seq_rel s' h hi hj).1 ?_
        rw [add_right_comm]
        exact add_eq_iff.1 h1
    refine (((few_level s' t).image s'.val).union (few_of_finite
      (hfin.image fun i ↦ s'.val (seq s' i)))).mono ?_
    rintro _ ⟨⟨_, ⟨i, rfl⟩, rfl⟩, j, hj⟩
    by_cases hij : i = j
    · subst hij
      refine .inl ⟨_, ⟨mem_range_self i, ?_⟩, rfl⟩
      rw [add_eq_iff.1 hj.symm, ← add_assoc, add_self, zero_add]
    · exact .inr ⟨i, ⟨j, hij, hj.symm⟩, rfl⟩
  · refine few_of_finite (Set.Subsingleton.finite ?_)
    rintro _ ⟨⟨_, ⟨i, rfl⟩, rfl⟩, j, hj⟩ _ ⟨⟨_, ⟨i', rfl⟩, rfl⟩, j', hj'⟩
    have h1 := eq_of_add hj.symm hj'.symm
    rcases seq_cross hs with h | h
    · by_cases hjj : j = j'
      · subst hjj
        exact add_right_cancel (hj.symm.trans hj')
      · exact (h j j' i i' hjj h1.symm).elim
    · by_cases hii : i = i'
      · rw [hii]
      · exact (h i i' j j' hii h1).elim

end TopologyByExample.OpenProblems.Resolved.TamePieces
