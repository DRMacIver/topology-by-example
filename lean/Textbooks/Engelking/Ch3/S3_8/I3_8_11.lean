import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- A point of an open set `A` in a regular space has an open neighbourhood whose closure lies in `A`. -/
private lemma exists_open_closure_subset_of_isOpen {X : Type u} [TopologicalSpace X] [RegularSpace X]
    {x : X} {A : Set X} (hA : IsOpen A) (hx : x ∈ A) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ closure U ⊆ A := by
  obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset (hA.mem_nhds hx)
  obtain ⟨U, hUt, hUo, hxU⟩ := mem_nhds_iff.1 ht
  exact ⟨U, hUo, hxU, (closure_minimal hUt htc).trans hts⟩

/-- Engelking 3.8.11. In a Lindelöf space, every open cover has an open refinement which is a
locally finite family of sets. Covers and refinements are unindexed families (D1), and local finiteness
is counted by index. -/
theorem exists_locallyFiniteSet_openCoverSet_refinement_of_isLindelofSpace
    {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X) (𝒰 : Set (Set X))
    (h𝒰 : IsOpenCoverSet 𝒰) :
    ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ LocallyFiniteSet 𝒱 := by
  obtain ⟨hT3, hL⟩ := isLindelofSpace_iff_mathlib.1 hX
  obtain ⟨hcov, hopen⟩ := h𝒰
  -- every point lies in a member of the cover
  have hmem : ∀ z : X, ∃ A ∈ 𝒰, z ∈ A := fun z => by
    have hz : z ∈ ⋃₀ 𝒰 := by rw [hcov]; exact mem_univ z
    obtain ⟨A, hA, hzA⟩ := mem_sUnion.1 hz
    exact ⟨A, hA, hzA⟩
  choose A hA hzA using hmem
  -- the regularity step: `z ∈ U z`, `closure (U z) ⊆ V z`, `V z ⊆ A z`
  have hshrink : ∀ z : X, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ z ∈ U ∧ closure U ⊆ V ∧ V ⊆ A z := by
    intro z
    obtain ⟨V, hVo, hzV, hVc⟩ := exists_open_closure_subset_of_isOpen (hopen (A z) (hA z)) (hzA z)
    obtain ⟨U, hUo, hzU, hUc⟩ := exists_open_closure_subset_of_isOpen hVo hzV
    exact ⟨U, V, hUo, hVo, hzU, hUc, subset_closure.trans hVc⟩
  choose U V hUo hVo hzU hUV hVA using hshrink
  -- a countable subcover `{U j}_{j ∈ r}` of the cover `{U z}_{z ∈ X}`
  obtain ⟨r, hrc, hr⟩ :=
    (isLindelof_univ : IsLindelof (univ : Set X)).elim_countable_subcover U hUo
      (fun x _ => mem_iUnion.2 ⟨x, hzU x⟩)
  have : Countable r := hrc.to_subtype
  -- enumerate the index set injectively by `ℕ`, playing the role of the book's indices `i`
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat r
  have hS : ∀ i : r, {j : r | f j < f i}.Finite := fun i =>
    (Set.finite_Iio (f i)).preimage hf.injOn
  -- the book's sets `W_i = V_{z_i} \ (closure U_{z_1} ∪ ... ∪ closure U_{z_{i-1}})`
  obtain ⟨W, hW⟩ : ∃ W : r → Set X, ∀ i : r,
      W i = V i.1 \ ⋃ j ∈ {j : r | f j < f i}, closure (U j.1) := ⟨_, fun i => rfl⟩
  have hWopen : ∀ i, IsOpen (W i) := fun i => by
    rw [hW i]
    exact (hVo i.1).sdiff ((hS i).isClosed_biUnion fun j _ => isClosed_closure)
  have hWV : ∀ i, W i ⊆ V i.1 := fun i => by
    rw [hW i]
    exact sdiff_subset
  have hWdisj : ∀ i j : r, f j < f i → Disjoint (W i) (closure (U j.1)) := fun i j h => by
    rw [hW i]
    refine Set.disjoint_left.2 fun y hy hyc => hy.2 ?_
    exact mem_iUnion₂.2 ⟨j, h, hyc⟩
  -- the sets `W_i` cover `X`: take the first index whose `V` contains the point
  have hcover : ∀ x : X, ∃ i, x ∈ W i := by
    intro x
    classical
    have hex : ∃ n : ℕ, ∃ i : r, f i = n ∧ x ∈ V i.1 := by
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hr (mem_univ x))
      exact ⟨f ⟨j, hj⟩, ⟨j, hj⟩, rfl, hUV j (subset_closure hxj)⟩
    let p : ℕ → Prop := fun n => ∃ i : r, f i = n ∧ x ∈ V i.1
    have hp : ∃ n, p n := hex
    obtain ⟨i, hfi, hxi⟩ := Nat.find_spec hp
    have hmin : ∀ j : r, f j < Nat.find hp → x ∉ V j.1 := fun j hlt hxj =>
      Nat.find_min hp hlt ⟨j, rfl, hxj⟩
    refine ⟨i, ?_⟩
    rw [hW i]
    refine ⟨hxi, fun hxU => ?_⟩
    obtain ⟨j, hj, hxc⟩ := mem_iUnion₂.1 hxU
    have hlt : f j < f i := hj
    exact hmin j (lt_of_lt_of_eq hlt hfi) (hUV j.1 hxc)
  refine ⟨range W, ?_, ?_, ?_⟩
  · unfold IsOpenCoverSet IsCoverSet
    refine ⟨eq_univ_of_forall fun x => ?_, ?_⟩
    · obtain ⟨i, hi⟩ := hcover x
      exact mem_sUnion.2 ⟨W i, ⟨i, rfl⟩, hi⟩
    · rintro _ ⟨i, rfl⟩
      exact hWopen i
  · rintro _ ⟨i, rfl⟩
    exact ⟨A i.1, hA i.1, (hWV i).trans (hVA i.1)⟩
  · intro x
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hr (mem_univ x))
    refine ⟨U j, ⟨hUo j, hxj⟩, ?_⟩
    have hfin : {i : r | f i ≤ f ⟨j, hj⟩}.Finite :=
      (Set.finite_Iic (f ⟨j, hj⟩)).preimage hf.injOn
    refine (hfin.image (fun i : r => (⟨W i, i, rfl⟩ : range W))).subset ?_
    rintro ⟨s, hs⟩ ⟨y, hyU, hys⟩
    obtain ⟨i, rfl⟩ := hs
    have hys' : y ∈ W i := hys
    refine ⟨i, ?_, rfl⟩
    show f i ≤ f ⟨j, hj⟩
    by_contra hlt
    exact Set.disjoint_left.1 (hWdisj i ⟨j, hj⟩ (not_le.1 hlt)) hys' (subset_closure hyU)

end Engelking
