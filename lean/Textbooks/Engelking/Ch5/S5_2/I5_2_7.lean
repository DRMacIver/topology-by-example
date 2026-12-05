import Engelking.Glossary.Ch5
import Engelking.Ch3.S3_1.I3_1_16
import Engelking.Ch5.S5_2.I5_2_3
open Set Topology
namespace Engelking

universe u

/-- Finite unions of a countable open family, indexed by finite sets, cover a closed set `C` disjoint
from a closed set `D`, with closure missing `D`. This is the compactness step of the book's proof:
the closed set `C` is compact, so finitely many basic sets whose closures miss `D` cover it. -/
private lemma exists_finset_of_compact {Y : Type u} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (W : ℕ → Set Y) (hWo : ∀ i, IsOpen (W i))
    (hWb : ∀ O : Set Y, IsOpen O → ∀ y ∈ O, ∃ i, y ∈ W i ∧ W i ⊆ O)
    {C D : Set Y} (hC : IsClosed C) (hD : IsClosed D) (hCD : ∀ y ∈ C, y ∉ D) :
    ∃ S : Finset ℕ, C ⊆ ⋃ i ∈ S, W i ∧ ∀ z ∈ D, z ∉ closure (⋃ i ∈ S, W i) := by
  -- basic sets whose closure misses `D` cover `C`, by regularity of the compact Hausdorff space
  have hcov : C ⊆ ⋃ i : {i : ℕ // ∀ z ∈ D, z ∉ closure (W i)}, W i.1 := by
    intro y hy
    have hDc : Dᶜ ∈ 𝓝 y := (isOpen_compl_iff.2 hD).mem_nhds (hCD y hy)
    obtain ⟨t, ht, htc, htD⟩ := exists_mem_nhds_isClosed_subset hDc
    obtain ⟨i, hyi, hsub⟩ := hWb (interior t) isOpen_interior y (mem_interior_iff_mem_nhds.2 ht)
    refine mem_iUnion.2 ⟨⟨i, fun z hz hcl => ?_⟩, hyi⟩
    exact htD (closure_minimal (hsub.trans interior_subset) htc hcl) hz
  obtain ⟨t, ht⟩ := hC.isCompact.elim_finite_subcover
    (fun i : {i : ℕ // ∀ z ∈ D, z ∉ closure (W i)} => W i.1) (fun i => hWo i.1) hcov
  refine ⟨t.image Subtype.val, fun y hy => ?_, fun z hz hcl => ?_⟩
  · obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (ht hy)
    exact mem_iUnion₂.2 ⟨i.1, Finset.mem_image_of_mem _ hi, hyi⟩
  · have hsub : closure (⋃ i ∈ t.image Subtype.val, W i) ⊆
        ⋃ i ∈ t.image Subtype.val, closure (W i) :=
      closure_minimal (iUnion₂_mono fun i _ => subset_closure)
        (isClosed_biUnion_finset fun i _ => isClosed_closure)
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 (hsub hcl)
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.1 hi
    exact a.2 z hz hzi

/-- Engelking 5.2.7. The Cartesian product of a countably paracompact normal space and a compact
second-countable space is normal. Both factors live in `Type u`, as the glossary's notions require. -/
theorem isNormalSpace_prod_of_isCountablyParacompact_isCompact {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsNormalSpace X) (hXp : IsCountablyParacompact X)
    (hY : IsCompactSpace Y) (hY2 : Engelking.SecondCountable Y) :
    IsNormalSpace (X × Y) := by
  have hY' : T2Space Y ∧ CompactSpace Y := hY
  have : T2Space Y := hY'.1
  have : CompactSpace Y := hY'.2
  have : SecondCountableTopology Y := Engelking.secondCountable_iff.1 hY2
  have : T1Space X := hX.1
  -- a countable base `W` of `Y`, and a surjection `g` from `ℕ` onto the finite subsets of `ℕ`
  obtain ⟨W, hWb⟩ := TopologicalSpace.exists_seq_basis Y
  have hWo : ∀ i, IsOpen (W i) := fun i => hWb.isOpen (mem_range_self i)
  have hWbase : ∀ O : Set Y, IsOpen O → ∀ y ∈ O, ∃ i, y ∈ W i ∧ W i ⊆ O := by
    intro O hO y hy
    obtain ⟨v, ⟨i, rfl⟩, hyv, hvO⟩ := hWb.exists_subset_of_mem_open hy hO
    exact ⟨i, hyv, hvO⟩
  obtain ⟨g, hg⟩ := exists_surjective_nat (Finset ℕ)
  have hWSo : ∀ S : Finset ℕ, IsOpen (⋃ i ∈ S, W i) :=
    fun S => isOpen_iUnion fun i => isOpen_iUnion fun _ => hWo i
  unfold IsNormalSpace
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  -- the open sets `U_S` of the book, formula (2)
  obtain ⟨Ufam, hUfam⟩ : ∃ F : Finset ℕ → Set X, ∀ S x, x ∈ F S ↔
      ((∀ y, (x, y) ∈ A → y ∈ ⋃ i ∈ S, W i) ∧
        (∀ y, (x, y) ∈ B → y ∉ closure (⋃ i ∈ S, W i))) :=
    ⟨fun S => {x | (∀ y, (x, y) ∈ A → y ∈ ⋃ i ∈ S, W i) ∧
        (∀ y, (x, y) ∈ B → y ∉ closure (⋃ i ∈ S, W i))}, fun _ _ => Iff.rfl⟩
  have hUopen : ∀ S, IsOpen (Ufam S) := by
    intro S
    refine isClosed_compl_iff.1 ?_
    have hEq : (Ufam S)ᶜ = Prod.fst '' (A ∩ Prod.snd ⁻¹' (⋃ i ∈ S, W i)ᶜ) ∪
        Prod.fst '' (B ∩ Prod.snd ⁻¹' closure (⋃ i ∈ S, W i)) := by
      ext x
      rw [mem_compl_iff, hUfam, mem_union, mem_image, mem_image]
      constructor
      · intro h
        by_cases h1 : ∀ y, (x, y) ∈ A → y ∈ ⋃ i ∈ S, W i
        · have h2 : ¬ ∀ y, (x, y) ∈ B → y ∉ closure (⋃ i ∈ S, W i) := fun h2 => h ⟨h1, h2⟩
          push Not at h2
          obtain ⟨y, hyB, hycl⟩ := h2
          exact Or.inr ⟨(x, y), ⟨hyB, hycl⟩, rfl⟩
        · push Not at h1
          obtain ⟨y, hyA, hyW⟩ := h1
          exact Or.inl ⟨(x, y), ⟨hyA, hyW⟩, rfl⟩
      · rintro (⟨⟨x', y⟩, ⟨hA', hW⟩, rfl⟩ | ⟨⟨x', y⟩, ⟨hB', hcl⟩, rfl⟩) ⟨h1, h2⟩
        · exact hW (h1 y hA')
        · exact h2 y hB' hcl
    rw [hEq]
    exact (isClosedMap_fst_of_compactSpace _
        (hA.inter (IsClosed.preimage continuous_snd (hWSo S).isClosed_compl))).union
      (isClosedMap_fst_of_compactSpace _
        (hB.inter (isClosed_closure.preimage continuous_snd)))
  -- the sets `U_S` cover `X`, by compactness of `Y`
  have hcover : ∀ x : X, ∃ S : Finset ℕ, x ∈ Ufam S := by
    intro x
    have hCc : IsClosed (Prod.mk x ⁻¹' A) :=
      hA.preimage (by fun_prop : Continuous fun y : Y => (x, y))
    have hDc : IsClosed (Prod.mk x ⁻¹' B) :=
      hB.preimage (by fun_prop : Continuous fun y : Y => (x, y))
    have hCD : ∀ y ∈ Prod.mk x ⁻¹' A, y ∉ Prod.mk x ⁻¹' B := by
      intro y hyA hyB
      have h3 : (x, y) ∈ A ∩ B := ⟨hyA, hyB⟩
      rw [hAB] at h3
      simp at h3
    obtain ⟨S, hS1, hS2⟩ := exists_finset_of_compact W hWo hWbase hCc hDc hCD
    exact ⟨S, (hUfam S x).2 ⟨fun y hy => hS1 hy, fun y hy => hS2 y hy⟩⟩
  have hcov : IsOpenCover (fun n => Ufam (g n)) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun n => hUopen (g n)⟩
    obtain ⟨S, hS⟩ := hcover x
    obtain ⟨n, hn⟩ := hg S
    exact ⟨n, hn ▸ hS⟩
  -- a locally finite open refinement with closures inside `U_S`, from 5.2.3
  obtain ⟨V, hVcov, hVlf, hVcl⟩ :=
    (isNormalSpace_and_isCountablyParacompact_iff_locallyFinite_closure_subset X).1 ⟨hX, hXp⟩
      (fun n => Ufam (g n)) hcov
  have hVlf' : LocallyFinite V := locallyFiniteFamily_iff.1 hVlf
  -- the open set `U`
  have hUo : IsOpen (⋃ n, V n ×ˢ (⋃ i ∈ g n, W i)) :=
    isOpen_iUnion fun n => (hVcov.2 n).prod (hWSo (g n))
  have hAsub : A ⊆ ⋃ n, V n ×ˢ (⋃ i ∈ g n, W i) := by
    rintro ⟨x, y⟩ hxy
    obtain ⟨n, hn⟩ := isCover_iff_forall_exists.1 hVcov.1 x
    have hxU : x ∈ Ufam (g n) := hVcl n (subset_closure hn)
    have hyW : y ∈ ⋃ i ∈ g n, W i := (((hUfam (g n) x).1 hxU).1 y hxy)
    exact mem_iUnion.2 ⟨n, mk_mem_prod hn hyW⟩
  -- local finiteness of the products, and the closure of their union
  have hlf : LocallyFinite (fun n => V n ×ˢ (⋃ i ∈ g n, W i)) := by
    intro p
    obtain ⟨t, ht, hfin⟩ := hVlf' p.1
    refine ⟨t ×ˢ univ, prod_mem_nhds ht Filter.univ_mem, hfin.subset ?_⟩
    intro n hn
    obtain ⟨q, hq⟩ := hn
    exact ⟨q.1, hq.1.1, hq.2.1⟩
  have hcl : closure (⋃ n, V n ×ˢ (⋃ i ∈ g n, W i)) ⊆
      ⋃ n, closure (V n) ×ˢ closure (⋃ i ∈ g n, W i) := by
    rw [hlf.closure_iUnion]
    exact iUnion_mono fun n => closure_prod_eq.subset
  -- the open set `V = (closure U)ᶜ`
  refine ⟨⋃ n, V n ×ˢ (⋃ i ∈ g n, W i), (closure (⋃ n, V n ×ˢ (⋃ i ∈ g n, W i)))ᶜ, hUo,
    isClosed_closure.isOpen_compl, hAsub, ?_, ?_⟩
  · intro p hp hpcl
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hcl hpcl)
    have hxU : p.1 ∈ Ufam (g n) := hVcl n hn.1
    exact ((hUfam (g n) p.1).1 hxU).2 p.2 hp hn.2
  · exact Set.eq_empty_iff_forall_notMem.2 fun p hp => hp.2 (subset_closure hp.1)

end Engelking
