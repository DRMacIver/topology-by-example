/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.Data.Set.Card.Arithmetic
import TopologyByExample.Theorems.AlmostDisjointnessPrinciples

/-!
# A σ-hereditarily closure-preserving k-network of separable sets

The space consists of a point `a`, isolated points `nat m k`, and points `e m i` for `i` in a set
of size `𝔠`. The neighbourhoods of `e m i` contain `nat m k` for `u i`-many `k`, where the `u i`
are free ultrafilters that contain the members of an almost disjoint family. The neighbourhoods of
`a` contain all but finitely many of the blocks `m`. Compact sets without `a` are finite, so the
neighbourhoods of `a` and the singletons form a `k`-network. The subspace of `a` and the points
`e m i` is first countable but not locally separable at `a`.

This answers Question 5.7 in the survey of S. Lin and J. Zhang on point-countable covers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SigmaHcpKNetwork

open SpmAndArxivSurveys

/-- The index set of size `𝔠`. -/
private abbrev I : Type := ℕ → Bool

/-- The points. -/
private inductive X
  | a
  | nat (m k : ℕ)
  | e (m : ℕ) (i : I)

variable {A : I → Set ℕ} (u : I → Ultrafilter ℕ)

/-- The block of a point different from `a`. -/
private def InTail (n : ℕ) : X → Prop
  | .a => True
  | .nat m _ => n ≤ m
  | .e m _ => n ≤ m

/-- The neighbourhoods of `a`. -/
private def tail (n : ℕ) : Set X := {x | InTail n x}

@[instance_reducible]
private def topology : TopologicalSpace X where
  IsOpen U := (X.a ∈ U → ∃ n, tail n ⊆ U) ∧ ∀ m i, X.e m i ∈ U → {k | X.nat m k ∈ U} ∈ u i
  isOpen_univ := ⟨fun _ ↦ ⟨0, subset_univ _⟩, fun _ _ _ ↦ univ_mem⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun h ↦ ?_, fun m i h ↦ inter_mem (hU.2 m i h.1) (hV.2 m i h.2)⟩
    obtain ⟨n, hn⟩ := hU.1 h.1
    obtain ⟨k, hk⟩ := hV.1 h.2
    refine ⟨max n k, fun x hx ↦ ⟨hn ?_, hk ?_⟩⟩
    · cases x with
      | a => trivial
      | nat m _ => exact (le_max_left n k).trans hx
      | e m _ => exact (le_max_left n k).trans hx
    · cases x with
      | a => trivial
      | nat m _ => exact (le_max_right n k).trans hx
      | e m _ => exact (le_max_right n k).trans hx
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨U, hU, h⟩ ↦ ?_, fun m i ⟨U, hU, h⟩ ↦ ?_⟩
    · obtain ⟨n, hn⟩ := (hS U hU).1 h
      exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩
    · exact mem_of_superset ((hS U hU).2 m i h) fun k hk ↦ ⟨U, hU, hk⟩

/-- The hypotheses on the ultrafilters. -/
private structure Good (A : I → Set ℕ) (u : I → Ultrafilter ℕ) : Prop where
  free : ∀ i, ∀ s : Set ℕ, s.Finite → sᶜ ∈ u i
  mem : ∀ i, A i ∈ u i
  ad : ∀ i j, i ≠ j → (A i ∩ A j).Finite

private theorem exists_good : ∃ (A : I → Set ℕ) (u : I → Ultrafilter ℕ), Good A u := by
  obtain ⟨A, hA, had⟩ := AlmostDisjointnessPrinciples.exists_ad_family_subset (ι := I)
    (by simp) (infinite_univ (α := ℕ))
  have hne (i : I) : (cofinite ⊓ 𝓟 (A i)).NeBot := (hA i).2.cofinite_inf_principal_neBot
  refine ⟨A, fun i ↦ Ultrafilter.of (cofinite ⊓ 𝓟 (A i)), fun i s hs ↦ ?_, fun i ↦ ?_, had⟩
  · exact Ultrafilter.of_le _ (mem_inf_of_left hs.compl_mem_cofinite)
  · exact Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self _))

variable {u}

section Space

variable (h : Good A u)

private theorem isOpen_iff {U : Set X} : IsOpen[topology u] U ↔
    (X.a ∈ U → ∃ n, tail n ⊆ U) ∧ ∀ m i, X.e m i ∈ U → {k | X.nat m k ∈ U} ∈ u i := Iff.rfl

private theorem isOpen_tail (n : ℕ) : IsOpen[topology u] (tail n) :=
  isOpen_iff.mpr ⟨fun _ ↦ ⟨n, Subset.rfl⟩, fun _ _ h ↦ mem_of_superset univ_mem fun _ _ ↦ h⟩

private theorem isOpen_tail_compl (n : ℕ) : IsOpen[topology u] (tail n)ᶜ :=
  isOpen_iff.mpr ⟨fun h ↦ (h trivial).elim, fun _ _ h ↦ mem_of_superset univ_mem fun _ _ ↦ h⟩

private theorem isOpen_nat (m k : ℕ) : IsOpen[topology u] {X.nat m k} :=
  isOpen_iff.mpr ⟨fun h ↦ (by cases h), fun _ _ h ↦ (by cases h)⟩

include h

private theorem isOpen_nat_compl (m k : ℕ) : IsOpen[topology u] {X.nat m k}ᶜ := by
  refine isOpen_iff.mpr ⟨fun _ ↦ ⟨m + 1, ?_⟩, fun n i _ ↦ ?_⟩
  · rintro _ hx rfl
    exact absurd (show m + 1 ≤ m from hx) (by omega)
  · refine mem_of_superset (h.free i {k} (finite_singleton k)) fun l hl he ↦ hl ?_
    cases he
    rfl

/-- The basic neighbourhoods of `e m i`. -/
private def nbhd (m : ℕ) (i : I) (s : Set ℕ) : Set X := insert (.e m i) (X.nat m '' s)

omit h in
private theorem isOpen_nbhd (m : ℕ) {i : I} {s : Set ℕ} (hs : s ∈ u i) :
    IsOpen[topology u] (nbhd m i s) := by
  refine isOpen_iff.mpr ⟨?_, ?_⟩
  · rintro (h | ⟨_, _, h⟩) <;> cases h
  · rintro n j (h | ⟨_, _, h⟩) <;> cases h
    exact mem_of_superset hs fun k hk ↦ .inr ⟨k, hk, rfl⟩

private theorem isOpen_nbhd_compl (m : ℕ) {i : I} {s : Set ℕ} (hs : s ⊆ A i) :
    IsOpen[topology u] (nbhd m i s)ᶜ := by
  refine isOpen_iff.mpr ⟨fun _ ↦ ⟨m + 1, ?_⟩, fun n j hj ↦ ?_⟩
  · rintro _ hx (rfl | ⟨k, -, rfl⟩) <;> exact absurd (show m + 1 ≤ m from hx) (by omega)
  · by_cases hn : n = m
    · subst hn
      have hne : i ≠ j := fun h ↦ hj (.inl (h ▸ rfl))
      refine mem_of_superset (inter_mem (h.mem j) (h.free j _ (h.ad i j hne))) ?_
      rintro k ⟨hk, hk'⟩ (hc | ⟨l, hl, hc⟩)
      · cases hc
      · cases hc
        exact hk' ⟨hs hl, hk⟩
    · refine mem_of_superset univ_mem ?_
      rintro k - (hc | ⟨l, hl, hc⟩)
      · cases hc
      · cases hc
        exact hn rfl

private theorem regular : @RegularSpace X (topology u) := by
  let := topology u
  refine .of_exists_mem_nhds_isClosed_subset fun x U hU ↦ ?_
  obtain ⟨O, hO, ho, hx⟩ := mem_nhds_iff.mp hU
  have key (B : Set X) (h1 : IsOpen B) (h2 : IsOpen Bᶜ) (h3 : x ∈ B) (h4 : B ⊆ O) :
      ∃ s ∈ 𝓝 x, IsClosed s ∧ s ⊆ U :=
    ⟨B, h1.mem_nhds h3, isOpen_compl_iff.mp h2, h4.trans hO⟩
  cases x with
  | a =>
    obtain ⟨n, hn⟩ := (isOpen_iff.mp ho).1 hx
    exact key _ (isOpen_tail n) (isOpen_tail_compl n) trivial hn
  | nat m k =>
    exact key _ (isOpen_nat m k) (isOpen_nat_compl h m k) rfl (singleton_subset_iff.mpr hx)
  | e m i =>
    refine key (nbhd m i (A i ∩ {k | X.nat m k ∈ O}))
      (isOpen_nbhd m (inter_mem (h.mem i) ((isOpen_iff.mp ho).2 m i hx)))
      (isOpen_nbhd_compl h m inter_subset_left) (.inl rfl) ?_
    rintro _ (rfl | ⟨k, hk, rfl⟩)
    exacts [hx, hk.2]

omit h in
/-- Each set of points `e m i` with fixed `m` is closed. -/
private theorem isClosed_block (m : ℕ) {s : Set X} (hs : s ⊆ range (X.e m)) :
    IsClosed[topology u] s := by
  let := topology u
  refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun _ ↦ ⟨m + 1, fun x hx hxs ↦ ?_⟩, fun n i _ ↦ ?_⟩)
  · obtain ⟨i, rfl⟩ := hs hxs
    exact absurd (show m + 1 ≤ m from hx) (by omega)
  · refine mem_of_superset univ_mem fun k _ hk ↦ ?_
    obtain ⟨j, hj⟩ := hs hk
    cases hj

omit h in
/-- An infinite set of isolated points has an infinite subset that is small for finitely many
ultrafilters. -/
private theorem exists_small {T : Set X} (hT : T.Infinite) (G : Finset (ℕ × I)) :
    ∃ T' ⊆ T, T'.Infinite ∧ ∀ p ∈ G, {k | X.nat p.1 k ∈ T'} ∉ u p.2 := by
  classical
  induction G using Finset.induction_on with
  | empty => exact ⟨T, Subset.rfl, hT, fun p hp ↦ absurd hp (Finset.notMem_empty p)⟩
  | insert p G _ ih =>
    obtain ⟨T', hT', hinf, hG⟩ := ih
    obtain ⟨S₁, S₂, hun, hd, h12⟩ := Set.Infinite.exists_union_disjoint_cardinal_eq_of_infinite hinf
    have hfin : S₁.Finite ↔ S₂.Finite := by
      rw [← Cardinal.lt_aleph0_iff_set_finite, h12, Cardinal.lt_aleph0_iff_set_finite]
    have hinf₁ : S₁.Infinite := fun hf ↦ hinf (hun ▸ hf.union (hfin.mp hf))
    have hinf₂ : S₂.Infinite := fun hf ↦ hinf₁ (hfin.mpr hf)
    have hs₁ : S₁ ⊆ T' := hun ▸ subset_union_left
    have hs₂ : S₂ ⊆ T' := hun ▸ subset_union_right
    have hsub {S : Set X} (hS : S ⊆ T') (hp : {k | X.nat p.1 k ∈ S} ∉ u p.2) :
        ∀ q ∈ insert p G, {k | X.nat q.1 k ∈ S} ∉ u q.2 := by
      intro q hq
      rcases Finset.mem_insert.mp hq with rfl | hq
      · exact hp
      · exact fun hc ↦ hG q hq (mem_of_superset hc fun k hk ↦ hS hk)
    by_cases hp : {k | X.nat p.1 k ∈ S₁} ∈ u p.2
    · refine ⟨S₂, hs₂.trans hT', hinf₂, hsub hs₂ fun hc ↦ ?_⟩
      refine (u p.2).empty_notMem (mem_of_superset (inter_mem hp hc) ?_)
      exact fun k hk ↦ disjoint_left.mp hd hk.1 hk.2
    · exact ⟨S₁, hs₁.trans hT', hinf₁, hsub hs₁ hp⟩

omit h in
/-- Compact sets that miss `a` are finite. -/
private theorem finite_of_isCompact {K : Set X} (hK : @IsCompact X (topology u) K)
    (ha : X.a ∉ K) : K.Finite := by
  classical
  let := topology u
  -- only finitely many points `e m i`
  let V (x : X) : Set X := match x with
    | .a => univ
    | .nat m k => {.nat m k}
    | .e m i => nbhd m i univ
  obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover V fun x _ ↦ by
    cases x with
    | a => exact univ_mem
    | nat m k => exact (isOpen_nat m k).mem_nhds rfl
    | e m i => exact (isOpen_nbhd m univ_mem).mem_nhds (.inl rfl)
  let J : Set (ℕ × I) := {p | X.e p.1 p.2 ∈ K}
  have hJ : J.Finite := by
    refine (t.finite_toSet.preimage (f := fun p : ℕ × I ↦ X.e p.1 p.2) ?_).subset ?_
    · rintro ⟨m, i⟩ - ⟨n, j⟩ - he
      cases he
      rfl
    · rintro ⟨m, i⟩ hp
      obtain ⟨x, hx, hxV⟩ := mem_iUnion₂.mp (ht hp)
      cases x with
      | a => exact (ha (htK _ hx)).elim
      | nat n k => cases hxV
      | e n j =>
        obtain he | ⟨_, _, he⟩ := hxV <;> cases he
        exact hx
  -- the isolated points
  let T : Set X := K ∩ {x | ∃ m k, x = X.nat m k}
  have hT : T.Finite := by
    by_contra hinf
    obtain ⟨T', hT', hinf', hG⟩ := exists_small (u := u) hinf hJ.toFinset
    let V' (x : X) : Set X := match x with
      | .a => univ
      | .nat m k => {.nat m k}
      | .e m i => nbhd m i {k | X.nat m k ∉ T'}
    obtain ⟨t', ht'K, ht'⟩ := hK.elim_nhds_subcover V' fun x hx ↦ by
      cases x with
      | a => exact univ_mem
      | nat m k => exact (isOpen_nat m k).mem_nhds rfl
      | e m i =>
        refine (isOpen_nbhd m ?_).mem_nhds (.inl rfl)
        exact Ultrafilter.compl_mem_iff_notMem.mpr (hG (m, i) (hJ.mem_toFinset.mpr hx))
    refine hinf' (t'.finite_toSet.subset fun x hx ↦ ?_)
    obtain ⟨hxK, m, k, rfl⟩ := hT' hx
    obtain ⟨y, hy, hyV⟩ := mem_iUnion₂.mp (ht' hxK)
    cases y with
    | a => exact (ha (ht'K _ hy)).elim
    | nat n l =>
      cases hyV
      exact hy
    | e n j =>
      obtain he | ⟨l, hl, he⟩ := hyV
      · cases he
      · cases he
        exact (hl hx).elim
  refine (hT.union (hJ.image fun p ↦ X.e p.1 p.2)).subset fun x hx ↦ ?_
  cases x with
  | a => exact (ha hx).elim
  | nat m k => exact .inl ⟨hx, m, k, rfl⟩
  | e m i => exact .inr ⟨(m, i), hx, rfl⟩

omit h in
private theorem finite_diff_tail {K : Set X} (hK : @IsCompact X (topology u) K) (n : ℕ) :
    (K \ tail n).Finite := by
  let := topology u
  exact finite_of_isCompact (hK.diff (isOpen_tail n)) fun h ↦ h.2 trivial

omit h in
private theorem exists_disjoint_tail {K : Set X} (hK : @IsCompact X (topology u) K)
    (ha : X.a ∉ K) : ∃ n, Disjoint K (tail n) := by
  have hf := finite_of_isCompact hK ha
  have hex (x : X) : ∃ n, x ∈ K → x ∉ tail n := by
    cases x with
    | a => exact ⟨0, fun h ↦ (ha h).elim⟩
    | nat m _ => exact ⟨m + 1, fun _ h ↦ absurd (show m + 1 ≤ m from h) (by omega)⟩
    | e m _ => exact ⟨m + 1, fun _ h ↦ absurd (show m + 1 ≤ m from h) (by omega)⟩
  choose n hn using hex
  obtain ⟨N, hN⟩ := (hf.image n).bddAbove
  refine ⟨N, disjoint_left.mpr fun x hx hxN ↦ hn x hx ?_⟩
  have hle : n x ≤ N := hN (mem_image_of_mem n hx)
  cases x with
  | a => trivial
  | nat m _ => exact hle.trans hxN
  | e m _ => exact hle.trans hxN

/-! ### The network -/

/-- The countably many parts of the network. -/
private def part (j : ℕ) : Set (Set X) :=
  match j.unpair.1 with
  | 0 => {tail j.unpair.2}
  | 1 => {{X.nat j.unpair.2.unpair.1 j.unpair.2.unpair.2}}
  | _ => {s | ∃ i, s = {X.e j.unpair.2 i}}

omit h in
private theorem mem_parts_tail (n : ℕ) : tail n ∈ ⋃ j, part j := by
  refine mem_iUnion.mpr ⟨Nat.pair 0 n, ?_⟩
  simp [part]

omit h in
private theorem mem_parts_singleton {x : X} (hx : x ≠ .a) : {x} ∈ ⋃ j, part j := by
  cases x with
  | a => exact (hx rfl).elim
  | nat m k =>
    refine mem_iUnion.mpr ⟨Nat.pair 1 (Nat.pair m k), ?_⟩
    simp [part]
  | e m i =>
    refine mem_iUnion.mpr ⟨Nat.pair 2 m, ?_⟩
    simp only [part, Nat.unpair_pair]
    exact ⟨i, rfl⟩

omit h in
private theorem hcp_of_subsingleton {Y : Type} [TopologicalSpace Y] {ℋ : Set (Set Y)}
    (hs : ℋ.Subsingleton) : IsHereditarilyClosurePreserving ℋ := by
  intro H _ 𝒮
  have : Subsingleton ℋ := hs.coe_sort
  rcases 𝒮.eq_empty_or_nonempty with rfl | ⟨P, hP⟩
  · simp
  · have he : 𝒮 = {P} := eq_singleton_iff_unique_mem.mpr ⟨hP, fun Q _ ↦ Subsingleton.elim Q P⟩
    simp [he]

omit h in
private theorem hcp_part (j : ℕ) :
    @IsHereditarilyClosurePreserving X (topology u) (part j) := by
  let := topology u
  unfold part
  split
  · exact hcp_of_subsingleton subsingleton_singleton
  · exact hcp_of_subsingleton subsingleton_singleton
  · intro H hH 𝒮
    have hsub (P : ↥{s : Set X | ∃ i, s = {X.e j.unpair.2 i}}) :
        H P ⊆ range (X.e j.unpair.2) := by
      obtain ⟨i, hi⟩ := P.property
      intro x hx
      have hxP := hH P hx
      rw [hi] at hxP
      exact ⟨i, hxP.symm⟩
    rw [(isClosed_block _ (iUnion₂_subset fun P _ ↦ hsub P)).closure_eq]
    exact iUnion₂_congr fun P _ ↦ (isClosed_block _ (hsub P)).closure_eq.symm

omit h in
private theorem kNetwork : @IsKNetworkFamily X (topology u) (⋃ j, part j) := by
  classical
  let := topology u
  intro K U hK hU hKU
  by_cases ha : X.a ∈ K
  · obtain ⟨n, hn⟩ := (isOpen_iff.mp hU).1 (hKU ha)
    refine ⟨insert (tail n) ((finite_diff_tail hK n).toFinset.image singleton), ?_, ?_, ?_⟩
    · intro s hs
      rcases Finset.mem_insert.mp hs with rfl | hs
      · exact mem_parts_tail n
      · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hs
        refine mem_parts_singleton ?_
        rintro rfl
        exact ((finite_diff_tail hK n).mem_toFinset.mp hx).2 trivial
    · intro x hx
      by_cases hxn : x ∈ tail n
      · exact mem_iUnion₂.mpr ⟨_, Finset.mem_insert_self _ _, hxn⟩
      · exact mem_iUnion₂.mpr ⟨{x}, Finset.mem_insert_of_mem (Finset.mem_image_of_mem _
          ((finite_diff_tail hK n).mem_toFinset.mpr ⟨hx, hxn⟩)), rfl⟩
    · refine iUnion₂_subset fun s hs ↦ ?_
      rcases Finset.mem_insert.mp hs with rfl | hs
      · exact hn
      · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hs
        exact singleton_subset_iff.mpr (hKU ((finite_diff_tail hK n).mem_toFinset.mp hx).1)
  · have hf := finite_of_isCompact hK ha
    refine ⟨hf.toFinset.image singleton, fun s hs ↦ ?_, fun x hx ↦ ?_, iUnion₂_subset fun s hs ↦ ?_⟩
    · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hs
      exact mem_parts_singleton fun he ↦ ha (he ▸ hf.mem_toFinset.mp hx)
    · exact mem_iUnion₂.mpr ⟨{x}, Finset.mem_image_of_mem _ (hf.mem_toFinset.mpr hx), rfl⟩
    · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hs
      exact singleton_subset_iff.mpr (hKU (hf.mem_toFinset.mp hx))

omit h in
private theorem separable_tail (n : ℕ) : @SeparableSpace (tail n) (@instTopologicalSpaceSubtype
    X (· ∈ tail n) (topology u)) := by
  let := topology u
  let D : Set X := insert .a (range fun p : ℕ × ℕ ↦ X.nat p.1 p.2)
  have hD : D.Countable := (countable_range _).insert _
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, Subtype.dense_iff.mpr ?_⟩⟩
  rw [Subtype.image_preimage_coe]
  intro x hx
  cases x with
  | a => exact subset_closure ⟨hx, .inl rfl⟩
  | nat m k => exact subset_closure ⟨hx, .inr ⟨(m, k), rfl⟩⟩
  | e m i =>
    refine mem_closure_iff.mpr fun o ho hxo ↦ ?_
    obtain ⟨k, hk⟩ := (u i).nonempty_of_mem ((isOpen_iff.mp ho).2 m i hxo)
    exact ⟨.nat m k, hk, hx, .inr ⟨(m, k), rfl⟩⟩

omit h in
private theorem separable_parts {s : Set X} (hs : s ∈ ⋃ j, part j) :
    @SeparableSpace s (@instTopologicalSpaceSubtype X (· ∈ s) (topology u)) := by
  let := topology u
  obtain ⟨j, hj⟩ := mem_iUnion.mp hs
  unfold part at hj
  split at hj
  · obtain rfl := mem_singleton_iff.mp hj
    exact separable_tail _
  · obtain rfl := mem_singleton_iff.mp hj
    infer_instance
  · obtain ⟨i, rfl⟩ := hj
    infer_instance

/-! ### The subspace -/

/-- The point `a` and the points `e m i`. -/
private def F : Set X := {x | ∀ m k, x ≠ .nat m k}

omit h in
private theorem firstCountable : @FirstCountableTopology F
    (@instTopologicalSpaceSubtype X (· ∈ F) (topology u)) := by
  let := topology u
  refine ⟨fun ⟨x, hx⟩ ↦ ?_⟩
  cases x with
  | a =>
    have hb : (𝓝 (⟨.a, hx⟩ : F)).HasBasis (fun _ : ℕ ↦ True)
        fun n ↦ Subtype.val ⁻¹' tail n := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset
        (((isOpen_tail n).preimage continuous_subtypeVal).mem_nhds
          (show X.a ∈ tail n from trivial)) hn⟩⟩
      obtain ⟨v, hv, hvs⟩ := (mem_nhds_subtype F _ s).mp hs
      obtain ⟨O, hO, ho, hxO⟩ := mem_nhds_iff.mp hv
      obtain ⟨n, hn⟩ := (isOpen_iff.mp ho).1 hxO
      exact ⟨n, trivial, fun y hy ↦ hvs (hO (hn hy))⟩
    exact hb.isCountablyGenerated
  | nat m k => exact (hx m k rfl).elim
  | e m i =>
    have ho : IsOpen ({⟨.e m i, hx⟩} : Set F) := by
      refine ⟨nbhd m i univ, isOpen_nbhd m univ_mem, ?_⟩
      ext ⟨y, hy⟩
      constructor
      · rintro (he | ⟨k, -, he⟩)
        · exact Subtype.ext he
        · exact (hy m k he.symm).elim
      · rintro he
        exact .inl (congrArg Subtype.val he)
    rw [isOpen_singleton_iff_nhds_eq_pure _ |>.mp ho]
    infer_instance

omit h in
private theorem not_locallySeparable :
    ¬ @IsLocallySeparable F (@instTopologicalSpaceSubtype X (· ∈ F) (topology u)) := by
  let := topology u
  intro hl
  have haF : X.a ∈ F := fun _ _ ↦ by simp
  have heF (m : ℕ) (i : I) : X.e m i ∈ F := fun _ _ ↦ by simp
  obtain ⟨U, hU, haU, hs⟩ := hl ⟨.a, haF⟩
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨n, hn⟩ := (isOpen_iff.mp hO).1 haU
  obtain ⟨D, hD, hdense⟩ := hs
  have hO' (i : I) : X.e n i ∈ O := hn (show n ≤ n from le_rfl)
  have hmem (i : I) : (⟨⟨.e n i, heF n i⟩, hO' i⟩ : ↥(Subtype.val ⁻¹' O : Set F)) ∈ D := by
    obtain ⟨⟨⟨y, hy⟩, hyO⟩, hyn, hyD⟩ := hdense.exists_mem_open
      (((isOpen_nbhd (u := u) n (i := i) univ_mem).preimage continuous_subtypeVal).preimage
        continuous_subtypeVal) ⟨⟨⟨.e n i, heF n i⟩, hO' i⟩, .inl rfl⟩
    obtain he | ⟨k, -, he⟩ := hyD
    · obtain rfl : y = _ := he
      exact hyn
    · exact (hy n k he.symm).elim
  have hc : (univ : Set I).Countable := (hD.preimage (f := fun i : I ↦
    (⟨⟨.e n i, heF n i⟩, hO' i⟩ : ↥(Subtype.val ⁻¹' O : Set F))) fun i j hij ↦ by
      have := congrArg (fun z ↦ z.val.val) hij
      cases this
      rfl).mono fun i _ ↦ hmem i
  have hle : Cardinal.mk I ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
  exact hle.not_gt (by simp [Cardinal.aleph0_lt_continuum])

end Space

public section

/-- TBE-OP-4373: a first countable subspace of a regular space with a σ-hereditarily
closure-preserving `k`-network of separable subspaces need not be locally separable. -/
theorem op4373 : ¬ LinZhangFirstCountableInSigmaHcpSeparableKNetworkLocSep := by
  intro hall
  obtain ⟨A, u, h⟩ := exists_good
  let := topology u
  have := regular h
  exact not_locallySeparable (hall X ⟨_, ⟨part, rfl, hcp_part⟩, kNetwork,
    fun _ hs ↦ separable_parts hs⟩ F firstCountable)

end

end TopologyByExample.OpenProblems.Resolved.SigmaHcpKNetwork
