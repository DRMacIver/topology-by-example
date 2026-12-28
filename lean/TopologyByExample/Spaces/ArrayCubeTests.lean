/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArrayCubeSelections
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Cardinals.OpenAlgebras

/-!
# The finite and limit levels of the array compactum

The zeroth level supplies a large family of clopen sets.
The limit level is a nowhere dense Gδ copy of the whole cube and
gives a tightness obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.ArrayCube

variable (R : Rules)

/-- The full array cube occurs on the limit level. -/
@[expose] def topPoint (z : Grid) : Space R :=
  ⟨(∞, z), fun n h ↦ (OnePoint.infty_ne_coe n h).elim⟩

theorem containsCantor : ContainsCantorSet (Space R) := by
  have := uncountable_bits
  let e := Infinite.natEmbedding Bits
  let f : Bits → Space R := fun x ↦ topPoint R (fun p ↦ x (Function.invFun e p.1))
  have hc : Continuous f := (continuous_const.prodMk
    (continuous_pi (fun p : Bits × Bits ↦ continuous_apply (Function.invFun e p.1)))).subtype_mk _
  refine ⟨f, (hc.isClosedEmbedding ?_).isEmbedding⟩
  intro x y he
  funext n
  have hx := congrArg (fun u ↦ u.val.2 (e n, e n)) he
  simpa only [f, topPoint, Function.leftInverse_invFun e.injective n] using hx

theorem not_almostP : ¬ AlmostPSpace (Space R) := by
  intro h
  let W (n : ℕ) := {x : Space R | x.val.1 ≠ ↑n}
  have ho (n) : IsOpen (W n) := isClosed_singleton.isOpen_compl.preimage continuous_subtypeVal.fst
  have hn : (⋂ n, W n).Nonempty :=
    ⟨topPoint R (fun _ ↦ false), mem_iInter.mpr fun n ↦ OnePoint.infty_ne_coe n⟩
  obtain ⟨n, z, hz, F, hs⟩ := finite_cylinder isOpen_interior
    (h _ (IsGδ.iInter fun n ↦ (ho n).isGδ) hn)
  exact mem_iInter.mp (interior_subset (hs z hz fun _ _ ↦ rfl)) n rfl

private noncomputable def toggle (n : ℕ) (a : Bits) : Grid :=
  open Classical in fun p ↦ if p.2 = a then !(p.1 n) else p.1 n

private theorem valid_toggle (n : ℕ) (a : Bits) : Valid R n (toggle n a) := by
  classical
  have ha (b : Bits) {c : Bits} (h : c ∈ exceptions n (toggle n a) b) : c = a :=
    by_contra fun hn ↦ h (by simp [toggle, hn])
  exact fun b ↦ R.mono (R.singleton n a) fun _ h ↦ ha b h

private theorem no_countable_local {x : Space R} {B : Set (Set (Space R))}
    (hb : Sapirovskii.IsLocalPiBase x B) (hc : B.Countable) : False := by
  classical
  have : Countable B := hc.to_subtype
  choose n z hz F hs using fun i : B ↦
    finite_cylinder (hb.1 _ i.property).1 (hb.1 _ i.property).2
  let C := ⋃ i, Prod.fst '' (F i : Set (Bits × Bits))
  have ht : C.Countable := countable_iUnion fun i ↦ (F i).countable_toSet.image _
  have := uncountable_bits
  obtain ⟨b, -, ho⟩ := not_subset.mp
    (show ¬ univ ⊆ C from fun h ↦ not_countable_univ (ht.mono h))
  let W := {u : Space R | u.val.2 (b, b) = x.val.2 (b, b)}
  have hcoord : Continuous (fun u : Space R ↦ u.val.2 (b, b)) :=
    (continuous_apply _).comp continuous_subtypeVal.snd
  have hw : IsOpen W := (isOpen_discrete ({x.val.2 (b, b)} : Set Bool)).preimage hcoord
  obtain ⟨V, hv, hvw⟩ := hb.2 W hw rfl
  let i : B := ⟨V, hv⟩
  have eq (y : Grid) (hy : Valid R (n i) y) : y (b, b) = x.val.2 (b, b) := by
    have he : point _ _ (valid_mix C (hz i) hy) ∈ W := hvw <| hs i _ _ fun p hp ↦ by
      have hm : p.1 ∈ C := mem_iUnion.mpr ⟨i, mem_image_of_mem _ hp⟩
      simp [mix, hm]
    simpa [W, point, mix, ho] using he
  have h0 := eq (fun p ↦ p.1 (n i)) (valid_default R _)
  have he := (eq _ (valid_toggle R (n i) b)).trans h0.symm
  simp [toggle] at he

theorem not_countablePiCharacter : ¬ CountablePiCharacter (Space R) := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out (standard R 0)
  exact no_countable_local R hb hc

theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint (Space R) := by
  rintro ⟨x, hx⟩
  refine no_countable_local R (x := x) ⟨?_, ?_⟩ (countable_singleton {x})
  · rintro _ rfl
    exact ⟨hx, singleton_nonempty _⟩
  exact fun _ _ hu ↦ ⟨{x}, rfl, singleton_subset_iff.mpr hu⟩

/-- The constant false string indexes a distinguished block. -/
@[expose] def zero : Bits := fun _ ↦ false

/-- Require a particular exception at level zero in the constant false block. -/
@[expose] def test (a : Bits) : Set (Space R) :=
  {x | x.val.1 = ↑(0 : ℕ) ∧ x.val.2 (zero, a) = true}

theorem test_clopen (a : Bits) : IsClopen (test R a) := by
  have h0 : IsClopen ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
    ⟨isClosed_singleton, open_level 0⟩
  exact (h0.preimage continuous_subtypeVal.fst).inter ((isClopen_discrete ({true} : Set Bool))
    |>.preimage ((continuous_apply (zero, a)).comp continuous_subtypeVal.snd))

theorem test_nonempty (a : Bits) : (test R a).Nonempty :=
  ⟨point 0 _ (valid_toggle R 0 a), rfl, by simp [point, toggle, zero]⟩

theorem test_injective : Function.Injective (test R) := by
  classical
  intro a b he
  let z := point 0 _ (valid_toggle R 0 a)
  have hz : z ∈ test R a := ⟨rfl, by simp [z, point, toggle, zero]⟩
  have ht : z ∈ test R b := he ▸ hz
  by_contra hn
  have hu := ht.2
  simp [z, point, toggle, zero, Ne.symm hn] at hu

theorem not_countablyManyClopenSets : ¬ CountablyManyClopenSets (Space R) := by
  intro h
  let f (a : Bits) : {U : Set (Space R) | IsClopen U} := ⟨test R a, test_clopen R a⟩
  exact not_countable_iff.mpr uncountable_bits (Function.Injective.countable (f := f)
    fun _ _ e ↦ test_injective R (congrArg Subtype.val e))

theorem not_countablyTight : ¬ CountablyTightSpace (Space R) := by
  classical
  let A (x : Space R) := {a : Bits | x.val.2 (a, a) = true}
  let S := {x : Space R | x.val.1 = ∞ ∧ (A x).Finite}
  let y := topPoint R fun _ ↦ true
  have hh : y ∈ closure S := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨V, hv, F, hs⟩ := cylinder (ho.mem_nhds hu)
    let z := topPoint R (fun p ↦ decide (p ∈ F))
    refine ⟨z, hs _ (mem_of_mem_nhds hv) ?_, rfl, ?_⟩
    · exact fun p hp ↦ decide_eq_true hp
    refine (F.finite_toSet.image Prod.fst).subset fun a ha ↦ ?_
    exact ⟨(a, a), of_decide_eq_true ha, rfl⟩
  intro h
  obtain ⟨C, hc, ht, hy⟩ := h.out _ _ hh
  have := uncountable_bits
  obtain ⟨b, -, hb⟩ := not_subset.mp (show ¬ univ ⊆ ⋃ x ∈ C, A x from fun h ↦
    not_countable_univ ((ht.biUnion fun x hx ↦ (hc hx).2.countable).mono h))
  have hv : Continuous (fun x : Space R ↦ x.val.2 (b, b)) :=
    (continuous_apply (b, b)).comp continuous_subtypeVal.snd
  have ho := (isOpen_discrete ({true} : Set Bool)).preimage hv
  obtain ⟨x, hx, hm⟩ := mem_closure_iff.mp hy _ ho rfl
  exact hb (mem_iUnion₂.mpr ⟨x, hm, hx⟩)

end TopologyByExample.ArrayCube
