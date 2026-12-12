/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ShrinkingLemma
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Indecomp
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Compare

/-!
# Dimension of the adjacency quotient

The clopen cells of a finite stage descend to a finite closed cover. At most
two of its cells meet at any quotient point. A shrinking argument preserves
this multiplicity when enlarging the sets to open neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Dimension

variable {X : Type} [TopologicalSpace X]

/-- Enlarge a finite closed cover of order at most two without introducing
a triple intersection. Shrink the cover indexed by the possible sets of
indices at a point, then avoid each shrunken set at every index it omits. -/
theorem enlarge [NormalSpace X] {k : ℕ} {U F : Fin k → Set X} (ho : ∀ i, IsOpen (U i))
    (hf : ∀ i, IsClosed (F i)) (hu : ⋃ i, F i = univ) (hs : ∀ i, F i ⊆ U i)
    (hb : ∀ x, {i | x ∈ F i}.ncard ≤ 2) :
    ∃ V : Fin k → Set X, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
      (⋃ i, V i = univ) ∧ ∀ x, {i | x ∈ V i}.ncard ≤ 2 := by
  let J := {p : Set (Fin k) // p.ncard ≤ 2}
  let G (p : J) := ⋂ i ∉ p.val, (F i)ᶜ
  have hg (p : J) : IsOpen (G p) :=
    isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun _ => (hf i).isOpen_compl
  have hgu : ⋃ p, G p = univ := by
    apply eq_univ_of_forall
    intro x
    exact mem_iUnion.mpr ⟨⟨{i | x ∈ F i}, hb x⟩, mem_iInter₂.mpr fun _ h => h⟩
  obtain ⟨K,hk,hkc,hkg⟩ := exists_iUnion_eq_closed_subset hg (fun _ => toFinite _) hgu
  let V (i : Fin k) := U i ∩ ⋂ p : J, ⋂ (_ : i ∉ p.val), (K p)ᶜ
  have hv (i) : F i ⊆ V i := by
    intro x hx
    refine ⟨hs i hx, mem_iInter₂.mpr fun p hp h => ?_⟩
    exact mem_iInter₂.mp (hkg p h) i hp hx
  refine ⟨V, fun i => ⟨(ho i).inter (isOpen_iInter_of_finite fun p =>
    isOpen_iInter_of_finite fun _ => (hkc p).isOpen_compl), inter_subset_left⟩,
    eq_univ_of_forall fun x => ?_, fun x => ?_⟩
  · exact iUnion_mono hv (show x ∈ ⋃ i, F i by rw [hu]; exact mem_univ x)
  · obtain ⟨p,hp⟩ := mem_iUnion.mp (show x ∈ ⋃ p, K p by rw [hk]; exact mem_univ x)
    refine le_trans (ncard_le_ncard ?_) p.property
    intro i hi
    by_contra h
    exact mem_iInter₂.mp hi.2 p h hp

theorem not_zero [T1Space X] [Nontrivial X] [ConnectedSpace X] :
    ¬ CoveringDimLe 0 X := by
  intro hd
  obtain ⟨x,y,hxy⟩ := exists_pair_ne X
  let a (i : Fin 2) := if i = 0 then x else y
  let U (i : Fin 2) := ({a i}ᶜ : Set X)
  have hu : ⋃ i, U i = univ := by
    apply eq_univ_of_forall
    intro z
    by_cases h : z = x
    · exact mem_iUnion.mpr ⟨1, by simp [U, a, h, hxy]⟩
    · exact mem_iUnion.mpr ⟨0, by simp [U, a, h]⟩
  obtain ⟨m,V,hv,hvu,hb⟩ := hd 2 U (fun _ => isClosed_singleton.isOpen_compl) hu
  have ex (z : X) := mem_iUnion.mp (show z ∈ ⋃ i, V i by rw [hvu]; exact mem_univ z)
  obtain ⟨i,hi⟩ := ex x
  have he : (V i)ᶜ = ⋃ j ≠ i, V j := by
    ext z
    constructor
    · intro h
      obtain ⟨j,hj⟩ := ex z
      exact mem_iUnion₂.mpr ⟨j, fun e => h (e ▸ hj), hj⟩
    · intro h hz
      obtain ⟨j,hji,hj⟩ := mem_iUnion₂.mp h
      exact hji ((ncard_le_one_iff (toFinite _)).mp (hb z) hj hz)
  have hc : IsClopen (V i) := by
    refine ⟨isOpen_compl_iff.mp ?_, (hv i).1⟩
    rw [he]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => (hv j).1
  obtain ⟨j,hj⟩ := (hv i).2
  exact hj (show a j ∈ V i by rw [hc.eq_univ ⟨x,hi⟩]; exact mem_univ _) rfl

end Dimension

namespace GraphSeq

variable (S : GraphSeq) (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)

/-- A finite open cover of the quotient pulls back to a cover that is
refined by a finite clopen partition of the thread space. -/
theorem partition {k : ℕ} (U : Fin k → Set (S.Space ht)) (ho : ∀ i, IsOpen (U i))
    (hu : ⋃ i, U i = univ) :
    ∃ f : S.Point → Fin k, Continuous f ∧ ∀ x, S.q ht x ∈ U (f x) := by
  obtain ⟨R,hr,hrc,hrs⟩ := exists_iUnion_eq_closed_subset ho (fun _ => toFinite _) hu
  let H (i : Fin k) : Set (S.Point × S.Point) :=
    (S.q ht ∘ Prod.fst) ⁻¹' (R i)ᶜ ∪ (S.q ht ∘ Prod.snd) ⁻¹' U i
  have hh (i : Fin k) : IsOpen (H i) :=
    ((hrc i).isOpen_compl.preimage ((S.continuous_q ht).comp continuous_fst)).union
      ((ho i).preimage ((S.continuous_q ht).comp continuous_snd))
  have hd (x : S.Point) : (x,x) ∈ ⋂ i, H i :=
    mem_iInter.mpr fun i => (em (S.q ht x ∈ R i)).symm.imp id (fun e => hrs i e)
  obtain ⟨n,_,hn⟩ := S.same_stage (isOpen_iInter_of_finite hh) hd 0
  choose r er using S.proj_onto n
  have hc (a : (S.obj n).V) : ∃ i, S.q ht (r a) ∈ R i :=
    mem_iUnion.mp (by rw [hr]; exact mem_univ _)
  choose c ec using hc
  refine ⟨fun x => c (x.val n), continuous_of_discreteTopology.comp (S.continuous_proj n),
    fun x => ?_⟩
  exact (mem_iInter.mp (hn _ x (er (x.val n))) (c (x.val n))).resolve_left
    (fun e => e (ec _))

theorem dim_le_one
    (h2 : ∀ x y z : S.Point, S.Adj x y → S.Adj x z → y = x ∨ z = x ∨ y = z) :
    CoveringDimLe 1 (S.Space ht) := by
  intro k U ho hu
  obtain ⟨f,hf,ef⟩ := S.partition ht U ho hu
  let F (i : Fin k) := S.q ht '' (f ⁻¹' {i})
  have hc (i : Fin k) : IsClosed (F i) :=
    S.isClosedMap_q ht _ (isClosed_singleton.preimage hf)
  have hs (i : Fin k) : F i ⊆ U i := by
    rintro _ ⟨x,hx,rfl⟩
    exact (show f x = i from hx) ▸ ef x
  have hcov : ⋃ i, F i = univ := by
    apply eq_univ_of_forall
    intro p
    obtain ⟨x,rfl⟩ := S.surjective_q ht p
    exact mem_iUnion.mpr ⟨f x, x, rfl, rfl⟩
  have hb (p : S.Space ht) : {i | p ∈ F i}.ncard ≤ 2 := by
    by_contra! h
    obtain ⟨a,b,c,⟨x,hx,rfl⟩,⟨y,hy,ey⟩,⟨z,hz,ez⟩,hab,hac,hbc⟩ :=
      (two_lt_ncard_iff (toFinite _)).mp h
    change f x = a at hx
    change f y = b at hy
    change f z = c at hz
    rcases h2 x y z ((S.q_eq_iff ht).mp ey.symm) ((S.q_eq_iff ht).mp ez.symm)
      with rfl | rfl | rfl
    · exact hab (hx.symm.trans hy)
    · exact hac (hx.symm.trans hz)
    · exact hbc (hy.symm.trans hz)
  obtain ⟨V,hv,hcov',hb'⟩ := Dimension.enlarge ho hc hcov hs hb
  exact ⟨k,V,fun i => ⟨(hv i).1, i, (hv i).2⟩, hcov', hb'⟩

end GraphSeq

namespace CoverTower

variable {T : Tower} (C : CoverTower T) (hT : T.Generic) (hc : C.Cofinal)
    (ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z)

include hT hc in
theorem dim_one : CoveringDimLe 1 (C.seq.Space ht) ∧ ¬ CoveringDimLe 0 (C.seq.Space ht) := by
  have := nontrivial_space hT hc ht
  refine ⟨C.seq.dim_le_one ht ?_, Dimension.not_zero⟩
  intro x y z hxy hxz
  have lift {u v : C.seq.Point} (hu : C.seq.Adj x u) (hv : C.seq.Adj x v)
      (he : C.proj u = C.proj v) : u = v :=
    Subtype.ext (funext fun n => (C.r n).lift_unique (hu n) (hv n)
      (congrArg (fun w : T.seq.Point => w.val n) he))
  have hxx : C.seq.Adj x x := fun n => (C.seq.obj n).refl _
  exact (hT.two (C.proj_adj hxy) (C.proj_adj hxz)).imp (lift hxy hxx)
    (Or.imp (lift hxz hxx) (lift hxy hxz))

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
