/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FoxDiscrete
public import TopologyByExample.OpenProblems.Resolved.FoxTopology
public import TopologyByExample.OpenProblems.Resolved.BoundingColouring
public import TopologyByExample.OpenProblems.Resolved.SemiMinimal
import Mathlib.Tactic

/-!
# A sequence of rigid actions

Use Deklan Webster's actions from the nonminimal product construction.
We also check that their kernels are finite and that every fixed element
in a single coordinate commutes with all sufficiently small elements
in the coarser topology.

The choice of the actions is adapted from `ProductMinimal`, written by
Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section

/-- Group actions rigid among Hausdorff group topologies. -/
def Rigid (H X : Type) [Group H] [MulAction H X] : Prop :=
  ∀ t : TopologicalSpace H, @IsTopologicalGroup H t _ → @T2Space H t →
    (∀ x : X, {h : H | h • x = x} ∈ @nhds H t 1) → @DiscreteTopology H t

/-- A sequence of actions and an auxiliary topology on the product group. -/
structure Family where
  /-- The acting groups. -/
  H : ℕ → Type
  /-- The action domains. -/
  X : ℕ → Type
  /-- The algebraic structures. -/
  grp : ∀ i, Group (H i)
  /-- The action on each set. -/
  act : ∀ i, @MulAction (H i) (X i) (grp i).toMonoid

attribute [instance] Family.grp Family.act

namespace Family

variable (F : Family)

/-- Pointwise kernel of one action. -/
def K (i : ℕ) : Subgroup (F.H i) where
  carrier := {h | ∀ x : F.X i, h • x = x}
  one_mem' := one_smul _
  mul_mem' := fun {a b} ha hb x ↦ by rw [mul_smul, hb, ha]
  inv_mem' := fun {a} ha x ↦ inv_smul_eq_iff.mpr (ha x).symm

instance normal (i : ℕ) : (F.K i).Normal where
  conj_mem := by
    intro n hn g x
    rw [mul_smul, mul_smul, hn, smul_inv_smul]

/-- The full product. -/
abbrev P := ∀ i, F.H i

/-- A usable family has finite kernels and rigid actions. -/
structure Good : Prop where
  /-- Discreteness is forced by the point stabilizers. -/
  rigid : ∀ i, Rigid (F.H i) (F.X i)
  /-- Each kernel is finite. -/
  finite : ∀ i, Finite (F.K i)

/-- The topology on the acting product. -/
structure Compatible (t : TopologicalSpace F.P) : Prop where
  /-- Group topology. -/
  group : @IsTopologicalGroup F.P t _
  /-- Hausdorff. -/
  separated : @T2Space F.P t
  /-- Coarser than the product of discrete topologies. -/
  coarser : @Pi.topologicalSpace ℕ F.H (fun _ ↦ ⊥) ≤ t
  /-- The first coordinate fails to be discrete. -/
  strict : {h : F.P | h 0 = 1} ∉ @nhds F.P t 1
  /-- Each point stabilizer is open. -/
  fixed : ∀ i (x : F.X i), {h : F.P | h i • x = x} ∈ @nhds F.P t 1
  /-- Each element in a single factor has open centralizer. -/
  commutes : ∀ i (d : F.H i), {h : F.P | Commute d (h i)} ∈ @nhds F.P t 1

end Family

open CrossedHom Cardinal

section Fox

variable {A : Type} [Infinite A] {f : A → ℕ → ℕ} {c : A → A → Option ℕ}
  {code : ℕ × List ℕ × FreeGroup (List ℕ) × List ℕ → ℕ} {S : A → Finset A}

private theorem high {i : ℕ} (y : FreeGroup A)
    (h : ∀ x : Xq f c code S i, (y : Hq f c code S i) • x = x) :
    y ∈ Tw (CrossedHom.Rel S) (i + 1) := by
  classical
  obtain ⟨B, hb⟩ := exists_finset y
  obtain ⟨β, hβ⟩ := Infinite.exists_notMem_finset (B.biUnion S)
  obtain ⟨u, hu, z, hz, he⟩ := exists_of_smul_eq
    (h ⟨{β}, ((1 : Hq f c code S i) : _ ⧸ Kt f c code S i {β})⟩)
  have h' : ρ (B : Set A) u = 1 := by
    have hu' : ρ {ξ | {β} ⊆ S ξ} u = u := hu
    have he' : (B : Set A) ∩ {ξ | {β} ⊆ S ξ} = ∅ :=
      eq_empty_of_forall_notMem fun ξ hξ ↦ hβ
        (Finset.mem_biUnion.mpr ⟨ξ, hξ.1, Finset.singleton_subset_iff.mp hξ.2⟩)
    rw [← hu', ρ_ρ, he', ρ_empty]
  have h₁ := M_le (QuotientGroup.eq.mp
    (show ((u * z : FreeGroup A) : Hq f c code S i) = y from he.symm))
  have h₂ := Stable.out (B : Set A) _ h₁
  rw [map_mul, map_inv, map_mul, h', hb, one_mul] at h₂
  simpa using mul_mem (Stable.out (B : Set A) _ hz) h₂

private theorem small_kernel (i : ℕ) :
    Finite {g : Hq f c code S i // ∀ x : Xq f c code S i, g • x = x} := by
  classical
  apply Finite.of_injective (fun g ↦ decide (g.val = 1))
  rintro ⟨g, hg⟩ ⟨h, hh⟩ he
  apply Subtype.ext
  obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective g
  obtain ⟨z, rfl⟩ := QuotientGroup.mk_surjective h
  simp only [decide_eq_decide] at he
  by_cases hy : (y : Hq f c code S i) = 1
  · exact hy.trans (he.mp hy).symm
  exact QuotientGroup.eq.mpr (CrossedHom.inv_mul_mem (high y hg) (high z hh)
    (mt (QuotientGroup.eq_one_iff _).mpr hy) (mt (QuotientGroup.eq_one_iff _).mpr (hy ∘ he.mpr)))

omit [Infinite A] in
private theorem commutes (i : ℕ) (d : Hq f c code S i) :
    {h : ∀ j, Hq f c code S j | Commute d (h i)} ∈ @nhds _ (basis f c code S).topology 1 := by
  obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective d
  obtain ⟨B, hb⟩ := exists_finset y
  refine CrossedHom.mem_nhds_iff.mpr ⟨B, i, ?_⟩
  rintro h ⟨u, hu, he⟩
  change Commute _ (h i)
  rw [he i le_rfl]
  exact commute_mk hb (Finset.Subset.refl _) hu i

end Fox

/-- The rigid actions from the coloured Fox tower have all required properties. -/
theorem exists_family : ∃ (F : Family) (t : TopologicalSpace F.P), F.Good ∧ F.Compatible t := by
  obtain ⟨A, hA, hA₀, ⟨f, hf⟩, c, hc⟩ := BoundingColouring.exists_colouring
  have : Infinite A := Cardinal.infinite_iff.mpr hA₀.le
  obtain ⟨S, hS⟩ : ∃ S : A → Finset A, Surjective S := by
    obtain ⟨e⟩ := Cardinal.eq.mp (Cardinal.mk_finset_of_infinite A)
    exact ⟨e.symm, e.symm.surjective⟩
  have : Countable (FreeGroup (List ℕ)) := FreeGroup.toWord_injective.countable
  obtain ⟨code, hcode⟩ := exists_injective_nat (ℕ × List ℕ × FreeGroup (List ℕ) × List ℕ)
  let F : Family := ⟨Hq f c code S, Xq f c code S, inferInstance, inferInstance⟩
  let t (j : ℕ) : TopologicalSpace (Hq f c code S j) := ⊥
  have hd (j : ℕ) : DiscreteTopology (Hq f c code S j) := ⟨rfl⟩
  refine ⟨F, (basis f c code S).topology, ⟨?_, fun i ↦ small_kernel i⟩,
    ⟨(basis f c code S).isTopologicalGroup, CrossedHom.t2Space, pi_le,
      not_mem_nhds hS, stabilizer_mem, commutes⟩⟩
  intro j τ hτ h₂ ho
  exact @CrossedHom.discreteTopology A hA hA₀ f hf c hc code hcode S j τ hτ h₂ fun B ↦
    @Filter.mem_of_superset _ _ _ _ (ho ⟨B, ((1 : Hq f c code S j) : _ ⧸ Kt f c code S j B)⟩)
      fun _ hh ↦ exists_of_smul_eq hh

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
