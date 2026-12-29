/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import all TopologyByExample.Theorems.GroupCellularity
import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Two stars in a pseudocompact group

Choose a countable family of open sets closed under finite intersections, small
translations and witnesses to two sets meeting a common cover element. Around
each point of any open set O there is a member B of this family such that every
nonempty member inside B meets O.

Apply this to the members of the cover. Inside each resulting B, meet the countably
many tests in turn, keeping the chosen cover elements centred on nested open sets.
Pseudocompactness provides a point whose star is dense in B. Finitely many of the
sets B have dense union, so the second stars of the corresponding points cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.GroupStars

open GeneralAndOrdered

section Countable

variable {X : Type} [TopologicalSpace X] [CompletelyRegularSpace X] [PseudocompactSpace X]

private theorem meets (s : ℕ → Set X) (ho : ∀ n, IsOpen (s n))
    (hne : ∀ n, (s n).Nonempty) (hd : Antitone s) :
    ∃ x, ∀ n, x ∈ closure (s n) := by
  by_contra! h
  have hl : LocallyFinite s := by
    intro x
    obtain ⟨n, hn⟩ := h x
    refine ⟨(closure (s n))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hn,
      (finite_Iio n).subset ?_⟩
    rintro m ⟨y, hym, hy⟩
    exact lt_of_not_ge fun e ↦ hy (subset_closure (hd e hym))
  exact infinite_univ ((finite_nonempty_locallyFinite_open hl ho).subset fun n _ ↦ hne n)

private theorem directed {ι : Type} [Nonempty ι] [Countable ι] (s : ι → Set X)
    (ho : ∀ i, IsOpen (s i)) (hne : ∀ i, (s i).Nonempty)
    (hd : ∀ i j, ∃ k, s k ⊆ s i ∧ s k ⊆ s j) :
    ∃ x, ∀ i, x ∈ closure (s i) := by
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  choose f hf hg using hd
  let r : ℕ → ι := Nat.rec (e 0) fun n i ↦ f i (e n)
  have ha : Antitone (s ∘ r) := antitone_nat_of_succ_le fun n ↦ hf _ _
  obtain ⟨x, hx⟩ := meets (s ∘ r) (fun n ↦ ho _) (fun n ↦ hne _) ha
  refine ⟨x, fun i ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he i
  exact closure_mono (hg (r n) (e n)) (hx (n + 1))

private theorem finite_dense {ι : Type} [Countable ι] (s : ι → Set X)
    (ho : ∀ i, IsOpen (s i)) (hc : ∀ x, ∃ i, x ∈ s i) :
    ∃ F : Finset ι, Dense (⋃ i ∈ F, s i) := by
  classical
  by_contra! h
  let t (F : Finset ι) := (closure (⋃ i ∈ F, s i))ᶜ
  have hn (F) : (t F).Nonempty := by
    by_contra hh
    exact h F fun x ↦ by_contra fun hx ↦ hh ⟨x, hx⟩
  have anti : Antitone t := fun _ _ h ↦
    compl_subset_compl.mpr (closure_mono (biUnion_subset_biUnion_left h))
  obtain ⟨x, hx⟩ := directed t (fun _ ↦ isClosed_closure.isOpen_compl) hn
    (fun i j ↦ ⟨i ∪ j, anti Finset.subset_union_left, anti Finset.subset_union_right⟩)
  obtain ⟨i, hi⟩ := hc x
  obtain ⟨y, hy, hn'⟩ := mem_closure_iff.mp (hx {i}) _ (ho i) hi
  exact hn' (subset_closure (mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, hy⟩))

end Countable

private theorem close_pairs {α : Type} (a : α) (f : α → α → Set α)
    (hf : ∀ x y, (f x y).Countable) :
    ∃ C : Set α, C.Countable ∧ a ∈ C ∧ ∀ x ∈ C, ∀ y ∈ C, f x y ⊆ C := by
  let step (D : Set α) := D ∪ ⋃ x ∈ D, ⋃ y ∈ D, f x y
  let s : ℕ → Set α := Nat.rec {a} fun _ ↦ step
  have hm : Monotone s := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hc (n : ℕ) : (s n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact ih.union (ih.biUnion fun x _ ↦ ih.biUnion fun y _ ↦ hf x y)
  refine ⟨⋃ n, s n, countable_iUnion hc, mem_iUnion.mpr ⟨0, rfl⟩, fun x hx y hy ↦ ?_⟩
  obtain ⟨m, hm'⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn'⟩ := mem_iUnion.mp hy
  refine fun z hz ↦ mem_iUnion.mpr ⟨max m n + 1, Or.inr ?_⟩
  exact mem_iUnion₂.mpr ⟨x, hm (le_max_left m n) hm',
    mem_iUnion₂.mpr ⟨y, hm (le_max_right m n) hn', hz⟩⟩

section Selection

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [PseudocompactSpace G]

private def joins (𝒰 : Set (Set G)) (P Q : Set G) : Prop :=
  ∃ U ∈ 𝒰, (P ∩ U).Nonempty ∧ (Q ∩ U).Nonempty

private structure Family (𝒰 B : Set (Set G)) : Prop where
  count : B.Countable
  whole : univ ∈ B
  opened : ∀ P ∈ B, IsOpen P
  inter : ∀ P ∈ B, ∀ Q ∈ B, P ∩ Q ∈ B
  centre : ∀ P ∈ B, P.Nonempty → ∃ W ∈ B, 1 ∈ W ∧ ∃ y : G,
    ∀ h ∈ closure W, y * h⁻¹ ∈ P
  small : ∀ W ∈ B, 1 ∈ W → ∀ x, ∃ P ∈ B, x ∈ P ∧ ∀ y ∈ P, x⁻¹ * y ∈ W
  choose : ∀ P ∈ B, ∀ Q ∈ B, joins 𝒰 P Q →
    ∃ U ∈ 𝒰, U ∈ B ∧ (Q ∩ U).Nonempty ∧ ∃ V ∈ B, V.Nonempty ∧ closure V ⊆ P ∩ U

omit [PseudocompactSpace G] in
private theorem centre_aux (P : Set G) :
    ∃ W : Set G, IsOpen P → P.Nonempty → IsOpen W ∧ 1 ∈ W ∧
      ∃ y : G, ∀ h ∈ closure W, y * h⁻¹ ∈ P := by
  by_cases h : IsOpen P ∧ P.Nonempty
  · obtain ⟨ho, y, hy⟩ := h
    have h1 : (fun z : G ↦ y * z⁻¹) ⁻¹' P ∈ 𝓝 (1 : G) :=
      (ho.preimage (continuous_const.mul continuous_inv)).mem_nhds (by simpa)
    obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset h1
    exact ⟨interior F, fun _ _ ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr hf, y,
      fun _ hz ↦ hs (closure_minimal interior_subset hc hz)⟩⟩
  exact ⟨univ, fun ho hn ↦ (h ⟨ho, hn⟩).elim⟩

private theorem translate_aux (W : Set G) :
    ∃ C : Set (Set G), C.Countable ∧ (IsOpen W → 1 ∈ W →
      ∀ x, ∃ P ∈ C, IsOpen P ∧ x ∈ P ∧ ∀ y ∈ P, x⁻¹ * y ∈ W) := by
  by_cases h : IsOpen W ∧ 1 ∈ W
  · obtain ⟨V, hv, hsmall⟩ := GroupCellularity.small (h.1.mem_nhds h.2) 1
    obtain ⟨A, ha⟩ := GroupCellularity.finite_cover (interior V) isOpen_interior
      ⟨1, mem_interior_iff_mem_nhds.mpr hv⟩
    let f (a : G) := (fun y ↦ a⁻¹ * y) ⁻¹' interior V
    refine ⟨f '' A, A.countable_toSet.image _, fun _ _ x ↦ ?_⟩
    obtain ⟨a, ham, hx⟩ := ha x
    refine ⟨f a, mem_image_of_mem _ ham, isOpen_interior.preimage
      (continuous_const.mul continuous_id), hx, fun y hy ↦ ?_⟩
    have hm := hsmall (a⁻¹ * x) (interior_subset hx) (a⁻¹ * y) (interior_subset hy)
    simpa [mul_assoc] using hm
  exact ⟨∅, countable_empty, fun ho hm ↦ (h ⟨ho, hm⟩).elim⟩

private theorem family (𝒰 : Set (Set G)) (ho : ∀ U ∈ 𝒰, IsOpen U) :
    ∃ B, Family 𝒰 B := by
  have pair (P Q : Set G) : ∃ U V : Set G, IsOpen P → joins 𝒰 P Q →
      U ∈ 𝒰 ∧ (Q ∩ U).Nonempty ∧ IsOpen V ∧ V.Nonempty ∧ closure V ⊆ P ∩ U := by
    by_cases h : IsOpen P ∧ joins 𝒰 P Q
    · obtain ⟨hp, U, hu, ⟨x, hx⟩, hq⟩ := h
      obtain ⟨F, hf, hc, hs⟩ :=
        exists_mem_nhds_isClosed_subset ((hp.inter (ho U hu)).mem_nhds hx)
      exact ⟨U, interior F, fun _ _ ↦ ⟨hu, hq, isOpen_interior,
        ⟨x, mem_interior_iff_mem_nhds.mpr hf⟩, (closure_minimal interior_subset hc).trans hs⟩⟩
    exact ⟨∅, ∅, fun hp hj ↦ (h ⟨hp, hj⟩).elim⟩
  choose U V hpair using pair
  choose W hw using centre_aux (G := G)
  choose C hc ht using translate_aux (G := G)
  let f (P Q : Set G) := insert (P ∩ Q) (insert (W P) (insert (U P Q) (insert (V P Q) (C P))))
  obtain ⟨D, hd, hd1, hD⟩ := close_pairs univ f
    (fun P Q ↦ ((((hc P).insert _).insert _).insert _).insert _)
  refine ⟨{P ∈ D | IsOpen P}, hd.mono (sep_subset _ _), ⟨hd1, isOpen_univ⟩,
    fun _ h ↦ h.2, fun P hp Q hq ↦ ⟨hD P hp.1 Q hq.1 (Or.inl rfl), hp.2.inter hq.2⟩,
    ?_, ?_, ?_⟩
  · intro P hp hn
    obtain ⟨hwo, hw1, hy⟩ := hw P hp.2 hn
    exact ⟨W P, ⟨hD P hp.1 P hp.1 (Or.inr (Or.inl rfl)), hwo⟩, hw1, hy⟩
  · intro P hp h1 x
    obtain ⟨Q, hq, hqo, hx, hy⟩ := ht P hp.2 h1 x
    exact ⟨Q, ⟨hD P hp.1 P hp.1 (Or.inr (Or.inr (Or.inr (Or.inr hq)))), hqo⟩, hx, hy⟩
  · intro P hp Q hq hj
    obtain ⟨hu, hqu, hv, hn, hs⟩ := hpair P Q hp.2 hj
    have h := hD P hp.1 Q hq.1
    exact ⟨_, hu, ⟨h (Or.inr (Or.inr (Or.inl rfl))), ho _ hu⟩, hqu,
      _, ⟨h (Or.inr (Or.inr (Or.inr (Or.inl rfl)))), hv⟩, hn, hs⟩

open scoped Pointwise

omit [PseudocompactSpace G] in
private theorem shrink {O : Set G} {x : G} (ho : IsOpen O) (hx : x ∈ O) (H : Set G) :
    ∃ A : Set G, IsOpen A ∧ x ∈ A ∧ closure (A * H) ⊆ O * H := by
  have h : (fun z : G × G ↦ z.1 * z.2) ⁻¹' O ∈ 𝓝 ((1 : G), x) :=
    (ho.preimage continuous_mul).mem_nhds (by simpa)
  rw [nhds_prod_eq] at h
  obtain ⟨T, ht, D, hd, hh⟩ := mem_prod_iff.mp h
  refine ⟨interior D, isOpen_interior, mem_interior_iff_mem_nhds.mpr hd, fun y hy ↦ ?_⟩
  have hn : (fun z : G ↦ y * z⁻¹) ⁻¹' T ∈ 𝓝 y :=
    (continuous_const.mul continuous_inv).continuousAt.preimage_mem_nhds (by simpa)
  obtain ⟨z, hz, hm⟩ := mem_closure_iff_nhds.mp hy _ hn
  obtain ⟨a, ha, b, hb, rfl⟩ := mem_mul.mp hm
  refine mem_mul.mpr ⟨y * (a * b)⁻¹ * a, hh (show (y * (a * b)⁻¹, a) ∈ T ×ˢ D from
    ⟨hz, interior_subset ha⟩), b, hb, ?_⟩
  rw [mul_assoc, inv_mul_cancel_right]

variable {𝒰 B : Set (Set G)}

private def Traces (B : Set (Set G)) (P O : Set G) : Prop :=
  ∀ Q ∈ B, Q.Nonempty → Q ⊆ P → (Q ∩ O).Nonempty

/-- All nonempty tests inside a suitable neighbourhood of x see the given open set. -/
private theorem reflect_open (h : Family 𝒰 B) {O : Set G} {x : G}
    (ho : IsOpen O) (hx : x ∈ O) :
    ∃ P ∈ B, x ∈ P ∧ Traces B P O := by
  let I := {W ∈ B | 1 ∈ W}
  have : Countable I := (h.count.mono (sep_subset _ _)).to_subtype
  have : Nonempty I := ⟨⟨univ, h.whole, trivial⟩⟩
  let H := ⋂ W : I, closure W.val
  obtain ⟨A, ha, hax, hsub⟩ := shrink ho hx H
  have key : ∃ W : I, ∀ y, x⁻¹ * y ∈ W.val → y ∈ O * H := by
    by_contra! hn
    let D (W : I) := (fun y ↦ x⁻¹ * y) ⁻¹' W.val \ closure (A * H)
    have hD (W : I) : IsOpen (D W) :=
      ((h.opened _ W.property.1).preimage (continuous_const.mul continuous_id)).sdiff
        isClosed_closure
    have hd (W : I) : (D W).Nonempty := by
      obtain ⟨y, hy, hy'⟩ := hn W
      exact ⟨y, hy, mt (@hsub y) hy'⟩
    have hi (W V : I) : ∃ Z, D Z ⊆ D W ∧ D Z ⊆ D V :=
      ⟨⟨W.val ∩ V.val, h.inter _ W.property.1 _ V.property.1, W.property.2, V.property.2⟩,
        fun _ hy ↦ ⟨hy.1.1, hy.2⟩, fun _ hy ↦ ⟨hy.1.2, hy.2⟩⟩
    let := IsTopologicalGroup.rightUniformSpace G
    obtain ⟨y, hy⟩ := directed D hD hd hi
    have hm : x⁻¹ * y ∈ H := mem_iInter.mpr fun W ↦
      map_mem_closure (continuous_const.mul continuous_id) (hy W) fun _ hz ↦ hz.1
    have hyA : y ∈ A * H := mem_mul.mpr ⟨x, hax, _, hm, mul_inv_cancel_left _ _⟩
    obtain ⟨_, hz, hz'⟩ := mem_closure_iff.mp (hy (Classical.arbitrary I)) _
      (ha.mul_right (t := H)) hyA
    exact hz'.2 (subset_closure hz)
  obtain ⟨W, hw⟩ := key
  obtain ⟨P, hp, hpx, hf⟩ := h.small _ W.property.1 W.property.2 x
  refine ⟨P, hp, hpx, fun Q hq hn hs ↦ ?_⟩
  obtain ⟨V, hv, hv1, y, hy⟩ := h.centre Q hq hn
  have hyq : y ∈ Q := by simpa using hy 1 (subset_closure hv1)
  obtain ⟨a, ham, b, hb, he⟩ := mem_mul.mp (hw y (hf _ (hs hyq)))
  have he' := hy b (mem_iInter.mp hb ⟨V, hv, hv1⟩)
  rw [← he, mul_inv_cancel_right] at he'
  exact ⟨a, he', ham⟩

private def Good (𝒰 B : Set (Set G)) (P : Set G) : Prop :=
  P ∈ B ∧ P.Nonempty ∧ ∃ U ∈ 𝒰, Traces B P U

/-- For a good P there is a single point whose star is dense in P. -/
private theorem dense_star (h : Family 𝒰 B) {P : Set G} (hp : Good 𝒰 B P) :
    ∃ y, P ⊆ closure (starSet {y} 𝒰) := by
  obtain ⟨hp, hne, U, hu, hit⟩ := hp
  let I := {Q ∈ B | Q.Nonempty ∧ Q ⊆ P}
  let start : I := ⟨P, hp, hne, Subset.rfl⟩
  have : Nonempty I := ⟨start⟩
  have : Countable I := (h.count.mono (sep_subset _ _)).to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat I
  have meet (Q : I) : (Q.val ∩ U).Nonempty :=
    hit _ Q.property.1 Q.property.2.1 Q.property.2.2
  have step (Q R : I) : ∃ V : I, closure V.val ⊆ Q.val ∧
      ∃ W ∈ 𝒰, W ∈ B ∧ (R.val ∩ W).Nonempty ∧ closure V.val ⊆ W := by
    obtain ⟨W, hw, hb, hrw, V, hv, hn, hs⟩ :=
      h.choose _ Q.property.1 _ R.property.1 ⟨U, hu, meet Q, meet R⟩
    have hsub := hs.trans inter_subset_left
    exact ⟨⟨V, hv, hn, subset_closure.trans (hsub.trans Q.property.2.2)⟩,
      hsub, W, hw, hb, hrw, hs.trans inter_subset_right⟩
  choose f hf hg using step
  let s : ℕ → I := Nat.rec start fun n Q ↦ f Q (e n)
  have hd : Antitone (fun n ↦ (s n).val) :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hf _ _)
  let := IsTopologicalGroup.rightUniformSpace G
  obtain ⟨y, hy⟩ := meets _ (fun n ↦ h.opened _ (s n).property.1)
    (fun n ↦ (s n).property.2.1) hd
  refine ⟨y, fun x hx ↦ mem_closure_iff.mpr fun O ho hxo ↦ ?_⟩
  obtain ⟨A, ha, hxa, ht⟩ := reflect_open h ho hxo
  let R : I := ⟨A ∩ P, h.inter _ ha _ hp, ⟨x, hxa, hx⟩, inter_subset_right⟩
  obtain ⟨n, hn⟩ := he R
  obtain ⟨W, hw, hb, hrw, hsub⟩ := hg (s n) (e n)
  have hyw : y ∈ W := hsub (hy (n + 1))
  rw [hn] at hrw
  obtain ⟨z, ⟨_, hz⟩, hzo⟩ := ht _ (h.inter _ R.property.1 _ hb) hrw
    (inter_subset_left.trans (show R.val ⊆ A from inter_subset_left))
  exact ⟨z, hzo, mem_sUnion.mpr ⟨W, ⟨hw, ⟨y, rfl, hyw⟩⟩, hz⟩⟩

/-- Every pseudocompact group is 2-starcompact. -/
public theorem two_star : IsTwoStarCompact G := by
  intro 𝒰 ho hc
  obtain ⟨B, h⟩ := family 𝒰 ho
  have cv (x : G) : ∃ U ∈ 𝒰, x ∈ U :=
    mem_sUnion.mp (by rw [hc]; trivial)
  let I := {P | Good 𝒰 B P}
  have : Countable I := (h.count.mono (show I ⊆ B from fun _ h ↦ h.1)).to_subtype
  have cover (x : G) : ∃ P : I, x ∈ P.val := by
    obtain ⟨U, hu, hx⟩ := cv x
    obtain ⟨P, hp, hxp, ht⟩ := reflect_open h (ho U hu) hx
    exact ⟨⟨P, hp, ⟨x, hxp⟩, U, hu, ht⟩, hxp⟩
  let := IsTopologicalGroup.rightUniformSpace G
  obtain ⟨F, hf⟩ := finite_dense (fun P : I ↦ P.val) (fun P ↦ h.opened _ P.property.1) cover
  choose y hy using fun P : I ↦ dense_star h P.property
  refine ⟨y '' F, F.finite_toSet.image _, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨U, hu, hx⟩ := cv x
  obtain ⟨z, hz, hz'⟩ := dense_iff_inter_open.mp hf U (ho U hu) ⟨x, hx⟩
  obtain ⟨P, hp, hzp⟩ := mem_iUnion₂.mp hz'
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp (hy P hzp) U (ho U hu) hz
  obtain ⟨W, ⟨hwc, v, hv, hvw⟩, hww⟩ := mem_sUnion.mp hw'
  rw [mem_singleton_iff] at hv
  subst v
  refine mem_sUnion.mpr ⟨U, ⟨hu, ⟨w, ?_, hw⟩⟩, hx⟩
  exact mem_sUnion.mpr ⟨W, ⟨hwc, ⟨_, mem_image_of_mem _ hp, hvw⟩⟩, hww⟩

end Selection

/-- The group requested in TBE-OP-3052 does not exist. -/
public theorem not_op3052 : ¬ BonanzingaMatveevPseudocompactGroupNotTwoStarcompact := by
  rintro ⟨G, _, _, _, _, _, h⟩
  exact h two_star

end TopologyByExample.OpenProblems.Resolved.GroupStars
