/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
import Mathlib.Topology.Perfect
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# Continuum resolvability under CH

In a crowded countably compact regular space, iterating the operation of
taking accumulation points of countable subsets gives dense sets at all
countable stages. Each open set missing a successive difference contains a
nonempty countable set without isolated points. On the closure of such a
set we can find continuum many disjoint dense sets under CH. Take a maximal
family of disjoint closures and use the successive differences elsewhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Comfort

variable {X : Type} [TopologicalSpace X]

/-- All accumulation points witnessed by countable subsets. -/
private def points (S : Set X) : Set X :=
  {x | ∃ D ⊆ S, D.Countable ∧ AccPt x (𝓟 D)}

private theorem points_mono {S T : Set X} (h : S ⊆ T) : points S ⊆ points T := by
  rintro x ⟨D, hd, hc, hx⟩
  exact ⟨D, hd.trans h, hc, hx⟩

private theorem closure_subset_points [T1Space X] {S A : Set X} (hc : A.Countable)
    (ha : A ⊆ points S) : closure A ⊆ points S := by
  intro x hx
  by_cases h : x ∈ A
  · exact ha h
  choose D hd hdc hp using fun y : A ↦ ha y.property
  have : Countable A := hc.to_subtype
  refine ⟨⋃ y, D y, iUnion_subset hd, countable_iUnion hdc, accPt_iff_nhds.mpr ?_⟩
  intro U hu
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  obtain ⟨y, hy, hya⟩ := mem_closure_iff.mp hx V ho hxv
  have hne : y ≠ x := fun e ↦ h (e ▸ hya)
  obtain ⟨z, ⟨⟨hz, hzx⟩, hzd⟩, -⟩ := accPt_iff_nhds.mp (hp ⟨y, hya⟩) (V \ {x})
    ((ho.sdiff isClosed_singleton).mem_nhds ⟨hy, hne⟩)
  exact ⟨z, ⟨hv hz, mem_iUnion.mpr ⟨⟨y, hya⟩, hzd⟩⟩, hzx⟩

variable [T3Space X] [CountablyCompactSpace X]

private theorem dense_points (h : ∀ x : X, ¬ IsOpen ({x} : Set X)) {S : Set X}
    (hs : Dense S) : Dense (points S) := by
  refine dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_
  obtain ⟨C, hc, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  have hxi := mem_interior_iff_mem_nhds.mpr hc
  have hi : (interior C ∩ S).Infinite := by
    intro hf
    have hle : interior C ⊆ interior C ∩ S :=
      (show interior C ⊆ closure (interior C ∩ S) from
        fun y hy ↦ mem_closure_iff.mpr fun V hv hy' ↦ by
          obtain ⟨z, ⟨hz, hz'⟩, hzS⟩ := hs.inter_open_nonempty _
            (hv.inter isOpen_interior) ⟨y, hy', hy⟩
          exact ⟨z, hz, hz', hzS⟩).trans hf.isClosed.closure_subset
    have ho := (show IsOpen (interior C) from isOpen_interior).sdiff
      (show (interior C \ {x}).Finite from (hf.subset hle).sdiff).isClosed
    rw [Set.sdiff_sdiff_right_self, inter_singleton_of_mem hxi] at ho
    exact h x ho
  obtain ⟨D, hd, hdc, hdi⟩ := hi.exists_subset_countable_infinite
  obtain ⟨y, hy, hp⟩ := hcl.isCountablyCompact.exists_accPt_of_infinite
    (hd.trans (inter_subset_left.trans interior_subset)) hdi
  exact ⟨y, hsub hy, D, hd.trans inter_subset_right, hdc, hp⟩

private theorem dense_inter {I : Type} [LinearOrder I] [Countable I]
    (S : I → Set X) (ha : Antitone S) (hd : ∀ i, Dense (points (S i))) :
    Dense (⋂ i, points (S i)) := by
  cases isEmpty_or_nonempty I with
  | inl _ => simp
  | inr _ =>
    refine dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_
    obtain ⟨C, hc, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
    choose f hf hmem using fun i ↦ (hd i).inter_open_nonempty _ isOpen_interior
      ⟨x, mem_interior_iff_mem_nhds.mpr hc⟩
    have ht : Tendsto f atTop (𝓟 C) := tendsto_principal.mpr
      (Eventually.of_forall fun i ↦ interior_subset (hf i))
    obtain ⟨z, hz, hp⟩ := hcl.isCountablyCompact ht
    refine ⟨z, hsub hz, mem_iInter.mpr fun i ↦ ?_⟩
    apply closure_subset_points ((to_countable (Ici i)).image f) _
      (mapClusterPt_atTop_iff_forall_mem_closure.mp hp i)
    rintro _ ⟨j, hj, rfl⟩
    exact points_mono (ha hj) (hmem j)

omit [T3Space X] [CountablyCompactSpace X] in
private theorem close_under_witnesses {U H : Set X} (hu : IsOpen U)
    (hne : (U ∩ H).Nonempty) (hs : U ∩ H ⊆ points H) :
    ∃ A ⊆ U, A.Nonempty ∧ A.Countable ∧ Preperfect A := by
  classical
  obtain ⟨x, hx⟩ := hne
  choose D hd hdc hp using fun y : ↥(U ∩ H) ↦ hs y.property
  let nextSet (B : Set X) := ⋃ y : ↥(U ∩ H), ⋃ (_ : y.val ∈ B), U ∩ D y
  let S (n : ℕ) := nextSet^[n] {x}
  have step (n : ℕ) : S (n + 1) = nextSet (S n) :=
    Function.iterate_succ_apply' _ _ _
  have aux (n : ℕ) : S n ⊆ U ∩ H ∧ (S n).Countable := by
    induction n with
    | zero => exact ⟨singleton_subset_iff.mpr hx, countable_singleton x⟩
    | succ n ih =>
      rw [step]
      refine ⟨iUnion_subset fun y ↦ iUnion_subset fun _ ↦ inter_subset_inter_right _ (hd y),
        ?_⟩
      let T : Set ↥(U ∩ H) := Subtype.val ⁻¹' S n
      have ht : T.Countable := ih.2.preimage Subtype.val_injective
      exact ht.biUnion fun y _ ↦ (hdc y).mono inter_subset_right
  refine ⟨⋃ n, S n, iUnion_subset fun n ↦ (aux n).1.trans inter_subset_left,
    ⟨x, mem_iUnion.mpr ⟨0, rfl⟩⟩, countable_iUnion fun n ↦ (aux n).2,
    preperfect_iff_nhds.mpr ?_⟩
  intro y hy V hv
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  let t : ↥(U ∩ H) := ⟨y, (aux n).1 hn⟩
  obtain ⟨z, ⟨⟨hz, hz'⟩, hzd⟩, hne⟩ := accPt_iff_nhds.mp (hp t) (V ∩ U)
    (inter_mem hv (hu.mem_nhds t.property.1))
  refine ⟨z, ⟨hz, mem_iUnion.mpr ⟨n + 1, ?_⟩⟩, hne⟩
  rw [step]
  exact mem_iUnion.mpr ⟨t, mem_iUnion.mpr ⟨hn, hz', hzd⟩⟩

private theorem layers (h : ∀ x : X, ¬ IsOpen ({x} : Set X)) {I : Type}
    (hi : #I ≤ ℵ₁) :
    ∃ B : I → Set X, Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
      ∀ i U, IsOpen U → U.Nonempty → Disjoint U (B i) →
      ∃ A ⊆ U, A.Nonempty ∧ A.Countable ∧ Preperfect A := by
  classical
  obtain ⟨lo, wf, hl⟩ := exists_ord_eq_type_lt I
  let F (i : I) (p : ∀ j < i, Set X) := ⋂ j : Iio i, points (p j.val j.property)
  let H : I → Set X := WellFoundedLT.fix F
  have he (i : I) : H i = ⋂ j : Iio i, points (H j.val) := by
    conv_lhs => unfold H; rw [WellFoundedLT.fix_eq]
  have hle {i j : I} (hij : i < j) : H j ⊆ points (H i) := by
    rw [he j]
    exact iInter_subset (fun k : Iio j ↦ points (H k.val)) ⟨i, hij⟩
  have ha : Antitone H := by
    intro i j hij
    rw [he i]
    exact subset_iInter fun k ↦ hle (lt_of_lt_of_le k.property hij)
  have hd (i : I) : Dense (H i) := by
    induction i using (wellFounded_lt (α := I)).induction with
    | _ i ih =>
      have : Countable (Iio i) :=
        mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((mk_Iio_lt i hl).trans_le hi))
      rw [he]
      exact dense_inter (fun j : Iio i ↦ H j.val) (fun _ _ h ↦ ha h)
        fun j ↦ dense_points h (ih j.val j.property)
  refine ⟨fun i ↦ H i \ points (H i), ?_, ?_⟩
  · intro i j hij
    refine disjoint_left.mpr fun _ h₁ h₂ ↦ ?_
    rcases lt_or_gt_of_ne hij with h | h
    · exact h₁.2 (hle h h₂.1)
    exact h₂.2 (hle h h₁.1)
  intro i U hu hne hdj
  refine close_under_witnesses hu ((hd i).inter_open_nonempty U hu hne) ?_
  rintro y ⟨hy, hy'⟩
  exact by_contra fun hn ↦ disjoint_left.mp hdj hy ⟨hy', hn⟩

private theorem closure_large {A : Set X} (hp : Preperfect A) (ha : A.Nonempty) :
    ¬(closure A).Countable := by
  intro hc
  have : CompactSpace (closure A) :=
    isCompact_iff_compactSpace.mp (hc.isLindelof.isCompact isClosed_closure.isCountablyCompact)
  have : Nonempty (closure A) := ha.closure.to_subtype
  have : Countable (closure A) := hc.to_subtype
  obtain ⟨x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun x : closure A ↦ {x}) (fun _ ↦ isClosed_singleton) (iUnion_of_singleton _)
  have ho : IsOpen ({x} : Set (closure A)) := by
    have he : interior ({x} : Set (closure A)) = {x} := by
      obtain ⟨y, hy⟩ := hx
      have hxy : y = x := interior_subset hy
      exact Subset.antisymm interior_subset (singleton_subset_iff.mpr (hxy ▸ hy))
    exact he ▸ isOpen_interior
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp ho
  have hxU : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U from he.symm ▸ mem_singleton x
  obtain ⟨z, ⟨hz, hz'⟩, hne⟩ :=
    preperfect_iff_nhds.mp hp.perfect_closure.preperfect x.val x.property _ (hu.mem_nhds hxU)
  have heq : (⟨z, hz'⟩ : closure A) ∈ Subtype.val ⁻¹' U := hz
  rw [he] at heq
  exact hne (congrArg Subtype.val (mem_singleton_iff.mp heq))

omit [TopologicalSpace X] [T3Space X] [CountablyCompactSpace X] in
private theorem choose_points {I : Type} (hi : #I ≤ ℵ₁)
    (A : I → Set X) (ha : ∀ i, ¬(A i).Countable) :
    ∃ g : I → X, Function.Injective g ∧ ∀ i, g i ∈ A i := by
  classical
  obtain ⟨lo, wf, hl⟩ := exists_ord_eq_type_lt I
  have step (i : I) (p : ∀ j < i, X) : ∃ x ∈ A i, ∀ j (h : j < i), x ≠ p j h := by
    have : Countable (Iio i) :=
      mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp ((mk_Iio_lt i hl).trans_le hi))
    by_contra! h
    apply ha i
    refine (countable_range (fun j : Iio i ↦ p j.val j.property)).mono fun x hx ↦ ?_
    obtain ⟨j, hj, he⟩ := h x hx
    exact ⟨⟨j, hj⟩, he.symm⟩
  choose g hg hne using step
  let f : I → X := WellFoundedLT.fix g
  have he (i : I) : f i = g i (fun j _ ↦ f j) := by
    conv_lhs => unfold f; rw [WellFoundedLT.fix_eq]
  refine ⟨f, ?_, fun i ↦ by rw [he]; exact hg i _⟩
  intro i j hij
  by_contra h
  rcases lt_or_gt_of_ne h with h | h
  · exact hne j (fun k _ ↦ f k) i h ((he j).symm.trans hij.symm)
  exact hne i (fun k _ ↦ f k) j h ((he i).symm.trans hij)

private theorem resolve_closure (hch : (𝔠 : Cardinal.{0}) = ℵ₁) {I : Type} (hi : #I ≤ 𝔠)
    {A : Set X} (hc : A.Countable) (hp : Preperfect A) :
    ∃ D : I → Set X, Pairwise (fun i j ↦ Disjoint (D i) (D j)) ∧
      (∀ i, D i ⊆ closure A) ∧
      (∀ i, closure A ⊆ closure (D i)) := by
  let T := {C ∈ 𝒫 A | Preperfect C ∧ C.Nonempty}
  have ht : #T ≤ 𝔠 := by
    apply (mk_le_mk_of_subset (show T ⊆ 𝒫 A from sep_subset _ _)).trans
    rw [mk_powerset, ← two_power_aleph0]
    exact power_le_power_left (by simp) (le_aleph0_iff_set_countable.mpr hc)
  have hti : #(I × T) ≤ ℵ₁ := by
    rw [mk_prod, lift_id, lift_id, ← hch]
    exact (mul_le_mul' hi ht).trans_eq (mul_eq_self aleph0_lt_continuum.le)
  obtain ⟨g, hg, hg'⟩ := choose_points hti (fun k ↦ closure k.2.val)
    (fun k ↦ closure_large k.2.property.2.1 k.2.property.2.2)
  refine ⟨fun i ↦ range fun t ↦ g (i, t), ?_, ?_, ?_⟩
  · intro i j hij
    refine disjoint_left.mpr ?_
    rintro _ ⟨s, rfl⟩ ⟨t, he⟩
    exact hij (congrArg Prod.fst (hg he.symm))
  · rintro i _ ⟨t, rfl⟩
    exact closure_mono (show t.val ⊆ A from t.property.1) (hg' (i, t))
  intro i
  apply closure_minimal _ isClosed_closure
  intro x hx
  refine mem_closure_iff.mpr fun U hu hxU ↦ ?_
  obtain ⟨C, hc, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hxU)
  let t : T := ⟨interior C ∩ A, inter_subset_right, hp.open_inter isOpen_interior,
    ⟨x, mem_interior_iff_mem_nhds.mpr hc, hx⟩⟩
  have hs : t.val ⊆ C := inter_subset_left.trans interior_subset
  exact ⟨g (i, t), hsub (closure_minimal hs hcl (hg' (i, t))), mem_range_self t⟩

/-- Under CH, every crowded countably compact Tychonoff space admits
continuum many pairwise disjoint dense sets. -/
public theorem of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    CardinalInvariantsAndPartitions.ComfortCountablyCompactTychonoffContinuumResolvable := by
  classical
  intro X _ _ _ _ h
  let I := ℕ → Bool
  have hi : #I = 𝔠 := by simp [I, two_power_aleph0]
  obtain ⟨B, hd, hmiss⟩ := layers h (hi.trans hch).le
  let T := {A : Set X | A.Nonempty ∧ A.Countable ∧ Preperfect A}
  let C (t : T) := closure t.val
  let R (t s : T) := Disjoint (C t) (C s)
  obtain ⟨M, hm, hmax⟩ := zorn_subset {S | S.Pairwise R} fun c hc hchain ↦ by
    refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
    rintro i ⟨s, hs, hi⟩ j ⟨t, ht, hj⟩ h
    obtain ⟨v, hv, h₁, h₂⟩ := hchain.directedOn _ hs _ ht
    exact hc hv (h₁ hi) (h₂ hj) h
  let Y := ⋃ t : M, C t.val
  choose D hdis hsub hcl using fun t : M ↦
    resolve_closure hch hi.le t.val.property.2.1 t.val.property.2.2
  let L (i : I) := ⋃ t : M, D t i
  have hle (i : I) : L i ⊆ Y := iUnion_mono fun t ↦ hsub t i
  refine ⟨fun i ↦ L i ∪ (B i \ Y), ?_, ?_⟩
  · intro i
    refine dense_iff_inter_open.mpr fun U hu hne ↦ ?_
    by_cases hU : (U ∩ Y).Nonempty
    · obtain ⟨x, hx, hxy⟩ := hU
      obtain ⟨t, ht⟩ := mem_iUnion.mp hxy
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hcl t i ht) U hu hx
      exact ⟨y, hy, Or.inl (mem_iUnion.mpr ⟨t, hy'⟩)⟩
    by_contra hn
    have hdi : Disjoint U (B i) := disjoint_left.mpr fun x hx hb ↦
      hn ⟨x, hx, Or.inr ⟨hb, fun hy ↦ hU ⟨x, hx, hy⟩⟩⟩
    obtain ⟨x, hx⟩ := hne
    obtain ⟨W, hw, hwc, hwu⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
    have hw' : Disjoint (interior W) (B i) :=
      hdi.mono_left (interior_subset.trans hwu)
    obtain ⟨A, ha, hne, hc, hp⟩ := hmiss i _ isOpen_interior
      ⟨x, mem_interior_iff_mem_nhds.mpr hw⟩ hw'
    let a : T := ⟨A, hne, hc, hp⟩
    have hca : C a ⊆ U := (closure_minimal (ha.trans interior_subset) hwc).trans hwu
    have hdisj (b : T) (hb : b ∈ M) : R a b := disjoint_left.mpr fun y hy hy' ↦
      hU ⟨y, hca hy, mem_iUnion.mpr ⟨⟨b, hb⟩, hy'⟩⟩
    have hpair : (insert a M).Pairwise R := pairwise_insert.mpr
      ⟨hm, fun b hb _ ↦ ⟨hdisj b hb, (hdisj b hb).symm⟩⟩
    have ham : a ∈ M := hmax hpair (subset_insert a M) (mem_insert a M)
    obtain ⟨y, hy⟩ := hne.closure
    exact disjoint_left.mp (hdisj a ham) hy hy
  intro i j hij
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · obtain ⟨s, hs⟩ := mem_iUnion.mp hx
    obtain ⟨t, ht⟩ := mem_iUnion.mp hy
    by_cases hst : s = t
    · subst t
      exact disjoint_left.mp (hdis s hij) hs ht
    exact disjoint_left.mp (hm s.property t.property (Subtype.coe_ne_coe.mpr hst))
      (hsub s i hs) (hsub t j ht)
  · exact hy.2 (hle i hx)
  · exact hx.2 (hle j hy)
  exact disjoint_left.mp (hd hij) hx.1 hy.1

end TopologyByExample.OpenProblems.Resolved.Comfort
