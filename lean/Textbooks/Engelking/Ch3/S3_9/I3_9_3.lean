import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.3 helper. Let `K` be a compactification of `X` whose remainder is the complement of an
intersection `⋂ G n` of open sets of `K.Y`, so `c(X) = ⋂ G n`. Given a sequence `U n` of dense open subsets of `X`,
the intersection `⋂ U n` is dense in `X`. The idea: lift each `U n` to an open `V n ⊆ K.Y` with `c⁻¹(V n) = U n`,
show `V n` is dense in `K.Y`, intersect with the dense open `G n`, and apply the Baire property of the compact
space `K.Y`. -/
private lemma dense_iInter_of_compactification {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (G : ℕ → Set K.Y) (hG : ∀ n, IsOpen (G n)) (hrange : Set.range K.c = ⋂ n, G n)
    (U : ℕ → Set X) (hUo : ∀ n, IsOpen (U n)) (hUd : ∀ n, Dense (U n)) :
    Dense (⋂ n, U n) := by
  -- open sets of `K.Y` whose traces on `c(X)` are the sets `U n`
  have hV : ∀ n, ∃ V : Set K.Y, IsOpen V ∧ K.c ⁻¹' V = U n := fun n =>
    K.isEmbedding.isInducing.isOpen_iff.1 (hUo n)
  choose V hVo hVpre using hV
  -- each `V n` is dense in `K.Y`, because `c(X)` is dense and `U n` is dense in `X`
  have hVd : ∀ n, Dense (V n) := by
    intro n
    rw [dense_iff_inter_open]
    intro W hW hWne
    obtain ⟨x, hx⟩ := K.dense.exists_mem_open hW hWne
    obtain ⟨y, hyU, hyO⟩ := (hUd n).exists_mem_open (hW.preimage K.isEmbedding.continuous) ⟨x, hx⟩
    have hyV : y ∈ K.c ⁻¹' V n := by
      rw [hVpre n]
      exact hyU
    exact ⟨K.c y, hyO, hyV⟩
  -- each `G n` is dense, since it contains the dense set `c(X)`
  have hGd : ∀ n, Dense (G n) := fun n =>
    Dense.mono (show Set.range K.c ⊆ G n by rw [hrange]; exact iInter_subset _ n)
      (show Dense (Set.range K.c) from K.dense)
  -- the sets `V n ∩ G n` are open and dense; `K.Y` is a Baire space since it is compact Hausdorff
  have hBaire : Dense (⋂ n, V n ∩ G n) :=
    dense_iInter_of_isOpen_nat (fun n => (hVo n).inter (hG n))
      (fun n => (hVd n).inter_of_isOpen_left (hGd n) (hVo n))
  rw [dense_iff_inter_open]
  intro O hO hOne
  obtain ⟨x, hx⟩ := hOne
  obtain ⟨W, hWo, hWpre⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hO
  have hxW : K.c x ∈ W := by
    have hxW' : x ∈ K.c ⁻¹' W := by
      rw [hWpre]
      exact hx
    exact hxW'
  obtain ⟨y, hyD, hyW⟩ := hBaire.exists_mem_open hWo ⟨K.c x, hxW⟩
  -- `y` lies in every `G n`, hence in `c(X)`
  have hyR : y ∈ Set.range K.c := by
    rw [hrange]
    exact mem_iInter.2 fun n => (mem_iInter.1 hyD n).2
  obtain ⟨z, rfl⟩ := hyR
  refine ⟨z, ?_, ?_⟩
  · have hzO : z ∈ K.c ⁻¹' W := hyW
    rw [hWpre] at hzO
    exact hzO
  · refine mem_iInter.2 fun n => ?_
    rw [← hVpre n]
    exact (mem_iInter.1 hyD n).1

/-- Engelking 3.9.3 (Baire category theorem for Čech-complete spaces). In a Čech-complete space, the union of
a sequence of nowhere dense sets is co-dense, i.e. its complement is dense. -/
theorem cechComplete_coDense_iUnion_nowhereDense {X : Type u} [TopologicalSpace X] (hX : IsCechComplete X)
    (A : ℕ → Set X) (hA : ∀ n, NowhereDense (A n)) :
    CoDense (⋃ n, A n) := by
  obtain ⟨hT, hF⟩ := hX
  -- the remainder of `βX` is `F_σ`: `(range c)ᶜ = ⋃ F n`, so `range c = ⋂ (F n)ᶜ`
  obtain ⟨F, hFc, hFeq⟩ := hF (betaCompactification X hT)
  have hrange : Set.range (betaCompactification X hT).c = ⋂ n, (F n)ᶜ := by
    rw [← compl_iUnion, ← hFeq]
    exact (compl_compl _).symm
  have hG : ∀ n, IsOpen ((F n)ᶜ) := fun n => (hFc n).isOpen_compl
  -- the complements of the closures of `A n` are open and dense
  have hUo : ∀ n, IsOpen ((closure (A n))ᶜ) := fun n => isClosed_closure.isOpen_compl
  have hUd : ∀ n, Dense ((closure (A n))ᶜ) := fun n => coDense_iff_dense_compl.1 (hA n)
  have hBD := dense_iInter_of_compactification (betaCompactification X hT) (fun n => (F n)ᶜ) hG hrange
    (fun n => (closure (A n))ᶜ) hUo hUd
  refine coDense_iff_dense_compl.2 ?_
  have hsub : (⋂ n, (closure (A n))ᶜ) ⊆ (⋃ n, A n)ᶜ := by
    intro x hx
    rw [mem_compl_iff, mem_iUnion]
    rintro ⟨n, hn⟩
    exact (mem_iInter.1 hx n) (subset_closure hn)
  exact Dense.mono hsub hBD

end Engelking
