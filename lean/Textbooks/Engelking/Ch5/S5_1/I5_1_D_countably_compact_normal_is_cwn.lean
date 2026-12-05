import Engelking.Glossary.Ch5
import Engelking.Ch2.S2_1.I2_1_14
import Engelking.Ch3.S3_10.I3_10_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.D.countably-compact-normal-is-cwn. Every countably compact normal space is collectionwise normal. -/
theorem isCollectionwiseNormal_of_isCountablyCompactSpace_of_isNormalSpace
    {X : Type u} [TopologicalSpace X] (hcc : IsCountablyCompactSpace X) (hn : IsNormalSpace X) :
    IsCollectionwiseNormal X := by
  classical
  refine ⟨(isNormalSpace_iff.1 hn).1, ?_⟩
  intro S F hF hdisc
  have : T2Space X := (isCountablyCompactSpace_iff.1 hcc).1
  -- The family of non-empty members is locally finite, hence finite by Theorem 3.10.3.
  have hlf : LocallyFiniteFamily (fun t : {s : S // (F s).Nonempty} => F t.1) :=
    locallyFiniteFamily_iff.2
      ((locallyFiniteFamily_iff.1 hdisc.locallyFinite).comp_injective Subtype.val_injective)
  have hiff : IsCountablyCompactSpace X ↔ ∀ (T : Type u) (A : T → Set X),
      LocallyFiniteFamily A → (∀ s, (A s).Nonempty) → Finite T :=
    (tfae_isCountablyCompactSpace (X := X)).out 1 2
  have hTfin : Finite {s : S // (F s).Nonempty} :=
    hiff.1 hcc _ (fun t => F t.1) hlf (fun t => t.2)
  have := hTfin
  -- Index the non-empty members injectively by positive integers, as in Theorem 2.1.14.
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat {s : S // (F s).Nonempty}
  obtain ⟨e, he⟩ : ∃ e : {s : S // (F s).Nonempty} → ℕ+, Function.Injective e :=
    ⟨fun t => ⟨f t + 1, Nat.succ_pos _⟩, fun a b h => hf (by
      have h' : f a + 1 = f b + 1 := congrArg PNat.val h
      omega)⟩
  -- The ℕ+-indexed family `G`: the members of `F` placed at their indices, empty elsewhere.
  obtain ⟨G, hGdef⟩ : ∃ G : ℕ+ → Set X,
      G = Function.extend e (fun t => F t.1) (fun _ => ∅) := ⟨_, rfl⟩
  have hGe : ∀ t, G (e t) = F t.1 := by
    intro t
    rw [hGdef]
    exact he.extend_apply _ _ t
  have hGn : ∀ i, (¬ ∃ t, e t = i) → G i = ∅ := by
    intro i hi
    rw [hGdef]
    exact Function.extend_apply' _ _ _ hi
  have hGcl : ∀ i, IsClosed (G i) := by
    intro i
    by_cases h : ∃ t, e t = i
    · obtain ⟨t, rfl⟩ := h
      rw [hGe]
      exact hF _
    · rw [hGn i h]
      exact isClosed_empty
  have hGdisc : DiscreteFamily G := by
    intro x
    obtain ⟨W, hW, hs⟩ := hdisc x
    refine ⟨W, hW, ?_⟩
    have key : ∀ i, (W ∩ G i).Nonempty → ∃ t, e t = i ∧ (W ∩ F t.1).Nonempty := by
      rintro i ⟨y, hyW, hyG⟩
      by_cases h : ∃ t, e t = i
      · obtain ⟨t, rfl⟩ := h
        rw [hGe] at hyG
        exact ⟨t, rfl, y, hyW, hyG⟩
      · rw [hGn i h] at hyG
        exact absurd hyG (Set.notMem_empty y)
    intro i hi j hj
    obtain ⟨t, rfl, ht⟩ := key i hi
    obtain ⟨t', rfl, ht'⟩ := key j hj
    exact congrArg e (Subtype.ext (hs ht ht'))
  -- Theorem 2.1.14 gives open `U i ⊇ G i` with pairwise disjoint closures.
  obtain ⟨U, hUo, hGU, hUdisj⟩ :=
    exists_open_expansion_closure_disjoint_of_discreteFamily hn G hGcl hGdisc
  have hdisjT : ∀ t t' : {s : S // (F s).Nonempty}, t ≠ t' →
      closure (U (e t)) ∩ closure (U (e t')) = ∅ :=
    fun t t' h => hUdisj _ _ (fun h' => h (he h'))
  -- The required family `V` on `S`: `U (e t)` at a non-empty member `F t`, empty elsewhere.
  obtain ⟨V, hVdef⟩ : ∃ V : S → Set X,
      V = Function.extend (Subtype.val : {s : S // (F s).Nonempty} → S)
        (fun t => U (e t)) (fun _ => ∅) := ⟨_, rfl⟩
  have hVe : ∀ t : {s : S // (F s).Nonempty}, V t.1 = U (e t) := by
    intro t
    rw [hVdef]
    exact Subtype.val_injective.extend_apply _ _ t
  have hVn : ∀ s, ¬ (F s).Nonempty → V s = ∅ := by
    intro s hs
    rw [hVdef]
    exact Function.extend_apply' _ _ _ (by
      rintro ⟨t, rfl⟩
      exact hs t.2)
  have hVo : ∀ s, IsOpen (V s) := by
    intro s
    by_cases hs : (F s).Nonempty
    · have h1 : V s = U (e ⟨s, hs⟩) := hVe ⟨s, hs⟩
      rw [h1]
      exact hUo _
    · rw [hVn s hs]
      exact isOpen_empty
  have hFV : ∀ s, F s ⊆ V s := by
    intro s
    by_cases hs : (F s).Nonempty
    · have h1 : V s = U (e ⟨s, hs⟩) := hVe ⟨s, hs⟩
      have h2 : F s = G (e ⟨s, hs⟩) := (hGe ⟨s, hs⟩).symm
      rw [h1, h2]
      exact hGU _
    · have h3 : F s = ∅ := Set.not_nonempty_iff_eq_empty.1 hs
      rw [h3]
      exact empty_subset _
  -- Discreteness of `V`, using that finitely many closures are pairwise disjoint.
  have hVdisc : DiscreteFamily V := by
    intro x
    by_cases hx : ∃ t : {s : S // (F s).Nonempty}, x ∈ closure (U (e t))
    · obtain ⟨t0, ht0⟩ := hx
      have hcl : IsClosed (⋃ t : {t : {s : S // (F s).Nonempty} // t ≠ t0},
          closure (U (e t.1))) :=
        isClosed_iUnion_of_finite (fun _ => isClosed_closure)
      have hxW : x ∈ (⋃ t : {t : {s : S // (F s).Nonempty} // t ≠ t0},
          closure (U (e t.1)))ᶜ := by
        intro hmem
        obtain ⟨t, hxt⟩ := Set.mem_iUnion.1 hmem
        have hd := hdisjT t0 t.1 (fun h => t.2 h.symm)
        exact (Set.eq_empty_iff_forall_notMem.1 hd) x ⟨ht0, hxt⟩
      have hsub : {s | ((⋃ t : {t : {s : S // (F s).Nonempty} // t ≠ t0},
          closure (U (e t.1)))ᶜ ∩ V s).Nonempty}.Subsingleton := by
        have h1 : ∀ s, ((⋃ t : {t : {s : S // (F s).Nonempty} // t ≠ t0},
            closure (U (e t.1)))ᶜ ∩ V s).Nonempty → s = t0.1 := by
          rintro s ⟨y, hyW, hyV⟩
          by_cases hsne : (F s).Nonempty
          · have hv : V s = U (e ⟨s, hsne⟩) := hVe ⟨s, hsne⟩
            rw [hv] at hyV
            by_contra hne
            apply hyW
            exact Set.mem_iUnion.2 ⟨⟨⟨s, hsne⟩, fun h => hne (congrArg Subtype.val h)⟩,
              subset_closure hyV⟩
          · rw [hVn s hsne] at hyV
            exact absurd hyV (Set.notMem_empty y)
        intro s hs s' hs'
        exact (h1 s hs).trans (h1 s' hs').symm
      exact ⟨_, And.intro (isClosed_iUnion_of_finite (fun _ => isClosed_closure)).isOpen_compl hxW,
        hsub⟩
    · simp only [not_exists] at hx
      have hcl : IsClosed (⋃ t : {s : S // (F s).Nonempty}, closure (U (e t))) :=
        isClosed_iUnion_of_finite (fun _ => isClosed_closure)
      have hxW : x ∈ (⋃ t : {s : S // (F s).Nonempty}, closure (U (e t)))ᶜ := by
        intro hmem
        obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hmem
        exact hx t ht
      refine ⟨_, And.intro hcl.isOpen_compl hxW, ?_⟩
      intro s hs
      exfalso
      obtain ⟨y, hyW, hyV⟩ := hs
      by_cases hsne : (F s).Nonempty
      · have hv : V s = U (e ⟨s, hsne⟩) := hVe ⟨s, hsne⟩
        rw [hv] at hyV
        exact hyW (Set.mem_iUnion.2 ⟨⟨s, hsne⟩, subset_closure hyV⟩)
      · rw [hVn s hsne] at hyV
        exact Set.notMem_empty y hyV
  exact ⟨V, hVo, hFV, hVdisc⟩

end Engelking
