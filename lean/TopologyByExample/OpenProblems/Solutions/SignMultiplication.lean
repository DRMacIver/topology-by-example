/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import all TopologyByExample.Spaces.LeafBundle013
import TopologyByExample.Theorems.PathComponentTorsion
import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Multiplication with a strict unit on the cofinite sign extension

Select the higher-priority point, breaking ties to the left. Assign the
highest priority to all extra points except one, which has lowest priority
and serves as the unit. The old sign quotient lies between these ranks and
retains its fundamental group as a path component.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SignMultiplication

open CofiniteSigns Space

private def rank : Space → ℕ
  | extra 0 => 0
  | old _ => 1
  | extra (_ + 1) => 2

private theorem bound (x : Space) : rank x ≤ 2 := by
  rcases x with _ | (_ | _) <;> norm_num [rank]

private def mul (p : Space × Space) : Space :=
  if rank p.2 ≤ rank p.1 then p.1 else p.2

private def near (x : Space) (U : Set Space) : Set Space :=
  {z | (rank z = 2 ∧ z ∈ U) ∨ (rank z = rank x ∧ (x ∈ U → z ∈ U))}

private theorem nearSelf (x : Space) (U : Set Space) : x ∈ near x U :=
  .inr ⟨rfl, id⟩

private theorem nearOpen (x : Space) {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    IsOpen (near x U) := by
  classical
  constructor
  · intro _
    have := SignTriples.finite
    refine (((finite_range old).insert (extra 0)).union (ho.1 hn)).subset ?_
    rintro (y | (_ | n)) hy
    · exact .inl (.inr ⟨y, rfl⟩)
    · exact .inl (.inl rfl)
    · exact .inr fun h ↦ hy (.inl ⟨rfl, h⟩)
  · by_cases h : rank x = 1
    · by_cases hx : x ∈ U
      · have he : old ⁻¹' near x U = old ⁻¹' U := by
          ext
          simp [near, show ∀ y, rank (old y) = 1 from fun _ ↦ rfl, h, hx]
        rw [he]
        exact ho.2
      · have he : old ⁻¹' near x U = univ := by
          ext
          simp [near, show ∀ y, rank (old y) = 1 from fun _ ↦ rfl, h, hx]
        rw [he]
        exact isOpen_univ
    · have he : old ⁻¹' near x U = ∅ := by
        ext
        simp [near, show ∀ y, rank (old y) = 1 from fun _ ↦ rfl, Ne.symm h]
      rw [he]
      exact isOpen_empty

private theorem continuous_mul : Continuous mul := by
  rw [continuous_def]
  intro U hu
  rw [isOpen_prod_iff]
  intro x y h
  change mul (x, y) ∈ U at h
  refine ⟨near x U, near y U, nearOpen _ hu ⟨_, h⟩, nearOpen _ hu ⟨_, h⟩,
    nearSelf _ _, nearSelf _ _, ?_⟩
  rintro ⟨a,b⟩ ⟨ha,hb⟩
  change mul (a, b) ∈ U
  simp only [mul] at h ⊢
  split
  next he =>
    rcases ha with ha | ⟨ha, ha'⟩
    · exact ha.2
    apply ha'
    have hb' : rank y ≤ rank b := hb.elim (fun h ↦ h.1.symm ▸ bound _) (fun h ↦ h.1.ge)
    rw [ite_eq_left (hb'.trans (he.trans ha.le))] at h
    exact h
  next he =>
    rcases hb with hb | ⟨hb, hb'⟩
    · exact hb.2
    apply hb'
    have ha' : rank x ≤ rank a := ha.elim (fun h ↦ h.1.symm ▸ bound _) (fun h ↦ h.1.ge)
    rw [ite_eq_right (fun e ↦ he (hb.le.trans (e.trans ha')))] at h
    exact h

private theorem hSpace : AdmitsHSpaceStructure Space := by
  let e := extra 0
  let m : C(Space × Space, Space) := ⟨mul, continuous_mul⟩
  have hl : m.comp ((ContinuousMap.const Space e).prodMk (ContinuousMap.id Space)) =
      ContinuousMap.id Space := by
    ext1 x
    change mul (e, x) = x
    rcases x with _ | (_ | _) <;> rfl
  have hr : m.comp ((ContinuousMap.id Space).prodMk (ContinuousMap.const Space e)) =
      ContinuousMap.id Space := by
    ext1 x
    change mul (x, e) = x
    simp [mul, e, rank]
  exact ⟨⟨{ hmul := m, e := e, hmul_e_e := rfl
            eHmul := by rw [hl]; exact .refl _ _
            hmulE := by rw [hr]; exact .refl _ _ }⟩⟩

private theorem torsion : ¬TorsionFreeFundamentalGroupSpace Space := by
  intro h
  let x := Classical.choice SignTriples.nonempty
  have he : pathComponent (old x) = range old := by
    refine Subset.antisymm (fun y hy ↦ inclusion.2 x y hy) ?_
    rintro _ ⟨y, rfl⟩
    exact (SignTriples.path_connected.joined x y).map inclusion.1.continuous
  have ht := torsionFreeFundamentalGroupSpace_pathComponent (old x)
  rw [he] at ht
  exact SignTriples.not_torsionFreeFundamentalGroup
    ((Homeomorph.torsionFreeFundamentalGroupSpace_iff inclusion.1.toHomeomorph).mpr ht)

/-- TBE-OP-11404 has an affirmative answer. -/
public theorem op11404 : FrontierMined.RankedTriple0629 := by
  have := hyperconnected
  exact ⟨Space, inferInstance, hSpace, inferInstance, torsion⟩

end TopologyByExample.OpenProblems.Resolved.SignMultiplication
