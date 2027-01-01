/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactGameBounds
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.ParacompactRelative
import TopologyByExample.Theorems.Consolidated.TbeOp0381
import all TopologyByExample.Theorems.CompactGameBounds
import TopologyByExample.Theorems.SparseTwin081
import all TopologyByExample.Theorems.LeafBundle027
import Mathlib.Tactic.TypeStar

/-!
# Relative compact neighbourhoods from converging sets and k-cover games

At a point of countable tightness with no relatively compact neighbourhood,
a winning strategy for TWO in the k-Menger game yields countable sets
accumulating at the point such that each compact set meets only finitely many
of them. This is impossible under the Fréchet–Urysohn and α₄ conditions, or
under countable fan tightness and compact coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE

variable {X : Type*} [TopologicalSpace X]

-- Close a countable family of histories under the continuations associated
-- to every finite subfamily. A compact set hitting infinitely many rows
-- would let the first player stay in the family while avoiding that set.
private theorem choose_continuations {ι : Type*} (start : ι)
    (B : ι → Set X) (next : ι → X → ι)
    (E : Finset ι → Set X) (hc : ∀ F, (E F).Countable)
    (hmiss : ∀ F, ∀ i ∈ F, ∀ y ∈ E F, y ∉ B i)
    (hdiag : ∀ F : ℕ → Finset ι, ∃ K : Set X, IsCompact K ∧
      {n | (E (F n) ∩ K).Nonempty}.Infinite) :
    ∃ (K : Set X) (D : Set ι), IsCompact K ∧ start ∈ D ∧
      ∀ i ∈ D, ∃ y ∈ K, y ∉ B i ∧ next i y ∈ D := by
  classical
  let op (_ : ℕ) (F : Finset ι) := ⋃ i ∈ (F : Set ι), next i '' E F
  have ho (n F) : (op n F).Countable :=
    F.finite_toSet.countable.biUnion fun i _ ↦ (hc F).image (next i)
  obtain ⟨D, hs, hd, hcl⟩ :=
    ScreenableDowker.exists_countable_closed op ho (countable_singleton start)
  have h0 : start ∈ D := hs rfl
  obtain ⟨e, he⟩ := hd.exists_eq_range ⟨start, h0⟩
  let F (n : ℕ) := (Finset.range (n + 1)).image e
  obtain ⟨K, hk, hi⟩ := hdiag F
  refine ⟨K, D, hk, h0, ?_⟩
  intro i hiD
  obtain ⟨m, rfl⟩ := show i ∈ range e from he ▸ hiD
  obtain ⟨n, hn, y, hy, hyk⟩ := frequently_atTop.mp
    (Nat.frequently_atTop_iff_infinite.mpr hi) m
  have hm : e m ∈ F n := Finset.mem_image_of_mem e (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))
  have hf : (F n : Set ι) ⊆ D := by
    intro j hj
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp hj
    exact he.symm ▸ mem_range_self k
  exact ⟨y, hyk, hmiss _ _ hm _ hy, hcl 0 _ hf (mem_iUnion₂.mpr ⟨_, hm, mem_image_of_mem _ hy⟩)⟩

private abbrev History (X : Type*) [TopologicalSpace X] :=
  {s : (ℕ → Set (Set X)) × ℕ // ∀ i < s.2, Legal .compact (s.1 i)}

private def startHistory : History X := ⟨(fun _ ↦ ∅, 0), by simp⟩

private def nextHistory (s : History X) (V : {U : Set (Set X) // Legal .compact U}) :
    History X :=
  ⟨(extend s.val.1 s.val.2 V.val, s.val.2 + 1), by
    intro i hi
    change Legal .compact (extend s.val.1 s.val.2 V.val i)
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
    · rw [extend_of_lt h]
      exact s.property _ h
    rw [h, extend_of_le le_rfl]
    exact V.property⟩

private theorem escapes_history (F : (ℕ → Set (Set X)) → ℕ → Set (Set X))
    (hF : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n)
    (hw : ∀ U, (∀ n, Legal .compact (U n)) → Covers .compact (⋃ n, F U n))
    {K : Set X} (hk : IsCompact K) {D : Set (History X)} (h0 : startHistory ∈ D)
    (hnext : ∀ s ∈ D, ∃ V : {U : Set (Set X) // Legal .compact U},
      ¬ K ⊆ ⋃₀ F (extend s.val.1 s.val.2 V.val) s.val.2 ∧ nextHistory s V ∈ D) :
    False := by
  choose V he hd using fun s : D ↦ hnext _ s.property
  let s : ℕ → D := Nat.rec ⟨startHistory, h0⟩ (fun _ a ↦ ⟨nextHistory a.val (V a), hd a⟩)
  let U (n) := (V (s n)).val
  have hlen (n) : (s n).val.val.2 = n := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg Nat.succ ih
  have hstep (n) : (s (n + 1)).val.val.1 = extend (s n).val.val.1 n (U n) := by
    change extend _ (s n).val.val.2 _ = _
    rw [hlen n]
  have hplay (n) (i) (hi : i < n) : (s n).val.val.1 i = U i := by
    induction n with
    | zero => exact (Nat.not_lt_zero i hi).elim
    | succ n ih =>
      rw [hstep]
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
      · rw [extend_of_lt h, ih h]
      exact extend_of_le le_rfl
  obtain ⟨W, hW, hkw⟩ := hw U (fun n ↦ (V (s n)).property) K hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hW
  have hm := he (s n)
  rw [hlen] at hm
  apply hm
  rw [← hstep, ← hF U _ n (fun i hi ↦ (hplay _ _ (Nat.lt_succ_of_le hi)).symm)]
  exact hkw.trans (subset_sUnion_of_mem hn)

-- Points covered by the finite response no matter which legal move comes next.
private def compulsory (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (s : History X) : Set X :=
  {y | ∀ U, Legal .compact U → y ∈ ⋃₀ F (extend s.val.1 s.val.2 U) s.val.2}

private theorem compulsory_relative (F : (ℕ → Set (Set X)) → ℕ → Set (Set X))
    (hw : ∀ U, (∀ n, Legal .compact (U n)) →
      ∀ n, F U n ⊆ U n ∧ (F U n).Finite) (s : History X) :
    WayBelowOpen (compulsory F s) univ := by
  apply wayBelowOpen_univ_of_relative
  intro U hu
  by_cases he : univ ∈ unions U
  · obtain ⟨V, hv, hf, hV⟩ := he
    exact ⟨V, hv, hf, hV.symm ▸ subset_univ _⟩
  have hl := unions_legal (k := .compact) (fun _ hs ↦ hs) hu he
  have hlegal (i) : Legal .compact (extend s.val.1 s.val.2 (unions U) i) := by
    rcases lt_or_ge i s.val.2 with hi | hi
    · rw [extend_of_lt hi]
      exact s.property i hi
    rw [extend_of_le hi]
    exact hl
  obtain ⟨hs, hf⟩ := hw _ hlegal s.val.2
  rw [extend_of_le le_rfl] at hs
  obtain ⟨V, hv, hfin, hsub⟩ := flatten_finite hs hf
  exact ⟨V, hv, hfin, fun _ hx ↦ hsub (hx _ hl)⟩

-- The game only needs a class of countable tests admitting compact diagonals.
private theorem relative_meets_tests (h : Wins .compact .fin .history X) (x : X)
    (P : Set X → Prop)
    (hd : ∀ S : ℕ → Set X, (∀ n, (S n).Countable ∧ P (S n) ∧
      ∀ y ∈ S n, x ∉ closure ({y} : Set X)) →
      ∃ K : Set X, IsCompact K ∧ {n | (S n ∩ K).Nonempty}.Infinite) :
    ∃ V, WayBelowOpen V univ ∧ saturation {x} ⊆ V ∧
      ∀ E : Set X, E ⊆ Vᶜ → E.Countable → ¬ P E := by
  classical
  by_contra hn
  obtain ⟨F, hF, hw⟩ := h.out
  let B := compulsory F
  have hb := compulsory_relative F fun U hU ↦ (hw U hU).1
  let A (I : Finset (History X)) :=
    saturation ({x} : Set X) ∪ ⋃ s ∈ (I : Set (History X)), B s
  have ha (I) : WayBelowOpen (A I) univ := by
    refine ⟨subset_univ _, fun U ho hc ↦ ?_⟩
    have hx : saturation ({x} : Set X) ⊆ ⋃ W ∈ U, W := by
      rw [← sUnion_eq_biUnion]
      exact (subset_univ _).trans hc
    obtain ⟨V, hv, hf, hcov⟩ :=
      (IsCompact.saturation isCompact_singleton).elim_finite_subcover_image
        (c := id) ho hx
    choose W hW hfin hs using fun s ↦ (hb s).2 _ ho hc
    refine ⟨V ∪ ⋃ s ∈ (I : Set (History X)), W s, union_subset hv (iUnion₂_subset fun s _ ↦ hW s),
      hf.union (I.finite_toSet.biUnion fun s _ ↦ hfin s), union_subset ?_ ?_⟩
    · exact (show saturation ({x} : Set X) ⊆ ⋃₀ V by
        simpa only [id_eq, sUnion_eq_biUnion] using hcov).trans (sUnion_mono subset_union_left)
    exact iUnion₂_subset fun s hsi ↦ (hs s).trans (sUnion_mono (fun _ h ↦
      Or.inr (mem_iUnion₂.mpr ⟨s, hsi, h⟩)))
  have hbad (I) : ∃ E ⊆ (A I)ᶜ, E.Countable ∧ P E := by
    by_contra! hE
    exact hn ⟨A I, ha I, subset_union_left, hE⟩
  choose E he hc hx using hbad
  have hmiss (I) (s) (hs : s ∈ I) (y) (hy : y ∈ E I) : y ∉ B s :=
    fun h ↦ he I hy (.inr (mem_iUnion₂.mpr ⟨s, hs, h⟩))
  have hdiag (g : ℕ → Finset (History X)) :=
    hd (E ∘ g) fun n ↦ ⟨hc _, hx _, fun y hy h ↦ he (g n) hy
      (.inl (mem_saturation_iff.mpr ⟨x, rfl, h⟩))⟩
  have reply (s : History X) (y : X) (hy : y ∉ B s) :
      ∃ V : {U : Set (Set X) // Legal .compact U},
        y ∉ ⋃₀ F (extend s.val.1 s.val.2 V.val) s.val.2 := by
    obtain ⟨U, hU⟩ := not_forall.mp hy
    obtain ⟨hl, hm⟩ := not_imp.mp hU
    exact ⟨⟨U, hl⟩, hm⟩
  let T (s : History X) (y : X) :=
    if hy : y ∉ B s then nextHistory s (reply s y hy).choose else s
  obtain ⟨K, D, hk, h0, hs⟩ := choose_continuations startHistory B T E hc hmiss hdiag
  apply escapes_history F (fun U V n h ↦ hF U V n h) (fun U hu ↦ (hw U hu).2) hk h0
  intro s hsd
  obtain ⟨y, hy, hm, ht⟩ := hs s hsd
  rw [show T s y = _ from dite_eq_left hm] at ht
  exact ⟨_, fun hsub ↦ (reply s y hm).choose_spec (hsub hy), ht⟩

private theorem relative_at_of_diagonal (h : Wins .compact .fin .history X) (x : X)
    (ht : ∀ T : Set X, x ∈ closure T → ∃ E ⊆ T, E.Countable ∧ x ∈ closure E)
    (hd : ∀ S : ℕ → Set X, (∀ n, (S n).Countable ∧ x ∈ closure (S n) ∧
      ∀ y ∈ S n, x ∉ closure ({y} : Set X)) →
      ∃ K : Set X, IsCompact K ∧ {n | (S n ∩ K).Nonempty}.Infinite) :
    ∃ V ∈ 𝓝 x, WayBelowOpen V univ := by
  obtain ⟨V, hv, -, he⟩ := relative_meets_tests h x (fun S ↦ x ∈ closure S) hd
  refine ⟨V, ?_, hv⟩
  rw [← mem_interior_iff_mem_nhds, interior_eq_compl_closure_compl]
  intro hx
  obtain ⟨E, hE, hc, hx'⟩ := ht _ hx
  exact he E hE hc hx'

/-- Countable fan tightness at a point suffices for a relatively compact
neighbourhood in a compactly coherent, strategically k-Menger space. -/
theorem relative_at_of_fanTightness [CompactlyCoherentSpace X]
    (h : Wins .compact .fin .history X) (x : X)
    (hfan : ∀ S : ℕ → Set X, (∀ n, x ∈ closure (S n)) →
      ∃ B : ℕ → Set X, (∀ n, B n ⊆ S n) ∧ (∀ n, (B n).Finite) ∧ x ∈ closure (⋃ n, B n)) :
    ∃ V ∈ 𝓝 x, WayBelowOpen V univ := by
  apply relative_at_of_diagonal h x
  · intro T ht
    obtain ⟨B, hs, hf, hc⟩ := hfan (fun _ ↦ T) (fun _ ↦ ht)
    exact ⟨_, iUnion_subset hs, countable_iUnion fun n ↦ (hf n).countable, hc⟩
  intro S hs
  obtain ⟨B, hb, hf, hc⟩ := hfan S (fun n ↦ (hs n).2.1)
  by_contra! hn
  let D := ⋃ n, ⋃ y ∈ B n, closure ({y} : Set X)
  have hd : IsClosed D := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ ?_
    let I := {n | (S n ∩ saturation K).Nonempty}
    have hi : I.Finite := hn _ (IsCompact.saturation hk)
    let C := ⋃ n ∈ I, ⋃ y ∈ B n, closure ({y} : Set X)
    have he : (Subtype.val : K → X) ⁻¹' D = Subtype.val ⁻¹' C := by
      ext z
      constructor
      · intro hz
        obtain ⟨n, hy⟩ := mem_iUnion.mp (show z.val ∈ D from hz)
        obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp hy
        have hn : n ∈ I := ⟨y, hb n hy, mem_saturation_iff.mpr ⟨z.val, z.property, he⟩⟩
        exact mem_iUnion₂.mpr ⟨n, hn, mem_iUnion₂.mpr ⟨y, hy, he⟩⟩
      intro hz
      obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp (show z.val ∈ C from hz)
      exact mem_iUnion.mpr ⟨n, hn⟩
    rw [he]
    exact (hi.isClosed_biUnion fun n _ ↦ (hf n).isClosed_biUnion fun _ _ ↦
      isClosed_closure).preimage continuous_subtypeVal
  have hsub : (⋃ n, B n) ⊆ D := by
    intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨y, hn, subset_closure rfl⟩⟩
  obtain ⟨n, hy⟩ := mem_iUnion.mp (closure_minimal hsub hd hc)
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp hy
  exact (hs n).2.2 _ (hb n hy) hx

variable [FrechetUrysohnSpace X] [Alpha.Space .four X]

/-- Every point of a strategically k-Menger Fréchet–Urysohn α₄ space has a
neighbourhood covered by finitely many members of any open cover of the space. -/
theorem relative_at_of_frechet_alphaFour (h : Wins .compact .fin .history X) (x : X) :
    ∃ V ∈ 𝓝 x, WayBelowOpen V univ := by
  apply relative_at_of_diagonal h x
  · intro T ht
    obtain ⟨f, hf, he⟩ := mem_closure_iff_seq_limit.mp ht
    exact ⟨range f, range_subset_iff.mpr hf, countable_range _,
      mem_closure_iff_seq_limit.mpr ⟨f, mem_range_self, he⟩⟩
  intro S hs
  choose f hf he using fun n ↦ mem_closure_iff_seq_limit.mp (hs n).2.1
  have hi (n) : (range (f n)).Infinite := by
    intro hfin
    let C := ⋃ y ∈ range (f n), closure ({y} : Set X)
    have hc : IsClosed C := hfin.isClosed_biUnion fun _ _ ↦ isClosed_closure
    have hx : x ∈ C := hc.mem_of_tendsto (he n)
      (Eventually.of_forall fun i ↦ mem_iUnion₂.mpr ⟨_, mem_range_self i, subset_closure rfl⟩)
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
    exact (hs n).2.2 _ (range_subset_iff.mpr (hf n) hy) hxy
  have hconv (n) : Alpha.Converges x (range (f n)) := by
    intro U hu
    have hfin : (f n ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact he n hu)
    exact (hfin.image (f n)).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)
  obtain ⟨A, -, -, -, ha, hhit⟩ := Alpha.Space.out (k := .four) x (fun n ↦ range (f n))
    (fun n ↦ ⟨countable_range _, hi n, hconv n⟩) (by simp)
  have ht : Tendsto (Subtype.val : A → X) cofinite (𝓝 x) := by
    intro U hu
    exact mem_cofinite.mpr (((ha U hu).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  refine ⟨_, ht.isCompact_insert_range_of_cofinite, ?_⟩
  apply Set.Infinite.mono _ hhit
  rintro n ⟨y, hy, hya⟩
  exact ⟨y, range_subset_iff.mpr (hf n) hy, .inr ⟨⟨y, hya⟩, rfl⟩⟩

/-- In the Fréchet–Urysohn α₄ case the relative neighbourhoods give a
countable relatively compact cover. -/
theorem sigmaRelative_of_frechet_alphaFour (h : Wins .compact .fin .history X) :
    SigmaRelative X := by
  have : LindelofSpace X := menger_lindelof (point_of_finite_choices (k := .compact)
    (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton) (fun _ ↦ trivial) h.selection)
  rcases isEmpty_or_nonempty X with he | he
  · exact ⟨fun _ ↦ ∅, eq_univ_of_forall isEmptyElim,
      fun _ _ _ ↦ ⟨∅, empty_subset _, finite_empty, empty_subset _⟩⟩
  choose V hv hw using relative_at_of_frechet_alphaFour h
  obtain ⟨f, hf⟩ := (isLindelof_univ (X := X)).indexed_countable_subcover
    (fun x ↦ interior (V x)) (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hv x)⟩)
  refine ⟨V ∘ f, univ_subset_iff.mp (hf.trans (iUnion_mono fun _ ↦ interior_subset)),
    fun n U hu ↦ (hw (f n)).2 U hu.2.1 ?_⟩
  intro x _
  obtain ⟨u, hU, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
  exact ⟨u, hU, hx rfl⟩

/-- Countable paracompactness gives a neighbourhood with compact closure
at each point of a strategically k-Menger Fréchet–Urysohn α₄ space. -/
theorem locallyRelative_of_frechet_alphaFour [CountablyParacompactSpace X]
    (h : Wins .compact .fin .history X) : LocallyRelativelyCompactSpace X := by
  have : LindelofSpace X := menger_lindelof (point_of_finite_choices (k := .compact)
    (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton) (fun _ ↦ trivial) h.selection)
  have : ParacompactSpace X := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  constructor
  intro x
  obtain ⟨V, hv, hw⟩ := relative_at_of_frechet_alphaFour h x
  exact ⟨interior V, isOpen_interior, mem_interior_iff_mem_nhds.mpr hv,
    (WayBelowOpen.mono interior_subset hw subset_rfl).isCompact_closure_of_paracompact⟩

/-- The k-Rothberger property turns the relative neighbourhoods in a
strategically k-Menger Fréchet–Urysohn α₄ space into compact ones. -/
theorem weaklyLocallyCompact_of_frechet_alphaFour (h : Wins .compact .fin .history X)
    (hr : Wins .compact .one .sequence X) : WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨V, hv, hw⟩ := relative_at_of_frechet_alphaFour h x
  obtain ⟨K, hk, hs⟩ := CompactBounds.of_kOne h hr V hw
  exact ⟨K, hk, mem_of_superset hv hs⟩

end TopologyByExample.CoverGames
