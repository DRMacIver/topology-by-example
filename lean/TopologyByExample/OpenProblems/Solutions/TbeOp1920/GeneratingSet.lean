/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1920.ShiftTopology
public import Mathlib.Topology.Separation.GDelta

/-!
# The generators form a Gδ in the translated-generator topology

Near a generator, replacing one generator by a nearby generator creates opposite signs at
nearby coordinates. Any fixed group element has only finitely many pairs of such coordinates.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1920

variable {K : Type}

private theorem shift_same (a : K →₀ ℤ) (x : K) : shift a x x = a x + 1 := by
  simp [shift, atom]

private theorem shift_other (a : K →₀ ℤ) {x y : K} (h : x ≠ y) :
    shift a x y = a y := by
  classical
  simp [shift, atom, h]

private theorem le_shift (a : K →₀ ℤ) (x y : K) : a y ≤ shift a x y := by
  rcases eq_or_ne x y with rfl | h
  · simp [shift_same]
  · exact (shift_other a h).ge

private def near (D : K → Set K) : Set (K →₀ ℤ) :=
  range atom ∪ {a | ∃ y z, a y < 0 ∧ 0 < a z ∧ z ∈ D y}

variable [TopologicalSpace K] [T1Space K]

private theorem fresh (a : K →₀ ℤ) (x : K) : ∀ᶠ t in 𝓝 x, t = x ∨ a t = 0 := by
  classical
  let E := a.support.erase x
  have hE : (E : Set K)ᶜ ∈ 𝓝 x :=
    E.finite_toSet.isClosed.isOpen_compl.mem_nhds (Finset.notMem_erase x _)
  filter_upwards [hE] with t ht
  exact or_iff_not_imp_left.mpr fun htx => by
    by_contra ha
    exact ht (Finset.mem_erase.mpr ⟨htx, Finsupp.mem_support_iff.mpr ha⟩)

private theorem near_open (D : K → Set K) (hd : ∀ y, y ∈ D y ∧ IsOpen (D y)) :
    @IsOpen _ (shiftTopology K) (near D) := by
  intro a
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  change shift a x ∈ near D at hx
  change ∀ᶠ t in 𝓝 x, shift a t ∈ near D
  rcases hx with ⟨z, hz⟩ | ⟨y, z, hy, hz, hzy⟩
  · rcases eq_or_ne z x with rfl | hzx
    · have ha : a = 0 := by
        change atom z = a + atom z at hz
        exact add_right_cancel (show a + atom z = 0 + atom z by simpa using hz.symm)
      subst a
      exact Eventually.of_forall fun t => Or.inl ⟨t, by simp [shift]⟩
    · have hax : a x < 0 := by
        have h := congrArg (fun b : K →₀ ℤ => b x) hz
        change atom z x = shift a x x at h
        classical
        simp [atom, hzx, shift_same] at h
        omega
      filter_upwards [fresh a x, (hd x).2.mem_nhds (hd x).1] with t ht htD
      rcases ht with rfl | ht
      · exact Or.inl ⟨z, hz⟩
      · have htx : t ≠ x := fun he => by subst t; omega
        exact Or.inr ⟨x, t, by rwa [shift_other a htx], by simp [shift_same, ht], htD⟩
  · have hay : a y < 0 := lt_of_le_of_lt (le_shift a x y) hy
    rcases eq_or_ne z x with rfl | hzx
    · filter_upwards [fresh a z, (hd y).2.mem_nhds hzy] with t ht htD
      rcases ht with rfl | ht
      · exact Or.inr ⟨y, t, hy, hz, hzy⟩
      · have hty : t ≠ y := fun he => by subst t; omega
        exact Or.inr ⟨y, t, by rwa [shift_other a hty], by simp [shift_same, ht], htD⟩
    · have haz : 0 < a z := by rwa [shift_other a hzx.symm] at hz
      filter_upwards [fresh a x] with t ht
      rcases ht with rfl | ht
      · exact Or.inr ⟨y, z, hy, hz, hzy⟩
      · have hty : t ≠ y := fun he => by subst t; omega
        have htz : t ≠ z := fun he => by subst t; omega
        exact Or.inr ⟨y, z, by rwa [shift_other a hty], by rwa [shift_other a htz], hzy⟩

/-- For a first-countable T1 base, the copy of the base in the free abelian group is Gδ. -/
theorem generating_gdelta [FirstCountableTopology K] :
    @IsGδ _ (shiftTopology K) (range atom) := by
  classical
  choose D hD hb using fun x : K => (nhds_basis_opens x).exists_antitone_subbasis
  let U (n : ℕ) := near (fun x => D x n)
  have hopen (n : ℕ) : @IsOpen _ (shiftTopology K) (U n) := near_open _ fun x => hD x n
  have hsep (x y : K) : ∀ᶠ n in atTop, x ≠ y → y ∉ D x n := by
    by_cases h : x = y
    · exact Eventually.of_forall fun _ h' => (h' h).elim
    have hN : ({y}ᶜ : Set K) ∈ 𝓝 x := isOpen_compl_singleton.mem_nhds h
    obtain ⟨k, -, hk⟩ := (hb x).toHasBasis.mem_iff.mp hN
    filter_upwards [eventually_ge_atTop k] with n hn
    exact fun _ hy => hk ((hb x).antitone hn hy) rfl
  have eq : range atom = ⋂ n, U n := by
    ext a
    constructor
    · exact fun h => mem_iInter.mpr fun _ => Or.inl h
    · intro ha
      by_contra hn
      have ev : ∀ᶠ n in atTop, ∀ x ∈ a.support, ∀ y ∈ a.support, x ≠ y → y ∉ D x n :=
        (eventually_all_finset _).mpr fun x _ =>
          (eventually_all_finset _).mpr fun y _ => hsep x y
      obtain ⟨n, h⟩ := ev.exists
      obtain ⟨x, y, hx, hy, hxy⟩ := (mem_iInter.mp ha n).resolve_left hn
      exact h x (Finsupp.mem_support_iff.mpr (ne_of_lt hx)) y
        (Finsupp.mem_support_iff.mpr (ne_of_gt hy)) (fun he => by subst y; omega) hxy
  rw [eq]
  let _ := shiftTopology K
  exact IsGδ.iInter fun n => (hopen n).isGδ

end TopologyByExample.OpenProblems.Solutions.TbeOp1920
