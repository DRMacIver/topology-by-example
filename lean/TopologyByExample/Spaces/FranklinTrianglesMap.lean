/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FranklinTriangles
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers

/-!
# A compact sequential union of triangles

The pages are parametrised by a closed incidence relation in two copies
of Franklin's compactum. The compactum itself embeds at their vertices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval
open TopologyByExample.FranklinCompact

namespace TopologyByExample.FranklinTriangles

private def e : Space → V := OnePoint.rec 0 fun z ↦
  match z with
  | .nat n => v n
  | .mad A => d A

private theorem coord (S : Set Psi) (ho : IsOpen S) (hc : IsCompact S)
    (i : ℕ ⊕ ↥M) (h : ∀ x : Psi, e x i = S.indicator (fun _ ↦ (1 : ℝ)) x) :
    Continuous (fun x : Space ↦ e x i) := by
  classical
  have hcl : IsClopen ((OnePoint.some : Psi → Space) '' S) :=
    ⟨(hc.image OnePoint.isOpenEmbedding_coe.continuous).isClosed,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ ho⟩
  convert hcl.continuous_indicator (continuous_const (y := (1 : ℝ))) using 1
  funext x
  induction x using OnePoint.rec with
  | infty =>
    rw [indicator_of_notMem]
    · rfl
    · rintro ⟨y,_,hy⟩
      exact OnePoint.coe_ne_infty y hy
  | coe x =>
    rw [h]
    simp [indicator, OnePoint.coe_injective.mem_set_image]

@[simp] private theorem en (n : ℕ) : e (OnePoint.some (.nat n)) = v n := rfl
@[simp] private theorem em (A : ↥M) : e (OnePoint.some (.mad A)) = d A := rfl
@[simp] private theorem ei : e OnePoint.infty = 0 := rfl

private theorem ce : Continuous e := by
  apply continuous_pi
  rintro (n | A)
  · apply coord _ (isOpen_singleton_nat n) isCompact_singleton
    rintro (m | B)
    · simp [v,indicator,eq_comm]
    · simp [d,indicator]
  · apply coord _ (isOpen_nhdSet A finite_empty) (isCompact_nhdSet A ∅)
    rintro (m | B)
    · have he : Psi.nat m ∈ nhdSet A ∅ ↔ m ∈ A.val := by simp [nhdSet,mem_image]
      by_cases h : m ∈ A.val
      · simp [v,indicator,h,he.mpr h]
      · simp [v,indicator,h,mt he.mp h]
    · simp [d,indicator,nhdSet,mem_image,eq_comm]

private theorem casesF (z : Space) : z = OnePoint.infty ∨
    (∃ n, z = OnePoint.some (.nat n)) ∨ (∃ A, z = OnePoint.some (.mad A)) := by
  induction z using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe u => cases u <;> simp

private theorem inj : Function.Injective e := by
  intro x y h
  have eq (n : ℕ) : e x (.inl n) = e y (.inl n) := congrFun h _
  have eq' (A : ↥M) : e x (.inr A) = e y (.inr A) := congrFun h _
  rcases casesF x with rfl | ⟨n,rfl⟩ | ⟨A,rfl⟩ <;>
    rcases casesF y with rfl | ⟨m,rfl⟩ | ⟨B,rfl⟩
  · rfl
  · simpa [v] using eq m
  · simpa [d] using eq' B
  · simpa [v] using eq n
  · have hn : n = m := by simpa [v] using eq n
    rw [hn]
  · simpa [v,d] using eq n
  · simpa [d] using eq' A
  · simpa [v,d] using eq m
  · have ha : A = B := by simpa [d] using eq' A
    rw [ha]

private theorem mem (x : Space) : e x ∈ K := by
  rcases casesF x with rfl | ⟨n,rfl⟩ | ⟨A,rfl⟩
  · exact Or.inl rfl
  · exact Or.inr (Or.inr (Or.inl ⟨n,1,zero_le_one,le_rfl,(one_smul ℝ (v n)).symm⟩))
  · exact Or.inr (Or.inl ⟨A,1,zero_le_one,le_rfl,(one_smul ℝ (d A)).symm⟩)

private theorem emb : IsClosedEmbedding (fun x : Space ↦ (⟨e x,mem x⟩ : K)) :=
  IsClosedEmbedding.of_comp (hg := IsEmbedding.subtypeVal) (ce.isClosedEmbedding inj)

/-- Franklin's compactum embeds at the vertices. -/
theorem notFU : ¬FrechetUrysohnSpace ↥K :=
  fun _ ↦ not_frechetUrysohnSpace emb.isInducing.frechetUrysohnSpace

/-- Complete normality would pass to the vertices. -/
theorem notCN : ¬CompletelyNormalSpace ↥K :=
  fun _ ↦ not_completelyNormalSpace emb.isInducing.completelyNormalSpace

private abbrev Param := (Space × Space) × I × I

private def P : Set Param := {p |
  ((p.2.1 : ℝ) + p.2.2 ≤ 1) ∧ (∀ n, e p.1.2 (.inl n) = 0) ∧
  ∀ A, e p.1.2 (.inr A) ≤ e p.1.1 (.inr A)}

private theorem closedP : IsClosed P := by
  unfold P
  simp only [ofPred_and]
  refine IsClosed.inter (isClosed_le (f := fun p : Param ↦ (p.2.1 : ℝ) + p.2.2)
    (by fun_prop) continuous_const) (IsClosed.inter ?_ ?_)
  · simp only [ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_eq ((continuous_apply _).comp
      (ce.comp (continuous_snd.comp continuous_fst))) continuous_const
  · simp only [ofPred_forall]
    exact isClosed_iInter fun A ↦ isClosed_le ((continuous_apply _).comp
      (ce.comp (continuous_snd.comp continuous_fst))) ((continuous_apply _).comp
      (ce.comp (continuous_fst.comp continuous_fst)))

private def mix (p : Param) : V := (p.2.1 : ℝ) • e p.1.1 + (p.2.2 : ℝ) • e p.1.2

private theorem mapp (p : Param) (hp : p ∈ P) : mix p ∈ K := by
  obtain ⟨⟨x,y⟩,a,b⟩ := p
  obtain ⟨hs,hn,ha⟩ := hp
  change (a : ℝ) + b ≤ 1 at hs
  change ∀ n, e y (.inl n) = 0 at hn
  change ∀ A, e y (.inr A) ≤ e x (.inr A) at ha
  change (a : ℝ) • e x + (b : ℝ) • e y ∈ K
  rcases casesF y with rfl | ⟨n,rfl⟩ | ⟨A,rfl⟩
  · rw [ei,smul_zero,add_zero]
    rcases casesF x with rfl | ⟨n,rfl⟩ | ⟨A,rfl⟩
    · exact Or.inl (smul_zero _)
    · exact Or.inr (Or.inr (Or.inl ⟨n,a,a.property.1,a.property.2,rfl⟩))
    · exact Or.inr (Or.inl ⟨A,a,a.property.1,a.property.2,rfl⟩)
  · simpa [v] using hn n
  · specialize ha A
    rcases casesF x with rfl | ⟨n,rfl⟩ | ⟨B,rfl⟩
    · norm_num [d] at ha
    · have h : n ∈ A.val := by by_contra h; norm_num [v,d,h] at ha
      exact Or.inr (Or.inr (Or.inr ⟨n,A,a,b,h,a.property.1,b.property.1,hs,rfl⟩))
    · have h : A = B := by by_contra h; norm_num [d,h] at ha
      subst B
      exact Or.inr (Or.inl ⟨A,_,add_nonneg a.property.1 b.property.1,hs,
        (add_smul _ _ _).symm⟩)

private theorem onto (z : V) (hz : z ∈ K) : ∃ p ∈ P, mix p = z := by
  have h (x : Space) (a : I) : ((x,OnePoint.infty),a,(0 : I)) ∈ P := by
    refine ⟨by simpa using a.property.2, fun _ ↦ rfl, fun A ↦ ?_⟩
    rcases casesF x with rfl | ⟨n,rfl⟩ | ⟨B,rfl⟩ <;> simp [d,v] <;> split <;> simp
  rcases hz with rfl | ⟨A,b,hb,hb',rfl⟩ | ⟨n,a,ha,ha',rfl⟩ | ⟨n,A,a,b,hn,ha,hb,hs,rfl⟩
  · exact ⟨_,h OnePoint.infty 0,by simp [mix]⟩
  · exact ⟨_,h (OnePoint.some (.mad A)) ⟨b,hb,hb'⟩,by simp [mix]⟩
  · exact ⟨_,h (OnePoint.some (.nat n)) ⟨a,ha,ha'⟩,by simp [mix]⟩
  · refine ⟨((OnePoint.some (.nat n),OnePoint.some (.mad A)),
      ⟨a,ha,by linarith⟩,⟨b,hb,by linarith⟩), ⟨hs,fun _ ↦ rfl,?_⟩,rfl⟩
    intro B
    by_cases he : B = A
    · subst B; simp [v,d,hn]
    · simp [v,d,he]; split <;> simp

private def π : ↥P → ↥K := fun p ↦ ⟨mix p.val,mapp _ p.property⟩

private theorem cp : Continuous π := by
  have : Continuous mix := by
    unfold mix
    exact ((continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)).smul
      (ce.comp (continuous_fst.comp continuous_fst))).add
      ((continuous_subtypeVal.comp (continuous_snd.comp continuous_snd)).smul
      (ce.comp (continuous_snd.comp continuous_fst)))
  exact (this.comp continuous_subtypeVal).subtype_mk _

private theorem surj : Function.Surjective π := by
  rintro ⟨z,hz⟩
  obtain ⟨p,hp,e⟩ := onto z hz
  exact ⟨⟨p,hp⟩,Subtype.ext e⟩

private instance compactP : CompactSpace ↥P := isCompact_iff_compactSpace.mp closedP.isCompact

instance : CompactSpace ↥K := surj.compactSpace cp

instance : SequentialSpace ↥K := by
  have : SequentialSpace Space := FranklinCompact.sequentialSpace
  have : SequentialSpace (Space × Space) := sequential_prod_locallyCompact_left
  have : SequentialSpace Param := sequential_prod_locallyCompact_left
  have : SequentialSpace ↥P := PointExtension.sequential_closed closedP.isClosedEmbedding_subtypeVal
  exact (cp.isClosedMap.isQuotientMap cp surj).sequentialSpace

end TopologyByExample.FranklinTriangles
