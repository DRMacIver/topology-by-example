/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.SparseTwin001
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01

/-!
# A pseudoradial α₄ space containing βℕ

We adjoin to `βℕ` new points, each the limit of a single chain. A chain is a sequence, or it
is indexed by a well-order in which every sequence is strictly bounded. A new point carries the
filter on `ℕ` of all sets belonging to almost every term of its chain.

*Chains.* Let `A ⊆ βℕ` and let `q` be in its closure. By induction on the size of a family `E`
of subsets of `ℕ` whose members have a common ultrafilter in the closure of `A`, we reach from
`A` a point whose filter contains `E`. If `E` leaves infinitely many ultrafilters in the closure of
`A`, then some map `e : ℕ → [0,1]` has every point of the interval as a limit along one of them,
and we can choose the terms of the chain with distinct limits under `e`. For `E = q` the point
reached is `q`. So the space is pseudoradial.

*Sequences.* Let a countable set converge to a new point at the end of a long chain. Distinct
limits under `e` force all but finitely many of the ultrafilters in the set to contain the filter of
that point (`avoid`, `old_part`). Such ultrafilters lie in every neighbourhood of the point, so any
infinite set of them converges to it. No infinite set converges to an old point
(`not_converges_old`). A set of new points is *thin* if every chain whose
limit is not in the set is eventually outside it. Thin sets are closed, and each new point is on
only one chain. So a countable set of new points converges only to the limit of a chain of type
`ω`, where it consists of terms of the chain up to a finite set. This gives α₄.

The new points are the addresses of nodes in trees of chains. An ultrafilter may occur at
many nodes, but gives only one point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.BetaNatPseudoradial

open RadialMore Alpha

private instance : Infinite unitInterval := Set.infinite_coe_iff.mpr (Icc_infinite zero_lt_one)
variable {ι M : Type*}

/-- An infinite set of ultrafilters contains a sequence with pairwise disjoint members. -/
theorem separate {T : Set (Ultrafilter ℕ)} (hT : T.Infinite) :
    ∃ (t : ℕ → Ultrafilter ℕ) (c : ℕ → Set ℕ), Injective t ∧ (∀ n, t n ∈ T) ∧
      (∀ n, c n ∈ t n) ∧ Pairwise (Disjoint on c) := by
  have := hT.to_subtype
  obtain ⟨U, hi, ho, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint T
  choose t ht using fun n ↦ (hi n).nonempty
  have hs (n : ℕ) : ∃ d : Set ℕ, d ∈ (t n).val ∧ ∀ u : T, d ∈ u.val → u ∈ U n := by
    obtain ⟨V, hV, he⟩ := isOpen_induced_iff.mp (ho n)
    have hm : (t n).val ∈ V := by
      have := ht n
      rwa [← he] at this
    obtain ⟨_, ⟨d, rfl⟩, hd, hdV⟩ :=
      ultrafilterBasis_is_basis.exists_subset_of_mem_open hm hV
    exact ⟨d, hd, fun u hu ↦ by rw [← he]; exact hdV hu⟩
  choose d hd1 hd2 using hs
  have hn {m n : ℕ} (h : m ≠ n) : d m ∉ (t n).val := fun hm ↦
    (disjoint_left.mp (hd h) (hd2 m _ hm)) (ht n)
  refine ⟨fun n ↦ (t n).val, fun n ↦ d n \ ⋃ m ∈ Finset.range n, d m, fun m n h ↦ ?_,
    fun n ↦ (t n).property, fun n ↦ ?_, ?_⟩
  · by_contra hne
    exact hn hne (by have h' : (t m).val = (t n).val := h; rw [← h']; exact hd1 m)
  · change d n \ ⋃ m ∈ Finset.range n, d m ∈ ((t n).val : Filter ℕ)
    rw [sdiff_eq]
    refine Filter.inter_mem (hd1 n) ?_
    rw [compl_iUnion₂]
    refine (biInter_finset_mem _).mpr fun m hm ↦ ?_
    exact Ultrafilter.compl_mem_iff_notMem.mpr (hn (Finset.mem_range.mp hm).ne)
  · refine (pairwise_disjoint_on _).mpr fun m n h ↦ disjoint_left.mpr fun a ha hb ↦ ?_
    exact hb.2 (mem_biUnion (Finset.mem_coe.mpr (Finset.mem_range.mpr h)) ha.1)

/-- If filters have distinct limits under one map into a compact metric space, a set belonging
to all but at most one of them is omitted by infinitely many of the given ultrafilters. -/
theorem avoid [MetricSpace M] [CompactSpace M] {φ : ι → Filter ℕ} {e : ℕ → M} {x : ι → M}
    (hx : Injective x) (he : ∀ i, Tendsto e (φ i) (𝓝 (x i))) {T : Set (Ultrafilter ℕ)}
    (hT : T.Infinite) (h : ∀ t ∈ T, ∃ b, (∀ i, b ∈ φ i) ∧ b ∉ t) :
    ∃ (c : Set ℕ) (S : Set ι), S.Subsingleton ∧ (∀ i ∉ S, c ∈ φ i) ∧ {t ∈ T | c ∉ t}.Infinite := by
  obtain ⟨t, d, hi, ht, hd, hdd⟩ := separate hT
  choose b hb hbt using fun n ↦ h (t n) (ht n)
  have hl (n : ℕ) : ∃ y, Tendsto e (t n) (𝓝 y) := by
    obtain ⟨y, _, hy⟩ := isCompact_univ.ultrafilter_le_nhds ((t n).map e) (by simp)
    exact ⟨y, hy⟩
  choose y hy using hl
  obtain ⟨z, _, s, hs, hz⟩ := isCompact_univ.tendsto_subseq (x := y) (fun n ↦ mem_univ _)
  let g (m : ℕ) : Set ℕ := (d (s m) ∩ (b (s m))ᶜ) ∩ e ⁻¹' Metric.ball (y (s m)) (1 / (m + 1))
  have hg (m : ℕ) : g m ∈ t (s m) := by
    refine inter_mem (inter_mem (hd _) (Ultrafilter.compl_mem_iff_notMem.mpr (hbt _))) ?_
    exact hy _ (Metric.ball_mem_nhds _ (by positivity))
  refine ⟨(⋃ m, g m)ᶜ, {i | x i = z}, fun i hi j hj ↦ hx (hi.trans hj.symm), fun i hi ↦ ?_, ?_⟩
  · have hr : 0 < dist (x i) z / 3 := by
      have := dist_pos.mpr (show x i ≠ z from hi)
      positivity
    have h1 : ∀ᶠ m in atTop, dist (y (s m)) z < dist (x i) z / 3 := by
      have := Metric.tendsto_nhds.mp hz _ hr
      exact this
    have h2 : ∀ᶠ m : ℕ in atTop, (1 : ℝ) / (m + 1) < dist (x i) z / 3 :=
      tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hr)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (h1.and h2)
    have hf : (⋂ m ∈ Finset.range N, b (s m)) ∈ φ i :=
      (biInter_finset_mem _).mpr fun m _ ↦ hb _ _
    filter_upwards [hf, he i (Metric.ball_mem_nhds _ hr)] with a ha hae
    rw [mem_compl_iff, mem_iUnion]
    rintro ⟨m, hm⟩
    by_cases hmN : m < N
    · exact hm.1.2 (mem_iInter₂.mp ha m (Finset.mem_range.mpr hmN))
    · obtain ⟨h1, h2⟩ := hN m (not_lt.mp hmN)
      have h3 : dist (e a) (y (s m)) < 1 / (m + 1) := hm.2
      have h4 : dist (e a) (x i) < dist (x i) z / 3 := hae
      have h5 := dist_triangle (x i) (e a) z
      have h6 := dist_triangle (e a) (y (s m)) z
      rw [dist_comm (x i) (e a)] at h5
      linarith
  · refine (infinite_range_of_injective (hi.comp hs.injective)).mono ?_
    rintro _ ⟨m, rfl⟩
    refine ⟨ht _, fun hm ↦ ?_⟩
    exact Ultrafilter.compl_mem_iff_notMem.mp hm
      (mem_of_superset (hg m) (subset_iUnion g m))

/-- The well-order in the type of the cardinality of a family. -/
abbrev Order (E : Set (Set ℕ)) : Type := (#E).ord.ToType

/-- An enumeration of the family by that well-order. -/
noncomputable def entry (E : Set (Set ℕ)) : Order E ≃ E :=
  (Cardinal.eq.mp (mk_ord_toType #E)).some

/-- Trees of chains. -/
inductive Tree : Type
  /-- An ultrafilter. -/
  | leaf (u : Ultrafilter ℕ)
  /-- An ultrafilter with a long chain tending to it. -/
  | lim (q : Ultrafilter ℕ) (E : Set (Set ℕ)) (f : Set ℕ → Tree)
  /-- A new limit of a sequence. -/
  | seq (f : ℕ → Tree)
  /-- A new limit of a long chain. -/
  | long (E : Set (Set ℕ)) (f : Set ℕ → Tree)

namespace Tree

/-- The filter of sets belonging to almost every term. -/
noncomputable def flt : Tree → Filter ℕ
  | leaf u => u
  | lim q _ _ => q
  | seq f => atTop.bind fun n ↦ (f n).flt
  | long E f => (atTop : Filter (Order E)).bind fun a ↦ (f (entry E a)).flt

/-- Every sequence in the order is strictly bounded. -/
def Long (E : Set (Set ℕ)) : Prop :=
  Nonempty (Order E) ∧ ∀ c : ℕ → Order E, ∃ b, ∀ n, c n < b

/-- The chains converge, and the terms of a chain with a new limit have distinct limits under
some map into the interval. -/
def Good : Tree → Prop
  | leaf _ => True
  | lim q E f => Long E ∧ (atTop : Filter (Order E)).bind (fun a ↦ (f (entry E a)).flt) ≤ q ∧
      ∀ a, (f a).Good
  | seq f => (∃ (e : ℕ → unitInterval) (x : ℕ → unitInterval), Injective x ∧
      ∀ n, Tendsto e (f n).flt (𝓝 (x n))) ∧ ∀ n, (f n).Good
  | long E f => Long E ∧ (∃ (e : ℕ → unitInterval) (x : Order E → unitInterval), Injective x ∧
      ∀ a, Tendsto e (f (entry E a)).flt (𝓝 (x a))) ∧ ∀ a, (f a).Good

/-- All ultrafilters at the leaves are in the given set. -/
def From (A : Set (Ultrafilter ℕ)) : Tree → Prop
  | leaf u => u ∈ A
  | lim _ _ f => ∀ a, (f a).From A
  | seq f => ∀ n, (f n).From A
  | long _ f => ∀ a, (f a).From A

/-- The tree represents an old point. -/
def IsPt (q : Ultrafilter ℕ) : Tree → Prop
  | leaf u => u = q
  | lim u _ _ => u = q
  | _ => False

theorem IsPt.flt {t : Tree} {q} (h : t.IsPt q) : t.flt = q := by
  cases t <;> simp_all [IsPt, Tree.flt]

theorem Good.neBot {t : Tree} (h : t.Good) : t.flt.NeBot := by
  induction t with
  | leaf u => exact u.neBot
  | lim q => exact q.neBot
  | seq f ih =>
    refine ⟨fun hb ↦ ?_⟩
    have hm : (∅ : Set ℕ) ∈ (seq f).flt := hb ▸ mem_bot
    obtain ⟨n, hn⟩ := (show ∀ᶠ n in atTop, ∅ ∈ (f n).flt from mem_bind'.mp hm).exists
    exact (ih n (h.2 n)).ne (empty_mem_iff_bot.mp hn)
  | long E f ih =>
    have := h.1.1
    refine ⟨fun hb ↦ ?_⟩
    have hm : (∅ : Set ℕ) ∈ (long E f).flt := hb ▸ mem_bot
    obtain ⟨n, hn⟩ := (show ∀ᶠ a : Order E in atTop, ∅ ∈ (f (entry E a)).flt from
      mem_bind'.mp hm).exists
    exact (ih _ (h.2.2 _)).ne (empty_mem_iff_bot.mp hn)

theorem From.mem {A : Set (Ultrafilter ℕ)} {b : Set ℕ} (hb : ∀ a ∈ A, b ∈ a) {t : Tree}
    (h : t.From A) (hg : t.Good) : b ∈ t.flt := by
  induction t with
  | leaf u => exact hb _ h
  | lim q E f ih =>
    have := hg.1.1
    have he : ∀ a, b ∈ (f a).flt := fun a ↦ ih a (h a) (hg.2.2 a)
    change b ∈ q
    by_contra hn
    obtain ⟨a, ha⟩ := (show ∀ᶠ a : Order E in atTop, bᶜ ∈ (f (entry E a)).flt from
      mem_bind'.mp (hg.2.1 (Ultrafilter.compl_mem_iff_notMem.mpr hn))).exists
    have := (hg.2.2 (entry E a)).neBot
    exact (Filter.nonempty_of_mem (inter_mem (he _) ha)).ne_empty (inter_compl_self b)
  | seq f ih => exact mem_bind'.mpr (Eventually.of_forall fun n ↦ ih n (h n) (hg.2 n))
  | long E f ih => exact mem_bind'.mpr (Eventually.of_forall fun n ↦ ih _ (h _) (hg.2.2 _))

theorem From.closure {A : Set (Ultrafilter ℕ)} {t : Tree} (h : t.From A) (hg : t.Good)
    {u : Ultrafilter ℕ} (hu : (u : Filter ℕ) ≤ t.flt) : u ∈ closure A := by
  refine ultrafilterBasis_is_basis.mem_closure_iff.mpr ?_
  rintro _ ⟨b, rfl⟩ hb
  by_contra hn
  have hc : bᶜ ∈ t.flt := h.mem (fun a ha ↦ Ultrafilter.compl_mem_iff_notMem.mpr
    fun hba ↦ hn ⟨a, hba, ha⟩) hg
  exact Ultrafilter.compl_mem_iff_notMem.mp (hu hc) hb

end Tree

theorem tendsto_ultrafilter {l : Filter ι} {t : ι → Ultrafilter ℕ} {q : Ultrafilter ℕ}
    (h : ∀ c ∈ q, ∀ᶠ i in l, c ∈ t i) : Tendsto t l (𝓝 q) := by
  refine ultrafilterBasis_is_basis.nhds_hasBasis.tendsto_right_iff.mpr ?_
  rintro _ ⟨⟨c, rfl⟩, hc⟩
  exact h c hc

/-- The ultrafilters in the closure of `A` that contain `E`. -/
def Hull (A : Set (Ultrafilter ℕ)) (E : Set (Set ℕ)) : Set (Ultrafilter ℕ) :=
  closure A ∩ ⋂ b : E, {u | b.val ∈ u}

theorem Hull.closed (A : Set (Ultrafilter ℕ)) (E : Set (Set ℕ)) : IsClosed (Hull A E) :=
  isClosed_closure.inter (isClosed_iInter fun b ↦ ultrafilter_isClosed_basic b.val)

theorem mem_hull {A : Set (Ultrafilter ℕ)} {E : Set (Set ℕ)} {u : Ultrafilter ℕ} :
    u ∈ Hull A E ↔ u ∈ closure A ∧ ∀ b ∈ E, b ∈ u := by
  simp [Hull]

theorem hull_tail {A : Set (Ultrafilter ℕ)} {E : Set (Set ℕ)} {l : Filter ι}
    {F : ι → Set (Set ℕ)} (hF : ∀ b ∈ E, ∀ᶠ i in l, b ∈ F i) {c : Set ℕ}
    (hc : ∀ u ∈ Hull A E, c ∈ u) : ∀ᶠ i in l, ∀ u ∈ Hull A (F i), c ∈ u := by
  have hk : IsCompact (closure A ∩ {u : Ultrafilter ℕ | cᶜ ∈ u}) :=
    (isClosed_closure.inter (ultrafilter_isClosed_basic _)).isCompact
  obtain ⟨s, hs⟩ := hk.elim_finite_subfamily_closed (fun b : E ↦ {u | b.val ∈ u})
    (fun b ↦ ultrafilter_isClosed_basic b.val) (by
      refine disjoint_left.mpr fun u hu hu' ↦ ?_
      exact Ultrafilter.compl_mem_iff_notMem.mp hu.2 (hc u ⟨hu.1, hu'⟩))
  have h : ∀ᶠ i in l, ∀ b ∈ s, b.val ∈ F i :=
    (Filter.eventually_all_finset s).mpr fun b _ ↦ hF _ b.property
  filter_upwards [h] with i hi u hu
  rw [mem_hull] at hu
  by_contra hn
  exact disjoint_left.mp hs ⟨hu.1, Ultrafilter.compl_mem_iff_notMem.mpr hn⟩
    (mem_iInter₂.mpr fun b hb ↦ hu.2 _ (hi b hb))

theorem eventually_eq {t : ℕ → Ultrafilter ℕ} {q : Ultrafilter ℕ} (h : Tendsto t atTop (𝓝 q)) :
    ∀ᶠ n in atTop, t n = q := by
  have := StoneCechNaturals.extremallyDisconnected
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  exact SequentiallyDiscreteSpace.eventually_eq_of_tendsto t q h

theorem no_sequence {A : Set (Ultrafilter ℕ)}
    {E : Set (Set ℕ)} {F : ℕ → Set (Set ℕ)}
    (hF : ∀ b ∈ E, ∀ᶠ i in atTop, b ∈ F i) {q : Ultrafilter ℕ} (hq : Hull A E = {q})
    {t : ℕ → Ultrafilter ℕ} (ht : ∀ n, t n ∈ Hull A (F n)) : ∀ᶠ n in atTop, t n = q := by
  apply eventually_eq
  refine tendsto_ultrafilter fun c hc ↦ ?_
  filter_upwards [hull_tail hF (c := c) (by rw [hq]; rintro _ rfl; exact hc)] with n hn
  exact hn _ (ht n)

theorem label {t : ℕ → Ultrafilter ℕ} {c : ℕ → Set ℕ} (hc : ∀ n, c n ∈ t n)
    (hd : Pairwise (Disjoint on c)) (d : ℕ → unitInterval) :
    ∃ e : ℕ → unitInterval, ∀ n, Tendsto e (t n) (𝓝 (d n)) := by
  classical
  refine ⟨fun k ↦ if h : ∃ n, k ∈ c n then d h.choose else 0, fun n ↦ ?_⟩
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [hc n] with k hk
  have h : ∃ n, k ∈ c n := ⟨n, hk⟩
  rw [dite_eq_left h]
  by_contra hne
  exact disjoint_left.mp (hd fun he ↦ hne (congrArg d he)) hk h.choose_spec

theorem spread {S : Set (Ultrafilter ℕ)} (hS : IsClosed S) (hi : S.Infinite) :
    ∃ e : ℕ → unitInterval, ∀ y, ∃ h ∈ S, Tendsto e h (𝓝 y) := by
  obtain ⟨t, c, _, ht, hc, hd⟩ := separate hi
  obtain ⟨e, he⟩ := label hc hd (TopologicalSpace.denseSeq unitInterval)
  refine ⟨e, fun y ↦ ?_⟩
  have hk := (hS.isCompact.image (continuous_ultrafilter_extend e)).isClosed
  have hr : range (TopologicalSpace.denseSeq unitInterval) ⊆ Ultrafilter.extend e '' S := by
    rintro _ ⟨n, rfl⟩
    exact ⟨t n, ht n, ultrafilter_extend_eq_iff.mpr (he n)⟩
  have hu := (TopologicalSpace.denseRange_denseSeq unitInterval).closure_eq ▸
    closure_minimal hr hk
  obtain ⟨h, hh, hy⟩ := hu (mem_univ y)
  exact ⟨h, hh, ultrafilter_extend_eq_iff.mp hy⟩

/-- A tree over `A` whose filter contains `E`, and which represents `q` if `q` is the only
possible ultrafilter. -/
def Reach (A : Set (Ultrafilter ℕ)) (E : Set (Set ℕ)) : Prop :=
  ∃ t : Tree, t.Good ∧ t.From A ∧ (∀ b ∈ E, b ∈ t.flt) ∧ ∀ q, Hull A E = {q} → t.IsPt q

variable {A : Set (Ultrafilter ℕ)} {E : Set (Set ℕ)}

theorem reach_countable (hE : E.Countable) (h : (Hull A E).Nonempty) : Reach A E := by
  by_cases ha : ∃ a ∈ A, ∀ b ∈ E, b ∈ a
  · obtain ⟨a, ha, hb⟩ := ha
    refine ⟨.leaf a, trivial, ha, hb, fun q hq ↦ ?_⟩
    exact mem_singleton_iff.mp (hq ▸ mem_hull.mpr ⟨subset_closure ha, hb⟩)
  obtain ⟨u, hu⟩ := h
  rw [mem_hull] at hu
  obtain ⟨g, hg⟩ := (hE.insert Set.univ).exists_eq_range (insert_nonempty _ _)
  have hgu (n) : g n ∈ u := by
    have : g n ∈ insert Set.univ E := hg ▸ mem_range_self n
    rcases this with h | h
    · rw [h]; exact univ_mem
    · exact hu.2 _ h
  have hx (n : ℕ) : ∃ a ∈ A, ∀ i ≤ n, g i ∈ a := by
    have hB : (⋂ i ∈ Finset.range (n + 1), g i) ∈ (u : Filter ℕ) :=
      (biInter_finset_mem _).mpr fun i _ ↦ hgu i
    obtain ⟨a, ha, haA⟩ := mem_closure_iff.mp hu.1 _ (ultrafilter_isOpen_basic _) hB
    exact ⟨a, haA, fun i hi ↦ mem_of_superset ha
      (biInter_subset_of_mem (Finset.mem_coe.mpr (Finset.mem_range.mpr (by omega))))⟩
  choose a haA hag using hx
  have hev : ∀ b ∈ E, ∃ N, ∀ n ≥ N, b ∈ a n := by
    intro b hb
    obtain ⟨N, rfl⟩ : b ∈ range g := hg ▸ mem_insert_of_mem _ hb
    exact ⟨N, fun n hn ↦ hag n N hn⟩
  have hT : (range a).Infinite := by
    intro hf
    have := hf.to_subtype
    obtain ⟨⟨v, m, hm⟩, hv⟩ := Finite.exists_infinite_fiber (rangeFactorization a)
    refine ha ⟨v, hm ▸ haA m, fun b hb ↦ ?_⟩
    obtain ⟨N, hN⟩ := hev b hb
    obtain ⟨n, hn, hNn⟩ := (Set.infinite_coe_iff.mp hv).exists_gt N
    have : a n = v := congrArg Subtype.val hn
    exact this ▸ hN n hNn.le
  obtain ⟨t, c, hi, ht, hc, hd⟩ := separate hT
  have hbt : ∀ b ∈ E, ∀ᶠ n in atTop, b ∈ t n := by
    intro b hb
    obtain ⟨N, hN⟩ := hev b hb
    have hf : (t ⁻¹' (a '' Iio N)).Finite := ((finite_Iio N).image a).preimage hi.injOn
    rw [← Nat.cofinite_eq_atTop]
    refine hf.subset fun n hn ↦ ?_
    obtain ⟨m, hm⟩ := ht n
    refine ⟨m, ?_, hm⟩
    by_contra hmn
    exact hn (show b ∈ t n by rw [← hm]; exact hN m (not_lt.mp hmn))
  obtain ⟨x⟩ : Nonempty (ℕ ↪ unitInterval) := ⟨Infinite.natEmbedding _⟩
  obtain ⟨e, he⟩ := label hc hd x
  refine ⟨.seq fun n ↦ .leaf (t n), ⟨⟨e, x, x.injective, he⟩, fun _ ↦ trivial⟩, fun n ↦ ?_,
    fun b hb ↦ mem_bind'.mpr (hbt b hb), fun q hq ↦ ?_⟩
  · obtain ⟨m, hm⟩ := ht n
    change t n ∈ A
    rw [← hm]
    exact haA m
  · exfalso
    obtain ⟨N, hN⟩ := eventually_atTop.mp (no_sequence (F := fun n ↦ {b ∈ E | b ∈ t n})
      (fun b hb ↦ (hbt b hb).mono fun _ h ↦ ⟨hb, h⟩) hq (t := t) fun n ↦ mem_hull.mpr
        ⟨by obtain ⟨m, hm⟩ := ht n; rw [← hm]; exact subset_closure (haA m), fun b hb ↦ hb.2⟩)
    have := hi ((hN N le_rfl).trans (hN (N + 1) (by omega)).symm)
    omega

/-- The entries before a given place. -/
noncomputable def seg (E : Set (Set ℕ)) (a : Order E) : Set (Set ℕ) :=
  (fun b ↦ (entry E b).val) '' Iio a

theorem seg_subset (a : Order E) : seg E a ⊆ E := by
  rintro _ ⟨b, _, rfl⟩
  exact (entry E b).property

theorem mk_seg (a : Order E) : #(seg E a) < #E := by
  refine mk_image_le.trans_lt ?_
  have := Cardinal.mk_Iio_lt a (by simp)
  simpa using this

theorem mem_seg {b : Set ℕ} (hb : b ∈ E) : ∃ a : Order E, ∀ a' > a, b ∈ seg E a' :=
  ⟨(entry E).symm ⟨b, hb⟩, fun a' h ↦ ⟨_, h, by simp⟩⟩

theorem Hull.anti {E F : Set (Set ℕ)} (h : E ⊆ F) : Hull A F ⊆ Hull A E := fun _ hu ↦
  mem_hull.mpr ⟨hu.1, fun b hb ↦ (mem_hull.mp hu).2 b (h hb)⟩

theorem long_or (hE : ℵ₀ < #E) : Tree.Long E ∨ ∃ c : ℕ → Order E, ∀ b ∈ E, ∀ᶠ n in atTop,
    b ∈ seg E (c n) := by
  have hne : Nonempty (Order E) := by
    rw [← mk_ne_zero_iff, mk_ord_toType]
    exact (aleph0_pos.trans hE).ne'
  have := Cardinal.noMaxOrder hE.le
  by_cases h : ∀ c : ℕ → Order E, ∃ b, ∀ n, c n < b
  · exact .inl ⟨hne, h⟩
  push Not at h
  obtain ⟨c, hc⟩ := h
  refine .inr ⟨partialSups c, fun b hb ↦ ?_⟩
  obtain ⟨a, ha⟩ := mem_seg hb
  obtain ⟨a', ha'⟩ := exists_gt a
  obtain ⟨n, hn⟩ := hc a'
  filter_upwards [eventually_ge_atTop n] with m hm
  exact ha _ (ha'.trans_le (hn.trans (le_partialSups_of_le c hm)))

/-- Index the terms of a chain by all subsets of `ℕ`. -/
theorem exists_fill (hA : A.Nonempty) (t : Order E → Tree) (hg : ∀ a, (t a).Good)
    (hf : ∀ a, (t a).From A) : ∃ f : Set ℕ → Tree, (∀ b, (f b).Good) ∧ (∀ b, (f b).From A) ∧
      ∀ a, f (entry E a) = t a := by
  obtain ⟨u, hu⟩ := hA
  have hi : Injective fun a : Order E ↦ (entry E a).val :=
    Subtype.val_injective.comp (entry E).injective
  refine ⟨extend (fun a : Order E ↦ (entry E a).val) t fun _ ↦ .leaf u, fun b ↦ ?_, fun b ↦ ?_,
    fun a ↦ hi.extend_apply _ _ a⟩
  all_goals
    by_cases h : ∃ a : Order E, (entry E a).val = b
    · obtain ⟨a, rfl⟩ := h
      rw [hi.extend_apply]
      first | exact hg a | exact hf a
    · rw [extend_apply' _ _ _ h]
      first | exact trivial | exact hu

theorem reach_single (hE : ℵ₀ < #E) (ih : ∀ F : Set (Set ℕ), #F < #E → (Hull A F).Nonempty →
    Reach A F) {q : Ultrafilter ℕ} (hq : Hull A E = {q}) :
    ∃ t : Tree, t.Good ∧ t.From A ∧ t.IsPt q := by
  have hqm : q ∈ Hull A E := hq ▸ rfl
  have hA : A.Nonempty := closure_nonempty_iff.mp ⟨q, hqm.1⟩
  have hs (a : Order E) : (Hull A (seg E a)).Nonempty := ⟨q, Hull.anti (seg_subset a) hqm⟩
  rcases long_or hE with hL | ⟨c, hc⟩
  · choose t hg hf hb _ using fun a ↦ ih _ (mk_seg a) (hs a)
    obtain ⟨f, hfg, hff, hfe⟩ := exists_fill hA t hg hf
    refine ⟨.lim q E f, ⟨hL, fun d hd ↦ mem_bind'.mpr ?_, hfg⟩, hff, rfl⟩
    have := hL.1
    have hev : ∀ b ∈ E, ∀ᶠ a : Order E in atTop, b ∈ seg E a := by
      intro b hb
      obtain ⟨a, ha⟩ := mem_seg hb
      obtain ⟨a', ha'⟩ := hL.2 fun _ ↦ a
      exact eventually_atTop.mpr ⟨a', fun x hx ↦ ha x ((ha' 0).trans_le hx)⟩
    filter_upwards [hull_tail hev (c := d) (by rw [hq]; rintro _ rfl; exact hd)] with a ha
    rw [hfe]
    refine mem_iff_ultrafilter.mpr fun u hu ↦ ha u (mem_hull.mpr
      ⟨(hf a).closure (hg a) hu, fun b hbs ↦ hu (hb a b hbs)⟩)
  · by_cases h : ∃ n, Hull A (seg E (c n)) = {q}
    · obtain ⟨n, hn⟩ := h
      obtain ⟨t, hg, hf, _, ht⟩ := ih _ (mk_seg _) (hs (c n))
      exact ⟨t, hg, hf, ht q hn⟩
    · push Not at h
      have hx (n : ℕ) : ∃ u ∈ Hull A (seg E (c n)), u ≠ q := by
        by_contra! hx
        exact h n (subset_antisymm hx (singleton_subset_iff.mpr (Hull.anti (seg_subset _) hqm)))
      choose u hu hne using hx
      obtain ⟨n, hn⟩ := (no_sequence hc hq hu).exists
      exact (hne n hn).elim

theorem mk_order_le : Nonempty (Order E ↪ unitInterval) := by
  change #(Order E) ≤ #unitInterval
  rw [mk_ord_toType]
  refine (mk_set_le E).trans ?_
  rw [mk_set_nat]
  exact (Cardinal.mk_Icc_real zero_lt_one).ge

theorem reach_spread (hE : ℵ₀ < #E) (ih : ∀ F : Set (Set ℕ), #F < #E → (Hull A F).Nonempty →
    Reach A F) (hi : (Hull A E).Infinite) : Reach A E := by
  have hA : A.Nonempty := closure_nonempty_iff.mp ⟨_, hi.nonempty.some_mem.1⟩
  obtain ⟨e, he⟩ := spread (Hull.closed A E) hi
  have key (y : unitInterval) (a : Order E) : ∃ t : Tree, t.Good ∧ t.From A ∧
      (∀ b ∈ seg E a, b ∈ t.flt) ∧ Tendsto e t.flt (𝓝 y) := by
    let F := seg E a ∪ range fun k : ℕ ↦ e ⁻¹' Metric.ball y (1 / ((k : ℝ) + 1))
    obtain ⟨h, hh, hy⟩ := he y
    obtain ⟨t, hg, hf, hb, _⟩ := ih F
      ((mk_union_le _ _).trans_lt (add_lt_of_lt hE.le (mk_seg a)
        ((countable_range _).le_aleph0.trans_lt hE)))
      ⟨h, mem_hull.mpr ⟨hh.1, by
        rintro b (hb | ⟨k, rfl⟩)
        · exact (mem_hull.mp hh).2 b (seg_subset a hb)
        · exact hy (Metric.ball_mem_nhds _ (by positivity))⟩⟩
    refine ⟨t, hg, hf, fun b hbs ↦ hb b (.inl hbs), ?_⟩
    refine Metric.nhds_basis_ball_inv_nat_succ.tendsto_right_iff.mpr fun k _ ↦ ?_
    exact hb _ (.inr ⟨k, rfl⟩)
  have hn (q) : Hull A E ≠ {q} := fun h ↦ hi (h ▸ finite_singleton q)
  rcases long_or hE with hL | ⟨c, hc⟩
  · obtain ⟨x⟩ := mk_order_le (E := E)
    choose t hg hf hb hx using fun a ↦ key (x a) a
    obtain ⟨f, hfg, hff, hfe⟩ := exists_fill hA t hg hf
    refine ⟨.long E f, ⟨hL, ⟨e, x, x.injective, fun a ↦ by rw [hfe]; exact hx a⟩, hfg⟩, hff,
      fun b hbE ↦ mem_bind'.mpr ?_, fun q hq ↦ (hn q hq).elim⟩
    obtain ⟨a, ha⟩ := mem_seg hbE
    obtain ⟨a', ha'⟩ := hL.2 fun _ ↦ a
    have := hL.1
    refine eventually_atTop.mpr ⟨a', fun z hz ↦ ?_⟩
    rw [hfe]
    exact hb z b (ha z ((ha' 0).trans_le hz))
  · obtain ⟨x⟩ : Nonempty (ℕ ↪ unitInterval) := ⟨Infinite.natEmbedding _⟩
    choose t hg hf hb hx using fun n ↦ key (x n) (c n)
    exact ⟨.seq t, ⟨⟨e, x, x.injective, hx⟩, hg⟩, hf,
      fun b hbE ↦ mem_bind'.mpr ((hc b hbE).mono fun n h ↦ hb n b h),
      fun q hq ↦ (hn q hq).elim⟩

theorem reach (E : Set (Set ℕ)) (h : (Hull A E).Nonempty) : Reach A E := by
  obtain ⟨κ, hκ⟩ : ∃ κ, κ = #E := ⟨_, rfl⟩
  induction κ using WellFoundedLT.induction generalizing E with
  | ind κ ih =>
  subst hκ
  have ih' : ∀ F : Set (Set ℕ), #F < #E → (Hull A F).Nonempty → Reach A F :=
    fun F hF hn ↦ ih _ hF F hn rfl
  by_cases hE : #E ≤ ℵ₀
  · exact reach_countable (le_aleph0_iff_set_countable.mp hE) h
  rw [not_le] at hE
  by_cases hi : (Hull A E).Infinite
  · exact reach_spread hE ih' hi
  rw [not_infinite] at hi
  obtain ⟨q, hq⟩ := h
  obtain ⟨_, ⟨b, rfl⟩, hbq, hb⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open
    (show q ∈ (Hull A E \ {q})ᶜ from fun h ↦ h.2 rfl) hi.sdiff.isClosed.isOpen_compl
  have hc : #(insert b E : Set (Set ℕ)) = #E := by
    refine le_antisymm (mk_insert_le.trans ?_) (mk_le_mk_of_subset (subset_insert _ _))
    exact (add_one_eq hE.le).le
  have hs : Hull A (insert b E) = {q} := by
    refine Subset.antisymm (fun u hu ↦ ?_) (singleton_subset_iff.mpr (mem_hull.mpr ⟨hq.1, ?_⟩))
    · by_contra hne
      exact hb ((mem_hull.mp hu).2 b (mem_insert _ _)) ⟨Hull.anti (subset_insert _ _) hu, hne⟩
    · rintro c (rfl | hcE)
      · exact hbq
      · exact (mem_hull.mp hq).2 c hcE
  obtain ⟨t, hg, hf, ht⟩ := reach_single (hc ▸ hE) (hc ▸ ih') hs
  refine ⟨t, hg, hf, fun c hcE ↦ ht.flt ▸ (mem_hull.mp hq).2 c hcE, fun q' hq' ↦ ?_⟩
  have : q = q' := by rw [hq'] at hq; exact hq
  exact this ▸ ht


namespace Tree

/-- One step down a tree, with an arbitrary value at an invalid step. -/
def child : Tree → ℕ ⊕ Set ℕ → Tree
  | seq f, .inl n => f n
  | lim _ _ f, .inr a => f a
  | long _ f, .inr a => f a
  | _, _ => leaf (pure 0)

theorem Good.child {t : Tree} (h : t.Good) (i : ℕ ⊕ Set ℕ) : (t.child i).Good := by
  cases t <;> cases i <;> first | exact trivial | exact h.2 _ | exact h.2.2 _

/-- The ultrafilter represented by a tree, if any. -/
def value : Tree → Option (Ultrafilter ℕ)
  | leaf u => some u
  | lim q _ _ => some q
  | _ => none

end Tree

/-- A tree and a path in it, last step first. -/
abbrev Address := {t : Tree // t.Good} × List (ℕ ⊕ Set ℕ)

/-- The subtree at an address. -/
def node (a : Address) : Tree := a.2.foldr (fun i t ↦ t.child i) a.1.val

theorem node_good (a : Address) : (node a).Good := by
  obtain ⟨t, p⟩ := a
  induction p with
  | nil => exact t.property
  | cons i p ih => exact ih.child i

/-- Extend the path by one step. -/
def down (a : Address) (i : ℕ ⊕ Set ℕ) : Address := (a.1, i :: a.2)

theorem node_down (a : Address) (i) : node (down a i) = (node a).child i := rfl

theorem down_injective (a : Address) : Injective (down a) := fun i j h ↦ by
  simpa [down] using h

/-- The ultrafilters, and the addresses of all new limits. -/
def Point : Type := Ultrafilter ℕ ⊕ {a : Address // (node a).value = none}

namespace Point

/-- An ultrafilter as a point. -/
def old (u : Ultrafilter ℕ) : Point := .inl u
/-- A new limit as a point. -/
def new (a : {a : Address // (node a).value = none}) : Point := .inr a

theorem new_injective : Injective new := Sum.inr_injective
theorem old_injective : Injective old := Sum.inl_injective
theorem old_ne_new (u a) : old u ≠ new a := Sum.inl_ne_inr

theorem cases (x : Point) : (∃ u, x = old u) ∨ ∃ a, x = new a := by
  rcases x with u | a
  · exact .inl ⟨u, rfl⟩
  · exact .inr ⟨a, rfl⟩

open Classical in
/-- The point at an address. -/
noncomputable def pointAt (a : Address) : Point :=
  if h : (node a).value = none then new ⟨a, h⟩ else old ((node a).value.get
    (Option.isSome_iff_ne_none.mpr h))

theorem at_none {a : Address} (h : (node a).value = none) : pointAt a = new ⟨a, h⟩ :=
  dite_eq_left h

theorem at_some {a : Address} {u} (h : (node a).value = some u) : pointAt a = old u := by
  have : (node a).value ≠ none := by simp [h]
  rw [pointAt, dite_eq_right this]
  simp [h]

theorem at_eq_new {a : Address} {c} (h : pointAt a = new c) : a = c.val := by
  by_cases hn : (node a).value = none
  · rw [at_none hn] at h
    exact congrArg Subtype.val (new_injective h)
  · obtain ⟨u, hu⟩ := Option.ne_none_iff_exists'.mp hn
    rw [at_some hu] at h
    exact (old_ne_new _ _ h).elim

theorem exists_at (x : Point) : ∃ a, pointAt a = x := by
  rcases x.cases with ⟨u, rfl⟩ | ⟨a, rfl⟩
  · exact ⟨(⟨.leaf u, trivial⟩, []), at_some rfl⟩
  · exact ⟨a.val, at_none a.property⟩

/-- The filter on `ℕ` of a point. -/
noncomputable def trace : Point → Filter ℕ
  | .inl u => u
  | .inr a => (node a.val).flt

theorem trace_at (a : Address) : (pointAt a).trace = (node a).flt := by
  by_cases h : (node a).value = none
  · rw [at_none h]; rfl
  · obtain ⟨u, hu⟩ := Option.ne_none_iff_exists'.mp h
    rw [at_some hu]
    change (u : Filter ℕ) = _
    generalize node a = t at hu
    cases t <;> simp_all [Tree.value, Tree.flt]

theorem trace_neBot (x : Point) : x.trace.NeBot := by
  obtain ⟨a, rfl⟩ := x.exists_at
  rw [trace_at]
  exact (node_good a).neBot

/-- The filter of tails of the chain at an address. -/
noncomputable def tail (a : Address) : Filter Point :=
  match node a with
  | .leaf _ => pure (pointAt a)
  | .lim _ E _ => map (fun x : Order E ↦ pointAt (down a (.inr (entry E x)))) atTop
  | .seq _ => map (fun n ↦ pointAt (down a (.inl n))) atTop
  | .long E _ => map (fun x : Order E ↦ pointAt (down a (.inr (entry E x)))) atTop

theorem tail_leaf {a u} (h : node a = .leaf u) : tail a = pure (pointAt a) := by
  rw [tail, h]

theorem tail_lim {a q E f} (h : node a = .lim q E f) :
    tail a = map (fun x : Order E ↦ pointAt (down a (.inr (entry E x)))) atTop := by
  rw [tail, h]

theorem tail_seq {a f} (h : node a = .seq f) :
    tail a = map (fun n ↦ pointAt (down a (.inl n))) atTop := by
  rw [tail, h]

theorem tail_long {a E f} (h : node a = .long E f) :
    tail a = map (fun x : Order E ↦ pointAt (down a (.inr (entry E x)))) atTop := by
  rw [tail, h]

theorem trace_tail {a : Address} {b : Set ℕ} (hb : b ∈ (pointAt a).trace) :
    ∀ᶠ y in tail a, b ∈ y.trace := by
  have hg := node_good a
  rw [trace_at] at hb
  cases h : node a with
  | leaf u =>
    rw [tail_leaf h]
    exact (trace_at a ▸ hb :)
  | lim q E f =>
    rw [h] at hb hg
    rw [tail_lim h, eventually_map]
    filter_upwards [mem_bind'.mp (hg.2.1 hb)] with x hx
    rw [trace_at, node_down, h]
    exact hx
  | seq f =>
    rw [h] at hb
    rw [tail_seq h, eventually_map]
    filter_upwards [mem_bind'.mp hb] with x hx
    rw [trace_at, node_down, h]
    exact hx
  | long E f =>
    rw [h] at hb
    rw [tail_long h, eventually_map]
    filter_upwards [mem_bind'.mp hb] with x hx
    rw [trace_at, node_down, h]
    exact hx

theorem tail_form (a : Address) :
    ∀ᶠ y in tail a, (∃ u, y = old u) ∨ ∃ i, y = pointAt (down a i) := by
  cases h : node a with
  | leaf u =>
    rw [tail_leaf h]
    exact .inl ⟨u, at_some (by rw [h]; rfl)⟩
  | lim q E f =>
    rw [tail_lim h, eventually_map]
    exact Eventually.of_forall fun x ↦ .inr ⟨_, rfl⟩
  | seq f =>
    rw [tail_seq h, eventually_map]
    exact Eventually.of_forall fun x ↦ .inr ⟨_, rfl⟩
  | long E f =>
    rw [tail_long h, eventually_map]
    exact Eventually.of_forall fun x ↦ .inr ⟨_, rfl⟩

private theorem long_countable {E : Set (Set ℕ)} (hE : Tree.Long E) (a : Address) {S : Set Point}
    (hS : S.Countable) (hn : ∀ u, old u ∉ S) :
    ∀ᶠ x : Order E in atTop, pointAt (down a (.inr (entry E x))) ∉ S := by
  have := hE.1
  let J := {x : Order E | pointAt (down a (.inr (entry E x))) ∈ S}
  have hi : InjOn (fun x : Order E ↦ pointAt (down a (.inr (entry E x)))) J := by
    intro x hx y hy hxy
    obtain ⟨u, hu⟩ | ⟨c, hc⟩ := (pointAt (down a (.inr (entry E x)))).cases
    · exact (hn u (hu ▸ hx)).elim
    · have h1 := at_eq_new hc
      have h2 := at_eq_new (hxy.symm.trans hc)
      have h3 := down_injective a (h1.trans h2.symm)
      exact (entry E).injective (Subtype.ext (Sum.inr_injective h3))
  have hJ : J.Countable := countable_of_injective_of_countable_image hi
    (hS.mono (by rintro _ ⟨x, hx, rfl⟩; exact hx))
  obtain ⟨b, hb⟩ : ∃ b, ∀ x ∈ J, x < b := by
    rcases J.eq_empty_or_nonempty with he | hne
    · exact ⟨Classical.arbitrary _, by simp [he]⟩
    obtain ⟨g, hg⟩ := hJ.exists_eq_range hne
    obtain ⟨b, hb⟩ := hE.2 g
    exact ⟨b, by rw [hg]; rintro _ ⟨n, rfl⟩; exact hb n⟩
  exact eventually_atTop.mpr ⟨b, fun x hx hxJ ↦ (hb x hxJ).not_ge hx⟩

/-- A long chain is eventually outside any countable set of new points. -/
theorem tail_countable {a : Address} (ha : ∀ f, node a ≠ .seq f) {S : Set Point}
    (hS : S.Countable) (hn : ∀ u, old u ∉ S) : ∀ᶠ y in tail a, y ∉ S := by
  have hg := node_good a
  cases h : node a with
  | leaf u =>
    rw [tail_leaf h, at_some (u := u) (by rw [h]; rfl)]
    exact hn u
  | lim q E f =>
    rw [h] at hg
    rw [tail_lim h, eventually_map]
    exact long_countable hg.1 a hS hn
  | seq f => exact (ha f h).elim
  | long E f =>
    rw [h] at hg
    rw [tail_long h, eventually_map]
    exact long_countable hg.1 a hS hn

theorem tail_ne (a : Address) (c) : ∀ᶠ y in tail a, y ≠ new c := by
  by_cases ha : ∀ f, node a ≠ .seq f
  · exact tail_countable ha (countable_singleton (new c)) fun u ↦ old_ne_new u c
  push Not at ha
  obtain ⟨f, h⟩ := ha
  rw [tail_seq h, eventually_map]
  by_cases hc : ∃ n, pointAt (down a (.inl n)) = new c
  · obtain ⟨n, hn⟩ := hc
    filter_upwards [eventually_gt_atTop n] with m hm he
    have := Sum.inl_injective (down_injective a ((at_eq_new hn).trans (at_eq_new he).symm))
    omega
  · push Not at hc
    exact Eventually.of_forall hc

theorem tail_neBot (a : Address) : (tail a).NeBot := by
  have hg := node_good a
  cases h : node a with
  | leaf u => rw [tail_leaf h]; infer_instance
  | lim q E f =>
    rw [h] at hg
    have := hg.1.1
    rw [tail_lim h]; infer_instance
  | seq f => rw [tail_seq h]; infer_instance
  | long E f =>
    rw [h] at hg
    have := hg.1.1
    rw [tail_long h]; infer_instance

/-- Sets of new points which every chain with its limit elsewhere eventually leaves. -/
def Thin (C : Set Point) : Prop :=
  (∀ u, old u ∉ C) ∧ ∀ a, pointAt a ∉ C → ∀ᶠ y in tail a, y ∉ C

theorem Thin.union {C D : Set Point} (hC : Thin C) (hD : Thin D) : Thin (C ∪ D) :=
  ⟨fun u h ↦ h.elim (hC.1 u) (hD.1 u), fun a h ↦ by
    rw [mem_union, not_or] at h
    filter_upwards [hC.2 a h.1, hD.2 a h.2] with y h1 h2 h
    exact h.elim h1 h2⟩

theorem thin_empty : Thin ∅ := ⟨fun _ ↦ id, fun _ _ ↦ Eventually.of_forall fun _ ↦ id⟩

instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ b C, b ∈ x.trace ∧ Thin C ∧ x ∉ C ∧
    ∀ y : Point, b ∈ y.trace → y ∉ C → y ∈ U
  isOpen_univ _ _ := ⟨Set.univ, ∅, univ_mem, thin_empty, id, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨b, C, hb, hC, hxC, h⟩ := hU x hx.1
    obtain ⟨b', C', hb', hC', hxC', h'⟩ := hV x hx.2
    refine ⟨b ∩ b', C ∪ C', Filter.inter_mem hb hb', hC.union hC', fun h ↦ h.elim hxC hxC',
      fun y hy hyC ↦ ⟨h y (mem_of_superset hy inter_subset_left) fun h ↦ hyC (.inl h),
        h' y (mem_of_superset hy inter_subset_right) fun h ↦ hyC (.inr h)⟩⟩
  isOpen_sUnion S hS x := by
    rintro ⟨U, hU, hx⟩
    obtain ⟨b, C, hb, hC, hxC, h⟩ := hS U hU x hx
    exact ⟨b, C, hb, hC, hxC, fun y hy hyC ↦ ⟨U, hU, h y hy hyC⟩⟩

theorem mem_nhds {x : Point} {U : Set Point} : U ∈ 𝓝 x ↔
    ∃ b C, b ∈ x.trace ∧ Thin C ∧ x ∉ C ∧ ∀ y : Point, b ∈ y.trace → y ∉ C → y ∈ U := by
  rw [mem_nhds_iff]
  constructor
  · rintro ⟨V, hVU, hV, hx⟩
    obtain ⟨b, C, hb, hC, hxC, h⟩ := hV x hx
    exact ⟨b, C, hb, hC, hxC, fun y hy hyC ↦ hVU (h y hy hyC)⟩
  · rintro ⟨b, C, hb, hC, hxC, h⟩
    exact ⟨{y | b ∈ y.trace ∧ y ∉ C}, fun y hy ↦ h y hy.1 hy.2,
      fun y hy ↦ ⟨b, C, hy.1, hC, hy.2, fun _ h h' ↦ ⟨h, h'⟩⟩, hb, hxC⟩

theorem trace_nhds {x : Point} {b : Set ℕ} (h : b ∈ x.trace) : {y : Point | b ∈ y.trace} ∈ 𝓝 x :=
  mem_nhds.mpr ⟨b, ∅, h, thin_empty, id, fun _ h _ ↦ h⟩

theorem Thin.nhds {x : Point} {C : Set Point} (hC : Thin C) (h : x ∉ C) : Cᶜ ∈ 𝓝 x :=
  mem_nhds.mpr ⟨Set.univ, C, univ_mem, hC, h, fun _ _ h ↦ h⟩

theorem tail_le (a : Address) : tail a ≤ 𝓝 (pointAt a) := by
  intro U hU
  obtain ⟨b, C, hb, hC, hx, h⟩ := mem_nhds.mp hU
  filter_upwards [trace_tail hb, hC.2 a hx] with y h1 h2
  exact h y h1 h2

theorem old_embedding : IsEmbedding old := by
  refine ⟨⟨le_antisymm ?_ ?_⟩, old_injective⟩
  · refine continuous_iff_le_induced.mp (continuous_iff_continuousAt.mpr fun u U hU ↦ ?_)
    obtain ⟨b, C, hb, hC, _, h⟩ := mem_nhds.mp hU
    have hn : {v : Ultrafilter ℕ | b ∈ v} ∈ 𝓝 u := (ultrafilter_isOpen_basic b).mem_nhds hb
    exact mem_map.mpr (Filter.mem_of_superset hn fun v hv ↦ h (old v) hv (hC.1 v))
  · refine le_of_nhds_le_nhds fun u ↦ ?_
    rw [nhds_induced]
    intro U hU
    obtain ⟨_, ⟨b, rfl⟩, hb, h⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hU
    exact mem_comap.mpr ⟨_, trace_nhds (x := old u) hb, fun v hv ↦ h hv⟩

/-- An old point refining the trace is in every neighbourhood. -/
theorem old_mem {x : Point} {u : Ultrafilter ℕ} (hu : (u : Filter ℕ) ≤ x.trace) {U : Set Point}
    (hU : U ∈ 𝓝 x) : old u ∈ U := by
  obtain ⟨b, C, hb, hC, _, h⟩ := mem_nhds.mp hU
  exact h _ (hu hb) (hC.1 u)

/-! ### Pseudoradial -/

section Radial

variable {A : Set Point}

private theorem closed_map (hA : ChainClosed A) {I : Type} [Nonempty I] [LinearOrder I]
    [WellFoundedLT I] {f : I → Point} {x : Point} (h : map f atTop ≤ 𝓝 x) (hx : x ∉ A) :
    ∀ᶠ i in atTop, f i ∉ A := by
  by_contra hn
  have hf : ∃ᶠ i in atTop, f i ∈ A := by simpa [Filter.Frequently] using hn
  have hc (i : I) : ∃ j ≥ i, f j ∈ A := frequently_atTop.mp hf i
  let J := {i | f i ∈ A}
  have : Nonempty J := by
    obtain ⟨j, _, hj⟩ := hc (Classical.arbitrary I)
    exact ⟨⟨j, hj⟩⟩
  refine hx (hA.mem (f := fun j : J ↦ f j.val) (fun j ↦ j.property)
    (Tendsto.comp (show Tendsto f atTop (𝓝 x) from h) ?_))
  refine tendsto_atTop_atTop.mpr fun i ↦ ?_
  obtain ⟨j, hij, hj⟩ := hc i
  exact ⟨⟨j, hj⟩, fun k hk ↦ hij.trans hk⟩

theorem closed_tail (hA : ChainClosed A) {a : Address} (ha : pointAt a ∉ A) :
    ∀ᶠ y in tail a, y ∉ A := by
  have hg := node_good a
  have hl := tail_le a
  cases h : node a with
  | leaf u => rw [tail_leaf h]; exact ha
  | lim q E f =>
    rw [h] at hg
    have := hg.1.1
    rw [tail_lim h] at hl ⊢
    exact closed_map hA hl ha
  | seq f =>
    rw [tail_seq h] at hl ⊢
    exact closed_map hA hl ha
  | long E f =>
    rw [h] at hg
    have := hg.1.1
    rw [tail_long h] at hl ⊢
    exact closed_map hA hl ha

theorem generated (hA : ChainClosed A) {t : Tree} (ht : t.From {u | old u ∈ A}) (a : Address)
    (h : node a = t) : pointAt a ∈ A := by
  induction t generalizing a with
  | leaf u => rw [at_some (u := u) (by rw [h]; rfl)]; exact ht
  | lim q E f ih =>
    by_contra hn
    have hg := node_good a
    rw [h] at hg
    have := hg.1.1
    have he := closed_tail hA hn
    rw [tail_lim h, eventually_map] at he
    obtain ⟨x, hx⟩ := he.exists
    exact hx (ih _ (ht _) _ (by rw [node_down, h]; rfl))
  | seq f ih =>
    by_contra hn
    have he := closed_tail hA hn
    rw [tail_seq h, eventually_map] at he
    obtain ⟨x, hx⟩ := he.exists
    exact hx (ih _ (ht _) _ (by rw [node_down, h]; rfl))
  | long E f ih =>
    by_contra hn
    have hg := node_good a
    rw [h] at hg
    have := hg.1.1
    have he := closed_tail hA hn
    rw [tail_long h, eventually_map] at he
    obtain ⟨x, hx⟩ := he.exists
    exact hx (ih _ (ht _) _ (by rw [node_down, h]; rfl))

theorem old_closed (hA : ChainClosed A) : IsClosed {u | old u ∈ A} := by
  refine isClosed_of_closure_subset fun q hq ↦ ?_
  have hh : Hull {u | old u ∈ A} {b | b ∈ q} = {q} := by
    refine Subset.antisymm (fun u hu ↦ ?_) (singleton_subset_iff.mpr
      (mem_hull.mpr ⟨hq, fun _ h ↦ h⟩))
    exact Ultrafilter.coe_le_coe.mp fun b hb ↦ (mem_hull.mp hu).2 b hb
  obtain ⟨t, hg, hf, _, ht⟩ := reach _ (hh ▸ singleton_nonempty q)
  have hv : pointAt (⟨t, hg⟩, []) = old q := by
    refine at_some ?_
    change t.value = some q
    have := ht q hh
    cases t <;> simp_all [Tree.IsPt, Tree.value]
  change old q ∈ A
  rw [← hv]
  exact generated hA hf (⟨t, hg⟩, []) rfl

theorem closed_of_chainClosed (hA : ChainClosed A) : IsClosed A := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  let B : Set (Ultrafilter ℕ) := {u | old u ∈ A}
  have hB : IsClosed B := old_closed hA
  have hd : Disjoint B (⋂ b : x.trace.sets, {u | b.val ∈ u}) := by
    refine disjoint_left.mpr fun u hu hu' ↦ hx ?_
    have hle : (u : Filter ℕ) ≤ x.trace := fun b hb ↦ mem_iInter.mp hu' ⟨b, hb⟩
    exact hA.mem (I := ℕ) (f := fun _ ↦ old u) (fun _ ↦ hu)
      (tendsto_def.mpr fun U hU ↦ by simp [old_mem hle hU])
  obtain ⟨s, hs⟩ := hB.isCompact.elim_finite_subfamily_closed
    (fun b : x.trace.sets ↦ {u : Ultrafilter ℕ | b.val ∈ u})
    (fun b ↦ ultrafilter_isClosed_basic b.val) hd
  let b : Set ℕ := ⋂ i ∈ s, i.val
  have hb : b ∈ x.trace := (biInter_finset_mem _).mpr fun i _ ↦ i.property
  have hbB (u) (hu : old u ∈ A) : b ∉ u := fun h ↦ disjoint_left.mp hs hu
    (mem_iInter₂.mpr fun i hi ↦ mem_of_superset h (biInter_subset_of_mem hi))
  let C : Set Point := {y | y ∈ A ∧ bᶜ ∉ y.trace}
  have hC : Thin C := by
    refine ⟨fun u h ↦ h.2 (Ultrafilter.compl_mem_iff_notMem.mpr (hbB u h.1)), fun a ha ↦ ?_⟩
    by_cases haA : pointAt a ∈ A
    · have : bᶜ ∈ (pointAt a).trace := by
        by_contra h
        exact ha ⟨haA, h⟩
      exact (trace_tail this).mono fun y hy h ↦ h.2 hy
    · exact (closed_tail hA haA).mono fun y hy h ↦ hy h.1
  refine mem_nhds.mpr ⟨b, C, hb, hC, fun h ↦ hx h.1, fun y hy hyC hyA ↦ hyC ⟨hyA, fun h ↦ ?_⟩⟩
  have := y.trace_neBot
  exact (Filter.nonempty_of_mem (Filter.inter_mem hy h)).ne_empty (inter_compl_self b)

end Radial

/-! ### Convergent sets -/

theorem converges_mono {x : Point} {A B : Set Point} (h : Converges x A) (hB : B ⊆ A) :
    Converges x B := fun U hU ↦ (h U hU).subset (sdiff_subset_sdiff_left hB)

/-- Thin sets miss almost all of a convergent set. -/
theorem converges_thin {x : Point} {A C : Set Point} (h : Converges x A) (hC : Thin C)
    (hx : x ∉ C) : (A ∩ C).Finite :=
  (h _ (hC.nhds hx)).subset fun _ hy ↦ ⟨hy.1, fun hn ↦ hn hy.2⟩

/-- All new points lying above a member of the set in its tree. -/
def up (S : Set Point) : Set Point :=
  {y | ∃ c d, y = new c ∧ new d ∈ S ∧ d.val.1 = c.val.1 ∧ c.val.2 <:+ d.val.2}

theorem old_notMem_up {S : Set Point} (u) : old u ∉ up S := by
  rintro ⟨c, _, h, _⟩
  exact old_ne_new u c h

theorem up_countable {S : Set Point} (hS : S.Countable) : (up S).Countable := by
  have h1 : (new ⁻¹' S).Countable := hS.preimage new_injective
  have h2 (d : {a : Address // (node a).value = none}) :
      {c : {a : Address // (node a).value = none} | d.val.1 = c.val.1 ∧
        c.val.2 <:+ d.val.2}.Finite := by
    refine ((d.val.2.tails.toFinset.finite_toSet).image fun p ↦ (d.val.1, p)).preimage
      Subtype.val_injective.injOn |>.subset ?_
    rintro c ⟨h, h'⟩
    exact ⟨c.val.2, by simpa using h', Prod.ext h rfl⟩
  refine ((h1.biUnion fun d _ ↦ (h2 d).countable).image new).mono ?_
  rintro _ ⟨c, d, rfl, hd, h, h'⟩
  exact mem_image_of_mem _ (mem_biUnion hd ⟨h, h'⟩)

theorem subset_up {S : Set Point} (hS : ∀ u, old u ∉ S) : S ⊆ up S := by
  intro y hy
  obtain ⟨u, rfl⟩ | ⟨c, rfl⟩ := y.cases
  · exact (hS u hy).elim
  · exact ⟨c, c, rfl, hy, rfl, List.suffix_rfl⟩

theorem up_down {S : Set Point} {a : Address} {i} (h : pointAt (down a i) ∈ up S) :
    ∃ d, new d ∈ S ∧ d.val.1 = a.1 ∧ i :: a.2 <:+ d.val.2 := by
  obtain ⟨c, d, hc, hd, h1, h2⟩ := h
  rw [← at_eq_new hc] at h1 h2
  exact ⟨d, hd, h1, h2⟩

theorem thin_up {S : Set Point} (hS : S.Countable) {x : Point}
    (hx : ∀ a, pointAt a = x → ∀ᶠ y in tail a, y ∉ up S) : Thin (up S \ {x}) := by
  refine ⟨fun u h ↦ old_notMem_up u h.1, fun a ha ↦ ?_⟩
  by_cases h : pointAt a = x
  · exact (hx a h).mono fun y hy h ↦ hy h.1
  have ha' : pointAt a ∉ up S := fun h' ↦ ha ⟨h', h⟩
  suffices ∀ᶠ y in tail a, y ∉ up S from this.mono fun y hy h ↦ hy h.1
  by_cases hv : (node a).value = none
  · filter_upwards [tail_form a]
    rintro y (⟨u, rfl⟩ | ⟨i, rfl⟩)
    · exact old_notMem_up u
    · intro hy
      obtain ⟨d, hd, h1, h2⟩ := up_down hy
      exact ha' ⟨⟨a, hv⟩, d, at_none hv, hd, h1, (List.suffix_cons _ _).trans h2⟩
  · exact tail_countable (fun f hf ↦ hv (by rw [hf]; rfl)) (up_countable hS) old_notMem_up

theorem new_part {a : Address} (ha : ∀ f, node a ≠ .seq f) {S : Set Point} (hS : S.Countable)
    (hc : Converges (pointAt a) S) : {y ∈ S | (∀ u, y ≠ old u) ∧ y ≠ pointAt a}.Finite := by
  let T := {y ∈ S | (∀ u, y ≠ old u) ∧ y ≠ pointAt a}
  have hT : T.Countable := hS.mono (sep_subset _ _)
  have hn : ∀ u, old u ∉ T := fun u h ↦ h.2.1 u rfl
  have hthin : Thin (up T \ {pointAt a}) := by
    refine thin_up hT fun a' h ↦ tail_countable (fun f hf ↦ ?_) (up_countable hT) old_notMem_up
    have hv : (node a').value = none := by rw [hf]; rfl
    rw [at_none hv] at h
    have := at_eq_new h.symm
    exact ha f (this ▸ hf)
  have hTS : T ⊆ S := sep_subset _ _
  exact (converges_thin (converges_mono hc hTS) hthin fun h ↦ h.2 rfl).subset fun y hy ↦
    ⟨hy, subset_up hn hy, hy.2.2⟩

theorem new_part_seq {a : Address} {f} (ha : node a = .seq f) {S : Set Point} (hS : S.Countable)
    (hc : Converges (pointAt a) S) :
    {y ∈ S | (∀ u, y ≠ old u) ∧ y ≠ pointAt a ∧ ∀ n, y ≠ pointAt (down a (.inl n))}.Finite := by
  classical
  set T := {y ∈ S | (∀ u, y ≠ old u) ∧ y ≠ pointAt a ∧
    ∀ n, y ≠ pointAt (down a (.inl n))} with hTdef
  have hTS : T ⊆ S := sep_subset _ _
  have hn : ∀ u, old u ∉ T := fun u h ↦ h.2.1 u rfl
  have hv : (node a).value = none := by rw [ha]; rfl
  let P (y : Point) (n : ℕ) : Prop := ∃ d, y = new d ∧ d.val.1 = a.1 ∧ .inl n :: a.2 <:+ d.val.2
  have hP {y n m} (h : P y n) (h' : P y m) : n = m := by
    obtain ⟨d, rfl, _, h2⟩ := h
    obtain ⟨d', hd, _, h2'⟩ := h'
    obtain rfl := new_injective hd
    have := (List.suffix_of_suffix_length_le h2 h2' (by simp)).eq_of_length (by simp)
    simpa using this
  let j (y : Point) : Option ℕ := if h : ∃ n, P y n then some h.choose else none
  have hj {y n} (h : P y n) : j y = some n := by
    have h' : ∃ n, P y n := ⟨n, h⟩
    simp only [j, dite_eq_left h']
    exact congrArg some (hP h'.choose_spec h)
  by_contra hinf
  by_cases hfib : ∃ o, {y ∈ T | j y = o}.Infinite
  · obtain ⟨o, ho⟩ := hfib
    set T' := {y ∈ T | j y = o}
    have hT' : T'.Countable := hS.mono ((sep_subset _ _).trans hTS)
    have hthin : Thin (up T' \ {pointAt a}) := by
      refine thin_up hT' fun a' h ↦ ?_
      rw [at_none hv] at h
      obtain rfl : a' = a := at_eq_new h
      rw [tail_seq ha, eventually_map]
      have he : ∀ n, pointAt (down a' (.inl n)) ∈ up T' → o = some n := by
        intro n hy
        obtain ⟨d, hd, h1, h2⟩ := up_down hy
        exact hd.2.symm.trans (hj ⟨d, rfl, h1, h2⟩)
      cases o with
      | none => exact Eventually.of_forall fun n hn ↦ nomatch he n hn
      | some k =>
        filter_upwards [eventually_gt_atTop k] with n hk hn
        have := Option.some_injective _ (he n hn)
        omega
    have hTT : T' ⊆ T := sep_subset _ _
    exact ho ((converges_thin (converges_mono hc (hTT.trans hTS)) hthin fun h ↦ h.2 rfl).subset
      fun y hy ↦ ⟨hy, subset_up (fun u h ↦ hn u (hTT h)) hy, (hTT hy).2.2.1⟩)
  push Not at hfib
  have himg : (j '' T).Infinite := fun h ↦ hinf (Set.Finite.of_finite_fibers j h fun o _ ↦ hfib o)
  obtain ⟨T', hT', hb⟩ := (surjOn_image j T).exists_bijOn_subset
  have hT'i : T'.Infinite := fun h ↦ himg (hb.image_eq ▸ h.image j)
  have hD : (T' \ {y | j y = none}).Infinite := by
    refine fun h ↦ hT'i ((h.union (hfib none)).subset fun y hy ↦ ?_)
    by_cases hy' : j y = none
    · exact .inr ⟨hT' hy, hy'⟩
    · exact .inl ⟨hy, hy'⟩
  set D := T' \ {y | j y = none}
  have hchild {a' : Address} {i} (h : pointAt (down a' i) ∈ D) :
      a'.1 = a.1 ∧ ∃ n, j (pointAt (down a' i)) = some n ∧ .inl n :: a.2 <:+ a'.2 := by
    have hT := hT' h.1
    obtain ⟨n, hn'⟩ : ∃ n, P (pointAt (down a' i)) n := by
      by_contra hn'
      exact h.2 (dite_eq_right hn')
    have hjn := hj hn'
    obtain ⟨d, hd, h1, h2⟩ := hn'
    rw [← at_eq_new hd] at h1 h2
    refine ⟨h1, n, hjn, ?_⟩
    rcases List.suffix_cons_iff.mp h2 with h | h
    · refine (hT.2.2.2 n (congrArg pointAt ?_)).elim
      exact Prod.ext h1 h.symm
    · exact h
  have hthin : Thin D := by
    refine ⟨fun u h ↦ hn u (hT' h.1), fun a' _ ↦ ?_⟩
    by_cases hex : ∃ i, pointAt (down a' i) ∈ D
    · obtain ⟨i, hi⟩ := hex
      obtain ⟨u, hu⟩ | ⟨c, hcD⟩ := (pointAt (down a' i)).cases
      · exact (hn u (hT' (hu ▸ hi).1)).elim
      filter_upwards [tail_form a', tail_ne a' c] with y hy hne hyD
      rcases hy with ⟨u, rfl⟩ | ⟨i', rfl⟩
      · exact hn u (hT' hyD.1)
      · refine hne ((hb.injOn hyD.1 hi.1 ?_).trans hcD)
        obtain ⟨_, n, h1, h2⟩ := hchild hyD
        obtain ⟨_, m, h1', h2'⟩ := hchild hi
        have := (List.suffix_of_suffix_length_le h2 h2' (by simp)).eq_of_length (by simp)
        rw [h1, h1']
        simpa using this
    · push Not at hex
      filter_upwards [tail_form a']
      rintro y (⟨u, rfl⟩ | ⟨i, rfl⟩)
      · exact fun h ↦ hn u (hT' h.1)
      · exact hex i
  exact hD ((converges_thin (converges_mono hc ((sdiff_subset.trans hT').trans hTS)) hthin fun h ↦
    (hT' h.1).2.2.1 rfl).subset fun y hy ↦ ⟨hy, hy⟩)

private theorem finite_of_avoid {x : Point} {S : Set Point} (hc : Converges x S)
    {T : Set (Ultrafilter ℕ)} (hT : ∀ t ∈ T, old t ∈ S) {c : Set ℕ} (h : c ∈ x.trace) :
    {t ∈ T | c ∉ t}.Finite :=
  ((hc _ (trace_nhds h)).preimage old_injective.injOn).subset
    fun t ht ↦ ⟨hT t ht.1, fun h ↦ ht.2 h⟩

theorem old_part {a : Address} {E f} (ha : node a = .long E f) {S : Set Point}
    (hc : Converges (pointAt a) S) :
    {t | old t ∈ S ∧ ¬(t : Filter ℕ) ≤ (pointAt a).trace}.Finite := by
  have hg := node_good a
  rw [ha] at hg
  obtain ⟨hL, ⟨e, x, hx, he⟩, _⟩ := hg
  have htr : (pointAt a).trace = (Tree.long E f).flt := by rw [trace_at, ha]
  by_contra hinf
  obtain ⟨g⟩ : Nonempty (ℕ ↪ {t | old t ∈ S ∧ ¬(t : Filter ℕ) ≤ (pointAt a).trace}) :=
    ⟨(Set.Infinite.natEmbedding _ hinf)⟩
  have hb (n : ℕ) : ∃ b ∈ (pointAt a).trace, b ∉ (g n).val := by
    have := (g n).property.2
    rw [Filter.not_le] at this
    exact this
  choose b hb hbn using hb
  have := hL.1
  have hh (n : ℕ) : ∃ o, ∀ y ≥ o, b n ∈ (f (entry E y)).flt := by
    have := hb n
    rw [htr] at this
    exact eventually_atTop.mp (mem_bind'.mp this)
  choose o ho using hh
  obtain ⟨m, hm⟩ := hL.2 o
  obtain ⟨c, V, hV, hcV, hci⟩ := avoid (ι := Ici m) (x := fun y ↦ x y.val)
    (φ := fun y ↦ (f (entry E y.val)).flt) (hx.comp Subtype.val_injective)
    (fun y ↦ he y.val) (infinite_range_of_injective (Subtype.val_injective.comp g.injective)) (by
      rintro _ ⟨n, rfl⟩
      exact ⟨b n, fun y ↦ ho n _ ((hm n).le.trans y.property), hbn n⟩)
  refine hci (finite_of_avoid hc (by rintro _ ⟨n, rfl⟩; exact (g n).property.1) ?_)
  rw [htr]
  refine mem_bind'.mpr ?_
  obtain ⟨m', hm'⟩ : ∃ m', m ≤ m' ∧ ∀ y (h : y ∈ Ici m), ⟨y, h⟩ ∈ V → y < m' := by
    rcases V.eq_empty_or_nonempty with rfl | ⟨v, hv⟩
    · exact ⟨m, le_rfl, by simp⟩
    · obtain ⟨m', h⟩ := hL.2 fun _ ↦ v.val
      exact ⟨m', v.property.trans (h 0).le, fun y hy hyV ↦ by
        have he : y = v.val := congrArg Subtype.val (hV hyV hv)
        rw [he]; exact h 0⟩
  exact eventually_atTop.mpr ⟨m', fun y hy ↦ hcV ⟨y, hm'.1.trans hy⟩ fun h ↦
    (hm'.2 y _ h).not_ge hy⟩

/-- The ultrafilter contains all sets common to the terms from `N` on. -/
def Late (f : ℕ → Tree) (N : ℕ) (t : Ultrafilter ℕ) : Prop :=
  ∀ b, (∀ n ≥ N, b ∈ (f n).flt) → b ∈ t

theorem old_part_seq {a : Address} {f} (ha : node a = .seq f) {S : Set Point}
    (hc : Converges (pointAt a) S) (N : ℕ) : {t | old t ∈ S ∧ ¬Late f N t}.Finite := by
  have hg := node_good a
  rw [ha] at hg
  obtain ⟨⟨e, x, hx, he⟩, _⟩ := hg
  by_contra hinf
  obtain ⟨c, V, hV, hcV, hci⟩ := avoid (ι := Ici N) (x := fun y ↦ x y.val)
    (φ := fun y ↦ (f y.val).flt) (hx.comp Subtype.val_injective) (fun y ↦ he y.val) hinf (by
      rintro t ⟨_, ht⟩
      rw [Late] at ht
      push Not at ht
      obtain ⟨b, hb, hbt⟩ := ht
      exact ⟨b, fun y ↦ hb _ y.property, hbt⟩)
  refine hci (finite_of_avoid hc (T := {t | old t ∈ S ∧ ¬Late f N t}) (fun t ht ↦ ht.1) ?_)
  rw [trace_at, ha]
  refine mem_bind'.mpr ?_
  obtain ⟨m', hm'⟩ : ∃ m', N ≤ m' ∧ ∀ y (h : y ∈ Ici N), ⟨y, h⟩ ∈ V → y < m' := by
    rcases V.eq_empty_or_nonempty with rfl | ⟨v, hv⟩
    · exact ⟨N, le_rfl, by simp⟩
    · exact ⟨v.val + 1, Nat.le_succ_of_le v.property, fun y hy hyV ↦ by
        have he : y = v.val := congrArg Subtype.val (hV hyV hv)
        omega⟩
  exact eventually_atTop.mpr ⟨m', fun y hy ↦ hcV ⟨y, hm'.1.trans hy⟩ fun h ↦
    (hm'.2 y _ h).not_ge hy⟩

/-- No infinite set of points converges to an old point. -/
theorem not_converges_old {a : Address} {q} (ha : (node a).value = some q) {S : Set Point}
    (hS : S.Countable) (hi : S.Infinite) : ¬Converges (pointAt a) S := by
  intro hc
  have h1 := new_part (fun f hf ↦ by rw [hf] at ha; cases ha) hS hc
  have h2 : {t | old t ∈ S}.Infinite := by
    intro hf
    refine hi (((h1.union (hf.image old)).union
      (finite_singleton (pointAt a))).subset fun y hy ↦ ?_)
    by_cases hya : y = pointAt a
    · exact .inr hya
    obtain ⟨u, rfl⟩ | ⟨c, rfl⟩ := y.cases
    · exact .inl (.inr ⟨u, hy, rfl⟩)
    · exact .inl (.inl ⟨hy, fun u h ↦ old_ne_new u c h.symm, hya⟩)
  let g := h2.natEmbedding
  have ht : Tendsto (fun n ↦ (g n).val) atTop (𝓝 q) := by
    refine tendsto_ultrafilter fun c hcq ↦ ?_
    rw [← Nat.cofinite_eq_atTop]
    have hf := finite_of_avoid hc (T := {t | old t ∈ S}) (fun _ h ↦ h) (c := c)
      (by rw [at_some ha]; exact hcq)
    exact (hf.preimage (Subtype.val_injective.comp g.injective).injOn).subset
      fun n hn ↦ ⟨(g n).property, hn⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_eq ht)
  have := g.injective (Subtype.ext ((hN N le_rfl).trans (hN (N + 1) (by omega)).symm))
  omega

theorem amalgam (x : Point) (s : ℕ → Set Point)
    (hs : ∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n)) :
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧
      {n | (s n ∩ A).Nonempty}.Infinite := by
  classical
  obtain ⟨a, rfl⟩ := x.exists_at
  cases h : node a with
  | leaf u => exact (not_converges_old (by rw [h]; rfl) (hs 0).1 (hs 0).2.1 (hs 0).2.2).elim
  | lim q E f => exact (not_converges_old (by rw [h]; rfl) (hs 0).1 (hs 0).2.1 (hs 0).2.2).elim
  | long E f =>
    let F := old '' {t : Ultrafilter ℕ | (t : Filter ℕ) ≤ (pointAt a).trace}
    have hF (n) : (s n ∩ F).Infinite := by
      intro hf
      refine (hs n).2.1 ((((new_part (fun g hg ↦ by rw [h] at hg; cases hg) (hs n).1
        (hs n).2.2).union ((old_part h (hs n).2.2).image old)).union
        (finite_singleton (pointAt a))).union hf |>.subset fun y hy ↦ ?_)
      by_cases hya : y = pointAt a
      · exact .inl (.inr hya)
      obtain ⟨u, rfl⟩ | ⟨c, rfl⟩ := y.cases
      · by_cases hu : (u : Filter ℕ) ≤ (pointAt a).trace
        · exact .inr ⟨hy, u, hu, rfl⟩
        · exact .inl (.inl (.inr ⟨u, ⟨hy, hu⟩, rfl⟩))
      · exact .inl (.inl (.inl ⟨hy, fun u h ↦ old_ne_new u c h.symm, hya⟩))
    refine ⟨⋃ n, s n ∩ F, iUnion_mono fun n ↦ inter_subset_left,
      countable_iUnion fun n ↦ (hs n).1.mono inter_subset_left,
      (hF 0).mono (subset_iUnion (fun n ↦ s n ∩ F) 0), fun U hU ↦ ?_, ?_⟩
    · convert finite_empty
      refine sdiff_eq_empty.mpr (iUnion_subset fun n ↦ ?_)
      rintro _ ⟨_, u, hu, rfl⟩
      exact old_mem hu hU
    · refine infinite_univ.mono fun n _ ↦ ?_
      obtain ⟨y, hy⟩ := (hF n).nonempty
      exact ⟨y, hy.1, mem_iUnion.mpr ⟨n, hy⟩⟩
  | seq f =>
    let G (k : ℕ) : Set Point := {y | (∃ n ≥ k, y = pointAt (down a (.inl n))) ∨
      ∃ t, Late f k t ∧ y = old t}
    have hG (k) : (s k ∩ G k).Infinite := by
      intro hf
      refine (hs k).2.1 (((((new_part_seq h (hs k).1 (hs k).2.2).union
        ((old_part_seq h (hs k).2.2 k).image old)).union (finite_singleton (pointAt a))).union
        ((finite_Iio k).image fun n ↦ pointAt (down a (.inl n)))).union hf |>.subset fun y hy ↦ ?_)
      by_cases hya : y = pointAt a
      · exact .inl (.inl (.inr hya))
      by_cases hyc : ∃ n, y = pointAt (down a (.inl n))
      · obtain ⟨n, hn⟩ := hyc
        by_cases hnk : n < k
        · exact .inl (.inr ⟨n, hnk, hn.symm⟩)
        · exact .inr ⟨hy, .inl ⟨n, not_lt.mp hnk, hn⟩⟩
      push Not at hyc
      obtain ⟨u, rfl⟩ | ⟨c, rfl⟩ := y.cases
      · by_cases hu : Late f k u
        · exact .inr ⟨hy, .inr ⟨u, hu, rfl⟩⟩
        · exact .inl (.inl (.inl (.inr ⟨u, ⟨hy, hu⟩, rfl⟩)))
      · exact .inl (.inl (.inl (.inl ⟨hy, fun u h ↦ old_ne_new u c h.symm, hya, hyc⟩)))
    obtain ⟨g, hg, hr⟩ := exists_seq_of_forall_finset_exists
      (fun p : ℕ × Point ↦ p.2 ∈ s p.1 ∩ G p.1) (fun p r ↦ p.1 < r.1 ∧ p.2 ≠ r.2) (by
        intro P _
        obtain ⟨k, hk⟩ := (P.image Prod.fst).bddAbove
        obtain ⟨y, hy, hyn⟩ := (hG (k + 1)).exists_notMem_finset (P.image Prod.snd)
        exact ⟨(k + 1, y), hy, fun p hp ↦ ⟨Nat.lt_succ_of_le
          (hk (Finset.mem_coe.mpr (Finset.mem_image_of_mem _ hp))),
          fun he ↦ hyn (Finset.mem_image.mpr ⟨p, hp, he⟩)⟩⟩)
    have hm : StrictMono fun n ↦ (g n).1 := fun m n hmn ↦ (hr m n hmn).1
    have hi : Injective fun n ↦ (g n).2 := by
      intro m n hmn
      rcases lt_trichotomy m n with h | h | h
      · exact ((hr m n h).2 hmn).elim
      · exact h
      · exact ((hr n m h).2 hmn.symm).elim
    refine ⟨range fun n ↦ (g n).2, ?_, countable_range _, infinite_range_of_injective hi, ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact mem_iUnion.mpr ⟨_, (hg n).1⟩
    · intro U hU
      obtain ⟨b, C, hb, hC, hx, hUb⟩ := mem_nhds.mp hU
      have h1 := trace_tail hb
      have h2 := hC.2 a hx
      rw [tail_seq h, eventually_map] at h1 h2
      obtain ⟨N, hN⟩ := eventually_atTop.mp (h1.and h2)
      refine ((finite_Iio N).image fun n ↦ (g n).2).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      refine ⟨n, ?_, rfl⟩
      by_contra hnN
      have hk : N ≤ (g n).1 := (not_lt.mp hnN).trans (hm.id_le n)
      refine hn ?_
      rcases (hg n).2 with ⟨m, hmk, he⟩ | ⟨t, ht, he⟩
      · change (g n).2 ∈ U
        rw [he]
        exact hUb _ (hN m (hk.trans hmk)).1 (hN m (hk.trans hmk)).2
      · change (g n).2 ∈ U
        rw [he]
        refine hUb _ (ht b fun m hmk ↦ ?_) (hC.1 t)
        have := (hN m (hk.trans hmk)).1
        rwa [trace_at, node_down, h] at this
    · refine (infinite_range_of_injective hm.injective).mono ?_
      rintro _ ⟨n, rfl⟩
      exact ⟨(g n).2, (hg n).1, n, rfl⟩

end Point

/-- In ZFC there is a pseudoradial α₄ space containing a copy of `βℕ`. -/
public theorem op11337 : FrontierMined.RankedTriple0365 :=
  ⟨Point, inferInstance, ⟨fun x s hs _ ↦ Point.amalgam x s hs⟩, ⟨Point.old, Point.old_embedding⟩,
    ⟨fun _ hA ↦ Point.closed_of_chainClosed hA⟩⟩

end TopologyByExample.OpenProblems.Resolved.BetaNatPseudoradial
