/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SmallClasses
import Mathlib.Topology.Separation.GDelta

/-!
# Deleting sets with countable closure from open subsets of an interval

Refine the topology of a compact real interval by making all subsets of
countable closed sets closed. The refinement is anticompact, since each
ordinary convergent sequence has closed discrete range. Every open cover
has a finite selection covering all but countably many points, and a
countable closed refinement. This gives a subparacompact strategically
Menger space which fails the Rothberger property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CountableClosureInterval

/-- The interval with its ordinary topology. -/
abbrev J := Icc (0 : ℝ) 5

/-- The same points, with a finer topology. -/
structure Space where
  /-- The corresponding point of the ordinary interval. -/
  val : J

open Space

instance : Nontrivial Space :=
  ⟨⟨⟨0, by norm_num⟩⟩, ⟨⟨5, by norm_num⟩⟩, fun h ↦ by
    have : (0 : ℝ) = 5 := congrArg (fun x : Space ↦ x.val.val) h
    norm_num at this⟩

instance : TopologicalSpace Space where
  IsOpen W := ∀ p ∈ W, ∃ U C : Set J, IsOpen U ∧ p.val ∈ U ∧ IsClosed C ∧ C.Countable ∧
    val ⁻¹' (U \ C) ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, ∅, isOpen_univ, trivial, isClosed_empty, countable_empty,
    subset_univ _⟩
  isOpen_inter _ _ hs ht p hp := by
    obtain ⟨U, C, ho, hm, hc, hC, hsub⟩ := hs p hp.1
    obtain ⟨V, D, hv, hn, hd, hD, hsub'⟩ := ht p hp.2
    exact ⟨U ∩ V, C ∪ D, ho.inter hv, ⟨hm, hn⟩, hc.union hd, hC.union hD, fun _ h ↦
      ⟨hsub ⟨h.1.1, fun he ↦ h.2 (Or.inl he)⟩, hsub' ⟨h.1.2, fun he ↦ h.2 (Or.inr he)⟩⟩⟩
  isOpen_sUnion S hs p hp := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hp
    obtain ⟨U, C, ho, hx, hc, hC, hsub⟩ := hs W hw p hm
    exact ⟨U, C, ho, hx, hc, hC, hsub.trans (subset_sUnion_of_mem hw)⟩

/-- The identity to the ordinary interval is continuous. -/
theorem continuous_val : Continuous val :=
  continuous_def.mpr fun U ho _ hm ↦ ⟨U, ∅, ho, hm, isClosed_empty, countable_empty,
    preimage_mono sdiff_subset⟩

instance : T2Space Space :=
  T2Space.of_injective_continuous (fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h) continuous_val

private theorem closed_subset {C : Set J} (hc : IsClosed C) (hC : C.Countable)
    {S : Set Space} (hs : S ⊆ val ⁻¹' C) : IsClosed S := by
  apply isOpen_compl_iff.mp
  exact fun _ _ ↦ ⟨univ, C, isOpen_univ, trivial, hc, hC, fun _ hy h ↦ hy.2 (hs h)⟩

/-- Any infinite subset contains an infinite closed discrete subset. -/
theorem anticompact : AnticompactSpace Space where
  finite_of_isCompact K hK := by
    by_contra hi
    let u (n : ℕ) := ((Set.Infinite.natEmbedding K hi) n).val
    have hu : Function.Injective u :=
      Subtype.val_injective.comp (Set.Infinite.natEmbedding K hi).injective
    obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq (val ∘ u)
    let S := range (u ∘ φ)
    have hs : S ⊆ K := range_subset_iff.mpr fun n ↦ (Set.Infinite.natEmbedding K hi (φ n)).property
    have hcl (A : Set Space) (ha : A ⊆ S) : IsClosed A := by
      refine closed_subset hx.isCompact_insert_range.isClosed ((countable_range _).insert _) ?_
      intro p hp
      obtain ⟨n, rfl⟩ := ha hp
      exact mem_insert_of_mem _ (mem_range_self n)
    have hd : IsDiscrete S := isDiscrete_iff_forall_mem_exists_isClosed.mpr fun A ha ↦
      ⟨A, hcl A ha, inter_eq_self_of_subset_left ha⟩
    exact (infinite_range_of_injective (hu.comp hφ.injective))
      ((hK.of_isClosed_subset (hcl S Subset.rfl) hs).finite hd)

/-- The original interval is a continuous image, so the Rothberger property fails. -/
theorem not_rothberger : ¬ CoverGames.Wins .point .one .sequence Space :=
  CoverGames.not_rothberger_of_interval (continuous_subtypeVal.comp continuous_val)
    fun t ht ↦ ⟨⟨⟨t, ht⟩⟩, rfl⟩

private theorem select {U : Set (Set Space)} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ (s : Finset J) (W : J → Set Space) (B : J → Set J),
      (∀ x, W x ∈ U ∧ IsOpen (B x) ∧ val ⁻¹' B x ⊆ W x) ∧
      (⋃ x ∈ s, val ⁻¹' B x)ᶜ.Countable := by
  choose W hw hx using fun x : J ↦ Refinements.member hc (mk x)
  choose V C hv hm hC hcount hs using fun x ↦ ho (W x) (hw x) _ (hx x)
  obtain ⟨s, hcov⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  refine ⟨s, W, fun x ↦ V x \ C x, fun x ↦ ⟨hw x, (hv x).sdiff (hC x), hs x⟩, ?_⟩
  have hi : Function.Injective val := fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h
  refine ((s.finite_toSet.countable.biUnion fun x _ ↦ hcount x).preimage hi).mono ?_
  intro y hy
  obtain ⟨x, hxs, hyx⟩ := mem_iUnion₂.mp (hcov (mem_univ y.val))
  refine mem_iUnion₂.mpr ⟨x, hxs, ?_⟩
  exact Classical.byContradiction fun h ↦ hy (mem_iUnion₂.mpr ⟨x, hxs, hyx, h⟩)

open CoverGames

/-- A finite first move leaves at most countably many points, which can then be
covered one per turn. -/
theorem strategically_menger : Wins .point .fin .history Space := by
  classical
  have aux (U : Set (Set Space)) (hu : Legal .point U) :
      ∃ (T : Set (Set Space)) (g : ℕ → Space), T ⊆ U ∧ T.Finite ∧ (⋃₀ T)ᶜ ⊆ range g := by
    have hc : ⋃₀ U = univ := eq_univ_of_forall fun x ↦ by
      obtain ⟨u, hm, hx⟩ := pick x U hu
      exact mem_sUnion.mpr ⟨u, hm, hx⟩
    obtain ⟨s, W, B, hW, hcount⟩ := select hu.2.1 hc
    obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hcount
    refine ⟨W '' (s : Set J), g, image_subset_iff.mpr fun x _ ↦ (hW x).1,
      s.finite_toSet.image W, ?_⟩
    intro x hx
    apply hg
    intro h
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
    exact hx (mem_sUnion.mpr ⟨W y, mem_image_of_mem _ hy, (hW y).2.2 hxy⟩)
  choose! T g hs hf hg using aux
  choose! f hmem hhit using pick (X := Space)
  let F (U : ℕ → Set (Set Space)) : ℕ → Set (Set Space)
    | 0 => T (U 0)
    | n + 1 => {f (g (U 0) n) (U (n + 1))}
  refine ⟨F, ?_, fun U hu ↦ ⟨?_, ?_⟩⟩
  · intro U V n he
    cases n with
    | zero => simp only [F, he 0 le_rfl]
    | succ n => simp only [F, he 0 (Nat.zero_le _), he (n + 1) le_rfl]
  · rintro (_ | n)
    · exact ⟨hs _ (hu _), hf _ (hu _)⟩
    exact ⟨singleton_subset_iff.mpr (hmem _ _ (hu _)), finite_singleton _⟩
  rintro _ ⟨x, rfl⟩
  by_cases hx : x ∈ ⋃₀ T (U 0)
  · obtain ⟨u, hm, hx⟩ := mem_sUnion.mp hx
    exact ⟨u, mem_iUnion.mpr ⟨0, hm⟩, singleton_subset_iff.mpr hx⟩
  obtain ⟨n, rfl⟩ := hg _ (hu 0) hx
  exact ⟨_, mem_iUnion.mpr ⟨n + 1, rfl⟩, singleton_subset_iff.mpr (hhit _ _ (hu _))⟩

private theorem closed_pieces {B : Set J} (ho : IsOpen B) :
    ∃ F : ℕ → Set Space, (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = val ⁻¹' B := by
  obtain ⟨G, hg, he⟩ := ho.isClosed_compl.isGδ.eq_iInter_nat
  refine ⟨fun n ↦ val ⁻¹' (G n)ᶜ, fun n ↦ (hg n).isClosed_compl.preimage continuous_val, ?_⟩
  rw [← preimage_iUnion, ← compl_iInter, ← he, compl_compl]

/-- A countable closed refinement exists by taking the ordinary open pieces and
adding singletons for the remaining countable set. -/
theorem subparacompact : SubparacompactSpace Space := by
  classical
  constructor
  intro U ho hc
  obtain ⟨s, W, B, hW, hcount⟩ := select ho hc
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hcount
  choose F hf he using fun x ↦ closed_pieces (hW x).2.1
  let ι := (s × ℕ) ⊕ ℕ
  let A : ι → Set Space
    | .inl (x, n) => F x.val n
    | .inr n => {g n}
  have hA : ∀ i, IsClosed (A i) ∧ ∃ u ∈ U, A i ⊆ u := by
    rintro (⟨x, n⟩ | n)
    · refine ⟨hf _ _, W x.val, (hW _).1, ?_⟩
      refine Subset.trans ?_ (hW x.val).2.2
      rw [← he]
      exact subset_iUnion (F x.val) n
    obtain ⟨u, hu, hx⟩ := Refinements.member hc (g n)
    exact ⟨isClosed_singleton, u, hu, singleton_subset_iff.mpr hx⟩
  have hcov (p : Space) : ∃ i, p ∈ A i := by
    by_cases hp : p ∈ ⋃ x ∈ s, val ⁻¹' B x
    · obtain ⟨x, hx, hp⟩ := mem_iUnion₂.mp hp
      rw [← he] at hp
      obtain ⟨n, hn⟩ := mem_iUnion.mp hp
      exact ⟨.inl (⟨x, hx⟩, n), hn⟩
    obtain ⟨n, rfl⟩ := hg hp
    exact ⟨.inr n, rfl⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  choose u hu hs using fun i ↦ (hA i).2
  let V (i : ι) := insert (u i) ((fun v ↦ v \ A i) '' U)
  refine ⟨fun n ↦ V (e n), fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ho _ (hu _)
    exact (ho _ hv).sdiff (hA _).1
  · refine eq_univ_of_forall fun p ↦ mem_sUnion.mpr ?_
    by_cases hp : p ∈ A (e n)
    · exact ⟨_, Or.inl rfl, hs _ hp⟩
    obtain ⟨w, hw, h⟩ := Refinements.member hc p
    exact ⟨_, Or.inr ⟨w, hw, rfl⟩, h, hp⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ⟨_, hu _, Subset.rfl⟩
    exact ⟨v, hv, sdiff_subset⟩
  intro p
  obtain ⟨i, hi⟩ := hcov p
  obtain ⟨n, rfl⟩ := he i
  have eq {v : Set Space} (hv : v ∈ V (e n)) (hp : p ∈ v) : v = u (e n) := by
    rcases hv with h | ⟨w, _, rfl⟩
    · exact h
    exact (hp.2 hi).elim
  exact ⟨n, fun _ ha _ hb ↦ (eq ha.1 ha.2).trans (eq hb.1 hb.2).symm⟩

end TopologyByExample.CountableClosureInterval
