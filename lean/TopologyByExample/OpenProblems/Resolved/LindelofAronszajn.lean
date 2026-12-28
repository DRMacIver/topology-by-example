/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.AronszajnNodes

/-!
# A Lindelöf Aronszajn line without a Souslin subline

Take the nodes of an Aronszajn tree of sequences of positive integers, restrictions of a coherent
sequence of finite-to-one functions, with the lexicographic order in which each node precedes its
extensions. The extensions of a node form an interval. An uncountable set `D` of nodes has
uncountably many pairwise incomparable nodes with uncountably many extensions in `D`. Hence `D` is
not the range of a monotone sequence of length `ω₁`, it is not isomorphic to a set of reals, and
its order topology has uncountable cellularity.

The line is Lindelöf. Given an open cover, call a node bad if its extensions are not covered by a
countable subfamily, and suppose that there are bad nodes of all heights. As chains are countable,
there are a limit `α` and a bad node `t` of height `α` such that for each `ξ < α` some bad node `b`
extends the restriction of `t` to `ξ` and is to the left of `t`, and `t` does not extend `b`. A
neighbourhood of `t` then contains all extensions of such a node `b`, a contradiction. This settles
TBE-OP-1382, a question of Bennett and Lutzer.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Order Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LindelofAronszajn

open OmegaOne AronszajnNodes Opit2Ch01To17

private noncomputable instance : TopologicalSpace Node := Preorder.topology Node

private instance : OrderTopology Node := ⟨rfl⟩

private theorem mk_node : #Node = ℵ₁ := by
  have hO : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  apply le_antisymm
  · have h := Cardinal.mk_iUnion_le_sum_mk (f := fun a : OmegaOne => {t : Node | ht t = a})
    have hu : ⋃ a : OmegaOne, {t : Node | ht t = a} = univ :=
      eq_univ_of_forall fun t => mem_iUnion.mpr ⟨ht t, rfl⟩
    rw [hu, Cardinal.mk_univ] at h
    refine h.trans ((Cardinal.sum_le_sum _ (fun _ => ℵ₀) fun a =>
      (countable_level a).le_aleph0).trans ?_)
    rw [Cardinal.sum_const', hO]
    exact Cardinal.mul_le_max _ _ |>.trans (by simp [Cardinal.aleph0_le_aleph])
  · rw [← hO]
    choose t h using exists_ht
    exact Cardinal.mk_le_of_injective (f := t) fun a b hab => by rw [← h a, hab, h b]

/-- Two incomparable nodes with uncountably many extensions in the set. -/
private theorem exists_pair {D : Set Node} (hD : ¬ D.Countable) :
    ∃ s t, s < t ∧ ¬ Extends t s ∧ Large D s ∧ Large D t := by
  obtain ⟨W, hW, hl, ha⟩ := exists_antichain hD
  obtain ⟨s, hs, t, ht', hne⟩ := not_subsingleton_iff.mp fun h => hW h.countable
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨s, t, h, fun h1 => hne (ha t ht' s hs h1).symm, hl s hs, hl t ht'⟩
  · exact ⟨t, s, h, fun h1 => hne (ha s hs t ht' h1), hl t ht', hl s hs⟩

private theorem large_nonempty {D : Set Node} {t : Node} (h : Large D t) :
    ∃ d ∈ D, Extends d t := by
  by_contra! h1
  exact h (countable_empty.mono fun d hd => h1 d hd.1 hd.2)

private theorem not_strictMono (f : OmegaOne → Node) (hf : StrictMono f) : False := by
  have hD : ¬ (range f).Countable := fun h =>
    not_countable_univ (countable_of_injective_of_countable_image hf.injective.injOn
      (by rwa [image_univ]))
  obtain ⟨s, t, hst, hn, hs, ht'⟩ := exists_pair hD
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := large_nonempty ht'
  refine hs (((countable_Iio i).image f).mono ?_)
  rintro _ ⟨⟨j, rfl⟩, hj⟩
  exact mem_image_of_mem f (hf.lt_iff_lt.mp (lt_of_not_extends hst hn hj hi))

private theorem not_strictAnti (f : OmegaOne → Node) (hf : StrictAnti f) : False := by
  have hD : ¬ (range f).Countable := fun h =>
    not_countable_univ (countable_of_injective_of_countable_image hf.injective.injOn
      (by rwa [image_univ]))
  obtain ⟨s, t, hst, hn, hs, ht'⟩ := exists_pair hD
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := large_nonempty hs
  refine ht' (((countable_Iio i).image f).mono ?_)
  rintro _ ⟨⟨j, rfl⟩, hj⟩
  exact mem_image_of_mem f (hf.lt_iff_gt.mp (lt_of_not_extends hst hn hi hj))

/-- Extensions of two members of an antichain. -/
private theorem lt_or_lt {s t d e : Node} (hst : ¬ Extends s t) (hts : ¬ Extends t s)
    (hd : Extends d s) (he : Extends e t) : d < e ∨ e < d := by
  rcases lt_trichotomy s t with h | h | h
  · exact Or.inl (lt_of_not_extends h hts hd he)
  · exact absurd (h ▸ extends_refl s) hst
  · exact Or.inr (lt_of_not_extends h hst he hd)

private theorem not_real (S : Set ℝ) (f : S → Node) (hS : ¬ S.Countable) (hf : StrictMono f) :
    False := by
  have hD : ¬ (range f).Countable := fun h => by
    have h1 := countable_of_injective_of_countable_image (s := univ) hf.injective.injOn
      (by rwa [image_univ])
    exact hS (countable_coe_iff.mp (countable_univ_iff.mp h1))
  obtain ⟨W, hW, hl, ha⟩ := exists_antichain hD
  have hpair (t : W) : ∃ a b : S, a < b ∧ Extends (f a) t ∧ Extends (f b) t := by
    have h1 : ¬ {d ∈ range f | Extends d t}.Subsingleton := fun h =>
      hl t t.property h.countable
    obtain ⟨_, ⟨⟨a, rfl⟩, h2⟩, _, ⟨⟨b, rfl⟩, h3⟩, hne⟩ := not_subsingleton_iff.mp h1
    rcases lt_or_gt_of_ne fun h : a = b => hne (congrArg f h) with h | h
    · exact ⟨a, b, h, h2, h3⟩
    · exact ⟨b, a, h, h3, h2⟩
  choose a b hab haW hbW using hpair
  have hdisj : (univ : Set W).PairwiseDisjoint fun t => Ioo (a t).val (b t).val := by
    intro s _ t _ hst
    refine disjoint_left.mpr fun x hx hx' => ?_
    have h1 : ¬ Extends s.val t.val := fun h => hst (Subtype.ext (ha s s.property t t.property h))
    have h2 : ¬ Extends t.val s.val := fun h => hst (Subtype.ext (ha t t.property s s.property
      h)).symm
    rcases lt_trichotomy s.val t.val with h | h | h
    · have h3 := hf.lt_iff_lt.mp (lt_of_not_extends h h2 (hbW s) (haW t))
      exact lt_irrefl x (hx.2.trans (lt_trans h3 hx'.1))
    · exact hst (Subtype.ext h)
    · have h3 := hf.lt_iff_lt.mp (lt_of_not_extends h h1 (hbW t) (haW s))
      exact lt_irrefl x (hx'.2.trans (lt_trans h3 hx.1))
  have h1 := hdisj.countable_of_isOpen (fun t _ => isOpen_Ioo)
    fun t _ => nonempty_Ioo.mpr (hab t)
  exact hW (countable_coe_iff.mp (countable_univ_iff.mp h1))

private theorem isAronszajnOrder : IsAronszajnOrder Node inferInstance := by
  refine ⟨mk_node, ?_, ?_, ?_⟩
  · rintro ⟨f, hf⟩
    exact not_strictMono f fun a b h => hf a b h
  · rintro ⟨f, hf⟩
    exact not_strictAnti f fun a b h => hf a b h
  · rintro ⟨S, f, hS, hf⟩
    exact not_real S f hS fun a b h => hf a b h

/-! ### The line is Lindelöf -/

/-- Some member of `B` above `s` is to the left of `r` and is not a restriction of `r`. -/
private def Passed (B : Set Node) (s r : Node) : Prop :=
  ∃ b ∈ B, Extends b s ∧ ∃ i < ht b, (∀ j < i, b.val j = r.val j) ∧ b.val i < r.val i

private theorem Passed.mono {B : Set Node} {s r r' : Node} (h : Passed B s r)
    (hr : Extends r' r) : Passed B s r' := by
  obtain ⟨b, hb, hbs, i, hi, hij, hi'⟩ := h
  have h1 : i < ht r := val_ne_zero.mp (Nat.ne_zero_of_lt hi')
  refine ⟨b, hb, hbs, i, hi, fun j hj => ?_, ?_⟩
  · rw [hr j (hj.trans h1), hij j hj]
  · rwa [hr i h1]

private theorem exists_bound (B : Set Node) (s : Node) :
    ∃ c, ht s ≤ c ∧ ∀ r ∈ B, Extends r s → c ≤ ht r → Passed B s r := by
  have h1 : {r ∈ B | Extends r s ∧ ¬ Passed B s r}.Countable := by
    refine countable_of_chain fun r hr r' hr' => ?_
    have key {r r' : Node} (hr : r ∈ B ∧ Extends r s ∧ ¬ Passed B s r)
        (hr' : r' ∈ B ∧ Extends r' s ∧ ¬ Passed B s r') (h : r < r') : Extends r' r := by
      obtain ⟨i, hi, hi'⟩ := lt_iff.mp h
      by_contra h2
      refine hr'.2.2 ⟨r, hr.1, hr.2.1, i, ?_, hi, hi'⟩
      by_contra! h3
      exact h2 fun j hj => (hi j (hj.trans_le h3)).symm
    rcases lt_trichotomy r r' with h | h | h
    · exact Or.inr (key hr hr' h)
    · exact Or.inl (h ▸ extends_refl r)
    · exact Or.inl (key hr' hr h)
  obtain ⟨c, hc⟩ := bddAbove_of_countable (h1.image ht)
  obtain ⟨d, hd⟩ := exists_gt (max c (ht s))
  refine ⟨d, (le_max_right _ _).trans hd.le, fun r hr hrs hdr => ?_⟩
  by_contra h2
  have h3 := hc (mem_image_of_mem ht (show r ∈ {r ∈ B | _} from ⟨hr, hrs, h2⟩))
  exact (h3.trans (le_max_left c (ht s))).not_gt (hd.trans_le hdr)

/-- A node of `B` of limit height such that members of `B` approach it from the left. -/
private theorem exists_approached {B : Set Node} (hB : ∀ s t, t ∈ B → Extends t s → s ∈ B)
    (hB' : ∀ a, ∃ t ∈ B, ht t = a) :
    ∃ t ∈ B, (∃ a, a < ht t) ∧ (∀ a < ht t, succ a < ht t) ∧
      ∀ a < ht t, Passed B (restrict t a) t := by
  choose c hc hcB using exists_bound B
  have hstep (a : OmegaOne) : ∃ d, a < d ∧ ∀ s, ht s ≤ a → c s ≤ d := by
    obtain ⟨d, hd⟩ := bddAbove_of_countable ((countable_le a).image c)
    obtain ⟨e, he⟩ := exists_gt (max a d)
    exact ⟨e, (le_max_left _ _).trans_lt he, fun s hs =>
      (hd (mem_image_of_mem c hs)).trans ((le_max_right _ _).trans he.le)⟩
  choose d hd hdc using hstep
  let β (n : ℕ) : OmegaOne := d^[n] ⊥
  have hβ (n : ℕ) : β (n + 1) = d (β n) := Function.iterate_succ_apply' d n ⊥
  have hb : BddAbove (range β) := bddAbove_of_countable (countable_range β)
  let α : OmegaOne := ⨆ n, β n
  have hβα (n : ℕ) : β n < α := by
    refine (hd (β n)).trans_le ?_
    rw [← hβ]
    exact le_ciSup hb (n + 1)
  have hα {a : OmegaOne} (ha : a < α) : ∃ n, a < β n := exists_lt_of_lt_ciSup ha
  obtain ⟨t, ht', htα⟩ := hB' α
  rw [← htα] at hβα
  refine ⟨t, ht', ⟨_, hβα 0⟩, fun a ha => ?_, fun a ha => ?_⟩
  · obtain ⟨n, hn⟩ := hα (htα ▸ ha)
    exact (succ_le_of_lt hn).trans_lt (hβα n)
  · obtain ⟨n, hn⟩ := hα (htα ▸ ha)
    have h1 : ht (restrict t a) = a := ht_restrict t ha.le
    have h2 : c (restrict t a) ≤ β (n + 1) := by
      rw [hβ]
      exact hdc _ _ (h1.le.trans hn.le)
    have h3 := h2.trans_lt (hβα (n + 1))
    have h4 := ht_restrict t h3.le
    refine (hcB (restrict t a) (restrict t (c (restrict t a)))
      (hB _ t ht' (extends_restrict t _)) ?_ h4.ge).mono (extends_restrict t _)
    intro i hi
    rw [h1] at hi
    rw [restrict_val_of_lt t hi, restrict_val_of_lt t (hi.trans_le ?_)]
    exact h1.symm.le.trans (hc _)

private instance lindelofSpace : LindelofSpace Node := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcover => ?_⟩
  let good (t : Node) : Prop := ∃ c : Set ι, c.Countable ∧ {s | Extends s t} ⊆ ⋃ i ∈ c, U i
  by_cases hlevel : ∃ a, ∀ t, ht t = a → good t
  · obtain ⟨a, ha⟩ := hlevel
    choose c hc hcU using fun t : {t | ht t = a} => ha t.val t.property
    choose i hi using fun t => mem_iUnion.mp (hcover (mem_univ t))
    have h1 : Countable {t | ht t = a} := (countable_level a).to_subtype
    refine ⟨(⋃ t, c t) ∪ i '' {t | ht t ≤ a},
      (countable_iUnion hc).union ((countable_le a).image i), fun d _ => ?_⟩
    rcases le_total a (ht d) with h2 | h2
    · have h3 := hcU ⟨restrict d a, ht_restrict d h2⟩ (extends_restrict d a)
      obtain ⟨j, hj, hdj⟩ := mem_iUnion₂.mp h3
      exact mem_biUnion (Or.inl (mem_iUnion.mpr ⟨_, hj⟩)) hdj
    · exact mem_biUnion (Or.inr (mem_image_of_mem i h2)) (hi d)
  · exfalso
    push Not at hlevel
    obtain ⟨t, htB, ⟨a, ha⟩, hsucc, hpass⟩ := exists_approached (B := {t | ¬ good t})
      (fun s t h hts hs => h (by
        obtain ⟨c, hc, hcU⟩ := hs
        exact ⟨c, hc, fun d hd => hcU (Extends.trans hd hts)⟩))
      (fun a => by
        obtain ⟨t, h1, h2⟩ := hlevel a
        exact ⟨t, h2, h1⟩)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_univ t))
    have hleast : ∃ b, b < t := by
      obtain ⟨b, -, -, k, -, h1, h2⟩ := hpass a ha
      exact ⟨b, lt_iff.mpr ⟨k, h1, h2⟩⟩
    obtain ⟨u, hu, huU⟩ := exists_Ioc_subset_of_mem_nhds ((hU i).mem_nhds hi) hleast
    obtain ⟨k, hk, hk'⟩ := lt_iff.mp hu
    have hkt : k < ht t := val_ne_zero.mp (Nat.ne_zero_of_lt hk')
    obtain ⟨b, hbB, hbt, l, hl, hl1, hl2⟩ := hpass (succ k) (hsucc k hkt)
    have h1 : ht (restrict t (succ k)) = succ k := ht_restrict t (hsucc k hkt).le
    have hkb : succ k ≤ ht b := h1 ▸ hbt.ht_le
    have h2 {j : OmegaOne} (hj : j ≤ k) : b.val j = t.val j := by
      rw [hbt j (h1.symm ▸ lt_succ_iff.mpr hj), restrict_val_of_lt t (lt_succ_iff.mpr hj)]
    refine hbB ⟨{i}, countable_singleton i, fun x hx => ?_⟩
    refine mem_biUnion (mem_singleton i) (huU ⟨lt_iff.mpr ⟨k, fun j hj => ?_, ?_⟩,
      (lt_iff.mpr ⟨l, fun j hj => ?_, ?_⟩ : x < t).le⟩)
    · rw [hk j hj, hx j ((hj.trans (lt_succ k)).trans_le hkb), h2 hj.le]
    · rwa [hx k ((lt_succ k).trans_le hkb), h2 le_rfl]
    · rw [hx j (hj.trans hl), hl1 j hj]
    · rwa [hx l hl]

/-! ### Subsets are not Souslin lines -/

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
    ⟨#(Set X), by rintro _ ⟨R, -, -, rfl⟩; exact Cardinal.mk_set_le R⟩
  refine countable_of_injective_of_countable_image hi (Cardinal.le_aleph0_iff_set_countable.mp
    ((le_csSup hb ⟨U '' s, ?_, ?_, rfl⟩).trans h))
  · rintro _ ⟨i, hi, rfl⟩
    exact hU i hi
  · rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ hne
    exact hd hi hj fun h => hne (congrArg U h)

private theorem not_souslin (S : Set Node) :
    ¬ @IsSouslinLine S (@Preorder.topology S (@Subtype.preorder Node _ (· ∈ S))) := by
  let : TopologicalSpace S := Preorder.topology S
  have : OrderTopology S := ⟨rfl⟩
  rintro ⟨-, hc, hs⟩
  by_cases hS : S.Countable
  · have := hS.to_subtype
    exact hs inferInstance
  obtain ⟨W, hW, hl, ha⟩ := exists_antichain hS
  let V (t : Node) : Set S := {x | ∃ y z : S, Extends y.val t ∧ Extends z.val t ∧ y < x ∧ x < z}
  refine hW (countable_of_cellularity hc (U := V) (fun s hs t ht' hst => ?_) fun t ht' => ⟨?_, ?_⟩)
  · refine disjoint_left.mpr ?_
    rintro x ⟨y, z, hy, hz, hyx, hxz⟩ ⟨y', z', hy', hz', hyx', hxz'⟩
    have h1 := extends_of_between hy hz hyx.le hxz.le
    have h2 := extends_of_between hy' hz' hyx'.le hxz'.le
    rcases comparable h1 h2 with h | h
    · exact hst (ha s hs t ht' h)
    · exact hst (ha t ht' s hs h).symm
  · have : V t = ⋃ (y : S) (z : S) (_ : Extends y.val t ∧ Extends z.val t), Ioo y z := by
      ext x
      simp only [V, mem_ofPred_eq, mem_iUnion, mem_Ioo, exists_prop, and_assoc]
    rw [this]
    exact isOpen_iUnion fun y => isOpen_iUnion fun z => isOpen_iUnion fun _ => isOpen_Ioo
  · have hD := hl t ht'
    obtain ⟨p, hp⟩ := large_nonempty hD
    obtain ⟨q, hq, hqp⟩ : ∃ q ∈ {d ∈ S | Extends d t}, q ∉ ({p} : Set Node) := by
      by_contra! h
      exact hD ((countable_singleton p).mono h)
    obtain ⟨r, hr, hrp⟩ : ∃ r ∈ {d ∈ S | Extends d t}, r ∉ ({p, q} : Set Node) := by
      by_contra! h
      exact hD (((countable_singleton q).insert p).mono h)
    have key {x y z : Node} (hx : x ∈ S ∧ Extends x t) (hy : y ∈ S) (hz : z ∈ S ∧ Extends z t)
        (hxy : x < y) (hyz : y < z) : (V t).Nonempty :=
      ⟨⟨y, hy⟩, ⟨x, hx.1⟩, ⟨z, hz.1⟩, hx.2, hz.2, hxy, hyz⟩
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hqp hrp
    rcases lt_or_gt_of_ne hqp with h1 | h1 <;> rcases lt_or_gt_of_ne hrp.1 with h2 | h2 <;>
      rcases lt_or_gt_of_ne hrp.2 with h3 | h3
    · exact key hr hq.1 hp h3 h1
    · exact key hq hr.1 hp h3 h2
    · exact absurd (h3.trans (h1.trans h2)) (lt_irrefl r)
    · exact key hq hp.1 hr h1 h2
    · exact key hr hp.1 hq h2 h1
    · exact absurd (h2.trans (h1.trans h3)) (lt_irrefl r)
    · exact key hp hr.1 hq h2 h3
    · exact key hp hq.1 hr h1 h3

/-- There is a Lindelöf Aronszajn line without a subset that is a Souslin line. -/
theorem op1382 : BennettLutzerLindelofAronszajnLineNoSouslinSubline :=
  ⟨Node, inferInstance, isAronszajnOrder, lindelofSpace, fun ⟨S, hS⟩ => not_souslin S hS⟩

end TopologyByExample.OpenProblems.Resolved.LindelofAronszajn
