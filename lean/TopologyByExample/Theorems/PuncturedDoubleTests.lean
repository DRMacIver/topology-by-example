/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PuncturedDouble
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.IsolatedLayers

/-!
# Compact Hausdorff tests and covering games on the punctured double

Use compact tests consisting of one limit point and a discrete set tending
cofinitely to it. At the first copy and between the two copies countable tests
suffice. One further test imposes the cofinite convergence of the second copy
to the distinguished point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- A cofinite limit tests membership in a relatively open set on compact Hausdorff
subspaces if each other point is locally met by just finitely many terms. -/
theorem eventually_of_compactHausdorff_tests {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {A : Set Y}
    (h : ∀ K : Set Y, IsCompact K → T2Space K → IsClosed ((Subtype.val : K → Y) ⁻¹' A))
    {x : Y} (hx : x ∉ A) {ι : Type*} {f : ι → Y} (hf : Tendsto f cofinite (𝓝 x))
    (hs : ∀ i, f i ≠ x → ∃ U, IsOpen U ∧ f i ∈ U ∧ (f ⁻¹' U).Finite) :
    ∀ᶠ i in cofinite, f i ∉ A := by
  let K := insert x (range f)
  let x' : K := ⟨x, mem_insert _ _⟩
  have ho (y : K) (hy : y ≠ x') : IsOpen ({y} : Set K) := by
    have hy' : y.val ≠ x := fun e ↦ hy (Subtype.ext e)
    obtain ⟨i, hi⟩ := (mem_insert_iff.mp y.property).resolve_left hy'
    obtain ⟨U, hu, hiu, hfin⟩ := hs i (hi ▸ hy')
    let F := insert x (f '' (f ⁻¹' U))
    have hF : (F \ {y.val}).Finite := ((hfin.image f).insert _).subset sdiff_subset
    have he : {y} = ((↑) : K → Y) ⁻¹' (U \ (F \ {y.val})) := by
      ext z
      constructor
      · rintro rfl
        exact ⟨hi ▸ hiu, fun hn ↦ hn.2 rfl⟩
      · rintro ⟨hz, hn⟩
        apply Subtype.ext
        by_contra hm
        apply hn
        refine ⟨?_, hm⟩
        rcases z.property with he | ⟨j, hj⟩
        · exact Or.inl he
        exact Or.inr ⟨j, show f j ∈ U from hj.symm ▸ hz, hj⟩
    rw [he]
    exact (hu.sdiff hF.isClosed).preimage continuous_subtypeVal
  have ht : T2Space K := by
    constructor
    intro y z hyz
    by_cases hy : y = x'
    · have hz : z ≠ x' := fun e ↦ hyz (hy.trans e.symm)
      exact ⟨{z}ᶜ, {z}, isClosed_singleton.isOpen_compl, ho z hz, hyz, rfl, disjoint_compl_left⟩
    exact ⟨{y}, {y}ᶜ, ho y hy, isClosed_singleton.isOpen_compl, rfl, hyz.symm,
      disjoint_compl_right⟩
  have hu := (h K hf.isCompact_insert_range_of_cofinite ht).isOpen_compl
  let g : ι → K := fun i ↦ ⟨f i, Or.inr ⟨i, rfl⟩⟩
  have hg : Tendsto g cofinite (𝓝 x') := tendsto_subtype_rng.mpr hf
  exact hg (hu.mem_nhds (show x' ∈ _ from hx))

namespace PuncturedDouble

variable {X : Type*} [TopologicalSpace X] {p : X}

/-- The second player can cover the distinguished point first and then
enumerate the countable remainder. -/
theorem strategic [SecondCountableTopology X] :
    CoverGames.Wins .point .one .history (PuncturedDouble p) :=
  CoverGames.strategic_of_cocountable (core p) fun _ ↦ countable_compl

/-- The double also has the ω-Rothberger property. -/
theorem omegaRothberger [SecondCountableTopology X] :
    CoverGames.Wins .omega .one .sequence (PuncturedDouble p) :=
  omegaRothberger_of_countable_compl (finite_singleton (core p)) fun _ h hu ↦
    countable_compl h (hu rfl)

variable [T2Space X]

private theorem core_test {A : Set (PuncturedDouble p)}
    (h : ∀ K : Set (PuncturedDouble p), IsCompact K → T2Space K →
      IsClosed ((Subtype.val : K → PuncturedDouble p) ⁻¹' A))
    {y : PuncturedDouble p} (hy : y ∉ A) {x : X}
    (hl : Tendsto (core : X → PuncturedDouble p) (𝓝[≠] x) (𝓝 y))
    [FirstCountableTopology X] :
    core ⁻¹' Aᶜ ∈ 𝓝[≠] x := by
  by_contra hc
  have hb : ∃ᶠ z in 𝓝[≠] x, core z ∈ A := hc
  have hp : ∀ᶠ z in 𝓝[≠] x, z ≠ p := by
    by_cases e : x = p
    · subst x
      exact self_mem_nhdsWithin
    exact mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds e)
  obtain ⟨u, hu, ha⟩ := exists_seq_forall_of_frequently
    (hb.and_eventually (hp.and self_mem_nhdsWithin))
  rw [← Nat.cofinite_eq_atTop] at hu
  have hs : ∀ i, core (u i) ≠ y → ∃ U, IsOpen U ∧ core (u i) ∈ U ∧
      ((core (p := p) ∘ u) ⁻¹' U).Finite := by
    intro i _
    obtain ⟨U, V, ho, hv, hi, hx, hd⟩ := t2_separation (show u i ≠ x from (ha i).2.2)
    refine ⟨core '' (U \ {p}), isOpen_core (ho.sdiff isClosed_singleton) (fun h ↦ h.2 rfl),
      ⟨u i, ⟨hi, (ha i).2.1⟩, rfl⟩, ?_⟩
    have hV : (u ⁻¹' V)ᶜ.Finite := hu (mem_nhdsWithin_of_mem_nhds (hv.mem_nhds hx))
    refine hV.subset ?_
    rintro n ⟨z, hz, he⟩ hn
    exact disjoint_left.mp hd hz.1 (core.inj he ▸ hn)
  obtain ⟨i, hi⟩ := (eventually_of_compactHausdorff_tests h hy (hl.comp hu) hs).exists
  exact hi (ha i).1

/-- The double of a first countable Hausdorff space is a k₃-space. -/
theorem kThree [FirstCountableTopology X] : CompactTests.KThree (PuncturedDouble p) := by
  constructor
  intro A h
  apply isOpen_compl_iff.mp
  rw [isOpen_iff]
  refine ⟨?_, fun x hx ↦ core_test h hx (tendsto_core x), ?_⟩
  · apply isOpen_iff_mem_nhds.mpr
    intro x hx
    rw [← pure_sup_nhdsNE x, mem_sup]
    exact ⟨hx,
      core_test h hx (continuous_core.continuousAt.mono_left nhdsWithin_le_nhds)⟩
  · intro hx
    apply eventually_of_compactHausdorff_tests h hx tendsto_tip
    intro i _
    refine ⟨core '' {p}ᶜ ∪ tip '' {i}, isOpen_union isClosed_singleton.isOpen_compl
      (fun z _ ↦ ?_) (fun hn ↦ (hn rfl).elim), Or.inr ⟨i, rfl, rfl⟩, ?_⟩
    · by_cases he : z = p
      · rw [he]
        exact self_mem_nhdsWithin
      exact mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds he)
    · refine (finite_singleton i).subset ?_
      rintro j (⟨_, _, h'⟩ | ⟨k, hk, he⟩)
      · cases h'
      exact (tip.inj he).symm.trans hk

end PuncturedDouble

end TopologyByExample
