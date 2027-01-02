/-
Copyright (c) 2026 David R. MacIver and Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Spaces.VanMill.Construction

/-!
# Van Mill's diagonal construction at uncountable cardinals

Generalization of the proof in `Spaces.VanMill.Construction` to any uncountable cardinal.
This works also at singular cardinals by bounding the cardinality of each stage by the
maximum of the size of the corresponding initial segment and the first infinite cardinal.

The original proof was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. This adaptation was written by Codex (OpenAI's AI model) working under the
direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.VanMill.General

variable {G I : Type} [AddCommGroup G]
variable {κ : Cardinal.{0}}

private abbrev Stage (G : Type) [AddCommGroup G] := AddSubgroup G × Set G

private def Good (p : Stage G) (m : Cardinal.{0}) : Prop :=
  Disjoint (p.1 : Set G) p.2 ∧ #(p.1 : Set G) ≤ m ∧ #p.2 ≤ m

private def Settles (κ : Cardinal.{0}) (p : Stage G) (f : G → G) : Prop :=
  p.2.Nonempty ∧ ((∃ x ∈ p.1, f x ∈ p.2) ∨ ∃ S : Set G, #S < κ ∧ ∀ x : G,
    f x ∈ S ∨ f x + x ∈ S)

private theorem avoid (hG : ∀ x : G, x + x = 0) {p : Stage G} {m : Cardinal.{0}}
    (hm : ℵ₀ ≤ m) (hc : m < κ) (hp : Good p m) (K : Set G) (hK : κ ≤ #K) :
    ∃ x ∈ K, x ∉ p.1 ∧ ∃ H : AddSubgroup G, p.1 ≤ H ∧ x ∈ H ∧ Good (H, p.2) m ∧
      ∀ y ∈ H, y ∈ p.1 ∨ y + x ∈ p.1 := by
  let bad := Set.range fun z : p.1 × p.2 ↦ z.1.val + z.2.val
  have hb : #bad ≤ m := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hp.2.1 hp.2.2).trans_eq (mul_eq_self hm)
  have hn : ¬ K ⊆ (p.1 : Set G) ∪ bad := by
    intro h
    exact hc.not_ge (hK.trans ((mk_le_mk_of_subset h).trans ((mk_union_le _ _).trans
      ((add_le_add hp.2.1 hb).trans_eq (add_eq_self hm)))))
  obtain ⟨x, hx, hxb⟩ := Set.not_subset.mp hn
  let H : AddSubgroup G :=
    { carrier := {y | y ∈ p.1 ∨ y + x ∈ p.1}
      zero_mem' := Or.inl p.1.zero_mem
      add_mem' := by
        intro a b ha hb
        rcases ha with ha | ha <;> rcases hb with hb | hb
        · exact Or.inl (p.1.add_mem ha hb)
        · exact Or.inr (by rw [add_assoc]; exact p.1.add_mem ha hb)
        · exact Or.inr (by rw [add_right_comm]; exact p.1.add_mem ha hb)
        · have h := p.1.add_mem ha hb
          rw [add_add_add_comm, hG, add_zero] at h
          exact Or.inl h
      neg_mem' := by
        intro a ha
        rwa [neg_eq_of_add_eq_zero_right (hG a)] }
  refine ⟨x, hx, fun h ↦ hxb (.inl h), H, fun _ h ↦ Or.inl h,
    Or.inr ((hG x).symm ▸ p.1.zero_mem), ⟨?_, ?_, hp.2.2⟩, fun _ h ↦ h⟩
  · refine disjoint_left.mpr ?_
    intro y hy hy'
    rcases hy with h | h
    · exact disjoint_left.mp hp.1 h hy'
    · apply hxb
      right
      refine ⟨(⟨y + x, h⟩, ⟨y, hy'⟩), ?_⟩
      change y + x + y = x
      rw [add_right_comm, hG, zero_add]
  · have hs : (H : Set G) ⊆ (p.1 : Set G) ∪ (· + x) '' (p.1 : Set G) := by
      intro y hy
      rcases hy with h | h
      · exact Or.inl h
      · exact Or.inr ⟨y + x, h, by simp only [add_assoc, hG, add_zero]⟩
    exact (mk_le_mk_of_subset hs).trans ((mk_union_le _ _).trans
      ((add_le_add hp.2.1 (mk_image_le.trans hp.2.1)).trans_eq (add_eq_self hm)))

private theorem settle (hG : ∀ x : G, x + x = 0) {p : Stage G} {m : Cardinal.{0}}
    (hm : ℵ₀ ≤ m) (hc : m < κ) (hp : Good p m) (hcG : κ ≤ #G)
    (f : G → G) :
    ∃ q : Stage G, p ≤ q ∧ Good q m ∧ Settles κ q f := by
  let T := {x : G | f x ∉ p.1 ∧ f x + x ∉ p.1}
  rcases lt_or_ge #T κ with h | h
  · have hn : ¬ (univ : Set G) ⊆ (p.1 : Set G) := fun he ↦
      (hp.2.1.trans_lt hc).not_ge (hcG.trans (mk_univ.ge.trans (mk_le_mk_of_subset he)))
    obtain ⟨y, -, hy⟩ := Set.not_subset.mp hn
    refine ⟨(p.1, insert y p.2), ⟨le_rfl, Set.subset_insert _ _⟩, ⟨?_, hp.2.1, ?_⟩,
      ⟨y, Set.mem_insert _ _⟩, Or.inr ⟨(p.1 : Set G) ∪ f '' T, ?_, ?_⟩⟩
    · exact disjoint_left.mpr fun z hz hz' ↦ hz'.elim (fun he ↦ hy (he ▸ hz))
        (disjoint_left.mp hp.1 hz)
    · exact mk_insert_le.trans ((add_le_add hp.2.2 (one_lt_aleph0.le.trans hm)).trans_eq
        (add_eq_self hm))
    · exact (mk_union_le _ _).trans_lt (Cardinal.add_lt_of_lt (hm.trans hc.le)
        (hp.2.1.trans_lt hc) (mk_image_le.trans_lt h))
    · intro x
      by_cases h₁ : f x ∈ p.1
      · exact Or.inl (Or.inl h₁)
      by_cases h₂ : f x + x ∈ p.1
      · exact Or.inr (Or.inl h₂)
      exact Or.inl (Or.inr ⟨x, ⟨h₁, h₂⟩, rfl⟩)
  obtain ⟨x, hx, -, H, hH, hxH, hg, hmem⟩ := avoid hG hm hc hp T h
  refine ⟨(H, insert (f x) p.2), ⟨hH, Set.subset_insert _ _⟩, ⟨?_, hg.2.1, ?_⟩,
    ⟨f x, Set.mem_insert _ _⟩, Or.inl ⟨x, hxH, Set.mem_insert _ _⟩⟩
  · refine disjoint_left.mpr ?_
    intro y hy hy'
    rcases hy' with rfl | hy'
    · exact (hmem _ hy).elim hx.1 hx.2
    · exact disjoint_left.mp hg.1 hy hy'
  · exact mk_insert_le.trans ((add_le_add hp.2.2 (one_lt_aleph0.le.trans hm)).trans_eq
      (add_eq_self hm))

private theorem good_sup {J : Type} [LinearOrder J] {P : J → Stage G} {m : Cardinal.{0}}
    (hm : ℵ₀ ≤ m) (hJ : #J ≤ m) (hP : Monotone P) (hg : ∀ j, Good (P j) m) :
    Good (⨆ j, P j) m := by
  cases isEmpty_or_nonempty J with
  | inl h =>
    simpa [Good, AddSubgroup.coe_bot] using one_lt_aleph0.le.trans hm
  | inr h =>
    have hmono : Monotone fun j ↦ (P j).1 := fun _ _ h ↦ (hP h).1
    have bound (s : J → Set G) (hs : ∀ j, #(s j) ≤ m) : #(⋃ j, s j) ≤ m :=
      (mk_iUnion_le s).trans ((mul_le_mul' hJ (ciSup_le hs)).trans_eq (mul_eq_self hm))
    unfold Good
    rw [Prod.fst_iSup, Prod.snd_iSup, AddSubgroup.coe_iSup_of_directed hmono.directed_le,
      Set.iSup_eq_iUnion]
    refine ⟨disjoint_left.mpr ?_, bound _ fun j ↦ (hg j).2.1, bound _ fun j ↦ (hg j).2.2⟩
    intro x hx hx'
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
    obtain ⟨k, hik, hjk⟩ := hP.directed_le i j
    exact disjoint_left.mp (hg k).1 (hik.1 hi) (hjk.2 hj)

private theorem run (hκ : ℵ₀ < κ) {J : Type} [LinearOrder J] [WellFoundedLT J]
    (hG : ∀ x : G, x + x = 0) (hJ : ∀ i : J, #(Iio i) < κ)
    (f : J → G → G) (K : J → Set G) (hK : ∀ i, #(K i) = κ) :
    ∃ P : J → Stage G, Monotone P ∧ (∀ i, Good (P i) κ ∧ Settles κ (P i) (f i)) ∧
      ∀ i, ∃ x ∈ K i, x ∈ (P i).1 ∧ ∀ j < i, x ∉ (P j).1 := by
  classical
  let m (i : J) := max #(Iio i) ℵ₀
  have hm (i : J) : ℵ₀ ≤ m i := le_max_right _ _
  have hc (i : J) : m i < κ := max_lt (hJ i) hκ
  have step (i : J) (p : Stage G) :
      ∃ q : Stage G, Good p (m i) → p ≤ q ∧ Good q (m i) ∧ Settles κ q (f i) ∧
        ∃ x ∈ K i, x ∈ q.1 ∧ x ∉ p.1 := by
    by_cases hp : Good p (m i)
    · obtain ⟨x, hx, hn, H, hH, hxH, hg, -⟩ := avoid hG (hm i) (hc i) hp (K i) (hK i).ge
      obtain ⟨q, hq, hgq, hs⟩ := settle hG (hm i) (hc i) hg
        ((hK i).ge.trans (mk_set_le _)) (f i)
      exact ⟨q, fun _ ↦ ⟨le_trans (show p ≤ (H, p.2) from ⟨hH, le_rfl⟩) hq, hgq, hs,
        x, hx, hq.1 hxH, hn⟩⟩
    · exact ⟨p, fun h ↦ (hp h).elim⟩
  choose nextStage hnext using step
  let F (i : J) (prev : ∀ j, j < i → Stage G) :=
    nextStage i (⨆ j : Iio i, prev j.val j.property)
  let P : J → Stage G := wellFounded_lt.fix F
  have spec (i : J) : (∀ j < i, P j ≤ P i) ∧ Good (P i) (m i) ∧ Settles κ (P i) (f i) ∧
      ∃ x ∈ K i, x ∈ (P i).1 ∧ ∀ j < i, x ∉ (P j).1 := by
    induction i using (wellFounded_lt (α := J)).induction with
    | h i ih =>
      let R : Iio i → Stage G := fun j ↦ P j.val
      have hr : Monotone R := by
        intro j k hjk
        rcases hjk.eq_or_lt with rfl | h
        · exact le_rfl
        · exact (ih k.val k.property).1 j.val h
      have hg : Good (⨆ j, R j) (m i) := by
        apply good_sup (hm i) (le_max_left _ _) hr
        intro j
        obtain ⟨hd, ha, hb⟩ := (ih j.val j.property).2.1
        have hle : m j.val ≤ m i :=
          max_le_max (mk_le_mk_of_subset (Iio_subset_Iio (le_of_lt j.property))) le_rfl
        exact ⟨hd, ha.trans hle, hb.trans hle⟩
      have he : P i = nextStage i (⨆ j, R j) := wellFounded_lt.fix_eq F i
      obtain ⟨hle, hgood, hs, x, hx, hx', hn⟩ := hnext i _ hg
      rw [he]
      exact ⟨fun j hj ↦ (le_iSup R ⟨j, hj⟩).trans hle, hgood, hs, x, hx, hx',
        fun j hj h ↦ hn ((le_iSup R ⟨j, hj⟩).1 h)⟩
  refine ⟨P, fun i j hij ↦ hij.eq_or_lt.elim (fun h ↦ h ▸ le_rfl) ((spec j).1 i), fun i ↦ ?_,
    fun i ↦ (spec i).2.2.2⟩
  obtain ⟨hd, ha, hb⟩ := (spec i).2.1
  exact ⟨⟨hd, ha.trans (hc i).le, hb.trans (hc i).le⟩, (spec i).2.2.1⟩

/-- Van Mill's diagonal argument. The subgroup meets each prescribed set in `κ`
many points. For each prescribed function carrying the subgroup into itself, a small set
captures the value or the displacement at every point of the ambient group. -/
public theorem diagonal (hκ : ℵ₀ < κ) (hG : ∀ x : G, x + x = 0) (hI : #I = κ) (f : I → G → G)
    (K : I → Set G) (hK : ∀ i, #(K i) = κ) :
    ∃ H : AddSubgroup G, H ≠ ⊤ ∧ (∀ i, #↥(K i ∩ (H : Set G)) = κ) ∧
      ∀ i, (∃ x ∈ H, f i x ∉ H) ∨ ∃ S : Set G, #S < κ ∧ ∀ x : G, f i x ∈ S ∨ f i x + x ∈ S := by
  have hII : #(I × I) = κ := by
    rw [mk_prod, lift_id, hI, Cardinal.mul_eq_self hκ.le]
  obtain ⟨ord, wf, ho⟩ := Cardinal.exists_ord_eq_type_lt (I × I)
  have hJ (i : I × I) : #(Iio i) < κ := (mk_Iio_lt i ho).trans_eq hII
  obtain ⟨P, hp, hg, hx⟩ := run hκ hG hJ (fun i ↦ f i.1) (fun i ↦ K i.1) (fun i ↦ hK i.1)
  have hd := (good_sup hκ.le hII.le hp fun i ↦ (hg i).1).1
  refine ⟨(⨆ i, P i).1, ?_, ?_, ?_⟩
  · obtain ⟨i⟩ := mk_ne_zero_iff.mp (hI.trans_ne
      ((aleph0_pos.trans hκ).ne'))
    obtain ⟨x, hx⟩ := (hg (i, i)).2.1
    intro he
    exact disjoint_left.mp hd (show x ∈ (⨆ i, P i).1 by rw [he]; exact AddSubgroup.mem_top _)
      ((le_iSup P (i, i)).2 hx)
  · intro i
    refine le_antisymm ((mk_le_mk_of_subset inter_subset_left).trans_eq (hK i)) ?_
    choose x hmem using hx
    have hinj : Function.Injective x := by
      intro a b he
      rcases lt_trichotomy a b with h | h | h
      · exact ((hmem b).2.2 a h (he ▸ (hmem a).2.1)).elim
      · exact h
      · exact ((hmem a).2.2 b h (he.symm ▸ (hmem b).2.1)).elim
    let g : I → ↥(K i ∩ ((⨆ j, P j).1 : Set G)) := fun j ↦
      ⟨x (i, j), (hmem (i, j)).1, (le_iSup P (i, j)).1 (hmem (i, j)).2.1⟩
    exact hI.ge.trans (mk_le_of_injective (f := g) fun a b h ↦
      congrArg Prod.snd (@hinj (i, a) (i, b) (congrArg Subtype.val h)))
  · intro i
    rcases (hg (i, i)).2.2 with ⟨x, hx, hy⟩ | hs
    · exact Or.inl ⟨x, (le_iSup P (i, i)).1 hx,
        fun h ↦ disjoint_left.mp hd h ((le_iSup P (i, i)).2 hy)⟩
    · exact Or.inr hs

end TopologyByExample.VanMill.General
