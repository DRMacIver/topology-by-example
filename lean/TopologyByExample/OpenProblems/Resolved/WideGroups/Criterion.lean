/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Separate
public import TopologyByExample.OpenProblems.Resolved.WideGroups.Topology

/-!
# Countably compact topologies on large abelian groups

For every order occurring in a sequence quotient require sufficiently
many independent cyclic subgroups of that order. A single ultrafilter
can handle arbitrarily many generators, so the cardinal bound concerns
only the number of sequences in the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open PowerSpectrum MixedGroups

variable {G : Type} [AddCommGroup G]

local notation "π" => cls (G := G)

theorem equations_card {κ : Cardinal.{0}} (hκ : 𝔠 ≤ κ) (hG : #(ℕ → G) ≤ κ)
    (P : Labels Label) (S : ∀ i, Set (Reduced (P.p i) G)) :
    #(Σ i, S i) ≤ κ := by
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le (aleph0_le_continuum.trans hκ)
    (labels_card.trans hκ) (ciSup_le' fun i ↦ ?_))
  exact (mk_subtype_le _).trans ((mk_le_of_surjective
    (constants (P.p i) G).mkQ_surjective).trans hG)

theorem of_supply (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) {κ : Cardinal.{0}}
    (hκ : 𝔠 ≤ κ) (hG : #(ℕ → G) ≤ κ)
    (hsup : ∀ p : Ultrafilter ℕ, ∀ x : Reduced p G, x ≠ 0 → Supply G κ (addOrderOf x)) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      @CountablyCompactSpace G t := by
  classical
  obtain ⟨P, hP⟩ := labels hCH
  obtain ⟨S, hD, hspan⟩ := cover_sequences (G := G) hP
  choose s he hk using fun i (j : S i) ↦ representative j.val
  let E := Σ i, S i
  let J := (Cardinal.ord #E).ToType
  have heq : #J = #E := by simp [J]
  obtain ⟨F⟩ := Cardinal.eq.mp heq.symm
  let : LinearOrder E := LinearOrder.lift' F F.injective
  have : WellFoundedLT E := ⟨(InvImage.wf F (wellFounded_lt (α := J))).apply⟩
  have hj (z : E) : #(Iio z) < κ := by
    have hle : #(Iio z) ≤ #(Iio (F z)) := mk_le_of_injective
      (f := fun y : Iio z ↦ (⟨F y.val, y.property⟩ : Iio (F z)))
      fun _ _ h ↦ Subtype.ext (F.injective (congrArg Subtype.val h))
    exact hle.trans_lt ((mk_Iio_lt (F z) (by simp [J])).trans_le
      (heq.le.trans (equations_card hκ hG P S)))
  let m (j : E) := addOrderOf j.2.val
  let w (j : E) := s j.1 j.2
  have h (j : E) : Supply G κ (m j) := hsup _ _ fun hz ↦ (hD _).nz
    (hz ▸ j.2.property)
  obtain ⟨A, ha, hm⟩ := assign (aleph0_lt_continuum.trans_le hκ) hj m w
    (fun j ↦ hk j.1 j.2) h
  let e (i : Label) (u : S i) := A.e ⟨i, u⟩
  have hd (i : Label) (u : S i) : addOrderOf u.val • e i u = 0 := by
    have ht := A.kill ⟨i, u⟩
    rw [hm] at ht
    exact ht
  let T (i : Label) := (Submodule.span ℤ
    (range (fun (u : S i) n ↦ s i u n - e i u))).toAddSubgroup
  have ht (i) : Escapes (P.p i) (T i) :=
    escapes_shift (hD i) _ (he i) (hk i) _ (hd i)
  have hmem (j : E) : (fun n ↦ A.s j n - A.e j) ∈ T j.1 := by
    rw [ha]
    exact Submodule.subset_span (Set.mem_range.mpr ⟨j.2, rfl⟩)
  refine topology P S s e he hspan fun x hx ↦ ?_
  obtain ⟨φ, hφ, hl⟩ := separate A P (fun j ↦ j.1) T hmem ht hx
  rw [ha] at hl
  exact ⟨φ, hφ, fun i u ↦ hl ⟨i, u⟩⟩

end TopologyByExample.OpenProblems.Resolved.WideGroups
