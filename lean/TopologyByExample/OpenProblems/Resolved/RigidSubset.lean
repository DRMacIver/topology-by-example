/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Bases
import Mathlib.Analysis.Real.Cardinality
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Rigid subsets

Two results in the tradition of the constructions of Sierpiński and Kuratowski by transfinite
recursion. The first one is a choice principle: from at most continuum many sets of size at least
the continuum one can choose points such that no two of them are related by a relation with
countable sections.

The second one concerns a second countable Hausdorff space `E` of size at most the continuum and a
subset `C` with a countable dense subset, such that all nonempty open sets contain continuum many
points outside `C`. Then `C` is contained in a rigid subspace `L` with dense complement. Indeed, a
continuous map of `L` into `E` is determined by its values on a countable set, and for every
possible homeomorphism one chooses a point to put into `L` whose image is kept outside `L`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RigidSubset

/-- One can choose points from at most continuum many large sets such that no two chosen points
are related by a relation with countable sections. -/
theorem exists_unrelated_choice {R Z : Type} (hR : #R ≤ 𝔠) (S : R → Set Z)
    (hS : ∀ r, 𝔠 ≤ #(S r)) (bad : R → Z → R → Z → Prop)
    (hbad : ∀ j z r, {z' | z' ∈ S r ∧ (bad j z r z' ∨ bad r z' j z)}.Countable) :
    ∃ f : R → Z, (∀ r, f r ∈ S r) ∧ ∀ i j, i ≠ j → ¬ bad i (f i) j (f j) := by
  classical
  obtain ⟨lt, hlt, hord⟩ := Cardinal.exists_ord_eq R
  have key (r : R) (g : ∀ j, lt j r → Z) :
      ∃ z ∈ S r, ∀ j hj, ¬ bad j (g j hj) r z ∧ ¬ bad r z j (g j hj) := by
    by_contra! hn
    have h1 : S r ⊆ ⋃ j : {j // lt j r},
        {z' | z' ∈ S r ∧ (bad j (g j j.property) r z' ∨ bad r z' j (g j j.property))} := by
      intro z hz
      obtain ⟨j, hj, h⟩ := hn z hz
      refine mem_iUnion.mpr ⟨⟨j, hj⟩, hz, ?_⟩
      by_cases h' : bad j (g j hj) r z
      · exact .inl h'
      · exact .inr (h h')
    have h2 : #{j // lt j r} < 𝔠 := (Cardinal.card_typein_lt r hord).trans_le hR
    have h3 : #(S r) ≤ #{j // lt j r} * ℵ₀ := by
      refine (Cardinal.mk_le_mk_of_subset h1).trans ((Cardinal.mk_iUnion_le _).trans ?_)
      exact mul_le_mul_right (ciSup_le' fun j ↦ (hbad _ _ _).le_aleph0) _
    have h4 : #{j // lt j r} * ℵ₀ < 𝔠 :=
      Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum h2 Cardinal.aleph0_lt_continuum
    exact ((hS r).trans h3).not_gt h4
  choose F hF hF' using key
  let f : R → Z := hlt.wf.fix F
  have hf (r : R) : f r = F r fun j _ ↦ f j := hlt.wf.fix_eq F r
  refine ⟨f, fun r ↦ hf r ▸ hF r _, fun i j hij ↦ ?_⟩
  rcases trichotomous_of lt i j with h | h | h
  · rw [hf j]
    exact (hF' j (fun j _ ↦ f j) i h).1
  · exact absurd h hij
  · rw [hf i]
    exact (hF' i (fun j _ ↦ f j) j h).2

variable {E : Type} [TopologicalSpace E]

/-- The value at `x` of the map with values `φ n` at the points `d n`. -/
def IsValue (d φ : ℕ → E) (x y : E) : Prop := Tendsto φ (comap d (𝓝 x)) (𝓝 y)

private theorem IsValue.unique [T2Space E] {d φ : ℕ → E} (hd : DenseRange d) {x y z : E}
    (h : IsValue d φ x y) (h' : IsValue d φ x z) : y = z := by
  have : (comap d (𝓝 x)).NeBot := comap_neBot fun t ht ↦ by
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff_nhds.mp (hd x) t ht
    exact ⟨n, hy⟩
  exact tendsto_nhds_unique h h'

/-- Under the stated conditions there is a rigid subspace between `C` and `E` with dense
complement, which contains continuum many points outside `C` in every nonempty open set. -/
theorem exists_rigid [T2Space E] [SecondCountableTopology E] (hE : #E ≤ 𝔠) {C : Set E}
    {d : ℕ → E} (hd : DenseRange d) (hdC : range d ⊆ C)
    (hC : ∀ O : Set E, IsOpen O → O.Nonempty → 𝔠 ≤ #(O \ C : Set E)) :
    ∃ L : Set E, C ⊆ L ∧ TopologyByExample.RigidSpace L ∧
      (∀ O : Set E, IsOpen O → O.Nonempty → 𝔠 ≤ #((O ∩ L) \ C : Set E)) ∧
      ∀ O : Set E, IsOpen O → O.Nonempty → (O \ L).Nonempty := by
  classical
  obtain ⟨b, hbc, hbe, hb⟩ := exists_countable_basis E
  let Rel (φ : ℕ → E) (p : Set E × (E → E)) : Prop := 𝔠 ≤ #p.1 ∧ InjOn p.2 p.1 ∧
    ∀ x ∈ p.1, IsValue d φ x (p.2 x) ∧ p.2 x ≠ x ∧ p.2 x ∉ C
  let R : Type := {φ : ℕ → E // ∃ p, Rel φ p} ⊕ (b × (ℝ ⊕ Unit))
  have hb0 : #b ≤ 𝔠 := hbc.le_aleph0.trans Cardinal.aleph0_le_continuum
  have hR : #R ≤ 𝔠 := by
    have h1 : #{φ : ℕ → E // ∃ p, Rel φ p} ≤ 𝔠 := by
      refine (Cardinal.mk_subtype_le _).trans ?_
      rw [← Cardinal.power_def, Cardinal.mk_nat, ← Cardinal.continuum_power_aleph0]
      exact Cardinal.power_le_power_right hE
    simp only [R, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.mk_prod, Cardinal.mk_real]
    refine Cardinal.add_le_of_le Cardinal.aleph0_le_continuum h1
      (Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum hb0
        (Cardinal.add_le_of_le Cardinal.aleph0_le_continuum le_rfl ?_))
    exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum
  choose p hp using fun φ : {φ : ℕ → E // ∃ p, Rel φ p} ↦ φ.property
  let S : R → Set E := Sum.elim (fun φ ↦ (p φ).1) fun q ↦ q.1.val \ C
  have hS (r : R) : 𝔠 ≤ #(S r) := by
    rcases r with φ | q
    · exact (hp φ).1
    · exact hC _ (hb.isOpen q.1.property)
        (ne_empty_iff_nonempty.mp fun h ↦ hbe (h ▸ q.1.property))
  -- the points that are put into the set, and those that are kept outside
  let P : R → E → Set E := fun r x ↦ match r with
    | .inl _ => {x}
    | .inr (_, .inl _) => {x}
    | .inr (_, .inr _) => ∅
  let N : R → E → Set E := fun r x ↦ match r with
    | .inl φ => {(p φ).2 x}
    | .inr (_, .inl _) => ∅
    | .inr (_, .inr _) => {x}
  have hP (r : R) (x : E) : P r x ⊆ {x} := by
    rcases r with φ | ⟨a, t | t⟩ <;> simp [P]
  have hNc (r : R) (y : E) : {x | x ∈ S r ∧ y ∈ N r x}.Countable := by
    rcases r with φ | ⟨a, t | t⟩
    · refine Set.Subsingleton.countable fun x hx x' hx' ↦ (hp φ).2.1 hx.1 hx'.1 ?_
      exact (show y = _ from hx.2).symm.trans hx'.2
    · simp [N]
    · refine (countable_singleton y).mono fun x hx ↦ ?_
      exact (show y = x from hx.2).symm
  have hNs (r : R) (x : E) : (N r x).Countable := by
    rcases r with φ | ⟨a, t | t⟩ <;> simp [N]
  obtain ⟨f, hf, hf'⟩ := exists_unrelated_choice hR S hS
    (fun i x j y ↦ x = y ∨ (P i x ∩ N j y).Nonempty) fun j z r ↦ by
      refine (((countable_singleton z).union (hNc r z)).union (hNs j z)).mono ?_
      rintro x ⟨hx, (h | ⟨e, he, he'⟩) | (h | ⟨e, he, he'⟩)⟩
      · exact .inl (.inl h.symm)
      · exact .inl (.inr ⟨hx, (hP j z he : e = z) ▸ he'⟩)
      · exact .inl (.inl h)
      · exact .inr ((hP r x he : e = x) ▸ he')
  let L : Set E := C ∪ ⋃ r, P r (f r)
  have hL (r : R) (y : E) (hy : y ∈ N r (f r)) : y ∉ L := by
    rintro (h | h)
    · rcases r with φ | ⟨a, t | t⟩
      · exact ((hp φ).2.2 _ (hf (.inl φ))).2.2 ((show y = _ from hy) ▸ h)
      · exact hy
      · exact (hf (.inr (a, .inr t))).2 ((show y = _ from hy) ▸ h)
    · obtain ⟨j, hj⟩ := mem_iUnion.mp h
      by_cases hjr : j = r
      · subst hjr
        rcases j with φ | ⟨a, t | t⟩
        · refine ((hp φ).2.2 _ (hf (.inl φ))).2.1 ?_
          exact (show y = _ from hy).symm.trans hj
        · exact hy
        · exact hj
      · exact hf' j r hjr (.inr ⟨y, hj, hy⟩)
  have hinj (a : b) : Function.Injective fun t : ℝ ↦ f (.inr (a, .inl t)) := by
    intro s t hst
    by_contra hne
    exact hf' _ _ (fun h ↦ hne (Sum.inl.inj (Prod.mk.inj (Sum.inr.inj h)).2)) (.inl hst)
  have hlarge (O : Set E) (hO : IsOpen O) (hne : O.Nonempty) : 𝔠 ≤ #((O ∩ L) \ C : Set E) := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨a, ha, -, haO⟩ := hb.exists_subset_of_mem_open hx hO
    rw [← Cardinal.mk_real]
    refine Cardinal.mk_le_of_injective (f := fun t : ℝ ↦ ⟨f (.inr (⟨a, ha⟩, .inl t)), ?_⟩)
      fun s t h ↦ hinj ⟨a, ha⟩ (congrArg Subtype.val h)
    have h1 := hf (.inr (⟨a, ha⟩, .inl t))
    exact ⟨⟨haO h1.1, .inr (mem_iUnion.mpr ⟨.inr (⟨a, ha⟩, .inl t), rfl⟩)⟩, h1.2⟩
  refine ⟨L, subset_union_left, ⟨fun h ↦ ?_⟩, hlarge, fun O hO ⟨x, hx⟩ ↦ ?_⟩
  · by_contra hne
    obtain ⟨x₀, hx₀⟩ : ∃ x, h x ≠ x := by
      by_contra! h'
      exact hne (Homeomorph.ext h')
    have hdL (n : ℕ) : d n ∈ L := .inl (hdC (mem_range_self n))
    let φ (n : ℕ) : E := h ⟨d n, hdL n⟩
    have hval (x : L) : IsValue d φ x (h x) := by
      have h1 : Tendsto (fun n ↦ (⟨d n, hdL n⟩ : L)) (comap d (𝓝 (x : E))) (𝓝 x) :=
        tendsto_subtype_rng.mpr tendsto_comap
      exact ((continuous_subtypeVal.comp h.continuous).tendsto x).comp h1
    -- the moved points whose images are outside `C`
    let M : Set L := {x | h x ≠ x ∧ (h x : E) ∉ C}
    have hM : 𝔠 ≤ #M := by
      have h1 : IsOpen (h '' {x | h x ≠ x}) :=
        h.isOpenMap _ (isOpen_ne_fun h.continuous continuous_id)
      obtain ⟨O, hO, h2⟩ := isOpen_induced_iff.mp h1
      have h3 : (h x₀ : E) ∈ O := h2.symm.subset (mem_image_of_mem h hx₀)
      refine (hlarge O hO ⟨_, h3⟩).trans ?_
      refine Cardinal.mk_le_of_injective
        (f := fun y ↦ ⟨h.symm ⟨y.val, y.property.1.2⟩, ?_, ?_⟩) fun y z hyz ↦ ?_
      · obtain ⟨z, hz, h4⟩ := h2.subset (show (⟨y.val, y.property.1.2⟩ : L) ∈ _ from
          y.property.1.1)
        rw [← h4, h.symm_apply_apply]
        exact hz
      · rw [h.apply_symm_apply]
        exact y.property.2
      · have h4 := h.symm.injective (congrArg Subtype.val hyz)
        exact Subtype.ext (congrArg (fun q : L ↦ (q : E)) h4)
    have hrel : ∃ p, Rel φ p := by
      refine ⟨(Subtype.val '' M, fun x ↦ if hx : x ∈ L then h ⟨x, hx⟩ else x), ?_, ?_, ?_⟩
      · rwa [Cardinal.mk_image_eq Subtype.val_injective]
      · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
        simp only [x.property, y.property, dite_true] at hxy
        exact congrArg Subtype.val (h.injective (Subtype.ext hxy))
      · rintro _ ⟨x, hx, rfl⟩
        simp only [x.property, dite_true]
        exact ⟨hval x, fun h' ↦ hx.1 (Subtype.ext h'), hx.2⟩
    let r : {φ : ℕ → E // ∃ p, Rel φ p} := ⟨φ, hrel⟩
    have h1 : f (.inl r) ∈ L := .inr (mem_iUnion.mpr ⟨.inl r, rfl⟩)
    have h2 := ((hp r).2.2 _ (hf (.inl r))).1.unique hd (hval ⟨_, h1⟩)
    exact hL (.inl r) _ rfl (h2 ▸ (h ⟨_, h1⟩).property)
  · obtain ⟨a, ha, -, haO⟩ := hb.exists_subset_of_mem_open hx hO
    exact ⟨_, haO (hf (.inr (⟨a, ha⟩, .inr ()))).1, hL (.inr (⟨a, ha⟩, .inr ())) _ rfl⟩

end TopologyByExample.OpenProblems.Resolved.RigidSubset
