/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerMarkers
import TopologyByExample.Crosswalk.AssertDecl

/-!
# First-countable spaces of successor size and smaller cellularity

A point is a nonempty finite set of labelled coordinates satisfying the
walk coloring bound. Its basic neighbourhoods require every other point
to extend that set and to include its marker with a sufficiently high
label. Distinct points separate by taking heights above the color of their
two markers. Too many disjoint open sets would give incompatible finite
sets, contrary to the coloring theorem.

The singleton labels witness the full Lindelöf degree, and all coordinates
must occur in any dense family. A discrete summand fixes the exact cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals

namespace ColorWalk

variable {κ : Cardinal.{0}}

/-- Nonempty finite sets of labels satisfying the pairwise color bounds. -/
@[ext]
structure Point (s : Scheme κ) where
  /-- The labels at the point. -/
  val : Labels κ
  /-- Every point carries at least one label. -/
  ne : val.Nonempty
  /-- Pairwise compatibility. -/
  good : Good s.d val

variable {s : Scheme κ}

/-- Basic neighbourhoods require a high label at the marker of the centre. -/
def basic (p : Point s) (n : ℕ) : Set (Point s) :=
  {q | q = p ∨ (p.val ⊆ q.val ∧ ∃ k ≥ n, (s.mark p.val, k) ∈ q.val)}

theorem self_mem (p : Point s) (n : ℕ) : p ∈ basic p n := Or.inl rfl

theorem subset_of_mem {p q : Point s} {n : ℕ} (h : q ∈ basic p n) : p.val ⊆ q.val := by
  rcases h with rfl | h
  · exact Finset.Subset.refl _
  · exact h.1

theorem basic_mono (p : Point s) {m n : ℕ} (hmn : m ≤ n) : basic p n ⊆ basic p m := by
  rintro q (rfl | ⟨h, k, hk, hx⟩)
  · exact self_mem _ _
  · exact Or.inr ⟨h, k, hmn.trans hk, hx⟩

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ p ∈ U, ∃ n, basic p n ⊆ U
  isOpen_univ p _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hU hV p hp := by
    obtain ⟨n, hn⟩ := hU p hp.1
    obtain ⟨m, hm⟩ := hV p hp.2
    exact ⟨max n m, subset_inter ((basic_mono _ (le_max_left _ _)).trans hn)
      ((basic_mono _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨n, hn⟩ := hS U hu p hp
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point s)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ n, basic p n ⊆ U := Iff.rfl

theorem open_basic (p : Point s) (n : ℕ) : IsOpen (basic p n) := by
  apply open_iff.mpr
  rintro q (rfl | ⟨h, k, hk, hx⟩)
  · exact ⟨n, Set.Subset.rfl⟩
  refine ⟨0, fun r hr ↦ ?_⟩
  have hs := subset_of_mem hr
  exact Or.inr ⟨Finset.Subset.trans h hs, k, hk, hs hx⟩

private theorem eq_of_high {p q : Point s} {n : ℕ} (h : q ∈ basic p n)
    (hn : q.val.sup Prod.snd < n) : q = p := by
  rcases h with he | ⟨-, k, hk, hx⟩
  · exact he
  · exact absurd (hk.trans (Finset.le_sup (f := Prod.snd) hx)) hn.not_ge

instance : T2Space (Point s) where
  t2 p q hpq := by
    let a := s.mark p.val
    let b := s.mark q.val
    let n := max (max (p.val.sup Prod.snd) (q.val.sup Prod.snd)) (s.d a b) + 1
    have hpa : p.val.sup Prod.snd < n := Nat.lt_succ_of_le
      ((le_max_left _ _).trans (le_max_left _ _))
    have hqb : q.val.sup Prod.snd < n := Nat.lt_succ_of_le
      ((le_max_right _ _).trans (le_max_left _ _))
    have hc : s.d a b < n := Nat.lt_succ_of_le (le_max_right _ _)
    refine ⟨_, _, open_basic p n, open_basic q n, self_mem _ _, self_mem _ _, ?_⟩
    rw [Set.disjoint_left]
    intro r hp hq
    rcases hp with rfl | ⟨-, k, hk, hx⟩
    · exact hpq (eq_of_high hq hpa)
    rcases hq with rfl | ⟨-, l, hl, hy⟩
    · exact hqb.not_ge (hk.trans (Finset.le_sup (f := Prod.snd) hx))
    have hab : a ≠ b := fun he ↦ hpq (Point.ext (s.mark.injective he))
    exact hc.not_ge ((le_min hk hl).trans (r.good _ hx _ hy hab))

theorem character_eq (s : Scheme κ) : character (Point s) = ℵ₀ := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  intro p
  refine ⟨range (basic p), ?_, ?_, mk_range_le.trans mk_nat.le⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_basic _ _, self_mem _ _⟩
  · intro U ho hp
    obtain ⟨n, hn⟩ := open_iff.mp ho p hp
    exact ⟨_, mem_range_self n, hn⟩

theorem cellularity_le (hk : ℵ₀ ≤ κ) (s : Scheme κ) : cellularity (Point s) ≤ κ := by
  rw [cellularity_le_iff hk]
  intro S ho hd
  have h (U : S) : ∃ p : Point s, ∃ n, basic p n ⊆ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    exact ⟨x, open_iff.mp (ho _ U.property).1 x hx⟩
  choose p n hsub using h
  let f (U : S) := insert (s.mark (p U).val, n U) (p U).val
  refine incompatible_le hk s f (fun U ↦ s.insert_good (p U).good (n U)) ?_
  intro U V hgood
  by_contra hne
  let q : Point s := ⟨f U ∪ f V, (Finset.insert_nonempty _ _).mono
    (Finset.subset_union_left), hgood⟩
  have hq (W : S) (hw : f W ⊆ q.val) : q ∈ W.val :=
    hsub W (Or.inr ⟨Finset.Subset.trans (Finset.subset_insert _ _) hw, n W, le_rfl,
      hw (Finset.mem_insert_self _ _)⟩)
  have hdisj := hd U.property V.property (fun h ↦ hne (Subtype.ext h))
  exact Set.disjoint_left.mp hdisj (hq U Finset.subset_union_left)
    (hq V Finset.subset_union_right)

/-- The singleton at height zero over each coordinate. -/
def singletonPoint (s : Scheme κ) (α : SuccOrdIdx κ) : Point s where
  val := {(α, 0)}
  ne := Finset.singleton_nonempty _
  good := by
    intro x hx y hy
    rw [Finset.mem_singleton] at hx hy
    exact fun hne ↦ absurd (congrArg Prod.fst (hx.trans hy.symm)) hne

theorem singleton_injective (s : Scheme κ) : Injective (singletonPoint s) := by
  intro α β h
  have he : ({(α, 0)} : Labels κ) = {(β, 0)} := congrArg Point.val h
  exact congrArg Prod.fst (Finset.singleton_injective he)

theorem infinite (hk : ℵ₀ ≤ κ) (s : Scheme κ) : Infinite (Point s) := by
  have : Infinite (SuccOrdIdx κ) := aleph0_le_mk_iff.mp (by
    rw [mk_succOrdIdx]
    exact hk.trans (Order.le_succ κ))
  exact Infinite.of_injective _ (singleton_injective s)

theorem card_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) : card (Point s) = Order.succ κ := by
  have := infinite hk s
  rw [card_eq_mk]
  refine le_antisymm ?_ ((mk_succOrdIdx κ).ge.trans (mk_le_of_injective (singleton_injective s)))
  have hi : Injective (Point.val (s := s)) := fun _ _ h ↦ Point.ext h
  exact (mk_le_of_injective hi).trans_eq (mk_labels hk)

/-- Every coordinate occurs in at least one member of a dense family. -/
theorem density_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) : density (Point s) = Order.succ κ := by
  refine le_antisymm ((density_le_card _).trans (card_eq hk s).le) ?_
  obtain ⟨D, hd, hm⟩ := exists_dense_mk_le_density (Point s)
  let F (p : D) : Set (SuccOrdIdx κ) := ↑(p.val.val.image Prod.fst)
  have hall : (univ : Set (SuccOrdIdx κ)) ⊆ ⋃ p, F p := by
    intro α _
    let x := singletonPoint s α
    obtain ⟨q, hq, hD⟩ := hd.inter_open_nonempty (basic x 0) (open_basic _ _)
      ⟨x, self_mem _ _⟩
    refine mem_iUnion.mpr ⟨⟨q, hD⟩, ?_⟩
    exact Finset.mem_image.mpr ⟨(α, 0), subset_of_mem hq (Finset.mem_singleton_self _), rfl⟩
  have hfin (p : D) : #(F p) ≤ density (Point s) :=
    (lt_aleph0_iff_set_finite.mpr (Finset.finite_toSet _)).le.trans (aleph0_le_density _)
  rw [← mk_succOrdIdx, ← mk_univ]
  exact (mk_le_mk_of_subset hall).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hm (ciSup_le' hfin)).trans (mul_eq_self (aleph0_le_density _)).le))

theorem weight_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) : weight (Point s) = Order.succ κ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    ((density_eq hk s).ge.trans (density_le_weight _))
  rw [card_eq hk, character_eq, max_eq_left (hk.trans (Order.le_succ κ))]

/-- At height one the basic cover can cover a height-zero singleton
only with its own basic neighbourhood. -/
theorem lindelofDegree_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) :
    lindelofDegree (Point s) = Order.succ κ := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hk s).le) ?_
  have hcov : (⋃ p : Point s, basic p 1) = Set.univ :=
    eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨p, self_mem p 1⟩
  obtain ⟨J, hj, hJ⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl
    (fun p ↦ open_basic p 1) hcov
  simp only [lift_id] at hj
  have hmem (α : SuccOrdIdx κ) : singletonPoint s α ∈ J := by
    have hx : singletonPoint s α ∈ ⋃ p ∈ J, basic p 1 := hJ.symm ▸ mem_univ _
    obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp hx
    have he := eq_of_high h (by simp [singletonPoint])
    exact he.symm ▸ hp
  let f (α : SuccOrdIdx κ) : J := ⟨singletonPoint s α, hmem α⟩
  have hi : Injective f := fun _ _ h ↦ singleton_injective s (congrArg Subtype.val h)
  exact (mk_succOrdIdx κ).ge.trans ((mk_le_of_injective hi).trans hj)

end ColorWalk

/-- For every infinite κ a first-countable Hausdorff space has cellularity κ
and density, weight, Lindelöf degree and cardinality all equal to κ⁺. -/
theorem exists_walk_space {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, Order.succ κ, Order.succ κ, Order.succ κ, ℵ₀, Order.succ κ] := by
  obtain ⟨s⟩ := ColorWalk.exists_scheme hk
  have := ColorWalk.infinite hk s
  have := DiscreteCard.infinite hk
  refine ⟨ColorWalk.Point s ⊕ DiscreteCard κ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, ColorWalk.cellularity_le hk, ColorWalk.density_eq hk,
    ColorWalk.weight_eq hk, ColorWalk.lindelofDegree_eq hk, ColorWalk.character_eq,
    ColorWalk.card_eq hk, DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk,
    DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk, DiscreteCard.character_eq,
    DiscreteCard.card_eq hk, Order.le_succ κ]

assert_standard_axioms exists_walk_space

end TopologyByExample.Cardinals
