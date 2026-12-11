/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionQuillenCone
public import TopologyByExample.Wip.FiniteT0ReductionQuillenJoin

/-!
# Deletion of a vertex with a contractible link

A vertex link in an order complex is the join of its strict lower and upper
realizations. A contractible strict lower realization makes the link
contractible. Its cone, the closed star, deformation retracts onto the link,
so deleting the vertex preserves the homotopy type of the realization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.McCord.Realization

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- The join of two comparable disjoint faces is contractible if the first face
is contractible and the second is nonempty. -/
theorem contractibleSpace_supported_union_of_contractible_left {s t : Set α}
    [ContractibleSpace ↑(supported s)] [Nonempty ↑(supported t)]
    (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a) (hst : Disjoint s t) :
    ContractibleSpace ↑(supported (s ∪ t)) := by
  let L := ↑(supported s)
  let U := ↑(supported t)
  let J := ↑(supported (s ∪ t))
  let : CompactSpace L := isCompact_iff_compactSpace.mp (isCompact_supported s)
  let : CompactSpace U := isCompact_iff_compactSpace.mp (isCompact_supported t)
  let : T2Space (Realization α) := t2Space_realization
  let P : C(I × L × U, J) := joinMap hcomp
  have hP : Function.Surjective P := joinMap_surjective hcomp hst
  have hk (a b : I × L × U) : P a = P b ↔
      a.1 = b.1 ∧ (a.1 = 1 ∨ a.2.1 = b.2.1) ∧ (a.1 = 0 ∨ a.2.2 = b.2.2) :=
    joinMap_eq_iff hcomp hst a b
  obtain ⟨c, ⟨K⟩⟩ := id_nullhomotopic L
  let q : C(I × I × L × U, I × J) :=
    ⟨fun p ↦ (p.1, P p.2), continuous_fst.prodMk (P.continuous.comp continuous_snd)⟩
  have qs : Function.Surjective q := by
    rintro ⟨i, x⟩
    obtain ⟨w, rfl⟩ := hP x
    exact ⟨(i, w), rfl⟩
  let hq := IsQuotientMap.of_surjective_continuous qs q.continuous
  let A : C(I × I × L × U, J) :=
    ⟨fun p ↦ P (p.2.1, K (p.1, p.2.2.1), p.2.2.2), by
      exact P.continuous.comp ((continuous_fst.comp continuous_snd).prodMk
        ((K.continuous.comp (continuous_fst.prodMk
          (continuous_fst.comp (continuous_snd.comp continuous_snd)))).prodMk
          (continuous_snd.comp (continuous_snd.comp continuous_snd))))⟩
  let B : C(I × I × L × U, J) :=
    ⟨fun p ↦ P (intervalMul (σ p.1, p.2.1), c, p.2.2.2), by
      exact P.continuous.comp ((intervalMul.continuous.comp
        ((unitInterval.continuous_symm.comp continuous_fst).prodMk
          (continuous_fst.comp continuous_snd))).prodMk
            (continuous_const.prodMk
              (continuous_snd.comp (continuous_snd.comp continuous_snd))))⟩
  have hfA : Function.FactorsThrough A q := by
    rintro ⟨u, a⟩ ⟨v, b⟩ he
    have huv : u = v := congrArg Prod.fst he
    subst v
    obtain ⟨h₁, h₂, h₃⟩ := (hk a b).mp (congrArg Prod.snd he)
    exact (hk _ _).mpr ⟨h₁, h₂.imp_right (congrArg (fun z ↦ K (u, z))), h₃⟩
  have hfB : Function.FactorsThrough B q := by
    rintro ⟨u, a⟩ ⟨v, b⟩ he
    have huv : u = v := congrArg Prod.fst he
    subst v
    obtain ⟨h₁, _, h₃⟩ := (hk a b).mp (congrArg Prod.snd he)
    exact (hk _ _).mpr ⟨congrArg (fun t ↦ intervalMul (σ u, t)) h₁, Or.inr rfl,
      h₃.imp_left fun h ↦ by rw [h, intervalMul_zero_right]⟩
  let A' := hq.lift A hfA
  let B' := hq.lift B hfB
  have hA (i : I) (x : I × L × U) : A' (i, P x) = A (i, x) :=
    DFunLike.congr_fun (hq.lift_comp A hfA) (i, x)
  have hB (i : I) (x : I × L × U) : B' (i, P x) = B (i, x) :=
    DFunLike.congr_fun (hq.lift_comp B hfB) (i, x)
  let middle : C(J, J) := A'.comp ⟨fun z ↦ (1, z), continuous_const.prodMk continuous_id⟩
  let default : U := Classical.choice ‹Nonempty ↑(supported t)›
  let D₀ : (ContinuousMap.id J).Homotopy middle := {
    toContinuousMap := A'
    map_zero_left z := by
      obtain ⟨⟨u, l, r⟩, rfl⟩ := hP z
      change A' (0, P (u, l, r)) = P (u, l, r)
      rw [hA]
      change P (u, K (0, l), r) = P (u, l, r)
      rw [K.apply_zero]
      rfl
    map_one_left _ := rfl }
  let D₁ : middle.Homotopy (ContinuousMap.const J (P (0, c, default))) := {
    toContinuousMap := B'
    map_zero_left z := by
      obtain ⟨⟨u, l, r⟩, rfl⟩ := hP z
      change B' (0, P (u, l, r)) = A' (1, P (u, l, r))
      rw [hB, hA]
      change P (intervalMul (σ 0, u), c, r) = P (u, K (1, l), r)
      rw [unitInterval.symm_zero, intervalMul_one_left, K.apply_one]
      rfl
    map_one_left z := by
      obtain ⟨⟨u, l, r⟩, rfl⟩ := hP z
      change B' (1, P (u, l, r)) = P (0, c, default)
      rw [hB]
      change P (intervalMul (σ 1, u), c, r) = P (0, c, default)
      rw [unitInterval.symm_one, intervalMul_zero_left]
      exact (hk _ _).mpr ⟨rfl, Or.inr rfl, Or.inl rfl⟩ }
  exact (contractible_iff_id_nullhomotopic J).2 ⟨P (0, c, default), ⟨D₀.trans D₁⟩⟩

assert_standard_axioms contractibleSpace_supported_union_of_contractible_left

open scoped Classical in
/-- A vertex gives a supported point whenever it belongs to the support set. -/
def supportedVertex {s : Set α} {a : α} (ha : a ∈ s) : ↑(supported s) :=
  ⟨vertex a, fun b hb ↦ by
    have hne : b ≠ a := fun e ↦ hb (e.symm ▸ ha)
    simp [vertex_weight, hne]⟩

open scoped Classical in
/-- A point supported on a singleton is its vertex. -/
theorem eq_supportedVertex_singleton (a : α) (w : ↑(supported ({a} : Set α))) :
    w = supportedVertex (mem_singleton a) := by
  apply Subtype.ext
  apply eq_of_forall_weight_eq
  intro b
  by_cases hb : b = a
  · subst b
    have hsum := w.val.sum_weight
    rw [← Finset.sum_eq_single a (fun b _ hb ↦ w.property b hb)
      (fun hh ↦ (hh (Finset.mem_univ a)).elim)]
    simpa [supportedVertex, vertex_weight] using hsum
  · simp [supportedVertex, vertex_weight, hb, w.property b hb]

/-- The vertex link is contractible if the strict lower realization is. -/
theorem contractibleSpace_supported_link_of_lower (a : α) [Fintype (Iio a)]
    (h : ContractibleSpace (Realization (Iio a))) :
    ContractibleSpace ↑(supported (Iio a ∪ Ioi a)) := by
  have := (Homeomorph.contractibleSpace_iff (supportedHomeomorph (Iio a))).mp h
  by_cases hu : (Ioi a).Nonempty
  · obtain ⟨b, hb⟩ := hu
    have : Nonempty ↑(supported (Ioi a)) := ⟨supportedVertex hb⟩
    exact contractibleSpace_supported_union_of_contractible_left
      (fun _ ha _ hb ↦ Or.inl (ha.le.trans hb.le))
      (disjoint_left.mpr fun _ ha hb ↦ ha.not_ge hb.le)
  · rwa [not_nonempty_iff_eq_empty.mp hu, union_empty]

open scoped Classical in
/-- Deleting a vertex with contractible link preserves the homotopy type of the
order realization. -/
def homotopyEquivDeleteOfContractibleLink (a : α) [Fintype ↑(({a} : Set α)ᶜ)]
    (h : ContractibleSpace ↑(supported (Iio a ∪ Ioi a))) :
    Realization α ≃ₕ Realization ↑(({a} : Set α)ᶜ) := by
  let l : Set α := Iio a ∪ Ioi a
  let s : Set α := l ∪ {a}
  let A := supported s
  let B := supported (({a} : Set α)ᶜ)
  have hlink : A ∩ B = supported l := by
    ext w
    constructor
    · rintro ⟨hw, hw'⟩ b hb
      by_cases hba : b = a
      · exact hw' b (by simpa using hba)
      · exact hw b (by simp [s, hb, hba])
    · intro hw
      refine ⟨fun b hb ↦ hw b (fun hbl ↦ hb (Or.inl hbl)), fun b hb ↦ ?_⟩
      have hba : b = a := by simpa using hb
      subst b
      exact hw a (by simp [l])
  have hcov : A ∪ B = univ := by
    apply eq_univ_of_forall
    intro w
    by_cases hwa : w.weight a = 0
    · exact Or.inr fun b hb ↦ (show b = a by simpa using hb) ▸ hwa
    · apply Or.inl
      intro b hb
      by_contra hwb
      have hc := w.weight_comparable (lt_of_le_of_ne (w.weight_nonneg a) (Ne.symm hwa))
        (lt_of_le_of_ne (w.weight_nonneg b) (Ne.symm hwb))
      rcases hc with hab | hba
      · rcases hab.eq_or_lt with hab | hab
        · exact hb (Or.inr hab.symm)
        · exact hb (Or.inl (Or.inr hab))
      · rcases hba.eq_or_lt with hba | hba
        · exact hb (Or.inr hba)
        · exact hb (Or.inl (Or.inl hba))
  let e : ↑(A ∩ B) ≃ₜ ↑(supported l) := Homeomorph.setCongr hlink
  let : ContractibleSpace ↑(supported l) := h
  let : ContractibleSpace ↑(A ∩ B) := (Homeomorph.contractibleSpace_iff e).mpr inferInstance
  let : CompactSpace (Realization α) := compactSpace_realization
  let : CompactSpace ↑(A ∩ B) := isCompact_iff_compactSpace.mp
    ((isClosed_supported s).inter (isClosed_supported _)).isCompact
  let : T2Space (Realization α) := t2Space_realization
  let z := supportedVertex (mem_singleton a)
  let : Nonempty ↑(supported ({a} : Set α)) := ⟨z⟩
  have hc (b : α) (hb : b ∈ l) (d : α) (hd : d ∈ ({a} : Set α)) : b ≤ d ∨ d ≤ b := by
    obtain rfl := hd
    exact hb.elim (fun h ↦ Or.inl h.le) (fun h ↦ Or.inr h.le)
  have hd : Disjoint l ({a} : Set α) := disjoint_left.mpr fun b hb hba ↦ by
    obtain rfl := hba
    simp [l] at hb
  let P : C(I × ↑(A ∩ B), A) :=
    (joinMap hc).comp ⟨fun p ↦ (p.1, e p.2, z),
      continuous_fst.prodMk ((e.continuous.comp continuous_snd).prodMk continuous_const)⟩
  have hs : Function.Surjective P := by
    intro x
    obtain ⟨⟨r, v, w⟩, h⟩ := joinMap_surjective hc hd x
    rw [eq_supportedVertex_singleton a w] at h
    exact ⟨(r, e.symm v), by simpa [P] using h⟩
  have hk (p q : I × ↑(A ∩ B)) :
      P p = P q ↔ p.1 = q.1 ∧ (p.1 = 1 ∨ p.2 = q.2) := by
    change joinMap hc (p.1, e p.2, z) = joinMap hc (q.1, e q.2, z) ↔ _
    simp only [joinMap_eq_iff hc hd, e.injective.eq_iff, or_true, and_true]
  let inclusion : C(↑(A ∩ B), A) :=
    ⟨fun w ↦ ⟨w.val, w.property.1⟩, continuous_subtypeVal.subtype_mk _⟩
  have hbase : coneBase P = inclusion := by
    apply ContinuousMap.ext
    intro x
    apply Subtype.ext
    apply eq_of_forall_weight_eq
    intro b
    rw [coneBase_apply]
    change (joinMap hc (0, e x, z)).val.weight b = x.val.weight b
    simp [joinMap_weight, e, Homeomorph.setCongr]
  let certificate := exists_coneDeformation P hs hk
  let r := certificate.choose
  let hD := certificate.choose_spec.2
  let D := hD.choose.cast rfl (congrArg (fun p ↦ p.comp r) hbase)
  let E : Realization α ≃ₕ B :=
    homotopyEquivGlueClosedRetraction (isClosed_supported s) (isClosed_supported _) hcov
      r D (fun t x hx ↦ by
        change hD.choose (t, x) = x
        have heq : coneBase P ⟨x.val, x.property, hx⟩ = x := by rw [hbase]; rfl
        have he := hD.choose_spec t ⟨x.val, x.property, hx⟩
        simpa only [heq] using he)
  exact E.trans (supportedHomeomorph (({a} : Set α)ᶜ)).symm.toHomotopyEquiv

/-- Deleting a vertex with contractible strict lower realization preserves
the homotopy type of the order realization. -/
def homotopyEquivDeleteOfContractibleLower (a : α)
    [Fintype (Iio a)] [Fintype ↑(({a} : Set α)ᶜ)]
    (h : ContractibleSpace (Realization (Iio a))) :
    Realization α ≃ₕ Realization ↑(({a} : Set α)ᶜ) :=
  homotopyEquivDeleteOfContractibleLink a (contractibleSpace_supported_link_of_lower a h)

assert_standard_axioms homotopyEquivDeleteOfContractibleLink
assert_standard_axioms homotopyEquivDeleteOfContractibleLower

end TopologyByExample.McCord.Realization
