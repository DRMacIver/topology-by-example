/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A compact space with one point of uncountable character which is not Japanese

Let `L s`, for `s : ℕ → ℕ`, be almost disjoint infinite subsets of `ℕ`. The space `Y` consists of
isolated points `(n, k)`, of the limits `a n` of the columns, and of points `b s` whose
neighbourhoods contain, for almost all `n ∈ L s`, the point `a n` with the part of the `n`-th
column above `s n`. It is locally compact, first countable and not `σ`-compact. In its one-point
compactification the point at infinity has no closure-preserving local base of open sets: such a
base would give a function `s` for which the points `(n, s n)`, `n ∈ L s`, lie in a compact subset
of `Y`, although they have no accumulation point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Japanese

/-- The members of an almost disjoint family. -/
@[expose] def branch (s : ℕ → ℕ) : Set ℕ :=
  range fun n : ℕ => Encodable.encode ((List.range n).map s)

private theorem encode_injective (s : ℕ → ℕ) :
    Function.Injective fun n : ℕ => Encodable.encode ((List.range n).map s) := fun m n h => by
  have := congrArg List.length (Encodable.encode_injective h)
  simpa using this

theorem infinite_branch (s : ℕ → ℕ) : (branch s).Infinite :=
  infinite_range_of_injective (encode_injective s)

theorem finite_inter {s t : ℕ → ℕ} (h : s ≠ t) : (branch s ∩ branch t).Finite := by
  obtain ⟨m, hm⟩ := Function.ne_iff.1 h
  refine ((finite_Iic m).image fun n : ℕ => Encodable.encode ((List.range n).map s)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, k, hk⟩
  refine ⟨n, mem_Iic.2 (not_lt.1 fun hmn => hm ?_), rfl⟩
  have h1 := Encodable.encode_injective hk
  have h2 : k = n := by simpa using congrArg List.length h1
  subst h2
  exact (List.map_inj_left.1 h1 m (List.mem_range.2 hmn)).symm

/-- The points: `iso (n, k)`, `a n` and `b s`. -/
inductive Pt : Type
  /-- The isolated points. -/
  | iso (n k : ℕ) : Pt
  /-- The limits of the columns. -/
  | a (n : ℕ) : Pt
  /-- The points of an uncountable closed discrete set. -/
  | b (s : ℕ → ℕ) : Pt

open Pt

/-- The part of a column from `m` on, with its limit. -/
@[expose] def col (n m : ℕ) : Set Pt := {x | x = a n ∨ ∃ k, m ≤ k ∧ x = iso n k}

/-- A neighbourhood of `b s`. -/
@[expose] def nb (s : ℕ → ℕ) (m : ℕ) : Set Pt :=
  {x | x = b s ∨ ∃ n ∈ branch s, m ≤ n ∧ x ∈ col n (s n + 1)}

theorem col_anti (n : ℕ) {l m : ℕ} (h : l ≤ m) : col n m ⊆ col n l := by
  rintro _ (rfl | ⟨k, hk, rfl⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨k, h.trans hk, rfl⟩

theorem nb_anti (s : ℕ → ℕ) {l m : ℕ} (h : l ≤ m) : nb s m ⊆ nb s l := by
  rintro x (rfl | ⟨n, hn, hmn, hx⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨n, hn, h.trans hmn, hx⟩

instance : TopologicalSpace Pt where
  IsOpen U := (∀ n, a n ∈ U → ∃ m, col n m ⊆ U) ∧ ∀ s, b s ∈ U → ∃ m, nb s m ⊆ U
  isOpen_univ := ⟨fun _ _ => ⟨0, subset_univ _⟩, fun _ _ => ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n hn => ?_, fun s hs => ?_⟩
    · obtain ⟨l, h1⟩ := hU.1 n hn.1
      obtain ⟨m, h2⟩ := hV.1 n hn.2
      exact ⟨max l m, subset_inter ((col_anti n (le_max_left _ _)).trans h1)
        ((col_anti n (le_max_right _ _)).trans h2)⟩
    · obtain ⟨l, h1⟩ := hU.2 s hs.1
      obtain ⟨m, h2⟩ := hV.2 s hs.2
      exact ⟨max l m, subset_inter ((nb_anti s (le_max_left _ _)).trans h1)
        ((nb_anti s (le_max_right _ _)).trans h2)⟩
  isOpen_sUnion 𝒰 h𝒰 := by
    refine ⟨fun n hn => ?_, fun s hs => ?_⟩
    · obtain ⟨U, hU, hnU⟩ := hn
      obtain ⟨m, h⟩ := (h𝒰 U hU).1 n hnU
      exact ⟨m, h.trans (subset_sUnion_of_mem hU)⟩
    · obtain ⟨U, hU, hsU⟩ := hs
      obtain ⟨m, h⟩ := (h𝒰 U hU).2 s hsU
      exact ⟨m, h.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iso (n k : ℕ) : IsOpen ({iso n k} : Set Pt) :=
  ⟨fun _ h => (Pt.noConfusion h), fun _ h => (Pt.noConfusion h)⟩

theorem mem_col (n m : ℕ) : a n ∈ col n m := Or.inl rfl

theorem mem_nb (s : ℕ → ℕ) (m : ℕ) : b s ∈ nb s m := Or.inl rfl

theorem a_mem_col {i n m : ℕ} : a i ∈ col n m ↔ i = n := by
  refine ⟨fun h => ?_, fun h => h ▸ mem_col i m⟩
  rcases h with h | ⟨k, -, h⟩
  · exact Pt.a.inj h
  · exact Pt.noConfusion h

theorem iso_mem_col {i k n m : ℕ} : iso i k ∈ col n m ↔ i = n ∧ m ≤ k := by
  refine ⟨fun h => ?_, fun h => Or.inr ⟨k, h.2, h.1 ▸ rfl⟩⟩
  rcases h with h | ⟨l, hl, h⟩
  · exact Pt.noConfusion h
  · obtain ⟨rfl, rfl⟩ := Pt.iso.inj h
    exact ⟨rfl, hl⟩

theorem b_notMem_col {s : ℕ → ℕ} {n m : ℕ} : b s ∉ col n m := by
  rintro (h | ⟨l, -, h⟩) <;> exact Pt.noConfusion h

theorem b_mem_nb {s t : ℕ → ℕ} {m : ℕ} : b t ∈ nb s m ↔ t = s := by
  refine ⟨fun h => ?_, fun h => h ▸ mem_nb t m⟩
  rcases h with h | ⟨n, -, -, h⟩
  · exact Pt.b.inj h
  · exact absurd h b_notMem_col

theorem a_mem_nb {s : ℕ → ℕ} {n m : ℕ} : a n ∈ nb s m ↔ n ∈ branch s ∧ m ≤ n := by
  refine ⟨fun h => ?_, fun h => Or.inr ⟨n, h.1, h.2, mem_col _ _⟩⟩
  rcases h with h | ⟨i, hi, hm, h⟩
  · exact Pt.noConfusion h
  · obtain rfl := a_mem_col.1 h
    exact ⟨hi, hm⟩

theorem iso_mem_nb {s : ℕ → ℕ} {n k m : ℕ} :
    iso n k ∈ nb s m ↔ n ∈ branch s ∧ m ≤ n ∧ s n < k := by
  refine ⟨fun h => ?_, fun h => Or.inr ⟨n, h.1, h.2.1, iso_mem_col.2 ⟨rfl, h.2.2⟩⟩⟩
  rcases h with h | ⟨i, hi, hm, h⟩
  · exact Pt.noConfusion h
  · obtain ⟨rfl, h2⟩ := iso_mem_col.1 h
    exact ⟨hi, hm, h2⟩

theorem isOpen_col (n m : ℕ) : IsOpen (col n m) := by
  refine ⟨fun i hi => ?_, fun s hs => absurd hs b_notMem_col⟩
  obtain rfl := a_mem_col.1 hi
  exact ⟨m, Subset.rfl⟩

theorem isOpen_nb (s : ℕ → ℕ) (m : ℕ) : IsOpen (nb s m) := by
  refine ⟨fun n hn => ?_, fun t ht => ?_⟩
  · obtain ⟨h1, h2⟩ := a_mem_nb.1 hn
    exact ⟨s n + 1, fun x hx => Or.inr ⟨n, h1, h2, hx⟩⟩
  · obtain rfl := b_mem_nb.1 ht
    exact ⟨m, Subset.rfl⟩

/-- A criterion for compactness: the complement of each neighbourhood of one point lies in a compact
subset. -/
private theorem isCompact_of_point {X : Type*} [TopologicalSpace X] {K : Set X} {x : X}
    (hx : x ∈ K) (h : ∀ U, IsOpen U → x ∈ U → ∃ C ⊆ K, IsCompact C ∧ K \ U ⊆ C) : IsCompact K := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov => ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hx)
  obtain ⟨C, hCK, hC, hKC⟩ := h (U i) (hU i) hi
  obtain ⟨F, hF⟩ := hC.elim_finite_subcover U hU (hCK.trans hcov)
  refine ⟨insert i F, fun y hy => ?_⟩
  rw [Finset.set_biUnion_insert]
  by_cases hyi : y ∈ U i
  · exact Or.inl hyi
  · exact Or.inr (hF (hKC ⟨hy, hyi⟩))

theorem isCompact_col (n m : ℕ) : IsCompact (col n m) := by
  refine isCompact_of_point (mem_col n m) fun U hU hn => ?_
  obtain ⟨l, hl⟩ := hU.1 n hn
  have hfin : (iso n '' (Iio l) ∩ col n m).Finite := ((finite_Iio l).image _).inter_of_left _
  refine ⟨_, inter_subset_right, hfin.isCompact, ?_⟩
  rintro _ ⟨rfl | ⟨k, hk, rfl⟩, hx⟩
  · exact absurd hn hx
  · refine ⟨⟨k, not_le.1 fun hlk => hx (hl (iso_mem_col.2 ⟨rfl, hlk⟩)), rfl⟩, ?_⟩
    exact iso_mem_col.2 ⟨rfl, hk⟩

theorem isCompact_nb (s : ℕ → ℕ) (m : ℕ) : IsCompact (nb s m) := by
  refine isCompact_of_point (mem_nb s m) fun U hU hs => ?_
  obtain ⟨l, hl⟩ := hU.2 s hs
  have hfin : {n | n ∈ branch s ∧ m ≤ n ∧ n < l}.Finite := (finite_Iio l).subset fun n h => h.2.2
  refine ⟨⋃ n ∈ {n | n ∈ branch s ∧ m ≤ n ∧ n < l}, col n (s n + 1), ?_,
    hfin.isCompact_biUnion fun n _ => isCompact_col _ _, ?_⟩
  · exact iUnion₂_subset fun n hn x hx => Or.inr ⟨n, hn.1, hn.2.1, hx⟩
  · rintro x ⟨rfl | ⟨n, hn, hmn, hx⟩, hxU⟩
    · exact absurd hs hxU
    · refine mem_iUnion₂.2 ⟨n, ⟨hn, hmn, not_le.1 fun hln => hxU (hl ?_)⟩, hx⟩
      exact Or.inr ⟨n, hn, hln, hx⟩

instance : WeaklyLocallyCompactSpace Pt := by
  refine ⟨fun x => ?_⟩
  cases x with
  | iso n k => exact ⟨_, isCompact_singleton, (isOpen_iso n k).mem_nhds rfl⟩
  | a n => exact ⟨_, isCompact_col n 0, (isOpen_col n 0).mem_nhds (mem_col n 0)⟩
  | b s => exact ⟨_, isCompact_nb s 0, (isOpen_nb s 0).mem_nhds (mem_nb s 0)⟩

theorem isOpen_compl_iso (n k : ℕ) : IsOpen ({iso n k}ᶜ : Set Pt) := by
  refine ⟨fun i _ => ⟨k + 1, fun x hx h => ?_⟩, fun s _ => ⟨n + 1, fun x hx h => ?_⟩⟩
  · obtain rfl : x = iso n k := h
    have := (iso_mem_col.1 hx).2
    omega
  · obtain rfl : x = iso n k := h
    have := (iso_mem_nb.1 hx).2.1
    omega

instance : T2Space Pt := by
  let P : Pt → Pt → Prop := fun x y =>
    ∃ u v : Set Pt, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v
  have hsymm : ∀ x y, P x y → P y x := fun x y ⟨u, v, hu, hv, hx, hy, hd⟩ =>
    ⟨v, u, hv, hu, hy, hx, hd.symm⟩
  have hiso : ∀ n k y, iso n k ≠ y → P (iso n k) y := fun n k y h =>
    ⟨_, _, isOpen_iso n k, isOpen_compl_iso n k, rfl, h.symm, disjoint_compl_right⟩
  have hab : ∀ n s, P (a n) (b s) := fun n s => by
    refine ⟨_, _, isOpen_col n 0, isOpen_nb s (n + 1), mem_col _ _, mem_nb _ _,
      disjoint_left.2 fun x hx hy => ?_⟩
    rcases x with ⟨i, k⟩ | i | t
    · have h1 := (iso_mem_col.1 hx).1
      have h2 := (iso_mem_nb.1 hy).2.1
      omega
    · have h1 := a_mem_col.1 hx
      have h2 := (a_mem_nb.1 hy).2
      omega
    · exact b_notMem_col hx
  refine ⟨fun x y hxy => ?_⟩
  change P x y
  cases x with
  | iso n k => exact hiso n k y hxy
  | a n =>
    cases y with
    | iso i k => exact hsymm _ _ (hiso i k _ hxy.symm)
    | a i =>
      refine ⟨_, _, isOpen_col n 0, isOpen_col i 0, mem_col _ _, mem_col _ _,
        disjoint_left.2 fun x hx hy => hxy ?_⟩
      rcases x with ⟨j, k⟩ | j | t
      · rw [← (iso_mem_col.1 hx).1, ← (iso_mem_col.1 hy).1]
      · rw [← a_mem_col.1 hx, ← a_mem_col.1 hy]
      · exact absurd hx b_notMem_col
    | b s => exact hab n s
  | b s =>
    cases y with
    | iso i k => exact hsymm _ _ (hiso i k _ hxy.symm)
    | a i => exact hsymm _ _ (hab i s)
    | b t =>
      have hst : s ≠ t := fun h => hxy (congrArg b h)
      obtain ⟨m, hm⟩ := (finite_inter hst).bddAbove
      refine ⟨_, _, isOpen_nb s (m + 1), isOpen_nb t (m + 1), mem_nb _ _, mem_nb _ _,
        disjoint_left.2 fun x hx hy => ?_⟩
      rcases x with ⟨j, k⟩ | j | r
      · have h1 := iso_mem_nb.1 hx
        have := hm ⟨h1.1, (iso_mem_nb.1 hy).1⟩
        omega
      · have h1 := a_mem_nb.1 hx
        have := hm ⟨h1.1, (a_mem_nb.1 hy).1⟩
        omega
      · exact hst ((b_mem_nb.1 hx).symm.trans (b_mem_nb.1 hy))

instance : FirstCountableTopology Pt := by
  refine ⟨fun x => ?_⟩
  cases x with
  | iso n k =>
    have : 𝓝 (iso n k) = pure (iso n k) := (isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_iso n k)
    rw [this]
    infer_instance
  | a n =>
    have : (𝓝 (a n)).HasBasis (fun _ : ℕ => True) (col n) := by
      refine ⟨fun U => ⟨fun hU => ?_, fun ⟨m, _, hm⟩ =>
        mem_of_superset ((isOpen_col n m).mem_nhds (mem_col n m)) hm⟩⟩
      obtain ⟨V, hVU, hV, hn⟩ := mem_nhds_iff.1 hU
      obtain ⟨m, hm⟩ := hV.1 n hn
      exact ⟨m, trivial, hm.trans hVU⟩
    exact this.isCountablyGenerated
  | b s =>
    have : (𝓝 (b s)).HasBasis (fun _ : ℕ => True) (nb s) := by
      refine ⟨fun U => ⟨fun hU => ?_, fun ⟨m, _, hm⟩ =>
        mem_of_superset ((isOpen_nb s m).mem_nhds (mem_nb s m)) hm⟩⟩
      obtain ⟨V, hVU, hV, hs⟩ := mem_nhds_iff.1 hU
      obtain ⟨m, hm⟩ := hV.2 s hs
      exact ⟨m, trivial, hm.trans hVU⟩
    exact this.isCountablyGenerated

private theorem finite_inter_of_isCompact {K S : Set Pt} (hK : IsCompact K)
    (hS : ∀ x, ∃ O, IsOpen O ∧ x ∈ O ∧ (O ∩ S).Finite) : (K ∩ S).Finite := by
  choose O hO hxO hfin using hS
  obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover O fun x _ => (hO x).mem_nhds (hxO x)
  refine (t.finite_toSet.biUnion fun x _ => hfin x).subset fun y hy => ?_
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (ht hy.1)
  exact mem_iUnion₂.2 ⟨x, hx, hyx, hy.2⟩

theorem finite_of_isCompact {K : Set Pt} (hK : IsCompact K) : {s | b s ∈ K}.Finite := by
  have h := finite_inter_of_isCompact hK (S := range b) fun x => by
    cases x with
    | iso n k => exact ⟨_, isOpen_iso n k, rfl, (finite_singleton _).inter_of_left _⟩
    | a n =>
      refine ⟨_, isOpen_col n 0, mem_col _ _, finite_empty.subset ?_⟩
      rintro _ ⟨h, s, rfl⟩
      exact b_notMem_col h
    | b s =>
      refine ⟨_, isOpen_nb s 0, mem_nb _ _, (finite_singleton (b s)).subset ?_⟩
      rintro _ ⟨h, t, rfl⟩
      exact congrArg b (b_mem_nb.1 h)
  exact (h.preimage (f := b) fun s _ t _ h => Pt.b.inj h).subset fun s hs => ⟨hs, s, rfl⟩

theorem not_isCountablyGenerated : ¬ (𝓝 (OnePoint.infty : OnePoint Pt)).IsCountablyGenerated := by
  intro h
  have h1 : (coclosedCompact Pt).IsCountablyGenerated := by
    rw [← OnePoint.comap_coe_nhds_infty]
    infer_instance
  obtain ⟨U, hU⟩ := (coclosedCompact Pt).exists_antitone_basis
  have h2 : ∀ n, {s | b s ∉ U n}.Finite := fun n => by
    obtain ⟨K, ⟨-, hK⟩, hKU⟩ :=
      hasBasis_coclosedCompact.mem_iff.1 (hU.toHasBasis.mem_of_mem (i := n) trivial)
    exact (finite_of_isCompact hK).subset fun s hs => not_not.1 fun h => hs (hKU h)
  have h3 : (Set.univ : Set (ℕ → ℕ)).Countable := by
    refine (countable_iUnion fun n => (h2 n).countable).mono fun s _ => ?_
    obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1
      ((isCompact_singleton (x := b s)).compl_mem_coclosedCompact_of_isClosed isClosed_singleton)
    exact mem_iUnion.2 ⟨n, fun h => hn h rfl⟩
  have h4 : Countable (ℕ → Bool) := by
    have := countable_univ_iff.1 h3
    exact Function.Injective.countable (f := fun (f : ℕ → Bool) n => (f n).toNat) fun f g h =>
      funext fun n => by
        have h' : (f n).toNat = (g n).toNat := congrFun h n
        cases h1 : f n <;> cases h2 : g n <;> simp [h1, h2] at h' ⊢
  have h5 := Cardinal.mk_le_aleph0_iff.2 h4
  rw [Cardinal.mk_arrow] at h5
  simp only [mk_nat, mk_bool, lift_ofNat, lift_aleph0, two_power_aleph0] at h5
  exact h5.not_gt aleph0_lt_continuum

theorem not_isJapaneseSpace : ¬ QagtPartQ2.IsJapaneseSpace (OnePoint Pt) := by
  intro h
  obtain ⟨ι, B, hcp, hB, hbase⟩ := h OnePoint.infty
  -- the members that stay away from `a n` stay away from most of the column
  have h1 : ∀ n, ∃ m, ∀ i, ((a n : Pt) : OnePoint Pt) ∉ closure (B i) → ∀ k, m ≤ k →
      ((iso n k : Pt) : OnePoint Pt) ∉ B i := by
    intro n
    let J : Set ι := {i | ((a n : Pt) : OnePoint Pt) ∉ closure (B i)}
    have hn : ((a n : Pt) : OnePoint Pt) ∉ closure (⋃ i ∈ J, B i) := by
      rw [hcp J]
      intro h
      obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
      exact hi h
    have hO : IsOpen ((↑) ⁻¹' (closure (⋃ i ∈ J, B i))ᶜ : Set Pt) :=
      isClosed_closure.isOpen_compl.preimage OnePoint.continuous_coe
    obtain ⟨m, hm⟩ := hO.1 n hn
    refine ⟨m, fun i hi k hk hki => hm (iso_mem_col.2 ⟨rfl, hk⟩) ?_⟩
    exact subset_closure (mem_iUnion₂.2 ⟨i, hi, hki⟩)
  choose s hs using h1
  have hN : IsOpen ((↑) '' nb s 0 : Set (OnePoint Pt))ᶜ :=
    OnePoint.isOpen_compl_image_coe.2 ⟨(isCompact_nb s 0).isClosed, isCompact_nb s 0⟩
  obtain ⟨i, hi⟩ := hbase _ hN OnePoint.infty_notMem_image_coe
  have hK := (OnePoint.isOpen_iff_of_mem' (hB i).2).1 (hB i).1 |>.1
  have hfin := finite_inter_of_isCompact hK (S := (fun n => iso n (s n)) '' branch s) fun x => by
    cases x with
    | iso n k => exact ⟨_, isOpen_iso n k, rfl, (finite_singleton _).inter_of_left _⟩
    | a n =>
      refine ⟨_, isOpen_col n 0, mem_col _ _, (finite_singleton (iso n (s n))).subset ?_⟩
      rintro _ ⟨h, i, -, rfl⟩
      rw [(iso_mem_col.1 h).1]
      rfl
    | b t =>
      by_cases hst : s = t
      · refine ⟨_, isOpen_nb t 0, mem_nb _ _, finite_empty.subset ?_⟩
        rintro _ ⟨h, i, -, rfl⟩
        have := (iso_mem_nb.1 h).2.2
        rw [hst] at this
        exact lt_irrefl _ this
      · refine ⟨_, isOpen_nb t 0, mem_nb _ _,
          ((finite_inter hst).image fun n => iso n (s n)).subset ?_⟩
        rintro _ ⟨h, i, hi, rfl⟩
        exact ⟨i, ⟨hi, (iso_mem_nb.1 h).1⟩, rfl⟩
  have hinj : Function.Injective fun n => iso n (s n) := fun m n h => (Pt.iso.inj h).1
  refine ((infinite_branch s).image hinj.injOn) (hfin.subset fun x hx => ⟨?_, hx⟩)
  obtain ⟨n, hn, rfl⟩ := hx
  refine hs n i (fun h => ?_) (s n) le_rfl
  have hopen : IsOpen ((↑) '' nb s 0 : Set (OnePoint Pt)) :=
    OnePoint.isOpen_image_coe.2 (isOpen_nb s 0)
  obtain ⟨y, hy, hyi⟩ := mem_closure_iff.1 h _ hopen
    (mem_image_of_mem _ (a_mem_nb.2 ⟨hn, Nat.zero_le n⟩))
  exact hi hyi hy

/-- A compact space with a unique point of uncountable character need not be Japanese. -/
theorem op3046 : ¬ QagtPartQ2.TkachukCompactUniqueUncountableCharIsJapanese := by
  intro h
  refine not_isJapaneseSpace (h (OnePoint Pt) inferInstance inferInstance
    ⟨OnePoint.infty, ?_, fun x hx => ?_⟩)
  · change ℵ₀ < _
    rw [← not_le, Solutions.TbeOp4634.topCharacterAt_le_aleph0_iff]
    exact not_isCountablyGenerated
  · induction x using OnePoint.rec with
    | infty => rfl
    | coe x =>
      refine absurd ?_ (not_le.2 hx)
      rw [Solutions.TbeOp4634.topCharacterAt_le_aleph0_iff, OnePoint.nhds_coe_eq]
      infer_instance

end TopologyByExample.OpenProblems.Resolved.Japanese
