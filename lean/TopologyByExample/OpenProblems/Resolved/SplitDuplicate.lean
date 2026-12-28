/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import Mathlib.Topology.Separation.Regular
import TopologyByExample.Theorems.Consolidated.HomogeneousED
import TopologyByExample.OpenProblems.Resolved.SetBranchSpace

/-!
# A hereditarily Lindelöf semiregular space of uncountable tightness

Let `A` be an uncountable subset of the Cantor set, let `D` be the set of the pairs `(k, F)` of a
natural number and a finite set of natural numbers, and let `χ` be an independent family of sets
of natural numbers with one member for each countable subset of `A`. In the space `A ∪ D` the
points of `D` are isolated, and a basic neighbourhood of a point `a` of `A` is given by an open
set `V` of the Cantor set containing `a`, a finite family `t` of countable subsets of `A` without
`a` and a number `m`. It consists of the points of `V ∩ A` in no member of `t` and of the pairs
`(k, F)` with `F` in `V` and `k ≥ m` such that `k` belongs to the members of `χ` given by `t`.

* The space is semiregular, since the independence of `χ` shows that these neighbourhoods are
  regular open for clopen `V`.
* It is hereditarily Lindelöf, since a neighbourhood of `a` contains all but countably many of the
  points of `A` in some neighbourhood of `a` in the Cantor set.
* It is not countably tight, since every countable subset of `A` is closed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitDuplicate

variable {A : Set (ℕ → Bool)} {χ : {C : Set A // C.Countable} → ℕ → Bool}

/-- The point of the Cantor set given by a finite set. -/
def point (F : Finset ℕ) : ℕ → Bool := fun n ↦ decide (n ∈ F)

theorem exists_point {V : Set (ℕ → Bool)} (hV : IsOpen V) (hne : V.Nonempty) :
    ∃ F, point F ∈ V := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.1 hV x hx
  refine ⟨I.filter fun n ↦ x n = true, hs fun n hn ↦ ?_⟩
  have h : point (I.filter fun n ↦ x n = true) n = x n := by
    rw [point, Bool.eq_iff_iff, decide_eq_true_iff, Finset.mem_filter]
    exact and_iff_right hn
  exact h ▸ (hu n hn).2

/-- The space. -/
def Space (_ : {C : Set A // C.Countable} → ℕ → Bool) : Type := A ⊕ ℕ × Finset ℕ

/-- The points of `A`. -/
def limit (a : A) : Space χ := .inl a

/-- The isolated points. -/
def isolated (d : ℕ × Finset ℕ) : Space χ := .inr d

/-- The neighbourhood given by an open set of the Cantor set, a finite family of countable sets and
a number. -/
def basic (V : Set (ℕ → Bool)) (t : Finset {C : Set A // C.Countable}) (m : ℕ) : Set (Space χ) :=
  {x | x.elim (fun a ↦ a.val ∈ V ∧ ∀ C ∈ t, a ∉ C.val)
    fun d ↦ point d.2 ∈ V ∧ m ≤ d.1 ∧ ∀ C ∈ t, χ C d.1 = true}

theorem limit_mem_basic {V : Set (ℕ → Bool)} {t : Finset {C : Set A // C.Countable}} {m : ℕ}
    {a : A} : (limit a : Space χ) ∈ basic V t m ↔ a.val ∈ V ∧ ∀ C ∈ t, a ∉ C.val := Iff.rfl

theorem isolated_mem_basic {V : Set (ℕ → Bool)} {t : Finset {C : Set A // C.Countable}} {m : ℕ}
    {d : ℕ × Finset ℕ} : (isolated d : Space χ) ∈ basic V t m ↔
      point d.2 ∈ V ∧ m ≤ d.1 ∧ ∀ C ∈ t, χ C d.1 = true := Iff.rfl

theorem basic_subset [DecidableEq {C : Set A // C.Countable}] (V V' : Set (ℕ → Bool))
    (t t' : Finset {C : Set A // C.Countable}) (m m' : ℕ) :
    (basic (V ∩ V') (t ∪ t') (max m m') : Set (Space χ)) ⊆ basic V t m ∩ basic V' t' m' := by
  rintro (a | d) h
  · have h := limit_mem_basic.1 h
    exact ⟨⟨h.1.1, fun C hC ↦ h.2 C (Finset.mem_union_left _ hC)⟩,
      ⟨h.1.2, fun C hC ↦ h.2 C (Finset.mem_union_right _ hC)⟩⟩
  · have h := isolated_mem_basic.1 h
    exact ⟨⟨h.1.1, (le_max_left _ _).trans h.2.1, fun C hC ↦ h.2.2 C (Finset.mem_union_left _ hC)⟩,
      ⟨h.1.2, (le_max_right _ _).trans h.2.1, fun C hC ↦ h.2.2 C (Finset.mem_union_right _ hC)⟩⟩

instance : TopologicalSpace (Space χ) where
  IsOpen U := ∀ a, limit a ∈ U → ∃ V t m, IsOpen V ∧ limit a ∈ (basic V t m : Set (Space χ)) ∧
    basic V t m ⊆ U
  isOpen_univ a _ := ⟨Set.univ, ∅, 0, isOpen_univ, limit_mem_basic.2 (by simp), subset_univ _⟩
  isOpen_inter U U' h h' a ha := by
    classical
    obtain ⟨V, t, m, hV, haV, hs⟩ := h a ha.1
    obtain ⟨V', t', m', hV', haV', hs'⟩ := h' a ha.2
    refine ⟨V ∩ V', t ∪ t', max m m', hV.inter hV', limit_mem_basic.2 ⟨⟨haV.1, haV'.1⟩,
      fun C hC ↦ (Finset.mem_union.1 hC).elim (haV.2 C) (haV'.2 C)⟩, ?_⟩
    exact (basic_subset ..).trans (inter_subset_inter hs hs')
  isOpen_sUnion 𝒰 h a ha := by
    obtain ⟨U, hU, haU⟩ := ha
    obtain ⟨V, t, m, hV, haV, hs⟩ := h U hU a haU
    exact ⟨V, t, m, hV, haV, hs.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set (Space χ)} : IsOpen U ↔ ∀ a, limit a ∈ U → ∃ V t m, IsOpen V ∧
    limit a ∈ (basic V t m : Set (Space χ)) ∧ basic V t m ⊆ U := Iff.rfl

theorem isOpen_basic {V : Set (ℕ → Bool)} (hV : IsOpen V)
    (t : Finset {C : Set A // C.Countable}) (m : ℕ) : IsOpen (basic V t m : Set (Space χ)) :=
  isOpen_iff.2 fun _ h ↦ ⟨V, t, m, hV, h, subset_rfl⟩

theorem isOpen_isolated (S : Set (ℕ × Finset ℕ)) : IsOpen (isolated '' S : Set (Space χ)) :=
  isOpen_iff.2 fun _ ⟨_, _, h⟩ ↦ nomatch h

theorem isClosed_isolated (d : ℕ × Finset ℕ) : IsClosed ({isolated d} : Set (Space χ)) := by
  refine ⟨isOpen_iff.2 fun a _ ↦ ⟨Set.univ, ∅, d.1 + 1, isOpen_univ,
    limit_mem_basic.2 (by simp), ?_⟩⟩
  rintro _ h rfl
  exact (isolated_mem_basic.1 h).2.1.not_gt d.1.lt_succ_self

theorem isClosed_basic {V : Set (ℕ → Bool)} (hV : IsClosed V) :
    IsClosed (basic V ∅ 0 : Set (Space χ)) := by
  refine ⟨isOpen_iff.2 fun a ha ↦ ⟨Vᶜ, ∅, 0, hV.isOpen_compl, limit_mem_basic.2 ⟨fun h ↦ ha
    (limit_mem_basic.2 ⟨h, by simp⟩), by simp⟩, ?_⟩⟩
  rintro (a | d) h h'
  · exact h.1 h'.1
  · exact h.1 h'.1

theorem basic_mono {V : Set (ℕ → Bool)} {t : Finset {C : Set A // C.Countable}} {m : ℕ} :
    (basic V t m : Set (Space χ)) ⊆ basic V ∅ 0 := by
  rintro (a | d) h
  · exact limit_mem_basic.2 ⟨h.1, by simp⟩
  · exact isolated_mem_basic.2 ⟨h.1, zero_le, by simp⟩

/-- The independence property used below. -/
def Independent (χ : {C : Set A // C.Countable} → ℕ → Bool) : Prop :=
  ∀ (t : Finset {C : Set A // C.Countable}) (C), C ∉ t → ∀ m, ∃ k ≥ m, χ C k = false ∧
    ∀ C' ∈ t, χ C' k = true

theorem interior_closure_basic (hχ : Independent χ) {V : Set (ℕ → Bool)} (hV : IsClopen V)
    (t : Finset {C : Set A // C.Countable}) (m : ℕ) :
    interior (closure (basic V t m : Set (Space χ))) = basic V t m := by
  refine subset_antisymm ?_ (interior_maximal subset_closure (isOpen_basic hV.isOpen t m))
  have hiso (d) (h : (isolated d : Space χ) ∈ closure (basic V t m)) :
      isolated d ∈ (basic V t m : Set (Space χ)) := by
    obtain ⟨x, ⟨_, rfl, rfl⟩, hx⟩ := mem_closure_iff.1 h _ (isOpen_isolated {d}) ⟨d, rfl, rfl⟩
    exact hx
  rintro (b | d) h
  · have hbV : b.val ∈ V := (closure_minimal basic_mono (isClosed_basic hV.isClosed)
      (interior_subset h) : (limit b : Space χ) ∈ basic V ∅ 0).1
    refine limit_mem_basic.2 ⟨hbV, fun C hC hbC ↦ ?_⟩
    obtain ⟨V', t', m', hV', hb, hs⟩ := isOpen_iff.1 isOpen_interior b h
    obtain ⟨k, hk, hCk, htk⟩ := hχ t' C (fun h ↦ (limit_mem_basic.1 hb).2 C h hbC) m'
    obtain ⟨F, hF⟩ := exists_point hV' ⟨_, (limit_mem_basic.1 hb).1⟩
    have h1 := isolated_mem_basic.1 (hiso (k, F)
      (interior_subset (hs (isolated_mem_basic.2 ⟨hF, hk, htk⟩))))
    exact Bool.false_ne_true (hCk.symm.trans (h1.2.2 C hC))
  · exact hiso d (interior_subset h)

theorem semiregularSpace (hχ : Independent χ) : SemiregularSpace (Space χ) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU ▸ isOpen_interior) ?_⟩
  rintro (a | d) U hx hU
  · obtain ⟨V, t, m, hV, ha, hs⟩ := isOpen_iff.1 hU a hx
    obtain ⟨W, hW, haW, hWV⟩ :=
      (isTopologicalBasis_isClopen (X := ℕ → Bool)).exists_subset_of_mem_open ha.1 hV
    refine ⟨basic W t m, interior_closure_basic hχ hW t m, limit_mem_basic.2 ⟨haW, ha.2⟩, ?_⟩
    refine Subset.trans ?_ hs
    rintro (b | e) h
    · exact limit_mem_basic.2 ⟨hWV h.1, h.2⟩
    · exact isolated_mem_basic.2 ⟨hWV h.1, h.2⟩
  · refine ⟨{isolated d}, ?_, rfl, singleton_subset_iff.2 hx⟩
    rw [mem_ofPred_eq, (isClosed_isolated d).closure_eq]
    exact IsOpen.interior_eq (by simpa using isOpen_isolated (χ := χ) {d})

theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace (Space χ) := by
  let σ : Space χ → (ℕ → Bool) ⊕ ℕ × Finset ℕ := Sum.map Subtype.val id
  let _ : TopologicalSpace (Finset ℕ) := ⊥
  have : DiscreteTopology (Finset ℕ) := ⟨rfl⟩
  refine BranchSpace.hereditarilyLindelofSpace_of_map σ fun U hU x hx ↦ ?_
  rcases x with a | d
  · obtain ⟨V, t, m, hV, ha, hs⟩ := isOpen_iff.1 hU a hx
    refine ⟨Sum.inl '' V, isOpenMap_inl V hV, mem_image_of_mem _ ha.1, fun S hS ↦ ?_⟩
    refine Set.Countable.isLindelof (Countable.mono (s₂ := limit '' ⋃ C ∈ t, C.val) ?_
      ((t.countable_toSet.biUnion fun C _ ↦ C.prop).image _))
    intro y hy
    obtain ⟨⟨v, hv, hvy⟩, hyU⟩ := hS hy
    rcases y with b | d
    · refine ⟨b, ?_, rfl⟩
      by_contra h
      refine hyU (hs (limit_mem_basic.2 ⟨?_, fun C hC hbC ↦ h (mem_biUnion hC hbC)⟩))
      exact Sum.inl_injective hvy ▸ hv
    · cases hvy
  · refine ⟨Sum.inr '' {d}, isOpenMap_inr _ (isOpen_discrete _), mem_image_of_mem _ rfl,
      fun S hS ↦ ?_⟩
    have : S = ∅ := by
      refine eq_empty_of_forall_notMem fun y hy ↦ ?_
      obtain ⟨⟨v, hv, hvy⟩, hyU⟩ := hS hy
      rcases y with b | d'
      · cases hvy
      · have h : d = d' := (mem_singleton_iff.1 hv).symm.trans (Sum.inr_injective hvy)
        exact hyU (h ▸ hx)
    exact this ▸ isLindelof_empty

theorem not_countablyTightSpace (hA : ¬ A.Countable) : ¬ CountablyTightSpace (Space χ) := by
  intro h
  obtain ⟨a, ha⟩ : ∃ a : A, ∀ V : Set (ℕ → Bool), IsOpen V → a.val ∈ V → ¬ (V ∩ A).Countable := by
    by_contra! h
    choose V hV haV hc using h
    obtain ⟨T, hT, hTV⟩ := isOpen_iUnion_countable V hV
    refine hA ((hT.biUnion fun a _ ↦ hc a).mono fun a ha ↦ ?_)
    rw [← iUnion₂_inter, hTV]
    exact ⟨mem_iUnion.2 ⟨⟨a, ha⟩, haV _⟩, ha⟩
  have hcl : (limit a : Space χ) ∈ closure (limit '' {a}ᶜ) := by
    refine mem_closure_iff.2 fun U hU haU ↦ ?_
    obtain ⟨V, t, m, hV, h1, hs⟩ := isOpen_iff.1 hU a haU
    have h2 : (Subtype.val '' ((⋃ C ∈ t, C.val) ∪ {a})).Countable :=
      ((t.countable_toSet.biUnion fun C _ ↦ C.prop).union (countable_singleton a)).image _
    obtain ⟨b, ⟨hbV, hbA⟩, hb⟩ : ((V ∩ A) \ Subtype.val '' ((⋃ C ∈ t, C.val) ∪ {a})).Nonempty := by
      by_contra hn
      exact ha V hV h1.1 (h2.mono (sdiff_eq_empty.1 (not_nonempty_iff_eq_empty.1 hn)))
    refine ⟨limit ⟨b, hbA⟩, hs (limit_mem_basic.2 ⟨hbV, fun C hC h ↦ hb ?_⟩), ⟨b, hbA⟩,
      fun h ↦ hb ?_, rfl⟩
    · exact ⟨⟨b, hbA⟩, .inl (mem_biUnion hC h), rfl⟩
    · exact ⟨⟨b, hbA⟩, .inr h, rfl⟩
  obtain ⟨S, hS, hSc, haS⟩ := h.out _ _ hcl
  have hinj : Function.Injective (limit : A → Space χ) := Sum.inl_injective
  let C : {C : Set A // C.Countable} := ⟨limit ⁻¹' S, hSc.preimage hinj⟩
  have haC : a ∉ C.val := fun h ↦ by
    obtain ⟨b, hb, hba⟩ := hS h
    exact hb (hinj hba)
  obtain ⟨x, hx, hxS⟩ := mem_closure_iff.1 haS _ (isOpen_basic isOpen_univ {C} 0)
    (limit_mem_basic.2 ⟨trivial, by simpa using haC⟩)
  obtain ⟨b, -, rfl⟩ := hS hxS
  exact (limit_mem_basic.1 hx).2 C (Finset.mem_singleton_self C) hxS

theorem exists_independent (A : Set (ℕ → Bool)) :
    ∃ χ : {C : Set A // C.Countable} → ℕ → Bool, Independent χ := by
  classical
  have hcard : #{C : Set A // C.Countable} ≤ #(Set ℕ) := by
    simp only [← le_aleph0_iff_set_countable]
    refine (mk_bounded_set_le A ℵ₀).trans ?_
    have h1 : #A ≤ 𝔠 := (mk_set_le A).trans (by simp)
    refine (power_le_power_right (max_le h1 aleph0_le_continuum)).trans ?_
    simp
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hcard
  obtain ⟨χ, hχ⟩ := OpenProblems.Solutions.HomogeneousED.exists_independent
  refine ⟨fun C k ↦ χ (e C) k.unpair.1, fun t C hC m ↦ ?_⟩
  obtain ⟨n, hn⟩ := hχ (insert (e C) (t.image e)) fun S ↦ decide (S ≠ e C)
  refine ⟨n.pair m, Nat.right_le_pair n m, ?_, fun C' hC' ↦ ?_⟩ <;> simp only [Nat.unpair_pair]
  · simpa using hn (e C) (Finset.mem_insert_self _ _)
  · have h : e C' ≠ e C := fun h ↦ hC (e.injective h ▸ hC')
    simpa [h] using hn (e C') (Finset.mem_insert_of_mem (Finset.mem_image_of_mem e hC'))

/-- There is a hereditarily Lindelöf semiregular space that is not countably tight. -/
public theorem op9503 : FrontierMined.Curated100Frontier9503 := by
  obtain ⟨χ, hχ⟩ := exists_independent Set.univ
  refine ⟨Space χ, inferInstance, hereditarilyLindelofSpace, semiregularSpace hχ,
    not_countablyTightSpace fun h ↦ ?_⟩
  have h1 := h.le_aleph0
  rw [mk_univ, ← power_def, mk_bool, mk_nat, two_power_aleph0] at h1
  exact h1.not_gt aleph0_lt_continuum

end TopologyByExample.OpenProblems.Resolved.SplitDuplicate
