/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredSupports
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# The coloured ladder fan

The supports converge to countably many tips. The isolated points are relatively
compact, whereas each compact set lies in a finite union of converging supports,
up to finitely many points. The simultaneous choice property of the supports
gives the k-Menger property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Coloured

open CoverGames

/-- The fan associated to a system of coloured supports. -/
inductive Fan (d : Supports)
  /-- The common limit of supports of a given colour. -/
  | tip (n : ℕ)
  /-- An isolated ordinal. -/
  | pt (a : I)

open Fan

variable {d : Supports}

instance : Nontrivial (Fan d) := ⟨tip 0, tip 1, by simp⟩

instance : TopologicalSpace (Fan d) where
  IsOpen U := ∀ i, tip (d.t i) ∈ U → {a ∈ d.A i | pt a ∉ U}.Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv i h := by
    refine ((hu i h.1).union (hv i h.2)).subset fun a ha ↦ ?_
    by_cases h' : pt a ∈ U
    · exact Or.inr ⟨ha.1, fun h'' ↦ ha.2 ⟨h', h''⟩⟩
    exact Or.inl ⟨ha.1, h'⟩
  isOpen_sUnion S hs := by
    rintro i ⟨U, hU, ht⟩
    exact (hs U hU i ht).subset fun _ h ↦ ⟨h.1, fun hx ↦ h.2 (mem_sUnion_of_mem hx hU)⟩

private theorem isolated (a : I) : IsOpen ({pt a} : Set (Fan d)) :=
  fun _ h ↦ by simp at h

instance : T1Space (Fan d) where
  t1 x := by
    rw [← isOpen_compl_iff]
    cases x with
    | tip n => exact fun _ _ ↦ by simp
    | pt a => exact fun _ _ ↦ (finite_singleton a).subset fun _ h ↦ pt.inj (not_not.mp h.2)

instance : FrechetUrysohnSpace (Fan d) where
  closure_subset_seqClosure S x hx := by
    by_cases h : x ∈ S
    · exact subset_seqClosure h
    cases x with
    | pt a =>
      obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp hx _ (isolated a) rfl
      exact (h hm).elim
    | tip n =>
      have hex : ∃ i, d.t i = n ∧ {a ∈ d.A i | pt a ∈ S}.Infinite := by
        by_contra! hf
        let V := insert (tip n) {x : Fan d | x ∉ S ∧ x ∈ range pt}
        have hv : IsOpen V := by
          intro i hi
          have he : d.t i = n := by simpa [V] using hi
          exact (hf i he).subset fun a ha ↦ ⟨ha.1, by_contra fun hn ↦
            ha.2 (mem_insert_of_mem _ ⟨hn, mem_range_self a⟩)⟩
        obtain ⟨y, hy, hs⟩ := mem_closure_iff.mp hx _ hv (mem_insert _ _)
        rcases hy with rfl|h'
        · exact h hs
        exact h'.1 hs
      obtain ⟨i, rfl, hi⟩ := hex
      let e := hi.natEmbedding
      refine ⟨fun n ↦ pt (e n), fun n ↦ (e n).property.2, ?_⟩
      refine tendsto_nhds.mpr fun U hu ht ↦ ?_
      have he := (Subtype.val_injective.comp e.injective).tendsto_cofinite.eventually
        (hu i ht).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at he
      exact he.mono fun n hn ↦ by_contra fun hh ↦ hn ⟨(e n).property.1, hh⟩

private theorem uncountable_I : ¬(univ : Set I).Countable := by
  intro h
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable h
  exact lt_irrefl b (hb (mem_univ _))

private def missed (U : Set (Fan d)) : Set I := {a | pt a ∉ U}

private theorem missed_countable {U : Set (Fan d)} (hu : IsOpen U) {n : ℕ} (ht : tip n ∈ U) :
    (missed U).Countable := by
  by_contra h
  obtain ⟨i, hi, hs⟩ := d.large _ h n
  exact hs ((hu i (hi.symm ▸ ht)).subset fun _ ha ↦ ⟨ha.2, ha.1⟩)

/-- Any two tips have intersecting neighbourhoods. -/
theorem not_t2 : ¬T2Space (Fan d) := by
  intro h
  obtain ⟨U, V, hu, hv, hp, hq, hd⟩ :=
    t2_separation (show (tip 0 : Fan d) ≠ tip 1 by simp)
  apply uncountable_I
  refine ((missed_countable hu hp).union (missed_countable hv hq)).mono fun a _ ↦ ?_
  by_cases ha : pt a ∈ U
  · exact Or.inr (fun h ↦ Set.disjoint_left.mp hd ha h)
  exact Or.inl ha

/-- The first choice can leave only countably many points. -/
theorem strategicRothberger : Wins .point .one .history (Fan d) := by
  apply strategic_of_cocountable (tip 0)
  intro U hu ht
  refine ((countable_range tip).union ((missed_countable hu ht).image pt)).mono ?_
  rintro (n|a) hx
  · exact Or.inl (mem_range_self n)
  exact Or.inr ⟨a, hx, rfl⟩

private def piece (d : Supports) (i : I) : Set (Fan d) :=
  insert (tip (d.t i)) (pt '' d.A i)

private theorem compact_piece (i : I) : IsCompact (piece d i) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  have hf : (piece d i \ U j).Finite := by
    refine ((ho j i hj).image pt).subset ?_
    rintro _ ⟨(rfl|⟨a,ha,rfl⟩),hn⟩
    · exact (hn hj).elim
    exact ⟨a, ⟨ha, hn⟩, rfl⟩
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert j F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U j
  · exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_self _ _, h⟩
  obtain ⟨k, hk, hkx⟩ := mem_iUnion₂.mp (hF ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨k, Finset.mem_insert_of_mem hk, hkx⟩

private theorem closed_piece (i : I) : IsClosed (piece d i) := by
  rw [← isOpen_compl_iff]
  intro j hj
  have hne : j ≠ i := by rintro rfl; exact hj (mem_insert _ _)
  refine (d.almost j i hne).subset ?_
  rintro a ⟨ha, hn⟩
  exact ⟨ha, by simpa [piece] using hn⟩

private theorem bound_tips {K : Set (Fan d)} (hk : IsCompact K) :
    ∃ N, ∀ n, tip n ∈ K → n ≤ N := by
  have hc : IsClosed (range tip : Set (Fan d)) :=
    isOpen_compl_iff.mp fun i hi ↦ (hi (mem_range_self (d.t i))).elim
  have hd : IsDiscrete (K ∩ range tip) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨hp, n, rfl⟩
    let V : Set (Fan d) := insert (tip n) (range pt)
    have hv : IsOpen V := fun i _ ↦ by simp [V]
    refine ⟨V, hv, ?_⟩
    ext x
    rcases x with k|a
    · by_cases h : k = n
      · subst k; simp [V, hp]
      simp [V, h]
    simp [V]
  have hf := (hk.inter_right hc).finite hd
  obtain ⟨N, hN⟩ := (hf.preimage (show Function.Injective tip from
    fun _ _ he ↦ tip.inj he).injOn).bddAbove
  exact ⟨N, fun n hn ↦ hN ⟨hn, mem_range_self _⟩⟩

private theorem high_finite {K : Set (Fan d)} (hk : IsCompact K) {i : I}
    (hi : tip (d.t i) ∉ K) : ({a | pt a ∈ K} ∩ d.A i).Finite := by
  have hd : IsDiscrete (K ∩ piece d i) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨hp, h|⟨a,ha,rfl⟩⟩
    · exact (hi (h ▸ hp)).elim
    exact ⟨_, isolated a, inter_eq_left.mpr
      (singleton_subset_iff.mpr ⟨hp, mem_insert_of_mem _ ⟨a,ha,rfl⟩⟩)⟩
  have hf := (hk.inter_right (closed_piece i)).finite hd
  refine (hf.preimage (show Function.Injective pt from fun _ _ he ↦ pt.inj he).injOn).subset ?_
  exact fun a ha ↦ ⟨ha.1, mem_insert_of_mem _ ⟨a, ha.2, rfl⟩⟩

private theorem countable_trace {K : Set (Fan d)} (hk : IsCompact K) :
    {a | pt a ∈ K}.Countable := by
  by_contra h
  obtain ⟨N, hN⟩ := bound_tips hk
  obtain ⟨i, hi, hs⟩ := d.large _ h (N + 1)
  exact hs (high_finite hk (fun ht ↦ (Nat.not_succ_le_self N) (hi.ge.trans (hN _ ht))))

/-- A countable family of compact sets cannot cover the isolated ordinals. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace (Fan d) := by
  rintro ⟨⟨K, hk, he⟩⟩
  apply uncountable_I
  refine (countable_iUnion fun n ↦ countable_trace (hk n)).mono fun a _ ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (show pt a ∈ ⋃ n, K n by rw [he]; trivial)
  exact mem_iUnion.mpr ⟨n, hn⟩


/-- Finitely many of the assigned neighbourhoods cover the isolated ordinals. -/
private theorem relative (U : Fan d → Set (Fan d)) (ho : ∀ x, IsOpen (U x))
    (hm : ∀ x, x ∈ U x) :
    ∃ D : Finset (Fan d), ∀ a, ∃ x ∈ D, pt a ∈ U x := by
  classical
  have hc : (U (tip 0))ᶜ.Countable := by
    refine ((countable_range tip).union
      ((missed_countable (ho _) (hm (tip 0))).image pt)).mono ?_
    rintro (n|a) hx
    · exact Or.inl (mem_range_self n)
    exact Or.inr ⟨a, hx, rfl⟩
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hc
  by_contra! h
  let D (n : ℕ) := insert (tip 0) ((Finset.range n).image e)
  choose f hf using fun n ↦ h (D n)
  have avoid (x : Fan d) : ∃ y, x ∈ U y ∧ ∀ᶠ n in atTop, pt (f n) ∉ U y := by
    by_cases hx : x ∈ U (tip 0)
    · exact ⟨_, hx, Eventually.of_forall fun n ↦ hf n _ (Finset.mem_insert_self ..)⟩
    obtain ⟨j, hj⟩ := he hx
    refine ⟨x, hm x, ?_⟩
    filter_upwards [eventually_gt_atTop j] with n hn
    exact hf n x (Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨j,
      Finset.mem_range.mpr hn, hj⟩))
  have thin (i : I) : (range f ∩ d.A i).Finite := by
    obtain ⟨x, hx, he⟩ := avoid (tip (d.t i))
    obtain ⟨N, hN⟩ := eventually_atTop.mp he
    refine (((finite_Iio N).image f).union (ho x i hx)).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    rcases lt_or_ge n N with hlt|hge
    · exact Or.inl ⟨n, hlt, rfl⟩
    exact Or.inr ⟨hn, hN n hge⟩
  obtain ⟨F, hF⟩ := d.bounded (range f) (countable_range f) 0 (fun i _ ↦ thin i)
  have hfin : (range f).Finite := by
    refine (hF.union (F.finite_toSet.biUnion fun i _ ↦ thin i)).subset fun a ha ↦ ?_
    by_cases hi : a ∈ ⋃ i ∈ F, d.A i
    · obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp hi
      exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, ha, hai⟩)
    exact Or.inl ⟨ha, hi⟩
  have ne (a : I) : ∀ᶠ n in atTop, f n ≠ a := by
    obtain ⟨x, hx, he⟩ := avoid (pt a)
    exact he.mono fun n hn heq ↦ hn (heq.symm ▸ hx)
  obtain ⟨n, hn⟩ := ((eventually_all_finite hfin).mpr fun a _ ↦ ne a).exists
  exact hn _ (mem_range_self n) rfl

/-- All isolated points together with any one tip are relatively compact. -/
theorem sigmaRelative : SigmaRelative (Fan d) := by
  classical
  refine ⟨fun n ↦ insert (tip n) (range pt), ?_, ?_⟩
  · apply eq_univ_of_forall
    rintro (n|a)
    · exact mem_iUnion.mpr ⟨n, mem_insert _ _⟩
    exact mem_iUnion.mpr ⟨0, mem_insert_of_mem _ (mem_range_self a)⟩
  intro n V hv
  choose W hw hm using fun x : Fan d ↦ hv.2.2.2 {x} ⟨x, rfl⟩
  obtain ⟨D, hD⟩ := relative W (fun x ↦ hv.2.1 _ (hw x)) (fun x ↦ hm x rfl)
  let E := insert (tip n) D
  refine ⟨W '' (E : Set (Fan d)), image_subset_iff.mpr (fun x _ ↦ hw x),
    E.finite_toSet.image W, ?_⟩
  rintro _ (rfl|⟨a,rfl⟩)
  · exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ (Finset.mem_insert_self _ _), hm _ rfl⟩
  obtain ⟨x, hx, ha⟩ := hD a
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ (Finset.mem_insert_of_mem hx), ha⟩

/-- The ordinary finite selection game admits a Markov strategy. -/
theorem markovMenger : Wins .point .fin .current (Fan d) :=
  @markov_of_sigmaRelative _ _ sigmaRelative

/-- Finitely many members suffice for a fixed compact set together with up to
a prescribed number of further isolated points. -/
private theorem finite_choices {U : Set (Set (Fan d))} (hu : Legal .compact U)
    (m : ℕ) (K : Set (Fan d)) (hk : IsCompact K) :
    ∃ V : Set (Set (Fan d)), V ⊆ U ∧ V.Finite ∧ (∀ v ∈ V, K ⊆ v) ∧
      ∀ B : Finset I, B.card ≤ m → ∃ v ∈ V, ∀ a ∈ B, pt a ∈ v := by
  classical
  induction m generalizing K with
  | zero =>
    obtain ⟨u, hv, hs⟩ := hu.2.2.2 K hk
    refine ⟨{u}, singleton_subset_iff.mpr hv, finite_singleton _, by simpa, ?_⟩
    intro B hb
    rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hb)]
    exact ⟨u, rfl, by simp⟩
  | succ m ih =>
    choose V hv hf hsub hB using fun x : Fan d ↦ ih (insert x K) (hk.insert x)
    let W (x : Fan d) := ⋂ v ∈ V x, v
    have openW (x : Fan d) : IsOpen (W x) :=
      (hf x).isOpen_biInter fun v h ↦ hu.2.1 v (hv x h)
    have memW (x : Fan d) : x ∈ W x :=
      mem_iInter₂.mpr fun v h ↦ hsub x v h (mem_insert _ _)
    obtain ⟨D, hD⟩ := relative W openW memW
    let E := insert (tip 0) D
    refine ⟨⋃ x ∈ (E : Set (Fan d)), V x, iUnion₂_subset (fun x _ ↦ hv x),
      E.finite_toSet.biUnion (fun x _ ↦ hf x), ?_, ?_⟩
    · intro v h
      obtain ⟨x, _, hx⟩ := mem_iUnion₂.mp h
      exact fun y hy ↦ hsub x v hx (mem_insert_of_mem _ hy)
    intro B hb
    rcases B.eq_empty_or_nonempty with rfl|⟨a,ha⟩
    · obtain ⟨v, h, h'⟩ := hB (tip 0) ∅ (by simp)
      exact ⟨v, mem_iUnion₂.mpr ⟨_, Finset.mem_insert_self _ _, h⟩, h'⟩
    obtain ⟨x, hx, hax⟩ := hD a
    obtain ⟨v, h, h'⟩ := hB x (B.erase a) (by rw [Finset.card_erase_of_mem ha]; omega)
    refine ⟨v, mem_iUnion₂.mpr ⟨x, Finset.mem_insert_of_mem hx, h⟩, fun b hb ↦ ?_⟩
    by_cases he : b = a
    · subst b
      exact mem_iInter₂.mp hax v h
    exact h' b (Finset.mem_erase.mpr ⟨he, hb⟩)


private def exceptions (m : ℕ) (U : Set (Set (Fan d))) : Set (Set I) :=
  missed '' {u ∈ U | ∀ n ≤ m, tip n ∈ u}

private theorem finite_options {U : Set (Set (Fan d))} (hu : Legal .compact U)
    (m : ℕ) (F : Finset I) :
    ∃ v : Options, (↑v : Set (Set I)) ⊆ exceptions m U ∧
      ∀ B : Finset I, B.card ≤ m → Avoid v ((⋃ i ∈ F, d.A i) ∪ ↑B) := by
  classical
  let K : Set (Fan d) := tip '' Iic m ∪ ⋃ i ∈ F, piece d i
  have hk : IsCompact K := ((finite_Iic m).image tip).isCompact.union
    (F.finite_toSet.isCompact_biUnion fun i _ ↦ compact_piece i)
  obtain ⟨V, hv, hf, hs, hc⟩ := finite_choices hu m K hk
  have he := hf.image missed
  refine ⟨he.toFinset, ?_, ?_⟩
  · rw [Set.Finite.coe_toFinset]
    apply image_mono
    exact fun u h ↦ ⟨hv h, fun n hn ↦ hs u h (Or.inl (mem_image_of_mem tip hn))⟩
  intro B hb
  obtain ⟨u, h, hp⟩ := hc B hb
  refine ⟨missed u, he.mem_toFinset.mpr (mem_image_of_mem _ h), Set.disjoint_left.mpr ?_⟩
  rintro a (ha|ha) hm
  · obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp ha
    apply hm
    apply hs u h
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hi,
      mem_insert_of_mem _ (mem_image_of_mem _ hai)⟩)
  exact hm (hp a ha)

variable {d : System}

private theorem select (U : ℕ → Set (Set (Fan d.toSupports))) (hu : ∀ m, Legal .compact (U m)) :
    ∃ V : ℕ → Set (Set (Fan d.toSupports)), (∀ m, V m ⊆ U m ∧ (V m).Finite) ∧
      ∀ K, IsCompact K → ∃ m, ∃ u ∈ V m, K ⊆ u := by
  classical
  have small (m : ℕ) : ∀ s ∈ exceptions m (U m), s.Countable := by
    rintro _ ⟨u, ⟨h, ht⟩, rfl⟩
    exact missed_countable ((hu m).2.1 _ h) (ht 0 (Nat.zero_le _))
  obtain ⟨S, hs, hg⟩ := d.choose (fun m ↦ exceptions m (U m)) small
    (fun m ↦ finite_options (hu m) m)
  choose! W hw he using fun m s (h : s ∈ S m) ↦
    (show ∃ u ∈ {u ∈ U m | ∀ n ≤ m, tip n ∈ u}, missed u = s from hs m h)
  refine ⟨fun m ↦ W m '' (S m : Set (Set I)), fun m ↦ ⟨?_, (S m).finite_toSet.image _⟩, ?_⟩
  · exact image_subset_iff.mpr (fun s h ↦ (hw m s h).1)
  intro K hk
  obtain ⟨N, hN⟩ := bound_tips hk
  obtain ⟨F, hF⟩ := d.bounded _ (countable_trace hk) N
    (fun i hi ↦ high_finite hk (fun ht ↦ hi.not_ge (hN _ ht)))
  have hsub : (↑(F.image d.A) : Set (Set I)) ⊆ range d.A := by
    intro s hs
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hs
    exact mem_range_self _
  obtain ⟨m, hm, hB⟩ := hg _ hsub hF.toFinset.card N
  obtain ⟨s, hs', hd⟩ := hB hF.toFinset le_rfl
  refine ⟨m, W m s, mem_image_of_mem _ hs', ?_⟩
  rintro (n|a) h
  · exact (hw m s hs').2 n ((hN n h).trans hm)
  by_contra hn
  have ha : a ∈ s := he m s hs' ▸ (show a ∈ missed (W m s) from hn)
  refine Set.disjoint_left.mp hd ?_ ha
  by_cases hi : a ∈ ⋃ i ∈ F, d.A i
  · obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp hi
    exact Or.inl (mem_sUnion.mpr ⟨_, Finset.mem_image.mpr ⟨i, hi, rfl⟩, hai⟩)
  exact Or.inr (hF.mem_toFinset.mpr ⟨h, hi⟩)

/-- Finite selections from a sequence of compact covers together cover every
compact subset in a single member. -/
theorem kMenger : Wins .compact .fin .sequence (Fan d.toSupports) := by
  classical
  choose! V hv hc using select (d := d)
  refine ⟨V, ?_, ?_⟩
  · intro U W n h
    rw [show U = W from funext fun i ↦ h i trivial]
  intro U hu
  refine ⟨hv U hu, ?_⟩
  intro K hk
  obtain ⟨m, v, h, hs⟩ := hc U hu K hk
  exact ⟨v, mem_iUnion.mpr ⟨m, h⟩, hs⟩

end TopologyByExample.Coloured
