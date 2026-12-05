import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_1.I1_1_16
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.12. For every topological space, the Lindelöf number is at most the network
weight. Both invariants are the glossary's cardinal functions (3.8.D.lindelof-number and
3.1.D.network-weight), and no regularity is assumed. -/
theorem lindelofNumber_le_networkWeight (X : Type u) [TopologicalSpace X] :
    lindelofNumber X ≤ networkWeight X := by
  -- Fix a network `𝒩` of cardinality `nw(X)`. Given an open cover `𝒰`, keep only the members of
  -- `𝒩` lying inside some member of `𝒰`; these still cover `X`, and each one is assigned a
  -- member of `𝒰` containing it. The assigned family has at most `|𝒩|` members.
  obtain ⟨𝒩, hN, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  rw [← hcard]
  unfold lindelofNumber
  refine csInf_le' ?_
  intro 𝒰 h𝒰
  classical
  let 𝒩' : Set (Set X) := {N | N ∈ 𝒩 ∧ ∃ U ∈ 𝒰, N ⊆ U}
  let f : Set X → Set X := fun N => if h : ∃ U ∈ 𝒰, N ⊆ U then h.choose else ∅
  have hf : ∀ N : Set X, (∃ U ∈ 𝒰, N ⊆ U) → f N ∈ 𝒰 ∧ N ⊆ f N := by
    intro N hN'
    simp only [f, hN', ↓reduceDIte]
    exact hN'.choose_spec
  refine ⟨f '' 𝒩', ⟨?_, ?_⟩, ?_, ?_⟩
  · -- the assigned sets cover `X`
    show ⋃₀ (f '' 𝒩') = univ
    rw [Set.eq_univ_iff_forall]
    intro x
    have hcov : ⋃₀ 𝒰 = univ := h𝒰.1
    obtain ⟨U, hUc, hxU⟩ := Set.mem_sUnion.1 (Set.eq_univ_iff_forall.1 hcov x)
    obtain ⟨M, hM, hxM, hMU⟩ := hN x U ⟨h𝒰.2 U hUc, hxU⟩
    have hM' : M ∈ 𝒩' := ⟨hM, U, hUc, hMU⟩
    exact Set.mem_sUnion.2 ⟨f M, Set.mem_image_of_mem f hM', (hf M ⟨U, hUc, hMU⟩).2 hxM⟩
  · -- every assigned set is open
    rintro V ⟨N, hN', rfl⟩
    exact h𝒰.2 _ (hf N hN'.2).1
  · -- each assigned set lies inside a member of `𝒰`
    rintro V ⟨N, hN', rfl⟩
    exact ⟨f N, (hf N hN'.2).1, subset_rfl⟩
  · -- the cardinality bound
    calc Cardinal.mk (f '' 𝒩') ≤ Cardinal.mk 𝒩' := Cardinal.mk_image_le
      _ ≤ Cardinal.mk 𝒩 := Cardinal.mk_le_mk_of_subset (fun N hN' => hN'.1)

end Engelking
