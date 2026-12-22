/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpaceStrata
public import TopologyByExample.Theorems.TailStrata
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Refinements that are not sequential

A countable space `Index` has a point `limit` that lies in the closure of its other points, but
is not the limit of a sequence of them other than through the open point `hub`. Its neighbourhoods
are those of the special point of the Arens–Fort space. Refining the Cantor set and the Hilbert
cube along a map to `Index` with dense fibres gives semiregular pseudocompact Hausdorff spaces
with a countable network that are not sequential.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

namespace ArensStrata

/-- The points of the index space. -/
inductive Index
  /-- The point whose only neighbourhood is the whole space. -/
  | base
  /-- An open point in every neighbourhood of `limit` and of each `low a`. -/
  | hub
  /-- The point with the neighbourhoods of the Arens–Fort space. -/
  | limit
  /-- A point with the least neighbourhood `{low a, high a, hub}`. -/
  | low (a : ℕ × ℕ)
  /-- An open point. -/
  | high (a : ℕ × ℕ)

/-- Almost all entries in almost all columns. -/
def Large (J : Set (ℕ × ℕ)) : Prop := ∀ᶠ m in cofinite, ∀ᶠ n in cofinite, (m, n) ∈ J

theorem Large.inter {J K : Set (ℕ × ℕ)} (hJ : Large J) (hK : Large K) : Large (J ∩ K) := by
  filter_upwards [hJ, hK] with m hm hm'
  filter_upwards [hm, hm'] with n hn hn' using ⟨hn, hn'⟩

theorem Large.mono {J K : Set (ℕ × ℕ)} (hJ : Large J) (h : J ⊆ K) : Large K := by
  filter_upwards [hJ] with m hm
  filter_upwards [hm] with n hn using h hn

theorem large_compl_singleton (a : ℕ × ℕ) : Large {a}ᶜ := by
  filter_upwards [(finite_singleton a.1).compl_mem_cofinite] with m hm
  exact .of_forall fun n h ↦ hm (congrArg Prod.fst h)

theorem not_large_subsingleton {J : Set (ℕ × ℕ)} (hJ : J.Subsingleton) : ¬Large J := by
  intro h
  obtain ⟨m, hm⟩ := h.exists
  obtain ⟨n, hn, hne⟩ := (hm.and (hm.and (finite_singleton 0).compl_mem_cofinite)).exists
  obtain ⟨k, hk, hkn⟩ := (hm.and (finite_singleton n).compl_mem_cofinite).exists
  exact hkn (congrArg Prod.snd (hJ hk hn))

/-- No sequence of pairs is eventually in each large set. -/
theorem exists_large_not_eventually (u : ℕ → ℕ × ℕ) : ∃ J, Large J ∧ ¬∀ᶠ k in atTop, u k ∈ J := by
  by_contra! h
  have hu : Large (range u)ᶜ := by
    refine .of_forall fun m ↦ ?_
    have hm : Large {a | a.1 ≠ m} := by
      filter_upwards [(finite_singleton m).compl_mem_cofinite] with i hi using .of_forall fun _ ↦ hi
    have hfin : {k | (u k).1 = m}.Finite := by
      have := h _ hm
      rw [← Nat.cofinite_eq_atTop] at this
      exact (Filter.eventually_cofinite.1 this).subset fun k hk h ↦ h hk
    filter_upwards [(hfin.image fun k ↦ (u k).2).compl_mem_cofinite] with n hn
    rintro ⟨k, hk⟩
    exact hn ⟨k, congrArg Prod.fst hk, congrArg Prod.snd hk⟩
  obtain ⟨k, hk⟩ := (h _ hu).exists
  exact hk ⟨k, rfl⟩

namespace Index

instance : PartialOrder Index where
  le p q := p = base ∨ p = q
  le_refl _ := .inr rfl
  le_trans p q r := by
    rintro (rfl | rfl) (rfl | rfl)
    exacts [.inl rfl, .inl rfl, .inl rfl, .inr rfl]
  le_antisymm p q := by
    rintro (rfl | rfl) (rfl | h)
    exacts [rfl, h.symm, rfl, rfl]

instance : OrderBot Index where
  bot := base
  bot_le _ := .inl rfl

/-- An injective numbering of the points. -/
def number : Index → ℕ × ℕ × ℕ
  | base => (0, 0, 0)
  | hub => (1, 0, 0)
  | limit => (2, 0, 0)
  | low a => (3, a)
  | high a => (4, a)

theorem number_injective : Function.Injective number := by
  rintro (_ | _ | _ | a | a) (_ | _ | _ | b | b) h <;> simp_all [number]

instance : Countable Index := number_injective.countable

instance : Nonempty Index := ⟨base⟩

instance : Nontrivial Index := ⟨base, hub, nofun⟩

instance : TopologicalSpace Index where
  IsOpen W := (base ∈ W → W = univ) ∧
    (limit ∈ W → hub ∈ W ∧ Large {a | low a ∈ W ∧ high a ∈ W}) ∧
    ∀ a, low a ∈ W → hub ∈ W ∧ high a ∈ W
  isOpen_univ := ⟨fun _ ↦ rfl, fun _ ↦ ⟨mem_univ _, .of_forall fun _ ↦ .of_forall fun _ ↦
    ⟨mem_univ _, mem_univ _⟩⟩, fun _ _ ↦ ⟨mem_univ _, mem_univ _⟩⟩
  isOpen_inter V W hV hW :=
    ⟨fun h ↦ by rw [hV.1 h.1, hW.1 h.2, univ_inter], fun h ↦ ⟨⟨(hV.2.1 h.1).1, (hW.2.1 h.2).1⟩,
      ((hV.2.1 h.1).2.inter (hW.2.1 h.2).2).mono fun _ ha ↦
        ⟨⟨ha.1.1, ha.2.1⟩, ha.1.2, ha.2.2⟩⟩,
      fun a h ↦ ⟨⟨(hV.2.2 a h.1).1, (hW.2.2 a h.2).1⟩, (hV.2.2 a h.1).2, (hW.2.2 a h.2).2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨W, hW, h⟩
      exact univ_subset_iff.1 ((hS W hW).1 h ▸ subset_sUnion_of_mem hW)
    · rintro ⟨W, hW, h⟩
      obtain ⟨h₁, h₂⟩ := (hS W hW).2.1 h
      exact ⟨⟨W, hW, h₁⟩, h₂.mono fun a ha ↦ ⟨⟨W, hW, ha.1⟩, W, hW, ha.2⟩⟩
    · rintro a ⟨W, hW, h⟩
      obtain ⟨h₁, h₂⟩ := (hS W hW).2.2 a h
      exact ⟨⟨W, hW, h₁⟩, W, hW, h₂⟩

theorem isOpen_iff {W : Set Index} : IsOpen W ↔ (base ∈ W → W = univ) ∧
    (limit ∈ W → hub ∈ W ∧ Large {a | low a ∈ W ∧ high a ∈ W}) ∧
    ∀ a, low a ∈ W → hub ∈ W ∧ high a ∈ W := Iff.rfl

theorem specializes_base (p : Index) : p ⤳ base :=
  specializes_iff_forall_open.2 fun _ hW h ↦ (isOpen_iff.1 hW).1 h ▸ mem_univ p

theorem hub_specializes_low (a : ℕ × ℕ) : hub ⤳ low a :=
  specializes_iff_forall_open.2 fun _ hW h ↦ ((isOpen_iff.1 hW).2.2 a h).1

theorem high_specializes_low (a : ℕ × ℕ) : high a ⤳ low a :=
  specializes_iff_forall_open.2 fun _ hW h ↦ ((isOpen_iff.1 hW).2.2 a h).2

theorem hub_specializes_limit : hub ⤳ limit :=
  specializes_iff_forall_open.2 fun _ hW h ↦ ((isOpen_iff.1 hW).2.1 h).1

/-- The condition defining `star`. -/
def InStar (J : Set (ℕ × ℕ)) (l : Prop) : Index → Prop
  | base => False
  | hub => True
  | limit => l
  | low a => a ∈ J
  | high a => a ∈ J

/-- The open point `hub` with the points of index in `J`, and `limit` if `l` holds. -/
def star (J : Set (ℕ × ℕ)) (l : Prop) : Set Index := {p | InStar J l p}

variable {J : Set (ℕ × ℕ)} {l : Prop}

theorem isOpen_star (h : l → Large J) : IsOpen (star J l) :=
  isOpen_iff.2 ⟨fun h ↦ h.elim, fun hl ↦ ⟨trivial, (h hl).mono fun _ ha ↦ ⟨ha, ha⟩⟩,
    fun _ ha ↦ ⟨trivial, ha⟩⟩

theorem isOpen_high (a : ℕ × ℕ) : IsOpen {high a} :=
  isOpen_iff.2 ⟨nofun, nofun, nofun⟩

/-- An open set in the closure of `B` contains only such points `high a` that lie in `B`. -/
theorem high_mem {B V : Set Index} (hV : V ⊆ closure B) {a : ℕ × ℕ} (ha : high a ∈ V) :
    high a ∈ B := by
  obtain ⟨_, rfl, h⟩ := mem_closure_iff.1 (hV ha) _ (isOpen_high a) rfl
  exact h

theorem regular_star (h : l → Large J) (hl : Large J → l) (hJ : J ≠ univ) :
    interior (closure (star J l)) = star J l := by
  refine Subset.antisymm (fun p hp ↦ ?_) (interior_maximal subset_closure (isOpen_star h))
  obtain ⟨V, hVc, hV, hpV⟩ := mem_interior.1 hp
  have hhigh : ∀ a, high a ∈ V → a ∈ J := fun a ha ↦ high_mem hVc ha
  cases p with
  | base => exact hJ (eq_univ_of_forall fun a ↦ hhigh a (hV.1 hpV ▸ mem_univ _))
  | hub => trivial
  | limit => exact hl ((hV.2.1 hpV).2.mono fun a ha ↦ hhigh a ha.2)
  | low a => exact hhigh a (hV.2.2 a hpV).2
  | high a => exact hhigh a hpV

theorem regular_high (a : ℕ × ℕ) : interior (closure {high a}) = {high a} := by
  refine Subset.antisymm (fun p hp ↦ ?_) (interior_maximal subset_closure (isOpen_high a))
  obtain ⟨V, hVc, hV, hpV⟩ := mem_interior.1 hp
  have hhub : hub ∉ V := fun h ↦ by
    obtain ⟨_, hq, rfl⟩ := mem_closure_iff.1 (hVc h) _
      (isOpen_star (J := ∅) (l := False) False.elim) trivial
    exact hq
  cases p with
  | base => exact (hhub (hV.1 hpV ▸ mem_univ _)).elim
  | hub => exact (hhub hpV).elim
  | limit => exact (hhub (hV.2.1 hpV).1).elim
  | low b => exact (hhub (hV.2.2 b hpV).1).elim
  | high b => exact high_mem hVc hpV

theorem ne_univ_of_subsingleton (hJ : J.Subsingleton) : J ≠ univ := by
  rintro rfl
  exact absurd (hJ (mem_univ (0, 0)) (mem_univ (0, 1))) (by simp)

/-- Every point has arbitrarily small neighbourhoods that are the whole space, an isolated point
or a star, and the last two kinds are regular open. -/
theorem exists_small {p : Index} {W : Set Index} (hW : IsOpen W) (hp : p ∈ W) :
    ∃ B ⊆ W, p ∈ B ∧ IsOpen B ∧ interior (closure B) = B ∧
      (B = univ ∨ B.Subsingleton ∨ ∃ J l, B = star J l) := by
  cases p with
  | base =>
    exact ⟨univ, (hW.1 hp).ge, mem_univ _, isOpen_univ, by simp, .inl rfl⟩
  | hub =>
    refine ⟨star ∅ False, ?_, trivial, isOpen_star False.elim, regular_star False.elim
      (not_large_subsingleton subsingleton_empty) (ne_univ_of_subsingleton subsingleton_empty),
      .inr (.inr ⟨_, _, rfl⟩)⟩
    rintro (_ | _ | _ | b | b) hq
    exacts [hq.elim, hp, hq.elim, hq.elim, hq.elim]
  | limit =>
    obtain ⟨hh, hL⟩ := hW.2.1 hp
    have hL' := hL.inter (large_compl_singleton (0, 0))
    refine ⟨star _ True, ?_, trivial, isOpen_star fun _ ↦ hL', regular_star (fun _ ↦ hL')
      (fun _ ↦ trivial) (fun h ↦ (h.ge (mem_univ (0, 0))).2 rfl), .inr (.inr ⟨_, _, rfl⟩)⟩
    rintro (_ | _ | _ | b | b) hq
    exacts [hq.elim, hh, hp, hq.1.1, hq.1.2]
  | low a =>
    obtain ⟨hh, ha⟩ := hW.2.2 a hp
    refine ⟨star {a} False, ?_, rfl, isOpen_star False.elim, regular_star False.elim
      (not_large_subsingleton subsingleton_singleton)
      (ne_univ_of_subsingleton subsingleton_singleton), .inr (.inr ⟨_, _, rfl⟩)⟩
    rintro (_ | _ | _ | b | b) hq
    exacts [hq.elim, hh, hq.elim, Eq.mpr (by rw [show b = a from hq]) hp,
      Eq.mpr (by rw [show b = a from hq]) ha]
  | high a =>
    exact ⟨{high a}, singleton_subset_iff.2 hp, rfl, isOpen_high a, regular_high a,
      .inr (.inl subsingleton_singleton)⟩

instance : SemiregularSpace Index :=
  ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs ▸ isOpen_interior) fun _ _ hp hW ↦
    let ⟨B, hBW, hpB, _, hB, _⟩ := exists_small hW hp
    ⟨B, hB, hpB, hBW⟩⟩

open DenseStrata.Refined

/-- A set that contains `hub`, and `low a` whenever it contains `high a`, is chain connected. -/
theorem chainConnected_of_hub {W : Set Index} (hh : hub ∈ W)
    (hl : ∀ a, high a ∈ W → low a ∈ W) : ChainConnected W := by
  have key : ∀ p ∈ W, Relation.EqvGen (fun p q ↦ p ∈ W ∧ q ∈ W ∧ q ⤳ p) p hub := by
    intro p hp
    cases p with
    | base => exact .rel _ _ ⟨hp, hh, specializes_base _⟩
    | hub => exact .refl _
    | limit => exact .rel _ _ ⟨hp, hh, hub_specializes_limit⟩
    | low a => exact .rel _ _ ⟨hp, hh, hub_specializes_low a⟩
    | high a =>
      exact .trans _ _ _ (.symm _ _ (.rel _ _ ⟨hl a hp, hp, high_specializes_low a⟩))
        (.rel _ _ ⟨hl a hp, hh, hub_specializes_low a⟩)
  exact fun p hp q hq ↦ .trans _ _ _ (key p hp) (.symm _ _ (key q hq))

theorem chainConnected_univ : ChainConnected (univ : Set Index) :=
  chainConnected_of_hub (mem_univ _) fun _ _ ↦ mem_univ _

theorem exists_chainConnected (p : Index) (W : Set Index) (hW : IsOpen W) (hp : p ∈ W) :
    ∃ W' ⊆ W, IsOpen W' ∧ p ∈ W' ∧ ChainConnected W' := by
  obtain ⟨B, hBW, hpB, hB, -, rfl | h | ⟨J, l, rfl⟩⟩ := exists_small hW hp
  · exact ⟨_, hBW, hB, hpB, chainConnected_univ⟩
  · exact ⟨B, hBW, hB, hpB, fun p hp q hq ↦ h hp hq ▸ .refl _⟩
  · exact ⟨_, hBW, hB, hpB, chainConnected_of_hub trivial fun _ h ↦ h⟩

theorem not_sequentialSpace : ¬SequentialSpace Index := by
  intro h
  have hs : IsSeqClosed ({hub, limit}ᶜ : Set Index) := by
    rintro u p hu hup (rfl | rfl)
    · have hn := hup ((isOpen_star (J := ∅) (l := False) False.elim).mem_nhds trivial)
      obtain ⟨k, hk⟩ := (show ∀ᶠ k in atTop, u k ∈ star ∅ False from hn).exists
      have hk : InStar ∅ False (u k) := hk
      cases huk : u k with
      | hub => exact hu k (.inl huk)
      | base | limit | low | high => exact (huk ▸ hk : InStar ∅ False _)
    · choose f hf using fun k ↦ show ∃ a : ℕ × ℕ, u k = base ∨ u k = low a ∨ u k = high a by
        have := hu k
        cases huk : u k <;> simp_all
      obtain ⟨J, hJ, hJu⟩ := exists_large_not_eventually f
      refine hJu ?_
      filter_upwards [hup ((isOpen_star (l := True) fun _ ↦ hJ).mem_nhds trivial)] with k hk
      rcases hf k with h | h | h <;> rw [mem_preimage, h] at hk
      exacts [hk.elim, hk, hk]
  refine (h.isClosed_of_seq _ hs).isOpen_compl.2.1 (by simp) |>.2.exists.elim fun m hm ↦ ?_
  obtain ⟨n, hn, -⟩ := hm.exists
  simp at hn

theorem isClosed_base : IsClosed {base} :=
  isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun h ↦ (h rfl).elim, fun _ ↦ ⟨nofun, .of_forall fun _ ↦
    .of_forall fun _ ↦ ⟨nofun, nofun⟩⟩, fun _ _ ↦ ⟨nofun, nofun⟩⟩)

theorem not_isOpen_base : ¬IsOpen {base} := fun h ↦
  absurd ((h.1 rfl).ge (mem_univ hub)) nofun

theorem isOpen_hub : IsOpen {hub} :=
  isOpen_iff.2 ⟨nofun, nofun, nofun⟩

end Index

/-! ### The refinements -/

section

variable {A : Type*} [TopologicalSpace A] {a b : A} (h : a ≠ b)

/-- The label of a point other than `base`. -/
noncomputable def label (p : {p : Index // p ≠ ⊥}) (n : ℕ) : Bool :=
  n == (exists_injective_nat Index).choose p.val

theorem label_injective : Function.Injective label := fun p q hpq ↦ by
  refine Subtype.ext ((exists_injective_nat Index).choose_spec ?_)
  simpa [label] using congrFun hpq ((exists_injective_nat Index).choose p.val)

/-- The stratification of a power by tails, with values in the index space. -/
noncomputable def data : DenseStrata (ℕ → A) Index := TailStrata.data h label_injective

/-- The sequences that agree with the target of `p` from the index `n` on. -/
def tail (a b : A) (p : Index) (n : ℕ) : Set (ℕ → A) :=
  {x | ∀ k ≥ n, x k = TailStrata.target label a b p k}

open DenseStrata.Refined

theorem isClosed_tail [T1Space A] (p : Index) (n : ℕ) : IsClosed (tail a b p n) := by
  simp only [tail, ofPred_forall]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
    isClosed_singleton.preimage (continuous_apply k)

theorem fibre_eq {p : Index} (hp : p ≠ ⊥) : (data h).rank ⁻¹' {p} = ⋃ n, tail a b p n := by
  refine Subset.antisymm (fun x hx ↦ ?_) (iUnion_subset fun n x hx ↦
    TailStrata.powerTail_subset h label_injective p ⟨n, hx⟩)
  have hx : (data h).rank x = p := hx
  obtain ⟨q, hq⟩ : ∃ q, x ∈ powerTail (TailStrata.target label a b q) := by
    by_contra hq
    exact hp (hx.symm.trans (dite_eq_right hq))
  obtain rfl : (data h).rank x = q := TailStrata.powerTail_subset h label_injective q hq
  exact mem_iUnion.2 (hx ▸ hq)

theorem exists_closed_cover [T1Space A] (p : Index) : ∃ C : ℕ → Set (data h).Refined,
    (∀ n, IsClosed (C n)) ∧ rk (data h) ⁻¹' {p} = ⋃ n, C n := by
  by_cases hp : p = ⊥
  · refine ⟨fun _ ↦ rk (data h) ⁻¹' {p}, fun _ ↦ ?_, (iUnion_const _).symm⟩
    exact (hp ▸ Index.isClosed_base : IsClosed {p}).preimage (continuous_rk _)
  · refine ⟨fun n ↦ base (data h) ⁻¹' tail a b p n,
      fun n ↦ (isClosed_tail p n).preimage (continuous_base _), ?_⟩
    rw [← preimage_iUnion, ← fibre_eq h hp]
    rfl

theorem isMeagre_univ [T1Space A] : IsMeagre (univ : Set (data h).Refined) := by
  have : Nontrivial A := ⟨a, b, h⟩
  have ht : ∀ p n, IsMeagre (base (data h) ⁻¹' tail a b p n) := fun p n ↦ by
    refine IsNowhereDense.isMeagre (((isClosed_tail p n).preimage
      (continuous_base _)).isNowhereDense_iff.2 (interior_eq_empty fun q ↦ ?_))
    exact (dense_powerTail_diff (TailStrata.target label a b q) _ n).mono
      (sdiff_subset_sdiff_left (TailStrata.powerTail_subset h label_injective q))
  refine ((isNowhereDense_fibre (D := data h) Index.isClosed_base
    Index.not_isOpen_base).isMeagre.union (isMeagre_iUnion fun p ↦
      isMeagre_iUnion fun n ↦ ht p n)).mono fun y _ ↦ ?_
  by_cases hy : rk (data h) y = ⊥
  · exact .inl hy
  · exact .inr (mem_iUnion.2 ⟨_, mem_iUnion.2 (mem_iUnion.1 ((fibre_eq h hy).le rfl))⟩)

theorem metacompactSpace [T3Space A] [SecondCountableTopology A] :
    MetacompactSpace (data h).Refined :=
  DenseStrata.Refined.metacompactSpace (exists_closed_cover h)

theorem not_regularSpace : ¬RegularSpace (data h).Refined :=
  have : Nonempty (ℕ → A) := ⟨fun _ ↦ a⟩
  DenseStrata.Refined.not_regularSpace Index.specializes_base Index.isOpen_hub
    (singleton_nonempty _) nofun

theorem not_sequentialSpace : ¬SequentialSpace (data h).Refined :=
  have : Nonempty (ℕ → A) := ⟨fun _ ↦ a⟩
  DenseStrata.Refined.not_sequentialSpace Index.not_sequentialSpace

theorem not_sigmaCompactSpace [T2Space A] [CompactSpace A] :
    ¬SigmaCompactSpace (data h).Refined :=
  have : Nonempty (ℕ → A) := ⟨fun _ ↦ a⟩
  DenseStrata.Refined.not_sigmaCompactSpace (o := .base) Index.isOpen_hub
    (singleton_nonempty _) nofun

theorem pseudocompactSpace [CompactSpace A] : PseudocompactSpace (data h).Refined :=
  have : PseudocompactSpace (ℕ → A) := ⟨fun f ↦
    ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩
  DenseStrata.Refined.pseudocompactSpace Index.specializes_base

/-- Changing one late term of a point of rank `base` gives a convergent sequence. -/
theorem hasNontrivialConvergentSequence :
    HasNontrivialConvergentSequence (data h).Refined := by
  choose f hf using TailStrata.exists_flip h
  let t := TailStrata.target label a b ⊥
  let u : ℕ → ℕ → A := fun n ↦ Function.update t n (f (t n))
  have hr : ∀ n, (data h).rank (u n) = ⊥ := fun n ↦
    TailStrata.powerTail_subset h label_injective ⊥ ⟨n + 1, fun k hk ↦
      Function.update_of_ne (by lia) _ _⟩
  have ht : (data h).rank t = ⊥ :=
    TailStrata.powerTail_subset h label_injective ⊥ ⟨0, fun _ _ ↦ rfl⟩
  refine ⟨fun n ↦ (base (data h)).symm (u n), (base (data h)).symm t, fun m n hmn ↦ ?_,
    ((isInducing (data h)).tendsto_nhds_iff).2 (Tendsto.prodMk_nhds ?_ ?_)⟩
  · by_contra hne
    have := congrFun (show u m = u n from hmn) m
    simp only [u, Function.update_self, Function.update_of_ne hne] at this
    exact hf _ this
  · refine tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    exact (Function.update_of_ne (show k ≠ n by lia) _ _).symm
  · exact tendsto_const_nhds.congr fun n ↦ ht.trans (hr n).symm

end

end ArensStrata

namespace ArensCantor

/-- The Cantor set with its map to the index space. -/
noncomputable def data : DenseStrata (ℕ → Bool) ArensStrata.Index :=
  ArensStrata.data (a := true) (b := false) (by simp)

/-- The refinement of the Cantor set along the map to the index space. -/
abbrev Space := data.Refined

instance : Nonempty Space := ⟨(DenseStrata.Refined.base data).symm fun _ ↦ false⟩

instance : MetacompactSpace Space := ArensStrata.metacompactSpace _

instance : PseudocompactSpace Space := ArensStrata.pseudocompactSpace _

instance : HasNontrivialConvergentSequence Space :=
  ArensStrata.hasNontrivialConvergentSequence _

theorem not_regularSpace : ¬RegularSpace Space := ArensStrata.not_regularSpace _

theorem not_sequentialSpace : ¬SequentialSpace Space := ArensStrata.not_sequentialSpace _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space := ArensStrata.not_sigmaCompactSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) := ArensStrata.isMeagre_univ _

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr (DenseStrata.Refined.base data)]
  simp

example : T2Space Space := inferInstance
example : TotallySeparatedSpace Space := inferInstance
example : SemiregularSpace Space := inferInstance
example : CountableNetwork Space := inferInstance

end ArensCantor

namespace ArensCube

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

local instance : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace

/-- The Hilbert cube with its map to the index space. -/
noncomputable def data : DenseStrata (ℕ → I) ArensStrata.Index :=
  ArensStrata.data (one_ne_zero (α := I))

/-- The refinement of the Hilbert cube along the map to the index space. -/
abbrev Space := data.Refined

instance : Nonempty Space := ⟨(DenseStrata.Refined.base data).symm fun _ ↦ 0⟩

instance : MetacompactSpace Space := ArensStrata.metacompactSpace _

instance : PseudocompactSpace Space := ArensStrata.pseudocompactSpace _

instance : HasNontrivialConvergentSequence Space :=
  ArensStrata.hasNontrivialConvergentSequence _

instance : InjectivelyPathConnectedSpace Space :=
  have : PathConnectedSpace Space := DenseStrata.Refined.pathConnectedSpace
    (TailStrata.powerTail_subset (one_ne_zero (α := I)) ArensStrata.label_injective)
    ArensStrata.Index.chainConnected_univ
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

instance : LocallyInjectivelyPathConnectedSpace Space :=
  have : LocallyPathConnectedSpace Space := DenseStrata.Refined.locallyPathConnectedSpace
    (TailStrata.powerTail_subset (one_ne_zero (α := I)) ArensStrata.label_injective)
    ArensStrata.Index.exists_chainConnected
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space :=
  DenseStrata.Refined.not_hasCountableDispersionSet
    (TailStrata.powerTail_subset (one_ne_zero (α := I)) ArensStrata.label_injective)

theorem not_regularSpace : ¬RegularSpace Space := ArensStrata.not_regularSpace _

theorem not_sequentialSpace : ¬SequentialSpace Space := ArensStrata.not_sequentialSpace _

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Space := ArensStrata.not_sigmaCompactSpace _

theorem isMeagre_univ : IsMeagre (univ : Set Space) := ArensStrata.isMeagre_univ _

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  rw [Cardinal.mk_congr (DenseStrata.Refined.base data)]
  simp [Cardinal.mk_unitInterval]

example : T2Space Space := inferInstance
example : FunctionallyHausdorffSpace Space := inferInstance
example : SemiregularSpace Space := inferInstance
example : CountableNetwork Space := inferInstance

end ArensCube

end TopologyByExample
