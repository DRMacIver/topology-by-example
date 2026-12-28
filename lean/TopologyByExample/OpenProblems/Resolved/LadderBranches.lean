/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.DowkerBounded.Club
import TopologyByExample.Theorems.Paracompactness

/-!
# A nonmetrizable perfectly normal paracompact space with a point-countable base

For every nonzero countable limit ordinal `δ` choose a strictly increasing sequence `x_δ` of
ordinals with supremum `δ`. The basic neighbourhoods of the point `δ` are the sets `[δ, n]` of
all `ε` such that `x_ε` agrees with `x_δ` below `n` and `x_δ ≤ x_ε` pointwise. So the topology
refines the metrizable topology of the sequences `x_δ` in the countable power of a discrete
space, whose basic sets `N(δ, k)` consist of all `ε` with `x_ε` equal to `x_δ` below `k`.

* If `ε ∈ [δ, n]` then `δ ≤ ε`, so the base is point-countable, and its members are clopen.
* For a stationary set `S` of limit ordinals and every `m` there are `δ < ε` in `S` and `k` with
  `N(ε, k) ⊆ [δ, m]`: press down to make the first `m` terms constant on a stationary set `S'`; as
  the sequences `x_ε`, `ε ∈ S'`, have uncountably many values, some initial segment of some `x_δ`
  has unboundedly many one-term extensions by initial segments of sequences from `S'`.
* A nonstationary set of limit ordinals is a countable union of sets on each of which the points
  are separated by the sets `N(δ, k)` for a fixed `k`.

Hence for every family of open sets, all points of its union outside a countable union of sets
separated in this way have a neighbourhood `N(δ, k)` inside a member of the family. So open sets
are countable unions of closed sets, and every open cover is refined by a partition into open
sets. If the space were metrizable, then for some `r > 0` the points at distance at least `r` from
all their predecessors would form a stationary set, contrary to the second item.

The existence of such a space in ZFC is a theorem of S. Todorčević (*Partition Problems in
Topology*, Contemp. Math. 84, 1989).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Order Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LadderBranches

attribute [local instance] DowkerBounded.regular

/-! ### The sequences -/

/-- The nonzero countable limit ordinals, as the points of the space. -/
public structure Point : Type where
  /-- The limit ordinal. -/
  stage : OmegaOne
  /-- It is a nonzero limit. -/
  limit : IsSuccLimit stage

theorem exists_ladder {a : OmegaOne} (ha : IsSuccLimit a) :
    ∃ f : ℕ → OmegaOne, StrictMono f ∧ (∀ n, f n < a) ∧ ∀ b < a, ∃ n, b < f n := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  have : Nonempty (Iio a) := ⟨⟨⊥, ha.bot_lt⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio a)
  have hs (b : Iio a) : b.val < a → succ b.val < a := fun h ↦ ha.succ_lt h
  let g : ℕ → Iio a := Nat.rec ⟨⊥, ha.bot_lt⟩ fun n p ↦
    ⟨succ (max p (e n)).val, hs _ (max p (e n)).prop⟩
  have hg (n : ℕ) : g (n + 1) = ⟨succ (max (g n) (e n)).val, hs _ (max (g n) (e n)).prop⟩ := rfl
  have hlt (n : ℕ) : max (g n) (e n) < g (n + 1) := by
    rw [hg]
    exact Subtype.coe_lt_coe.mp (lt_succ _)
  refine ⟨fun n ↦ (g n).val, strictMono_nat_of_lt_succ fun n ↦ ?_, fun n ↦ (g n).prop,
    fun b hb ↦ ?_⟩
  · exact Subtype.coe_lt_coe.mpr ((le_max_left _ _).trans_lt (hlt n))
  · obtain ⟨n, hn⟩ := he ⟨b, hb⟩
    refine ⟨n + 1, ?_⟩
    have := (le_max_right (g n) (e n)).trans_lt (hlt n)
    rw [hn] at this
    exact this

/-- The chosen sequence with supremum the given limit. -/
noncomputable def seq (a : Point) : ℕ → OmegaOne := (exists_ladder a.limit).choose

theorem seq_strictMono (a : Point) : StrictMono (seq a) := (exists_ladder a.limit).choose_spec.1

theorem seq_lt (a : Point) (n : ℕ) : seq a n < a.stage := (exists_ladder a.limit).choose_spec.2.1 n

theorem exists_lt_seq (a : Point) {b : OmegaOne} (hb : b < a.stage) : ∃ n, b < seq a n :=
  (exists_ladder a.limit).choose_spec.2.2 b hb

theorem stage_le {a b : Point} (h : ∀ i, seq a i ≤ seq b i) : a.stage ≤ b.stage := by
  by_contra! h'
  obtain ⟨n, hn⟩ := exists_lt_seq a h'
  exact (hn.trans_le (h n)).not_gt (seq_lt b n)

theorem stage_injective : Function.Injective Point.stage := fun a b h ↦ by
  cases a; cases b; congr

theorem seq_injective : Function.Injective seq := fun _ _ h ↦
  stage_injective (le_antisymm (stage_le fun i ↦ (congrFun h i).le)
    (stage_le fun i ↦ (congrFun h i).ge))

/-- The first `k` terms of the sequence. -/
noncomputable def cut (k : ℕ) (a : Point) : Fin k → OmegaOne := fun i ↦ seq a i

theorem cut_eq {k : ℕ} {a b : Point} : cut k a = cut k b ↔ ∀ i < k, seq a i = seq b i :=
  ⟨fun h i hi ↦ congrFun h ⟨i, hi⟩, fun h ↦ funext fun i ↦ h i i.prop⟩

/-! ### The topology -/

/-- The basic neighbourhoods. -/
def nb (a : Point) (n : ℕ) : Set Point :=
  {b | (∀ i < n, seq b i = seq a i) ∧ ∀ i, seq a i ≤ seq b i}

theorem mem_nb (a : Point) (n : ℕ) : a ∈ nb a n := ⟨fun _ _ ↦ rfl, fun _ ↦ le_rfl⟩

theorem nb_anti {a : Point} {m n : ℕ} (h : m ≤ n) : nb a n ⊆ nb a m :=
  fun _ hb ↦ ⟨fun i hi ↦ hb.1 i (hi.trans_le h), hb.2⟩

theorem nb_subset {a b : Point} {n : ℕ} (h : b ∈ nb a n) : nb b n ⊆ nb a n :=
  fun _ hc ↦ ⟨fun i hi ↦ (hc.1 i hi).trans (h.1 i hi), fun i ↦ (h.2 i).trans (hc.2 i)⟩

@[no_expose] public instance : TopologicalSpace Point where
  IsOpen U := ∀ a ∈ U, ∃ n, nb a n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv a ha := by
    obtain ⟨m, hm⟩ := hu a ha.1
    obtain ⟨n, hn⟩ := hv a ha.2
    exact ⟨max m n, subset_inter ((nb_anti (le_max_left _ _)).trans hm)
      ((nb_anti (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion S hS a := by
    rintro ⟨U, hU, ha⟩
    obtain ⟨n, hn⟩ := hS U hU a ha
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set Point} : IsOpen U ↔ ∀ a ∈ U, ∃ n, nb a n ⊆ U := Iff.rfl

theorem isOpen_nb (a : Point) (n : ℕ) : IsOpen (nb a n) :=
  isOpen_iff.mpr fun _ hb ↦ ⟨n, nb_subset hb⟩

theorem isLocallyConstant_cut (k : ℕ) : IsLocallyConstant (cut k) := fun s ↦
  isOpen_iff.mpr fun a ha ↦ ⟨k, fun b hb ↦ by
    rw [mem_preimage, cut_eq.mpr hb.1]
    exact ha⟩

theorem isClopen_nb (a : Point) (n : ℕ) : IsClopen (nb a n) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff.mpr fun b hb ↦ ?_), isOpen_nb a n⟩
  by_cases h : ∀ i < n, seq b i = seq a i
  · have : ∃ i, seq b i < seq a i := by
      by_contra! h'
      exact hb ⟨h, h'⟩
    obtain ⟨i, hi⟩ := this
    refine ⟨i + 1, fun c hc hca ↦ ?_⟩
    exact ((hc.1 i (Nat.lt_succ_self i)).trans_lt hi).not_ge (hca.2 i)
  · push Not at h
    obtain ⟨i, hi, hne⟩ := h
    exact ⟨n, fun c hc hca ↦ hne ((hc.1 i hi).symm.trans (hca.1 i hi))⟩

public instance : T2Space Point := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (seq_injective.ne hab)
  refine ⟨cut (i + 1) ⁻¹' {cut (i + 1) a}, cut (i + 1) ⁻¹' {cut (i + 1) b},
    isLocallyConstant_cut _ _, isLocallyConstant_cut _ _, rfl, rfl, ?_⟩
  refine disjoint_left.mpr fun c hc hc' ↦ hi ?_
  exact (cut_eq.mp hc i (Nat.lt_succ_self i)).symm.trans (cut_eq.mp hc' i (Nat.lt_succ_self i))

public theorem hasPointCountableBase : HasPointCountableBase Point := by
  refine ⟨range fun p : Point × ℕ ↦ nb p.1 p.2, ?_, fun x ↦ ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds (by rintro _ ⟨p, rfl⟩; exact isOpen_nb _ _)
      fun a U ha hU ↦ ?_
    obtain ⟨n, hn⟩ := isOpen_iff.mp hU a ha
    exact ⟨_, ⟨(a, n), rfl⟩, mem_nb a n, hn⟩
  · have hc : {a : Point | a.stage ≤ x.stage}.Countable :=
      (OmegaOne.countable_Iic x.stage).preimage stage_injective
    refine ((hc.prod countable_univ).image fun p : Point × ℕ ↦ nb p.1 p.2).mono ?_
    rintro _ ⟨⟨⟨a, n⟩, rfl⟩, hx⟩
    exact ⟨(a, n), ⟨stage_le hx.2, trivial⟩, rfl⟩

/-! ### Stationary sets of points -/

/-- The limits in the set form a stationary set. -/
def Big (S : Set Point) : Prop := IsStationary (Point.stage '' S)

theorem big_univ : Big univ := by
  refine (DowkerBounded.limit_club.isStationary DowkerBounded.cof_ne).mono fun a ha ↦ ?_
  exact ⟨⟨a, ha⟩, trivial, rfl⟩

theorem Big.thin {ι : Type} [Countable ι] {S : Set Point} (hS : Big S) {P : Point → ι → Prop}
    (h : ∀ a ∈ S, ∃ t, P a t) : ∃ t, Big {a ∈ S | P a t} := by
  refine (isStationary_iUnion_iff_of_countable DowkerBounded.cof_ne).mp (hS.mono ?_)
  rintro _ ⟨a, ha, rfl⟩
  obtain ⟨t, ht⟩ := h a ha
  exact mem_iUnion.mpr ⟨t, a, ⟨ha, ht⟩, rfl⟩

theorem Big.unbounded {S : Set Point} (hS : Big S) (b : OmegaOne) : ∃ a ∈ S, b < a.stage := by
  obtain ⟨_, ⟨a, ha, rfl⟩, h⟩ := not_bddAbove_iff.mp (DowkerBounded.unbounded hS) b
  exact ⟨a, ha, h⟩

/-- The first terms are constant on a stationary subset. -/
theorem Big.constant {S : Set Point} (hS : Big S) (m : ℕ) :
    ∃ t, Big {a ∈ S | cut m a = t} := by
  obtain ⟨r, hr⟩ := DowkerBounded.press hS
    (P := fun c r ↦ ∃ a ∈ S, a.stage = c ∧ ∀ i < m, seq a i ≤ r) (by
      rintro _ ⟨a, ha, rfl⟩
      exact ⟨seq a m, seq_lt a m, a, ha, rfl, fun i hi ↦ (seq_strictMono a hi).le⟩)
  have hc : {f : Fin m → OmegaOne | ∀ i, f i ∈ Iic r}.Countable :=
    countable_pi fun _ ↦ OmegaOne.countable_Iic r
  obtain ⟨t, -, ht⟩ := DowkerBounded.thin hr hc
    (P := fun c f ↦ ∃ a ∈ S, a.stage = c ∧ cut m a = f) (by
      rintro c ⟨-, -, a, ha, hac, h⟩
      exact ⟨cut m a, fun i ↦ h i i.prop, a, ha, hac, rfl⟩)
  refine ⟨t, ht.mono ?_⟩
  rintro c ⟨-, a, ha, hac, h⟩
  exact ⟨a, ⟨ha, h⟩, hac⟩

/-- Some initial segment of a sequence from a stationary set has unboundedly many extensions by
one term. -/
theorem Big.split {S : Set Point} (hS : Big S) {m : ℕ} {t : Fin m → OmegaOne}
    (ht : ∀ a ∈ S, cut m a = t) :
    ∃ a ∈ S, ∃ n ≥ m, ∀ r, ∃ b ∈ S, cut n b = cut n a ∧ r < seq b n := by
  by_contra! h
  have hc (n : ℕ) (hn : m ≤ n) : (cut n '' S).Countable := by
    induction n, hn using Nat.le_induction with
    | base => exact (countable_singleton t).mono (by rintro _ ⟨a, ha, rfl⟩; exact ht a ha)
    | succ n hn ih =>
      choose! r hr using fun a ha ↦ h a ha n hn
      have : Nonempty Point := hS.unbounded ⊥ |>.nonempty
      choose! g hg hg' using fun (f : Fin n → OmegaOne) (hf : f ∈ cut n '' S) ↦
        (mem_image _ _ _).mp hf
      refine (ih.biUnion fun f _ ↦ ((OmegaOne.countable_Iic (r (g f))).image
        fun x ↦ (Fin.snoc (α := fun _ ↦ OmegaOne) f x : Fin (n + 1) → OmegaOne))).mono ?_
      rintro _ ⟨b, hb, rfl⟩
      have hf : cut n b ∈ cut n '' S := mem_image_of_mem _ hb
      refine mem_biUnion hf ⟨seq b n, hr _ (hg _ hf) b hb (hg' _ hf).symm, ?_⟩
      funext i
      refine Fin.lastCases ?_ (fun i ↦ ?_) i
      · exact Fin.snoc_last (α := fun _ ↦ OmegaOne) _ _
      · exact Fin.snoc_castSucc (α := fun _ ↦ OmegaOne) _ _ _
  have hv : (⋃ n, (fun b ↦ seq b n) '' S).Countable := by
    refine countable_iUnion fun n ↦ ?_
    refine ((hc (max m (n + 1)) (le_max_left _ _)).image fun f ↦ f ⟨n, by omega⟩).mono ?_
    rintro _ ⟨b, hb, rfl⟩
    exact ⟨_, mem_image_of_mem _ hb, rfl⟩
  obtain ⟨v, hv⟩ := OmegaOne.bddAbove_of_countable hv
  obtain ⟨a, ha, hva⟩ := hS.unbounded v
  obtain ⟨n, hn⟩ := exists_lt_seq a hva
  exact hn.not_ge (hv (mem_iUnion.mpr ⟨n, a, ha, rfl⟩))

/-- In a stationary set of points, some basic neighbourhood `[δ, m]` contains all points close
to a later point in the metrizable topology of the sequences. -/
theorem Big.exists_cylinder {S : Set Point} (hS : Big S) (m : ℕ) :
    ∃ a ∈ S, ∃ b ∈ S, a.stage < b.stage ∧ ∃ k, cut k ⁻¹' {cut k b} ⊆ nb a m := by
  obtain ⟨t, ht⟩ := hS.constant m
  obtain ⟨a, ha, n, hn, h⟩ := ht.split fun _ h ↦ h.2
  obtain ⟨b, hb, he, hlt⟩ := h a.stage
  refine ⟨a, ha.1, b, hb.1, hlt.trans (seq_lt b n), n + 1, fun c hc ↦ ?_⟩
  have hc' := cut_eq.mp hc
  have he' := cut_eq.mp he
  refine ⟨fun i hi ↦ (hc' i (by omega)).trans (he' i (by omega)), fun i ↦ ?_⟩
  rcases lt_or_ge i n with hi | hi
  · exact ((hc' i (by omega)).trans (he' i hi)).ge
  · refine ((seq_lt a i).trans (hlt.trans_eq (hc' n (Nat.lt_succ_self n)).symm)).le.trans ?_
    exact (seq_strictMono c).monotone hi

/-- A nonstationary set of points is a countable union of sets on which the points are separated
by their first terms. -/
theorem exists_pieces {R : Set Point} (hR : ¬Big R) :
    ∃ (p : Point → ℕ) (k : ℕ → ℕ), ∀ j, InjOn (cut (k j)) {a ∈ R | p a = j} := by
  unfold Big IsStationary at hR
  push Not at hR
  obtain ⟨C, hC, he⟩ := hR
  have hn (a : Point) (ha : a ∈ R) : a.stage ∉ C := fun h ↦
    eq_empty_iff_forall_notMem.mp he a.stage ⟨mem_image_of_mem _ ha, h⟩
  -- The least member of the club above the point.
  have hex (a : Point) : ∃ c ∈ C, a.stage < c := by
    obtain ⟨c, hc, h⟩ := hC.isCofinal (succ a.stage)
    exact ⟨c, hc, (lt_succ _).trans_le h⟩
  let next (a : Point) : OmegaOne := wellFounded_lt.min {c | c ∈ C ∧ a.stage < c} (hex a)
  have hnext (a : Point) : next a ∈ C ∧ a.stage < next a :=
    wellFounded_lt.min_mem {c | c ∈ C ∧ a.stage < c} (hex a)
  have hmin (a : Point) {c : OmegaOne} (hc : c ∈ C) (h : a.stage < c) : next a ≤ c :=
    not_lt.mp (wellFounded_lt.not_lt_min {c | c ∈ C ∧ a.stage < c} ⟨hc, h⟩)
  -- The members of the club below the point are bounded below the point.
  have hbd (a : Point) : ∃ n, a ∈ R → ∀ c ∈ C, c < a.stage → c < seq a n := by
    by_cases ha : a ∈ R
    · have : ∃ g < a.stage, ∀ c ∈ C, c < a.stage → c ≤ g := by
        by_contra! h
        refine hn a ha (hC.dirSupClosed (d := {c ∈ C | c < a.stage}) (fun c hc ↦ hc.1) ?_
          (Std.Total.directedOn _) ⟨fun c hc ↦ hc.2.le, fun u hu ↦ ?_⟩)
        · obtain ⟨c, hc, h, -⟩ := h ⊥ a.limit.bot_lt
          exact ⟨c, hc, h⟩
        · by_contra! hlt
          obtain ⟨c, hc, h, h'⟩ := h u hlt
          exact h'.not_ge (hu ⟨hc, h⟩)
      obtain ⟨g, hg, h⟩ := this
      obtain ⟨n, hn⟩ := exists_lt_seq a hg
      exact ⟨n, fun _ c hc hca ↦ (h c hc hca).trans_lt hn⟩
    · exact ⟨0, fun h ↦ absurd h ha⟩
  choose n hbd using hbd
  choose φ hφ using fun c : OmegaOne ↦ countable_iff_exists_injOn.mp
    ((OmegaOne.countable_Iio c).preimage stage_injective)
  refine ⟨fun a ↦ Nat.pair (n a) (φ (next a) a), fun j ↦ j.unpair.1 + 1, fun j a ha b hb h ↦ ?_⟩
  obtain ⟨ha, hj⟩ := ha
  obtain ⟨hb, hj'⟩ := hb
  have ha₁ : n a = j.unpair.1 := by rw [← hj, Nat.unpair_pair]
  have hb₁ : n b = j.unpair.1 := by rw [← hj', Nat.unpair_pair]
  have ha₂ : φ (next a) a = j.unpair.2 := by rw [← hj, Nat.unpair_pair]
  have hb₂ : φ (next b) b = j.unpair.2 := by rw [← hj', Nat.unpair_pair]
  have hs : seq a j.unpair.1 = seq b j.unpair.1 := cut_eq.mp h _ (Nat.lt_succ_self _)
  -- Points in different intervals of the club have different terms.
  have key {a b : Point} (hb : b ∈ R) (h : next a < next b) : seq a (n b) < seq b (n b) := by
    refine ((seq_lt a _).trans (hnext a).2).trans (hbd b hb _ (hnext a).1 ?_)
    refine lt_of_le_of_ne (not_lt.mp fun h' ↦ (hmin b (hnext a).1 h').not_gt h) fun h' ↦ ?_
    exact hn b hb (h' ▸ (hnext a).1)
  rcases lt_trichotomy (next a) (next b) with h | h | h
  · exact absurd hs (hb₁ ▸ key hb h).ne
  · exact hφ (next a) (hnext a).2 (h ▸ (hnext b).2) (by rw [ha₂, h, hb₂])
  · exact absurd hs (ha₁ ▸ key ha h).ne'

/-- For a family of open sets, the points of the union that have no neighbourhood from the
metrizable topology inside a member do not form a stationary set. -/
theorem not_big {W : Set (Set Point)} (hW : ∀ w ∈ W, IsOpen w) :
    ¬Big {a | a ∈ ⋃₀ W ∧ ∀ k, ∀ w ∈ W, ¬cut k ⁻¹' {cut k a} ⊆ w} := by
  intro h
  obtain ⟨m, hm⟩ := h.thin (P := fun a m ↦ ∃ w ∈ W, nb a m ⊆ w) (by
    rintro a ⟨⟨w, hw, ha⟩, -⟩
    obtain ⟨n, hn⟩ := isOpen_iff.mp (hW w hw) a ha
    exact ⟨n, w, hw, hn⟩)
  obtain ⟨a, ⟨-, w, hw, ha⟩, b, hb, -, k, hk⟩ := hm.exists_cylinder m
  exact hb.1.2 k w hw (hk.trans ha)

/-! ### Properties of the space -/

/-- If the first `k` terms separate the points of a set, choices of clopen subsets of the
corresponding cylinders have a clopen union. -/
theorem isClopen_choice {k : ℕ} {R : Set Point} (hR : InjOn (cut k) R) {V : Point → Set Point}
    (hV : ∀ a, IsClopen (V a)) : IsClopen {b | ∃ a ∈ R, cut k b = cut k a ∧ b ∈ V a} := by
  constructor
  · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro b hb
    by_cases h : ∃ a ∈ R, cut k b = cut k a
    · obtain ⟨a, ha, he⟩ := h
      refine ⟨cut k ⁻¹' {cut k b} ∩ (V a)ᶜ, ?_,
        (isLocallyConstant_cut k _).inter (hV a).1.isOpen_compl, rfl, fun h ↦ hb ⟨a, ha, he, h⟩⟩
      rintro c ⟨hc, hca⟩ ⟨a', ha', he', h'⟩
      have : a' = a := hR ha' ha (he'.symm.trans ((show cut k c = cut k b from hc).trans he))
      exact hca (this ▸ h')
    · refine ⟨cut k ⁻¹' {cut k b}, ?_, isLocallyConstant_cut k _, rfl⟩
      rintro c hc ⟨a, ha, he, -⟩
      exact h ⟨a, ha, (show cut k c = cut k b from hc).symm.trans he⟩
  · have : {b | ∃ a ∈ R, cut k b = cut k a ∧ b ∈ V a} = ⋃ a ∈ R, cut k ⁻¹' {cut k a} ∩ V a := by
      ext b
      simp only [mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_preimage, mem_singleton_iff,
        exists_prop]
    rw [this]
    exact isOpen_biUnion fun a _ ↦ (isLocallyConstant_cut k _).inter (hV a).2

/-- Every assignment of neighbourhoods is refined by a partition into open sets, the fibres of
a locally constant map. -/
public theorem exists_partition (U : Point → Set Point) (hU : ∀ a, IsOpen (U a) ∧ a ∈ U a) :
    ∃ (T : Type) (q : Point → T), IsLocallyConstant q ∧ ∀ a, ∃ b, q ⁻¹' {q a} ⊆ U b := by
  classical
  have hm (a : Point) : ∃ m, nb a m ⊆ U a := isOpen_iff.mp (hU a).1 a (hU a).2
  choose m hm using hm
  set R := {a | a ∈ ⋃₀ range U ∧ ∀ k, ∀ w ∈ range U, ¬cut k ⁻¹' {cut k a} ⊆ w}
  obtain ⟨p, k, hp⟩ := exists_pieces (not_big (W := range U)
    (by rintro _ ⟨a, rfl⟩; exact (hU a).1))
  -- The pieces, and a locally constant map on each of them.
  let E : ℕ ⊕ ℕ → Set Point := Sum.elim (fun j ↦ {b | ∃ a, cut j ⁻¹' {cut j b} ⊆ U a})
    fun j ↦ {b | ∃ a ∈ {a ∈ R | p a = j}, cut (k j) b = cut (k j) a ∧ b ∈ nb a (m a)}
  let l : ℕ ⊕ ℕ → ℕ := Sum.elim id k
  have hE (j) : IsClopen (E j) := by
    rcases j with j | j
    · have : E (.inl j) = cut j ⁻¹' {f | ∃ a, cut j ⁻¹' {f} ⊆ U a} := rfl
      rw [this]
      exact ⟨isOpen_compl_iff.mp (isLocallyConstant_cut j {f | ∃ a, cut j ⁻¹' {f} ⊆ U a}ᶜ),
        isLocallyConstant_cut j _⟩
    · exact isClopen_choice (hp j) fun a ↦ isClopen_nb a _
  have hEU (j) (b) (hb : b ∈ E j) : ∃ a, E j ∩ cut (l j) ⁻¹' {cut (l j) b} ⊆ U a := by
    rcases j with j | j
    · obtain ⟨a, ha⟩ := hb
      exact ⟨a, fun c hc ↦ ha hc.2⟩
    · obtain ⟨a, ha, he, -⟩ := hb
      refine ⟨a, ?_⟩
      rintro c ⟨⟨a', ha', he', h'⟩, hc⟩
      have : a' = a := hp j ha' ha (he'.symm.trans
        ((show cut (k j) c = cut (k j) b from hc).trans he))
      exact hm a (this ▸ h')
  have hcov (b) : ∃ j, b ∈ E j := by
    by_cases hb : b ∈ R
    · exact ⟨.inr (p b), b, ⟨hb, rfl⟩, rfl, mem_nb b _⟩
    · have : ∃ j, ∃ w ∈ range U, cut j ⁻¹' {cut j b} ⊆ w := by
        by_contra! h
        exact hb ⟨⟨U b, mem_range_self b, (hU b).2⟩, h⟩
      obtain ⟨j, _, ⟨a, rfl⟩, h⟩ := this
      exact ⟨.inl j, a, h⟩
  -- Pass to the first piece containing the point.
  let e : ℕ ≃ ℕ ⊕ ℕ := (Denumerable.eqv (ℕ ⊕ ℕ)).symm
  have hcov' (b) : ∃ i, b ∈ E (e i) := by
    obtain ⟨j, hj⟩ := hcov b
    exact ⟨e.symm j, by rwa [e.apply_symm_apply]⟩
  let i (b : Point) : ℕ := Nat.find (hcov' b)
  have hi (b) : b ∈ E (e (i b)) := Nat.find_spec (hcov' b)
  let q (b : Point) : Σ n, Fin n → OmegaOne := ⟨l (e (i b)), cut (l (e (i b))) b⟩
  refine ⟨ℕ × Σ n, Fin n → OmegaOne, fun b ↦ (i b, q b), ?_, fun a ↦ ?_⟩
  · rw [IsLocallyConstant.iff_eventually_eq]
    intro b
    have h₁ : ∀ᶠ c in 𝓝 b, c ∈ E (e (i b)) := (hE _).2.mem_nhds (hi b)
    have h₂ : ∀ᶠ c in 𝓝 b, ∀ j < i b, c ∉ E (e j) :=
      (Finite.eventually_all (finite_Iio (i b))).mpr fun j hj ↦
        (hE _).1.isOpen_compl.mem_nhds (Nat.find_min (hcov' b) hj)
    have h₃ : ∀ᶠ c in 𝓝 b, cut (l (e (i b))) c = cut (l (e (i b))) b :=
      (isLocallyConstant_cut _).eventually_eq b
    filter_upwards [h₁, h₂, h₃] with c hc₁ hc₂ hc₃
    have : i c = i b := (Nat.find_eq_iff (hcov' c)).mpr ⟨hc₁, fun j hj ↦ hc₂ j hj⟩
    simp only [q]
    rw [this, hc₃]
  · obtain ⟨b, hb⟩ := hEU _ a (hi a)
    refine ⟨b, fun c hc ↦ hb ?_⟩
    have hic : i c = i a := congrArg Prod.fst (show (i c, q c) = (i a, q a) from hc)
    have hq : q c = q a := congrArg Prod.snd (show (i c, q c) = (i a, q a) from hc)
    refine ⟨hic ▸ hi c, ?_⟩
    simp only [q] at hq
    rw [hic] at hq
    exact eq_of_heq (Sigma.mk.inj hq).2

/-- A space in which all assignments of neighbourhoods are refined by open partitions is
paracompact. -/
public theorem paracompact_of_partition {X : Type} [TopologicalSpace X]
    (h : ∀ U : X → Set X, (∀ a, IsOpen (U a) ∧ a ∈ U a) →
      ∃ (T : Type) (q : X → T), IsLocallyConstant q ∧ ∀ a, ∃ b, q ⁻¹' {q a} ⊆ U b) :
    ParacompactSpace X := by
  refine ⟨fun α s ho hc ↦ ?_⟩
  choose f hf using fun x ↦ mem_iUnion.mp (hc.ge (mem_univ x))
  obtain ⟨T, q, hq, hs⟩ := h (fun x ↦ s (f x)) fun x ↦ ⟨ho _, hf x⟩
  refine ⟨range q, fun t ↦ q ⁻¹' {t.val}, fun t ↦ hq _, ?_, fun x ↦ ?_, ?_⟩
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨⟨q x, mem_range_self x⟩, rfl⟩
  · refine ⟨q ⁻¹' {q x}, (hq _).mem_nhds rfl, (finite_singleton ⟨q x, mem_range_self x⟩).subset ?_⟩
    rintro t ⟨y, hy, hy'⟩
    exact Subtype.ext ((show q y = t.val from hy).symm.trans hy')
  · rintro ⟨_, x, rfl⟩
    obtain ⟨b, hb⟩ := hs x
    exact ⟨f b, hb⟩

public instance : ParacompactSpace Point := paracompact_of_partition exists_partition

public instance : PerfectlyNormalSpace Point := by
  refine { (inferInstance : NormalSpace Point) with closed_gdelta := fun F hF ↦ ?_ }
  obtain ⟨p, k, hp⟩ := exists_pieces (not_big (W := {Fᶜ})
    (by rintro _ rfl; exact hF.isOpen_compl))
  set R := {a | a ∈ ⋃₀ {Fᶜ} ∧ ∀ k, ∀ w ∈ ({Fᶜ} : Set (Set Point)), ¬cut k ⁻¹' {cut k a} ⊆ w}
  have hF' : F = (⋂ j, {b | cut j ⁻¹' {cut j b} ⊆ Fᶜ}ᶜ) ∩ ⋂ j, {a ∈ R | p a = j}ᶜ := by
    ext b
    refine ⟨fun hb ↦ ⟨mem_iInter.mpr fun j h ↦ h rfl hb, mem_iInter.mpr fun j h ↦ ?_⟩, ?_⟩
    · obtain ⟨w, rfl, hw⟩ := h.1.1
      exact hw hb
    · rintro ⟨h₁, h₂⟩
      by_contra hb
      refine mem_iInter.mp h₂ (p b) ⟨⟨⟨Fᶜ, rfl, hb⟩, ?_⟩, rfl⟩
      rintro j _ rfl
      exact mem_iInter.mp h₁ j
  rw [hF']
  refine (IsGδ.iInter_of_isOpen fun j ↦ ?_).inter (IsGδ.iInter_of_isOpen fun j ↦ ?_)
  · exact isLocallyConstant_cut j {f | cut j ⁻¹' {f} ⊆ Fᶜ}ᶜ
  · rw [isOpen_compl_iff, ← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro b hb
    by_cases h : ∃ a ∈ {a ∈ R | p a = j}, cut (k j) b = cut (k j) a
    · obtain ⟨a, ha, he⟩ := h
      refine ⟨cut (k j) ⁻¹' {cut (k j) b} ∩ {a}ᶜ, ?_, (isLocallyConstant_cut _ _).inter
        isOpen_compl_singleton, rfl, fun h ↦ hb (h ▸ ha)⟩
      rintro c ⟨hc, hca⟩ hcR
      exact hca (hp j hcR ha ((show cut (k j) c = cut (k j) b from hc).trans he))
    · refine ⟨cut (k j) ⁻¹' {cut (k j) b}, fun c hc hcR ↦ h ⟨c, hcR, ?_⟩,
        isLocallyConstant_cut _ _, rfl⟩
      exact (show cut (k j) c = cut (k j) b from hc).symm

/-- If a countable family covers the points, some member contains two different points, the later
one in a prescribed neighbourhood of the earlier one. -/
public theorem exists_pair {F : ℕ → Set Point} (hF : ⋃ n, F n = Set.univ) (U : Point → Set Point)
    (hU : ∀ a, IsOpen (U a) ∧ a ∈ U a) :
    ∃ n, ∃ a ∈ F n, ∃ b ∈ F n, a.stage < b.stage ∧ b ∈ U a := by
  obtain ⟨⟨n, m⟩, h⟩ := big_univ.thin (P := fun a (t : ℕ × ℕ) ↦ a ∈ F t.1 ∧ nb a t.2 ⊆ U a)
    fun a _ ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hF.ge (mem_univ a))
      obtain ⟨m, hm⟩ := isOpen_iff.mp (hU a).1 a (hU a).2
      exact ⟨(n, m), hn, hm⟩
  obtain ⟨a, ha, b, hb, hab, k, hk⟩ := h.exists_cylinder m
  exact ⟨n, a, ha.2.1, b, hb.2.1, hab, ha.2.2 (hk rfl)⟩

public theorem not_metrizable : ¬MetrizableSpace Point := by
  intro h
  let := metrizableSpaceMetric Point
  have hP (a : Point) : IsOpen {b : Point | a.stage ≤ b.stage} := isOpen_iff.mpr fun b hb ↦
    ⟨0, fun c hc ↦ (show a.stage ≤ b.stage from hb).trans (stage_le hc.2)⟩
  have hr (a : Point) : ∃ n : ℕ, Metric.ball a (1 / (n + 1)) ⊆ {b : Point | a.stage ≤ b.stage} := by
    obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.mp (hP a) a (le_refl a.stage)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ⟨n, (Metric.ball_subset_ball hn.le).trans h⟩
  choose r hr using hr
  obtain ⟨n, a, ha, b, hb, hab, h⟩ := exists_pair (F := fun n ↦ {a | r a = n})
    (eq_univ_of_forall fun a ↦ mem_iUnion.mpr ⟨r a, rfl⟩) (fun a ↦ Metric.ball a (1 / (r a + 1)))
    fun a ↦ ⟨Metric.isOpen_ball, Metric.mem_ball_self (by positivity)⟩
  rw [show r a = n from ha, ← show r b = n from hb] at h
  exact hab.not_ge (hr b (Metric.mem_ball_comm.mp h))

/-! ### The questions -/

/-- It is not consistent that all perfectly normal paracompact spaces with a point-countable
base are metrizable. -/
public theorem op1255 :
    ¬EncyclopediaAndHandbook.ConsistentPerfectlyNormalParacompactPcbMetrizable := fun h ↦
  not_metrizable (h Point inferInstance inferInstance inferInstance hasPointCountableBase)

/-- It is not consistent that all perfectly normal collectionwise normal spaces with a
point-countable base are metrizable. -/
public theorem op1279 : ¬PearlTopologyProceedings2.RudinD11PerfectlyNormalCwnPcbMetrizable := by
  have : CollectionwiseNormalSpace Point := collectionwiseNormalSpace_of_paracompactSpace
  have hcw : IsCollectionwiseNormal Point := by
    intro ι F hF hd
    obtain ⟨U, ho, hs, hu⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hF hd
    exact ⟨U, fun i ↦ ⟨ho i, hs i⟩, hu⟩
  exact fun h ↦ not_metrizable (h Point inferInstance hcw inferInstance hasPointCountableBase)

/-- It is not consistent that all perfectly normal spaces with a point-countable base are
metrizable. -/
public theorem op1687 : ¬EncyclopediaAndHandbook.ConsistentPerfectlyNormalPcbMetrizable := fun h ↦
  not_metrizable (h Point inferInstance inferInstance hasPointCountableBase)

end TopologyByExample.OpenProblems.Resolved.LadderBranches
