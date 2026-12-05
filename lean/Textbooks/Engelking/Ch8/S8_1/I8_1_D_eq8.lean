import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.eq8. Let `G` be a topological group and `B` a base at the identity `e`.
For every `H ∈ B` there is `H₁ ∈ B` such that the star of the set `x H₁` with respect to the
cover `C_l(H₁)` is contained in `x H`, for every `x ∈ G`. -/
theorem exists_star_leftCover_subset {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    ∀ H ∈ B, ∃ H₁ ∈ B, ∀ x : G,
      starOfSet (leftCoverOf H₁) (leftCoverOf H₁ x) ⊆ leftCoverOf H x := by
  have : _root_.IsTopologicalGroup G := hG.2
  -- The base at the identity, in Mathlib's language.
  have hbasis : (𝓝 (1 : G)).HasBasis (fun U => U ∈ B) id := (isBaseAt_iff.1 hB).2
  intro H hH
  -- The map `(a, b, c) ↦ a b⁻¹ c` is continuous and sends `(1, 1, 1)` to `1`.
  have hcont : Continuous (fun p : G × G × G => p.1 * p.2.1⁻¹ * p.2.2) := by fun_prop
  have hH1 : H ∈ 𝓝 (1 : G) := ((isBaseAt_iff.1 hB).1 H hH).1.mem_nhds ((isBaseAt_iff.1 hB).1 H hH).2
  have hH1' : H ∈ 𝓝 ((fun p : G × G × G => p.1 * p.2.1⁻¹ * p.2.2) ((1 : G), (1 : G), (1 : G))) := by
    simpa using hH1
  have hmem := hcont.continuousAt.preimage_mem_nhds hH1'
  rw [nhds_prod_eq, nhds_prod_eq, Filter.mem_prod_iff] at hmem
  obtain ⟨s1, hs1, t, ht, hst⟩ := hmem
  rw [Filter.mem_prod_iff] at ht
  obtain ⟨s2, hs2, s3, hs3, hst2⟩ := ht
  obtain ⟨K, hK, hKN⟩ := hbasis.mem_iff.1 (Filter.inter_mem (Filter.inter_mem hs1 hs2) hs3)
  refine ⟨K, hK, fun x => ?_⟩
  -- Key estimate: `K K⁻¹ K ⊆ H`.
  have key : ∀ a ∈ K, ∀ b ∈ K, ∀ c ∈ K, a * b⁻¹ * c ∈ H := by
    intro a ha b hb c hc
    have ha' := hKN ha
    have hb' := hKN hb
    have hc' := hKN hc
    exact hst (show (a, (b, c)) ∈ s1 ×ˢ t from ⟨ha'.1.1, hst2 ⟨hb'.1.2, hc'.2⟩⟩)
  intro y hy
  obtain ⟨s, ⟨z, hzM, hzA⟩, hy2⟩ := mem_starOfSet_iff.1 hy
  obtain ⟨h0, hh0, hx0⟩ : ∃ h0, h0 ∈ K ∧ x * h0 = z := hzM
  obtain ⟨h1, hh1, hs1z⟩ : ∃ h1, h1 ∈ K ∧ s * h1 = z := hzA
  obtain ⟨h, hh, hyh⟩ : ∃ h, h ∈ K ∧ s * h = y := hy2
  have hs : s = x * h0 * h1⁻¹ := eq_mul_inv_of_mul_eq (hs1z.trans hx0.symm)
  refine ⟨h0 * h1⁻¹ * h, key h0 hh0 h1 hh1 h hh, ?_⟩
  rw [← hyh, hs]
  simp [mul_assoc]

end Engelking
