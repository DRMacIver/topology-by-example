/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CompactSplitting
import all TopologyByExample.Theorems.CoverGames

/-!
# Rothberger selections by splitting closed sets

A compact space too large to cover by single choices from a given
sequence of open covers admits a binary splitting tree of closed sets.
This also gives selections for small σ-compact and k-Rothberger spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X Y : Type*} [TopologicalSpace X]

namespace CompactChoices

private def Fails (e : Y → X) (F : Set Y) (U : ℕ → Set (Set X)) : Prop :=
  ∀ f : ℕ → Set X, (∀ n, f n ∈ U n) → ¬ F ⊆ ⋃ n, e ⁻¹' f n

private def Bad (e : Y → X) (F : Set Y) : Prop :=
  ∃ U : ℕ → Set (Set X), (∀ n, Legal .point (U n)) ∧ Fails e F U

private theorem nonempty (e : Y → X) (F : Set Y) (h : Bad e F) : F.Nonempty := by
  obtain ⟨U, hl, hf⟩ := h
  choose f hmem using fun n ↦ (hl n).1
  by_contra hn
  exact hf f hmem fun y hy ↦ (hn ⟨y, hy⟩).elim

private theorem remove {e : Y → X} {F : Set Y} {U : ℕ → Set (Set X)}
    (hl : ∀ n, Legal .point (U n)) (hf : Fails e F U)
    (f : ℕ → Set X) (hmem : ∀ n, f n ∈ U n) (m : ℕ) :
    Bad e (F \ ⋃ n < m, e ⁻¹' f n) := by
  refine ⟨fun n ↦ U (m + n), fun _ ↦ hl _, fun g hg hc ↦ ?_⟩
  let a (n : ℕ) := if n < m then f n else g (n - m)
  refine hf a (fun n ↦ ?_) fun y hy ↦ ?_
  · by_cases hn : n < m
    · simpa [a, hn] using hmem n
    · simpa [a, hn, Nat.add_sub_of_le (le_of_not_gt hn)] using hg (n - m)
  by_cases h : y ∈ ⋃ n < m, e ⁻¹' f n
  · obtain ⟨n, hn, hy'⟩ := mem_iUnion₂.mp h
    exact mem_iUnion.mpr ⟨n, by simpa [a, hn] using hy'⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hc ⟨hy, h⟩)
  exact mem_iUnion.mpr ⟨m + n, by simpa [a] using hn⟩

private theorem split [TopologicalSpace Y] [CompactSpace Y] {e : Y → X}
    (he : Continuous e) (F : Set Y)
    (hcl : IsClosed F) (hb : Bad e F) :
    ∃ G ⊆ F, IsClosed G ∧ Bad e G ∧ ∃ H ⊆ F, IsClosed H ∧ Bad e H ∧ Disjoint G H := by
  classical
  obtain ⟨U, hl, hf⟩ := hb
  by_contra hno
  have promote (G : Set Y) (hg : G ⊆ F) (hc : IsClosed G) (hb : Bad e G) :
      Fails e G U := by
    intro f hm hs
    have ho (n) := ((hl n).2.1 _ (hm n)).preimage he
    obtain ⟨s, h⟩ := hc.isCompact.elim_finite_subcover (fun n ↦ e ⁻¹' f n) ho hs
    let m := s.sup id + 1
    have openPrefix : IsOpen (⋃ n < m, e ⁻¹' f n) :=
      isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ho n
    refine hno ⟨G, hg, hc, hb, _, sdiff_subset, hcl.sdiff openPrefix,
      remove hl hf f hm m, disjoint_left.mpr fun y hy hz ↦ hz.2 ?_⟩
    obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp (h hy)
    exact mem_iUnion₂.mpr ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) hi), hiy⟩
  choose g hg using fun n ↦ (hl n).1
  have step (G : Set Y) (h : Fails e G U) (v : Set X) (hv : v ∈ U 0) :
      Bad e (G \ e ⁻¹' v) := by
    let f (n : ℕ) := if n = 0 then v else g n
    have hm (n) : f n ∈ U n := by
      by_cases hn : n = 0
      · simpa [f, hn] using hv
      · simpa [f, hn] using hg n
    simpa [Nat.lt_one_iff, f] using remove hl h f hm 1
  choose V hv hx using fun y : Y ↦ pick (e y) _ (hl 0)
  have ho (y) := ((hl 0).2.1 _ (hv y)).preimage he
  have shrink (s : Finset Y) : Fails e (F \ ⋃ y ∈ s, e ⁻¹' V y) U := by
    induction s using Finset.induction_on with
    | empty => simpa using hf
    | @insert y s _ ih =>
      have eq : (F \ ⋃ z ∈ insert y s, e ⁻¹' V z) =
          (F \ ⋃ z ∈ s, e ⁻¹' V z) \ e ⁻¹' V y := by
        ext z
        simp
        tauto
      rw [eq]
      have hc := hcl.sdiff (isOpen_iUnion fun z ↦ isOpen_iUnion fun _ : z ∈ s ↦ ho z)
      exact promote _ (sdiff_subset.trans sdiff_subset) (hc.sdiff (ho y)) (step _ ih _ (hv y))
  obtain ⟨s, hs⟩ := hcl.isCompact.elim_finite_subcover (fun y ↦ e ⁻¹' V y) ho
    fun y _ ↦ mem_iUnion.mpr ⟨y, hx y⟩
  obtain ⟨y, hy, hm⟩ := nonempty e _ ⟨U, hl, shrink s⟩
  exact hm (hs hy)

end CompactChoices

/-- A compact set of size smaller than the continuum can be covered by
single selections from any sequence of ambient open covers. -/
theorem select_small_compact {K : Set X} (hk : IsCompact K)
    (hsize : Cardinal.mk K < Cardinal.continuum)
    (U : ℕ → Set (Set X)) (hl : ∀ n, Legal .point (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ K ⊆ ⋃ n, f n := by
  have := isCompact_iff_compactSpace.mp hk
  have ht : ¬ CompactChoices.Bad (Subtype.val : K → X) univ :=
    fun h ↦ hsize.not_ge (CompactSplitting.of_splitting _
      (CompactChoices.nonempty Subtype.val) ⟨univ, isClosed_univ, h⟩
      (CompactChoices.split continuous_subtypeVal))
  by_contra! h
  refine ht ⟨U, hl, fun f hf hc ↦ h f hf fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hc (mem_univ (⟨x, hx⟩ : K)))
  exact mem_iUnion.mpr ⟨n, hn⟩

private theorem of_point_selections
    (h : ∀ U : ℕ → Set (Set X), (∀ n, Legal .point (U n)) →
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ univ ⊆ ⋃ n, f n) :
    Wins .point .one .sequence X := by
  classical
  choose! f hf hc using h
  refine ⟨fun U n ↦ {f U n}, ?_, fun U hu ↦ ⟨fun n ↦
    ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, ?_⟩⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hc U hu (mem_univ x))
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_singleton _⟩, singleton_subset_iff.mpr hn⟩

/-- Every σ-compact space of size smaller than the continuum is Rothberger. -/
theorem rothberger_of_small_sigmaCompact [SigmaCompactSpace X]
    (hsize : Cardinal.mk X < Cardinal.continuum) : Wins .point .one .sequence X := by
  obtain ⟨K, hk, hcov⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  refine of_point_selections fun U hl ↦ ?_
  choose f hf hs using fun n ↦ select_small_compact (hk n)
    ((Cardinal.mk_le_of_injective Subtype.val_injective).trans_lt hsize)
    (fun j ↦ U (Nat.pair n j)) (fun _ ↦ hl _)
  refine ⟨fun i ↦ f i.unpair.1 i.unpair.2, fun i ↦ ?_, fun x hx ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hf i.unpair.1 i.unpair.2
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.ge hx)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hs n hn)
  exact mem_iUnion.mpr ⟨Nat.pair n j, by simpa using hj⟩

/-- A k-Rothberger space is Rothberger if single selections from
sequences of open covers can cover each prescribed compact subset. -/
theorem rothberger_of_kRothberger_compact_selections (hk : Wins .compact .one .sequence X)
    (h : ∀ K : Set X, IsCompact K → ∀ U : ℕ → Set (Set X), (∀ n, Legal .point (U n)) →
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ K ⊆ ⋃ n, f n) :
    Wins .point .one .sequence X := by
  classical
  refine of_point_selections fun U hl ↦ ?_
  let V (n : ℕ) := {v : Set X | ∃ f : ℕ → Set X, (∀ i, f i ∈ U (Nat.pair n i)) ∧
    v = ⋃ i, f i}
  have hc (n : ℕ) : Covers .compact (V n) := by
    intro K hcomp
    obtain ⟨f, hf, hs⟩ := h K hcomp (fun i ↦ U (Nat.pair n i)) (fun _ ↦ hl _)
    exact ⟨_, ⟨f, hf, rfl⟩, hs⟩
  have sel : ∃ v : ℕ → Set X, (∀ n, v n ∈ V n) ∧ ∀ x, ∃ n, x ∈ v n := by
    by_cases he : ∃ n, univ ∈ V n
    · obtain ⟨m, hm⟩ := he
      choose v hv _ using fun n ↦ hc n ∅ isCompact_empty
      refine ⟨fun n ↦ if n = m then univ else v n, fun n ↦ ?_, fun x ↦ ⟨m, by simp⟩⟩
      by_cases hh : n = m
      · simpa [hh] using hm
      · simpa [hh] using hv n
    have hv (n : ℕ) : Legal .compact (V n) := by
      obtain ⟨v, hv, -⟩ := hc n ∅ isCompact_empty
      refine ⟨⟨v, hv⟩, ?_, fun _ h ↦ he ⟨n, h⟩, hc n⟩
      rintro _ ⟨f, hf, rfl⟩
      exact isOpen_iUnion fun i ↦ (hl _).2.1 _ (hf i)
    obtain ⟨R, -, hR⟩ := hk.out
    obtain ⟨hr, hcov⟩ := hR V hv
    choose v hve using fun n ↦ (hr n).2
    refine ⟨v, fun n ↦ (hr n).1 (by rw [hve]; exact rfl), fun x ↦ ?_⟩
    obtain ⟨u, hu, hs⟩ := hcov {x} isCompact_singleton
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    rw [hve, mem_singleton_iff] at hn
    exact ⟨n, hn ▸ hs (mem_singleton x)⟩
  obtain ⟨v, hv, hcov⟩ := sel
  choose f hf hfe using hv
  refine ⟨fun i ↦ f i.unpair.1 i.unpair.2, fun i ↦ ?_, fun x _ ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hf i.unpair.1 i.unpair.2
  obtain ⟨n, hn⟩ := hcov x
  rw [hfe] at hn
  obtain ⟨j, hj⟩ := mem_iUnion.mp hn
  exact mem_iUnion.mpr ⟨Nat.pair n j, by simpa using hj⟩

/-- Every k-Rothberger space of size smaller than the continuum is Rothberger. -/
theorem rothberger_of_small_kRothberger (hsize : Cardinal.mk X < Cardinal.continuum)
    (hk : Wins .compact .one .sequence X) : Wins .point .one .sequence X :=
  rothberger_of_kRothberger_compact_selections hk fun _ hc ↦ select_small_compact hc
    ((Cardinal.mk_le_of_injective Subtype.val_injective).trans_lt hsize)

end TopologyByExample.CoverGames
