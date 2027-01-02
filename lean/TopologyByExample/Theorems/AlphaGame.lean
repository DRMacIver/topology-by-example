/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanCompactCovers
public import TopologyByExample.Theorems.RegularGDeltaSequences
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.FanCompactCovers

/-!
# Absorption of sequences in the k-Menger game

The game can be tested on the converging sets alone. This produces a set
absorbing convergence even when closure cannot be detected by sequences.
At a point of countable closed pseudocharacter it yields a countable
family controlling convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [Alpha.Space .four X]

/-- Each point has a relatively compact set containing its saturation
and almost all of every set converging to it. -/
theorem relative_absorption (h : Wins .compact .fin .history X) (x : X) :
    ∃ V, WayBelowOpen V univ ∧ saturation {x} ⊆ V ∧
      ∀ S, Alpha.Converges x S → (S \ V).Finite := by
  have hd (S : ℕ → Set X) (hs : ∀ n, (S n).Countable ∧
      ((S n).Infinite ∧ Alpha.Converges x (S n)) ∧
      ∀ y ∈ S n, x ∉ closure ({y} : Set X)) :
      ∃ K : Set X, IsCompact K ∧ {n | (S n ∩ K).Nonempty}.Infinite := by
    obtain ⟨A, -, -, -, ha, hit⟩ := Alpha.Space.out (k := .four) x S
      (fun n ↦ ⟨(hs n).1, (hs n).2.1⟩) (by simp only [reduceCtorEq, false_implies])
    have ht : Tendsto (Subtype.val : A → X) cofinite (𝓝 x) := by
      intro U hu
      exact mem_cofinite.mpr (((ha U hu).preimage Subtype.val_injective.injOn).subset
        fun z hz ↦ ⟨z.property, hz⟩)
    refine ⟨_, ht.isCompact_insert_range_of_cofinite, Set.Infinite.mono ?_ hit⟩
    rintro n ⟨y, hy, hya⟩
    exact ⟨y, hy, .inr ⟨⟨y, hya⟩, rfl⟩⟩
  obtain ⟨V, hv, hx, he⟩ := relative_meets_tests h x
    (fun E ↦ E.Infinite ∧ Alpha.Converges x E) hd
  refine ⟨V, hv, hx, fun S hs ↦ ?_⟩
  by_contra hin
  obtain ⟨E, hE, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hin
  exact he E (fun _ h ↦ (hE h).2) hc ⟨hi, fun U hu ↦
    (hs U hu).subset (sdiff_subset_sdiff_left (hE.trans sdiff_subset))⟩

omit [Alpha.Space .four X] in
/-- One decreasing sequence at x is a relative neighbourhood base
simultaneously on every relatively compact set. -/
theorem relative_basis (hp : CountableClosedPseudocharacter X) (x : X) :
    ∃ P : ℕ → Set X, Antitone P ∧ (∀ n, IsOpen (P n) ∧ x ∈ P n) ∧
      ∀ V : Set X, WayBelowOpen V univ →
        ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, V ∩ P n ⊆ U := by
  obtain ⟨P, hd, ho, he⟩ := hp.exists_antitone x
  refine ⟨P, hd, ho, ?_⟩
  intro V hv U hu hxu
  let W (n) := U ∪ (closure (P n))ᶜ
  have hm : Monotone W := fun _ _ hij ↦
    union_subset_union Subset.rfl (compl_subset_compl.mpr (closure_mono (hd hij)))
  have hc : univ ⊆ ⋃₀ range W := by
    intro y _
    by_cases hy : y = x
    · exact mem_sUnion.mpr ⟨W 0, mem_range_self _, .inl (hy.symm ▸ hxu)⟩
    have hn : y ∉ ⋂ n, closure (P n) := by rwa [he]
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    exact mem_sUnion.mpr ⟨W n, mem_range_self _, .inr hn⟩
  obtain ⟨F, hf, hfin, hcov⟩ := hv.2 _ (forall_mem_range.mpr fun _ ↦
    hu.union isClosed_closure.isOpen_compl) hc
  have : Finite F := hfin.to_subtype
  choose f hfe using fun A : F ↦ hf A.property
  obtain ⟨n, hn⟩ := (finite_range f).bddAbove
  refine ⟨n, fun y hy ↦ ?_⟩
  obtain ⟨A, ha, hya⟩ := mem_sUnion.mp (hcov hy.1)
  have hyw : y ∈ W (f ⟨A, ha⟩) := by
    rw [show W (f ⟨A, ha⟩) = A from hfe ⟨A, ha⟩]
    exact hya
  exact (hm (hn (mem_range_self ⟨A, ha⟩)) hyw).resolve_right
    (fun h ↦ h (subset_closure hy.2))

private theorem base (h : Wins .compact .fin .history X)
    (hp : CountableClosedPseudocharacter X) (x : X) :
    ∃ B : ℕ → Set X, (∀ n, x ∈ B n) ∧ Antitone B ∧
      (∀ S, Alpha.Converges x S → ∀ n, (S \ B n).Finite) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U := by
  obtain ⟨V, hv, hx, hs⟩ := relative_absorption h x
  obtain ⟨P, hd, ho, hb⟩ := relative_basis hp x
  refine ⟨fun n ↦ V ∩ P n, fun n ↦ ⟨hx (mem_saturation_singleton x), (ho n).2⟩,
    fun _ _ hij ↦ inter_subset_inter Subset.rfl (hd hij), ?_, hb V hv⟩
  intro S hc n
  rw [sdiff_inter]
  exact (hs _ hc).union (hc _ ((ho n).1.mem_nhds (ho n).2))

/-- The k-Menger strategy and countable closed pseudocharacter collapse
the entire interval from α₄ to α₁. -/
theorem alphaOne (h : Wins .compact .fin .history X)
    (hp : CountableClosedPseudocharacter X) : Alpha.Space .one X := by
  constructor
  intro x S hS _
  obtain ⟨B, -, hm, hb, href⟩ := base h hp x
  let A := ⋃ n, S n ∩ B n
  have ha : A ⊆ ⋃ n, S n := iUnion_mono fun _ ↦ inter_subset_left
  have hf (n) : (S n \ A).Finite :=
    (hb _ (hS n).2.2 n).subset fun y hy ↦
      ⟨hy.1, fun h ↦ hy.2 (mem_iUnion.mpr ⟨n, hy.1, h⟩)⟩
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hS n).1).mono ha,
    ((hS 0).2.1.sdiff (hf 0)).mono (fun z (hz : z ∈ S 0 \ (S 0 \ A)) ↦
      by_contra fun hn ↦ hz.2 ⟨hz.1, hn⟩),
    ?_, hf⟩
  intro V hv
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨N, hn⟩ := href U ho hx
  refine ((finite_Iio N).biUnion (t := fun n ↦ S n \ V) fun n _ ↦
    (hS n).2.2 _ hv).subset ?_
  rintro y ⟨hy, hyv⟩
  obtain ⟨n, hyn, hyb⟩ := mem_iUnion.mp hy
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hyv (hU (hn (hm h hyb)))), hyn, hyv⟩

/-- In the sequential case the absorbing families are weak bases. -/
theorem weak_of_alphaFour [SequentialSpace X] (h : Wins .compact .fin .history X)
    (hp : CountableClosedPseudocharacter X) : RadialMore.Weak X := by
  have : T2Space X := hp.t2
  choose B hr hm hb href using base h hp
  refine ⟨B, hr, hm, fun U ↦ ⟨fun ho x hx ↦ href x U ho hx, fun hu ↦
    isClosed_compl_iff.mp ?_⟩⟩
  refine IsSeqClosed.isClosed fun f x hf he hx ↦ ?_
  obtain ⟨n, hn⟩ := hu x hx
  have hc : Alpha.Converges x (range f) := by
    intro V hv
    have hfin : (f ⁻¹' V)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact he hv)
    exact (hfin.image f).subset (by rintro _ ⟨⟨i, rfl⟩, hi⟩; exact ⟨i, hi, rfl⟩)
  have hfin : (range f).Finite := (hb x _ hc n).subset (by
    rintro _ ⟨i, rfl⟩
    exact ⟨mem_range_self _, fun hi ↦ hf i (hn hi)⟩)
  obtain ⟨i, rfl⟩ := hfin.isClosed.mem_of_tendsto he
    (Eventually.of_forall (mem_range_self (f := f)))
  exact hf i hx

end TopologyByExample.CoverGames
