/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.OldCpCosmic
public import TopologyByExample.OpenProblems.Resolved.CpLower
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.Tactic

/-!
# Upper bounds for the projective class of iterated function spaces

We say that a space has a representation of level `n` if it is a continuous image of a subset of a
Polish space whose complement belongs to `Sig n`. If `F` and `C_p(F)` have representations of level
`n`, then `C_p(C_p(F))` has a representation of level `n + 1`.

A continuous function `u` on `C_p(F)` is described by the preimages of the sets of a countable base
of the line. Each preimage is a countable union of basic open sets, and a basic open set of `C_p(F)`
is given by finitely many points of `F` and finitely many basic open sets of the line. So `u` is
given by a sequence of points of `F` and natural numbers. Such a sequence describes a function if
and only if for every point of `C_p(F)` there is a real number that belongs to the prescribed basic
sets, which is a condition of the next level.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.CpProjectiveClass

/-- Continuous images of subsets of Polish spaces whose complements have level `n`. -/
def Rep (n : ℕ) (E : Type) [TopologicalSpace E] : Prop :=
  ∃ (P : Type) (_ : TopologicalSpace P) (A : Set P) (q : A → E),
    PolishSpace P ∧ Sig n P Aᶜ ∧ Continuous q ∧ Surjective q

variable {E F : Type} [TopologicalSpace E] [TopologicalSpace F] {n : ℕ}

/-- Continuous images of represented spaces are represented. -/
theorem Rep.map (h : Rep n E) {f : E → F} (hf : Continuous f) (hs : Surjective f) : Rep n F := by
  obtain ⟨P, _, A, q, hP, hA, hq, hqs⟩ := h
  exact ⟨P, _, A, f ∘ q, hP, hA, hf.comp hq, hs.comp hqs⟩

/-- The levels of representations increase. -/
theorem Rep.succ (h : Rep n E) : Rep (n + 1) E := by
  obtain ⟨P, _, A, q, hP, hA, hq, hqs⟩ := h
  borelize P
  exact ⟨P, _, A, q, hP, hA.succ, hq, hqs⟩

/-- A representation of level `n` is an image of a set of level `n + 1`. -/
theorem Rep.img (h : Rep n E) : Img (n + 1) E := by
  obtain ⟨P, _, A, q, hP, hA, hq, hqs⟩ := h
  borelize P
  exact ⟨P, _, A, q, hP, .of_compl hA, hq, hqs⟩

/-- Polish spaces have representations of level zero. -/
theorem Rep.of_polish [PolishSpace E] : Rep 0 E := by
  borelize E
  exact ⟨E, _, univ, Subtype.val, inferInstance, .of_measurable MeasurableSet.univ.compl,
    continuous_subtypeVal, fun x ↦ ⟨⟨x, mem_univ x⟩, rfl⟩⟩

/-- The test that a union of basic sets contains a point. The numbers `ν k` are the lengths of the
descriptions, and `φ k i` consists of the index of an open set of reals and a value. -/
def Hit (V : ℕ → Set ℝ) (ν : ℕ → ℕ) (φ : ℕ → ℕ → ℕ × ℝ) : Prop :=
  ∃ k N, ν k = N + 1 ∧ ∀ i < N, (φ k i).2 ∈ V (φ k i).1

private theorem isOpen_test {V : ℕ → Set ℝ} (hV : ∀ i, IsOpen (V i)) :
    IsOpen {p : ℕ × ℝ | p.2 ∈ V p.1} := by
  have h : {p : ℕ × ℝ | p.2 ∈ V p.1} = ⋃ m, {m} ×ˢ V m := by
    ext p
    simp
  rw [h]
  exact isOpen_iUnion fun m ↦ (isOpen_discrete {m}).prod (hV m)

private theorem isOpen_hit {V : ℕ → Set ℝ} (hV : ∀ i, IsOpen (V i)) {ν : E → ℕ → ℕ}
    {φ : E → ℕ → ℕ → ℕ × ℝ} (hν : ∀ k, Continuous fun x ↦ ν x k)
    (hφ : ∀ k i, Continuous fun x ↦ φ x k i) : IsOpen {x | Hit V (ν x) (φ x)} := by
  have h : {x | Hit V (ν x) (φ x)} = ⋃ k, ⋃ N, ((fun x ↦ ν x k) ⁻¹' {N + 1} ∩
      ⋂ i ∈ Finset.range N, (fun x ↦ φ x k i) ⁻¹' {p | p.2 ∈ V p.1}) := by
    ext x
    simp [Hit]
  rw [h]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun N ↦ ((isOpen_discrete _).preimage (hν k)).inter
    (isOpen_biInter_finset fun i _ ↦ (isOpen_test hV).preimage (hφ k i))

private theorem measurable_hit {X : Type} [MeasurableSpace X] {V : ℕ → Set ℝ}
    (hV : ∀ i, IsOpen (V i)) {ν : X → ℕ → ℕ} {φ : X → ℕ → ℕ → ℕ × ℝ}
    (hν : ∀ k, Measurable fun x ↦ ν x k) (hφ : ∀ k i, Measurable fun x ↦ φ x k i) :
    MeasurableSet {x | Hit V (ν x) (φ x)} := by
  have h : {x | Hit V (ν x) (φ x)} = ⋃ k, ⋃ N, ((fun x ↦ ν x k) ⁻¹' {N + 1} ∩
      ⋂ i ∈ Finset.range N, (fun x ↦ φ x k i) ⁻¹' {p | p.2 ∈ V p.1}) := by
    ext x
    simp [Hit]
  rw [h]
  exact .iUnion fun k ↦ .iUnion fun N ↦ (hν k (measurableSet_singleton _)).inter
    (Finset.measurableSet_biInter _ fun i _ ↦ hφ k i (isOpen_test hV).measurableSet)

/-- The sets of parameters for which a real number is prescribed are Borel. -/
private theorem measurable_value {X : Type} [MeasurableSpace X] [StandardBorelSpace X]
    {V : ℕ → Set ℝ} (hV : ∀ i, IsOpen (V i))
    (hb : ∀ U : Set ℝ, IsOpen U → ∀ x ∈ U, ∃ i, x ∈ V i ∧ V i ⊆ U) {H : ℕ → Set X}
    (hH : ∀ j, MeasurableSet (H j)) :
    MeasurableSet {x | ∃ r : ℝ, ∀ j, x ∈ H j ↔ r ∈ V j} := by
  let T : Set (X × ℝ) := {p | ∀ j, p.1 ∈ H j ↔ p.2 ∈ V j}
  have hT : MeasurableSet T := by
    have h : T = ⋂ j, ((Prod.fst ⁻¹' H j ∩ Prod.snd ⁻¹' V j) ∪
        ((Prod.fst ⁻¹' H j)ᶜ ∩ (Prod.snd ⁻¹' V j)ᶜ)) := by
      ext p
      simp only [T, mem_ofPred_eq, mem_iInter, mem_union, mem_inter_iff, mem_preimage,
        mem_compl_iff, iff_iff_and_or_not_and_not]
    rw [h]
    have h1 (j : ℕ) : MeasurableSet (Prod.fst ⁻¹' H j : Set (X × ℝ)) := measurable_fst (hH j)
    have h2 (j : ℕ) : MeasurableSet (Prod.snd ⁻¹' V j : Set (X × ℝ)) :=
      measurable_snd (hV j).measurableSet
    exact .iInter fun j ↦ ((h1 j).inter (h2 j)).union ((h1 j).compl.inter (h2 j).compl)
  have h : {x | ∃ r : ℝ, ∀ j, x ∈ H j ↔ r ∈ V j} = Prod.fst '' T := by
    ext x
    exact ⟨fun ⟨r, hr⟩ ↦ ⟨(x, r), hr, rfl⟩, fun ⟨p, hp, hx⟩ ↦ ⟨p.2, hx ▸ hp⟩⟩
  rw [h]
  refine hT.image_of_measurable_injOn measurable_fst fun p hp p' hp' h1 ↦ Prod.ext h1 ?_
  by_contra hne
  obtain ⟨j, hj, hjs⟩ := hb {p'.2}ᶜ isOpen_compl_singleton p.2 hne
  exact hjs ((hp' j).1 (h1 ▸ (hp j).2 hj)) rfl

/-- The class of the set of codes. -/
private theorem sig_codes {P C : Type} [TopologicalSpace P] [PolishSpace P] [TopologicalSpace C]
    [PolishSpace C] [MeasurableSpace P] [BorelSpace P] [MeasurableSpace C] [BorelSpace C]
    {A : Set P} (hA : Sig n P Aᶜ) {D : Set C} (hD : Sig (n + 1) C Dᶜ) {M : Set (C × P)}
    (hM : MeasurableSet M) : Sig (n + 1) C {c | c ∈ D ∧ ∀ a ∈ A, (c, a) ∈ M}ᶜ := by
  have h1 : Sig (n + 1) (C × P) (Prod.snd ⁻¹' A ∩ Mᶜ) := by
    refine .of_compl ?_
    rw [compl_inter, compl_compl]
    exact (hA.preimage measurable_snd).union (.of_measurable hM)
  convert hD.union h1.proj
  ext c
  simp only [mem_compl_iff, mem_ofPred_eq, not_and_or, not_forall, mem_union, mem_image,
    mem_inter_iff, mem_preimage, Prod.exists, exists_and_right, exists_eq_right, exists_prop]

private theorem continuous_of_base {V : ℕ → Set ℝ}
    (hb : ∀ U : Set ℝ, IsOpen U → ∀ x ∈ U, ∃ i, x ∈ V i ∧ V i ⊆ U) {f : E → ℝ}
    (hf : ∀ j, IsOpen {x | f x ∈ V j}) : Continuous f :=
  continuous_iff_continuousAt.2 fun x ↦ tendsto_nhds.2 fun U hU hx ↦ by
    obtain ⟨j, hj, hjU⟩ := hb U hU _ hx
    exact mem_of_superset ((hf j).mem_nhds hj) fun y hy ↦ hjU hy

/-- Basic open sets of a function space. -/
private theorem exists_basic {V : ℕ → Set ℝ}
    (hb : ∀ U : Set ℝ, IsOpen U → ∀ x ∈ U, ∃ i, x ∈ V i ∧ V i ⊆ U) [Nonempty F]
    {G : Set (CpSpace F)} (hG : IsOpen G) {e : CpSpace F} (he : e ∈ G) :
    ∃ (N : ℕ) (m : ℕ → ℕ) (z : ℕ → F), (∀ i < N, e.val (z i) ∈ V (m i)) ∧
      ∀ e' : CpSpace F, (∀ i < N, e'.val (z i) ∈ V (m i)) → e' ∈ G := by
  classical
  obtain ⟨G', hG', rfl⟩ := isOpen_induced_iff.1 hG
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hG' e.val he
  have hm : ∀ x : F, ∃ m, x ∈ I → e.val x ∈ V m ∧ V m ⊆ u x := fun x ↦ by
    by_cases hx : x ∈ I
    · obtain ⟨m, hm⟩ := hb _ (hu x hx).1 _ (hu x hx).2
      exact ⟨m, fun _ ↦ hm⟩
    · exact ⟨0, fun h ↦ absurd h hx⟩
  choose m hm using hm
  let z : ℕ → F := fun i ↦ if h : i < I.card then (I.equivFin.symm ⟨i, h⟩).val else
    Classical.arbitrary F
  have hz : ∀ i < I.card, z i ∈ I := fun i hi ↦ by
    rw [show z i = _ from dite_eq_left hi]
    exact (I.equivFin.symm ⟨i, hi⟩).property
  refine ⟨I.card, fun i ↦ m (z i), z, fun i hi ↦ (hm _ (hz i hi)).1, fun e' he' ↦ hI ?_⟩
  intro x hx
  have h1 : z (I.equivFin ⟨x, hx⟩) = x := by
    simp [z]
  have h2 : e'.val (z (I.equivFin ⟨x, hx⟩)) ∈ V (m (z (I.equivFin ⟨x, hx⟩))) :=
    he' _ (I.equivFin ⟨x, hx⟩).isLt
  rw [h1] at h2
  exact (hm x hx).2 h2

/-- Every open set of a function space with a representation is a union of a sequence of basic open
sets with given names of points. -/
private theorem exists_hit {V : ℕ → Set ℝ}
    (hV : ∀ i, IsOpen (V i)) (hb : ∀ U : Set ℝ, IsOpen U → ∀ x ∈ U, ∃ i, x ∈ V i ∧ V i ⊆ U)
    [Nonempty F] {D : Type} {q : D → F} (hq : Surjective q) (hc : Cosmic (CpSpace F))
    {G : Set (CpSpace F)} (hG : IsOpen G) : ∃ c : ℕ → ℕ × (ℕ → ℕ × D), ∀ e : CpSpace F,
      Hit V (fun k ↦ (c k).1) (fun k i ↦ (((c k).2 i).1, e.val (q ((c k).2 i).2))) ↔ e ∈ G := by
  classical
  obtain ⟨M, _, p, _, hp, hps⟩ := hc
  let O : ℕ × (ℕ → ℕ × D) → Set (CpSpace F) := fun β ↦
    {e | ∀ i < β.1, e.val (q (β.2 i).2) ∈ V (β.2 i).1}
  have hO : ∀ β, IsOpen (O β) := fun β ↦ by
    have h : O β = ⋂ i ∈ Finset.range β.1, {e | e.val (q (β.2 i).2) ∈ V (β.2 i).1} := by
      ext e
      simp [O]
    rw [h]
    exact isOpen_biInter_finset fun i _ ↦ (hV _).preimage (continuous_cp_eval _)
  have hcov : ∀ e ∈ G, ∃ β, O β ⊆ G ∧ e ∈ O β := fun e he ↦ by
    obtain ⟨N, m, z, h1, h2⟩ := exists_basic hb hG he
    choose d hd using fun i ↦ hq (z i)
    exact ⟨(N, fun i ↦ (m i, d i)), fun e' he' ↦ h2 e' fun i hi ↦ hd i ▸ he' i hi,
      fun i hi ↦ (hd i).symm ▸ h1 i hi⟩
  obtain ⟨T, hT, hTU⟩ := isOpen_iUnion_countable (fun β : {β // O β ⊆ G} ↦ p ⁻¹' O β.val)
    fun β ↦ (hO β.val).preimage hp
  have := hT.to_subtype
  obtain ⟨κ, hκ⟩ := exists_surjective_nat (Option T)
  have d₀ : D := (hq (Classical.arbitrary F)).choose
  refine ⟨fun k ↦ (κ k).elim (0, fun _ ↦ (0, d₀)) fun β ↦ (β.val.val.1 + 1, β.val.val.2),
    fun e ↦ ⟨?_, fun he ↦ ?_⟩⟩
  · rintro ⟨k, N, hN, hi⟩
    rcases h : κ k with _ | β
    · simp [h] at hN
    · simp only [h, Option.elim_some, Nat.add_right_cancel_iff] at hN hi
      exact β.val.property fun i hiN ↦ hi i (hN ▸ hiN)
  · obtain ⟨x, rfl⟩ := hps e
    obtain ⟨β, hβ, heβ⟩ := hcov _ he
    have h1 : x ∈ ⋃ β : {β // O β ⊆ G}, p ⁻¹' O β.val := mem_iUnion.2 ⟨⟨β, hβ⟩, heβ⟩
    rw [← hTU] at h1
    obtain ⟨γ, hγT, hγ⟩ := mem_iUnion₂.1 h1
    obtain ⟨k, hk⟩ := hκ (some ⟨γ, hγT⟩)
    refine ⟨k, γ.val.1, ?_, fun i hi ↦ ?_⟩
    · simp [hk]
    · simp only [hk, Option.elim_some]
      exact hγ i hi

/-- The space of codes of continuous functions. -/
private abbrev Codes (Q : Type) : Type := ℕ × ℕ → ℕ × (ℕ → ℕ × Q)

/-- If a space and its function space have representations of level `n`, then the second iterated
function space has a representation of level `n + 1`. -/
theorem Rep.cp [Nonempty F] (hF : Rep n F) (hE : Rep n (CpSpace F)) :
    Rep (n + 1) (CpSpace (CpSpace F)) := by
  classical
  obtain ⟨P, _, A, qA, hP, hA, hqA, hsA⟩ := hE
  obtain ⟨Q, _, D, qD, hQ, hD, hqD, hsD⟩ := hF
  obtain ⟨V, -, hV, hb⟩ := exists_basis ℝ
  have hcos : Cosmic (CpSpace F) := ⟨A, _, qA, inferInstance, hqA, hsA⟩
  borelize P Q
  -- The evaluation extends to a Borel function.
  obtain ⟨ev, hev, hevq⟩ : ∃ ev : P × Q → ℝ, Measurable ev ∧
      ∀ (a : A) (b : D), ev (a, b) = (qA a).val (qD b) := by
    let j : D × A → P × Q := fun p ↦ (p.2.val, p.1.val)
    have hj : IsInducing j := by
      have h1 : IsInducing (Prod.map Subtype.val Subtype.val : A × D → P × Q) :=
        IsInducing.subtypeVal.prodMap IsInducing.subtypeVal
      exact h1.comp (Homeomorph.prodComm D A).isInducing
    have h2 : (Prod.instMeasurableSpace : MeasurableSpace (D × A)) =
        MeasurableSpace.comap j Prod.instMeasurableSpace := by
      rw [BorelSpace.measurable_eq (α := D × A), BorelSpace.measurable_eq (α := P × Q),
        ← borel_comap, hj.eq_induced]
    have h1 : Measurable[MeasurableSpace.comap j Prod.instMeasurableSpace]
        (uncurry fun (b : D) (a : A) ↦ (qA a).val (qD b)) := by
      rw [← h2]
      exact measurable_uncurry_of_continuous_of_measurable
        (fun a ↦ (qA a).property.comp hqD) fun b ↦ ((continuous_cp_eval (qD b)).comp hqA).measurable
    obtain ⟨ev, hev, he⟩ := Measurable.exists_eq_measurable_comp h1
    exact ⟨ev, hev, fun a b ↦ (congrFun he (b, a)).symm⟩
  have : SeparableSpace (ℕ → ℕ × Q) := SecondCountableTopology.to_separableSpace
  have : SeparableSpace (Codes Q) := SecondCountableTopology.to_separableSpace
  have hCP : PolishSpace (Codes Q) := inferInstance
  have : BorelSpace (ℕ → ℕ × Q) := Pi.borelSpace
  have : BorelSpace (ℕ × (ℕ → ℕ × Q)) := Prod.borelSpace
  have : BorelSpace (Codes Q) := Pi.borelSpace
  let H : ℕ → Set (Codes Q × P) := fun j ↦ {x | Hit V (fun k ↦ (x.1 (j, k)).1)
    fun k i ↦ (((x.1 (j, k)).2 i).1, ev (x.2, ((x.1 (j, k)).2 i).2))}
  have hH : ∀ j, MeasurableSet (H j) := fun j ↦ measurable_hit hV (fun k ↦ by fun_prop)
    fun k i ↦ by fun_prop
  let M : Set (Codes Q × P) := {x | ∃ r : ℝ, ∀ j, x ∈ H j ↔ r ∈ V j}
  have hM : MeasurableSet M := measurable_value hV hb hH
  let N : Set (Codes Q) := {c | ∀ s i, ((c s).2 i).2 ∈ D}
  have hN : Sig (n + 1) (Codes Q) Nᶜ := by
    have h : Nᶜ = ⋃ j, ⋃ k, ⋃ i, (fun c : Codes Q ↦ ((c (j, k)).2 i).2) ⁻¹' Dᶜ := by
      ext c
      simp [N]
    rw [h]
    exact .iUnion fun j ↦ .iUnion fun k ↦ .iUnion fun i ↦ hD.succ.preimage (by fun_prop)
  let R : Set (Codes Q) := {c | c ∈ N ∧ ∀ a ∈ A, (c, a) ∈ M}
  have hR : Sig (n + 1) (Codes Q) Rᶜ := sig_codes hA hN hM
  -- The basic sets described by a code.
  let G : R → ℕ → CpSpace F → Prop := fun c j e ↦ Hit V (fun k ↦ (c.val (j, k)).1)
    fun k i ↦ (((c.val (j, k)).2 i).1, e.val (qD ⟨((c.val (j, k)).2 i).2, c.property.1 _ i⟩))
  have hGv : ∀ c e, ∃ r : ℝ, ∀ j, G c j e ↔ r ∈ V j := fun c e ↦ by
    obtain ⟨a, rfl⟩ := hsA e
    obtain ⟨r, hr⟩ := c.property.2 a.val a.property
    refine ⟨r, fun j ↦ (Iff.of_eq ?_).trans (hr j)⟩
    simp only [G, H, mem_ofPred_eq, ← hevq]
  choose v hv using hGv
  have hvc : ∀ c, Continuous (v c) := fun c ↦ continuous_of_base hb fun j ↦ by
    simp only [← hv]
    exact isOpen_hit hV (fun k ↦ continuous_const) fun k i ↦
      continuous_const.prodMk (continuous_cp_eval _)
  have hvd : ∀ e, Continuous fun c ↦ v c e := fun e ↦ continuous_of_base hb fun j ↦ by
    simp only [← hv]
    have h1 (k : ℕ) : Continuous fun x : R ↦ x.val (j, k) :=
      (continuous_apply (j, k)).comp continuous_subtypeVal
    have h2 (k i : ℕ) : Continuous fun x : R ↦ (x.val (j, k)).2 i :=
      (continuous_apply i).comp (continuous_snd.comp (h1 k))
    exact isOpen_hit hV (fun k ↦ continuous_fst.comp (h1 k)) fun k i ↦
      (continuous_fst.comp (h2 k i)).prodMk
        (e.property.comp (hqD.comp ((continuous_snd.comp (h2 k i)).subtype_mk _)))
  refine ⟨Codes Q, _, R, fun c ↦ ⟨v c, hvc c⟩, inferInstance, hR,
    (continuous_pi hvd).subtype_mk _, fun u ↦ ?_⟩
  choose c hc using fun j ↦ exists_hit hV hb hsD hcos ((hV j).preimage u.property)
  let c' : Codes Q := fun s ↦
    ((c s.1 s.2).1, fun i ↦ (((c s.1 s.2).2 i).1, ((c s.1 s.2).2 i).2.val))
  have hcR : c' ∈ R := by
    refine ⟨fun s i ↦ ((c s.1 s.2).2 i).2.property, fun a ha ↦
      ⟨u.val (qA ⟨a, ha⟩), fun j ↦ ?_⟩⟩
    refine (Iff.of_eq ?_).trans (hc j (qA ⟨a, ha⟩))
    have h (k i : ℕ) : ev (a, ((c j k).2 i).2.val) = (qA ⟨a, ha⟩).val (qD ((c j k).2 i).2) :=
      hevq ⟨a, ha⟩ _
    simp only [H, c', mem_ofPred_eq, h]
  refine ⟨⟨c', hcR⟩, Subtype.ext (funext fun e ↦ ?_)⟩
  change v ⟨c', hcR⟩ e = u.val e
  by_contra hne
  obtain ⟨j, hj, hjs⟩ := hb {u.val e}ᶜ isOpen_compl_singleton _ hne
  exact hjs ((hc j e).1 ((hv ⟨c', hcR⟩ e j).2 hj)) rfl

end TopologyByExample.OpenProblems.Resolved.CpProjectiveClass
