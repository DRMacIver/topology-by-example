/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerRings
import TopologyByExample.OpenProblems.Resolved.MillerInsert
import TopologyByExample.OpenProblems.Resolved.MillerSections

/-!
# A lower bound from the exceptional child

At height n + 1 the unmarked root cannot be recognized by an additive
formula at level n, even up to a meagre error. At height one a test uses
only finitely many children. Changing a fresh child can change the root
without affecting that test.

For the induction, one term of a proposed countable union must be comeagre
in some cylinder of unmarked trees. Choose an unrestricted child and vary it,
keeping all other children marked. For a generic choice of the remaining
tapes, sections preserve the formula level and carry the meagre errors to
meagre sets. Now the chosen term agrees with the condition that the child
is marked. Its complement contradicts the induction hypothesis.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Miller

private theorem generic_in {X : Type} [TopologicalSpace X] [BaireSpace X]
    {P : X → Prop} (h : ∀ᵇ x, P x) {W : Set X} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ x ∈ W, P x :=
  (dense_of_mem_residual (s := {x | P x}) h).inter_open_nonempty W ho hn

private theorem generic_plug (k : ℕ) {P : Tree → Prop} (h : ∀ᵇ x, P x) :
    ∀ᵇ z : Rest k, ∀ᵇ x : Tree, P (plug k (x, z)) :=
  sections (P := fun x z ↦ P (plug k (x, z)))
    ((tendsto_residual_of_isOpenMap (continuous_plug k) (open_plug k)).eventually h)

/-- A finite leaf test does not see a sufficiently late child. -/
private theorem insensitive {n : ℕ} {s : Set Tree} (h : s ∈ C (n + 1)) :
    ∀ᶠ k in atTop, ∀ (z : Rest k) (x y : Tree), plug k (x, z) ∈ s ↔ plug k (y, z) ∈ s := by
  change Generated (C n) s at h
  induction h with
  | empty => exact Eventually.of_forall fun _ _ _ _ ↦ Iff.rfl
  | child i hs =>
    filter_upwards [eventually_ne_atTop i] with k hk z x y
    rw [mem_preimage, mem_preimage, child_plug_ne hk.symm, child_plug_ne hk.symm]
  | compl _ ih =>
    filter_upwards [ih] with k hk z x y
    exact not_congr (hk z x y)
  | union _ _ ih₁ ih₂ =>
    filter_upwards [ih₁, ih₂] with k h₁ h₂ z x y
    exact or_congr (h₁ z x y) (h₂ z x y)

private theorem pull_test {n : ℕ} {s : Set Tree} (h : s ∈ C (n + 1)) (k : ℕ) (z : Rest k) :
    (fun x ↦ plug k (x, z)) ⁻¹' s ∈ C n := by
  change Generated (C n) s at h
  induction h with
  | empty => exact (algebra_C n).empty
  | @child i t ht =>
    by_cases he : i = k
    · subst i
      convert ht using 1
      ext x
      simp [child_plug]
    · by_cases hp : (true, z ⟨i, he⟩) ∈ t
      · convert (algebra_C n).univ using 1
        ext x
        simp [child_plug_ne he, hp]
      · convert (algebra_C n).empty using 1
        ext x
        simp [child_plug_ne he, hp]
  | compl _ ih => exact (algebra_C n).compl ih
  | union _ _ ih₁ ih₂ => exact (algebra_C n).union ih₁ ih₂

/-- Generic sections preserve the additive level while dropping one layer of the tree. -/
private theorem pull_level {n r : ℕ} {s : Set Tree} (h : s ∈ Lev (R (n + 1)) r) (k : ℕ) :
    ∀ᵇ z : Rest k, (fun x ↦ plug k (x, z)) ⁻¹' s ∈ Lev (R n) r := by
  induction r generalizing s with
  | zero =>
    obtain ⟨t, ht, he⟩ := h
    filter_upwards [generic_plug k (EventuallyEqSet.mem_iff he)] with z hz
    exact ⟨_, pull_test ht k z, eventuallyEqSet_iff.mpr hz⟩
  | succ r ih =>
    obtain ⟨f, hf, rfl⟩ := h
    have allf : ∀ᵇ z : Rest k, ∀ i, (fun x ↦ plug k (x, z)) ⁻¹' f i ∈ Lev (R n) r :=
      eventually_countable_forall.mpr fun i ↦ ih (hf i)
    filter_upwards [allf] with z hz
    exact ⟨fun i ↦ (fun x ↦ plug k (x, z)) ⁻¹' f i, hz, preimage_iUnion⟩

/-- An open set meeting the unmarked slice contains a full cylinder in a fresh coordinate. -/
private theorem cylinder {U : Set Tree} (ho : IsOpen U) (t : Tape) (ht : (false, t) ∈ U) :
    ∃ k : ℕ, ∃ V : Set (Rest k), IsOpen V ∧ V.Nonempty ∧
      ∀ z ∈ V, ∀ u : Tape, plug k ((true, u), z) ∈ U := by
  let W := (fun v ↦ (false, split.symm v)) ⁻¹' U
  have hw : IsOpen W := ho.preimage (continuous_const.prodMk split.symm.continuous)
  have ht' : split t ∈ W := by simpa [W]
  obtain ⟨I, A, hA, hsub⟩ := isOpen_pi_iff.mp hw _ ht'
  obtain ⟨k, hk⟩ := I.exists_notMem
  let e := Homeomorph.funSplitAt Tape k
  let v : Rest k → ℕ → Tape := fun z ↦ e.symm (split t k, z)
  have hv : Continuous v := e.symm.continuous.comp (continuous_const.prodMk continuous_id)
  refine ⟨k, v ⁻¹' (I : Set ℕ).pi A,
    (isOpen_set_pi I.finite_toSet fun i hi ↦ (hA i hi).1).preimage hv, ?_, ?_⟩
  · refine ⟨(e (split t)).2, ?_⟩
    have hv' : v (e (split t)).2 = split t := e.symm_apply_apply _
    rw [mem_preimage, hv']
    exact mem_pi.mpr fun i hi ↦ (hA i hi).2
  · intro z hz u
    apply hsub (a := e.symm (u, z))
    intro i hi
    have h : i ≠ k := fun hi' ↦ hk (hi' ▸ hi)
    have hz' := (show v z ∈ (I : Set ℕ).pi A from hz) i hi
    simpa [v, e, Homeomorph.funSplitAt_symm_apply, h] using hz'

private theorem at_one {s : Set Tree} (h : s ∈ R 1) (he : s =ᵇ root false) : False := by
  obtain ⟨t, ht, he'⟩ := h
  obtain ⟨k, hk⟩ := (insensitive ht).exists
  obtain ⟨z, _, hz⟩ := generic_in (generic_plug k (EventuallyEqSet.mem_iff (he'.symm.trans he)))
    isOpen_univ univ_nonempty
  obtain ⟨⟨a, u⟩, ha, hu⟩ := generic_in hz (clopen_root true).isOpen ⟨(true, 0), rfl⟩
  obtain ⟨⟨b, v⟩, hb, hv⟩ := generic_in hz (clopen_root false).isOpen ⟨(false, 0), rfl⟩
  change a = true at ha
  change b = false at hb
  subst a b
  have hn := hv.mp ((hk z _ _).mp (hu.mpr rfl))
  exact (by decide : true ≠ false) hn

private theorem obstruction (n : ℕ) {s : Set Tree} (h : s ∈ Lev (R (n + 1)) n)
    (he : s =ᵇ root false) : False := by
  induction n generalizing s with
  | zero => exact at_one h he
  | succ n ih =>
    obtain ⟨f, hf, rfl⟩ := h
    choose U ho heq using fun i ↦ (baire_lev (hf i)).compl.residualEq_isOpen
    have hall : ∀ᵇ x : Tree, ∀ i, x ∈ (f i)ᶜ ↔ x ∈ U i :=
      eventually_countable_forall.mpr fun i ↦ EventuallyEqSet.mem_iff (heq i)
    have hg := (EventuallyEqSet.mem_iff he).and hall
    obtain ⟨⟨a, t⟩, hat, h₁, h₂⟩ := generic_in hg (clopen_root false).isOpen ⟨(false, 0), rfl⟩
    change a = false at hat
    subst a
    obtain ⟨i, hi⟩ := mem_iUnion.mp (h₁.mpr rfl)
    obtain ⟨k, V, hv, hn, hin⟩ := cylinder (ho i) t ((h₂ i).mp hi)
    obtain ⟨z, hz, hm, hz'⟩ := generic_in ((pull_level (hf i) k).and (generic_plug k hg)) hv hn
    apply ih hm
    apply eventuallyEqSet_iff.mpr
    filter_upwards [hz'] with x hx
    rcases x with ⟨_ | _, u⟩
    · refine iff_of_true ?_ rfl
      by_contra h'
      have hfalse : true = false := hx.1.mp (mem_iUnion.mpr ⟨i, h'⟩)
      cases hfalse
    · exact iff_of_false ((hx.2 i).mpr (hin z hz u)) (by decide : true ≠ false)

/-- At height n + 1 the unmarked slice is missing from the n-th additive level. -/
public theorem lower (n : ℕ) : root false ∉ Lev (R (n + 1)) n :=
  fun h ↦ obstruction n h .rfl

end TopologyByExample.OpenProblems.Resolved.Miller
