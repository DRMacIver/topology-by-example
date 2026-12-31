/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Theorems.SparseTwin007

/-!
# A surjective Čech closure operator on the natural numbers

Give every subset `A` a preimage `B ⊆ A`. Require the complement of `B` to be a
neighbourhood at each point outside `A`, and make a subset of `B` meet every
finite intersection of the neighbourhoods assigned at each point of `A ∖ B`.

A countable dense sequence in a Cantor cube of weight continuum supplies a fresh
binary column at each step. The complements chosen at later steps meet every
nonempty finite intersection of earlier conditions. Thus all the required
intersections survive the recursion.

The existence of such an operator in ZFC is due to F. Galvin and P. Simon.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.Price

private abbrev I := (𝔠 : Cardinal.{0}).ord.ToType

private def targets : I ≃ Set ℕ := Classical.choice (Cardinal.eq.mp (by
  rw [mk_set, mk_nat, two_power_aleph0, mk_ord_toType]))

private lemma exists_table : ∃ r : I → ℕ → Bool, ∀ F : Finset I, ∀ p : I → Bool,
    ∃ x : ℕ, ∀ i ∈ F, r i x = p i := by
  obtain ⟨e⟩ : Nonempty (I ↪ (ℕ → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0, mk_ord_toType]
  have : SeparableSpace (I → Bool) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨r, hr⟩ := exists_dense_seq (I → Bool)
  refine ⟨fun i x ↦ r x i, fun F p ↦ ?_⟩
  let V : Set (I → Bool) := (F : Set I).pi fun i ↦ {p i}
  have hv : IsOpen V := isOpen_set_pi F.finite_toSet fun _ _ ↦ isOpen_discrete _
  obtain ⟨x, hx⟩ := hr.exists_mem_open hv ⟨p, fun _ _ ↦ rfl⟩
  exact ⟨x, hx⟩

private def bit := exists_table.choose

private abbrev Holds (F : Finset (Set ℕ)) (x : ℕ) := ∀ V ∈ F, x ∈ V
private abbrev Matches (G : Finset I) (p : I → Bool) (x : ℕ) := ∀ i ∈ G, bit i x = p i

/-- Every nonempty old cell meets every finite condition on unreserved columns. -/
private def Good (U : Set (Set ℕ)) (S : Set I) : Prop :=
  ∀ (F : Finset (Set ℕ)), (∀ V ∈ F, V ∈ U) → ∀ x, Holds F x →
    ∀ (G : Finset I) (p : I → Bool), (∀ i ∈ G, i ∉ S) → ∃ y, Holds F y ∧ Matches G p y

private structure Move where
  B : Set ℕ
  P : Set ℕ
  reserve : Set I
  small : reserve.Countable

private def Move.opens (m : Move) : Set (Set ℕ) := {m.P, m.Bᶜ}

private structure Valid (U : Set (Set ℕ)) (S : Set I) (A : Set ℕ) (m : Move) : Prop where
  good : Good (U ∪ m.opens) (S ∪ m.reserve)
  sub : m.B ⊆ A
  core : m.P ⊆ m.B
  proper : A = univ → m.B ≠ A
  meet : ∀ (F : Finset (Set ℕ)), (∀ V ∈ F, V ∈ U) → ∀ x, Holds F x →
    ∃ y, Holds F y ∧ y ∉ m.B
  hit : ∀ (F : Finset (Set ℕ)), (∀ V ∈ F, V ∈ U) → ∀ x, Holds F x →
    x ∈ A → x ∉ m.B → ∃ y, Holds F y ∧ y ∈ m.P

private def Witness (U : Set (Set ℕ)) (S : Set I) (A : Set ℕ) (x : ℕ) (G : Finset I) : Prop :=
  (∀ i ∈ G, i ∉ S) ∧ ∃ F : Finset (Set ℕ), (∀ V ∈ F, V ∈ U) ∧ Holds F x ∧
    ∀ y, Holds F y → Matches G (fun i ↦ bit i x) y → y ∈ A

private def region (U : Set (Set ℕ)) (S : Set I) (A : Set ℕ) :=
  {x | ∃ G, Witness U S A x G}

private lemma fresh {S T : Set I} (hS : #S < 𝔠) (hT : T.Countable) :
    ∃ j, j ∉ S ∪ T := by
  have h := (mk_union_le S T).trans_lt (add_lt_of_lt aleph0_le_continuum hS
    (hT.le_aleph0.trans_lt aleph0_lt_continuum))
  by_contra! hn
  rw [eq_univ_of_forall hn, mk_univ, mk_ord_toType] at h
  exact h.false

private lemma extend {U : Set (Set ℕ)} {S : Set I} (h : Good U S)
    (hS : #S < 𝔠) (A : Set ℕ) : ∃ m, Valid U S A m := by
  classical
  let E := region U S A
  choose support hs using fun x : E ↦ x.property
  let T : Set I := ⋃ x : E, (support x : Set I)
  have hT : T.Countable := countable_iUnion fun x ↦ (support x).countable_toSet
  obtain ⟨j, hj⟩ := fresh hS hT
  let P := {x ∈ E | bit j x = false}
  let B := A \ {x ∈ E | bit j x = true}
  let m : Move := ⟨B, P, insert j T, hT.insert _⟩
  have hEA : E ⊆ A := by
    rintro x ⟨G, _, F, _, hx, ha⟩
    exact ha x hx fun _ _ ↦ rfl
  have hPB : P ⊆ B := fun x hx ↦ ⟨hEA hx.1, fun he ↦ Bool.false_ne_true
    (hx.2.symm.trans he.2)⟩
  have hQ (F : Finset (Set ℕ)) (hF : ∀ V ∈ F, V ∈ U) (x : ℕ) (hx : Holds F x)
      (G : Finset I) (p : I → Bool) (hG : ∀ i ∈ G, i ∉ S ∪ m.reserve) :
      ∃ y, Holds F y ∧ Matches G p y ∧ y ∉ B := by
    let L := insert j G
    let q := Function.update p j true
    have hL : ∀ i ∈ L, i ∉ S := by
      intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact fun hh ↦ hj (.inl hh)
      · exact fun hh ↦ hG i hi (.inl hh)
    have restrict (y : ℕ) (hy : Matches L q y) : Matches G p y := by
      intro i hi
      have hn : i ≠ j := fun e ↦ hG i hi (.inr (mem_insert_iff.mpr (.inl e)))
      exact (hy i (Finset.mem_insert_of_mem hi)).trans (Function.update_of_ne hn _ _)
    by_cases ha : ∀ y, Holds F y → Matches L q y → y ∈ A
    · obtain ⟨y, hy, hq⟩ := h F hF x hx L q hL
      have he : y ∈ E := ⟨L, hL, F, hF, hy, fun z hz h' ↦
        ha z hz fun i hi ↦ (h' i hi).trans (hq i hi)⟩
      refine ⟨y, hy, restrict y hq, fun hb ↦ hb.2 ⟨he, ?_⟩⟩
      simpa [q] using hq j (Finset.mem_insert_self _ _)
    · push Not at ha
      obtain ⟨y, hy, hq, hn⟩ := ha
      exact ⟨y, hy, restrict y hq, fun hb ↦ hn hb.1⟩
  have hP (F : Finset (Set ℕ)) (hF : ∀ V ∈ F, V ∈ U) (x : ℕ) (hx : Holds F x)
      (he : x ∈ E) (G : Finset I) (p : I → Bool) (hG : ∀ i ∈ G, i ∉ S ∪ m.reserve) :
      ∃ y, Holds F y ∧ Matches G p y ∧ y ∈ P := by
    let K := support ⟨x, he⟩
    obtain ⟨hK, H, hH, hxH, ha⟩ := hs ⟨x, he⟩
    have hKT (i : I) (hi : i ∈ K) : i ∈ T := mem_iUnion.mpr ⟨⟨x, he⟩, hi⟩
    let L := insert j (K ∪ G)
    let q (i : I) := if i = j then false else if i ∈ K then bit i x else p i
    have hL : ∀ i ∈ L, i ∉ S := by
      intro i hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact fun hh ↦ hj (.inl hh)
      · rcases Finset.mem_union.mp hi with hi | hi
        · exact hK i hi
        · exact fun hh ↦ hG i hi (.inl hh)
    obtain ⟨y, hy, hq⟩ := h (F ∪ H)
      (fun V hv ↦ (Finset.mem_union.mp hv).elim (hF V) (hH V)) x
      (fun V hv ↦ (Finset.mem_union.mp hv).elim (hx V) (hxH V)) L q hL
    have hyH : Holds H y := fun V hv ↦ hy V (Finset.mem_union_right _ hv)
    have hyK : Matches K (fun i ↦ bit i x) y := by
      intro i hi
      have hn : i ≠ j := fun e ↦ hj (.inr (e ▸ hKT i hi))
      exact (hq i (Finset.mem_insert_of_mem (Finset.mem_union_left _ hi))).trans
        (by simp [q, hn, hi])
    have hyE : y ∈ E :=
      ⟨K, hK, H, hH, hyH, fun z hz hzK ↦ ha z hz fun i hi ↦ (hzK i hi).trans (hyK i hi)⟩
    refine ⟨y, fun V hv ↦ hy V (Finset.mem_union_left _ hv), ?_, hyE, ?_⟩
    · intro i hi
      have hn : i ≠ j := fun e ↦ hG i hi (.inr (mem_insert_iff.mpr (.inl e)))
      have hnk : i ∉ K := fun hk ↦ hG i hi (.inr (mem_insert_of_mem _ (hKT i hk)))
      exact (hq i (Finset.mem_insert_of_mem (Finset.mem_union_right _ hi))).trans
        (by simp [q, hn, hnk])
    · simpa [q] using hq j (Finset.mem_insert_self _ _)
  refine ⟨m, ?_, fun _ h' ↦ h'.1, hPB, ?_, ?_, ?_⟩
  · intro F hF x hx G p hG
    let H := F.filter (· ∈ U)
    have hH (V : Set ℕ) (hv : V ∈ H) : V ∈ U := (Finset.mem_filter.mp hv).2
    have hxH : Holds H x := fun V hv ↦ hx V (Finset.mem_filter.mp hv).1
    by_cases hp : P ∈ F
    · have hxP : x ∈ P := hx P hp
      obtain ⟨y, hy, hq, hyP⟩ := hP H hH x hxH hxP.1 G p hG
      refine ⟨y, ?_, hq⟩
      intro V hv
      rcases hF V hv with hu | (rfl | hv')
      · exact hy V (Finset.mem_filter.mpr ⟨hv, hu⟩)
      · exact hyP
      · rw [mem_singleton_iff.mp hv'] at hv
        exact False.elim (hx _ hv (hPB hxP))
    · obtain ⟨y, hy, hq, hyQ⟩ := hQ H hH x hxH G p hG
      refine ⟨y, ?_, hq⟩
      intro V hv
      rcases hF V hv with hu | (rfl | hv')
      · exact hy V (Finset.mem_filter.mpr ⟨hv, hu⟩)
      · exact (hp hv).elim
      · rw [mem_singleton_iff.mp hv']
        exact hyQ
  · intro ha hb
    obtain ⟨y, hy⟩ := exists_table.choose_spec {j} (fun _ ↦ true)
    have he : y ∈ E := ⟨∅, by simp, ∅, by simp, by simp [Holds], fun z _ _ ↦
      ha.symm ▸ mem_univ z⟩
    have hyB : y ∈ m.B := (hb.trans ha).symm ▸ mem_univ y
    exact hyB.2 ⟨he, hy j (by simp)⟩
  · intro F hF x hx
    obtain ⟨y, hy, -, hny⟩ := hQ F hF x hx ∅ (fun _ ↦ true) (by simp)
    exact ⟨y, hy, hny⟩
  · intro F hF x hx hxA hn
    have he : x ∈ E := by
      by_contra he
      exact hn ⟨hxA, fun hc ↦ he hc.1⟩
    obtain ⟨y, hy, -, hyp⟩ := hP F hF x hx he ∅ (fun _ ↦ true) (by simp)
    exact ⟨y, hy, hyp⟩

private def past (i : I) (f : ∀ j : I, j < i → Move) :=
  ⋃ j : Iio i, (f j j.property).opens

private def used (i : I) (f : ∀ j : I, j < i → Move) :=
  ⋃ j : Iio i, (f j j.property).reserve

private lemma small_used (i : I) (f : ∀ j : I, j < i → Move) : #(used i f) < 𝔠 := by
  have hi : #(Iio i) < 𝔠 := (mk_Iio_lt i (by simp [I])).trans_eq (mk_ord_toType _)
  refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum hi ?_)
  exact (ciSup_le' fun j : Iio i ↦ (f j j.property).small.le_aleph0).trans_lt aleph0_lt_continuum

open scoped Classical in
private def step (i : I) (f : ∀ j : I, j < i → Move) : Move :=
  if h : Good (past i f) (used i f) then (extend h (small_used i f) (targets i)).choose
  else ⟨∅, ∅, ∅, countable_empty⟩

private def moves : I → Move := WellFoundedLT.fix step
private def before (i : I) := past i (fun j _ ↦ moves j)
private def reserved (i : I) := used i (fun j _ ↦ moves j)

private lemma old {i j : I} (h : j < i) :
    (moves j).opens ⊆ before i :=
  fun _ hv ↦ mem_iUnion.mpr ⟨⟨j, h⟩, hv⟩

private lemma valid (i : I) : Valid (before i) (reserved i) (targets i) (moves i) := by
  classical
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have h : Good (before i) (reserved i) := by
      intro F hF x hx G p hG
      by_cases he : F.Nonempty
      · choose index hindex using fun V : F ↦ mem_iUnion.mp (hF V V.property)
        let K := F.attach.image fun V ↦ (index V).val
        have hK : K.Nonempty := he.attach.image _
        let j := K.max' hK
        obtain ⟨v, -, hv⟩ := Finset.mem_image.mp (Finset.max'_mem K hK)
        have hji : j < i := hv.ge.trans_lt (index v).property
        apply (ih j hji).good F _ x hx G p
        · intro a ha hs
          apply hG a ha
          rcases hs with hs | hs
          · obtain ⟨k, hk⟩ := mem_iUnion.mp hs
            exact mem_iUnion.mpr ⟨⟨k, k.property.trans hji⟩, hk⟩
          · exact mem_iUnion.mpr ⟨⟨j, hji⟩, hs⟩
        · intro V hv
          let k := index ⟨V, hv⟩
          have hkj : k.val ≤ j := Finset.le_max' K _
            (Finset.mem_image.mpr ⟨⟨V, hv⟩, Finset.mem_attach _ _, rfl⟩)
          have hVk : V ∈ (moves k).opens := hindex ⟨V, hv⟩
          rcases hkj.eq_or_lt with e | hlt
          · exact .inr (e ▸ hVk)
          · exact .inl (old hlt hVk)
      · obtain ⟨y, hy⟩ := exists_table.choose_spec G p
        exact ⟨y, fun V hv ↦ (he ⟨V, hv⟩).elim, hy⟩
    have eq : moves i = step i (fun j _ ↦ moves j) := by
      unfold moves
      rw [WellFoundedLT.fix_eq]
    unfold before reserved at h
    rw [eq, step, dite_eq_left h]
    exact (extend h (small_used i (fun j _ ↦ moves j)) (targets i)).choose_spec

private def Q (i : I) : Set ℕ := (moves i).Bᶜ

private lemma hit (i : I) (x : ℕ) (hx : x ∈ targets i) (hn : x ∉ (moves i).B) :
    ∀ (J : Finset I), (∀ j ∈ J, x ∉ targets j) →
      ∃ y ∈ (moves i).P, ∀ j ∈ J, y ∈ Q j := by
  classical
  have early (J : Finset I) (hJ : ∀ j ∈ J, x ∉ targets j) (hl : ∀ j ∈ J, j < i) :
      ∃ y ∈ (moves i).P, ∀ j ∈ J, y ∈ Q j := by
    have ho (V : Set ℕ) (hv : V ∈ J.image Q) : V ∈ before i := by
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hv
      exact old (hl j hj) (.inr rfl)
    have hy : Holds (J.image Q) x := by
      intro V hv
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hv
      exact fun hb ↦ hJ j hj ((valid j).sub hb)
    obtain ⟨y, hy', hp⟩ := (valid i).hit _ ho x hy hx hn
    exact ⟨y, hp, fun j hj ↦ hy' _ (Finset.mem_image_of_mem Q hj)⟩
  intro J
  induction J using Finset.induction_on_max with
  | empty => exact fun hJ ↦ early _ hJ (by simp)
  | insert j J hl ih =>
    intro hJ
    rcases lt_trichotomy j i with hj | rfl | hj
    · apply early _ hJ
      intro k hk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact hj
      · exact (hl k hk).trans hj
    · exact (hJ _ (Finset.mem_insert_self _ _) hx).elim
    obtain ⟨u, hpu, hu⟩ := ih fun k hk ↦ hJ k (Finset.mem_insert_of_mem hk)
    let F := insert (moves i).P (J.image Q)
    have ho (V : Set ℕ) (hv : V ∈ F) : V ∈ before j := by
      rcases Finset.mem_insert.mp hv with rfl | hv
      · exact old hj (.inl rfl)
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hv
      exact old (hl k hk) (.inr rfl)
    have huF : Holds F u := by
      intro V hv
      rcases Finset.mem_insert.mp hv with rfl | hv
      · exact hpu
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hv
      exact hu k hk
    obtain ⟨y, hy, hny⟩ := (valid j).meet F ho u huF
    refine ⟨y, hy _ (Finset.mem_insert_self _ _), fun k hk ↦ ?_⟩
    rcases Finset.mem_insert.mp hk with rfl | hk
    · exact hny
    exact hy _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem Q hk))

private def close (A : Set ℕ) : Set ℕ :=
  {x | ∀ J : Finset I, (∀ j ∈ J, x ∉ targets j) → ∃ y ∈ A, ∀ j ∈ J, y ∈ Q j}

private lemma extensive (A : Set ℕ) : A ⊆ close A :=
  fun x hx _ h ↦ ⟨x, hx, fun j hj hb ↦ h j hj ((valid j).sub hb)⟩

private lemma unions (A B : Set ℕ) : close (A ∪ B) = close A ∪ close B := by
  ext x
  constructor
  · intro hx
    by_contra h
    change ¬ (x ∈ close A ∨ x ∈ close B) at h
    obtain ⟨ha, hb⟩ := not_or.mp h
    change ¬ ∀ J : Finset I, (∀ j ∈ J, x ∉ targets j) → ∃ y ∈ A, ∀ j ∈ J, y ∈ Q j at ha
    change ¬ ∀ J : Finset I, (∀ j ∈ J, x ∉ targets j) → ∃ y ∈ B, ∀ j ∈ J, y ∈ Q j at hb
    obtain ⟨J, hJ, hA⟩ := not_forall.mp ha |>.imp fun _ ↦ not_imp.mp
    obtain ⟨K, hK, hB⟩ := not_forall.mp hb |>.imp fun _ ↦ not_imp.mp
    obtain ⟨y, hy, hq⟩ := hx (J ∪ K) (fun j hj ↦ (Finset.mem_union.mp hj).elim (hJ j) (hK j))
    rcases hy with hy | hy
    · exact hA ⟨y, hy, fun j hj ↦ hq j (Finset.mem_union_left _ hj)⟩
    · exact hB ⟨y, hy, fun j hj ↦ hq j (Finset.mem_union_right _ hj)⟩
  · rintro (hx | hx) J hJ
    · obtain ⟨y, hy, hq⟩ := hx J hJ
      exact ⟨y, .inl hy, hq⟩
    · obtain ⟨y, hy, hq⟩ := hx J hJ
      exact ⟨y, .inr hy, hq⟩

private lemma value (i : I) : close (moves i).B = targets i := by
  ext x
  constructor
  · intro hx
    by_contra hn
    obtain ⟨y, hy, hq⟩ := hx {i} (by simpa using hn)
    exact hq i (by simp) hy
  · intro hx
    by_cases hb : x ∈ (moves i).B
    · exact extensive _ hb
    intro J hJ
    obtain ⟨y, hy, hq⟩ := hit i x hx hb J hJ
    exact ⟨y, (valid i).core hy, hq⟩

/-- TBE-OP-1053. A surjective extensive finite-union preserving map other than the identity. -/
public theorem op1053 : PearlTopologyProceedings1.PearlQ01CechClosureFunctionOnNatZfc := by
  obtain ⟨i, hi⟩ := targets.surjective univ
  refine ⟨close, ⟨(moves i).B, fun he ↦ (valid i).proper hi (he.symm.trans (value i))⟩,
    extensive, unions, fun A ↦ ?_⟩
  obtain ⟨j, rfl⟩ := targets.surjective A
  exact ⟨_, value j⟩

end TopologyByExample.OpenProblems.Resolved.Price
