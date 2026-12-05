import Engelking.Glossary.Ch3
open Set Topology Filter TopologicalSpace
namespace Engelking

universe u

/-- Engelking 3.10.18 (local helper). The discrete space of natural numbers is a Tychonoff space, so the
Čech–Stone compactification of `ℕ` is defined. -/
theorem isTychonoff_nat_local : IsTychonoff ℕ :=
  isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 3.10.18 (local definition, LOCAL DEF). The Čech–Stone compactification `βℕ` of the natural
numbers, as the concrete compactification `betaCompactification` from §3.6. -/
noncomputable def betaNat_local : Compactification ℕ :=
  betaCompactification ℕ isTychonoff_nat_local

/-! Helpers. The argument avoids the cardinality result 3.6.14: a countable infinite set in `βℕ` has an
accumulation point other than `x`, because an injective sequence cannot converge in an extremally disconnected
compact Hausdorff space (two disjoint open blocks would have disjoint closures, yet both would contain `x`). -/

/-- One step of the block construction: an open block around a term `t n` (with `n ≥ N`), disjoint from `F`, whose
closure avoids `x`. -/
private theorem exists_step_block {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (F : Set B) (hFx : x ∉ closure F) (N : ℕ) :
    ∃ p : Set B × ℕ, N ≤ p.2 ∧ IsOpen p.1 ∧ t p.2 ∈ p.1 ∧ x ∉ closure p.1 ∧ Disjoint p.1 F := by
  have hG : (closure F)ᶜ ∈ 𝓝 x := isClosed_closure.isOpen_compl.mem_nhds hFx
  have hev : ∀ᶠ m in atTop, t m ∈ (closure F)ᶜ := hlim hG
  have hne : ∀ᶠ m in atTop, t m ≠ x := by
    have hfin : {m | t m = x}.Finite :=
      Set.Subsingleton.finite fun a ha b hb => ht (ha.trans hb.symm)
    have hcof : ∀ᶠ m in cofinite, t m ≠ x := Filter.eventually_cofinite.2 (by simpa using hfin)
    rwa [Nat.cofinite_eq_atTop] at hcof
  obtain ⟨n, ⟨⟨hnG, hnx⟩, hn⟩⟩ := ((hev.and hne).and (eventually_ge_atTop N)).exists
  have hnC : t n ∈ (closure F ∪ {x})ᶜ := by
    simp only [mem_compl_iff, mem_union, mem_singleton_iff, not_or]
    exact ⟨hnG, hnx⟩
  obtain ⟨K, hK, hKc, hKsub⟩ :=
    exists_mem_nhds_isClosed_subset
      ((isClosed_closure.union isClosed_singleton).isOpen_compl.mem_nhds hnC)
  have hcl : closure (interior K) ⊆ (closure F ∪ {x})ᶜ :=
    (closure_minimal interior_subset hKc).trans hKsub
  refine ⟨(interior K, n), hn, isOpen_interior, mem_interior_iff_mem_nhds.2 hK, ?_, ?_⟩
  · exact fun h => hcl h (mem_union_right _ (mem_singleton x))
  · exact Set.disjoint_left.2 fun a ha haF => hcl (subset_closure ha) (mem_union_left _ (subset_closure haF))

open Classical in
/-- The chosen block after the union `F`, starting the index search at `N`. -/
private noncomputable def stepNxt {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (F : Set B) (N : ℕ) : Set B × ℕ :=
  if h : x ∉ closure F then Classical.choose (exists_step_block t x ht hlim F h N) else (∅, N)

private theorem stepNxt_spec {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (F : Set B) (N : ℕ) (hF : x ∉ closure F) :
    N ≤ (stepNxt t x ht hlim F N).2 ∧ IsOpen (stepNxt t x ht hlim F N).1 ∧
      t (stepNxt t x ht hlim F N).2 ∈ (stepNxt t x ht hlim F N).1 ∧
      x ∉ closure (stepNxt t x ht hlim F N).1 ∧ Disjoint (stepNxt t x ht hlim F N).1 F := by
  have h := Classical.choose_spec (exists_step_block t x ht hlim F hF N)
  unfold stepNxt
  split_ifs
  exact h

private noncomputable def stepSeq {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) : ℕ → Set B × ℕ
  | 0 => (∅, 0)
  | k + 1 => ((stepSeq t x ht hlim k).1 ∪ (stepNxt t x ht hlim (stepSeq t x ht hlim k).1
      (stepSeq t x ht hlim k).2).1,
    (stepNxt t x ht hlim (stepSeq t x ht hlim k).1 (stepSeq t x ht hlim k).2).2 + 1)

private theorem stepSeq_inv {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (k : ℕ) :
    IsOpen (stepSeq t x ht hlim k).1 ∧ x ∉ closure (stepSeq t x ht hlim k).1 ∧
      k ≤ (stepSeq t x ht hlim k).2 := by
  induction k with
  | zero => exact ⟨isOpen_empty, by simp [stepSeq], Nat.zero_le _⟩
  | succ k ih =>
    obtain ⟨hO, hx, hk⟩ := ih
    obtain ⟨h1, h2, _, h4, _⟩ :=
      stepNxt_spec t x ht hlim (stepSeq t x ht hlim k).1 (stepSeq t x ht hlim k).2 hx
    simp only [stepSeq]
    refine ⟨hO.union h2, ?_, ?_⟩
    · rw [closure_union]
      exact fun h => h.elim hx h4
    · omega

private theorem stepSeq_block {B : Type u} [TopologicalSpace B] [RegularSpace B] [T1Space B] (t : ℕ → B) (x : B)
    (ht : Function.Injective t) (hlim : Tendsto t atTop (𝓝 x)) (k : ℕ) :
    ∃ (U : Set B) (n : ℕ), IsOpen U ∧ t n ∈ U ∧ x ∉ closure U ∧ Disjoint U (stepSeq t x ht hlim k).1 ∧
      k ≤ n ∧ (stepSeq t x ht hlim (k + 1)).1 = (stepSeq t x ht hlim k).1 ∪ U := by
  obtain ⟨_, hx, hk⟩ := stepSeq_inv t x ht hlim k
  obtain ⟨h1, h2, h3, h4, h5⟩ :=
    stepNxt_spec t x ht hlim (stepSeq t x ht hlim k).1 (stepSeq t x ht hlim k).2 hx
  exact ⟨_, _, h2, h3, h4, h5, le_trans hk h1, rfl⟩

/-- In a compact Hausdorff extremally disconnected space, an injective sequence converges to no point. -/
private theorem not_tendsto_of_injective {B : Type u} [TopologicalSpace B] [CompactSpace B] [T2Space B]
    [ExtremallyDisconnected B] (t : ℕ → B) (ht : Function.Injective t) (x : B) :
    ¬ Tendsto t atTop (𝓝 x) := by
  intro hlim
  have hmono : Monotone (fun k => (stepSeq t x ht hlim k).1) := by
    refine monotone_nat_of_le_succ fun k => ?_
    simp only [stepSeq]
    exact subset_union_left
  choose U n hU using stepSeq_block t x ht hlim
  have hdisj : ∀ j k, j < k → Disjoint (U j) (U k) := by
    intro j k hjk
    have h1 : U j ⊆ (stepSeq t x ht hlim (j + 1)).1 := by
      rw [(hU j).2.2.2.2.2]
      exact subset_union_right
    have hsub : U j ⊆ (stepSeq t x ht hlim k).1 := fun a ha =>
      hmono (Nat.succ_le_of_lt hjk) (h1 ha)
    exact Disjoint.mono hsub le_rfl (hU k).2.2.2.1.symm
  have hA : IsOpen (⋃ k, ⋃ (_ : Even k), U k) :=
    isOpen_iUnion fun k => isOpen_iUnion fun _ => (hU k).1
  have hB : IsOpen (⋃ k, ⋃ (_ : Odd k), U k) :=
    isOpen_iUnion fun k => isOpen_iUnion fun _ => (hU k).1
  have hAB : Disjoint (⋃ k, ⋃ (_ : Even k), U k) (⋃ k, ⋃ (_ : Odd k), U k) := by
    refine Set.disjoint_left.2 fun a ha hb => ?_
    obtain ⟨j, hj, haj⟩ := Set.mem_iUnion₂.1 ha
    obtain ⟨k, hk, hak⟩ := Set.mem_iUnion₂.1 hb
    rcases lt_trichotomy j k with h | h | h
    · exact Set.disjoint_left.1 (hdisj j k h) haj hak
    · subst h
      exact (Nat.not_even_iff_odd.2 hk) hj
    · exact Set.disjoint_left.1 (hdisj k j h) hak haj
  have hxA : x ∈ closure (⋃ k, ⋃ (_ : Even k), U k) := by
    refine mem_closure_iff.2 fun V hV hxV => ?_
    obtain ⟨N0, hN0⟩ := Filter.eventually_atTop.1 (hlim (hV.mem_nhds hxV))
    have hle : N0 ≤ n (2 * N0) := by
      have := (hU (2 * N0)).2.2.2.2.1
      omega
    exact ⟨t (n (2 * N0)), hN0 _ hle, Set.mem_iUnion₂.2 ⟨2 * N0, ⟨N0, by ring⟩, (hU _).2.1⟩⟩
  have hxB : x ∈ closure (⋃ k, ⋃ (_ : Odd k), U k) := by
    refine mem_closure_iff.2 fun V hV hxV => ?_
    obtain ⟨N0, hN0⟩ := Filter.eventually_atTop.1 (hlim (hV.mem_nhds hxV))
    have hle : N0 ≤ n (2 * N0 + 1) := by
      have := (hU (2 * N0 + 1)).2.2.2.2.1
      omega
    exact ⟨t (n (2 * N0 + 1)), hN0 _ hle, Set.mem_iUnion₂.2 ⟨2 * N0 + 1, ⟨N0, rfl⟩, (hU _).2.1⟩⟩
  exact Set.disjoint_left.1 (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hAB hA hB) hxA hxB

/-- The complement of a point in a compact Hausdorff extremally disconnected space is countably compact. -/
private theorem isCountablyCompact_compl_point {B : Type u} [TopologicalSpace B] [CompactSpace B] [T2Space B]
    [ExtremallyDisconnected B] (x : B) : IsCountablyCompact ({x}ᶜ : Set B) := by
  rw [isCountablyCompact_iff_infinite_subset_has_accPt]
  intro T hT hTinf
  by_contra H
  have H' : ∀ a ∈ ({x}ᶜ : Set B), ¬ AccPt a (𝓟 T) := fun a ha h => H ⟨a, ha, h⟩
  let e := Set.Infinite.natEmbedding T hTinf
  let t : ℕ → B := fun n => (e n : B)
  have ht : Function.Injective t := fun a b hab => e.injective (Subtype.ext hab)
  have htT : ∀ n, t n ∈ T := fun n => (e n).2
  have hlim : Tendsto t atTop (𝓝 x) := by
    refine tendsto_nhds.2 fun V hV hxV => ?_
    by_contra hnot
    have hfreq : ∃ᶠ n in atTop, t n ∉ V := Filter.not_eventually.1 hnot
    have hinf : {n | t n ∉ V}.Infinite := Nat.frequently_atTop_iff_infinite.1 hfreq
    have himg : (t '' {n | t n ∉ V}).Infinite := hinf.image ht.injOn
    have hK : IsCompact Vᶜ := hV.isClosed_compl.isCompact
    have hsub : t '' {n | t n ∉ V} ⊆ Vᶜ := by
      rintro _ ⟨n, hn, rfl⟩
      exact hn
    obtain ⟨y, hyK, hyacc⟩ := himg.exists_accPt_of_subset_isCompact hK hsub
    have hyx : y ∈ ({x}ᶜ : Set B) := by
      intro h
      have hyx' : y = x := h
      subst hyx'
      exact hyK hxV
    have hTsub : t '' {n | t n ∉ V} ⊆ T := by
      rintro _ ⟨n, _, rfl⟩
      exact htT n
    exact H' y hyx (hyacc.mono (principal_mono.2 hTsub))
  exact not_tendsto_of_injective t ht x hlim

private theorem not_isCompact_compl_point_stoneCech (x : StoneCech ℕ)
    (hx : x ∉ range (stoneCechUnit : ℕ → StoneCech ℕ)) :
    ¬ IsCompactSpace ↥({x}ᶜ : Set (StoneCech ℕ)) := by
  intro hc
  have hK : IsCompact ({x}ᶜ : Set (StoneCech ℕ)) := isCompact_iff_compactSpace.2 hc.2
  have hsub : closure (range (stoneCechUnit : ℕ → StoneCech ℕ)) ⊆ ({x}ᶜ : Set (StoneCech ℕ)) := by
    refine closure_minimal ?_ hK.isClosed
    rintro _ ⟨n, rfl⟩ h
    exact hx ⟨n, mem_singleton_iff.1 h⟩
  have huniv : (univ : Set (StoneCech ℕ)) ⊆ ({x}ᶜ : Set (StoneCech ℕ)) := by
    rwa [denseRange_stoneCechUnit.closure_range] at hsub
  exact huniv (mem_univ x) (mem_singleton x)

/-- Engelking 3.10.18. For a point `x` of `βℕ \ ℕ`, the space `βℕ \ {x}`, with the subspace topology, is not
compact. -/
theorem not_isCompactSpace_compl_singleton_betaNat (x : betaNat_local.Y)
    (hx : x ∈ betaNat_local.remainder) :
    ¬ IsCompactSpace ↥({x}ᶜ : Set betaNat_local.Y) :=
  not_isCompact_compl_point_stoneCech x hx

/-- Engelking 3.10.18. For a point `x` of `βℕ \ ℕ`, the space `βℕ \ {x}`, with the subspace topology, is
countably compact. -/
theorem isCountablyCompactSpace_compl_singleton_betaNat (x : betaNat_local.Y)
    (hx : x ∈ betaNat_local.remainder) :
    IsCountablyCompactSpace ↥({x}ᶜ : Set betaNat_local.Y) := by
  -- Countable compactness of `βℕ \ {x}` holds for every point `x`; the remainder hypothesis is not needed.
  have _unused := hx
  have : ExtremallyDisconnected (StoneCech ℕ) :=
    CompactT2.Projective.extremallyDisconnected StoneCech.projective
  exact isCountablyCompactSpace_iff.2
    ⟨inferInstance, isCountablyCompact_iff_countablyCompactSpace.1
      (isCountablyCompact_compl_point (B := StoneCech ℕ) x)⟩

end Engelking
