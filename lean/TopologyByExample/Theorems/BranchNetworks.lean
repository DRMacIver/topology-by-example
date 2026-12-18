/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Spaces.BranchingChains
import all TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Theorems.Sapirovskii.Basic
public import TopologyByExample.Theorems.Networks
import all TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Tactic.TypeStar

/-!
# Weak neighbourhood bases on compact subspaces

On a Hausdorff space a member of a weak base at x eventually contains
each sequence converging to x. It therefore restricts to a neighbourhood
on each first-countable subspace.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Topology Set TopologicalSpace Filter Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A countable Hausdorff space with a countable weak base at each point
has a countable k-network. -/
theorem countableKNetwork_of_countable_weak [Countable X] [h : RadialMore.Weak X] :
    CountableKNetwork X := by
  obtain ⟨B, hb, _, ho⟩ := h.out
  constructor
  refine ⟨range (uncurry B), countable_range _, ?_⟩
  intro K hk U hu hs
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SecondCountableTopology K := secondCountableTopology_of_countable_of_locallyCompact_of_t2
  choose n hn using fun x : K ↦ (ho _).mp hu x (hs x.property)
  let V (x : K) := B x (n x)
  let W (x : K) := interior ((Subtype.val : K → X) ⁻¹' V x)
  have hw (x : K) : x ∈ W x := by
    by_contra hx
    have hx' : x ∈ closure ((Subtype.val ⁻¹' V x : Set K)ᶜ) := by
      rw [closure_compl]
      exact hx
    obtain ⟨u, hu', hux⟩ := mem_closure_iff_seq_limit.mp hx'
    let A := range ((Subtype.val : K → X) ∘ u)
    have hd : V x ⊆ Aᶜ := by
      rintro _ hv ⟨m, rfl⟩
      exact hu' m hv
    have hc : IsClosed (insert (x : X) A) :=
      (continuous_subtypeVal.continuousAt.tendsto.comp hux).isCompact_insert_range.isClosed
    have ha : IsOpen Aᶜ := by
      refine (ho _).mpr fun y hy ↦ ?_
      by_cases he : y = x.val
      · subst y
        exact ⟨n x, hd⟩
      obtain ⟨m, hm⟩ := (ho _).mp hc.isOpen_compl y (by
        exact fun ha ↦ ha.elim he hy)
      exact ⟨m, hm.trans (compl_subset_compl.mpr (subset_insert _ _))⟩
    obtain ⟨m, hm⟩ :=
      ((continuous_subtypeVal.continuousAt.tendsto.comp hux).eventually
        (ha.mem_nhds (hd (hb _ _)))).exists
    exact hm (mem_range_self m)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover W (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hw x⟩)
  refine ⟨V '' (F : Set K), ?_, F.finite_toSet.image V, ?_, ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact ⟨(x, n x), rfl⟩
  · intro x hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hF (mem_univ (⟨x, hx⟩ : K)))
    exact mem_sUnion.mpr ⟨V y, mem_image_of_mem V hy,
      (show (⟨x, hx⟩ : K) ∈ Subtype.val ⁻¹' V y from interior_subset hxy)⟩
  · rintro x hx
    obtain ⟨_, ⟨y, _, rfl⟩, hxy⟩ := mem_sUnion.mp hx
    exact hn y hxy

namespace BranchingChains

open Point

/-- At a tip take the upper sets of its own chain points.
Elsewhere take the principal upper set. -/
theorem weaklyFirstCountable : RadialMore.Weak Point := by
  let base : Point → ℕ → Point
    | pt s k, _ => pt s k
    | tip s, n => pt s n
  let B (x : Point) (n : ℕ) := {y | rel (base x n) y}
  constructor
  refine ⟨B, ?_, ?_, fun U ↦ ?_⟩
  · intro x n
    cases x with
    | tip s => exact Or.inl rfl
    | pt s k => exact rel_self (pt s k)
  · intro x n m hnm y hy
    apply rel_trans _ hy
    cases x with
    | tip s => exact ⟨rfl, hnm⟩
    | pt s k => exact rel_self _
  constructor
  · intro ho x hx
    cases x with
    | pt s k => exact ⟨0, fun y hy ↦ ho.1 _ hx y hy⟩
    | tip s =>
      obtain ⟨n, hn⟩ := ho.2 s hx
      exact ⟨n, fun y hy ↦ ho.1 _ hn y hy⟩
  · intro h
    constructor
    · intro x hx y hy
      obtain ⟨n, hn⟩ := h x hx
      apply hn
      exact rel_trans (by cases x with
        | pt _ _ => exact rel_self _
        | tip _ => exact Or.inl rfl) hy
    · intro s hs
      obtain ⟨n, hn⟩ := h _ hs
      exact ⟨n, hn (rel_self (pt s n))⟩

/-- Every nonempty open set touches chains of arbitrarily large index.
Picking one such point for each proposed π-base member gives a diagonal omission. -/
theorem no_piCharacter : ¬CountablePiCharacter Point := by
  intro h
  obtain ⟨B, ⟨hb, href⟩, hc⟩ := h.out (tip ∅)
  have : Countable B := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat B
  have step (u : B) : ∃ s : Finset ℕ, e u ≤ s.sup id ∧ ∃ k, pt s k ∈ u.val := by
    obtain ⟨ho, a, ha⟩ := hb u u.property
    obtain ⟨n, hn⟩ := ho.2 _ (ho.1 _ ha _ (below_tip a))
    let j := max n (e u)
    refine ⟨insert j (index a), (le_max_right n (e u)).trans ?_, ?_⟩
    · exact Finset.le_sup (f := id) (Finset.mem_insert_self _ _)
    · exact ho.2 _ (ho.1 _ hn _ (Or.inr ⟨j, le_max_left _ _, rfl⟩))
  choose s hs k hk using step
  have : Nonempty B := by
    obtain ⟨u, hu, _⟩ := href univ isOpen_univ (mem_univ _)
    exact ⟨⟨u, hu⟩⟩
  let f (t : Finset ℕ) := (Finset.range (t.sup id + 1)).sup (k ∘ invFun e)
  let V := {x : Point | ∀ t m, x = pt t m → f t < m}
  have ho : IsOpen V := by
    refine ⟨fun a ha b hab ↦ ?_, fun t _ ↦ ⟨f t + 1, ?_⟩⟩
    · rintro t m rfl
      cases a with
      | tip _ => exact hab.elim
      | pt r n =>
        obtain ⟨rfl, hle⟩ := hab
        exact (ha r n rfl).trans_le hle
    · rintro t' k' he'
      cases he'
      exact Nat.lt_succ_self _
  obtain ⟨u, hu, sub⟩ := href V ho (by rintro _ _ h; cases h)
  let i : B := ⟨u, hu⟩
  have hn := sub (hk i) _ _ rfl
  have hle : (k ∘ invFun e) (e i) ≤ f (s i) :=
    Finset.le_sup (f := k ∘ invFun e) (Finset.mem_range.mpr (Nat.lt_succ_of_le (hs i)))
  rw [comp_apply, leftInverse_invFun he i] at hle
  exact hn.not_ge hle

/-- All chains on singleton labels converge to the bottom point of the empty chain.
A convergent set cannot meet infinitely many of them. -/
theorem no_alphaFour : ¬Alpha.Space .four Point := by
  intro h
  let x := pt ∅ 0
  let S (m : ℕ) := range (pt {m})
  have hv (m : ℕ) : (S m).Countable ∧ (S m).Infinite ∧ Alpha.Converges x (S m) := by
    refine ⟨countable_range _, infinite_range_of_injective ?_, ?_⟩
    · intro i j he
      cases he
      rfl
    intro U hU
    obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hn⟩ := ho.2 {m} (ho.1 _ hx _ (Or.inr ⟨m, Nat.zero_le m, rfl⟩))
    refine ((finite_Iio n).image (pt {m})).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, lt_of_not_ge (fun hnk ↦ hk (hs (ho.1 _ hn _ ⟨rfl, hnk⟩))), rfl⟩
  obtain ⟨A, _, _, _, ha, hits⟩ := h.out x S hv (by simp)
  have ht : Tendsto (Subtype.val : A → Point) cofinite (𝓝 x) := by
    intro U hu
    exact mem_cofinite.mpr (((ha U hu).preimage Subtype.val_injective.injOn).subset
      fun a hn ↦ ⟨a.property, hn⟩)
  have hc := ht.isCompact_insert_range_of_cofinite
  have hi : {m | (S m ∩ A).Nonempty}.Infinite := hits
  have hinj : Injective (fun n : ℕ ↦ ({n} : Finset ℕ)) := by
    intro m n he
    simpa using he
  refine (hi.image hinj.injOn).not_finite ((finite_chains hc).subset ?_)
  rintro _ ⟨m, ⟨y, ⟨k, rfl⟩, hy⟩, rfl⟩
  exact ⟨k, Or.inr ⟨⟨_, hy⟩, rfl⟩⟩

/-- On the tip subspace, the same tails of immediate successors detect openness. -/
private theorem weak_tips : RadialMore.Weak (range tip) := by
  let i (s : Finset ℕ) : range tip := ⟨tip s, mem_range_self _⟩
  let B (x : range tip) (n : ℕ) := {y : range tip | rel (pt (index x.val) n) y.val}
  constructor
  refine ⟨B, ?_, ?_, fun U ↦ ?_⟩
  · rintro ⟨_, s, rfl⟩ n
    exact Or.inl rfl
  · intro x n m hnm y hy
    exact rel_trans (show rel (pt (index x.val) n) (pt (index x.val) m) from ⟨rfl, hnm⟩) hy
  constructor
  · intro ho
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    rintro ⟨_, s, rfl⟩ hx
    obtain ⟨n, hn⟩ := hv.2 s hx
    exact ⟨n, fun y hy ↦ hv.1 _ hn _ hy⟩
  · intro h
    let P (s : Finset ℕ) := i s ∈ U
    have ho : IsOpen (liftTips P) := by
      refine open_liftTips fun s hs ↦ ?_
      obtain ⟨n, hn⟩ := h (i s) hs
      exact ⟨n, fun k hk ↦ hn (show i (insert k s) ∈ B (i s) n from Or.inr ⟨k, hk, rfl⟩)⟩
    refine isOpen_induced_iff.mpr ⟨_, ho, ?_⟩
    ext ⟨_, s, rfl⟩
    exact ⟨fun hx ↦ hx s rfl, fun hs t ht ↦ (show s = t from ht) ▸ (show P s from hs)⟩

/-- Use the countable k-network on the tips and the countable family of
principal upper sets for the finitely many ordinary chains meeting a compact set. -/
theorem countableKNetwork : CountableKNetwork Point := by
  classical
  have : RadialMore.Weak (range tip) := weak_tips
  obtain ⟨N, hc, hn⟩ := (countableKNetwork_of_countable_weak (X := range tip)).out
  let lift (A : Set (range tip)) := (Subtype.val : range tip → Point) '' A
  let up (x : Point) := {y | rel x y}
  constructor
  refine ⟨(lift '' N) ∪ range up, (hc.image lift).union (countable_range _), ?_⟩
  intro K hk U ho hs
  let L := (Subtype.val : range tip → Point) ⁻¹' saturation K
  have hl : IsCompact L := by
    unfold L
    rw [IsEmbedding.subtypeVal.isCompact_iff, image_preimage_eq_inter_range,
      Subtype.range_val]
    exact compact_tips (IsCompact.saturation hk) (isSaturated_saturation K)
  have hlu : L ⊆ Subtype.val ⁻¹' U := by
    intro y hy
    obtain ⟨x, hx, hxy⟩ := mem_saturation_iff.mp (show y.val ∈ saturation K from hy)
    exact ho.1 _ (hs hx) _ (spec_iff.mp hxy)
  obtain ⟨F, hFN, hfin, hF, hFU⟩ := hn _ hl _ (ho.preimage continuous_subtypeVal) hlu
  let J := {s | ∃ n, pt s n ∈ K}
  let f (s : J) := pt s.val (Nat.find s.property)
  have hf (s : J) : f s ∈ U := hs (Nat.find_spec s.property)
  have : Finite J := (finite_chains hk).to_subtype
  refine ⟨(lift '' F) ∪ range (up ∘ f), union_subset_union (image_mono hFN)
    (range_comp_subset_range _ _), (hfin.image lift).union (finite_range _), ?_, ?_⟩
  · intro x hx
    cases x with
    | tip s =>
      let a : range tip := ⟨tip s, mem_range_self s⟩
      obtain ⟨A, ha, hxA⟩ := mem_sUnion.mp (hF (show a ∈ L from subset_saturation _ hx))
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_image_of_mem lift ha), mem_image_of_mem Subtype.val hxA⟩
    | pt s n =>
      let j : J := ⟨s, n, hx⟩
      exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self j), show pt s n ∈ up (f j) from
        ⟨rfl, Nat.find_min' j.property hx⟩⟩
  · intro y hy
    obtain ⟨A, ha, hyA⟩ := mem_sUnion.mp hy
    rcases ha with ⟨B, hb, rfl⟩ | ⟨j, rfl⟩
    · obtain ⟨x, hx, rfl⟩ := hyA
      exact hFU (mem_sUnion.mpr ⟨_, hb, hx⟩)
    · exact ho.1 _ (hf j) _ hyA

end BranchingChains
end TopologyByExample
