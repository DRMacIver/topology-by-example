/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.OpenProblems.Resolved.GenericCharacters
import TopologyByExample.Theorems.CpExtraDensity

/-!
# Finite hulls in products of linear orders

In a finite product of linear orders, any uncountable set has a finite subset whose
coordinatewise convex hull contains infinitely many points of the set. Under Martin's
axiom for ℵ₁ dense sets we can colour ℵ₁ indices, leaving uncountably many blue while
ensuring a red point in each of ℵ₁ prescribed infinite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LotsImages

noncomputable section

variable {I K T : Type}

/-- A single order admits one upper bound for any countable part of a suitable
uncountable subset, with the bound chosen from the original set. -/
private theorem upper [LinearOrder K] {S : Set I} (hs : ¬ S.Countable) (f : I → K) :
    ∃ B ⊆ S, ¬ B.Countable ∧
      ∀ C ⊆ B, C.Countable → ∃ x ∈ S, ∀ i ∈ C, f i ≤ f x := by
  by_cases h : ∃ x ∈ S, ¬ {i ∈ S | f i ≤ f x}.Countable
  · obtain ⟨x, hx, h'⟩ := h
    exact ⟨_, sep_subset _ _, h', fun _ hC _ ↦ ⟨x, hx, fun _ hi ↦ (hC hi).2⟩⟩
  push Not at h
  refine ⟨S, Subset.rfl, hs, fun C hC hc ↦ ?_⟩
  have hsmall : (⋃ i ∈ C, {j ∈ S | f j ≤ f i}).Countable :=
    hc.biUnion fun i hi ↦ h i (hC hi)
  obtain ⟨x, hx, hnot⟩ := Set.not_subset.mp fun hsub ↦ hs (hsmall.mono hsub)
  exact ⟨x, hx, fun i hi ↦ le_of_not_gt fun hlt ↦
    hnot (mem_iUnion₂.mpr ⟨i, hi, hx, hlt.le⟩)⟩

variable [LinearOrder K]

/-- The coordinatewise hull restricted to the given indices. -/
@[expose] public def hull (s : I → ℕ → K) (F : Finset ℕ) (A : Finset I) : Set I :=
  {i | ∀ j ∈ F, ∃ a ∈ A, ∃ b ∈ A, s a j ≤ s i j ∧ s i j ≤ s b j}

private theorem thin (s : I → ℕ → K) (F : Finset ℕ) {S : Set I} (hs : ¬ S.Countable) :
    ∃ B ⊆ S, ¬ B.Countable ∧ ∀ C ⊆ B, C.Countable →
      ∃ A : Finset I, ↑A ⊆ S ∧ C ⊆ hull s F A := by
  classical
  induction F using Finset.induction_on generalizing S with
  | empty =>
    exact ⟨S, Subset.rfl, hs, fun _ _ _ ↦ ⟨∅, by simp, by simp [hull]⟩⟩
  | @insert j F _ ih =>
    obtain ⟨D, hd, hd', hhi⟩ := upper hs (fun i ↦ s i j)
    obtain ⟨E, he, he', hlo⟩ := upper (K := Kᵒᵈ) hd' (fun i ↦ s i j)
    obtain ⟨B, hb, hb', h⟩ := ih he'
    refine ⟨B, hb.trans (he.trans hd), hb', fun C hc hc' ↦ ?_⟩
    obtain ⟨A, ha, hA⟩ := h C hc hc'
    obtain ⟨x, hx, hlow⟩ := hlo C (hc.trans hb) hc'
    obtain ⟨y, hy, hhigh⟩ := hhi C (hc.trans (hb.trans he)) hc'
    refine ⟨insert x (insert y A), ?_, fun i hi k hk ↦ ?_⟩
    · simp only [Finset.coe_insert, insert_subset_iff]
      exact ⟨hd hx, hy, ha.trans (he.trans hd)⟩
    rcases Finset.mem_insert.mp hk with rfl | hk
    · exact ⟨x, by simp, y, by simp, hlow i hi, hhigh i hi⟩
    obtain ⟨a, ha', b, hb'', h'⟩ := hA hi k hk
    exact ⟨a, by simp [ha'], b, by simp [hb''], h'⟩

/-- Some finite hull contains infinitely many of the original indices. -/
public theorem infinite_hull (s : I → ℕ → K) (F : Finset ℕ)
    {S : Set I} (hs : ¬ S.Countable) :
    ∃ A : Finset I, ↑A ⊆ S ∧ (S ∩ hull s F A).Infinite := by
  obtain ⟨B, hb, hB, h⟩ := thin s F hs
  have hi : B.Infinite := fun hf ↦ hB hf.countable
  obtain ⟨C, hc, hc', hci⟩ := hi.exists_subset_countable_infinite
  obtain ⟨A, ha, hA⟩ := h C hc hc'
  exact ⟨A, ha, hci.mono (subset_inter (hc.trans hb) hA)⟩

private def meets (S : Set I) (b : Bool) : Set (I → Bool) :=
  {x | S.Infinite → ∃ i ∈ S, x i = b}

private theorem open_dense (S : Set I) (b : Bool) :
    IsOpen (meets S b) ∧ Dense (meets S b) := by
  classical
  by_cases hinf : S.Infinite
  · constructor
    · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      obtain ⟨i, hi, he⟩ := hx hinf
      have ho : IsOpen ((fun x : I → Bool ↦ x i) ⁻¹' {b}) :=
        (isOpen_discrete _).preimage (continuous_apply _)
      exact mem_of_superset (ho.mem_nhds he) (fun _ hy _ ↦ ⟨i, hi, hy⟩)
    · refine dense_iff_inter_open.mpr ?_
      rintro U hu ⟨x, hx⟩
      obtain ⟨F, A, ha, hsub⟩ := isOpen_pi_iff.mp hu x hx
      obtain ⟨i, hi, hnot⟩ := hinf.exists_notMem_finset F
      refine ⟨Function.update x i b, hsub ?_, fun _ ↦ ⟨i, hi, Function.update_self ..⟩⟩
      intro j hj
      have hji : j ≠ i := fun h ↦ hnot (h ▸ hj)
      rw [Function.update_of_ne hji]
      exact (ha j hj).2
  · have he : meets S b = Set.univ := eq_univ_of_forall fun _ hi ↦ (hinf hi).elim
    rw [he]
    exact ⟨isOpen_univ, dense_univ⟩

/-- Leave uncountably many blue indices, while meeting each infinite set from
a prescribed family of size at most ℵ₁ in a red index. -/
public theorem colour (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hI : #I = ℵ₁)
    (H : T → Set I) (hT : #T ≤ ℵ₁) :
    ∃ c : I → Bool, ¬ {i | c i = true}.Countable ∧
      ∀ t, (H t).Infinite → ∃ i ∈ H t, c i = false := by
  have hi := aleph0_lt_aleph_one.le.trans hI.ge
  obtain ⟨e⟩ : Nonempty ((I × ℕ) ≃ I) := Cardinal.eq.mp (by
    rw [mk_prod, lift_id, lift_id, mk_nat, Cardinal.mul_eq_left hi hi aleph0_ne_zero])
  let O : I ⊕ T → Set (I → Bool) := Sum.elim
    (fun i ↦ meets (range fun n ↦ e (i, n)) true) (fun t ↦ meets (H t) false)
  have ho : ∀ U ∈ range O, IsOpen U ∧ Dense U := by
    rintro _ ⟨i | t, rfl⟩ <;> exact open_dense _ _
  have hcard : #(range O) ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    rw [mk_sum, lift_id, lift_id]
    exact Cardinal.add_le_of_le aleph0_lt_aleph_one.le hI.le hT
  obtain ⟨c, hc⟩ := GenericCharacters.exists_mem_of_ma hMA ccc_pi_of_separable ho hcard
  refine ⟨c, ?_, fun t ↦ hc _ (mem_range_self (Sum.inr t))⟩
  have hblue (i : I) : ∃ n, c (e (i, n)) = true := by
    have hinf := infinite_range_of_injective (f := fun n ↦ e (i, n))
      (fun _ _ h ↦ congrArg Prod.snd (e.injective h))
    obtain ⟨_, ⟨n, rfl⟩, he⟩ := hc _ (mem_range_self (Sum.inl i)) hinf
    exact ⟨n, he⟩
  choose f hf using hblue
  have hinj : Function.Injective (fun i ↦ e (i, f i)) :=
    fun _ _ h ↦ congrArg Prod.fst (e.injective h)
  intro hn
  have hle := Cardinal.mk_le_aleph0_iff.mpr
    (hn.mono (range_subset_iff.mpr hf : range (fun i ↦ e (i, f i)) ⊆ _)).to_subtype
  rw [mk_range_eq _ hinj, hI] at hle
  exact aleph0_lt_aleph_one.not_ge hle

end

end TopologyByExample.OpenProblems.Resolved.LotsImages
