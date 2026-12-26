/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Spaces.Presentation.FiveCone

/-!
# Adjoining a simply connected open set along a contractible intersection

A homotopy in the union between two loops in the first open set can be
replaced by one in that open set with the same boundary values. This uses
normality of the parameter square and imposes no separation condition on
the target. Surjectivity on fundamental groups follows by subdividing loops.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.ContractibleAttachmentPiOne

/-- Replace a map from a normal space by one landing in the first open set,
preserving prescribed values there on a closed subset. -/
theorem replaceMap {Y : Type*} [TopologicalSpace Y] {A B : Set Y}
    {Z : Type*} [TopologicalSpace Z] [NormalSpace Z]
    (ha : IsOpen A) (hb : IsOpen B) (hc : A ∪ B = univ)
    [ContractibleSpace (A ∩ B : Set Y)] {S : Set Z} (hS : IsClosed S)
    {f : Z → Y} (hf : Continuous f) (hfs : MapsTo f S A) :
    ∃ g : C(Z, A), ∀ z ∈ S, (g z).val = f z := by
  classical
  have hsub : S ∪ (f ⁻¹' B)ᶜ ⊆ f ⁻¹' A := by
    rintro z (hz | hz)
    · exact hfs hz
    · exact (show f z ∈ A ∪ B by rw [hc]; trivial).resolve_right hz
  obtain ⟨L, hL, h₀, h₁⟩ := normal_exists_closure_subset
    (hS.union (hb.preimage hf).isClosed_compl) (ha.preimage hf) hsub
  obtain ⟨R, hR, h₂, h₃⟩ := normal_exists_closure_subset isClosed_closure (ha.preimage hf) h₁
  obtain ⟨u, hu, hv, hw⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_closure hR.isClosed_compl (disjoint_left.mpr fun _ h k ↦ k (h₂ h))
  let t : Z → I := fun z ↦ ⟨u z, hw z⟩
  have ht : Continuous t := u.continuous.subtype_mk _
  obtain ⟨c, ⟨H⟩⟩ := id_nullhomotopic (A ∩ B : Set Y)
  let W := f ⁻¹' (A ∩ B)
  let g : Z → Y := fun z ↦
    if h : z ∈ W then (H (t z, ⟨f z, h⟩)).val else if z ∈ L then f z else c.val
  have left : EqOn g f L := by
    intro z hz
    have he : t z = 0 := Subtype.ext (hu (subset_closure hz))
    by_cases h : z ∈ W <;> simp [g, h, he, hz]
  have right : EqOn g (fun _ ↦ c.val) (closure R)ᶜ := by
    intro z hz
    have hR' : z ∉ R := fun h ↦ hz (subset_closure h)
    have hL' : z ∉ L := fun h ↦ hR' (h₂ (subset_closure h))
    have he : t z = 1 := Subtype.ext (hv hR')
    by_cases h : z ∈ W <;> simp [g, h, he, hL']
  have middle : ContinuousOn g W := by
    rw [continuousOn_iff_continuous_domRestrict]
    let k : W → (A ∩ B : Set Y) := fun w ↦ ⟨f w.val, w.property⟩
    have hk : Continuous k := (hf.comp continuous_subtypeVal).subtype_mk _
    have he : W.domRestrict g = fun w ↦ (H (t w.val, k w)).val := by
      funext w
      exact dite_eq_left w.property
    rw [he]
    exact continuous_subtypeVal.comp (H.continuous.comp
      ((ht.comp continuous_subtypeVal).prodMk hk))
  have cover : (L ∪ W) ∪ (closure R)ᶜ = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ closure R
    · by_cases h : f z ∈ B
      · exact Or.inl (Or.inr ⟨h₃ hz, h⟩)
      · exact Or.inl (Or.inl (h₀ (Or.inr h)))
    · exact Or.inr hz
  have hg : Continuous g := by
    rw [← continuousOn_univ, ← cover]
    have hW : IsOpen W := (ha.inter hb).preimage hf
    exact ((hf.continuousOn.congr left).union_of_isOpen middle hL hW).union_of_isOpen
      (continuous_const.continuousOn.congr right) (hL.union hW) isClosed_closure.isOpen_compl
  have hA (z : Z) : g z ∈ A := by
    dsimp [g]
    split
    · exact (H _).property.1
    split
    · exact h₁ (subset_closure ‹z ∈ L›)
    · exact c.property.1
  exact ⟨⟨fun z ↦ ⟨g z, hA z⟩, hg.subtype_mk _⟩, fun _ h ↦ left (h₀ (Or.inl h))⟩

variable {Y : Type} [TopologicalSpace Y] {A B : Set Y}

private theorem reflect (ha : IsOpen A) (hb : IsOpen B) (hc : A ∪ B = univ)
    [ContractibleSpace (A ∩ B : Set Y)] {a : A} {p q : Path a a}
    (H : Path.Homotopy (p.map continuous_subtypeVal) (q.map continuous_subtypeVal)) :
    p.Homotopic q := by
  let E : Set I := {0, 1}
  let S : Set (I × I) := Prod.fst ⁻¹' E ∪ Prod.snd ⁻¹' E
  have he : IsClosed E := isClosed_singleton.union isClosed_singleton
  have hs : IsClosed S := (he.preimage continuous_fst).union (he.preimage continuous_snd)
  have hS : MapsTo H S A := by
    rintro ⟨s, t⟩ ((hs | hs) | ht)
    · change s = 0 at hs
      rw [hs, H.apply_zero]
      exact (p t).property
    · change s = 1 at hs
      rw [hs, H.apply_one]
      exact (q t).property
    · rw [H.eq_fst s ht]
      exact (p t).property
  obtain ⟨g, hg⟩ := replaceMap ha hb hc hs H.continuous hS
  exact ⟨{
    toFun := g
    continuous_toFun := g.continuous
    map_zero_left := fun t ↦ Subtype.ext ((hg (0, t) (Or.inl (Or.inl rfl))).trans
      (H.apply_zero t))
    map_one_left := fun t ↦ Subtype.ext ((hg (1, t) (Or.inl (Or.inr rfl))).trans
      (H.apply_one t))
    prop' := fun s t ht ↦ Subtype.ext ((hg (s, t) (Or.inr ht)).trans (H.eq_fst s ht)) }⟩

/-- Adjoining a simply connected open set along a contractible intersection
preserves the fundamental group at each original point. -/
def equiv (ha : IsOpen A) (hb : IsOpen B) (hc : A ∪ B = univ)
    [SimplyConnectedSpace B] [ContractibleSpace (A ∩ B : Set Y)] (a : A) :
    FundamentalGroup A a ≃* FundamentalGroup Y a.val := by
  refine MulEquiv.ofBijective (FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ a)
    ⟨?_, Presentation.MapCone.cover_surjective ha hb hc
      (isPathConnected_iff_pathConnectedSpace.mpr inferInstance) a⟩
  rintro ⟨p⟩ ⟨q⟩
  refine Quotient.inductionOn₂ p q fun γ δ h ↦ ?_
  have hh : Path.Homotopic (γ.map continuous_subtypeVal) (δ.map continuous_subtypeVal) :=
    Path.Homotopic.Quotient.eq.mp (congrArg CategoryTheory.End.asHom h)
  exact congrArg CategoryTheory.End.of (Path.Homotopic.Quotient.eq.mpr (reflect ha hb hc hh.some))

/-- Two disjoint simply connected open sets can be adjoined successively
when each meets the original open set in a contractible intersection. -/
def equivTwo {C : Set Y} (ha : IsOpen A) (hb : IsOpen B) (hc : IsOpen C)
    (hd : Disjoint B C) (hu : A ∪ B ∪ C = univ)
    [SimplyConnectedSpace B] [SimplyConnectedSpace C]
    [ContractibleSpace (A ∩ B : Set Y)] [ContractibleSpace (A ∩ C : Set Y)] (a : A) :
    FundamentalGroup A a ≃* FundamentalGroup Y a.val := by
  let D := A ∪ B
  let f : D → Y := Subtype.val
  let e (S : Set Y) (hs : S ⊆ D) : (f ⁻¹' S) ≃ₜ S :=
    IsEmbedding.subtypeVal.homeomorphOfSubsetRange (by rwa [Subtype.range_val])
  have : SimplyConnectedSpace (f ⁻¹' B) :=
    (e B subset_union_right).toHomotopyEquiv.simplyConnectedSpace_iff.mpr inferInstance
  have : ContractibleSpace (f ⁻¹' A ∩ f ⁻¹' B : Set D) :=
    (e (A ∩ B) (inter_subset_left.trans subset_union_left)).contractibleSpace_iff.mpr
      inferInstance
  have : ContractibleSpace (D ∩ C : Set Y) := by
    rw [show D = A ∪ B from rfl, union_inter_distrib_right, hd.inter_eq, union_empty]
    infer_instance
  have h : f ⁻¹' A ∪ f ⁻¹' B = univ := eq_univ_of_forall fun x ↦ x.property
  let a' : f ⁻¹' A := ⟨⟨a.val, Or.inl a.property⟩, a.property⟩
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv (e A subset_union_left).toHomotopyEquiv
  let r : FundamentalGroup (f ⁻¹' A) a' ≃* FundamentalGroup A a :=
    E.fullyFaithfulFunctor.mulEquivEnd (FundamentalGroupoid.mk a')
  let s := equiv (ha.preimage continuous_subtypeVal) (hb.preimage continuous_subtypeVal) h a'
  exact r.symm.trans (s.trans (equiv (ha.union hb) hc hu a'.val))

end TopologyByExample.ContractibleAttachmentPiOne
