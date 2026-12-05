import Engelking.Glossary.Ch4
import Engelking.Ch2.S2_3.I2_3_24
open Set Topology
namespace Engelking

universe u

/-- A countable product of metrizable spaces is metrizable (the proof of Mathlib's finite-product
instance, which only uses that the index type is countable). -/
private theorem metrizableSpace_pi_of_countable {ι : Type u} [Countable ι] {Y : ι → Type u}
    [∀ i, TopologicalSpace (Y i)] [∀ i, TopologicalSpace.MetrizableSpace (Y i)] :
    TopologicalSpace.MetrizableSpace (∀ i, Y i) := by
  let : ∀ i, UniformSpace (Y i) := fun i => TopologicalSpace.pseudoMetrizableSpaceUniformity (Y i)
  have : ∀ i, Filter.IsCountablyGenerated (uniformity (Y i)) := fun i =>
    TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated (Y i)
  have : TopologicalSpace.PseudoMetrizableSpace (∀ i, Y i) := inferInstance
  infer_instance

/-- Engelking 4.2.4. Let `X s` be nonempty for each index `s`. The Cartesian product of the
family is metrizable if and only if every factor is metrizable and there is a countable set
`S₀` of indices such that every factor outside `S₀` is a one-point space. -/
theorem isMetrizable_pi_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsMetrizable (∀ s, X s) ↔
      ((∀ s, IsMetrizable (X s)) ∧
        ∃ S₀ : Set S, S₀.Countable ∧ ∀ s, s ∉ S₀ → ∃ p : X s, ∀ x : X s, x = p) := by
  classical
  simp only [isMetrizable_iff_metrizableSpace]
  -- A fixed point of the product, used as a base point.
  obtain ⟨q⟩ : Nonempty (∀ s, X s) := ⟨fun s => (hne s).some⟩
  constructor
  · intro hM
    -- Each factor embeds in the product as a coordinate slice through `q`.
    have hXm : ∀ s, TopologicalSpace.MetrizableSpace (X s) := by
      intro s
      have hemb : IsEmbedding (fun a : X s => Function.update q s a) :=
        Function.LeftInverse.isEmbedding (f := fun y : ∀ s, X s => y s)
          (fun a => by simp) (continuous_apply s) (continuous_const.update s continuous_id)
      exact hemb.metrizableSpace
    refine ⟨hXm, ?_⟩
    refine ⟨{s | ∃ a b : X s, a ≠ b}, ?_, ?_⟩
    · by_contra hc
      -- Choose a basis of neighbourhoods of `q` and finitely many coordinates for each member.
      obtain ⟨b, hb⟩ := (𝓝 q).exists_antitone_basis
      have hcov : ∀ n, ∃ (I : Finset S) (v : ∀ a, Set (X a)),
          (∀ a ∈ I, IsOpen (v a) ∧ q a ∈ v a) ∧ (I : Set S).pi v ⊆ b n := by
        intro n
        have hbn : b n ∈ 𝓝 q := hb.toHasBasis.mem_of_mem trivial
        obtain ⟨t, htb, htopen, hqt⟩ := mem_nhds_iff.1 hbn
        obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 htopen q hqt
        exact ⟨I, v, hv, hsub.trans htb⟩
      choose I v hIv hIb using hcov
      have hFc : (⋃ n, (I n : Set S)).Countable :=
        Set.countable_iUnion fun n => (I n).countable_toSet
      obtain ⟨s0, hs0T, hs0F⟩ : ∃ s0, s0 ∈ {s | ∃ a b : X s, a ≠ b} ∧
          s0 ∉ ⋃ n, (I n : Set S) := by
        by_contra hcon
        simp only [not_exists, not_and, not_not] at hcon
        exact hc (Set.Countable.mono hcon hFc)
      obtain ⟨a, a', haa'⟩ := hs0T
      have := hXm s0
      obtain ⟨z, hz⟩ : ∃ z : X s0, z ≠ q s0 := by
        by_cases h : a = q s0
        · exact ⟨a', fun h' => haa' (h.trans h'.symm)⟩
        · exact ⟨a, h⟩
      -- The open set of points whose `s0`-coordinate is not `z`; it contains `q`.
      have hWo : IsOpen ((fun y : ∀ s, X s => y s0) ⁻¹' {z}ᶜ) :=
        (isOpen_compl_singleton).preimage (continuous_apply s0)
      have hqW : q ∈ (fun y : ∀ s, X s => y s0) ⁻¹' {z}ᶜ := hz.symm
      obtain ⟨n, hn⟩ := hb.toHasBasis.mem_iff.1 (hWo.mem_nhds hqW)
      -- The point `q` with `s0`-coordinate changed to `z` lies in `b n`, but not in the set.
      have hmem : Function.update q s0 z ∈ b n := by
        apply hIb n
        rw [Set.mem_pi]
        intro a ha
        have hne : a ≠ s0 := by
          rintro rfl
          exact hs0F (Set.mem_iUnion.2 ⟨n, ha⟩)
        rw [Function.update_of_ne hne]
        exact (hIv n a ha).2
      have := hn.2 hmem
      exact this (by simp)
    · intro s hs
      refine ⟨q s, fun x => ?_⟩
      by_contra hne'
      exact hs ⟨x, q s, hne'⟩
  · rintro ⟨hmet, S₀, hS₀, hsing⟩
    have : Countable S₀ := hS₀.to_subtype
    have : ∀ i : S₀, TopologicalSpace.MetrizableSpace (X i.1) := fun i => hmet i.1
    have hY : TopologicalSpace.MetrizableSpace (∀ i : S₀, X i.1) :=
      metrizableSpace_pi_of_countable
    -- The projection to the coordinates in `S₀` is a homeomorphism-onto-image, with inverse `G`.
    let E : (∀ s, X s) → (∀ s : S₀, X s) := fun x s => x s.1
    let G : (∀ s : S₀, X s) → (∀ s, X s) := fun y s =>
      if h : s ∈ S₀ then y ⟨s, h⟩ else q s
    have hEc : Continuous E := continuous_pi fun s => continuous_apply s.1
    have hGc : Continuous G := by
      refine continuous_pi fun s => ?_
      by_cases h : s ∈ S₀
      · simp only [G, h, ↓reduceDIte]
        exact continuous_apply _
      · simp only [G, h, ↓reduceDIte]
        exact continuous_const
    have hGE : ∀ x : ∀ s, X s, G (E x) = x := by
      intro x
      funext s
      by_cases h : s ∈ S₀
      · simp only [G, E, h, ↓reduceDIte]
      · obtain ⟨p, hp⟩ := hsing s h
        simp only [G, E, h, ↓reduceDIte]
        rw [hp (q s), hp (x s)]
    have hemb : IsEmbedding E := Function.LeftInverse.isEmbedding hGE hGc hEc
    exact hemb.metrizableSpace

end Engelking
