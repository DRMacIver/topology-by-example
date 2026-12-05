import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- The set `Y \ f(X \ ⋃T)` of points all of whose preimages lie in the union of the members of
`T`. -/
private def traceSet {X Y : Type*} [TopologicalSpace X] (f : X → Y) (B : Set (Set X))
    (T : Finset B) : Set Y :=
  (f '' (⋃ i ∈ T, i.1)ᶜ)ᶜ

private lemma mem_traceSet_iff {X Y : Type*} [TopologicalSpace X] {f : X → Y} {B : Set (Set X)}
    {T : Finset B} {y : Y} : y ∈ traceSet f B T ↔ f ⁻¹' {y} ⊆ ⋃ i ∈ T, i.1 := by
  unfold traceSet
  constructor
  · intro hy z hz
    by_contra hzT
    exact hy ⟨z, hzT, by simpa using hz⟩
  · intro hy hm
    obtain ⟨z, hz, hzy⟩ := hm
    have hzf : z ∈ f ⁻¹' {y} := by simpa using hzy
    exact hz (hy hzf)

private lemma isOpen_traceSet {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) {B : Set (Set X)} (hBo : ∀ U ∈ B, IsOpen U)
    (T : Finset B) : IsOpen (traceSet f B T) := by
  unfold traceSet
  have hU : IsOpen (⋃ i ∈ T, i.1) := by
    have := isOpen_biUnion (s := (T : Set B)) (f := fun i : B => i.1)
      (fun i _ => hBo i.1 i.2)
    simpa using this
  exact (hf.2.1.2 _ hU.isClosed_compl).isOpen_compl

/-- Engelking 3.7.19. If a perfect mapping `f : X → Y` maps `X` onto `Y`, then the weight of `Y`
is at most the weight of `X`. -/
theorem weight_le_weight_of_isPerfectMapping_surjective {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsPerfectMapping f) (hs : Function.Surjective f) :
    weight Y ≤ weight X := by
  have : T2Space X := hf.1
  obtain ⟨B, hB, hBm⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBo : ∀ U ∈ B, IsOpen U := (isBase_iff_forall_isNbhd.1 hB).1
  rcases lt_or_ge (weight X) Cardinal.aleph0 with hfin | hinf
  · -- finite weight: the domain is finite and discrete, so `Y` is too
    have : Finite B := Cardinal.lt_aleph0_iff_finite.1 (by rw [hBm]; exact hfin)
    have hXfin : Finite X := by
      refine Finite.of_injective (fun x : X => fun U : B => x ∈ U.1) ?_
      intro x x' h
      by_contra hne
      have hx : x ∈ ({x'}ᶜ : Set X) := by simpa using hne
      obtain ⟨U, hUB, hxU, hUsub⟩ :=
        (isBase_iff_forall_isNbhd.1 hB).2 x {x'}ᶜ ⟨isOpen_compl_singleton, hx⟩
      have hx'U : x' ∈ U := (Eq.to_iff (congrFun h ⟨U, hUB⟩)).1 hxU
      exact (hUsub hx'U) (Set.mem_singleton x')
    have : Finite X := hXfin
    have hsingX : ∀ x : X, IsOpen ({x} : Set X) := fun x =>
      isClosed_compl_iff.mp (Set.toFinite _).isClosed
    have : Finite Y := Finite.of_surjective f hs
    have : T1Space Y := ⟨fun y => by
      have h := hf.2.1.2 _ (hf.2.2 y).isClosed
      rwa [Set.image_preimage_eq _ hs] at h⟩
    have hsingY : ∀ y : Y, IsOpen ({y} : Set Y) := fun y =>
      isClosed_compl_iff.mp (Set.toFinite _).isClosed
    have hBY : IsBase (Set.range fun y : Y => ({y} : Set Y)) := by
      refine isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩
      · rintro _ ⟨y, rfl⟩
        exact hsingY y
      · intro y V hyV
        exact ⟨{y}, ⟨y, rfl⟩, Set.mem_singleton y, Set.singleton_subset_iff.2 hyV.2⟩
    have hYX : Cardinal.mk Y ≤ Cardinal.mk X := Cardinal.mk_le_of_surjective hs
    have hsing : ∀ x : X, ∃ V ∈ B, x ∈ V ∧ V ⊆ {x} := fun x =>
      (isBase_iff_forall_isNbhd.1 hB).2 x {x} ⟨hsingX x, Set.mem_singleton x⟩
    choose V hVB hxV hVx using hsing
    have hXB : Cardinal.mk X ≤ Cardinal.mk B := by
      refine Cardinal.mk_le_of_injective (f := fun x : X => (⟨V x, hVB x⟩ : B)) ?_
      intro x x' h
      have hv : V x = V x' := congrArg Subtype.val h
      have hx' : x' ∈ V x := by rw [hv]; exact hxV x'
      exact (Set.mem_singleton_iff.mp (hVx x hx')).symm
    calc weight Y ≤ Cardinal.mk (Set.range fun y : Y => ({y} : Set Y)) := weight_le_mk hBY
      _ ≤ Cardinal.mk Y := Cardinal.mk_range_le
      _ ≤ Cardinal.mk X := hYX
      _ ≤ Cardinal.mk B := hXB
      _ = weight X := hBm
  · -- infinite weight: the traces of finite unions of base sets form a base of `Y`
    have : Infinite B := Cardinal.infinite_iff.2 (by rw [hBm]; exact hinf)
    have hBase : IsBase (Set.range (traceSet f B)) := by
      refine isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩
      · rintro _ ⟨T, rfl⟩
        exact isOpen_traceSet hf hBo T
      · intro y V hyV
        obtain ⟨hV, hyV⟩ := hyV
        have hK : IsCompact (f ⁻¹' {y}) := hf.2.2 y
        have hcov : f ⁻¹' {y} ⊆ ⋃ i : {i : B // i.1 ⊆ f ⁻¹' V}, i.1.1 := by
          intro x hx
          have hfx : f x = y := by simpa using hx
          have hxV : x ∈ f ⁻¹' V := by
            rw [Set.mem_preimage, hfx]
            exact hyV
          obtain ⟨U, hUB, hxU, hUV⟩ :=
            (isBase_iff_forall_isNbhd.1 hB).2 x (f ⁻¹' V) ⟨hV.preimage hf.continuous, hxV⟩
          exact Set.mem_iUnion.2 ⟨⟨⟨U, hUB⟩, hUV⟩, hxU⟩
        obtain ⟨t, ht⟩ := hK.elim_finite_subcover
          (fun i : {i : B // i.1 ⊆ f ⁻¹' V} => i.1.1) (fun i => hBo i.1.1 i.1.2) hcov
        let T : Finset B := t.map (Function.Embedding.subtype _)
        have hTsub : ∀ j ∈ T, j.1 ⊆ f ⁻¹' V := by
          intro j hj
          obtain ⟨i, _, rfl⟩ := Finset.mem_map.1 hj
          exact i.2
        have hTcov : f ⁻¹' {y} ⊆ ⋃ j ∈ T, j.1 := by
          intro x hx
          obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.1 (ht hx)
          exact Set.mem_iUnion₂.2 ⟨Function.Embedding.subtype _ i, Finset.mem_map_of_mem (Function.Embedding.subtype _) hi, hxi⟩
        refine ⟨traceSet f B T, ⟨T, rfl⟩, mem_traceSet_iff.2 hTcov, ?_⟩
        intro z hz
        obtain ⟨x, rfl⟩ := hs z
        have hxT := (mem_traceSet_iff.1 hz) (show x ∈ f ⁻¹' {f x} by simp)
        obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.1 hxT
        exact hTsub j hj hxj
    calc weight Y ≤ Cardinal.mk (Set.range (traceSet f B)) := weight_le_mk hBase
      _ ≤ Cardinal.mk (Finset B) := Cardinal.mk_range_le
      _ = Cardinal.mk B := Cardinal.mk_finset_of_infinite _
      _ = weight X := hBm

end Engelking
