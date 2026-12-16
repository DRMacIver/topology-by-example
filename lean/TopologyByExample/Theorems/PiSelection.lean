/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Theorems.CoverGames

/-!
# Moving between point, finite and compact targets in selection games

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {k : Kind} {m : Memory}

private theorem compact_iff_omega [AnticompactSpace X] (U : Set (Set X)) :
    Covers .compact U ↔ Covers .omega U :=
  ⟨fun h s hs ↦ h s (show s.Finite from hs).isCompact,
   fun h s hs ↦ h s (AnticompactSpace.finite_of_isCompact s hs)⟩

private theorem legal_iff_omega [AnticompactSpace X] (U : Set (Set X)) :
    Legal .compact U ↔ Legal .omega U := by
  simp [Legal, compact_iff_omega]

/-- In an anticompact space the two countable subcover problems coincide. -/
theorem kLindelof_of_anticompact [AnticompactSpace X] (h : CountableSubcover .omega X) :
    CountableSubcover .compact X where
  out U hU := by
    obtain ⟨V, hs, hc, hv⟩ := h.out U ((legal_iff_omega U).mp hU)
    exact ⟨V, hs, hc, (compact_iff_omega V).mpr hv⟩

/-- Enumerate the centres of a countable cover by least neighbourhoods. -/
theorem markov_of_alexandrov_lindelof [AlexandrovDiscrete X] [LindelofSpace X] :
    Wins .point .one .current X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact markov_of_countable
  | inr h =>
    obtain ⟨s, hs, hc⟩ := isLindelof_univ.elim_countable_subcover
      (fun x : X ↦ nhdsKer {x}) (fun _ ↦ isOpen_nhdsKer)
      (fun x _ ↦ mem_iUnion.mpr ⟨x, subset_nhdsKer rfl⟩)
    obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hs
    apply markov_of_sequence f
    intro x
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    obtain ⟨n, rfl⟩ := hf hy
    exact ⟨n, fun _ ho hmem ↦ nhdsKer_singleton_subset_iff_mem_nhds.mpr
      (ho.mem_nhds hmem) hx⟩

private def unions (U : Set (Set X)) : Set (Set X) :=
  {u | ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = u}

private theorem unions_legal (hk : ∀ s : Set X, k.target s → IsCompact s)
    {U : Set (Set X)} (h : Legal .point U) (hn : univ ∉ unions U) : Legal k (unions U) := by
  refine ⟨⟨_, ∅, empty_subset _, finite_empty, rfl⟩, ?_, fun _ ↦ hn, ?_⟩
  · rintro _ ⟨V, hv, -, rfl⟩
    exact isOpen_sUnion fun u hu ↦ h.2.1 u (hv hu)
  · intro s hs
    have hcov : s ⊆ ⋃ u ∈ U, u := by
      intro x _
      obtain ⟨u, hu, hx⟩ := h.2.2.2 {x} ⟨x, rfl⟩
      exact mem_iUnion₂.mpr ⟨u, hu, hx rfl⟩
    obtain ⟨V, hv, hf, hc⟩ := (hk s hs).elim_finite_subcover_image (c := id) h.2.1 hcov
    exact ⟨_, ⟨V, hv, hf, rfl⟩, by simpa only [id_eq, sUnion_eq_biUnion] using hc⟩

omit [TopologicalSpace X] in
private theorem flatten_finite {U W : Set (Set X)} (h : W ⊆ unions U) (hf : W.Finite) :
    ∃ V ⊆ U, V.Finite ∧ ⋃₀ W ⊆ ⋃₀ V := by
  choose A ha hb he using fun w : W ↦ show ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = w.val from h w.property
  have := hf.to_subtype
  refine ⟨⋃ w, A w, iUnion_subset ha, finite_iUnion hb, ?_⟩
  rintro x ⟨w, hw, hx⟩
  exact sUnion_mono (subset_iUnion A ⟨w, hw⟩) ((he ⟨w, hw⟩).symm ▸ hx)

private theorem point_of_finite_choices (hk : ∀ s : Set X, k.target s → IsCompact s)
    (hs : ∀ x : X, k.target {x}) (hm : ∀ n, m.sees n n) (h : Wins k .fin m X) :
    Wins .point .fin m X := by
  classical
  obtain ⟨F, he, hw⟩ := h.out
  by_cases ht : ∀ U : Set (Set X), Legal .point U → univ ∈ unions U
  · choose! V hv hf hc using fun U hu ↦
      show ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = univ from ht U hu
    refine ⟨fun U n ↦ V (U n), fun U W n e ↦ congrArg V (e n (hm n)), fun U hu ↦
      ⟨fun n ↦ ⟨hv _ (hu n), hf _ (hu n)⟩, ?_⟩⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu', hx⟩ := (show x ∈ ⋃₀ V (U 0) from (hc _ (hu 0)).symm ▸ mem_univ x)
    exact ⟨u, mem_iUnion.mpr ⟨0, hu'⟩, singleton_subset_iff.mpr hx⟩
  push Not at ht
  obtain ⟨D, hd, hn⟩ := ht
  let T (U : Set (Set X)) := if univ ∈ unions U then unions D else unions U
  have hl (U : Set (Set X)) (hu : Legal .point U) : Legal k (T U) := by
    unfold T
    split_ifs with e
    · exact unions_legal hk hd hn
    · exact unions_legal hk hu e
  have hp (U W : Set (Set X)) (hw : W ⊆ T U) (hf : W.Finite) :
      ∃ V ⊆ U, V.Finite ∧ ⋃₀ W ⊆ ⋃₀ V := by
    unfold T at hw
    split_ifs at hw with e
    · obtain ⟨V, hv, hfin, heq⟩ := e
      exact ⟨V, hv, hfin, heq.symm ▸ subset_univ _⟩
    · exact flatten_finite hw hf
  choose! V hv hf hc using hp
  refine ⟨fun U n ↦ V (U n) (F (T ∘ U) n), ?_, fun U hu ↦ ?_⟩
  · intro U W n e
    exact congrArg₂ V (e n (hm n)) (he _ _ _ fun i hi ↦ congrArg T (e i hi))
  obtain ⟨hr, hcov⟩ := hw (T ∘ U) (fun n ↦ hl _ (hu n))
  refine ⟨fun n ↦ ⟨hv _ _ (hr n).1 (hr n).2, hf _ _ (hr n).1 (hr n).2⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu', hx⟩ := hcov {x} (hs x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
  obtain ⟨v, hv', hxv⟩ := hc _ _ (hr n).1 (hr n).2 (mem_sUnion.mpr ⟨u, hn, hx rfl⟩)
  exact ⟨v, mem_iUnion.mpr ⟨n, hv'⟩, singleton_subset_iff.mpr hxv⟩

/-- Finite unions turn a point cover without finite subcover into an ω-cover. -/
theorem menger_of_omega (h : Wins .omega .fin .sequence X) : Wins .point .fin .sequence X :=
  point_of_finite_choices (k := .omega) (fun s hs ↦ (show s.Finite from hs).isCompact)
    finite_singleton (fun _ ↦ trivial) h

/-- Finite unions turn a point cover without finite subcover into a k-cover. -/
theorem markovMenger_of_markovK (h : Wins .compact .fin .current X) :
    Wins .point .fin .current X :=
  point_of_finite_choices (k := .compact) (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton)
    (fun _ ↦ rfl) h

private def controls (V : Set (Set X)) (W : Set X) (n : ℕ) : Prop :=
  ∀ l : List X, l.length = n → (∀ x ∈ l, x ∈ W) → ∃ u ∈ V, ∀ x ∈ l, x ∈ u

private def relative (K : Set X) : Prop :=
  ∀ U : Set (Set X), Legal .point U → ∃ V ⊆ U, V.Finite ∧ K ⊆ ⋃₀ V

private theorem control (K : Set X) (hr : relative K) (n : ℕ) (U : Set (Set X))
    (ho : ∀ u ∈ U, IsOpen u) (hc : Covers .omega U) :
    ∃ V ⊆ U, V.Finite ∧ ∃ W, K ⊆ W ∧ (IsCompact K → IsOpen W) ∧ controls V W n := by
  induction n generalizing U with
  | zero =>
    obtain ⟨u, hu, -⟩ := hc ∅ finite_empty
    refine ⟨{u}, singleton_subset_iff.mpr hu, finite_singleton _, univ, subset_univ _,
      fun _ ↦ isOpen_univ, fun l hl _ ↦ ⟨u, rfl, ?_⟩⟩
    simp [List.length_eq_zero_iff.mp hl]
  | succ n ih =>
    have h (x : X) : Covers .omega {u ∈ U | x ∈ u} := by
      intro s hs
      obtain ⟨u, hu, he⟩ := hc (insert x s) ((show s.Finite from hs).insert x)
      exact ⟨u, ⟨hu, he (mem_insert _ _)⟩, (subset_insert _ _).trans he⟩
    choose V hv hf W hw hopen hctrl using fun x ↦
      ih {u ∈ U | x ∈ u} (fun u hu ↦ ho u hu.1) (h x)
    let J (x : X) := ⋂ u ∈ V x, u
    have hj (x : X) : IsOpen (J x) := (hf x).isOpen_biInter fun u hu ↦ ho u (hv x hu).1
    have hx (x : X) : x ∈ J x := mem_iInter₂.mpr fun _ hu ↦ (hv x hu).2
    obtain ⟨A, ha, hfa⟩ : ∃ A : Set X, A.Finite ∧ K ⊆ ⋃ x ∈ A, J x := by
      by_cases he : Nonempty X
      · obtain ⟨M, hm, hfm, hkm⟩ := hr (range J)
          ⟨range_nonempty _, forall_mem_range.mpr hj, by simp,
            by rintro _ ⟨x, rfl⟩; exact ⟨J x, mem_range_self _, singleton_subset_iff.mpr (hx x)⟩⟩
        choose a heq using fun u : M ↦ hm u.property
        have := hfm.to_subtype
        have hk : K ⊆ ⋃ x ∈ range a, J x := by
          intro x hK
          obtain ⟨u, hu, hxu⟩ := hkm hK
          exact mem_iUnion₂.mpr ⟨a ⟨u, hu⟩, mem_range_self _, (heq ⟨u, hu⟩).symm ▸ hxu⟩
        exact ⟨_, finite_range a, hk⟩
      · exact ⟨∅, finite_empty, fun x ↦ (he ⟨x⟩).elim⟩
    refine ⟨⋃ i ∈ A, V i, iUnion₂_subset fun i _ u hu ↦ (hv i hu).1,
      ha.biUnion (fun i _ ↦ hf i), (⋃ i ∈ A, J i) ∩ ⋂ i ∈ A, W i,
      subset_inter hfa (subset_iInter₂ fun i _ ↦ hw i), fun hk ↦
        (isOpen_biUnion fun i _ ↦ hj i).inter (ha.isOpen_biInter fun i _ ↦ hopen i hk), ?_⟩
    rintro (_ | ⟨x, l⟩) hl hs
    · simp at hl
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs x (by simp)).1
    obtain ⟨u, hu, hux⟩ := hctrl i l (by simpa using hl) fun y hy ↦
      mem_iInter₂.mp (hs y (by simp [hy])).2 i hi
    refine ⟨u, mem_iUnion₂.mpr ⟨i, hi, hu⟩, fun y hy ↦ ?_⟩
    rcases List.mem_cons.mp hy with rfl | hy
    · exact mem_iInter₂.mp hxi u hu
    · exact hux y hy

private theorem compact_relative {K : Set X} (h : IsCompact K) : relative K := by
  intro U hu
  have hcov : K ⊆ ⋃ u ∈ U, u := by
    intro x _
    obtain ⟨u, hm, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    exact mem_iUnion₂.mpr ⟨u, hm, hx rfl⟩
  obtain ⟨V, hv, hf, hc⟩ := h.elim_finite_subcover_image (c := id) hu.2.1 hcov
  exact ⟨V, hv, hf, by simpa only [id_eq, sUnion_eq_biUnion] using hc⟩

private theorem thin_lists (h : CountableSubcover .compact X) (n : ℕ)
    {U : Set (Set X)} (hu : Legal .omega U) :
    ∃ V ⊆ U, V.Countable ∧ controls V univ n := by
  let A := {W : Set X | IsOpen W ∧ ∃ V ⊆ U, V.Finite ∧ controls V W n}
  have ha : Covers .compact A := by
    intro K hk
    obtain ⟨V, hv, hf, W, hw, ho, hc⟩ := control K (compact_relative hk) n U hu.2.1 hu.2.2.2
    exact ⟨W, ⟨ho hk, V, hv, hf, hc⟩, hw⟩
  by_cases ht : univ ∈ A
  · obtain ⟨-, V, hv, hf, hc⟩ := ht
    exact ⟨V, hv, hf.countable, hc⟩
  obtain ⟨W, hw, -⟩ := ha ∅ isCompact_empty
  obtain ⟨B, hb, hbc, hcov⟩ := h.out A ⟨⟨W, hw⟩, fun _ hx ↦ hx.1, fun _ ↦ ht, ha⟩
  choose V hv hf hc using fun W : B ↦ (hb W.property).2
  have := hbc.to_subtype
  refine ⟨⋃ i, V i, iUnion_subset hv, countable_iUnion fun i ↦ (hf i).countable, ?_⟩
  intro l hl _
  obtain ⟨W, hW, hsub⟩ := hcov {x | x ∈ l} l.finite_toSet.isCompact
  obtain ⟨u, hu, hx⟩ := hc ⟨W, hW⟩ l hl (fun _ h ↦ hsub h)
  exact ⟨u, mem_iUnion.mpr ⟨_, hu⟩, hx⟩

/-- A k-Lindelöf space has countable ω-subcovers. -/
theorem omegaLindelof_of_k (h : CountableSubcover .compact X) :
    CountableSubcover .omega X where
  out U hu := by
    classical
    choose V hv hc he using fun n ↦ thin_lists h n hu
    refine ⟨⋃ n, V n, iUnion_subset hv, countable_iUnion hc, ?_⟩
    intro s hs
    let l := (show s.Finite from hs).toFinset.toList
    obtain ⟨u, hu', hsub⟩ := he l.length l rfl fun _ _ ↦ mem_univ _
    exact ⟨u, mem_iUnion.mpr ⟨_, hu'⟩, fun x hx ↦ hsub x (by simpa [l])⟩

/-- With finite compact sets, a Markov Menger strategy gives one for the k-game. -/
theorem markovK_of_anticompact [AnticompactSpace X] (h : Wins .point .fin .current X) :
    Wins .compact .fin .current X := by
  classical
  obtain ⟨s, hs, hr⟩ := (sigmaRelative_of_markov h).out
  let K (n : ℕ) := ⋃ i ∈ Iic n, s i
  have hk (n : ℕ) : relative (K n) := by
    intro U hu
    choose V hv hf hc using fun i ↦ hr i U hu
    exact ⟨⋃ i ∈ Iic n, V i, iUnion₂_subset fun i _ ↦ hv i,
      (finite_Iic n).biUnion (fun i _ ↦ hf i),
      iUnion₂_subset fun i hi ↦ (hc i).trans (sUnion_mono (fun _ h ↦ mem_iUnion₂.mpr ⟨i, hi, h⟩))⟩
  have hp (t : ℕ × ℕ) (U : Set (Set X)) (hu : Legal .compact U) :
      ∃ V ⊆ U, V.Finite ∧ controls V (K t.1) t.2 := by
    obtain ⟨V, hv, hf, W, hw, -, hc⟩ := control _ (hk t.1) t.2 U hu.2.1
      ((compact_iff_omega U).mp hu.2.2.2)
    exact ⟨V, hv, hf, fun l hl hh ↦ hc l hl fun x hx ↦ hw (hh x hx)⟩
  choose! V hv hf hc using hp
  refine ⟨fun U n ↦ V n.unpair (U n), fun _ _ n he ↦ congrArg _ (he n rfl),
    fun U hu ↦ ⟨fun n ↦ ⟨hv _ _ (hu n), hf _ _ (hu n)⟩, ?_⟩⟩
  intro A hA
  have ha := AnticompactSpace.finite_of_isCompact _ hA
  choose f hf' using fun x ↦ mem_iUnion.mp (hs.symm ▸ mem_univ x : x ∈ ⋃ i, s i)
  obtain ⟨n, hn⟩ := (ha.image f).bddAbove
  let l := ha.toFinset.toList
  have hl (x : X) : x ∈ l ↔ x ∈ A := by simp [l]
  obtain ⟨u, hu', hx⟩ := hc (n, l.length) _ (hu (Nat.pair n l.length)) l rfl fun x hxl ↦
    mem_iUnion₂.mpr ⟨f x, hn (mem_image_of_mem f ((hl x).mp hxl)), hf' x⟩
  exact ⟨u, mem_iUnion.mpr ⟨Nat.pair n l.length, by simpa using hu'⟩,
    fun x hxa ↦ hx x ((hl x).mpr hxa)⟩

end TopologyByExample.CoverGames
