/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.FewMapsConsequences
import all TopologyByExample.Theorems.BiconnectedFiniteRemoval

/-!
# Continuous self-maps of cut-point spaces

A countable T₁ cut-point space admits a locally finite family of
disjoint closed sides of cuts. These can be collapsed independently,
which yields uncountably many continuous self-maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

section

open Set Topology

namespace TopologyByExample.CutPointSpace

variable {X : Type*} [TopologicalSpace X]

section Sides

variable [CutPointSpace X] [T1Space X] {b : X} (s : ∀ x : X, Side b x)

private def body (x : X) : Set X := insert x (s x).far

omit [CutPointSpace X] in
private theorem body_closed (x : X) : IsClosed (body s x) := by
  apply isClosed_of_closure_subset
  rw [body, insert_eq, closure_union, isClosed_singleton.closure_eq, ← insert_eq]
  exact insert_subset (mem_insert _ _) (s x).cl

omit [CutPointSpace X] in
private theorem far_open (x : X) : IsOpen (s x).far := by
  have he : (s x).far = ({x}ᶜ : Set X) ∩ (closure (s x).near)ᶜ := by
    ext y
    constructor
    · intro hy
      exact ⟨fun e ↦ (s x).self ((show y = x from e) ▸ hy),
        disjoint_left.mp (s x).separated.1 hy⟩
    rintro ⟨hy, hz⟩
    have h : y ∈ (s x).far ∪ (s x).near := by rw [(s x).cover]; exact hy
    exact h.resolve_right fun h' ↦ hz (subset_closure h')
  rw [he]
  exact isClosed_singleton.isOpen_compl.inter isClosed_closure.isOpen_compl

omit [T1Space X] in
private theorem comparable (x y : X) (hne : x ≠ y)
    (hm : ¬ Disjoint (body s x) (body s y)) : y ∈ (s x).far ∨ x ∈ (s y).far := by
  by_contra! h
  have hc : IsPreconnected (body s x) := isPreconnected_insert_of_separatedPair
    ((union_comm ..).trans (s x).cover) (s x).separated.symm
  have hs : body s x ⊆ (s y).far ∪ (s y).near := by
    rw [(s y).cover]
    rintro z hz (rfl : z = y)
    exact hz.elim (fun e ↦ hne e.symm) h.1
  have ht := (subset_left_or_right_of_separatedPair hc hs (s y).separated).resolve_left
    fun h' ↦ h.2 (h' (mem_insert _ _))
  apply hm
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  have hn := ht hz
  rcases hz' with rfl | ha
  · have hh : z ∈ (s z).far ∪ (s z).near := .inr hn
    rw [(s z).cover] at hh
    exact hh rfl
  exact disjoint_left.mp (s y).disjoint ha hn

private theorem middle {p : X}
    (h : ∀ x ∈ (s p).far, ∀ y ∈ (s p).far, ¬ Disjoint (body s x) (body s y))
    {x y : X} (hx : x ∈ (s p).far) (hy : y ∈ (s x).far) :
    ∃ z ∈ (s x).far, y ∈ (s z).far := by
  have ht : ¬ (s x).far ⊆ body s y := by
    intro he
    have hc : IsClopen (s x).far :=
      ⟨by rw [Subset.antisymm he ((s x).step (s y) hy)]; exact body_closed s y, far_open s x⟩
    exact (s x).self (hc.eq_univ (s x).far_nonempty ▸ mem_univ _)
  obtain ⟨z, hz, hn⟩ := not_subset.mp ht
  have he : z ≠ y := fun e ↦ hn (.inl e)
  have hm := h z ((s p).step (s x) hx (.inr hz)) y ((s p).step (s x) hx (.inr hy))
  exact ⟨z, hz, (comparable s z y he hm).resolve_right fun h' ↦ hn (.inr h')⟩

private theorem split_far [Countable X] (p : X) :
    ∃ x ∈ (s p).far, ∃ y ∈ (s p).far, Disjoint (body s x) (body s y) := by
  by_contra! h
  let I := {t : X × X // t.1 ∈ (s p).far ∧ t.2 ∈ (s t.1).far}
  let L (i : I) := (body s i.val.1)ᶜ
  let R (i : I) := (s i.val.2).far
  have hd (i : I) : Disjoint (L i) (R i) :=
    disjoint_left.mpr fun _ hl hr ↦ hl (.inr ((s _).step (s _) i.property.2 (.inr hr)))
  have grow (i : I) (z : X) : ∃ j : I, L i ⊆ L j ∧ R i ⊆ R j ∧ z ∈ L j ∪ R j := by
    obtain ⟨⟨x, y⟩, hx, hy⟩ := i
    obtain ⟨c, hc, hyc⟩ := middle s h hx hy
    have hcp := (s p).step (s x) hx (.inr hc)
    by_cases hz : z ∈ (s c).far
    · exact ⟨⟨(x, c), hx, hc⟩, Subset.rfl, fun _ hw ↦
        (s c).step (s y) hyc (.inr hw), .inr hz⟩
    obtain ⟨d, hd', hyd⟩ := middle s h hcp hyc
    have sub := (s c).step (s d) hd'
    exact ⟨⟨(d, y), (s p).step (s c) hcp (.inr hd'), hyd⟩,
      fun _ hw hh ↦ hw (.inr ((s x).step (s c) hc (.inr (sub hh)))),
      Subset.rfl, .inl (fun hh ↦ hz (sub hh))⟩
  choose grow' hs using grow
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨x, hx⟩ := (s p).far_nonempty
  obtain ⟨y, hy⟩ := (s x).far_nonempty
  let i : ℕ → I := Nat.rec ⟨(x, y), hx, hy⟩ fun n j ↦ grow' j (e n)
  have hl : Monotone (L ∘ i) := monotone_nat_of_le_succ fun n ↦ (hs _ _).1
  have hr : Monotone (R ∘ i) := monotone_nat_of_le_succ fun n ↦ (hs _ _).2.1
  have hc : univ ⊆ (⋃ n, L (i n)) ∪ (⋃ n, R (i n)) := by
    intro z _
    obtain ⟨n, rfl⟩ := he z
    exact ((hs (i n) (e n)).2.2).imp
      (fun h' ↦ mem_iUnion.mpr ⟨n+1, h'⟩) fun h' ↦ mem_iUnion.mpr ⟨n+1, h'⟩
  obtain ⟨z, -, hz, hz'⟩ := isPreconnected_univ _ _ (isOpen_iUnion fun n ↦
    (body_closed s _).isOpen_compl) (isOpen_iUnion fun n ↦ far_open s _) hc
    ⟨p, mem_univ _, mem_iUnion.mpr ⟨0, fun h' ↦ (s p).self ((s p).step (s x) hx h')⟩⟩
    ((s y).far_nonempty.imp fun _ hy' ↦ ⟨mem_univ _, mem_iUnion.mpr ⟨0, hy'⟩⟩)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hz
  obtain ⟨m, hm⟩ := mem_iUnion.mp hz'
  exact disjoint_left.mp (hd (i (max n m))) (hl (le_max_left _ _) hn)
    (hr (le_max_right _ _) hm)

end Sides

/-- A countable T₁ cut-point space has infinitely many disjoint closed
sides of cuts, forming a locally finite family. -/
public theorem locally_finite_sides [CutPointSpace X] [T1Space X] [Countable X] :
    ∃ (U : ℕ → Set X) (q : ℕ → X),
      (∀ n, (U n).Nonempty ∧ IsOpen (U n) ∧ q n ∉ U n ∧ IsClosed (insert (q n) (U n))) ∧
      Pairwise (fun i j ↦ Disjoint (insert (q i) (U i)) (insert (q j) (U j))) ∧
      LocallyFinite (fun i ↦ insert (q i) (U i)) := by
  let b := Classical.arbitrary X
  let s (x : X) := Classical.choice (side_nonempty b x)
  have choose_pair (p z : X) : ∃ x y, body s x ⊆ body s p ∧ body s y ⊆ body s p ∧
      Disjoint (body s y) (body s x) ∧ z ∉ body s x := by
    obtain ⟨x, hx, y, hy, hd⟩ := split_far s p
    have hx' : body s x ⊆ body s p :=
      ((s p).step (s x) hx).trans (subset_insert _ _)
    have hy' : body s y ⊆ body s p :=
      ((s p).step (s y) hy).trans (subset_insert _ _)
    by_cases hz : z ∈ body s x
    · exact ⟨y, x, hy', hx', hd, disjoint_left.mp hd hz⟩
    exact ⟨x, y, hx', hy', hd.symm, hz⟩
  choose f g hs using choose_pair
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let p : ℕ → X := Nat.rec b fun n x ↦ f x (e n)
  let q (n : ℕ) := g (p n) (e n)
  have step (n : ℕ) : body s (p (n+1)) ⊆ body s (p n) ∧ body s (q n) ⊆ body s (p n) ∧
      Disjoint (body s (q n)) (body s (p (n+1))) ∧ e n ∉ body s (p (n+1)) := hs _ _
  have hanti : Antitone (body s ∘ p) := antitone_nat_of_succ_le fun n ↦ (step n).1
  have tail {i j : ℕ} (h : i < j) : body s (q j) ⊆ body s (p (i+1)) :=
    (step j).2.1.trans (hanti h)
  refine ⟨fun i ↦ (s (q i)).far, q, fun n ↦
    ⟨(s _).far_nonempty, far_open s _, (s _).self, body_closed s _⟩, ?_, ?_⟩
  · intro i j h
    rcases h.lt_or_gt with h | h
    · exact (step i).2.2.1.mono_right (tail h)
    exact ((step j).2.2.1.mono_right (tail h)).symm
  intro x
  obtain ⟨n, rfl⟩ := he x
  refine ⟨(body s (p (n+1)))ᶜ, (body_closed s _).isOpen_compl.mem_nhds (step n).2.2.2,
    (finite_Iic n).subset ?_⟩
  rintro i ⟨z, hz, hn⟩
  exact le_of_not_gt fun h ↦ hn (tail h hz)

/-- Collapsing subfamilies to their attaching points yields distinct continuous maps.
Only disjointness and local finiteness of the closed pieces are needed. -/
public theorem collapse_subfamilies (U : ℕ → Set X) (q : ℕ → X)
    (hp : ∀ n, (U n).Nonempty ∧ IsOpen (U n) ∧ q n ∉ U n ∧ IsClosed (insert (q n) (U n)))
    (hd : Pairwise fun i j ↦ Disjoint (insert (q i) (U i)) (insert (q j) (U j)))
    (hl : LocallyFinite fun i ↦ insert (q i) (U i)) :
    ∃ f : Set ℕ → C(X, X), Function.Injective f := by
  classical
  let f (S : Set ℕ) (x : X) := if h : ∃ n ∈ S, x ∈ U n then q h.choose else x
  have hit {S : Set ℕ} {i : ℕ} {x : X} (hi : i ∈ S) (hx : x ∈ U i) :
      f S x = q i := by
    have h : ∃ n ∈ S, x ∈ U n := ⟨i, hi, hx⟩
    have he : h.choose = i := by
      by_contra hn
      exact disjoint_left.mp (hd hn) (.inr h.choose_spec.2) (.inr hx)
    dsimp only [f]
    rw [dite_eq_left h, he]
  have miss {S : Set ℕ} {x : X} (h : ¬ ∃ n ∈ S, x ∈ U n) : f S x = x := dite_eq_right h
  have hc (S : Set ℕ) : Continuous (f S) := by
    apply continuous_iff_isClosed.mpr
    intro C hC
    let T := {n : ℕ // n ∈ S ∧ q n ∈ C}
    have he : f S ⁻¹' C =
        (C \ ⋃ n ∈ S, U n) ∪ ⋃ n : T, insert (q n.val) (U n.val) := by
      ext x
      constructor
      · intro hx
        change f S x ∈ C at hx
        by_cases h : ∃ n ∈ S, x ∈ U n
        · obtain ⟨n, hn, hu⟩ := h
          rw [hit hn hu] at hx
          exact .inr (mem_iUnion.mpr ⟨⟨n, hn, hx⟩, .inr hu⟩)
        rw [miss h] at hx
        exact .inl ⟨hx, fun h' ↦ by
          obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp h'
          exact h ⟨i, hi, hu⟩⟩
      intro hx
      change f S x ∈ C
      rcases hx with ⟨hx, hn⟩ | hx
      · rw [miss (S := S) (x := x) (by
          rintro ⟨i, hi, hu⟩
          exact hn (mem_iUnion₂.mpr ⟨i, hi, hu⟩))]
        exact hx
      obtain ⟨⟨n, hn, hq⟩, he | hu⟩ := mem_iUnion.mp hx
      · subst x
        rw [miss]
        · exact hq
        rintro ⟨j, _, hj⟩
        by_cases h : n = j
        · subst j
          exact (hp n).2.2.1 hj
        exact disjoint_left.mp (hd h) (mem_insert _ _) (.inr hj)
      rw [hit hn hu]
      exact hq
    rw [he]
    exact (hC.sdiff (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (hp n).2.1)).union
      ((hl.comp_injective (Subtype.val_injective (p := fun n ↦ n ∈ S ∧ q n ∈ C))).isClosed_iUnion
        fun i ↦ (hp _).2.2.2)
  have test (S : Set ℕ) (n : ℕ) (x : X) (hx : x ∈ U n) : f S x = q n ↔ n ∈ S := by
    refine ⟨fun he ↦ ?_, fun hn ↦ hit hn hx⟩
    by_contra hn
    rw [miss] at he
    · exact (hp n).2.2.1 (he ▸ hx)
    rintro ⟨j, hj, hj'⟩
    exact disjoint_left.mp (hd (show n ≠ j from fun h ↦ hn (h.symm ▸ hj))) (.inr hx) (.inr hj')
  refine ⟨fun S ↦ ⟨f S, hc S⟩, ?_⟩
  intro S T he
  ext n
  obtain ⟨x, hx⟩ := (hp n).1
  have h : f S x = f T x := DFunLike.congr_fun he x
  rw [← test S n x hx, ← test T n x hx, h]

/-- Every cut-point space has uncountably many continuous self-maps. -/
public theorem not_countable_endomorphisms [CutPointSpace X] :
    ¬ CountableEndomorphisms X := by
  intro h
  have : Countable X := countable_of_countableEndomorphisms
  have : T1Space X := by
    by_contra ht
    have := CountableEndomorphisms.noetherian ht
    exact not_compact (X := X) inferInstance
  obtain ⟨U, q, hp, hd, hl⟩ := locally_finite_sides (X := X)
  obtain ⟨f, hf⟩ := collapse_subfamilies U q hp hd hl
  have := h.out
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C(X, X)
  exact Function.cantor_injective (e ∘ f) (he.comp hf)

end TopologyByExample.CutPointSpace

end
