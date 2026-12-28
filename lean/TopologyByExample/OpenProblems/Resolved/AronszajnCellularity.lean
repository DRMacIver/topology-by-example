/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.SetTheory.Ordinal.Rank

/-!
# Lexicographically ordered Aronszajn trees of countable cellularity

Let `T` be an Aronszajn tree with a compatible lexicographic linear order whose order topology has
countable cellularity. The cone above every node is convex. Let `S` be the set of nodes with
uncountable cone. It is downward closed. If it were countable, the minimal nodes outside `S` would
have only countably many heights, hence there would be countably many of them, and `T` would be a
countable union of countable sets. Finally, the cones above the members of an antichain in `S` are
disjoint and each contains a nonempty open interval, so the antichain is countable. Thus `S` is a
Souslin subtree. This settles TBE-OP-1817, a question of Bennett and Lutzer, in ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.AronszajnCellularity

private theorem countable_of_cellularity {X : Type} [TopologicalSpace X]
    (h : topCellularity X ≤ ℵ₀) {ι : Type} {s : Set ι} {U : ι → Set X}
    (hd : s.PairwiseDisjoint U) (hU : ∀ i ∈ s, IsOpen (U i) ∧ (U i).Nonempty) : s.Countable := by
  have hi : InjOn U s := by
    intro i hi j hj hij
    by_contra hne
    obtain ⟨x, hx⟩ := (hU i hi).2
    exact disjoint_left.mp (hd hi hj hne) hx (hij ▸ hx)
  have hb : BddAbove {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set X),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} :=
    ⟨#(Set X), by rintro _ ⟨R, -, -, rfl⟩; exact mk_set_le R⟩
  refine countable_of_injective_of_countable_image hi (le_aleph0_iff_set_countable.mp
    ((le_csSup hb ⟨U '' s, ?_, ?_, rfl⟩).trans h))
  · rintro _ ⟨i, hi, rfl⟩
    exact hU i hi
  · rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ hne
    exact hd hi hj fun h => hne (congrArg U h)

private theorem isOpen_interval {T : Type} (o : LinearOrder T) (a b : T) :
    @IsOpen T (Preorder.topology T) (Ioo a b) := by
  let : TopologicalSpace T := Preorder.topology T
  have : OrderTopology T := ⟨rfl⟩
  exact isOpen_Ioo

section

variable {T : Type} [PartialOrder T]

private theorem wellFoundedLT
    (h : ∀ t : T, WellFounded fun a b : {s : T // s < t} => a.val < b.val) : WellFoundedLT T := by
  refine ⟨fun t => ⟨t, fun a ha => ?_⟩⟩
  have (b : {s : T // s < t}) : Acc (fun a b : T => a < b) b.val := by
    induction b using (h t).induction with
    | _ b ih => exact ⟨_, fun c hc => ih ⟨c, hc.trans b.property⟩ hc⟩
  exact this ⟨a, ha⟩

variable [WellFoundedLT T]

/-- The height of a node. -/
private noncomputable def height (t : T) : Ordinal.{0} := WellFounded.rank (· < ·) t

private theorem height_lt {s t : T} (h : s < t) : height s < height t :=
  WellFounded.rank_lt_of_rel h

private theorem exists_height (t : T) {o : Ordinal.{0}} (ho : o < height t) :
    ∃ s < t, height s = o := by
  induction t using WellFoundedLT.induction with
  | _ t ih =>
    rw [height, WellFounded.rank_eq, Ordinal.lt_iSup_iff] at ho
    obtain ⟨⟨b, hb⟩, ho⟩ := ho
    rcases (Order.lt_succ_iff.mp ho).lt_or_eq with h | h
    · obtain ⟨s, hs, he⟩ := ih b hb h
      exact ⟨s, hs.trans hb, he⟩
    · exact ⟨b, hb, h.symm⟩

/-- Nodes of the same height in a tree have isomorphic sets of predecessors. -/
private theorem exists_equiv (ht : ∀ a b : T, a ≤ b → ∀ c : T, c ≤ b → a ≤ c ∨ c ≤ a) {s t : T}
    (hst : height s = height t) :
    ∃ e : {a : T // a < s} ≃ {b : T // b < t}, ∀ x y, x.val < y.val ↔ (e x).val < (e y).val := by
  have key (t : T) (a b : {a : T // a < t}) : a.val < b.val ↔ height a.val < height b.val := by
    refine ⟨height_lt, fun h => ?_⟩
    rcases ht a t a.property.le b b.property.le with h' | h'
    · exact h'.lt_of_ne fun he => h.ne (congrArg height he)
    · rcases h'.lt_or_eq with h' | h'
      · exact absurd h (height_lt h').not_gt
      · exact absurd h (h' ▸ lt_irrefl _)
  let r (t : T) (a : {a : T // a < t}) : Iio (height t) := ⟨height a.val, height_lt a.property⟩
  have hr (t : T) : Function.Bijective (r t) := by
    constructor
    · intro a b hab
      have hab' : height a.val = height b.val := congrArg Subtype.val hab
      refine Subtype.ext ?_
      rcases ht a t a.property.le b b.property.le with h' | h'
      · exact h'.eq_or_lt.resolve_right fun h => ((key t a b).mp h).ne hab'
      · exact (h'.eq_or_lt.resolve_right fun h => ((key t b a).mp h).ne hab'.symm).symm
    · rintro ⟨o, ho⟩
      obtain ⟨a, ha, h⟩ := exists_height t ho
      exact ⟨⟨a, ha⟩, Subtype.ext h⟩
  have hE (o : Ordinal.{0}) : o ∈ Iio (height s) ↔ o ∈ Iio (height t) := by rw [hst]
  let e : {a : T // a < s} ≃ {b : T // b < t} :=
    (Equiv.ofBijective _ (hr s)).trans
      ((Equiv.subtypeEquivRight hE).trans (Equiv.ofBijective _ (hr t)).symm)
  have he (x : {a : T // a < s}) : height (e x).val = height x.val := by
    have : (Equiv.ofBijective _ (hr t)) (e x) =
        Equiv.subtypeEquivRight hE (Equiv.ofBijective _ (hr s) x) := by simp [e]
    exact congrArg Subtype.val this
  exact ⟨e, fun x y => by rw [key s, key t, he, he]⟩

private theorem exists_minimal (S : Set T) {t : T} (h : t ∉ S) :
    ∃ m ≤ t, m ∉ S ∧ ∀ s < m, s ∈ S := by
  induction t using WellFoundedLT.induction with
  | _ t ih =>
    by_cases h' : ∀ s < t, s ∈ S
    · exact ⟨t, le_rfl, h, h'⟩
    · push Not at h'
      obtain ⟨s, hs, hsS⟩ := h'
      obtain ⟨m, hm, hm'⟩ := ih s hs hsS
      exact ⟨m, hm.trans hs.le, hm'⟩

private theorem uncountable_nodes (hT : ¬ (univ : Set T).Countable)
    (ht : ∀ a b : T, a ≤ b → ∀ c : T, c ≤ b → a ≤ c ∨ c ≤ a)
    (hl : ∀ t : T, {s : T | ∃ e : {a : T // a < s} ≃ {b : T // b < t},
      ∀ x y, x.val < y.val ↔ (e x).val < (e y).val}.Countable) :
    ¬ {t : T | ¬ (Ici t).Countable}.Countable := by
  intro hS
  let S : Set T := {t : T | ¬ (Ici t).Countable}
  let M : Set T := {t | t ∉ S ∧ ∀ s < t, s ∈ S}
  have hlevel (o : Ordinal.{0}) : {t : T | height t = o}.Countable := by
    rcases ({t : T | height t = o}).eq_empty_or_nonempty with h | ⟨t, rfl⟩
    · rw [h]; exact countable_empty
    · exact (hl t).mono fun s hs => exists_equiv ht hs
  have hheights : (height '' M).Countable := by
    let C : Set Ordinal.{0} := height '' S
    have hC : C.Countable := hS.image _
    have hD : ({o | o ∉ C ∧ Iio o ⊆ C} : Set Ordinal.{0}).Countable := by
      refine Set.Subsingleton.countable ?_
      intro a ha b hb
      rcases lt_trichotomy a b with h | h | h
      · exact (ha.1 (hb.2 h)).elim
      · exact h
      · exact (hb.1 (ha.2 h)).elim
    refine (hC.union hD).mono ?_
    rintro _ ⟨t, ht', rfl⟩
    by_cases h : height t ∈ C
    · exact Or.inl h
    · refine Or.inr ⟨h, fun o ho => ?_⟩
      obtain ⟨s, hs, rfl⟩ := exists_height t ho
      exact ⟨s, ht'.2 s hs, rfl⟩
  have hM : M.Countable := by
    refine (hheights.biUnion fun o _ => hlevel o).mono fun t ht' => ?_
    exact mem_biUnion (mem_image_of_mem _ ht') rfl
  refine hT ((hS.union (hM.biUnion fun t ht' => not_not.mp ht'.1)).mono fun t _ => ?_)
  by_cases h : t ∈ S
  · exact Or.inl h
  · obtain ⟨m, hm, hm'⟩ := exists_minimal S h
    exact Or.inr (mem_biUnion (x := m) hm' hm)

end

private theorem exists_three {T : Type} [LinearOrder T] {C : Set T} (h : ¬ C.Countable) :
    ∃ x ∈ C, ∃ y ∈ C, ∃ z ∈ C, x < y ∧ y < z := by
  have hi : C.Infinite := fun h' => h h'.countable
  obtain ⟨D, hD, hc⟩ := hi.exists_subset_card_eq 3
  let e := D.orderEmbOfFin hc
  exact ⟨e 0, hD (D.orderEmbOfFin_mem hc 0), e 1, hD (D.orderEmbOfFin_mem hc 1), e 2,
    hD (D.orderEmbOfFin_mem hc 2), e.strictMono (by decide), e.strictMono (by decide)⟩

/-- If a lexicographically ordered Aronszajn tree has countable cellularity in the order topology,
then the nodes with uncountable cones form a Souslin subtree. -/
theorem op1817 : Opit2Ch01To17.BennettLutzerCccAronszajnTreeContainsSouslinTree := by
  intro T po o ho hwf _ htree hl _ h1 h2 hc
  have hw := @wellFoundedLT T po hwf
  have hT : ¬ (univ : Set T).Countable := by
    intro h
    have h3 : #T ≤ ℵ₀ := mk_le_aleph0_iff.mpr (countable_univ_iff.mp h)
    rw [ho.1] at h3
    exact absurd h3 (not_le.mpr aleph0_lt_aleph_one)
  have hconv (t x y z : T) (hx : po.le t x) (hz : po.le t z) (hxy : o.lt x y) (hyz : o.lt y z) :
      po.le t y := by
    by_contra hy
    by_cases hyt : po.le y t
    · have hyt' : po.lt y t := @lt_of_le_of_ne T po _ _ hyt fun he =>
        hy (he ▸ po.le_refl t)
      have h3 := h1 y t x hyt' hx
      have h4 := h1 y t z hyt' hz
      exact @lt_asymm T o.toPreorder _ _ hxy (h3.mp (h4.mpr hyz))
    · have h3 := h2 t y hy hyt x y hx (po.le_refl y)
      have h4 := h2 t y hy hyt z y hz (po.le_refl y)
      exact @lt_asymm T o.toPreorder _ _ hyz (h4.mp (h3.mpr hxy))
  refine ⟨{t | ¬ (@Ici T po.toPreorder t).Countable}, @uncountable_nodes T po hw hT htree hl,
    ?_, ?_⟩
  · exact fun t ht s hs h => ht (h.mono fun u hu => po.le_trans _ _ _ hs hu)
  · intro A hA hanti
    let : TopologicalSpace T := @Preorder.topology T o.toPreorder
    have h3 (a : T) : ∃ p : T × T, a ∈ A → (@Ioo T o.toPreorder p.1 p.2).Nonempty ∧
        @Ioo T o.toPreorder p.1 p.2 ⊆ @Ici T po.toPreorder a := by
      by_cases ha : a ∈ A
      · obtain ⟨x, hx, y, hy, z, hz, hxy, hyz⟩ := @exists_three T o _ (hA ha)
        exact ⟨(x, z), fun _ => ⟨⟨y, hxy, hyz⟩, fun u hu => hconv a x u z hx hz hu.1 hu.2⟩⟩
      · exact ⟨(a, a), fun h => (ha h).elim⟩
    choose p hp using h3
    refine countable_of_cellularity hc (U := fun a => @Ioo T o.toPreorder (p a).1 (p a).2) ?_ ?_
    · intro a ha b hb hab
      refine disjoint_left.mpr fun x hx hx' => ?_
      have h4 := htree a x ((hp a ha).2 hx) b ((hp b hb).2 hx')
      exact h4.elim (hanti a ha b hb hab).1 (hanti a ha b hb hab).2
    · intro a ha
      exact ⟨isOpen_interval o _ _, (hp a ha).1⟩

end TopologyByExample.OpenProblems.Resolved.AronszajnCellularity
