/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PointwiseCountableType

/-!
# Linked compact rows of countable grids

Replace each real row of LinkedCompactRows by a countable grid.
A pole sees cofinitely many dots of its own grid. In the next grid
it may omit any set having only finitely many infinite columns.

Every infinite subset of a grid contains an infinite such set, so a
compact set with infinite trace in a row must contain that row's pole.
This gives a countable k-network. Diagonal choices in successively
higher columns obstruct countable character for compact sets containing
the first pole.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A countable grid of isolated dots and a pole at each natural number. -/
inductive LinkedGridRows
  | pole (n : ℕ)
  | dot (n : ℕ) (r : ℕ × ℕ)

namespace LinkedGridRows

instance : Nontrivial LinkedGridRows := ⟨pole 0, pole 1, by simp⟩

instance : Countable LinkedGridRows := by
  let code : LinkedGridRows → ℕ × Option (ℕ × ℕ)
    | pole n => (n, none)
    | dot n r => (n, some r)
  apply Function.Injective.countable (f := code)
  intro x y h
  cases x <;> cases y <;> simp_all [code]

/-- Only finitely many columns have infinite trace. -/
def Small (A : Set (ℕ × ℕ)) : Prop := {i | {j | (i, j) ∈ A}.Infinite}.Finite

namespace Small

variable {A B : Set (ℕ × ℕ)}

theorem mono (ha : Small A) (h : B ⊆ A) : Small B :=
  ha.subset fun _ hi ↦ Set.Infinite.mono (fun _ hj ↦ h hj) hi

theorem union (ha : Small A) (hb : Small B) : Small (A ∪ B) := by
  unfold Small at *
  refine (ha.union hb).subset fun i hi ↦ ?_
  apply or_iff_not_imp_left.mpr
  exact fun h h' ↦ hi (Set.Finite.union (not_not.mp h) h')

theorem of_finite (h : A.Finite) : Small A := by
  apply (h.image Prod.fst).subset
  intro i hi
  obtain ⟨j, hj⟩ := (show {j | (i, j) ∈ A}.Infinite from hi).nonempty
  exact ⟨(i, j), hj, rfl⟩

/-- Either a single column has infinite trace or the entire set is small. -/
theorem infinite_subset (ha : A.Infinite) : ∃ C ⊆ A, C.Infinite ∧ Small C := by
  by_cases h : ∃ i, {j | (i, j) ∈ A}.Infinite
  · obtain ⟨i, hi⟩ := h
    let C := {r ∈ A | r.1 = i}
    refine ⟨C, fun _ hr ↦ hr.1, fun hc ↦ hi ?_, ?_⟩
    · exact (hc.image Prod.snd).subset fun j hj ↦ ⟨(i, j), ⟨hj, rfl⟩, rfl⟩
    apply (finite_singleton i).subset
    intro k hk
    obtain ⟨j, hj⟩ := (show {j | (k, j) ∈ C}.Infinite from hk).nonempty
    exact hj.2
  exact ⟨A, subset_rfl, ha, finite_empty.subset fun i hi ↦ (h ⟨i, hi⟩).elim⟩

/-- Against a sequence of small sets choose a point outside each, keeping
the chosen set small by taking the m-th column index at least m. -/
theorem diagonal (A : ℕ → Set (ℕ × ℕ)) (ha : ∀ m, Small (A m)) :
    ∃ r : ℕ → ℕ × ℕ, Small (range r) ∧ ∀ m, r m ∉ A m := by
  have step (m : ℕ) : ∃ r : ℕ × ℕ, m ≤ r.1 ∧ r ∉ A m := by
    obtain ⟨i, hi, hf⟩ := (Set.Ici_infinite m).exists_notMem_finite (ha m)
    have hfin : {j | (i, j) ∈ A m}.Finite := not_not.mp hf
    obtain ⟨j, _, hj⟩ := infinite_univ.exists_notMem_finite hfin
    exact ⟨(i, j), hi, hj⟩
  choose r hr havoid using step
  refine ⟨r, ?_, havoid⟩
  apply finite_empty.subset
  intro i hi
  apply False.elim
  apply hi
  apply ((finite_Iic i).image fun m ↦ (r m).2).subset
  rintro j ⟨m, hm⟩
  exact ⟨m, (hr m).trans (congrArg Prod.fst hm).le, congrArg Prod.snd hm⟩

end Small

/-- A pole admits finite omissions in its own row and small omissions in the next. -/
instance : TopologicalSpace LinkedGridRows where
  IsOpen W := ∀ n, pole n ∈ W → {r | dot n r ∉ W}.Finite ∧
    Small {r | dot (n + 1) r ∉ W}
  isOpen_univ := by simp [Small]
  isOpen_inter U V hu hv n hn := by
    obtain ⟨hf, hs⟩ := hu n hn.1
    obtain ⟨hf', hs'⟩ := hv n hn.2
    exact ⟨(hf.union hf').subset fun _ hx ↦ not_and_or.mp hx,
      (hs.union hs').mono fun _ hx ↦ not_and_or.mp hx⟩
  isOpen_sUnion S hs n hn := by
    obtain ⟨U, hu, hn'⟩ := mem_sUnion.mp hn
    obtain ⟨hf, hsmall⟩ := hs U hu n hn'
    exact ⟨hf.subset fun _ hx hy ↦ hx (mem_sUnion.mpr ⟨_, hu, hy⟩),
      hsmall.mono fun _ hx hy ↦ hx (mem_sUnion.mpr ⟨_, hu, hy⟩)⟩

private theorem dot_injective (n : ℕ) : Function.Injective (dot n) :=
  fun _ _ he ↦ (dot.inj he).2

theorem isOpen_dot (n : ℕ) (r : ℕ × ℕ) : IsOpen ({dot n r} : Set LinkedGridRows) := by
  intro i hi
  cases hi

/-- At each pole an open set contains cofinitely many dots of that row. -/
theorem denseIsolatedPoints : DenseIsolatedPoints LinkedGridRows := by
  apply DenseIsolatedPoints.iff.mpr
  rintro U ho ⟨x, hx⟩
  cases x with
  | dot n r => exact ⟨_, hx, isOpen_dot n r⟩
  | pole n =>
    obtain ⟨r, _, hr⟩ := infinite_univ.exists_notMem_finite (ho n hx).1
    exact ⟨dot n r, not_not.mp hr, isOpen_dot n r⟩

instance : T1Space LinkedGridRows := by
  constructor
  intro x
  rw [← isOpen_compl_iff]
  have hf (n : ℕ) : {r | dot n r ∉ ({x}ᶜ : Set LinkedGridRows)}.Finite := by
    simp only [mem_compl_iff, not_not]
    exact (finite_singleton x).preimage (dot_injective n).injOn
  exact fun n _ ↦ ⟨hf n, Small.of_finite (hf _)⟩

/-- A row of dots together with its pole. -/
def row (n : ℕ) : Set LinkedGridRows := insert (pole n) (range (dot n))

@[simp] theorem pole_mem_row {i n : ℕ} : pole i ∈ row n ↔ i = n := by
  simp [row]

theorem row_compact (n : ℕ) : IsCompact (row n) := by
  apply Tendsto.isCompact_insert_range_of_cofinite
  intro S hs
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
  exact (ho n hx).1.subset fun _ h hy ↦ h (hu hy)

/-- An open neighbourhood consisting of one row and the dots in the next. -/
def patch (n : ℕ) : Set LinkedGridRows := row n ∪ range (dot (n + 1))

theorem isOpen_patch (n : ℕ) : IsOpen (patch n) := by
  intro i hi
  obtain rfl : i = n := by simpa [patch] using hi
  simp [patch, row, Small]

private theorem mem_row (x : LinkedGridRows) : ∃ n, x ∈ row n := by
  cases x with
  | pole n => exact ⟨n, .inl rfl⟩
  | dot n r => exact ⟨n, .inr (mem_range_self r)⟩

instance : WeaklyLocallyCompactSpace LinkedGridRows := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_row x
  refine ⟨row n ∪ row (n + 1), (row_compact _).union (row_compact _),
    mem_of_superset ((isOpen_patch n).mem_nhds (.inl hn)) ?_⟩
  exact union_subset_union subset_rfl (subset_insert _ _)

/-- Compact sets are covered by finitely many rows. -/
theorem finite_row_cover {K : Set LinkedGridRows} (hk : IsCompact K) :
    ∃ S : Set ℕ, S.Finite ∧ K ⊆ ⋃ n ∈ S, row n := by
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover patch isOpen_patch (by
    intro x _
    obtain ⟨n, hn⟩ := mem_row x
    exact mem_iUnion.mpr ⟨n, .inl hn⟩)
  refine ⟨_, F.finite_toSet.union (F.finite_toSet.image Nat.succ), ?_⟩
  intro x hx
  obtain ⟨i, hi, hix⟩ := mem_iUnion₂.mp (hf hx)
  rcases hix with hy | hy
  · exact mem_iUnion₂.mpr ⟨i, Or.inl hi, hy⟩
  exact mem_iUnion₂.mpr ⟨i + 1, Or.inr ⟨i, hi, rfl⟩, Or.inr hy⟩

/-- A small set of dots is closed on adjoining the pole of its row. -/
theorem closed_with_pole (n : ℕ) {C : Set (ℕ × ℕ)} (hc : Small C) :
    IsClosed (insert (pole n) (dot n '' C)) := by
  rw [← isOpen_compl_iff]
  intro i hi
  have hn : i ≠ n := fun he ↦ hi (.inl (he ▸ rfl))
  constructor
  · simp [Ne.symm hn]
  apply hc.mono
  intro r hr
  simp only [mem_ofPred_eq, mem_compl_iff, not_not, mem_insert_iff, mem_image] at hr
  rcases hr with he | ⟨s, hs, he⟩
  · cases he
  exact (dot.inj he).2 ▸ hs

/-- If a compact set omits a pole, its trace in the corresponding row is finite. -/
theorem finite_trace {K : Set LinkedGridRows} (hk : IsCompact K) {n : ℕ}
    (hn : pole n ∉ K) : {r | dot n r ∈ K}.Finite := by
  by_contra hi
  obtain ⟨C, hc, hcinf, hsmall⟩ := Small.infinite_subset hi
  have hsub : dot n '' C ⊆ K := image_subset_iff.mpr hc
  have he : K ∩ insert (pole n) (dot n '' C) = dot n '' C := by
    ext x
    refine ⟨fun hx ↦ ?_, fun hx ↦ ⟨hsub hx, Or.inr hx⟩⟩
    rcases hx with ⟨hx, rfl | hm⟩
    · exact (hn hx).elim
    exact hm
  have hcompact : IsCompact (dot n '' C) := he ▸ hk.inter_right (closed_with_pole n hsmall)
  have hd : IsDiscrete (dot n '' C) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨r, hr, rfl⟩
    exact ⟨_, isOpen_dot n r, inter_eq_left.mpr
      (singleton_subset_iff.mpr (mem_image_of_mem _ hr))⟩
  exact (hcinf.image (dot_injective n).injOn) (hcompact.finite hd)

private theorem finite_inter_row {K : Set LinkedGridRows} (hk : IsCompact K) {n : ℕ}
    (hn : pole n ∉ K) : (K ∩ row n).Finite := by
  apply ((finite_trace hk hn).image (dot n)).subset
  rintro x ⟨hx, hxrow⟩
  rcases hxrow with rfl | ⟨r, rfl⟩
  · exact (hn hx).elim
  exact ⟨r, hx, rfl⟩

/-- A compact set uses finitely many rows and contains the pole of every row
in which it has infinitely many dots. These conditions also suffice. -/
theorem compact_iff {K : Set LinkedGridRows} : IsCompact K ↔
    (∃ S : Set ℕ, S.Finite ∧ K ⊆ ⋃ n ∈ S, row n) ∧
    ∀ n, pole n ∉ K → (K ∩ row n).Finite := by
  refine ⟨fun hk ↦ ⟨finite_row_cover hk, fun _ ↦ finite_inter_row hk⟩, ?_⟩
  rintro ⟨⟨S, hs, hcov⟩, hf⟩
  have he : K = ⋃ n ∈ S, K ∩ row n := by
    rw [← inter_iUnion₂, inter_eq_left.mpr hcov]
  rw [he]
  refine hs.isCompact_biUnion fun n _ ↦ ?_
  by_cases hn : pole n ∈ K
  · have ho : IsOpen (row n \ K) := by
      intro i hi
      obtain rfl := pole_mem_row.mp hi.1
      exact (hi.2 hn).elim
    have hrow : K ∩ row n = row n ∩ (row n \ K)ᶜ := by
      ext x
      exact ⟨fun h ↦ ⟨h.2, fun h' ↦ h'.2 h.1⟩,
        fun h ↦ ⟨by_contra fun h' ↦ h.2 ⟨h.1, h'⟩, h.1⟩⟩
    rw [hrow]
    exact (row_compact n).inter_right ho.isClosed_compl
  exact (hf n hn).isCompact

/-- All finite sets together with cofinite parts of individual rows. -/
def pieces : Set (Set LinkedGridRows) :=
  {A | A.Finite} ∪ ⋃ n, (fun A ↦ row n \ A) '' {A | A.Finite}

theorem countable_pieces : pieces.Countable :=
  Set.Countable.ofPred_finite.union (countable_iUnion fun n ↦
    Set.Countable.ofPred_finite.image (fun A ↦ row n \ A))

private theorem row_piece {K U : Set LinkedGridRows} (hk : IsCompact K) (hu : IsOpen U)
    (hku : K ⊆ U) (n : ℕ) : ∃ A ∈ pieces, K ∩ row n ⊆ A ∧ A ⊆ U := by
  by_cases hn : pole n ∈ K
  · have hfin : (row n \ U).Finite := by
      apply ((hu n (hku hn)).1.image (dot n)).subset
      rintro x ⟨hx, hxu⟩
      rcases hx with rfl | ⟨r, rfl⟩
      · exact (hxu (hku hn)).elim
      exact ⟨r, hxu, rfl⟩
    refine ⟨row n \ (row n \ U), Or.inr (mem_iUnion.mpr ⟨n, _, hfin, rfl⟩),
      fun _ hx ↦ ⟨hx.2, fun hy ↦ hy.2 (hku hx.1)⟩, ?_⟩
    exact fun _ hx ↦ by_contra fun he ↦ hx.2 ⟨hx.1, he⟩
  exact ⟨K ∩ row n, Or.inl (finite_inter_row hk hn), subset_rfl, inter_subset_left.trans hku⟩

/-- One piece per row suffices and only finitely many rows are needed. -/
theorem isKNetwork_pieces : IsKNetwork pieces := by
  intro K hk U hu hku
  obtain ⟨S, hs, hcover⟩ := finite_row_cover hk
  choose P hp hkp hpu using row_piece hk hu hku
  refine ⟨P '' S, image_subset_iff.mpr fun n _ ↦ hp n, hs.image P, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp (hcover hx)
    exact mem_sUnion.mpr ⟨P n, mem_image_of_mem _ hn, hkp n ⟨hx, hxn⟩⟩
  apply sUnion_subset
  rintro _ ⟨n, _, rfl⟩
  exact hpu n

instance : CountableKNetwork LinkedGridRows :=
  ⟨pieces, countable_pieces, isKNetwork_pieces⟩

/-- Any compact set of countable character containing a pole contains its successor. -/
theorem next_pole {K : Set LinkedGridRows} (hk : IsCompact K)
    (hb : (𝓝ˢ K).IsCountablyGenerated) {n : ℕ} (hn : pole n ∈ K) : pole (n + 1) ∈ K := by
  by_contra hmiss
  have hf := finite_trace hk hmiss
  obtain ⟨U, ho, hbase⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  let A (m : ℕ) := {r | dot (n + 1) r ∉ U m} ∪ {r | dot (n + 1) r ∈ K}
  have ha (m : ℕ) : Small (A m) :=
    ((ho m).1 n ((ho m).2 hn)).2.union (Small.of_finite hf)
  obtain ⟨r, hr, havoid⟩ := Small.diagonal A ha
  have hv := (closed_with_pole (n + 1) hr).isOpen_compl
  have hsub : K ⊆ (insert (pole (n + 1)) (dot (n + 1) '' range r))ᶜ := by
    rintro _ hx (rfl | ⟨_, ⟨m, rfl⟩, rfl⟩)
    · exact hmiss hx
    exact havoid m (Or.inr hx)
  obtain ⟨m, hm⟩ := hbase.mem_iff.mp (hv.mem_nhdsSet.mpr hsub)
  have hmem : dot (n + 1) (r m) ∈ U m := by_contra fun h ↦ havoid m (Or.inl h)
  exact hm hmem (Or.inr (mem_image_of_mem _ (mem_range_self m)))

/-- A compact witness at the first pole would have to meet all rows. -/
theorem not_pointwiseCountableType : ¬ PointwiseCountableType LinkedGridRows := by
  intro h
  obtain ⟨K, h0, hk, hb⟩ := h (pole 0)
  have hp (n : ℕ) : pole n ∈ K := Nat.rec h0 (fun _ h ↦ next_pole hk hb h) n
  obtain ⟨S, hs, hcov⟩ := finite_row_cover hk
  apply infinite_univ (α := ℕ)
  refine hs.subset fun n _ ↦ ?_
  obtain ⟨i, hi, hn⟩ := mem_iUnion₂.mp (hcov (hp n))
  exact (pole_mem_row.mp hn).symm ▸ hi

end LinkedGridRows

end TopologyByExample
