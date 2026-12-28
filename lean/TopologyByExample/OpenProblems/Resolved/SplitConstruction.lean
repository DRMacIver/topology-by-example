/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitDichotomy
public import Mathlib.Topology.Sets.Opens
import TopologyByExample.OpenProblems.Resolved.TowerCH

/-!
# A set of points with prescribed differences in its columns

Let a family of sets of natural numbers be given. A recursion of length continuum gives a set `X` of
points of the product of the Cantor space with a copy of the power set of the natural numbers and a
two-point space. Two different points of `X` in the same column lie on different sides and have
their symmetric difference in the family, every member of the family is such a difference, and if a
sequence of open sets contains every finite subset of `X` infinitely often, then the indices can be
divided into two parts with the same property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SplitPowers

/-- A point is given by a column, a set of natural numbers and a side. -/
abbrev Pt := (ℕ → Bool) × (ℕ → Bool) × Bool

/-- The points lie on different sides, and the symmetric difference of their sets belongs to the
given family. -/
def Rel (𝒯 : Set (ℕ → Bool)) (x y : Pt) : Prop :=
  x.2.2 ≠ y.2.2 ∧ (fun n ↦ xor (x.2.1 n) (y.2.1 n)) ∈ 𝒯

theorem mk_opens_le {S : Type} [TopologicalSpace S] [SecondCountableTopology S] :
    #(Opens S) ≤ continuum := by
  let B := countableBasis S
  have h : #(Opens S) ≤ #(Set B) := by
    refine mk_le_of_injective (f := fun U ↦ {b | b.val ⊆ U}) fun U V h ↦ ?_
    have key (U V : Opens S) (h : {b : B | b.val ⊆ U} ⊆ {b | b.val ⊆ V}) : U ≤ V := by
      intro x hx
      obtain ⟨b, hb, hxb, hbU⟩ :=
        (isBasis_countableBasis S).exists_subset_of_mem_open hx U.isOpen
      exact h (show (⟨b, hb⟩ : B).val ⊆ U from hbU) hxb
    exact (key U V h.subset).antisymm (key V U h.superset)
  refine h.trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero
    (le_aleph0_iff_set_countable.mpr (countable_countableBasis S))

section Stages

variable {ι : Type} [LinearOrder ι] (f : ι → Finset Pt × Set (ℕ → Bool)) (a : ι)

/-- The points chosen before a stage. -/
def before : Set Pt := {x | ∃ b < a, x ∈ (f b).1}

/-- The columns used before a stage. -/
def used : Set (ℕ → Bool) := {d | ∃ b < a, (∃ x ∈ (f b).1, x.1 = d) ∨ d ∈ (f b).2}

open scoped Classical in
/-- The requirement at a stage: a given set of natural numbers is realised as a difference, or a
given sequence of sets is spoiled or halved. -/
def Does (𝒯 : Set (ℕ → Bool)) : (ℕ → Bool) ⊕ (ℕ → Opens Pt) → Prop
  | .inl u => u ∈ 𝒯 → ∃ d, (d, fun _ : ℕ ↦ false, false) ∈ (f a).1 ∧ (d, u, true) ∈ (f a).1
  | .inr U => (∃ E : Finset Pt, ↑E ⊆ before f a ∧
        ¬(trace (fun n ↦ (U n : Set Pt)) (E ∪ (f a).1)).Infinite) ∨
      (f a).1 = ∅ ∧ ∃ B : Set ℕ, ∀ E F : Finset Pt, ↑E ⊆ before f a → Allowed Prod.fst (Rel 𝒯) F →
        (∀ x ∈ F, x.1 ∉ used f a ∪ (f a).2) → Halves (fun n ↦ (U n : Set Pt)) B (E ∪ F)

/-- The conditions on a stage of the construction. -/
structure Stage (𝒯 : Set (ℕ → Bool)) (q : (ℕ → Bool) ⊕ (ℕ → Opens Pt)) : Prop where
  countable : (f a).2.Countable
  allowed : Allowed Prod.fst (Rel 𝒯) (f a).1
  notMem : ∀ x ∈ (f a).1, x.1 ∉ used f a
  does : Does f a 𝒯 q

variable {f a}

theorem before_congr {g : ι → Finset Pt × Set (ℕ → Bool)} (h : ∀ b < a, f b = g b) :
    before f a = before g a := by
  ext x
  exact exists_congr fun b ↦ and_congr_right fun hb ↦ by rw [h b hb]

theorem used_congr {g : ι → Finset Pt × Set (ℕ → Bool)} (h : ∀ b < a, f b = g b) :
    used f a = used g a := by
  ext x
  exact exists_congr fun b ↦ and_congr_right fun hb ↦ by rw [h b hb]

theorem Stage.congr {g : ι → Finset Pt × Set (ℕ → Bool)} {𝒯 : Set (ℕ → Bool)}
    {q : (ℕ → Bool) ⊕ (ℕ → Opens Pt)} (h : ∀ b ≤ a, f b = g b) (hf : Stage f a 𝒯 q) :
    Stage g a 𝒯 q := by
  have h1 := used_congr fun b (hb : b < a) ↦ h b hb.le
  have h2 := before_congr fun b (hb : b < a) ↦ h b hb.le
  obtain ⟨h3, h4, h5, h6⟩ := hf
  rw [h a le_rfl] at h3 h4 h5
  rw [h1] at h5
  refine ⟨h3, h4, h5, ?_⟩
  cases q <;> simpa only [Does, h a le_rfl, h1, h2] using h6

/-- Points in the same column are chosen at the same stage. -/
theorem stage_unique (hf : ∀ b < a, ∀ x ∈ (f b).1, x.1 ∉ used f b) {b b' : ι} (hb : b < a)
    (hb' : b' < a) {x y : Pt} (hx : x ∈ (f b).1) (hy : y ∈ (f b').1) (hxy : x.1 = y.1) :
    b = b' := by
  rcases lt_trichotomy b b' with h | h | h
  · exact (hf b' hb' y hy ⟨b, h, .inl ⟨x, hx, hxy⟩⟩).elim
  · exact h
  · exact (hf b hb x hx ⟨b', h, .inl ⟨y, hy, hxy.symm⟩⟩).elim

theorem countable_column (hf : ∀ b < a, ∀ x ∈ (f b).1, x.1 ∉ used f b) (d : ℕ → Bool) :
    {x | x ∈ before f a ∧ x.1 = d}.Countable := by
  rcases eq_empty_or_nonempty {x | x ∈ before f a ∧ x.1 = d} with h | ⟨y, ⟨b, hb, hy⟩, hyd⟩
  · exact h ▸ countable_empty
  · refine (f b).1.countable_toSet.mono ?_
    rintro x ⟨⟨b', hb', hx⟩, hxd⟩
    exact stage_unique hf hb hb' hy hx (hyd.trans hxd.symm) ▸ hx

theorem mk_used (hf : ∀ b < a, (f b).2.Countable) (ha : #(Iio a) < continuum) :
    #(used f a) < continuum := by
  have h1 : used f a = ⋃ b : Iio a, Prod.fst '' ((f b).1 : Set Pt) ∪ (f b).2 := by
    ext d
    simp only [used, mem_ofPred_eq, mem_iUnion, mem_union, mem_image, Subtype.exists, mem_Iio,
      exists_prop, SetLike.mem_coe]
  rw [h1]
  refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum ha ?_)
  refine (ciSup_le' fun b ↦ ?_).trans_lt aleph0_lt_continuum
  exact (((f b).1.countable_toSet.image _).union (hf b b.property)).le_aleph0

/-- The step of the construction. -/
theorem exists_stage {𝒯 : Set (ℕ → Bool)} (hf : ∀ b < a, ∀ x ∈ (f b).1, x.1 ∉ used f b)
    (hf' : ∀ b < a, (f b).2.Countable) (ha : #(Iio a) < continuum)
    (q : (ℕ → Bool) ⊕ (ℕ → Opens Pt)) : ∃ y, Stage (Function.update f a y) a 𝒯 q := by
  classical
  have h1 (y) : used (Function.update f a y) a = used f a :=
    used_congr fun b hb ↦ Function.update_of_ne hb.ne _ _
  have h2 (y) : before (Function.update f a y) a = before f a :=
    before_congr fun b hb ↦ Function.update_of_ne hb.ne _ _
  have hD := mk_used hf' ha
  suffices h : ∃ y : Finset Pt × Set (ℕ → Bool), y.2.Countable ∧ Allowed Prod.fst (Rel 𝒯) y.1 ∧
      (∀ x ∈ y.1, x.1 ∉ used f a) ∧ Does (Function.update f a y) a 𝒯 q by
    obtain ⟨y, h3, h4, h5, h6⟩ := h
    refine ⟨y, ?_, ?_, ?_, h6⟩
    · rwa [Function.update_self]
    · rwa [Function.update_self]
    · rwa [Function.update_self, h1]
  rcases q with u | U
  · by_cases hu : u ∈ 𝒯
    · obtain ⟨d, hd⟩ : ∃ d, d ∉ used f a := by
        by_contra! hc
        have h3 : #(ℕ → Bool) = continuum := by simp
        rw [eq_univ_of_forall hc, mk_univ, h3] at hD
        exact hD.false
      refine ⟨({(d, fun _ : ℕ ↦ false, false), (d, u, true)}, ∅), countable_empty, ?_, ?_, fun _ ↦
        ⟨d, by simp, by simp⟩⟩
      · intro x hx y hy hne _
        simp only [Finset.mem_insert, Finset.mem_singleton] at hx hy
        rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
        · exact (hne rfl).elim
        · exact ⟨by simp, by simpa using hu⟩
        · exact ⟨by simp, by simpa using hu⟩
        · exact (hne rfl).elim
      · intro x hx
        simp only [Finset.mem_insert, Finset.mem_singleton] at hx
        rcases hx with rfl | rfl <;> exact hd
    · exact ⟨(∅, ∅), countable_empty, by simp [Allowed], by simp, fun h ↦ (hu h).elim⟩
  · by_cases h : ∀ E F : Finset Pt, ↑E ⊆ before f a → Allowed Prod.fst (Rel 𝒯) F →
        (∀ x ∈ F, x.1 ∉ used f a) → (trace (fun n ↦ (U n : Set Pt)) (E ∪ F)).Infinite
    · obtain ⟨B, H, hH, hB⟩ := exists_halving measurable_fst (fun n ↦ (U n).isOpen.measurableSet) hD
        (countable_column hf) h
      refine ⟨(∅, H), hH, by simp [Allowed], by simp, .inr ⟨by simp, B, ?_⟩⟩
      simpa [h1, h2] using hB
    · push Not at h
      obtain ⟨E, F, hE, hF, hFD, hEF⟩ := h
      exact ⟨(F, ∅), countable_empty, hF, hFD, .inl ⟨E, by rwa [h2], by simpa using hEF⟩⟩

end Stages

/-- The set of points with prescribed differences in its columns. -/
theorem exists_set (𝒯 : Set (ℕ → Bool)) : ∃ X : Set Pt,
    (∀ x ∈ X, ∀ y ∈ X, x ≠ y → x.1 = y.1 → Rel 𝒯 x y) ∧
    (∀ u ∈ 𝒯, ∃ d, (d, fun _ : ℕ ↦ false, false) ∈ X ∧ (d, u, true) ∈ X) ∧
    ∀ U : ℕ → Set Pt, (∀ n, IsOpen (U n)) → (∀ t : Finset Pt, ↑t ⊆ X → (trace U t).Infinite) →
      ∃ B : Set ℕ, ∀ t : Finset Pt, ↑t ⊆ X → Halves U B t := by
  classical
  let ι : Type := (continuum.{0}).ord.ToType
  have hι (a : ι) : #(Iio a) < continuum := (mk_Iio_lt a (by simp [ι])).trans_eq (by simp [ι])
  have hcard : #((ℕ → Bool) ⊕ (ℕ → Opens Pt)) ≤ #ι := by
    have h1 : #ι = continuum := by simp [ι]
    have h2 : #(ℕ → Opens Pt) ≤ continuum := by
      rw [← power_def, mk_nat, ← continuum_power_aleph0]
      exact power_le_power_right mk_opens_le
    have h3 : #(ℕ → Bool) = continuum := by simp
    rw [h1, mk_sum, lift_id, lift_id, h3]
    exact add_le_of_le aleph0_le_continuum le_rfl h2
  obtain ⟨e⟩ := hcard
  let task (a : ι) := Function.invFun e a
  have htask : Function.Surjective task := Function.invFun_surjective e.injective
  obtain ⟨f, hf⟩ := TowerRecursion.exists_recursion (fun a f ↦ Stage f a 𝒯 (task a))
    (fun a f g h ↦ Stage.congr h) fun a f h ↦
      exists_stage (fun b hb ↦ (h b hb).notMem) (fun b hb ↦ (h b hb).countable) (hι a) (task a)
  have huniq {b b' : ι} {x y : Pt} (hx : x ∈ (f b).1) (hy : y ∈ (f b').1) (hxy : x.1 = y.1) :
      b = b' := by
    rcases lt_trichotomy b b' with h | h | h
    · exact ((hf b').notMem y hy ⟨b, h, .inl ⟨x, hx, hxy⟩⟩).elim
    · exact h
    · exact ((hf b).notMem x hx ⟨b', h, .inl ⟨y, hy, hxy.symm⟩⟩).elim
  have hrel {x y : Pt} (hx : ∃ a, x ∈ (f a).1) (hy : ∃ a, y ∈ (f a).1) (hne : x ≠ y)
      (hxy : x.1 = y.1) : Rel 𝒯 x y := by
    obtain ⟨a, hx⟩ := hx
    obtain ⟨b, hy⟩ := hy
    obtain rfl := huniq hx hy hxy
    exact (hf a).allowed x hx y hy hne hxy
  refine ⟨{x | ∃ a, x ∈ (f a).1}, fun x hx y hy ↦ hrel hx hy, fun u hu ↦ ?_, fun U hU ht ↦ ?_⟩
  · obtain ⟨a, ha⟩ := htask (.inl u)
    obtain ⟨d, hd, hd'⟩ := (ha ▸ (hf a).does : Does f a 𝒯 (.inl u)) hu
    exact ⟨d, ⟨a, hd⟩, a, hd'⟩
  · obtain ⟨a, ha⟩ := htask (.inr fun n ↦ ⟨U n, hU n⟩)
    obtain ⟨E, hE, hinf⟩ | ⟨h0, B, hB⟩ :=
      (ha ▸ (hf a).does : Does f a 𝒯 (.inr fun n ↦ ⟨U n, hU n⟩))
    · refine (hinf (ht _ fun x hx ↦ ?_)).elim
      rcases Finset.mem_union.mp hx with hx | hx
      · exact (hE hx).imp fun b hb ↦ hb.2
      · exact ⟨a, hx⟩
    · refine ⟨B, fun t htX ↦ ?_⟩
      have h1 := hB (t.filter (· ∈ before f a)) (t.filter (· ∉ before f a))
        (fun x hx ↦ (Finset.mem_filter.mp hx).2)
        (fun x hx y hy ↦ hrel (htX (Finset.mem_filter.mp hx).1) (htX (Finset.mem_filter.mp hy).1))
        fun x hx hxD ↦ by
          obtain ⟨hxt, hxa⟩ := Finset.mem_filter.mp hx
          obtain ⟨b, hb⟩ := htX hxt
          have hab : a ≤ b := not_lt.mp fun h ↦ hxa ⟨b, h, hb⟩
          rcases hab.eq_or_lt with rfl | hab
          · simp [h0] at hb
          · refine (hf b).notMem x hb ?_
            rcases hxD with ⟨b', hb', h⟩ | h
            · exact ⟨b', hb'.trans hab, h⟩
            · exact ⟨a, hab, .inr h⟩
      rwa [Finset.filter_union_filter_not_eq] at h1

end TopologyByExample.OpenProblems.Resolved.SplitPowers
