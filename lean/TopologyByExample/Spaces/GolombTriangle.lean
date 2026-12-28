/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Tactic.DeriveFintype

/-!
# Three surfaces in the Golomb cube

The equations x = y, y = z and x = 2z cut out three closed
surfaces with empty triple intersection. For each pair of surfaces
there are common points with all coordinates divisible by any
prescribed modulus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GolombTriangle

open ArithProgSpace

local notation "G" => GolombSpace

/-- Doubling on the positive integers. -/
def twice (x : G) : G := mk (2 * x.val) (Nat.mul_pos two_pos (val_pos x))

theorem continuous_twice : Continuous twice := by
  refine continuous_def.mpr fun U ho x hx ↦ ?_
  obtain ⟨a, ha, hc, hs⟩ := ho (twice x) hx
  refine ⟨a, ha, hc.coprime_dvd_right (dvd_mul_left _ _), fun y hy ↦ hs ?_⟩
  exact Nat.ModEq.mul_left 2 hy

/-- The union of the three surfaces in the Golomb cube. -/
abbrev Space := {p : G × G × G // p.1 = p.2.1 ∨ p.2.1 = p.2.2 ∨ p.1 = twice p.2.2}

private inductive Face
  | first
  | second
  | third
  deriving Fintype, Inhabited

open Face

private def sheet : Face → G × G → Space
  | first, (a, b) => ⟨(a, a, b), Or.inl rfl⟩
  | second, (a, b) => ⟨(a, b, b), Or.inr (Or.inl rfl)⟩
  | third, (a, b) => ⟨(twice b, a, b), Or.inr (Or.inr rfl)⟩

private theorem continuous_sheet : ∀ i, Continuous (sheet i)
  | first => (continuous_fst.prodMk (continuous_fst.prodMk continuous_snd)).subtype_mk _
  | second => (continuous_fst.prodMk (continuous_snd.prodMk continuous_snd)).subtype_mk _
  | third => ((continuous_twice.comp continuous_snd).prodMk
      (continuous_fst.prodMk continuous_snd)).subtype_mk _

private theorem covered (x : Space) : ∃ i a b, sheet i (a, b) = x := by
  obtain ⟨⟨a, b, c⟩, h⟩ := x
  change a = b ∨ b = c ∨ a = twice c at h
  rcases h with rfl | rfl | rfl
  · exact ⟨first, a, c, rfl⟩
  · exact ⟨second, a, b, rfl⟩
  exact ⟨third, b, c, rfl⟩

instance : Nontrivial Space :=
  ⟨sheet first (GolombSpace.one, GolombSpace.one),
    sheet first (twice GolombSpace.one, GolombSpace.one),
    fun h ↦ absurd (congrArg (fun z : Space ↦ z.val.1.val) h) (by decide)⟩

/-- The subspace inherits a countable base from the cube. -/
theorem secondCountable : SecondCountableTopology Space := by
  have : SecondCountableTopology (G × G × G) := inferInstance
  exact IsEmbedding.subtypeVal.secondCountableTopology

private theorem multiples {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ i m, 0 < m ∧ ∀ a b : G, m ∣ a.val → m ∣ b.val → sheet i (a, b) ∈ closure U := by
  obtain ⟨z, hz⟩ := hn
  obtain ⟨i, x, y, rfl⟩ := covered z
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp
    ((ho.preimage (continuous_sheet i)).mem_nhds hz)
  obtain ⟨m, ⟨hm, -⟩, hmA⟩ := (hasBasis_nhds x).mem_iff.mp ha
  obtain ⟨n, ⟨hn, -⟩, hnB⟩ := (hasBasis_nhds y).mem_iff.mp hb
  refine ⟨i, m * n, Nat.mul_pos hm hn, fun a b h₁ h₂ ↦ ?_⟩
  have hp : (a, b) ∈ closure (prog m x ×ˢ prog n y) := by
    rw [closure_prod_eq]
    exact ⟨mem_closure_prog_of_dvd hm x ((dvd_mul_right m n).trans h₁),
      mem_closure_prog_of_dvd hn y ((dvd_mul_left n m).trans h₂)⟩
  have hsub : prog m x ×ˢ prog n y ⊆ sheet i ⁻¹' closure U :=
    fun _ h ↦ subset_closure (hs ⟨hmA h.1, hnB h.2⟩)
  exact closure_minimal hsub (isClosed_closure.preimage (continuous_sheet i)) hp

private theorem common (i j : Face) (t : G) :
    ∃ a b : G, t.val ∣ a.val ∧ t.val ∣ b.val ∧ sheet i (a, t) = sheet j (b, t) := by
  have h : t.val ∣ (twice t).val := dvd_mul_left _ _
  cases i <;> cases j
  · exact ⟨t, t, dvd_refl _, dvd_refl _, rfl⟩
  · exact ⟨t, t, dvd_refl _, dvd_refl _, rfl⟩
  · exact ⟨twice t, twice t, h, h, rfl⟩
  · exact ⟨t, t, dvd_refl _, dvd_refl _, rfl⟩
  · exact ⟨t, t, dvd_refl _, dvd_refl _, rfl⟩
  · exact ⟨twice t, t, h, dvd_refl _, rfl⟩
  · exact ⟨twice t, twice t, h, h, rfl⟩
  · exact ⟨t, twice t, dvd_refl _, h, rfl⟩
  exact ⟨t, t, dvd_refl _, dvd_refl _, rfl⟩

instance : AntiUrysohnSpace Space where
  meet _ _ hu hn hv hm := by
    obtain ⟨i, m, h₁, hi⟩ := multiples hu hn
    obtain ⟨j, n, h₂, hj⟩ := multiples hv hm
    let t : G := mk (m * n) (Nat.mul_pos h₁ h₂)
    have hm : m ∣ t.val := dvd_mul_right _ _
    have hn : n ∣ t.val := dvd_mul_left _ _
    obtain ⟨a, b, ha, hb, he⟩ := common i j t
    exact ⟨_, hi a t (hm.trans ha) hm, he.symm ▸ hj b t (hn.trans hb) hn⟩

private def surface : Face → Set Space
  | first => {p | p.val.1 = p.val.2.1}
  | second => {p | p.val.2.1 = p.val.2.2}
  | third => {p | p.val.1 = twice p.val.2.2}

private theorem closed_surface (i) : IsClosed (surface i) := by
  have h₁ : Continuous fun p : Space ↦ p.val.1 := continuous_subtypeVal.fst
  have h₂ : Continuous fun p : Space ↦ p.val.2.1 := continuous_subtypeVal.snd.fst
  have h₃ : Continuous fun p : Space ↦ p.val.2.2 := continuous_subtypeVal.snd.snd
  cases i
  · exact isClosed_eq h₁ h₂
  · exact isClosed_eq h₂ h₃
  exact isClosed_eq h₁ (continuous_twice.comp h₃)

private def patch (i : Face) : Set Space := ⋂ j ≠ i, (surface j)ᶜ

private theorem nonempty_patch (i) : (patch i).Nonempty := by
  let one := GolombSpace.one
  let two := twice one
  let four := twice two
  let p : Face → Space
    | first => sheet first (one, two)
    | second => sheet second (four, one)
    | third => sheet third (four, one)
  refine ⟨p i, mem_iInter₂.mpr fun j h ↦ ?_⟩
  cases i <;> cases j <;> first
    | exact (h rfl).elim
    | exact fun e ↦ absurd (congrArg ArithProgSpace.val e) (by decide)

/-- The exclusive parts of the three surfaces have no common closure point. -/
theorem not_superconnected : ¬ SuperconnectedSpace Space := by
  intro h
  have ho (i) : IsOpen (patch i) :=
    (Set.toFinite {j | j ≠ i}).isOpen_biInter fun j _ ↦ (closed_surface j).isOpen_compl
  have hs (i) : patch i ⊆ surface i := by
    intro x hx
    obtain ⟨j, hj⟩ : ∃ j, x ∈ surface j := by
      rcases x.property with h | h | h
      · exact ⟨first, h⟩
      · exact ⟨second, h⟩
      exact ⟨third, h⟩
    by_cases he : j = i
    · exact he ▸ hj
    exact (mem_iInter₂.mp hx j he hj).elim
  obtain ⟨x, hx⟩ := SuperconnectedSpace.elim patch ho nonempty_patch
  have hm (i) := closure_minimal (hs i) (closed_surface i) (hx i)
  have he : x.val.2.2 = twice x.val.2.2 := by
    exact (show x.val.1 = x.val.2.2 from Eq.trans (hm first) (hm second)).symm.trans (hm third)
  have hn : x.val.2.2.val = 2 * x.val.2.2.val := congrArg ArithProgSpace.val he
  have := val_pos x.val.2.2
  omega

end TopologyByExample.GolombTriangle
