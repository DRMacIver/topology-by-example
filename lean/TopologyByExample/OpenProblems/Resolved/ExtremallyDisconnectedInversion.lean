/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Data.ZMod.Basic
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031

/-!
# Inversion on extremally disconnected groups

A maximal open set disjoint from its inverse has closure disjoint from the closure
of its inverse. The complement of those two closures consists of fixed points of
inversion and contains the identity. Applied in the semiregularization, this gives
a neighbourhood on which inversion is continuous in the original topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ExtremallyDisconnectedInversion

open Set Topology ArhangelskiiTkachenkoGroups1 Semireg

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Inversion on an extremally disconnected Hausdorff topological group is locally the
identity at one. -/
theorem eventually_inv [T2Space G] [ExtremallyDisconnected G] [IsTopologicalGroup G] :
    ∀ᶠ x : G in 𝓝 1, x⁻¹ = x := by
  let P : Set (Set G) := {U | IsOpen U ∧ ∀ x ∈ U, x⁻¹ ∉ U}
  have chain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ b ∈ P, ∀ a ∈ c, a ⊆ b := by
    intro c hc hch
    refine ⟨⋃₀ c, ⟨isOpen_sUnion fun _ ha ↦ (hc ha).1, ?_⟩, fun _ ha ↦ subset_sUnion_of_mem ha⟩
    intro x hx hy
    obtain ⟨a, ha, hxa⟩ := mem_sUnion.mp hx
    obtain ⟨b, hb, hyb⟩ := mem_sUnion.mp hy
    rcases hch.total ha hb with h | h
    · exact (hc hb).2 x (h hxa) hyb
    · exact (hc ha).2 x hxa (h hyb)
  obtain ⟨A, ⟨ho, hd⟩, hmax⟩ := zorn_subset P chain
  let B := (fun x : G ↦ x⁻¹) ⁻¹' A
  have hd' : Disjoint A B := disjoint_left.mpr fun {x} ↦ hd x
  have hc := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd' ho
    (ho.preimage continuous_inv)
  have hflip (x : G) (hx : x ∈ closure A) : x⁻¹ ∈ closure B :=
    map_mem_closure continuous_inv hx fun y hy ↦ by simpa [B] using hy
  have ha : (1 : G) ∉ closure A := fun h ↦
    disjoint_left.mp hc h (by simpa using hflip 1 h)
  filter_upwards [isClosed_closure.isOpen_compl.mem_nhds ha,
    (isClosed_closure.isOpen_compl.preimage continuous_inv).mem_nhds
      (show (1 : G)⁻¹ ∈ (closure A)ᶜ by simpa using ha)] with x hx hy
  by_contra hne
  obtain ⟨U, V, hu, hv, hxu, hxv, dis⟩ := t2_separation (Ne.symm hne)
  let W := (U ∩ (closure A)ᶜ) ∩ (fun y : G ↦ y⁻¹) ⁻¹' (V ∩ (closure A)ᶜ)
  have hw : IsOpen W := (hu.inter isClosed_closure.isOpen_compl).inter
    ((hv.inter isClosed_closure.isOpen_compl).preimage continuous_inv)
  have hp : A ∪ W ∈ P := by
    refine ⟨ho.union hw, ?_⟩
    rintro y (hya | hyw) (hza | hzw)
    · exact hd _ hya hza
    · exact hzw.2.2 (by simpa using (subset_closure hya : y ∈ closure A))
    · exact hyw.2.2 (subset_closure hza)
    · exact disjoint_left.mp dis hzw.1.1 hyw.2.1
  exact hx (subset_closure (hmax hp subset_union_left
    (show x ∈ A ∪ W from Or.inr ⟨⟨hxu, hx⟩, hxv, hy⟩)))

omit [Group G] in
private theorem semiED [ExtremallyDisconnected G] : ExtremallyDisconnected (Semireg G) := by
  constructor
  intro U hu
  let V := toSemireg ⁻¹' U
  have hv : IsOpen V := hu.preimage continuous_toSemireg
  have he : closure U = ofSemireg ⁻¹' closure V := by
    refine Subset.antisymm (Semireg.closure_subset_closure hv) ?_
    intro x hx
    exact map_mem_closure continuous_toSemireg (show ofSemireg x ∈ closure V from hx)
      (fun _ hy ↦ hy)
  rw [he, ← (ExtremallyDisconnected.open_closure V hv).interior_eq]
  exact isOpen_interior_closure hv

omit [Group G] in
private theorem semiT2 [ExtremallyDisconnected G] [T2Space G] : T2Space (Semireg G) := by
  constructor
  intro x y hne
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation
    (show ofSemireg x ≠ ofSemireg y from fun he ↦ hne (congrArg toSemireg he))
  refine ⟨_, _, isOpen_interior_closure hu, isOpen_interior_closure hv,
    hu.subset_interior_closure hx, hv.subset_interior_closure hy, ?_⟩
  exact disjoint_left.mpr fun _ ha hb ↦ disjoint_left.mp
    (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd hu hv)
    (interior_subset ha) (interior_subset hb)

/-- TBE-OP-1489 reduces to its regular version TBE-OP-1117 by semiregularization. -/
theorem para_iff : At222ExtremallyDisconnectedHausdorffParaIsGroup ↔
    At222ExtremallyDisconnectedRegularParaIsGroup := by
  constructor
  · intro h G _ _ hp hr ht he
    exact h G hp inferInstance he
  · intro h G _ _ hp ht he
    have hm : ContinuousMul G := ⟨hp⟩
    have ht' : T2Space (Semireg G) := semiT2
    have he' : ExtremallyDisconnected (Semireg G) := semiED
    have hg : IsTopologicalGroup (Semireg G) :=
      h (Semireg G) continuous_mul inferInstance inferInstance he'
    have hi : ∀ᶠ x : G in 𝓝 1, x⁻¹ = x :=
      (continuous_toSemireg.tendsto (1 : G)).eventually
        (@eventually_inv (Semireg G) _ _ ht' he' hg)
    refine { continuous_inv := continuous_iff_continuousAt.mpr fun x ↦ ?_ }
    have hv : Continuous (fun y : G ↦ x⁻¹ * y * x⁻¹) := by fun_prop
    refine hv.continuousAt.congr ?_
    have hnear : ∀ᶠ y in 𝓝 x, (x⁻¹ * y)⁻¹ = x⁻¹ * y :=
      ((show Continuous (fun y ↦ x⁻¹ * y) by fun_prop).tendsto x).eventually
        (show ∀ᶠ y : G in 𝓝 (x⁻¹ * x), y⁻¹ = y by simpa using hi)
    filter_upwards [hnear] with y hy
    rw [← hy, mul_inv_rev, inv_inv, mul_inv_cancel_right]

open Cardinal

private theorem openBoolean [T2Space G] [ExtremallyDisconnected G] [IsTopologicalGroup G] :
    ∃ H : Subgroup G, IsOpen (H : Set G) ∧ IsMulCommutative H ∧ ∀ x : H, x * x = 1 := by
  let S : Set G := {x | x⁻¹ = x}
  have hs : S ∈ 𝓝 1 := eventually_inv
  have hmul : (fun p : G × G ↦ p.1 * p.2) ⁻¹' S ∈ 𝓝 (1, 1) :=
    continuous_mul.continuousAt.preimage_mem_nhds (by simpa using hs)
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hmul
  let W := S ∩ U ∩ V
  have hw : W ∈ 𝓝 1 := Filter.inter_mem (Filter.inter_mem hs hu) hv
  have hcomm : W.Pairwise Commute := by
    intro x hx y hy _
    have he : (x * y)⁻¹ = x * y := hsub (mk_mem_prod hx.1.2 hy.2)
    rw [mul_inv_rev, show x⁻¹ = x from hx.1.1, show y⁻¹ = y from hy.1.1] at he
    exact he.symm
  let H := Subgroup.closure W
  have hc : IsMulCommutative H := Subgroup.isMulCommutative_closure hcomm
  refine ⟨H, H.isOpen_of_mem_nhds (Filter.mem_of_superset hw Subgroup.subset_closure), hc, ?_⟩
  have hi : ∀ x ∈ H, x⁻¹ = x := by
    intro x hx
    induction hx using Subgroup.closure_induction with
    | mem x h => exact h.1.1
    | one => exact inv_one
    | inv x _ h => exact congrArg Inv.inv h
    | mul x y hx hy h k =>
      rw [mul_inv_rev, h, k]
      exact setLike_mul_comm (s := H) hy hx
  intro x
  have he : x⁻¹ = x := Subtype.ext (hi _ x.property)
  simpa only [he] using inv_mul_cancel x

/-- TBE-OP-0555 and TBE-OP-0324 agree even though the latter specifies a Boolean group. -/
theorem boolean_iff : SetTheoreticFlagship.SimonExtremallyDisconnectedGroupAlephOne ↔
    TopologicalGroups.ArhangelskiiBooleanExtremallyDisconnectedSizeAlephOne := by
  constructor
  · rintro ⟨G, g, t, hg, ht, he, hn, hc⟩
    obtain ⟨H, ho, hcomm, hbool⟩ := openBoolean (G := G)
    let : CommGroup H := { (inferInstance : Group H) with mul_comm := mul_comm' }
    have hed : ExtremallyDisconnected H :=
      ExtremallyDisconnected.of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal
    have hnd : ¬ DiscreteTopology H := by
      intro h
      have h1 := ho.isOpenEmbedding_subtypeVal.isOpenMap _ (isOpen_discrete ({1} : Set H))
      rw [image_singleton] at h1
      exact hn ((MulAction.IsPretransitive.discreteTopology_iff G (1 : G)).mpr h1)
    have hinf : Infinite G := aleph0_le_mk_iff.mp (by rw [hc]; exact aleph0_lt_aleph_one.le)
    let D := Multiplicative (G →₀ ZMod 2)
    let : TopologicalSpace D := ⊥
    have hd : DiscreteTopology D := ⟨rfl⟩
    have hD : #D = ℵ₁ := by
      rw [mk_congr Multiplicative.toAdd, mk_finsupp_of_infinite, hc, max_eq_left]
      exact (mk_le_aleph0_iff.mpr inferInstance).trans aleph0_lt_aleph_one.le
    refine ⟨H × D, inferInstance, inferInstance, inferInstance, inferInstance, ?_, ?_,
      extremallyDisconnected_prod_iff_of_discreteTopology_right.mpr hed, ?_⟩
    · exact fun hd ↦ hnd (discreteTopology_of_prod_left (Y := D))
    · rintro ⟨x, y⟩
      refine Prod.ext (hbool x) ?_
      change Multiplicative.ofAdd (y.toAdd + y.toAdd) = Multiplicative.ofAdd 0
      congr 1
      ext i
      exact (show ∀ z : ZMod 2, z + z = 0 by decide) (y.toAdd i)
    · rw [mk_prod, lift_id, lift_id, hD]
      exact Cardinal.mul_eq_right aleph0_lt_aleph_one.le
        ((mk_subtype_le _).trans hc.le) (mk_ne_zero _)
  · rintro ⟨G, g, t, hg, ht, hn, -, he, hc⟩
    exact ⟨G, g.toGroup, t, hg, ht, he, hn, hc⟩

end TopologyByExample.OpenProblems.Resolved.ExtremallyDisconnectedInversion
