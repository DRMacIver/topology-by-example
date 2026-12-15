/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02

/-!
# Countable dense homogeneous hereditarily separable spaces are $d$-spaces (TBE-OP-7642)

Let `X` be countable dense homogeneous and hereditarily separable; in particular `X` has a
countable dense set `D`. Autohomeomorphisms preserve the specialisation preorder.

* `X` is `T₀`. Otherwise pick distinct indistinguishable `x, y`. Replacing every point of `D` by a
  fixed representative of its indistinguishability class gives a countable dense set `D₁` meeting
  each class at most once, while `D₁ ∪ {x, y}` is countable dense and meets the class of `x` twice;
  no autohomeomorphism carries the first onto the second.
* Strict specialisation is well-founded. From an enumeration `e` of a countable dense set keep the
  points `e n` that lie below no earlier `e m`; this is still dense (closed sets are lower sets),
  and on it strict specialisation increases the index. By homogeneity every countable dense set is
  order-isomorphic to such a set, and an infinite descending chain could be added to `D`.
* There are no strict specialisations. Otherwise, by well-foundedness, some point `m` is minimal
  and not maximal. Replacing each such point of `D` by a point strictly above it gives a countable
  dense set avoiding this invariant class, while adding `m` to it gives one meeting it.

Hence the specialisation order is trivial, every directed set is a singleton, and `X` is a
$d$-space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp7642

variable {X : Type} [TopologicalSpace X]

/-- Strict specialisation: `x` lies strictly below `y`, i.e. `y ⤳ x` but not `x ⤳ y`. -/
def Below (x y : X) : Prop := y ⤳ x ∧ ¬ x ⤳ y

/-- Strict specialisation is transitive. -/
theorem belowTrans {x y z : X} (h1 : Below x y) (h2 : Below y z) : Below x z :=
  ⟨h2.1.trans h1.1, fun h => h1.2 (h.trans h2.1)⟩

/-- Autohomeomorphisms preserve strict specialisation. -/
theorem belowMap (h : X ≃ₜ X) {x y : X} : Below (h x) (h y) ↔ Below x y := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨by simpa using h1.map h.symm.continuous, fun hxy => h2 (hxy.map h.continuous)⟩
  · rintro ⟨h1, h2⟩
    refine ⟨h1.map h.continuous, fun hxy => h2 (by simpa using hxy.map h.symm.continuous)⟩

/-- A set containing in its closure a dense set is dense. -/
theorem denseOfSubsetClosure {D E : Set X} (hD : Dense D) (h : D ⊆ closure E) : Dense E := by
  rw [dense_iff_closure_eq, eq_univ_iff_forall]
  intro z
  have : closure D ⊆ closure E := closure_minimal h isClosed_closure
  exact this (hD.closure_eq ▸ mem_univ z)

/-- A hereditarily separable space has a countable dense set. -/
theorem existsCountableDense (hS : HereditarilySeparableSpace X) :
    ∃ D : Set X, D.Countable ∧ Dense D := by
  have := hS.out univ
  have : SeparableSpace X := DenseRange.separableSpace
    (f := ((↑) : ↥(univ : Set X) → X)) (by rw [DenseRange, Subtype.range_coe]; exact dense_univ)
    continuous_subtypeVal
  exact exists_countable_dense X

/-- A countable dense homogeneous hereditarily separable space is `T₀`. -/
theorem t0 (hC : CountableDenseHomogeneousSpace X) (hS : HereditarilySeparableSpace X) :
    T0Space X := by
  rw [t0Space_iff_inseparable]
  intro x y hxy
  by_contra hne
  obtain ⟨D, hDc, hDd⟩ := existsCountableDense hS
  have : Nonempty X := ⟨x⟩
  let rep : X → X := fun z => Classical.epsilon fun w => Inseparable z w
  have hrep : ∀ z, Inseparable z (rep z) := fun z =>
    Classical.epsilon_spec (p := fun w => Inseparable z w) ⟨z, Inseparable.refl z⟩
  have hrepEq : ∀ z w, Inseparable z w → rep z = rep w := by
    intro z w hzw
    have : (fun v => Inseparable z v) = (fun v => Inseparable w v) :=
      funext fun v => propext ⟨fun h => hzw.symm.trans h, fun h => hzw.trans h⟩
    simp only [rep, this]
  have hD1d : Dense (rep '' D) := denseOfSubsetClosure hDd fun d hd =>
    closure_mono (singleton_subset_iff.2 (mem_image_of_mem rep hd))
      (specializes_iff_mem_closure.1 (hrep d).specializes')
  have hD2d : Dense (insert x (insert y (rep '' D))) :=
    hD1d.mono ((subset_insert _ _).trans (subset_insert _ _))
  obtain ⟨h, hh⟩ := hC.out _ _ (hDc.image rep) hD1d (((hDc.image rep).insert y).insert x) hD2d
  have hx : x ∈ h '' (rep '' D) := hh ▸ mem_insert x _
  have hy : y ∈ h '' (rep '' D) := hh ▸ mem_insert_of_mem x (mem_insert y _)
  obtain ⟨_, ⟨d1, -, rfl⟩, rfl⟩ := hx
  obtain ⟨_, ⟨d2, -, rfl⟩, rfl⟩ := hy
  have h12 : Inseparable (rep d1) (rep d2) := by
    simpa using hxy.map h.symm.continuous
  have hd : Inseparable d1 d2 := (hrep d1).trans (h12.trans (hrep d2).symm)
  exact hne (by rw [hrepEq d1 d2 hd])

/-- Strict specialisation is well-founded on every countable dense set. -/
theorem wfOnDense (hC : CountableDenseHomogeneousSpace X) (D : Set X) (hDc : D.Countable)
    (hDd : Dense D) : WellFounded (fun a b : D => Below (a : X) b) := by
  rcases eq_empty_or_nonempty D with hD0 | hDne
  · exact ⟨fun a => absurd a.property (by simp [hD0])⟩
  obtain ⟨e, rfl⟩ := hDc.exists_eq_range hDne
  let R : Set ℕ := {n | ∀ m < n, ¬ e m ⤳ e n}
  have hdense : ∀ n, e n ∈ closure (e '' R) := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      by_cases hn : n ∈ R
      · exact subset_closure (mem_image_of_mem e hn)
      · simp only [R, mem_ofPred_eq, not_forall, not_not] at hn
        obtain ⟨m, hm, hmn⟩ := hn
        exact hmn.mem_closed isClosed_closure (ih m hm)
  have hD'd : Dense (e '' R) := denseOfSubsetClosure hDd (by
    rintro _ ⟨n, rfl⟩
    exact hdense n)
  have hD'c : (e '' R).Countable := (countable_range e).mono (image_subset_range e R)
  choose idx hidxR hidx using fun a : e '' R => a.property
  have hwf' : WellFounded (fun a b : e '' R => Below (a : X) b) := by
    refine Subrelation.wf ?_ (InvImage.wf idx wellFounded_lt)
    intro a b hab
    change idx a < idx b
    rcases lt_trichotomy (idx a) (idx b) with h | h | h
    · exact h
    · exfalso
      have : (a : X) = b := by rw [← hidx a, ← hidx b, h]
      rw [this] at hab
      exact hab.2 specializes_rfl
    · exfalso
      apply hidxR a (idx b) h
      rw [hidx a, hidx b]
      exact hab.1
  obtain ⟨h, hh⟩ := hC.out _ _ hD'c hD'd (countable_range e) hDd
  have hmem : ∀ b : range e, h.symm b ∈ e '' R := by
    intro b
    have : (b : X) ∈ h '' (e '' R) := by rw [hh]; exact b.property
    obtain ⟨a, ha, hab⟩ := this
    rw [← hab, Homeomorph.symm_apply_apply]
    exact ha
  let g : range e → e '' R := fun b => ⟨h.symm b, hmem b⟩
  refine Subrelation.wf ?_ (InvImage.wf g hwf')
  intro a b hab
  change Below (h.symm a) (h.symm b)
  exact (belowMap h.symm).2 hab

/-- Strict specialisation is well-founded. -/
theorem wfBelow (hC : CountableDenseHomogeneousSpace X) (hS : HereditarilySeparableSpace X) :
    WellFounded (Below : X → X → Prop) := by
  rw [wellFounded_iff_isEmpty_descending_chain]
  refine ⟨fun ⟨f, hf⟩ => ?_⟩
  obtain ⟨D, hDc, hDd⟩ := existsCountableDense hS
  have hwf := wfOnDense hC (D ∪ range f) (hDc.union (countable_range f))
    (hDd.mono subset_union_left)
  rw [wellFounded_iff_isEmpty_descending_chain] at hwf
  exact hwf.false ⟨fun n => ⟨f n, Or.inr ⟨n, rfl⟩⟩, fun n => hf n⟩

/-- There are no strict specialisations. -/
theorem noBelow (hC : CountableDenseHomogeneousSpace X) (hS : HereditarilySeparableSpace X)
    (a b : X) : ¬ Below a b := by
  intro hab
  obtain ⟨m, hm, hmin⟩ := (wfBelow hC hS).has_min {z | z = a ∨ Below z a} ⟨a, Or.inl rfl⟩
  have hmb : Below m b := by
    rcases hm with rfl | hm
    · exact hab
    · exact belowTrans hm hab
  have hmmin : ∀ z, ¬ Below z m := by
    intro z hz
    apply hmin z _ hz
    rcases hm with rfl | hm
    · exact Or.inr hz
    · exact Or.inr (belowTrans hz hm)
  let Q : Set X := {x | (∀ z, ¬ Below z x) ∧ ∃ y, Below x y}
  have hmQ : m ∈ Q := ⟨hmmin, b, hmb⟩
  have hQinv : ∀ (h : X ≃ₜ X) x, h x ∈ Q → x ∈ Q := by
    rintro h x ⟨h1, y, h2⟩
    refine ⟨fun z hz => h1 (h z) ((belowMap h).2 hz), h.symm y, ?_⟩
    rw [← belowMap h, Homeomorph.apply_symm_apply]
    exact h2
  obtain ⟨D, hDc, hDd⟩ := existsCountableDense hS
  choose! w hw using fun x (hx : x ∈ Q) => hx.2
  let E : Set X := (D \ Q) ∪ w '' (D ∩ Q)
  have hEQ : ∀ x ∈ E, x ∉ Q := by
    rintro x (hx | ⟨q, hq, rfl⟩)
    · exact hx.2
    · intro hwQ
      exact hwQ.1 q (hw q hq.2)
  have hEd : Dense E := denseOfSubsetClosure hDd fun d hd => by
    by_cases hdQ : d ∈ Q
    · have : w d ∈ E := Or.inr ⟨d, ⟨hd, hdQ⟩, rfl⟩
      exact closure_mono (singleton_subset_iff.2 this)
        (specializes_iff_mem_closure.1 (hw d hdQ).1)
    · exact subset_closure (Or.inl ⟨hd, hdQ⟩)
  have hEc : E.Countable := (hDc.mono sdiff_subset).union ((hDc.mono inter_subset_left).image w)
  obtain ⟨h, hh⟩ := hC.out E (insert m E) hEc hEd (hEc.insert m) (hEd.mono (subset_insert m E))
  have : m ∈ h '' E := hh ▸ mem_insert m E
  obtain ⟨e, he, rfl⟩ := this
  exact hEQ e he (hQinv h e hmQ)

/-- Every countable dense homogeneous hereditarily separable space is a $d$-space. -/
theorem dSpace (hC : CountableDenseHomogeneousSpace X) (hS : HereditarilySeparableSpace X) :
    DSpace X := by
  have hT0 := t0 hC hS
  have htriv : ∀ x y : X, SpecLE x y → x = y := by
    intro x y hxy
    have hyx : y ⤳ x := specLE_iff_specializes.1 hxy
    by_cases h : x ⤳ y
    · exact (inseparable_iff_specializes_and.2 ⟨h, hyx⟩).eq
    · exact absurd ⟨hyx, h⟩ (noBelow hC hS x y)
  refine ⟨hT0, fun D hD hdir => ?_⟩
  obtain ⟨d, hd⟩ := hD
  refine ⟨d, ⟨fun d' hd' => ?_, fun u hu => hu d hd⟩, subset_closure hd⟩
  obtain ⟨z, -, h1, h2⟩ := hdir d' hd' d hd
  rw [htriv d' z h1, ← htriv d z h2]
  exact subset_closure rfl

/-- TBE-OP-7642 has a negative answer: every countable dense homogeneous hereditarily separable
space is a $d$-space. -/
theorem not_curated100Frontier7642 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7642 := by
  rintro ⟨X, _, hC, hS, hD⟩
  exact hD (dSpace hC hS)

end TopologyByExample.OpenProblems.Solutions.TbeOp7642
