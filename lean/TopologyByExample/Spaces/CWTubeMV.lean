/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeFull
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Spaces.CWFreeCrossMV
import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Homology of the disjoint face pairs

For the downward-open topology on the ambient order, each of the two face
conditions defines an open set. They cover since the negative support lies
in the complement of the positive support. Each open set projects to the
corresponding face order by a homology equivalence. If both face orders
are acyclic, Mayer–Vietoris identifies positive homology of the intersection
with that of the ambient order shifted by one.

More generally, enlarging each face complex to a cone shows that both open
sets map trivially to the ambient space on positive homology. This gives
torsion-freeness of the intersection when both face orders and the ambient
order have torsion-free homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.CWTube

open FinitePoset CWComplexes McCord

namespace MV

private abbrev Down (P : Type) := WithUpperSet Pᵒᵈ

private def down {P : Type} (x : P) : Down P :=
  WithUpperSet.toUpperSet (OrderDual.toDual x)

private def raw {P : Type} (x : Down P) : P :=
  OrderDual.ofDual (WithUpperSet.ofUpperSet x)

/-- Reversal preserves chains, so McCord comparison works for the downward-open topology. -/
private def compareDown (P : Type) [PartialOrder P] [Fintype P] (n : ℕ) :
    SingularHomology ℤ (Realization P) n ≃ₗ[ℤ] SingularHomology ℤ (Down P) n := by
  let e : Realization P ≃ₜ Realization Pᵒᵈ :=
    Realization.congr (Equiv.refl _) fun _ _ ↦ or_comm
  exact (Homeomorph.singularHomologyEquiv ℤ e n).trans
    (Realization.weakComparison.homologyEquiv ℤ n)

variable {V : Type} (K : Complex V)

private def U : Set (Down (Ambient V)) := {p | K.face (raw p).val.1}

private def W : Set (Down (Ambient V)) := {p | K.dual.face (raw p).val.2}

private theorem openU : IsOpen (U K) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  intro x y h hx
  exact K.lower h.1 hx

private theorem openW : IsOpen (W K) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  intro x y h hx
  exact K.dual.lower h.2 hx

private theorem cover : U K ∪ W K = univ := by
  apply eq_univ_of_forall
  intro p
  by_cases h : K.face (raw p).val.1
  · exact Or.inl h
  · have sub : (raw p).val.1 ⊆ (raw p).val.2ᶜ := fun _ hx hy ↦
      Set.disjoint_left.mp (raw p).property.2.2 hx hy
    exact Or.inr fun hf ↦ h (K.lower sub hf)

private def swap : W K ≃o U K.dual where
  toFun p := ⟨down ⟨(raw p.val).val.swap, (raw p.val).property.2.1,
    (raw p.val).property.1, (raw p.val).property.2.2.symm⟩, p.property⟩
  invFun p := ⟨down ⟨(raw p.val).val.swap, (raw p.val).property.2.1,
    (raw p.val).property.1, (raw p.val).property.2.2.symm⟩, p.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := and_comm

private def inter : Down (Pairs K) ≃o ↥(U K ∩ W K) where
  toFun p := ⟨down ⟨(raw p).val, (raw p).property.1, (raw p).property.2.1,
    (raw p).property.2.2.1⟩, (raw p).property.2.2.2⟩
  invFun p := down ⟨(raw p.val).val, (raw p.val).property.1, (raw p.val).property.2.1,
    (raw p.val).property.2.2, p.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

private def proj : C(U K, Down (Faces K)) where
  toFun p := down ⟨(raw p.val).val.1, (raw p.val).property.1, p.property⟩
  continuous_toFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    intro x y h
    exact h.1

/-- Over a face, add its complement to the second coordinate, shrink to the
complement alone, then enlarge the first coordinate to the entire face. -/
private theorem contract (t : Down (Faces K)) :
    ContractibleSpace (proj K ⁻¹' Ici t) := by
  let F := (raw t).val
  let D := Fᶜ
  let Z := proj K ⁻¹' Ici t
  have hD : D.Nonempty := Set.nonempty_compl.mpr fun h ↦
    K.proper (h ▸ (show K.face F from (raw t).property.2))
  have hF : Disjoint F D := disjoint_compl_right
  let z : Z := ⟨⟨down ⟨(F, D), (raw t).property.1, hD, hF⟩, (raw t).property.2⟩, le_refl F⟩
  let p (x : Z) := raw x.val.val
  have sub (x : Z) : (p x).val.1 ⊆ F := x.property
  have hd (x : Z) : Disjoint (p x).val.1 D := hF.mono_left (sub x)
  let add : C(Z, Z) :=
    ⟨fun x ↦ ⟨⟨down ⟨((p x).val.1, (p x).val.2 ∪ D), (p x).property.1,
        hD.mono subset_union_right, disjoint_union_right.mpr ⟨(p x).property.2.2, hd x⟩⟩,
      x.val.property⟩, sub x⟩, by
        apply Topology.IsUpperSet.monotone_iff_continuous.mp
        intro x y h
        exact And.intro h.1 (union_subset_union_left _ h.2)⟩
  let shrink : C(Z, Z) :=
    ⟨fun x ↦ ⟨⟨down ⟨((p x).val.1, D), (p x).property.1, hD, hd x⟩,
      x.val.property⟩, sub x⟩, by
        apply Topology.IsUpperSet.monotone_iff_continuous.mp
        intro x y h
        exact And.intro h.1 (le_refl D)⟩
  have ha : (ContinuousMap.id Z).Homotopic add :=
    (homotopicRel_of_le (f := add) (g := ContinuousMap.id Z)
      fun _ ↦ And.intro le_rfl subset_union_left).homotopic
  have hb : shrink.Homotopic add :=
    (homotopicRel_of_le (f := add) (g := shrink)
      fun _ ↦ And.intro le_rfl subset_union_right).homotopic
  have hc : shrink.Homotopic (ContinuousMap.const Z z) :=
    (homotopicRel_of_le (f := ContinuousMap.const Z z) (g := shrink)
      fun x ↦ And.intro (sub x) le_rfl).homotopic
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨z, (ha.trans hb.symm).trans hc⟩

variable [Fintype V]

private def equivU (n : ℕ) : SingularHomology ℤ (U K) n ≃ₗ[ℤ]
    SingularHomology ℤ (Realization (Faces K)) n := by
  have : Finite (Down (Faces K)) := inferInstanceAs (Finite (Faces K))
  have hq : QuasiIso (concreteSingularChainMap ℤ (proj K)) := by
    apply quasiIso_of_principalOpen
    intro t
    have := contract K t
    have := contractibleSpace_Ici t
    exact quasiIso_concreteSingularChainMap_of_contractible ℤ _
  have := (quasiIso_concreteSingularChainMap_iff ℤ (proj K)).mp hq n
  exact (asIso (singularHomologyMap ℤ (proj K) n)).toLinearEquiv.trans
    (compareDown (Faces K) n).symm

private def equivW (n : ℕ) : SingularHomology ℤ (W K) n ≃ₗ[ℤ]
    SingularHomology ℤ (Realization (Faces K.dual)) n :=
  (Homeomorph.singularHomologyEquiv ℤ (homeomorphOfOrderIso (swap K)) n).trans (equivU K.dual n)

private def equivInter (n : ℕ) : SingularHomology ℤ (Space K) n ≃ₗ[ℤ]
    SingularHomology ℤ (U K ∩ W K : Set (Down (Ambient V))) n :=
  (compareDown (Pairs K) n).trans
    (Homeomorph.singularHomologyEquiv ℤ (homeomorphOfOrderIso (inter K)) n)

private theorem vanishU (h : AcyclicSpace (Realization (Faces K))) (n : ℕ) (hn : 1 ≤ n) :
    Subsingleton (SingularHomology ℤ (U K) n) := by
  have := h.vanish n hn
  exact (equivU K n).injective.subsingleton

private theorem vanishW (h : AcyclicSpace (Realization (Faces K.dual))) (n : ℕ) (hn : 1 ≤ n) :
    Subsingleton (SingularHomology ℤ (W K) n) := by
  have := h.vanish n hn
  exact (equivW K n).injective.subsingleton

/-- The Mayer–Vietoris boundary is an isomorphism in positive degrees. -/
def shift (h : AcyclicSpace (Realization (Faces K)))
    (hd : AcyclicSpace (Realization (Faces K.dual))) (n : ℕ) (hn : 1 ≤ n) :
    SingularHomology ℤ (Realization (Ambient V)) (n + 1) ≃ₗ[ℤ]
      SingularHomology ℤ (Space K) n := by
  have := vanishU K h n hn
  have := vanishW K hd n hn
  have := vanishU K h (n + 1) (by omega)
  have := vanishW K hd (n + 1) (by omega)
  exact (compareDown (Ambient V) (n + 1)).trans
    ((CrossMV.shift (openU K) (openW K) (cover K) n).trans (equivInter K n).symm)

/-- A vertex with nonface complement allows the whole complex to lie in a
proper cone, obtained by adjoining that vertex to all faces. -/
private theorem cone {i : V} (hi : K.dual.face {i}) :
    ∃ L : Complex V, (∀ s, K.face s → L.face s) ∧ AcyclicSpace (Realization (Faces L)) := by
  let L : Complex V :=
    { face s := K.face (s \ {i})
      empty := by simp [K.empty]
      lower := by
        intro s t h hs
        refine K.lower ?_ hs
        exact fun _ hx ↦ ⟨h hx.1, hx.2⟩
      proper := by
        intro h
        apply hi
        refine K.lower ?_ h
        exact fun _ hx ↦ ⟨mem_univ _, hx⟩ }
  refine ⟨L, fun _ hs ↦ K.lower sdiff_subset hs, ?_⟩
  let X := WithUpperSet (Faces L)
  let z : X := WithUpperSet.toUpperSet
    ⟨{i}, singleton_nonempty _, by change K.face ({i} \ {i}); simp [K.empty]⟩
  have add (s : Faces L) : L.face (insert i s.val) := by
    refine K.lower ?_ (show K.face (s.val \ {i}) from s.property.2)
    intro x hx
    exact ⟨(mem_insert_iff.mp hx.1).resolve_left hx.2, hx.2⟩
  let f : C(X, X) :=
    ⟨fun x ↦ WithUpperSet.toUpperSet
      ⟨insert i (WithUpperSet.ofUpperSet x).val, insert_nonempty _ _, add _⟩, by
        apply Topology.IsUpperSet.monotone_iff_continuous.mp
        intro x y h
        exact insert_subset_insert h⟩
  have h₁ : f.Homotopic (ContinuousMap.id X) :=
    (homotopicRel_of_le (f := ContinuousMap.id X) (g := f) fun _ ↦ subset_insert _ _).homotopic
  have h₂ : f.Homotopic (ContinuousMap.const X z) :=
    (homotopicRel_of_le (f := ContinuousMap.const X z) (g := f)
      fun _ ↦ singleton_subset_iff.mpr (mem_insert _ _)).homotopic
  have : ContractibleSpace X :=
    (contractible_iff_id_nullhomotopic X).mpr ⟨z, h₁.symm.trans h₂⟩
  exact Realization.weakComparison.acyclicSpace_iff.mpr contractible_acyclic

private theorem incl_zero {X : Type} [TopologicalSpace X] {A B : Set X} (h : A ⊆ B)
    (n : ℕ) (hv : Subsingleton (SingularHomology ℤ B n)) (x : SingularHomology ℤ A n) :
    singularHomologyMap ℤ (mvInclUToX A) n x = 0 := by
  let j : C(A, B) := ⟨Set.inclusion h, continuous_inclusion h⟩
  have eq : mvInclUToX A = (mvInclUToX B).comp j := rfl
  rw [eq, singularHomologyMap_comp, ConcreteCategory.comp_apply,
    hv.elim (singularHomologyMap ℤ j n x) 0, map_zero]

omit [Fintype V] in
/-- Both inclusions factor through larger open sets with acyclic face orders. -/
private theorem out_zero [Finite V] (hg : Ghosts K 4) [Nonempty (Faces K)] (n : ℕ)
    (x : SingularHomology ℤ (U K) (n + 1) × SingularHomology ℤ (W K) (n + 1)) :
    mayerVietorisOut ℤ (U K) (W K) (n + 1) x = 0 := by
  let : Fintype V := Fintype.ofFinite _
  obtain ⟨g, hg⟩ := hg
  have hp : K.dual.face {g 0} := by
    intro h
    exact hg 1 (K.lower (singleton_subset_iff.mpr (g.injective.ne (by decide))) h)
  obtain ⟨s⟩ := ‹Nonempty (Faces K)›
  obtain ⟨i, hi⟩ := s.property.1
  have hn : K.dual.dual.face {i} := by
    rw [K.dual_dual]
    exact K.lower (singleton_subset_iff.mpr hi) s.property.2
  obtain ⟨L, hL, aL⟩ := cone K hp
  obtain ⟨M, hM, aM⟩ := cone K.dual hn
  have subU : U K ⊆ U L := fun _ h ↦ hL _ h
  have subW : W K ⊆ W M.dual := by
    intro p h
    change M.dual.dual.face (raw p).val.2
    rw [M.dual_dual]
    exact hM _ h
  have hv := vanishW M.dual (by rw [M.dual_dual]; exact aM) (n + 1) (by omega)
  obtain ⟨x, y⟩ := x
  rw [mayerVietorisOut_apply, incl_zero subU _ (vanishU L aL _ (by omega)), zero_add]
  exact incl_zero subW _ hv y

private theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ∀ n, SingularHomology ℤ X n ≃ₗ[ℤ] SingularHomology ℤ Y n)
    (h : TorsionFreeHomologySpace Y) : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hkx ↦ (e n).injective ?_⟩
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hkx, map_zero])

end MV

open MV in
/-- Torsion in the intersection would map to zero on both sides, so would come
from torsion in the ambient homology by injectivity of the boundary. -/
theorem homology_tf {V : Type} [Fintype V] (K : Complex V)
    (hg : Ghosts K 4) [Nonempty (Faces K)]
    (h : TorsionFreeHomologySpace (Realization (Faces K)))
    (hd : TorsionFreeHomologySpace (Realization (Faces K.dual)))
    (ha : TorsionFreeHomologySpace (Realization (Ambient V))) :
    TorsionFreeHomologySpace (Space K) := by
  have hu := transfer (equivU K) h
  have hw := transfer (equivW K) hd
  have hp := transfer (fun n ↦ (compareDown (Ambient V) n).symm) ha
  apply transfer (equivInter K)
  refine ⟨fun n x k hk hkx ↦ ?_⟩
  let f := mayerVietorisIn ℤ (U K) (W K) n
  have hfx : k • f x = 0 := by rw [← map_nsmul, hkx, map_zero]
  have hi : f x = 0 := Prod.ext (hu.out n _ k hk (congrArg Prod.fst hfx))
    (hw.out n _ k hk (congrArg Prod.snd hfx))
  obtain ⟨y, ey⟩ := (mayerVietoris_exact_left ℤ (openU K) (openW K) (cover K) n x).mp hi
  have hb : mayerVietorisBoundary ℤ (openU K) (openW K) (cover K) n (k • y) = 0 := by
    rw [map_nsmul, ey, hkx]
  obtain ⟨z, ez⟩ := (mayerVietoris_exact_right ℤ (openU K) (openW K) (cover K) n _).mp hb
  have hky : k • y = 0 := ez.symm.trans (out_zero K hg n z)
  rw [← ey, hp.out _ _ k hk hky, map_zero]

/-- With acyclic face and dual face orders, torsion-freeness of the ambient
homology passes to the complex of disjoint face pairs. -/
theorem homology {V : Type} [Fintype V] (K : Complex V)
    (h : AcyclicSpace (Realization (Faces K))) (hd : AcyclicSpace (Realization (Faces K.dual)))
    (ha : TorsionFreeHomologySpace (Realization (Ambient V))) :
    TorsionFreeHomologySpace (Space K) := by
  refine ⟨fun n x k hk hkx ↦ ?_⟩
  by_cases hn : n = 0
  · subst n
    exact singularHomology_zero_torsionFree x k hk hkx
  let e := (MV.shift K h hd n (by omega)).symm
  apply e.injective
  rw [map_zero]
  exact ha.out _ _ k hk (by rw [← map_nsmul, hkx, map_zero])

end TopologyByExample.CWTube
