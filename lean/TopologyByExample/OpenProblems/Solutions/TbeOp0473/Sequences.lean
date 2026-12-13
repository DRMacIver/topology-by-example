/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0473.Tight
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Sequences on countable sets of rows

Restriction to a countable set reduces the neighborhood basis to countably many
possible degree and test constraints. Countable tightness then yields the Fréchet
property. The same basis lets us interleave tails of convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

open Filter

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

private theorem countable_weights (hc : CountableColumns c) (δ : Ω) :
    (range (fun β ↦ fun α : Iio δ ↦ weight c α β)).Countable := by
  refine (((OmegaOne.countable_Iio δ).image (fun β ↦ fun α : Iio δ ↦ weight c α β)).union
    ((hc δ).image (fun u (α : Iio δ) ↦ (u α).val))).mono ?_
  rintro _ ⟨β, rfl⟩
  rcases lt_or_ge β δ with hb | hb
  · exact Or.inl ⟨β, hb, rfl⟩
  refine Or.inr ⟨_, ⟨β, rfl⟩, ?_⟩
  exact funext fun α ↦ (ite_eq_left (α.property.trans_le hb)).symm

/-- Every countable set admits a countable relative neighborhood basis, even when
the point is outside the set. -/
theorem countable_neighborhoods (d : Ω → ℕ) (hc : CountableColumns c) :
    letI := (kernelBasis d c).topology
    ∀ x : Rows, ∀ C : Set Rows, C.Countable → (𝓝[C] x).IsCountablyGenerated := by
  let := (kernelBasis d c).topology
  intro x C hC
  let A : Set Ω := ⋃ y ∈ C, ((y - x).support : Set Ω)
  have hA : A.Countable := hC.biUnion fun y _ ↦ (y - x).support.finite_toSet.countable
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hA
  obtain ⟨δ, hδ⟩ := exists_gt γ
  let col := fun β ↦ fun α : Iio δ ↦ weight c α β
  classical
  let : Countable (range col) := (countable_weights hc δ).to_subtype
  let q : Ω → range col := fun β ↦ ⟨_, mem_range_self (f := col) β⟩
  let r : range col → Ω := fun u ↦ u.property.choose
  have hr (β : Ω) : col (r (q β)) = col β := (q β).property.choose_spec
  let V : ℕ × Finset (range col) → Set Rows := fun p ↦
    ((fun z ↦ x + z) '' (rowKernel d c p.1 (p.2.image r) : Set Rows)) ∩ C
  have basis : (𝓝[C] x).HasBasis (fun _ ↦ True) V := by
    refine (((kernelBasis d c).nhds_hasBasis x).inf_principal C).to_hasBasis ?_ ?_
    · rintro _ ⟨n, F, rfl⟩
      refine ⟨(n, F.image q), trivial, ?_⟩
      rintro _ ⟨⟨z, hz, rfl⟩, hy⟩
      refine ⟨⟨z, ⟨hz.1, ?_⟩, rfl⟩, hy⟩
      intro β hβ α
      by_cases hα : α ∈ z.support
      · have ha : α < δ := by
          apply lt_of_le_of_lt _ hδ
          apply hγ
          exact mem_biUnion hy (by simpa only [add_sub_cancel_left, Finset.mem_coe] using hα)
        have e : weight c α (r (q β)) = weight c α β := congrFun (hr β) ⟨α, ha⟩
        rw [← e]
        exact hz.2 _ (Finset.mem_image_of_mem r (Finset.mem_image_of_mem q hβ)) α
      rw [Finsupp.notMem_support_iff.mp hα, map_zero]
    · exact fun p _ ↦ ⟨_, ⟨p.1, p.2.image r, rfl⟩, Subset.rfl⟩
  exact basis.isCountablyGenerated

/-- Countable tightness suffices here because every countable witness has countably
generated trace of the neighborhood filter. -/
theorem frechet_kernel (hp : RowConstant d c) (hc : CountableColumns c) :
    @FrechetUrysohnSpace Rows (kernelBasis d c).topology := by
  let := (kernelBasis d c).topology
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨C, hC, hcnt, hcl⟩ := (countablyTight_kernel hp).out A x hx
  have := countable_neighborhoods d hc x C hcnt
  have := mem_closure_iff_nhdsWithin_neBot.mp hcl
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[C] x)
  obtain ⟨N, hN⟩ := tendsto_atTop'.mp hu C self_mem_nhdsWithin
  exact ⟨fun n ↦ u (n + N), fun n ↦ hC (hN _ (Nat.le_add_left N n)),
    (hu.mono_right nhdsWithin_le_nhds).comp (tendsto_add_atTop_nat N)⟩

/-- A decreasing countable basis permits the tails of countably many sequences to
be interleaved into a single convergent sequence. -/
theorem alpha1_of_countable_neighborhoods {X : Type} [TopologicalSpace X]
    (hc : ∀ x : X, ∀ C : Set X, C.Countable → (𝓝[C] x).IsCountablyGenerated) :
    RecentProgress2.IsAlpha1Space X := by
  intro x s hs
  let C := ⋃ n, range (s n)
  have := hc x C (countable_iUnion fun n ↦ countable_range _)
  have hsc (n) : Tendsto (s n) atTop (𝓝[C] x) :=
    tendsto_nhdsWithin_iff.mpr ⟨hs n, Eventually.of_forall fun k ↦
      mem_iUnion.mpr ⟨n, mem_range_self k⟩⟩
  obtain ⟨V, hV⟩ := (𝓝[C] x).exists_antitone_basis
  choose N hN using fun n ↦ tendsto_atTop'.mp (hsc n) (V n) (hV.mem n)
  let u : ℕ × ℕ → X := fun p ↦ s p.1 (p.2 + N p.1)
  let e := Nat.pairEquiv
  refine ⟨u ∘ e.symm, ?_, ?_⟩
  · refine Tendsto.mono_right (y := 𝓝[C] x) ?_ nhdsWithin_le_nhds
    intro U hU
    obtain ⟨m, -, hm⟩ := hV.toHasBasis.mem_iff.mp hU
    choose M hM using fun n ↦ tendsto_atTop'.mp (hsc n) U hU
    have hbad : {p : ℕ × ℕ | u p ∉ U}.Finite := by
      refine ((finite_Iio m).biUnion fun n _ ↦
        (finite_Iio (M n)).image (fun k ↦ (n, k))).subset ?_
      rintro ⟨n, k⟩ hnk
      have hn : n < m := lt_of_not_ge fun he ↦
        hnk (hm (hV.antitone he (hN n _ (Nat.le_add_left _ _))))
      have hk : k < M n := lt_of_not_ge fun he ↦
        hnk (hM n _ (he.trans (Nat.le_add_right _ _)))
      exact mem_biUnion (x := n) hn ⟨k, hk, rfl⟩
    change ∀ᶠ k in atTop, u (e.symm k) ∈ U
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
    exact hbad.preimage e.symm.injective.injOn
  · intro n
    refine ⟨N n, fun k hk ↦ ⟨e (n, k - N n), ?_⟩⟩
    simp only [Function.comp_apply, Equiv.symm_apply_apply, u, Nat.sub_add_cancel hk]

end TopologyByExample.OpenProblems.Solutions.TbeOp0473
