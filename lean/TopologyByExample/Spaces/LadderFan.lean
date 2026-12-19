/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuietLadders
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Disconnectedness

/-!
# A ladder fan with single selections for compact covers

Isolate the countable ordinals and make every guessing ladder converge to a
common point. Guessing makes the exceptional sets of neighbourhoods countable.
At an empty row closed under the bounds on those exceptions, a sequence of
covers reduces to countably many requests. The same empty rows prevent compact
subsets from being unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample.LadderFan

open OrdinalCombinatorics CoverGames

/-- Zero is the least countable ordinal. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- The isolated ordinals and the common limit of the ladders. -/
inductive Fan (d : System)
  /-- The common limit. -/
  | tip
  /-- An isolated ordinal. -/
  | pt (a : I)

/-- The fan associated with a choice of ladder system under diamond. -/
abbrev Space (h : Diamond) := Fan (Classical.choice (exists_system h))

open Fan

variable {d : System}

instance : TopologicalSpace (Fan d) where
  IsOpen U := tip ∈ U → ∀ a, {x ∈ d.row a | pt x ∉ U}.Finite
  isOpen_univ := fun _ _ ↦ by simp
  isOpen_inter U V hu hv h a := by
    refine ((hu h.1 a).union (hv h.2 a)).subset fun x hx ↦ ?_
    by_cases h' : pt x ∈ U
    · exact Or.inr ⟨hx.1, fun h'' ↦ hx.2 ⟨h', h''⟩⟩
    exact Or.inl ⟨hx.1, h'⟩
  isOpen_sUnion S hs := by
    rintro ⟨U, hU, ht⟩ a
    exact (hs U hU ht a).subset fun _ h ↦ ⟨h.1, fun hx ↦ h.2 (mem_sUnion_of_mem hx hU)⟩

private theorem isolated (a : I) : IsOpen ({pt a} : Set (Fan d)) :=
  fun h ↦ nomatch (show (tip : Fan d) = pt a from h)

instance : T1Space (Fan d) where
  t1 x := by
    rw [← isOpen_compl_iff]
    cases x with
    | tip => exact fun h ↦ (h rfl).elim
    | pt a =>
      exact fun _ _ ↦ (finite_singleton a).subset fun _ h ↦ pt.inj (not_not.mp h.2)

instance : ZeroDimensionalSpace (Fan d) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  rintro (_ | a) U hx hU
  · exact ⟨U, ⟨isOpen_compl_iff.mp fun hn ↦ (hn hx).elim, hU⟩, hx, Subset.rfl⟩
  exact ⟨_, ⟨isClosed_singleton, isolated a⟩, rfl, singleton_subset_iff.mpr hx⟩

instance : FrechetUrysohnSpace (Fan d) where
  closure_subset_seqClosure S x hx := by
    by_cases h : x ∈ S
    · exact subset_seqClosure h
    cases x with
    | pt a =>
      obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp hx _ (isolated a) rfl
      exact (h hm).elim
    | tip =>
      have hex : ∃ a, {i ∈ d.row a | pt i ∈ S}.Infinite := by
        by_contra! hf
        have ho : IsOpen Sᶜ := fun _ a ↦ by simpa using hf a
        exact (h ((isOpen_compl_iff.mp ho).closure_eq ▸ hx : tip ∈ S)).elim
      obtain ⟨a, ha⟩ := hex
      let e := ha.natEmbedding
      refine ⟨fun n ↦ pt (e n), fun n ↦ (e n).property.2, ?_⟩
      refine tendsto_nhds.mpr fun U hu ht ↦ ?_
      have he := (Subtype.val_injective.comp e.injective).tendsto_cofinite.eventually
        (hu ht a).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at he
      exact he.mono fun n hn ↦ by_contra fun hh ↦ hn ⟨(e n).property.1, hh⟩

private theorem missed_countable {U : Set (Fan d)} (hu : IsOpen U) (ht : tip ∈ U) :
    {x | pt x ∉ U}.Countable := by
  by_contra h
  obtain ⟨a, ha⟩ := d.guess _ h
  exact ha (hu ht a)

/-- Every ordinary open cover admits a response leaving at most countably many points. -/
theorem strategicRothberger : Wins .point .one .history (Fan d) := by
  apply strategic_of_cocountable tip
  intro U hu ht
  refine ((missed_countable hu ht).image pt).mono ?_
  rintro (_ | x) hx
  · exact (hx ht).elim
  exact ⟨x, hx, rfl⟩

private def piece (d : System) (a : I) : Set (Fan d) :=
  insert tip (insert (pt a) (pt '' d.row a))

private theorem compact_piece (a : I) : IsCompact (piece d a) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_insert tip _))
  have hf : (piece d a \ U i).Finite := by
    refine (((ho i hi a).image pt).insert (pt a)).subset ?_
    rintro x ⟨hx, hn⟩
    rcases hx with rfl | rfl | ⟨b, hb, rfl⟩
    · exact (hn hi).elim
    · exact mem_insert _ _
    exact mem_insert_of_mem _ ⟨b, ⟨hb, hn⟩, rfl⟩
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (hF ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩

private theorem finite_trace {K : Set (Fan d)} (hk : IsCompact K)
    {s : Set I} (hs : ∀ a, (d.row a ∩ s).Finite) (h : ∀ x ∈ s, pt x ∈ K) : s.Finite := by
  have hc : IsClosed (pt '' s : Set (Fan d)) := by
    rw [← isOpen_compl_iff]
    intro _ a
    exact (hs a).subset fun x hx ↦ by simpa using hx
  have hf : (pt '' s : Set (Fan d)).Finite := by
    apply (hk.of_isClosed_subset hc (image_subset_iff.mpr h)).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨_, isolated a, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_image_of_mem _ ha))⟩
  exact hf.of_finite_image (fun _ _ _ _ he ↦ pt.inj he)

private theorem countable_trace {K : Set (Fan d)} (hk : IsCompact K) :
    {i | pt i ∈ K}.Countable := by
  by_contra hu
  have hex (b : I) : ∃ c, pt c ∈ K ∧ b < c := by
    obtain ⟨b', hb⟩ := exists_gt b
    obtain ⟨c, hc, hl⟩ := isCofinal_of_uncountable hu b'
    exact ⟨c, hc, hb.trans_le hl⟩
  choose f hf hgt using hex
  obtain ⟨a, ha, hrow, hcl⟩ := d.quiet f
  obtain ⟨L, hL⟩ := exists_ladder_in ⟨a, ha⟩ (A := {i | pt i ∈ K} ∩ Iio a)
    inter_subset_right (fun b hb ↦ ⟨f b, ⟨hf b, hcl b hb⟩, hgt b⟩)
  apply (infinite_range_of_injective L.strictMono.injective)
  refine finite_trace hk (fun b ↦ ?_) (fun _ hx ↦ (hL hx).1)
  rcases lt_trichotomy b a with h | rfl | h
  · obtain ⟨n, hn⟩ := L.cofinal b h
    refine ((finite_Iio n).image L.point).subset ?_
    rintro x ⟨hx, ⟨m, rfl⟩⟩
    exact ⟨m, L.strictMono.lt_iff_lt.mp ((d.below b hx : L.point m < b).trans hn), rfl⟩
  · simp [hrow]
  exact (d.thin b a h).subset fun _ hx ↦ ⟨hx.1, (hL hx.2).2⟩

/-- Compact sets meet only countably many isolated points. -/
theorem not_sigmaCompact : ¬ SigmaCompactSpace (Fan d) := by
  rintro ⟨⟨K, hk, he⟩⟩
  obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_iUnion fun n ↦ countable_trace (hk n))
  have h : pt b ∈ ⋃ n, K n := by rw [he]; trivial
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact lt_irrefl b (hb (mem_iUnion.mpr ⟨n, hn⟩))

private theorem get_compact {V : ℕ → Set (Fan d)}
    (ht : ∀ n, tip ∈ V n)
    (hp : ∀ x, ∀ᶠ n in atTop, pt x ∈ V n)
    (hr : ∀ a, ∀ᶠ n in atTop, ∀ x ∈ d.row a, pt x ∈ V n)
    {K : Set (Fan d)} (hk : IsCompact K) : ∃ n, K ⊆ V n := by
  by_contra! hn
  have hex (n) : ∃ i, pt i ∈ K ∧ pt i ∉ V n := by
    obtain ⟨x, hx, h⟩ := not_subset.mp (hn n)
    cases x with
    | tip => exact (h (ht n)).elim
    | pt i => exact ⟨i, hx, h⟩
  choose f hf hm using hex
  have hfin : (range f).Finite := by
    refine finite_trace hk (fun a ↦ ?_) (by rintro _ ⟨n, rfl⟩; exact hf n)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hr a)
    refine ((finite_Iio N).image f).subset ?_
    rintro _ ⟨hx, ⟨n, rfl⟩⟩
    exact ⟨n, lt_of_not_ge (fun h ↦ hm n (hN n h _ hx)), rfl⟩
  obtain ⟨n, h⟩ := ((eventually_all_finite hfin).mpr fun i _ ↦ hp i).exists
  exact hm n (h _ (mem_range_self n))

private theorem countable_lists (b : I) :
    {s : Finset I | ∀ i ∈ s, i ≤ b}.Countable :=
  ((countable_ofPred_finite_subset (show (Iic b).Countable from by
      obtain ⟨c, hc⟩ := exists_gt b
      exact (to_countable (Iio c)).mono (Iic_subset_Iio.mpr hc))).preimage
    Finset.coe_injective).mono fun s hs ↦
      show (s : Set I).Finite ∧ (s : Set I) ⊆ Iic b from ⟨s.finite_toSet, fun i hi ↦ hs i hi⟩

private theorem select (U : ℕ → Set (Set (Fan d))) (hu : ∀ n, Legal .compact (U n)) :
    ∃ V : ℕ → Set (Fan d), (∀ n, V n ∈ U n) ∧ ∀ K, IsCompact K → ∃ n, K ⊆ V n := by
  classical
  have aux (n : ℕ) (s : Finset I) :
      ∃ W ∈ U n, tip ∈ W ∧ ∀ i ∈ s, piece d i ⊆ W := by
    have hc : IsCompact (insert tip (⋃ i ∈ s, piece d i)) :=
      (s.finite_toSet.isCompact_biUnion fun i _ ↦ compact_piece i).insert _
    obtain ⟨W, hW, hw⟩ := (hu n).2.2.2 _ hc
    exact ⟨W, hW, hw (mem_insert _ _), fun i hi _ hx ↦
      hw (mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨i, hi, hx⟩))⟩
  choose W hw ht hp using aux
  have bound (b : I) : ∃ c : I, ∀ n s, (∀ i ∈ s, i ≤ b) → ∀ x, pt x ∉ W n s → x < c := by
    obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_iUnion fun n : ℕ ↦
      (countable_lists b).biUnion fun s _ ↦ missed_countable ((hu n).2.1 _ (hw n s)) (ht n s))
    exact ⟨c, fun n s hs x hx ↦ hc (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨s, hs, hx⟩⟩)⟩
  choose f hf using bound
  obtain ⟨a, ha, hrow, hcl⟩ := d.quiet f
  obtain ⟨e, he⟩ := (to_countable (Iio a)).exists_surjective ⟨⊥, ha.bot_lt⟩
  let g : ℕ → I := fun n ↦ (e n).val
  let s (n : ℕ) := (Finset.range (n + 1)).image g
  let V (n : ℕ) := W n (s n)
  have late (n : ℕ) (x : I) (hx : pt x ∉ V n) : x < a := by
    have hs : ∀ i ∈ s n, i < a := by
      intro i hi
      obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hi
      exact (e k).property
    have hne : (s n).Nonempty :=
      ⟨g 0, Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ _), rfl⟩⟩
    exact (hf _ n (s n) (fun _ hi ↦ Finset.le_max' _ _ hi) x hx).trans
      (hcl _ (hs _ (Finset.max'_mem _ hne)))
  have early (b : I) (hb : b < a) : ∀ᶠ n in atTop, piece d b ⊆ V n := by
    obtain ⟨k, hk⟩ := he ⟨b, hb⟩
    refine (eventually_ge_atTop k).mono fun n hn ↦ hp _ _ _ (Finset.mem_image.mpr ?_)
    exact ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), congrArg Subtype.val hk⟩
  have points (x : I) : ∀ᶠ n in atTop, pt x ∈ V n := by
    by_cases hx : x < a
    · exact (early x hx).mono fun _ h ↦ h (mem_insert_of_mem _ (mem_insert _ _))
    exact Eventually.of_forall fun n ↦ by_contra fun hn ↦ hx (late n x hn)
  refine ⟨V, fun n ↦ hw n _, fun K hk ↦ get_compact (fun n ↦ ht n _) points ?_ hk⟩
  intro b
  rcases lt_trichotomy b a with h | rfl | h
  · exact (early b h).mono fun _ hh x hx ↦ hh
      (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_image_of_mem _ hx)))
  · simp [hrow]
  filter_upwards [(eventually_all_finite (d.thin b a h)).mpr fun i _ ↦ points i] with n hn
  exact fun x hx ↦ by_contra fun hm ↦ hm (hn x ⟨hx, late n x hm⟩)

/-- One member from each compact cover suffices to cover all compact sets. -/
theorem kRothberger : Wins .compact .one .sequence (Fan d) := by
  classical
  choose! V hv hc using select (d := d)
  refine ⟨fun U n ↦ {V U n}, ?_, ?_⟩
  · intro U W n h
    rw [show U = W from funext fun i ↦ h i trivial]
  intro U hu
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hv U hu n), _, rfl⟩, fun K hk ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc U hu K hk
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

end TopologyByExample.LadderFan
