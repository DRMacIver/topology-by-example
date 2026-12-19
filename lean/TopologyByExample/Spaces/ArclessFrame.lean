/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Topology.Separation.Connected

/-!
# An arcless frame with a fixed-point-free rotation

Choose two distinct points `p` and `q` of a continuum `K`. In the fourth power of
`K`, take all tuples with at least two entries equal to `p` and at least one equal
to `q`. This gives a copy of `K` along each edge between the first two nonzero
levels of the Boolean cube. The edges meet in a connected pattern. A four-cycle
of the coordinates moves every point, while each point is fixed by a nontrivial
transposition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArclessFrame

variable {K : Type*}

/-- The edge with coordinate `i` fixed at `q` and coordinate `j` free.
When the indices agree, the edge degenerates to a vertex. -/
def edge (p q : K) (i j : Fin 4) (t : K) : Fin 4 → K :=
  fun k ↦ if k = i then q else if k = j then t else p

/-- The union of the edges incident to the four vertices with one entry equal to `q`. -/
def carrier (p q : K) : Set (Fin 4 → K) := ⋃ i, ⋃ j, range (edge p q i j)

/-- The frame with its subspace topology. -/
abbrev Space (p q : K) := ↥(carrier p q)

/-- The vertex with coordinate `i` equal to `q` and all others equal to `p`. -/
def vertex (p q : K) (i : Fin 4) : Space p q :=
  ⟨edge p q i i p, mem_iUnion₂.mpr ⟨i, i, p, rfl⟩⟩

variable {p q : K}

instance (p q : K) : Nonempty (Space p q) := ⟨vertex p q 0⟩

/-- Two one-entry vertices are distinct if their indices differ. -/
theorem vertex_injective (hpq : p ≠ q) : Function.Injective (vertex p q) := by
  intro i j h
  by_contra hij
  have he := congrFun (congrArg Subtype.val h) i
  exact hpq (by simpa [vertex, edge, hij] using he.symm)

/-- The frame contains at least two points. -/
theorem nontrivial (hpq : p ≠ q) : Nontrivial (Space p q) :=
  ⟨vertex p q 0, vertex p q 1, (vertex_injective hpq).ne (by decide)⟩

private theorem two_entries (x : Space p q) :
    ∃ a b : Fin 4, a ≠ b ∧ x.val a = p ∧ x.val b = p := by
  have h : ∀ i j : Fin 4, ∃ a b : Fin 4, a ≠ b ∧ a ≠ i ∧ a ≠ j ∧ b ≠ i ∧ b ≠ j := by
    decide
  obtain ⟨i, j, t, ht⟩ := mem_iUnion₂.mp x.property
  obtain ⟨a, b, hab, hai, haj, hbi, hbj⟩ := h i j
  exact ⟨a, b, hab, by simp [← ht, edge, hai, haj], by simp [← ht, edge, hbi, hbj]⟩

variable [TopologicalSpace K]

private theorem continuous_edge (p q : K) (i j : Fin 4) : Continuous (edge p q i j) := by
  apply continuous_pi
  intro k
  unfold edge
  split_ifs <;> first | exact continuous_const | exact continuous_id

instance (p q : K) [CompactSpace K] : CompactSpace (Space p q) :=
  isCompact_iff_compactSpace.mp (isCompact_iUnion fun i ↦
    isCompact_iUnion fun j ↦ isCompact_range (continuous_edge p q i j))

omit [TopologicalSpace K] in
private theorem common_vertex (p q : K) (i j : Fin 4) :
    edge p q i j q = edge p q j i q := by
  funext k
  by_cases h : k = i <;> by_cases h' : k = j <;> simp [edge, h, h']

instance (p q : K) [PreconnectedSpace K] : ConnectedSpace (Space p q) := by
  let S (i : Fin 4) := ⋃ j, range (edge p q i j)
  have hc (i : Fin 4) : IsPreconnected (S i) := by
    refine isPreconnected_iUnion ⟨(vertex p q i).val, mem_iInter.mpr fun j ↦ ?_⟩
      (fun j ↦ isPreconnected_range (continuous_edge p q i j))
    exact ⟨p, by funext k; simp [vertex, edge]⟩
  apply isConnected_iff_connectedSpace.mp
  refine ⟨⟨_, (vertex p q 0).property⟩, IsPreconnected.iUnion_of_reflTransGen hc ?_⟩
  intro i j
  exact .single ⟨edge p q i j q, mem_iUnion.mpr ⟨j, q, rfl⟩,
    mem_iUnion.mpr ⟨i, q, common_vertex p q j i⟩⟩

private theorem continuous_coordinate (p q : K) (i : Fin 4) :
    Continuous fun x : Space p q ↦ x.val i :=
  (continuous_apply i).comp continuous_subtypeVal

instance (p q : K) [TotallyPathDisconnectedSpace K] :
    TotallyPathDisconnectedSpace (Space p q) :=
  ⟨fun _ _ h ↦ Subtype.ext (funext fun i ↦ TotallyPathDisconnectedSpace.eq_of_joined _ _
    (h.map (continuous_coordinate p q i)))⟩

/-- The frame is Polish when the original continuum is Polish. -/
theorem polishSpace (p q : K) [CompactSpace K] [PolishSpace K] : PolishSpace (Space p q) := by
  let := upgradeIsCompletelyMetrizable K
  infer_instance

omit [TopologicalSpace K] in
private theorem other_entries {x : Space p q} {k : Fin 4} (hk : x.val k ∉ ({p, q} : Set K))
    {l : Fin 4} (hl : l ≠ k) : x.val l ∈ ({p, q} : Set K) := by
  obtain ⟨i, j, t, ht⟩ := mem_iUnion₂.mp x.property
  have hkj : k = j := by
    by_contra h
    apply hk
    rw [← ht]
    by_cases hi : k = i <;> simp [edge, hi, h]
  rw [← ht]
  by_cases hi : l = i <;> simp [edge, hi, ← hkj, hl]

instance (p q : K) [T1Space K] [HasCountableDispersionSet K] :
    HasCountableDispersionSet (Space p q) := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := K)
  let E := insert p (insert q D)
  let C := {v : Fin 4 → K | ∀ i, v i ∈ E}
  have hc : C.Countable := countable_pi (fun _ ↦ (hd.insert q).insert p)
  refine ⟨Subtype.val ⁻¹' C, hc.preimage Subtype.val_injective, ?_⟩
  intro S hs hconn x hx y hy
  let U (i : Fin 4) : Set (Space p q) := {z | z.val i ∉ ({p, q} : Set K)}
  have ho (i : Fin 4) : IsOpen (U i) :=
    ((finite_singleton q).insert p).isClosed.isOpen_compl.preimage (continuous_coordinate p q i)
  have outside {z} (hz : z ∈ S) : ∃ i : Fin 4, z.val i ∉ E :=
    not_forall.mp (hs hz)
  have hu {z : Space p q} {i : Fin 4} (h : z.val i ∉ E) : z ∈ U i :=
    fun he ↦ h (by
      rcases he with h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h))
  obtain ⟨i, hi⟩ := outside hx
  have huS : S ⊆ U i := by
    refine hconn.subset_left_of_subset_union (ho i)
      (isOpen_biUnion (s := {k | k ≠ i}) fun j _ ↦ ho j) ?_ ?_ ⟨x, hx, hu hi⟩
    · refine disjoint_left.mpr fun z hz h ↦ ?_
      obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp h
      exact hj' (other_entries hz hj)
    · intro z hz
      obtain ⟨j, hj⟩ := outside hz
      by_cases h : j = i
      · exact Or.inl (h ▸ hu hj)
      · exact Or.inr (mem_iUnion₂.mpr ⟨j, h, hu hj⟩)
  refine Subtype.ext (funext fun k ↦ ?_)
  let f : Space p q → K := fun z ↦ z.val k
  have hf : IsPreconnected (f '' S) :=
    hconn.image _ (continuous_coordinate p q k).continuousOn
  suffices (f '' S).Subsingleton from this (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  by_cases hk : k = i
  · apply ht _ _ hf
    rintro _ ⟨z, hz, rfl⟩ hd'
    obtain ⟨j, hj⟩ := outside hz
    have hji : j = i := by
      by_contra h
      exact hu hj (other_entries (huS hz) h)
    exact hj (Or.inr (Or.inr ((hk.trans hji.symm) ▸ (show z.val k ∈ D from hd'))))
  · have hfin : (f '' S).Finite := (finite_singleton q).insert p |>.subset
      (image_subset_iff.mpr fun _ hz ↦ other_entries (huS hz) hk)
    intro a ha b hb
    by_contra h
    exact hf.infinite_of_nontrivial ⟨a, ha, b, hb, h⟩ hfin

/-- Reindex a tuple in the frame by any permutation of its coordinates. -/
def reindex (e : Equiv.Perm (Fin 4)) (x : Space p q) : Space p q :=
  ⟨x.val ∘ e, by
    obtain ⟨i, j, t, ht⟩ := mem_iUnion₂.mp x.property
    refine mem_iUnion₂.mpr ⟨e.symm i, e.symm j, t, ?_⟩
    rw [← ht]
    funext k
    simp only [edge, Function.comp_apply, e.eq_symm_apply]⟩

/-- Reindexing the coordinates is continuous for the subspace topology. -/
theorem continuous_reindex (e : Equiv.Perm (Fin 4)) :
    Continuous (reindex (p := p) (q := q) e) :=
  (continuous_pi fun i ↦ continuous_coordinate p q (e i)).subtype_mk _

/-- Permuting the coordinates gives a self-homeomorphism of the frame. -/
def permute (p q : K) (e : Equiv.Perm (Fin 4)) : Space p q ≃ₜ Space p q where
  toFun := reindex e
  invFun := reindex e.symm
  left_inv x := Subtype.ext (funext fun i ↦ congrArg x.val (e.apply_symm_apply i))
  right_inv x := Subtype.ext (funext fun i ↦ congrArg x.val (e.symm_apply_apply i))
  continuous_toFun := continuous_reindex e
  continuous_invFun := continuous_reindex e.symm

/-- The only tuples fixed by a four-cycle are constant, so none lie in the frame. -/
theorem rotate_ne (hpq : p ≠ q) (x : Space p q) : permute p q (finRotate 4) x ≠ x := by
  intro h
  have he (i : Fin 4) : x.val (finRotate 4 i) = x.val i := congrFun (congrArg Subtype.val h) i
  have hc (i : Fin 4) : x.val i = x.val 0 := by
    fin_cases i
    · rfl
    · exact he 0
    · exact (he 1).trans (he 0)
    · exact (he 2).trans ((he 1).trans (he 0))
  obtain ⟨i, j, t, ht⟩ := mem_iUnion₂.mp x.property
  have hi : x.val i = q := by simp [← ht, edge]
  obtain ⟨a, -, -, ha, -⟩ := two_entries x
  exact hpq (ha.symm.trans ((hc a).trans ((hc i).symm.trans hi)))

/-- The frame fails the fixed-point property. -/
theorem not_fixedPointProperty (hpq : p ≠ q) : ¬FixedPointProperty (Space p q) := by
  intro h
  obtain ⟨x, hx⟩ := h.out _ (permute p q (finRotate 4)).continuous
  exact rotate_ne hpq x hx

/-- A swap of two coordinates equal to `p` fixes any prescribed point but moves a vertex. -/
theorem exists_nonidentity_fixing (hpq : p ≠ q) (x : Space p q) :
    ∃ g : Space p q ≃ₜ Space p q, g x = x ∧ g ≠ Homeomorph.refl _ := by
  obtain ⟨a, b, hab, ha, hb⟩ := two_entries x
  refine ⟨permute p q (Equiv.swap a b), ?_, ?_⟩
  · refine Subtype.ext (funext fun i ↦ ?_)
    change x.val (Equiv.swap a b i) = x.val i
    by_cases hia : i = a
    · simp [hia, ha, hb]
    by_cases hib : i = b
    · simp [hib, ha, hb]
    rw [Equiv.swap_apply_of_ne_of_ne hia hib]
  · intro h
    have he := congrFun (congrArg Subtype.val (DFunLike.congr_fun h (vertex p q a))) a
    change (vertex p q a).val (Equiv.swap a b a) = (vertex p q a).val a at he
    exact hpq (by simpa [vertex, edge, hab.symm] using he)

/-- The frame has a nonidentity self-homeomorphism. -/
theorem not_rigidSpace (hpq : p ≠ q) : ¬RigidSpace (Space p q) := by
  intro h
  obtain ⟨g, -, hg⟩ := exists_nonidentity_fixing hpq (vertex p q 0)
  exact hg (h.out g)

end TopologyByExample.ArclessFrame
