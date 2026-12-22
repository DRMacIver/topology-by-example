/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteProfiles
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.DendriteWeak

/-!
# Small locally path connected spaces and the Baire property

Consider the statement that every locally path connected `T₁` space of cardinality less than the
continuum is a Baire space.

* Under the continuum hypothesis such a space is countable, all its paths are constant, and it is
  discrete. The statement holds.
* If the unit interval is a union of `ℵ₁` pairwise disjoint nonempty closed sets and the
  continuum hypothesis fails, the statement fails. The example is a union of an increasing sequence
  of closed sets, each with the cofinite topology above the previous one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SmallPathsBaire

/-- Every locally path connected `T₁` space of cardinality less than the continuum is a Baire
space. -/
def Statement : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T1Space X → LocallyPathConnectedSpace X → #X < continuum →
    BaireSpace X

/-- Pairs of a countable ordinal and a natural number, the row. -/
def Rows : Type := OmegaOne × ℕ

/-- A nonempty set is open if for some `n` it misses the rows below `n` and contains all but
finitely many points of the others. -/
instance : TopologicalSpace Rows where
  IsOpen W := W = ∅ ∨ ∃ n, (∀ p ∈ W, n ≤ p.2) ∧ {p : Rows | n ≤ p.2 ∧ p ∉ W}.Finite
  isOpen_univ := Or.inr ⟨0, fun _ _ ↦ Nat.zero_le _, by simp⟩
  isOpen_inter := by
    rintro A B (rfl | ⟨n, hn, hA⟩) (rfl | ⟨m, hm, hB⟩)
    · exact Or.inl (inter_self _)
    · exact Or.inl (empty_inter _)
    · exact Or.inl (inter_empty _)
    · refine Or.inr ⟨max n m, fun p hp ↦ max_le (hn p hp.1) (hm p hp.2),
        (hA.union hB).subset ?_⟩
      rintro p ⟨hp, hpn⟩
      by_cases h : p ∈ A
      · exact Or.inr ⟨(le_max_right _ _).trans hp, fun h' ↦ hpn ⟨h, h'⟩⟩
      · exact Or.inl ⟨(le_max_left _ _).trans hp, h⟩
  isOpen_sUnion S hS := by
    classical
    by_cases hne : ∃ n, ∃ W ∈ S, (∀ p ∈ W, n ≤ p.2) ∧ {p : Rows | n ≤ p.2 ∧ p ∉ W}.Finite
    · obtain ⟨W, hW, -, hf⟩ := Nat.find_spec hne
      refine Or.inr ⟨Nat.find hne, ?_, hf.subset fun p hp ↦ ⟨hp.1, fun h ↦ hp.2 ⟨W, hW, h⟩⟩⟩
      rintro p ⟨V, hV, hp⟩
      rcases hS V hV with rfl | ⟨m, hm, hmf⟩
      · exact hp.elim
      · exact (Nat.find_min' hne ⟨V, hV, hm, hmf⟩).trans (hm p hp)
    · refine Or.inl (sUnion_eq_empty.mpr fun W hW ↦ ?_)
      exact (hS W hW).resolve_right fun ⟨n, h⟩ ↦ hne ⟨n, W, hW, h⟩

theorem isOpen_iff {W : Set Rows} : IsOpen W ↔
    W = ∅ ∨ ∃ n, (∀ p ∈ W, n ≤ p.2) ∧ {p : Rows | n ≤ p.2 ∧ p ∉ W}.Finite := Iff.rfl

instance : T1Space Rows := by
  refine ⟨fun p ↦ isOpen_compl_iff.mp (isOpen_iff.mpr (Or.inr ⟨0, fun _ _ ↦ Nat.zero_le _, ?_⟩))⟩
  exact (finite_singleton p).subset fun q hq ↦ not_not.mp hq.2

theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

theorem mk_rows : #Rows = ℵ₁ := by
  change #(OmegaOne × ℕ) = ℵ₁
  rw [mk_prod, lift_id, lift_id, mk_omegaOne, mk_nat]
  exact mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero

theorem uncountable_omegaOne : Uncountable OmegaOne := by
  rw [← aleph0_lt_mk_iff, mk_omegaOne]
  exact aleph0_lt_aleph_one

theorem infinite_row (n : ℕ) : {p : Rows | p.2 = n}.Infinite := by
  have := uncountable_omegaOne
  have : Infinite OmegaOne := inferInstance
  exact infinite_of_injective_forall_mem (f := fun a : OmegaOne ↦ ((a, n) : Rows))
    (fun _ _ h ↦ (Prod.mk.inj h).1) fun _ ↦ rfl

theorem not_baireSpace : ¬ BaireSpace Rows := by
  intro _
  let D (n : ℕ) : Set Rows := {p | n ≤ p.2}
  have hd := dense_iInter_of_isOpen_nat (f := D)
    (fun n ↦ isOpen_iff.mpr (Or.inr ⟨n, fun _ h ↦ h,
      finite_empty.subset fun _ h ↦ h.2 h.1⟩)) fun n ↦ by
      refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
      rcases isOpen_iff.mp hU with rfl | ⟨m, -, hf⟩
      · exact (not_nonempty_empty hne).elim
      · obtain ⟨p, hp, hpn⟩ := (infinite_row (max n m)).exists_notMem_finite hf
        have hp' : p.2 = max n m := hp
        have hm : m ≤ p.2 := hp' ▸ le_max_right _ _
        refine ⟨p, ?_, (hp' ▸ le_max_left _ _ : n ≤ p.2)⟩
        by_contra h
        exact hpn ⟨hm, h⟩
  have : Nonempty Rows := ⟨(infinite_row 0).nonempty.some⟩
  obtain ⟨p, hp⟩ := hd.nonempty
  exact absurd (mem_iInter.mp hp (p.2 + 1)) (by simp [D])

/-- Two points of an open set are joined by a path in it, given a nonconstant path in a cofinite
space of cardinality `ℵ₁`. -/
theorem joinedIn (hp : IntervalAlephOnePartition) {W : Set Rows} (hW : IsOpen W)
    {x y : Rows} (hx : x ∈ W) (hy : y ∈ W) : JoinedIn W x y := by
  classical
  by_cases hxy : x = y
  · exact hxy ▸ JoinedIn.refl hx
  let Y := _root_.CofiniteTopology OmegaOne
  have hY : HasCofiniteTopology Y := HasCofiniteTopology.canonical
  have : Uncountable Y := by
    rw [← aleph0_lt_mk_iff, CofiniteOrdinals.omega_one_cardinality]
    exact aleph0_lt_aleph_one
  have hn := HasCofiniteTopology.not_totallyPathDisconnected (X := Y) hp
    (not_countable_iff.mpr inferInstance)
  obtain ⟨a, b, ⟨γ⟩, hab⟩ : ∃ a b : Y, Joined a b ∧ a ≠ b := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨n, hnW, hf⟩ := (isOpen_iff.mp hW).resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hx⟩)
  let M := max n (max x.2 y.2) + 1
  have hM : n ≤ M ∧ x.2 < M ∧ y.2 < M := by simp only [M]; omega
  -- An injection of the cofinite space into the row `M` of the open set.
  obtain ⟨e, he, heW⟩ : ∃ e : Y → Rows, Function.Injective e ∧ ∀ c, (e c).2 = M ∧ e c ∈ W := by
    let F : Set OmegaOne := {c | ((c, M) : Rows) ∉ W}
    have hF : F.Finite := by
      refine Finite.of_finite_image (f := fun c ↦ ((c, M) : Rows)) (hf.subset ?_)
        fun _ _ _ _ h ↦ (Prod.mk.inj h).1
      rintro _ ⟨c, hc, rfl⟩
      exact ⟨hM.1, hc⟩
    have hU : Uncountable OmegaOne := uncountable_omegaOne
    have hc : #OmegaOne = #(Fᶜ : Set OmegaOne) := by
      have : Infinite OmegaOne := inferInstance
      exact (mk_compl_of_infinite F ((lt_aleph0_iff_set_finite.mpr hF).trans_le
        (aleph0_le_mk _))).symm
    obtain ⟨g⟩ := Cardinal.eq.mp hc
    let o : Y ≃ OmegaOne := _root_.CofiniteTopology.of.symm
    refine ⟨fun c ↦ ((g (o c)).val, M), fun c d h ↦ ?_,
      fun c ↦ ⟨rfl, not_not.mp (g (o c)).property⟩⟩
    exact o.injective (g.injective (Subtype.ext (Prod.mk.inj h).1))
  let f (c : Y) : Rows := if c = a then x else if c = b then y else e c
  have hfa : f a = x := by simp [f]
  have hfb : f b = y := by simp [f, hab.symm]
  have hfe {c : Y} (h₁ : c ≠ a) (h₂ : c ≠ b) : f c = e c := by simp [f, h₁, h₂]
  have hfW (c : Y) : f c ∈ W ∧ (f c).2 ≤ M := by
    by_cases h₁ : c = a
    · subst h₁; rw [hfa]; exact ⟨hx, hM.2.1.le⟩
    · by_cases h₂ : c = b
      · subst h₂; rw [hfb]; exact ⟨hy, hM.2.2.le⟩
      · rw [hfe h₁ h₂]; exact ⟨(heW c).2, (heW c).1.le⟩
  have hfc : Continuous f := by
    refine continuous_def.mpr fun V hV ↦ (hY.out _).mpr fun ⟨c, hc⟩ ↦ ?_
    obtain ⟨m, hmV, hmf⟩ := (isOpen_iff.mp hV).resolve_left (ne_empty_iff_nonempty.mpr ⟨_, hc⟩)
    have hm : m ≤ M := (hmV _ hc).trans (hfW c).2
    refine ((hmf.preimage he.injOn).union (toFinite {a, b})).subset fun d hd ↦ ?_
    by_cases h₁ : d = a
    · exact Or.inr (Or.inl h₁)
    · by_cases h₂ : d = b
      · exact Or.inr (Or.inr h₂)
      · refine Or.inl ⟨hm.trans (heW d).1.ge, fun h ↦ hd ?_⟩
        exact mem_preimage.mpr ((hfe h₁ h₂).symm ▸ h)
  exact ⟨(γ.map hfc).cast hfa.symm hfb.symm, fun t ↦ (hfW _).1⟩

/-- Local path connectedness from a partition of the unit interval. -/
theorem locallyPathConnectedSpace (hp : IntervalAlephOnePartition) :
    LocallyPathConnectedSpace Rows := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x U hU ↦ ?_
  by_cases hx : x ∈ U
  · have h : pathComponentIn U x = U :=
      pathComponentIn_subset.antisymm fun y hy ↦ joinedIn hp hU hx hy
    rwa [h]
  · have h : pathComponentIn U x = ∅ :=
      eq_empty_iff_forall_notMem.mpr fun y (hy : JoinedIn U x y) ↦ hx hy.source_mem
    exact h ▸ isOpen_empty

/-- The statement fails if the unit interval is a union of `ℵ₁` disjoint nonempty closed sets and
the continuum hypothesis fails. -/
theorem not_statement (hp : IntervalAlephOnePartition)
    (h : continuum.{0} ≠ ℵ₁) : ¬ Statement := fun hs ↦
  not_baireSpace (hs Rows inferInstance (locallyPathConnectedSpace hp)
    (mk_rows.trans_lt (lt_of_le_of_ne aleph_one_le_continuum h.symm)))

/-- The statement holds under the continuum hypothesis. -/
theorem statement_of_ch (h : continuum.{0} = ℵ₁) : Statement := by
  intro X _ _ _ hX
  have : Countable X := by
    rw [h, ← succ_aleph0, Order.lt_succ_iff] at hX
    exact mk_le_aleph0_iff.mp hX
  have : DiscreteTopology X := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have h : pathComponent x = {x} := by
      refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr (mem_pathComponent_self x))
      exact (Joined.eq_of_countable hy).symm
    exact h ▸ IsOpen.pathComponent x
  infer_instance

end TopologyByExample.OpenProblems.Solutions.SmallPathsBaire
