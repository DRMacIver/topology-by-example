import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Private helper (Engelking 5.4.D.point-regular-cardinality, first step). In a point-regular base, the members
containing a fixed point `d` form a countable family. Sketch: if that family is infinite, pick a sequence `C n`
of distinct members containing `d`. Every member `U` containing `d` contains some `C n`, because only finitely
many members containing `d` fail to lie in `U`. Every member containing `d` that fails to lie in some `C n`
belongs to a finite family, and any member lying in every `C n` equals some `C m`. -/
private theorem countable_mem_of_isPointRegularBase {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (h : IsPointRegularBase 𝓑) (d : X) : {A ∈ 𝓑 | d ∈ A}.Countable := by
  set S : Set (Set X) := {A ∈ 𝓑 | d ∈ A} with hS
  by_cases hfin : S.Finite
  · exact hfin.countable
  have hinf : S.Infinite := hfin
  have : Infinite S := hinf.to_subtype
  let f : ℕ ↪ S := Infinite.natEmbedding S
  let C : ℕ → Set X := fun n => (f n : Set X)
  have hCS : ∀ n, C n ∈ S := fun n => (f n).2
  have hCinj : Function.Injective C := fun a b hab => f.injective (Subtype.ext hab)
  -- every member containing `d` includes some `C n`
  have step1 : ∀ U ∈ S, ∃ n, C n ⊆ U := by
    intro U hU
    have hUb : U ∈ 𝓑 := hU.1
    have hUd : d ∈ U := hU.2
    have hnb : IsNbhd d U := ⟨h.1.1 U hUb, hUd⟩
    have hpre := Set.Finite.preimage hCinj.injOn (h.2 d U hnb)
    have hex : ∃ n, C n ∉ {A ∈ 𝓑 | d ∈ A ∧ (A ∩ Uᶜ).Nonempty} := by
      by_contra hc
      push Not at hc
      have huniv : C ⁻¹' {A ∈ 𝓑 | d ∈ A ∧ (A ∩ Uᶜ).Nonempty} = Set.univ := Set.eq_univ_of_forall hc
      rw [huniv] at hpre
      exact Set.infinite_univ hpre
    obtain ⟨n, hn⟩ := hex
    refine ⟨n, fun x hx => ?_⟩
    by_contra hxU
    apply hn
    exact ⟨(hCS n).1, (hCS n).2, ⟨x, hx, hxU⟩⟩
  -- for each `n`, only finitely many members containing `d` fail to lie in `C n`
  have hG : ∀ n, {B ∈ S | ¬ B ⊆ C n}.Finite := by
    intro n
    have hnb : IsNbhd d (C n) := ⟨h.1.1 (C n) (hCS n).1, (hCS n).2⟩
    refine (h.2 d (C n) hnb).subset ?_
    rintro B ⟨⟨hBb, hBd⟩, hnot⟩
    obtain ⟨x, hxB, hxC⟩ := Set.not_subset.1 hnot
    exact ⟨hBb, hBd, ⟨x, hxB, hxC⟩⟩
  have hsub : S ⊆ (⋃ n, {B ∈ S | ¬ B ⊆ C n}) ∪ Set.range C := by
    intro B hB
    by_cases hall : ∀ n, B ⊆ C n
    · obtain ⟨m, hm⟩ := step1 B hB
      exact Or.inr ⟨m, Set.Subset.antisymm hm (hall m)⟩
    · push Not at hall
      obtain ⟨n, hn⟩ := hall
      exact Or.inl (Set.mem_iUnion.2 ⟨n, ⟨hB, hn⟩⟩)
  exact Set.Countable.mono hsub
    (((Set.countable_iUnion fun n => (hG n).countable)).union (Set.countable_range C))

/-- Engelking 5.4.D.point-regular-cardinality. A point-regular base `𝓑` of a space `X` has cardinality at most
`ℵ₀ · d(X)`, where `d(X)` is the density of `X`.

Erratum (see DECISIONS D3): the book's claim is false for the empty space. There `𝓑 = {∅}` is a point-regular base
with one member, while `ℵ₀ · d(∅) = 0`. The statement is therefore restricted to nonempty `X`. -/
theorem card_isPointRegularBase_le_aleph0_mul_density {X : Type u} [TopologicalSpace X] [Nonempty X]
    {𝓑 : Set (Set X)} (h : IsPointRegularBase 𝓑) :
    Cardinal.mk 𝓑 ≤ Cardinal.aleph0 * density X := by
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_eq_density (X := X)
  -- every member lies in the piece indexed by a point of the dense set `D`
  have hcov : 𝓑 ⊆ ⋃ d ∈ D, {A ∈ 𝓑 | A = ∅ ∨ d ∈ A} := by
    intro A hA
    by_cases hAe : A = ∅
    · obtain ⟨d, hdD⟩ := hD.nonempty
      exact Set.mem_iUnion₂.2 ⟨d, hdD, ⟨hA, Or.inl hAe⟩⟩
    · have hne : A.Nonempty := Set.ne_empty_iff_nonempty.1 hAe
      obtain ⟨d, hdA, hdD⟩ := hD.inter_open_nonempty A (h.1.1 A hA) hne
      exact Set.mem_iUnion₂.2 ⟨d, hdD, ⟨hA, Or.inr hdA⟩⟩
  have hT : ∀ d : X, {A ∈ 𝓑 | A = ∅ ∨ d ∈ A}.Countable := by
    intro d
    have hsub : {A ∈ 𝓑 | A = ∅ ∨ d ∈ A} ⊆ insert ∅ {A ∈ 𝓑 | d ∈ A} := by
      rintro A ⟨hA, hAe | hAd⟩
      · exact Set.mem_insert_iff.2 (Or.inl hAe)
      · exact Set.mem_insert_iff.2 (Or.inr ⟨hA, hAd⟩)
    exact Set.Countable.mono hsub ((countable_mem_of_isPointRegularBase h d).insert ∅)
  calc Cardinal.mk 𝓑 ≤ Cardinal.mk (⋃ d ∈ D, {A ∈ 𝓑 | A = ∅ ∨ d ∈ A}) := Cardinal.mk_le_mk_of_subset hcov
    _ ≤ Cardinal.mk D * ⨆ d : D, Cardinal.mk {A ∈ 𝓑 | A = ∅ ∨ (d : X) ∈ A} := Cardinal.mk_biUnion_le _ _
    _ ≤ Cardinal.mk D * Cardinal.aleph0 :=
        mul_le_mul_of_nonneg_left (ciSup_le' fun d => Cardinal.mk_le_aleph0_iff.2 (hT d.1).to_subtype) zero_le
    _ = Cardinal.aleph0 * density X := by rw [hDcard, mul_comm]

end Engelking
