import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_13
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the sets `V_x` of Engelking 5.1.14, formula (2). The construction is not in the glossary.
/-- Engelking 5.1.14 (formula (2)): given a family `F = {F_t}_{t ∈ T}` and a choice `s : T → S`, the set
attached to a point `x` is the intersection of the members `U_{s(t)}` over the indices `t` with `x ∈ F_t`,
intersected with the complement of the union of the `F_t` over the remaining indices. -/
def barycentricPiece {X : Type u} {S T : Type u} (U : S → Set X) (F : T → Set X) (s : T → S) (x : X) :
    Set X :=
  (⋂ t ∈ {t : T | x ∈ F t}, U (s t)) ∩ (⋃ t ∈ {t : T | x ∉ F t}, F t)ᶜ

/-- Engelking 5.1.14 (remark): if a locally finite open cover of a topological space has a closed locally
finite refinement, then it also has a locally finite open barycentric refinement. -/
theorem exists_locallyFinite_openBarycentric_refinement_of_closedLocallyFinite_refinement
    {X : Type u} [TopologicalSpace X] {S : Type u} {U : S → Set X}
    (hU : IsOpenCover U) (hUlf : LocallyFiniteFamily U)
    (hF : ∃ (T : Type u) (F : T → Set X), IsClosedCover F ∧ LocallyFiniteFamily F ∧ IsRefinement F U) :
    ∃ (V : Type u) (B : V → Set X), IsOpenCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B U ∧
      IsBarycentricRefinement B U := by
  obtain ⟨T, F, hFc, hFlf, hFU⟩ := hF
  choose s hs using hFU
  have hlfF : LocallyFinite F := locallyFiniteFamily_iff.1 hFlf
  have hlfU : LocallyFinite U := locallyFiniteFamily_iff.1 hUlf
  -- Instead of indexing the pieces (2) by points, index them by finite nonempty sets `C` of indices
  -- of `U`: the piece for `C` is the intersection of the `U_u`, `u ∈ C`, minus the union of those `F_t`
  -- whose chosen `s t` lies outside `C`. Local finiteness then comes from that of `U`.
  let Z : {C : Finset S // C.Nonempty} → Set X := fun C =>
    (⋂ u ∈ C.1, U u) ∩ (⋃ t ∈ {t : T | s t ∉ C.1}, F t)ᶜ
  have hclosed : ∀ C : {C : Finset S // C.Nonempty}, IsClosed (⋃ t ∈ {t : T | s t ∉ C.1}, F t) := by
    intro C
    have heq : (⋃ t ∈ {t : T | s t ∉ C.1}, F t) = ⋃ t : {t : T // s t ∉ C.1}, F t.1 := by
      ext y
      simp
    rw [heq]
    exact (hlfF.comp_injective Subtype.val_injective).isClosed_iUnion fun i => hFc.2 i.1
  -- A point of `Z C` lying in `F t` forces `s t ∈ C`.
  have hkey : ∀ C x t, x ∈ Z C → x ∈ F t → s t ∈ C.1 := by
    intro C x t hx hxt
    by_contra hn
    exact hx.2 (mem_iUnion₂.2 ⟨t, hn, hxt⟩)
  have hcovF : ∀ x, ∃ t, x ∈ F t := fun x =>
    mem_iUnion.1 (show x ∈ ⋃ t, F t from by rw [hFc.1]; exact mem_univ x)
  refine ⟨{C : Finset S // C.Nonempty}, Z, ⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · -- cover: `x` lies in the piece indexed by the (finite) set of `u` with `x ∈ U u`.
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨t, ht⟩ := hcovF x
    have hfin : {u | x ∈ U u}.Finite := hlfU.point_finite x
    have hne : (hfin.toFinset).Nonempty := ⟨s t, by simpa using hs t ht⟩
    refine mem_iUnion.2 ⟨⟨hfin.toFinset, hne⟩, ?_, ?_⟩
    · exact mem_iInter₂.2 fun u hu => by simpa using hu
    · intro hx
      obtain ⟨t', ht', hxt'⟩ := mem_iUnion₂.1 hx
      exact ht' (by simpa using hs t' hxt')
  · intro C
    exact IsOpen.inter (isOpen_biInter_finset fun u _ => hU.2 u) (hclosed C).isOpen_compl
  · rw [locallyFiniteFamily_iff]
    intro x
    obtain ⟨O, hO, hfin⟩ := hlfU x
    refine ⟨O, hO, ?_⟩
    have hsub : {C : {C : Finset S // C.Nonempty} | (Z C ∩ O).Nonempty} ⊆
        (fun C : {C : Finset S // C.Nonempty} => ((C.1 : Finset S) : Set S)) ⁻¹'
          𝒫 {u | (U u ∩ O).Nonempty} := by
      rintro C ⟨y, hyZ, hyO⟩ u hu
      exact ⟨y, mem_iInter₂.1 hyZ.1 u hu, hyO⟩
    refine Set.Finite.subset (Set.Finite.preimage ?_ hfin.powerset) hsub
    intro C _ D _ h
    exact Subtype.ext (Finset.coe_injective h)
  · intro C
    obtain ⟨u, hu⟩ := C.2
    exact ⟨u, fun y hy => mem_iInter₂.1 hy.1 u hu⟩
  · intro x
    obtain ⟨t, ht⟩ := hcovF x
    refine ⟨s t, fun y hy => ?_⟩
    obtain ⟨C, hxC, hyC⟩ := mem_starOfPoint_iff.1 hy
    exact mem_iInter₂.1 hyC.1 (s t) (hkey C x t hxC ht)

/-- Engelking 5.1.14 (remark, the family (2)): if `U` is a locally finite open cover, `F` is a closed locally
finite cover refining `U`, and `s` assigns to each index `t` an index with `F_t ⊆ U_{s(t)}`, then the family
of sets of formula (2) is an open barycentric refinement of `U`. The book also says this family is locally finite.
That is false (D3 erratum: on discrete `ℕ` with `U = {ℕ}` and `F = {ℕ, {1}, {2}, …}` the sets (2) are
`{0}, {0,1}, {0,2}, …`), so it is not stated. -/
theorem barycentricPiece_isOpenCover_isBarycentricRefinement
    {X : Type u} [TopologicalSpace X] {S T : Type u} {U : S → Set X} {F : T → Set X} {s : T → S}
    (hU : IsOpenCover U) (hUlf : LocallyFiniteFamily U)
    (hF : IsClosedCover F) (hFlf : LocallyFiniteFamily F) (hs : ∀ t, F t ⊆ U (s t)) :
    IsOpenCover (barycentricPiece U F s) ∧
      IsRefinement (barycentricPiece U F s) U ∧ IsBarycentricRefinement (barycentricPiece U F s) U := by
  -- Local finiteness of `U` is not needed for this part of the argument; the hypothesis is only
  -- referenced here so that the unused-variable linter stays quiet.
  have _hUlf_unused : LocallyFinite U := locallyFiniteFamily_iff.1 hUlf
  have hlf : LocallyFinite F := locallyFiniteFamily_iff.1 hFlf
  -- Membership in `barycentricPiece` unfolds to the two parts of formula (2).
  have hmemV : ∀ x y, y ∈ barycentricPiece U F s x ↔
      (y ∈ ⋂ t ∈ {t : T | x ∈ F t}, U (s t)) ∧ y ∉ ⋃ t ∈ {t : T | x ∉ F t}, F t :=
    fun _ _ => Iff.rfl
  -- The union of the `F t` with `x ∉ F t` is closed, being a union of a locally finite closed family.
  have hclosed : ∀ x, IsClosed (⋃ t ∈ {t : T | x ∉ F t}, F t) := by
    intro x
    have heq : (⋃ t ∈ {t : T | x ∉ F t}, F t) = ⋃ t : {t : T // x ∉ F t}, F t.1 := by
      ext y
      simp
    rw [heq]
    exact (hlf.comp_injective Subtype.val_injective).isClosed_iUnion fun i => hF.2 i.1
  -- `x` lies in `V x`.
  have hmem_self : ∀ x, x ∈ barycentricPiece U F s x := by
    intro x
    rw [hmemV]
    refine ⟨mem_iInter₂.2 fun t' ht' => hs t' ht', fun hx => ?_⟩
    obtain ⟨t', ht', hxt'⟩ := mem_iUnion₂.1 hx
    exact (show x ∉ F t' from ht') hxt'
  -- `V x` is open.
  have hopen : ∀ x, IsOpen (barycentricPiece U F s x) := by
    intro x
    unfold barycentricPiece
    refine IsOpen.inter ((hlf.point_finite x).isOpen_biInter fun t _ => hU.2 (s t)) ?_
    exact (hclosed x).isOpen_compl
  -- Each `x0` lies in some `F t0`; any `V x` containing `x0` forces `x ∈ F t0`.
  have key : ∀ x0 : X, ∃ t0 : T, x0 ∈ F t0 ∧
      ∀ x, x0 ∈ barycentricPiece U F s x → x ∈ F t0 := by
    intro x0
    obtain ⟨t0, ht0⟩ := mem_iUnion.1 (show x0 ∈ ⋃ t, F t from by rw [hF.1]; exact mem_univ x0)
    refine ⟨t0, ht0, fun x hx => ?_⟩
    by_contra hn
    exact ((hmemV x x0).1 hx).2 (mem_iUnion₂.2 ⟨t0, hn, ht0⟩)
  refine ⟨⟨?_, hopen⟩, ?_, ?_⟩
  · exact eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hmem_self x⟩
  · intro x
    obtain ⟨t0, ht0, -⟩ := key x
    exact ⟨s t0, fun y hy => mem_iInter₂.1 ((hmemV x y).1 hy).1 t0 ht0⟩
  · intro x0
    obtain ⟨t0, ht0, hT⟩ := key x0
    refine ⟨s t0, fun y hy => ?_⟩
    obtain ⟨x, hx0, hyx⟩ := mem_starOfPoint_iff.1 hy
    exact mem_iInter₂.1 ((hmemV x y).1 hyx).1 t0 (hT x hx0)

end Engelking
