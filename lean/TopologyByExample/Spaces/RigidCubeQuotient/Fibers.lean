/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffClasses
import Mathlib.Order.Zorn

/-!
# Fiber cardinalities in quotients of cubes

Suppose at most one fiber of a quotient map varies in each coordinate, and uncountably many
coordinates are constant on every fiber. A homeomorphism of the quotient preserves the sizes
of the fibers. To compare two fibers, take the closure of the correspondence given by the
homeomorphism away from those fibers. The countable chain condition on the product makes this
closed correspondence one-to-one over the two fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.RigidCubeQuotient

variable {I B X : Type} [TopologicalSpace B]

/-- Outside countably many coordinates, replacing a single entry preserves the closure of
an open set. Take the union of the supports of a maximal disjoint family of cylinders. -/
private theorem closure_update [DecidableEq I] [DyadicSpace (I → B)] {U : Set (I → B)}
    (hU : IsOpen U) :
    ∃ S : Set I, S.Countable ∧ ∀ i ∉ S, ∀ b : B,
      MapsTo (fun x ↦ update x i b) (closure U) (closure U) := by
  classical
  let P (V : Set (I → B)) := V ⊆ U ∧ IsOpen V ∧ V.Nonempty ∧
    ∃ F : Finset I, ∀ i ∉ F, ∀ b : B, MapsTo (fun x ↦ update x i b) V V
  let families := {C : Set (Set (I → B)) | C ⊆ {V | P V} ∧ C.PairwiseDisjoint id}
  obtain ⟨C, ⟨hC, hd⟩, hmax⟩ := zorn_subset families fun c hc hchain ↦ by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun V hV ↦ (hc hV).1, ?_⟩, fun _ ↦ subset_sUnion_of_mem⟩
    exact (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun V hV ↦ (hc hV).2
  have hcov : closure (⋃₀ C) = closure U := by
    refine le_antisymm (closure_mono (sUnion_subset fun V hV ↦ (hC hV).1))
      (closure_minimal ?_ isClosed_closure)
    intro x hx
    by_contra h
    obtain ⟨F, u, hu, hsub⟩ :=
      isOpen_pi_iff.mp (hU.inter isClosed_closure.isOpen_compl) x ⟨hx, h⟩
    let V := (F : Set I).pi u
    have hxV : x ∈ V := fun j hj ↦ (hu j hj).2
    have hV : P V := by
      refine ⟨hsub.trans inter_subset_left,
        isOpen_set_pi F.finite_toSet (fun j hj ↦ (hu j hj).1), ⟨x, hxV⟩, F, ?_⟩
      intro i hi b y hy j hj
      change update y i b j ∈ u j
      rw [update_of_ne (show j ≠ i from fun e ↦ hi (e ▸ hj))]
      exact hy j hj
    have hins : insert V C ∈ families := by
      refine ⟨insert_subset hV hC, hd.insert fun W hW _ ↦ ?_⟩
      exact disjoint_left.mpr fun _ hy hz ↦ (hsub hy).2 (subset_closure (mem_sUnion_of_mem hz hW))
    have hVC : V ∈ C := hmax hins (subset_insert V C) (mem_insert V C)
    exact h (subset_closure (mem_sUnion_of_mem hxV hVC))
  have hc : C.Countable := CompactHausdorff.dyadic_ccc C
    (fun _ hV ↦ ⟨(hC hV).2.1, (hC hV).2.2.1⟩) hd
  choose F hF using fun V : C ↦ (hC V.property).2.2.2
  have : Countable C := hc.to_subtype
  refine ⟨⋃ V : C, (F V : Set I), countable_iUnion fun V ↦ (F V).countable_toSet, ?_⟩
  intro i hi b
  rw [← hcov]
  apply MapsTo.closure _ (continuous_id.update _ continuous_const)
  intro x hx
  obtain ⟨V, hV, hxV⟩ := mem_sUnion.mp hx
  exact mem_sUnion_of_mem (hF ⟨V, hV⟩ i (fun h ↦ hi (mem_iUnion.mpr ⟨⟨V, hV⟩, h⟩)) b hxV) hV

variable {q : (I → B) → X}

/-- A point in two open-set closures can be perturbed within the intersection to change
its image under the quotient. -/
private theorem perturb [Nontrivial B] [DyadicSpace (I → B)]
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    {U V : Set (I → B)} (hU : IsOpen U) (hV : IsOpen V) {x : I → B}
    (hx : x ∈ closure U) (hy : x ∈ closure V) :
    ∃ y ∈ closure U ∩ closure V, q y ≠ q x := by
  classical
  obtain ⟨D, hD, hq⟩ := hfree
  obtain ⟨S, hS, hs⟩ := closure_update hU
  obtain ⟨T, hT, ht⟩ := closure_update hV
  obtain ⟨i, hi, hi'⟩ := not_subset.mp (show ¬ D ⊆ S ∪ T from fun h ↦ hD ((hS.union hT).mono h))
  obtain ⟨b, hb⟩ := exists_ne (x i)
  refine ⟨update x i b, ⟨hs i (fun h ↦ hi' (.inl h)) b hx,
    ht i (fun h ↦ hi' (.inr h)) b hy⟩, fun he ↦ hb ?_⟩
  simpa using hq _ _ he i hi

variable [TopologicalSpace X] [CompactSpace B] [T2Space B]
  [Nontrivial B] [DyadicSpace (I → B)]

/-- The correspondence away from the two distinguished fibers. -/
private def offFiber (q : (I → B) → X) (h : X ≃ₜ X) (p : X) :
    Set ((I → B) × (I → B)) := {r | h (q r.1) = q r.2 ∧ q r.1 ≠ p}

/-- The closed correspondence projects onto the source cube. -/
private theorem exists_partner (hs : Surjective q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    (h : X ≃ₜ X) {p : X} {x : I → B} (hx : q x = p) :
    ∃ z, (x, z) ∈ closure (offFiber q h p) := by
  let C := Prod.fst '' closure (offFiber q h p)
  have hC : IsClosed C := (isClosed_closure.isCompact.image continuous_fst).isClosed
  have hxC : x ∈ C := by
    by_contra hxc
    obtain ⟨U, hU, hxU, hUc, -⟩ := exists_open_between_and_isCompact_closure
      isCompact_singleton hC.isOpen_compl (singleton_subset_iff.mpr hxc)
    replace hxU := singleton_subset_iff.mp hxU
    obtain ⟨y, ⟨hy, -⟩, hy'⟩ := perturb hfree hU hU (subset_closure hxU) (subset_closure hxU)
    obtain ⟨z, hz⟩ := hs (h (q y))
    have hyC : (y, z) ∈ offFiber q h p := ⟨hz.symm, fun he ↦ hy' (he.trans hx.symm)⟩
    have hyc : y ∈ C := ⟨(y, z), subset_closure hyC, rfl⟩
    exact hUc hy hyc
  obtain ⟨⟨_, z⟩, hz, rfl⟩ := hxC
  exact ⟨z, hz⟩

variable [T2Space X]

omit [CompactSpace B] [T2Space B] [Nontrivial B] [DyadicSpace (I → B)] in
/-- The original correspondence equation persists after taking the closure. -/
private theorem partner_eq (hq : Continuous q) {h : X ≃ₜ X} {p : X} {x z : I → B}
    (hz : (x, z) ∈ closure (offFiber q h p)) : h (q x) = q z := by
  have hclosed : IsClosed {r : (I → B) × (I → B) | h (q r.1) = q r.2} :=
    isClosed_eq (h.continuous.comp (hq.comp continuous_fst)) (hq.comp continuous_snd)
  exact closure_minimal (s := offFiber q h p) (fun _ hr ↦ hr.1) hclosed hz

/-- For each point in the target fiber there is at most one partner in the source fiber. -/
private theorem partner_unique (hq : Continuous q) (hs : Surjective q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    (hcut : ∀ x y z w, q x = q y → q z = q w → ∀ i : I, x i ≠ y i → z i ≠ w i → q x = q z)
    {h : X ≃ₜ X} {p : X} {x y z : I → B}
    (hx : q x = p) (hy : q y = p) (hxz : (x, z) ∈ closure (offFiber q h p))
    (hyz : (y, z) ∈ closure (offFiber q h p)) : x = y := by
  funext i
  by_contra hne
  have hvar : ∀ u v, q u = q v → u i ≠ v i → q u = p :=
    fun u v huv huv' ↦ (hcut u v x y huv (hx.trans hy.symm) i huv' hne).trans hx
  obtain ⟨V, hxV, hV, W, hyW, hW, hd⟩ := exists_open_nhds_disjoint_closure hne
  let cut (T : Set B) := {v : I → B | v i ∈ T}
  let U (T : Set B) := q ⁻¹' (h '' (q '' (cut T)ᶜ))ᶜ
  have hU (T : Set B) (hT : IsOpen T) : IsOpen (U T) := by
    have ht : IsOpen (cut T) := hT.preimage (continuous_apply i)
    exact (h.isClosedMap _ (hq.isClosedMap _ ht.isClosed_compl)).isOpen_compl.preimage hq
  have hz (T : Set B) (hT : IsOpen T) {a : I → B} (ha : a i ∈ T)
      (haz : (a, z) ∈ closure (offFiber q h p)) : z ∈ closure (U T) := by
    rw [mem_closure_iff]
    intro N hN hzN
    have ht : IsOpen (cut T) := hT.preimage (continuous_apply i)
    obtain ⟨⟨u, v⟩, ⟨hu, hv⟩, huv, hup⟩ :=
      mem_closure_iff.mp haz _ (ht.prod hN) ⟨ha, hzN⟩
    refine ⟨v, hv, ?_⟩
    rintro ⟨_, ⟨w, hw, rfl⟩, hwv⟩
    exact hup (hvar u w (h.injective (huv.trans hwv.symm)) (fun e ↦ hw (show w i ∈ T from e ▸ hu)))
  have hsub (T : Set B) : closure (U T) ⊆ q ⁻¹' (h '' (q '' cut (closure T))) := by
    have ht : IsClosed (cut (closure T)) := isClosed_closure.preimage (continuous_apply i)
    refine closure_minimal ?_ ((h.isClosedMap _ (hq.isClosedMap _ ht)).preimage hq)
    intro v hv
    obtain ⟨u, hu⟩ := hs (h.symm (q v))
    have huv : h (q u) = q v := (congrArg h hu).trans (h.apply_symm_apply _)
    have huT : u ∈ cut T := by
      by_contra hn
      exact hv ⟨q u, ⟨u, hn, rfl⟩, huv⟩
    exact ⟨q u, ⟨u, subset_closure huT, rfl⟩, huv⟩
  obtain ⟨v, ⟨hvV, hvW⟩, hvne⟩ :=
    perturb hfree (hU V hV) (hU W hW) (hz V hV hxV hxz) (hz W hW hyW hyz)
  obtain ⟨_, ⟨u, hu, rfl⟩, huv⟩ := hsub V hvV
  obtain ⟨_, ⟨w, hw, rfl⟩, hwv⟩ := hsub W hvW
  have huw : q u = p := hvar u w (h.injective (huv.trans hwv.symm)) (fun e ↦
    disjoint_left.mp hd (show u i ∈ closure V from hu) (e.symm ▸ hw))
  exact hvne (huv.symm.trans ((congrArg h (huw.trans hx.symm)).trans (partner_eq hq hxz)))

/-- Under the two coordinate conditions, the cardinality of a fiber cannot decrease. -/
private theorem fiber_card_le (hq : Continuous q) (hs : Surjective q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    (hcut : ∀ x y z w, q x = q y → q z = q w → ∀ i : I, x i ≠ y i → z i ≠ w i → q x = q z)
    (h : X ≃ₜ X) (p : X) : Cardinal.mk (q ⁻¹' {p}) ≤ Cardinal.mk (q ⁻¹' {h p}) := by
  choose f hf using fun x : q ⁻¹' {p} ↦ exists_partner hs hfree h (show q x = p from x.property)
  let g : (q ⁻¹' {p}) → (q ⁻¹' {h p}) := fun x ↦
    ⟨f x, (partner_eq hq (hf x)).symm.trans (congrArg h x.property)⟩
  apply Cardinal.mk_le_of_injective (f := g)
  intro x y he
  have hxy : f x = f y := congrArg Subtype.val he
  exact Subtype.ext (partner_unique hq hs hfree hcut x.property y.property
    (hf x) (hxy.symm ▸ hf y))

/-- If uncountably many coordinates are constant on each fiber, and each coordinate varies
on at most one fiber, every self-homeomorphism of the quotient preserves fiber cardinalities. -/
theorem fiber_card (hq : Continuous q) (hs : Surjective q)
    (hfree : ∃ D : Set I, ¬ D.Countable ∧ ∀ x y, q x = q y → ∀ i ∈ D, x i = y i)
    (hcut : ∀ x y z w, q x = q y → q z = q w → ∀ i : I, x i ≠ y i → z i ≠ w i → q x = q z)
    (h : X ≃ₜ X) (p : X) : Cardinal.mk (q ⁻¹' {p}) = Cardinal.mk (q ⁻¹' {h p}) := by
  apply le_antisymm (fiber_card_le hq hs hfree hcut h p)
  simpa using fiber_card_le hq hs hfree hcut h.symm (h p)

end TopologyByExample.RigidCubeQuotient
