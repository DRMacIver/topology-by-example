/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DeletedSquareMatching
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Countable support for maps on deleted squares

Once countably many columns cover the exceptions in the dense array, equality
on a dense set promotes agreement to all common entries of all but countably
many rows. Apply this also to the transpose. Swapping indices outside a single
countable set now preserves all values, so the range is countable.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
This file was extracted and generalised by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DeletedSquare

variable {D X : Type} {Y : Type*}

/-- The deleted square, as a subspace of the product. -/
abbrev Off (X : Type) := {p : X × X // p.1 ≠ p.2}

/-- Rows outside a countable set agree wherever both are defined, and likewise for columns. -/
def HasCountableSupport (f : Off X → Y) : Prop :=
  ∃ E : Set X, E.Countable ∧
    (∀ x ∉ E, ∀ z ∉ E, ∀ y, ∀ h : x ≠ y, ∀ h' : z ≠ y, f ⟨(x, y), h⟩ = f ⟨(z, y), h'⟩) ∧
    (∀ y ∉ E, ∀ w ∉ E, ∀ x, ∀ h : x ≠ y, ∀ h' : x ≠ w, f ⟨(x, y), h⟩ = f ⟨(x, w), h'⟩)

private theorem outside {X : Type} [Uncountable X] {s : Set X} (hs : s.Countable) :
    ∃ x, x ∉ s :=
  nonempty_compl.mpr fun he ↦ not_countable_univ (he ▸ hs)

/-- Two spare coordinates outside the support suffice to see the entire range. -/
theorem HasCountableSupport.countable_range {f : Off X → Y}
    (h : HasCountableSupport f) : (range f).Countable := by
  by_cases hX : Countable X
  · exact Set.countable_range _
  let : Uncountable X := ⟨hX⟩
  obtain ⟨E, he, hr, hc⟩ := h
  obtain ⟨a, ha⟩ := outside he
  obtain ⟨b, hb⟩ := outside (he.insert a)
  let S := insert a (insert b E)
  have hs : S.Countable := (he.insert b).insert a
  have rep (x y : X) (hxy : x ≠ y) :
      ∃ z ∈ S, z ≠ y ∧ (x = z ∨ x ∉ E ∧ z ∉ E) := by
    by_cases hx : x ∈ E
    · exact ⟨x, .inr (.inr hx), hxy, .inl rfl⟩
    by_cases hy : a = y
    · subst y
      exact ⟨b, .inr (.inl rfl), fun e ↦ hb (.inl e), .inr ⟨hx, fun h ↦ hb (.inr h)⟩⟩
    exact ⟨a, .inl rfl, hy, .inr ⟨hx, ha⟩⟩
  have small : (Subtype.val ⁻¹' (S ×ˢ S) : Set (Off X)).Countable :=
    (hs.prod hs).preimage Subtype.val_injective
  apply (small.image f).mono
  rintro _ ⟨⟨⟨x, y⟩, hxy⟩, rfl⟩
  obtain ⟨z, hz, hzy, hzx⟩ := rep x y hxy
  obtain ⟨w, hw, hwz, hwy⟩ := rep y z hzy.symm
  refine ⟨⟨(z, w), hwz.symm⟩, ⟨hz, hw⟩, ?_⟩
  calc
    f ⟨(z, w), hwz.symm⟩ = f ⟨(z, y), hzy⟩ := by
      rcases hwy with rfl | h
      · rfl
      · exact hc _ h.2 _ h.1 _ _ _
    _ = f ⟨(x, y), hxy⟩ := by
      rcases hzx with rfl | h
      · rfl
      · exact hr _ h.2 _ h.1 _ _ _

variable [TopologicalSpace X] [T2Space X] [TopologicalSpace Y] [T2Space Y]

private theorem from_dense {j : D → X} (hd : Dense (range j)) {a b x : X}
    {f g : X → Y} (hf : ContinuousAt f x) (hg : ContinuousAt g x)
    (ha : x ≠ a) (hb : x ≠ b)
    (h : ∀ i, j i ≠ a → j i ≠ b → f (j i) = g (j i)) : f x = g x := by
  have := mem_closure_iff_nhdsWithin_neBot.mp (hd x)
  apply tendsto_nhds_unique_of_eventuallyEq
    (hf.continuousWithinAt (s := range j)) (hg.continuousWithinAt (s := range j))
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds (isOpen_ne_fun continuous_id continuous_const |>.mem_nhds ha),
    mem_nhdsWithin_of_mem_nhds (isOpen_ne_fun continuous_id continuous_const |>.mem_nhds hb)]
    with z hz hza hzb
  obtain ⟨i, rfl⟩ := hz
  exact h i hza hzb

private theorem common_rows {j : D → X} (hd : Dense (range j)) {p : X}
    (hp : ∀ i, j i ≠ p) {F : X → X → Y}
    (hrow : ∀ x y, x ≠ y → ContinuousAt (F x) y)
    (hcol : ∀ x y, x ≠ y → ContinuousAt (fun z ↦ F z y) x)
    (hc : ∀ y, y ≠ p → {x | F x y ≠ F p y}.Countable)
    {t : Set D} (ht : t.Countable)
    (h : ∀ i k, k ∉ t → j i ≠ j k → F (j i) (j k) = F (j i) p) :
    ∃ E : Set X, E.Countable ∧ p ∈ E ∧
      ∀ x ∉ E, ∀ z ∉ E, ∀ y, x ≠ y → z ≠ y → F x y = F z y := by
  by_cases huniv : ∀ i, i ∈ t
  · let E := ⋃ i ∈ t, {x | F x (j i) ≠ F p (j i)}
    have he : E.Countable := ht.biUnion fun i _ ↦ hc _ (hp i)
    refine ⟨insert p E, he.insert p, mem_insert _ _, ?_⟩
    intro x hx z hz y hxy hzy
    apply from_dense hd (hrow _ _ hxy) (hrow _ _ hzy) hxy.symm hzy.symm
    intro i _ _
    have agree (u : X) (hu : u ∉ insert p E) : F u (j i) = F p (j i) :=
      by_contra fun hn ↦ hu (.inr (mem_iUnion₂.mpr ⟨i, huniv i, hn⟩))
    exact (agree x hx).trans (agree z hz).symm
  obtain ⟨k, hk⟩ := not_forall.mp huniv
  have good (x : X) (hx : x ≠ p) (i : D) (hi : i ∉ t) (hxi : x ≠ j i) :
      F x (j i) = F x p :=
    from_dense hd (hcol _ _ hxi) (hcol _ _ hx) hxi hx fun n hn _ ↦ h n i hi hn
  let E := ⋃ i ∈ insert k t, {x | F x (j i) ≠ F p (j i)}
  have he : E.Countable := (ht.insert k).biUnion fun i _ ↦ hc _ (hp i)
  have agree (x : X) (hx : x ∉ insert p E) (i : D) (hi : i ∈ insert k t) :
      F x (j i) = F p (j i) := by
    by_contra ne
    exact hx (Or.inr (mem_iUnion₂.mpr ⟨i, hi, ne⟩))
  refine ⟨insert (j k) (insert p E), (he.insert p).insert _, by simp, ?_⟩
  intro x hx z hz y hxy hzy
  simp only [mem_insert_iff, not_or] at hx hz
  have same : F x p = F z p := by
    rw [← good x hx.2.1 k hk hx.1, ← good z hz.2.1 k hk hz.1]
    exact (agree x (by simp [hx.2]) k (by simp)).trans
      (agree z (by simp [hz.2]) k (by simp)).symm
  apply from_dense hd (hrow _ _ hxy) (hrow _ _ hzy) hxy.symm hzy.symm
  intro i hix hiz
  by_cases hi : i ∈ t
  · exact (agree x (by simp [hx.2]) i (Or.inr hi)).trans
      (agree z (by simp [hz.2]) i (Or.inr hi)).symm
  · rw [good x hx.2.1 i hi hix.symm, good z hz.2.1 i hi hiz.symm, same]

private theorem rows {j : D → X} (hm : MatchingsAccumulate j) (hj : Injective j)
    (hd : Dense (range j)) {p : X} (hp : ∀ i, j i ≠ p)
    (ht : Tendsto (id : X → X) cocountable (𝓝 p)) (hδ : IsGδ (diagonal Y))
    (F : X → X → Y) (off : ∀ x y, x ≠ y → ContinuousAt (uncurry F) (x, y)) :
    ∃ E : Set X, E.Countable ∧ p ∈ E ∧
      ∀ x ∉ E, ∀ z ∉ E, ∀ y, x ≠ y → z ≠ y → F x y = F z y := by
  have row (x y : X) (h : x ≠ y) : ContinuousAt (F x) y :=
    (off x y h).comp (f := fun z ↦ (x, z)) (x := y) (continuousAt_const.prodMk continuousAt_id)
  have col (x y : X) (h : x ≠ y) : ContinuousAt (fun z ↦ F z y) x :=
    (off x y h).comp (f := fun z ↦ (z, y)) (x := x) (continuousAt_id.prodMk continuousAt_const)
  have singleton (y : Y) : IsGδ ({y} : Set Y) :=
    hδ.preimage (continuous_id.prodMk (continuous_const (y := y)))
  obtain ⟨t, hct, he⟩ := hm.countable_cover hδ F (fun x ↦ F (j x) p)
    (fun x ↦ (thin_values ht (row _ _ (hp x)) (singleton _)).preimage hj) off
  exact common_rows hd hp row col (fun y hy ↦ thin_values ht (col _ _ hy.symm) (singleton _))
    hct (fun i k hk h ↦ he i k hk (fun e ↦ h (congrArg j e)))

/-- The matching condition on a dense array gives countable support on the entire deleted
square for every continuous map to a Hausdorff space with Gδ diagonal. -/
theorem MatchingsAccumulate.countable_support {j : D → X} (hm : MatchingsAccumulate j)
    (hj : Injective j) (hd : Dense (range j)) {p : X} (hp : ∀ i, j i ≠ p)
    (ht : Tendsto (id : X → X) cocountable (𝓝 p)) (hδ : IsGδ (diagonal Y))
    (f : C(Off X, Y)) : HasCountableSupport f := by
  classical
  have : Nonempty X := ⟨p⟩
  obtain ⟨_, i, _⟩ := hd.nonempty
  let F (x y : X) := if h : x ≠ y then f ⟨(x, y), h⟩ else f ⟨(j i, p), hp i⟩
  have hcont : ContinuousOn (uncurry F) {p | p.1 ≠ p.2} := by
    apply continuousOn_iff_continuous_domRestrict.mpr
    convert f.continuous using 1
    funext p
    exact dite_eq_left p.property
  have off (x y : X) (h : x ≠ y) : ContinuousAt (uncurry F) (x, y) :=
    hcont.continuousAt ((isOpen_ne_fun continuous_fst continuous_snd).mem_nhds h)
  obtain ⟨R, hr, -, hrow⟩ := rows hm hj hd hp ht hδ F off
  obtain ⟨C, hc, -, hcol⟩ := rows hm hj hd hp ht hδ (fun x y ↦ F y x)
    (fun x y h ↦ (off y x h.symm).comp (x := (x, y)) (f := Prod.swap)
      continuous_swap.continuousAt)
  refine ⟨R ∪ C, hr.union hc, ?_, ?_⟩
  · intro x hx z hz y h h'
    simpa only [F, dite_eq_left h, dite_eq_left h'] using
      hrow x (fun e ↦ hx (.inl e)) z (fun e ↦ hz (.inl e)) y h h'
  · intro y hy w hw x h h'
    simpa only [F, dite_eq_left h, dite_eq_left h'] using
      hcol y (fun e ↦ hy (.inr e)) w (fun e ↦ hw (.inr e)) x h.symm h'.symm

/-- Countable images of the deleted square in Hausdorff spaces with Gδ diagonal. -/
theorem MatchingsAccumulate.countable_range {j : D → X} (hm : MatchingsAccumulate j)
    (hj : Injective j) (hd : Dense (range j)) {p : X} (hp : ∀ i, j i ≠ p)
    (ht : Tendsto (id : X → X) cocountable (𝓝 p)) (hδ : IsGδ (diagonal Y))
    (f : C(Off X, Y)) : (range f).Countable := by
  exact (hm.countable_support hj hd hp ht hδ f).countable_range

/-- No separability hypothesis on the metrizable target is needed. -/
theorem MatchingsAccumulate.countable_range_metrizable {j : D → X} (hm : MatchingsAccumulate j)
    (hj : Injective j) (hd : Dense (range j)) {p : X} (hp : ∀ i, j i ≠ p)
    (ht : Tendsto (id : X → X) cocountable (𝓝 p)) {Z : Type*} [TopologicalSpace Z]
    [MetrizableSpace Z] (f : C(Off X, Z)) : (range f).Countable :=
  hm.countable_range (Y := Z) hj hd hp ht isClosed_diagonal.isGδ f

end TopologyByExample.DeletedSquare
