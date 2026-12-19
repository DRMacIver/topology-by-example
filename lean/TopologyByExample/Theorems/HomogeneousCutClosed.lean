/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomogeneousCutSides

/-!
# Closed connected subsets of punctured homogeneous spaces

If two points on the same side of a cut cannot be joined by a closed connected set
avoiding the cut, we can move each outwards to a point of a fixed countable dense set.
Together with a third point on the opposite side these two points determine the cut.
Homogeneity would therefore make the entire space countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.HomogeneousCut

variable {X : Type*} [TopologicalSpace X]

private def JoinedOff (p x y : X) : Prop :=
  ∃ K : Set X, IsClosed K ∧ IsPreconnected K ∧ x ∈ K ∧ y ∈ K ∧ p ∉ K

private def Witness (p d e f : X) : Prop :=
  ¬ JoinedOff p d e ∧ ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧
    A ∪ B = {p}ᶜ ∧ d ∈ A ∧ e ∈ A ∧ f ∈ B

private theorem same_side {p x : X} {A B S : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hd : Disjoint A B) (hu : A ∪ B = {p}ᶜ)
    (hs : IsPreconnected S) (hp : p ∉ S) (hx : x ∈ S) (hxa : x ∈ A) : S ⊆ A := by
  have hcov : S ⊆ A ∪ B := by
    rw [hu]
    exact fun z hz e ↦ hp ((show z = p from e) ▸ hz)
  have hi : S ∩ (A ∩ B) = ∅ := by rw [disjoint_iff_inter_eq_empty.mp hd, inter_empty]
  exact (isPreconnected_iff_subset_of_disjoint.mp hs A B ha hb hcov hi).resolve_right
    fun h ↦ disjoint_left.mp hd hxa (h hx)

private theorem oriented_sides {p x : X} (hxp : x ≠ p)
    (hs : ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = {p}ᶜ) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧ A ∪ B = {p}ᶜ ∧ x ∈ A ∧ B.Nonempty := by
  obtain ⟨A, B, ha, hb, hA, hB, hd, hu⟩ := hs
  rcases hu.symm.subset hxp with hx | hx
  · exact ⟨A, B, ha, hb, hd, hu, hx, hB.nonempty⟩
  exact ⟨B, A, hb, ha, hd.symm, (union_comm ..).trans hu, hx, hA.nonempty⟩

section
variable [PreconnectedSpace X]

private theorem closed_side {p : X} {A B : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hd : Disjoint A B) (hu : A ∪ B = {p}ᶜ) :
    IsClosed (insert p B) ∧ IsPreconnected (insert p B) := by
  refine ⟨?_, isPreconnected_insert_of_separatedPair hu
    ⟨hd.closure_right ha, hd.symm.closure_right hb⟩⟩
  have he : insert p B = Aᶜ := by
    ext z
    constructor
    · rintro (rfl | hz) ha'
      · exact hu.subset (Or.inl ha') rfl
      exact disjoint_left.mp hd ha' hz
    intro hz
    by_cases he : z = p
    · exact Or.inl he
    exact Or.inr ((hu.symm.subset he).resolve_left hz)
  rw [he]
  exact ha.isClosed_compl

private theorem witness_unique {p q d e f : X} (hp : Witness p d e f)
    (hq : Witness q d e f) : p = q := by
  obtain ⟨hn, A, B, ha, hb, hd, hu, hda, hea, hfb⟩ := hp
  obtain ⟨hn', C, D, hc, hD, hd', hu', hdc, hec, hfd⟩ := hq
  -- Each cut lies on the closed side of the other containing d and e.
  have hqa : q ∈ insert p A := by
    obtain ⟨hcl, hcon⟩ := closed_side hb ha hd.symm ((union_comm ..).trans hu)
    by_contra h
    exact hn' ⟨_, hcl, hcon, Or.inr hda, Or.inr hea, h⟩
  have hpc : p ∈ insert q C := by
    obtain ⟨hcl, hcon⟩ := closed_side hD hc hd'.symm ((union_comm ..).trans hu')
    by_contra h
    exact hn ⟨_, hcl, hcon, Or.inr hdc, Or.inr hec, h⟩
  by_contra hpq
  -- The closed side containing f would connect p to f without passing through q.
  have hqB : q ∉ insert p B := fun h ↦ disjoint_left.mp hd
    (hqa.resolve_left (Ne.symm hpq)) (h.resolve_left (Ne.symm hpq))
  have hsub := same_side hc hD hd' hu' (closed_side ha hb hd hu).2 hqB
    (mem_insert p B) (hpc.resolve_left hpq)
  exact disjoint_left.mp hd' (hsub (Or.inr hfb)) hfd

private theorem dense_point_beyond {p x : X} {D : Set X} (hD : Dense D) (hpx : p ≠ x)
    (hs : ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = {x}ᶜ) : ∃ d ∈ D, JoinedOff p x d := by
  obtain ⟨A, B, ha, hb, hd, hu, hpa, hB⟩ := oriented_sides hpx hs
  obtain ⟨d, hdD, hdB⟩ := hD.exists_mem_open hb hB
  obtain ⟨hcl, hcon⟩ := closed_side ha hb hd hu
  exact ⟨d, hdD, _, hcl, hcon, mem_insert x B, Or.inr hdB,
    fun h ↦ disjoint_left.mp hd hpa (h.resolve_left hpx)⟩

private theorem exists_witness {p x y : X} {S D : Set X} (hD : Dense D)
    (htwo : ∀ a : X, ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = {a}ᶜ)
    (hs : IsPreconnected S) (hx : x ∈ S) (hy : y ∈ S) (hp : p ∉ S) (hn : ¬ JoinedOff p x y) :
    ∃ d ∈ D, ∃ e ∈ D, ∃ f ∈ D, Witness p d e f := by
  have hpx : p ≠ x := fun h ↦ hp (h.symm ▸ hx)
  have hpy : p ≠ y := fun h ↦ hp (h.symm ▸ hy)
  obtain ⟨A, B, ha, hb, hd, hu, hxa, hB⟩ := oriented_sides hpx.symm (htwo p)
  have hya := same_side ha hb hd hu hs hp hx hxa hy
  obtain ⟨d, hdD, K, hK, hk, hxK, hdK, hpK⟩ := dense_point_beyond hD hpx (htwo x)
  obtain ⟨e, heD, L, hL, hl, hyL, heL, hpL⟩ := dense_point_beyond hD hpy (htwo y)
  obtain ⟨f, hfD, hfB⟩ := hD.exists_mem_open hb hB
  refine ⟨d, hdD, e, heD, f, hfD, ?_, A, B, ha, hb, hd, hu,
    same_side ha hb hd hu hk hpK hxK hxa hdK, same_side ha hb hd hu hl hpL hyL hya heL, hfB⟩
  rintro ⟨M, hM, hm, hdM, heM, hpM⟩
  apply hn
  exact ⟨_, (hM.union hK).union hL, (hm.union d hdM hdK hk).union e (Or.inl heM) heL hl,
    Or.inl (Or.inr hxK), Or.inr hyL, fun h ↦ h.elim (fun h' ↦ h'.elim hpM hpK) hpL⟩

end

/-- Points in a connected subset of a puncture lie together in a closed connected subset
of the ambient space avoiding the deleted point. -/
public theorem closed_hull [SeparableSpace X] [HomogeneousSpace X]
    [CutPointSpace X] [Uncountable X]
    (htwo : ∀ p : X, ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = ({p} : Set X)ᶜ)
    {p x y : X} {S : Set X} (hs : IsPreconnected S) (hx : x ∈ S) (hy : y ∈ S) (hp : p ∉ S) :
    ∃ K : Set X, IsClosed K ∧ IsPreconnected K ∧ x ∈ K ∧ y ∈ K ∧ p ∉ K := by
  by_contra hn
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense X
  refine no_countable_triples D hDc Witness ?_ witness_unique
  intro q
  obtain ⟨g, rfl⟩ := HomogeneousSpace.out p q
  have hg : g p ∉ g '' S := by
    rintro ⟨z, hz, he⟩
    exact hp (g.injective he ▸ hz)
  refine exists_witness hD htwo (hs.image g g.continuous.continuousOn)
    (mem_image_of_mem g hx) (mem_image_of_mem g hy) hg ?_
  rintro ⟨K, hK, hk, hxK, hyK, hpK⟩
  exact hn ⟨_, hK.preimage g.continuous, g.isPreconnected_preimage.mpr hk, hxK, hyK, hpK⟩

end TopologyByExample.HomogeneousCut
