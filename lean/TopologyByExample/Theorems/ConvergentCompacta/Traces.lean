/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IndependentSplitting.Basic
public import TopologyByExample.Theorems.IndependentSplitting.Branches

/-!
# Convergent sequences in the space of a node system

A sequence of points different from `x` in the space of a node system gives a sequence of nonempty
traces at `x`. It converges to `x` if and only if each countable ordinal belongs to only finitely
many of these traces. So the space has no nontrivial convergent sequence if and only if at each
point every sequence of nonempty traces has a countable ordinal which belongs to infinitely many of
them. This is a statement about subsets of `ω₁`.

* `NoVanishingTraces`: each sequence of nonempty traces has an element in infinitely many terms;
* `NodeSystem.noVanishingTraces_iff`: the comparison at a point of the space;
* `SequenceFreeNodes`: some node system has a space without nontrivial convergent sequences;
* `exists_nodeSystem_forall_iff`: node systems and sets of codes for their nodes;
* `sequenceFreeNodes_iff`: the principle in terms of subsets of `ω₁`.

The proof of `exists_nodeSystem_forall_iff` repeats that of
`IndependentSplitting.exists_nodeSystem_iff` for an arbitrary property of branches.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.IndependentSplitting

open OrdinalCombinatorics (OmegaOne)

/-- For each sequence of nonempty traces some countable ordinal belongs to infinitely many of
them. -/
def NoVanishingTraces (i : OmegaOne → OmegaOne → ℕ) (h : OmegaOne → ℕ → Prop) : Prop :=
  ∀ W : ℕ → Set OmegaOne, (∀ j, (W j).Nonempty) → (∀ j, IsTrace univ (· < ·) i h (W j)) →
    ∃ γ, {j | γ ∈ W j}.Infinite

/-- It is enough that each sequence of nonempty traces has infinitely many terms which hit the same
countable ordinal. -/
theorem NoVanishingTraces.of_hits {i : OmegaOne → OmegaOne → ℕ} {h : OmegaOne → ℕ → Prop}
    (H : ∀ W : ℕ → Set OmegaOne, (∀ j, (W j).Nonempty) →
      (∀ j, IsTrace univ (· < ·) i h (W j)) → ∃ γ, {j | Hits (· < ·) i h (W j) γ}.Infinite) :
    NoVanishingTraces i h := fun W h1 h2 ↦
  (H W h1 h2).imp fun γ hγ ↦ hγ.mono fun j ↦ (h2 j).mem_of_hits γ (mem_univ γ)

namespace NodeSystem

variable {N : NodeSystem} {i : OmegaOne → OmegaOne → ℕ}

/-- A sequence of points converges to `x` if and only if each set `miss x γ` contains only finitely
many of its terms. -/
theorem tendsto_iff_finite_miss {x : N.Space} {f : ℕ → N.Space} :
    Tendsto f atTop (𝓝 x) ↔ ∀ γ, {j | f j ∈ miss x γ}.Finite := by
  rw [← Nat.cofinite_eq_atTop]
  constructor
  · intro ht γ
    have := ht.eventually ((isClopen_miss x γ).compl.isOpen.mem_nhds (notMem_miss x γ))
    simpa only [eventually_cofinite, mem_compl_iff, not_not] using this
  · intro h
    refine tendsto_nhds.mpr fun U hU hx ↦ ?_
    obtain ⟨F, hF⟩ := exists_finset_miss_of_isOpen hU hx
    refine mem_cofinite.mpr ((F.finite_toSet.biUnion fun γ _ ↦ h γ).subset fun j hj ↦ ?_)
    by_contra hn
    refine hj (hF _ fun γ hγ hm ↦ hn (mem_iUnion₂.mpr ⟨γ, hγ, hm⟩))

/-- No sequence of points different from `x` converges to `x` if and only if each sequence of
nonempty traces at `x` has an element which belongs to infinitely many terms. -/
theorem noVanishingTraces_iff (hi : N.IsIndex i) (x : N.Space) :
    NoVanishingTraces i (oppositeAt x) ↔
      ∀ f : ℕ → N.Space, (∀ j, f j ≠ x) → ¬Tendsto f atTop (𝓝 x) := by
  simp only [tendsto_iff_finite_miss, not_forall]
  constructor
  · exact fun H f hf ↦ H (fun j ↦ {η | f j ∈ miss x η}) (fun j ↦ exists_mem_miss (hf j))
      fun j ↦ isTrace_miss hi x (f j)
  · intro H W h1 h2
    choose f hf _ using fun j ↦ exists_point hi x (h2 j)
    obtain ⟨γ, hγ⟩ := H f fun j hj ↦ by
      obtain ⟨η, hη⟩ := h1 j
      exact notMem_miss x η (hj ▸ (hf j η).mpr hη)
    simp only [hf] at hγ
    exact ⟨γ, hγ⟩

/-- In the space of a node system some injective sequence converges if and only if some sequence of
points different from its limit converges. -/
theorem exists_injective_tendsto_iff {x : N.Space} :
    (∃ f : ℕ → N.Space, Function.Injective f ∧ Tendsto f atTop (𝓝 x)) ↔
      ∃ f : ℕ → N.Space, (∀ j, f j ≠ x) ∧ Tendsto f atTop (𝓝 x) := by
  constructor
  · rintro ⟨f, hf, ht⟩
    by_cases h : ∃ k, f k = x
    · obtain ⟨k, hk⟩ := h
      refine ⟨fun j ↦ f (j + (k + 1)), fun j hj ↦ ?_, (tendsto_add_atTop_iff_nat _).mpr ht⟩
      have := hf (hj.trans hk.symm)
      omega
    · exact ⟨f, fun j hj ↦ h ⟨j, hj⟩, ht⟩
  · rintro ⟨f, hf, ht⟩
    have hstep (k : ℕ) : ∃ l > k, ∀ m ≤ k, f l ≠ f m := by
      have h1 : ∀ᶠ l in atTop, ∀ m ∈ Finset.range (k + 1), f l ≠ f m :=
        (Finset.eventually_all _).mpr fun m _ ↦
          ht.eventually (isOpen_ne.mem_nhds (hf m).symm)
      obtain ⟨l, h2, h3⟩ := (h1.and (eventually_gt_atTop k)).exists
      exact ⟨l, h3, fun m hm ↦ h2 m (Finset.mem_range.mpr (Nat.lt_succ_of_le hm))⟩
    choose s hs hne using hstep
    let u (n : ℕ) : ℕ := s^[n] 0
    have hu (n : ℕ) : u (n + 1) = s (u n) := Function.iterate_succ_apply' s n 0
    have hmono : StrictMono u := strictMono_nat_of_lt_succ fun n ↦ (hu n).symm ▸ hs _
    have hlt {a b : ℕ} (hab : a < b) : f (u b) ≠ f (u a) := by
      obtain ⟨c, rfl⟩ : ∃ c, b = c + 1 := ⟨b - 1, by omega⟩
      exact hu c ▸ hne (u c) (u a) (hmono.monotone (Nat.le_of_lt_succ hab))
    refine ⟨f ∘ u, fun a b h ↦ ?_, ht.comp hmono.tendsto_atTop⟩
    rcases lt_trichotomy a b with hab | hab | hab
    exacts [(hlt hab h.symm).elim, hab, (hlt hab h).elim]

end NodeSystem

open NodeSystem

/-- For some node system no sequence of points of the space converges to a point which is different
from all its terms. -/
def SequenceFreeNodes : Prop :=
  ∃ N : NodeSystem, ∀ (x : N.Space) (f : ℕ → N.Space), (∀ j, f j ≠ x) → ¬Tendsto f atTop (𝓝 x)

private theorem not_iff_iff_ne_decide (a : Bool) (p : Prop) [Decidable p] :
    ¬(a = true ↔ p) ↔ a ≠ decide p := by
  cases a <;> by_cases p <;> simp [*]

private theorem decide_ne_iff_not_iff (p : Prop) [Decidable p] (a : Bool) :
    decide p ≠ a ↔ ¬(p ↔ a = true) := by
  cases a <;> by_cases p <;> simp [*]

open Classical in
/-- Some node system has a given property `Φ` at all points if and only if there are injections of
the countable ordinals into `ℕ` and a set of codes for which all branches have the property. -/
theorem exists_nodeSystem_forall_iff
    {Φ : (OmegaOne → OmegaOne → ℕ) → (OmegaOne → ℕ → Prop) → Prop} :
    (∃ (N : NodeSystem) (i : OmegaOne → OmegaOne → ℕ), N.IsIndex i ∧
      ∀ x : N.Space, Φ i (oppositeAt x)) ↔
      ∃ i : OmegaOne → OmegaOne → ℕ, (∀ γ, InjOn (i γ) (Iio γ)) ∧
        ∃ g : Set (OmegaOne × Set OmegaOne × Set OmegaOne × ℕ),
          ∀ s r, Φ i (branchHits g s r) := by
  constructor
  · rintro ⟨N, i, hi, hN⟩
    refine ⟨i, hi.injOn, {p | N.data p.1 (fun β ↦ decide (β.val ∈ p.2.1))
      (fun β ↦ decide (β.val ∈ p.2.2.1)) p.2.2.2 = true}, fun s r ↦ ?_⟩
    let x : N.Space := ⟨fun β ↦ decide (β ∈ s), fun β ↦ decide (β ∈ r)⟩
    suffices h : branchHits _ s r = oppositeAt x from h ▸ hN x
    funext γ n
    refine propext ((not_congr (iff_congr (Eq.congr_left ?_) Iff.rfl)).trans
      (not_iff_iff_ne_decide (N.data γ (fun β ↦ x.val.1 β.val) (fun β ↦ x.val.2 β.val) n) _))
    refine congrArg₂ (fun a b ↦ N.data γ a b n) (funext fun β ↦ ?_) (funext fun β ↦ ?_)
    all_goals exact decide_eq_decide.mpr (and_iff_left β.property)
  · rintro ⟨i, hi, g, hg⟩
    let e (γ : OmegaOne) (n : ℕ) : OmegaOne := if h : ∃ η < γ, i γ η = n then h.choose else γ
    have he (γ η : OmegaOne) (hη : η < γ) : e γ (i γ η) = η := by
      have h : ∃ ζ < γ, i γ ζ = i γ η := ⟨η, hη, rfl⟩
      simp only [e, dite_eq_left h]
      exact hi γ h.choose_spec.1 hη h.choose_spec.2
    let N : NodeSystem := ⟨e, fun γ η hη ↦ ⟨_, he γ η hη⟩, fun γ a b n ↦
      decide ((γ, {β | ∃ h : β < γ, a ⟨β, h⟩ = true}, {β | ∃ h : β < γ, b ⟨β, h⟩ = true}, n) ∈ g)⟩
    have hN : N.IsIndex i := fun γ η hη ↦ ⟨he γ η hη, fun n hn ↦ by
      by_cases h : ∃ ζ < γ, i γ ζ = n
      · have h1 : e γ n = h.choose := dite_eq_left h
        rw [← h.choose_spec.2, ← h1]
        exact (congrArg (i γ) (show e γ n = η from hn)).ge
      · have h1 : e γ n = γ := dite_eq_right h
        exact (hη.ne ((show e γ n = η from hn).symm.trans h1)).elim⟩
    refine ⟨N, i, hN, fun x ↦ ?_⟩
    suffices h : oppositeAt x = branchHits g {β | x.val.1 β = true} {β | x.val.2 β = true} from
      h ▸ hg {β | x.val.1 β = true} {β | x.val.2 β = true}
    funext γ n
    have h2 (a : OmegaOne → Bool) : {β | ∃ _ : β < γ, a β = true} = {β | a β = true} ∩ Iio γ := by
      ext β
      simp only [mem_ofPred_eq, exists_prop, mem_inter_iff, mem_Iio, and_comm]
    simp only [branchHits, oppositeAt, N, h2, mem_ofPred_eq]
    exact propext (decide_ne_iff_not_iff _ _)

/-- The principle in terms of subsets of `ω₁`. -/
theorem sequenceFreeNodes_iff : SequenceFreeNodes ↔
    ∃ i : OmegaOne → OmegaOne → ℕ, (∀ γ, InjOn (i γ) (Iio γ)) ∧
      ∃ g : Set (OmegaOne × Set OmegaOne × Set OmegaOne × ℕ),
        ∀ s r, NoVanishingTraces i (branchHits g s r) := by
  rw [← exists_nodeSystem_forall_iff]
  refine exists_congr fun N ↦ ⟨fun h ↦ ?_, fun ⟨i, hi, h⟩ x ↦ (noVanishingTraces_iff hi x).mp (h x)⟩
  obtain ⟨i, hi⟩ := N.exists_isIndex
  exact ⟨i, hi, fun x ↦ (noVanishingTraces_iff hi x).mpr (h x)⟩

end TopologyByExample.IndependentSplitting
