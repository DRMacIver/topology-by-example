/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Resolved.EssentialCC.Compact
import all TopologyByExample.OpenProblems.Resolved.EssentialCC.Isolate
import TopologyByExample.Theorems.SigmaPowers
import Mathlib.Topology.Algebra.Group.OpenMapping

/-!
# A proper totally dense countably compact subgroup under CH

Omit the second coordinate. The resulting countably compact abelian group
has the Σ-product as a proper totally dense subgroup. To approximate an
element of a closed subgroup, keep its coordinates on a countable exceptional
set. On the other active coordinates the closure projects onto the full torus.
Openness of this projection allows us to zero all but countably many of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


noncomputable section

open Set Filter Topology Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EssentialCC

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

private abbrev Torus := OmegaOne → UnitAddCircle

private theorem fiber {W Y ι : Type} [TopologicalSpace W] [CompactSpace W]
    [TopologicalSpace Y] [FirstCountableTopology Y] [T2Space Y]
    (p : W → Y) (q : W → ι → UnitAddCircle) (hp : Continuous p) (hq : Continuous q)
    (ho : IsOpenMap q) (x : W) :
    ∃ D : Set ι, D.Countable ∧ ∀ u : ι → UnitAddCircle,
      (∀ i ∈ D, u i = q x i) → ∃ w, q w = u ∧ p w = p x := by
  obtain ⟨U, hu⟩ := (𝓝 (p x)).exists_antitone_basis
  have h (n : ℕ) : ∃ s : Finset ι, ∀ u : ι → UnitAddCircle,
      (∀ i ∈ s, u i = q x i) → u ∈ q '' (p ⁻¹' U n) := by
    have hm := ho.image_mem_nhds ((hp.tendsto x) (hu.toHasBasis.mem_of_mem (i := n) trivial))
    obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp hm
    obtain ⟨s, v, hs, ht⟩ := isOpen_pi_iff.mp hv' (q x) hx
    exact ⟨s, fun u he ↦ hv (ht (fun i hi ↦ (he i hi).symm ▸ (hs i hi).2))⟩
  choose s hs using h
  refine ⟨⋃ n, (s n : Set ι), countable_iUnion (fun n ↦ (s n).countable_toSet), ?_⟩
  intro u he
  have hc : p x ∈ p '' (q ⁻¹' {u}) := by
    rw [← (((isClosed_singleton.preimage hq).isCompact).image hp).isClosed.closure_eq]
    apply mem_closure_iff.mpr
    intro V hv hx
    obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp (hv.mem_nhds hx)
    obtain ⟨w, hw, hwu⟩ := hs n u (fun i hi ↦ he i (mem_iUnion.mpr ⟨n, hi⟩))
    exact ⟨_, hn hw, w, hwu, rfl⟩
  obtain ⟨w, hw, hw'⟩ := hc
  exact ⟨w, hw, hw'⟩

private def restrictHom (W : AddSubgroup Torus) (J : Set OmegaOne) :
    W →+ (J → UnitAddCircle) := AddMonoidHom.mk' (fun x i ↦ x.val i) (fun _ _ ↦ rfl)

private theorem continuous_restrictHom (W : AddSubgroup Torus) (J : Set OmegaOne) :
    Continuous (restrictHom W J) :=
  continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_subtypeVal

private theorem onto {W : AddSubgroup Torus} (hw : IsClosed (W : Set Torus))
    (x : W) (J : Set OmegaOne)
    (hi : ∀ a : Finset OmegaOne, (∀ i ∈ a, i ∈ J) →
      ∀ k : ↥a → ℤ, torusChar k (fun i ↦ (2 : ℤ) • x.val i) = 1 → k = 0) :
    Surjective (restrictHom W J) := by
  classical
  have : CompactSpace W := isCompact_iff_compactSpace.mp hw.isCompact
  have hc : IsClosed (range (restrictHom W J)) :=
    (isCompact_range (continuous_restrictHom W J)).isClosed
  intro u
  change u ∈ range (restrictHom W J)
  rw [← hc.closure_eq]
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨s, v, hv, hs⟩ := isOpen_pi_iff.mp ho u hu
  let a := s.image Subtype.val
  have ha (i) (h : i ∈ a) : i ∈ J := by
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp h
    exact j.property
  let e (i : ↥a) : J := ⟨i.val, ha i i.property⟩
  have he (i : ↥a) : e i ∈ s := by
    obtain ⟨j, hj, h⟩ := Finset.mem_image.mp i.property
    exact (show e i = j from Subtype.ext h.symm).symm ▸ hj
  let V : Set (↥a → UnitAddCircle) := univ.pi fun i ↦ v (e i)
  have hv' : IsOpen V := isOpen_set_pi finite_univ fun i _ ↦ (hv _ (he i)).1
  have hne : V.Nonempty := ⟨fun i ↦ u (e i), fun i _ ↦ (hv _ (he i)).2⟩
  obtain ⟨m, -, hm⟩ := exists_nsmul_mem_of_isOpen (hi a ha) hv' hne 0
  refine ⟨_, hs ?_, m • (2 : ℤ) • x, rfl⟩
  intro i hii
  exact hm ⟨i.val, Finset.mem_image_of_mem Subtype.val hii⟩ (mem_univ _)

private theorem sparse_lift {W : AddSubgroup Torus} (hw : IsClosed (W : Set Torus))
    (x : W) (E : Set OmegaOne) (he : E.Countable) (J : Set OmegaOne)
    (hz : ∀ w : W, ∀ i ∉ E, i ∉ J → w.val i = 0)
    (hs : Surjective (restrictHom W J)) :
    ∃ w : W, (support w.val).Countable ∧ ∀ i ∈ E, w.val i = x.val i := by
  have : CompactSpace W := isCompact_iff_compactSpace.mp hw.isCompact
  have : Countable E := he.to_subtype
  let q := restrictHom W J
  have hop := AddMonoidHom.isOpenMap_of_sigmaCompact q hs (continuous_restrictHom W J)
  obtain ⟨D, hd, h⟩ := fiber (restrictHom W E) q (continuous_restrictHom W E)
    (continuous_restrictHom W J) hop x
  obtain ⟨w, hw', hx⟩ := h (D.indicator (q x)) (fun i hi ↦ indicator_of_mem hi _)
  refine ⟨w, (he.union (hd.image Subtype.val)).mono ?_, fun i hi ↦ congrFun hx ⟨i,hi⟩⟩
  intro i hi
  by_contra h
  obtain ⟨hie, hid⟩ := not_or.mp h
  apply hi
  by_cases hij : i ∈ J
  · let j : J := ⟨i,hij⟩
    exact (congrFun hw' j).trans (indicator_of_notMem (fun hj ↦ hid ⟨j,hj,rfl⟩) _)
  exact hz w _ hie hij

private def onSupport (x : Torus) : AddSubgroup Torus where
  carrier := {w | ∀ i, x i = 0 → w i = 0}
  zero_mem' := fun _ _ ↦ rfl
  add_mem' := fun {_ _} hu hv i h ↦ (congrArg₂ (· + ·) (hu i h) (hv i h)).trans (zero_add _)
  neg_mem' := fun {_} hu i h ↦ (congrArg Neg.neg (hu i h)).trans neg_zero

private theorem closed_support (x : Torus) : IsClosed (onSupport x : Set Torus) := by
  change IsClosed {w : Torus | ∀ i, x i = 0 → w i = 0}
  simp only [ofPred_forall]
  exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply _) continuous_const

variable (L : Family) (X : OmegaOne → Dual)

private def first : group L X →+ Torus :=
  AddMonoidHom.mk' (fun x i ↦ (x.val i).1) (fun _ _ ↦ rfl)

private abbrev G := (first L X).range

private def smallT : AddSubgroup Torus where
  carrier := {x | (support x).Countable}
  zero_mem' := by simp
  add_mem' := fun {x y} hx hy ↦ (hx.union hy).mono (support_add x y)
  neg_mem' := fun {x} hx ↦ by
    change (support (-x)).Countable
    rwa [support_neg]

private def H : AddSubgroup (G L X) := smallT.comap (G L X).subtype

private theorem small_subset (x : Torus) (hx : (support x).Countable) : x ∈ G L X := by
  let z (i : OmegaOne) := (x i, (0 : UnitAddCircle))
  have hs : z ∈ group L X := by
    apply small_mem
    apply hx.mono
    exact fun i hi he ↦ hi (Prod.ext he rfl)
  exact ⟨⟨z, hs⟩, rfl⟩

private theorem compact_G (hX : Good X) : CountablyCompactSpace (G L X) := by
  have := countablyCompact L hX
  have hc : Continuous (first L X) :=
    continuous_pi fun i ↦ ((continuous_apply i).comp continuous_subtypeVal).fst
  have hr := CountablyCompactSpace.isCountablyCompact_univ.image hc
  rw [image_univ] at hr
  exact isCountablyCompact_iff_countablyCompactSpace.mp hr

private theorem compact_H : CountablyCompactSpace (H L X) := by
  have : CountablyCompactSpace smallT :=
    (inferInstance : CountablyCompactSpace (sigmaProduct OmegaOne (Multiplicative UnitAddCircle)))
  let f (x : smallT) : G L X := ⟨x.val, small_subset L X _ x.property⟩
  have hc : Continuous f := continuous_subtypeVal.subtype_mk _
  have he : f '' univ = (H L X : Set (G L X)) := by
    ext x
    constructor
    · rintro ⟨y, -, rfl⟩
      exact y.property
    · exact fun hx ↦ ⟨⟨x.val, hx⟩, mem_univ _, rfl⟩
  have hr := CountablyCompactSpace.isCountablyCompact_univ.image hc
  rw [he] at hr
  exact isCountablyCompact_iff_countablyCompactSpace.mp hr

private theorem proper_H (hX : Good X) : (H L X : Set (G L X)) ≠ Set.univ := by
  obtain ⟨b, hb⟩ := exists_bit
  let z (i) := cell X i b
  have hz : z ∈ group L X := ⟨∅, countable_empty, fun _ ↦ b, fun _ _ _ ↦ rfl, by simp [z]⟩
  let x : G L X := ⟨first L X ⟨z, hz⟩, ⟨z, hz⟩, rfl⟩
  intro he
  have hx : (support x.val).Countable :=
    (show x ∈ (H L X : Set (G L X)) by rw [he]; exact mem_univ _)
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hx
  obtain ⟨β, hβ⟩ := hX.indep {b} (countable_singleton _)
  obtain ⟨i, hi⟩ := exists_gt (max α β)
  have hm : char (X i) b = 0 := by_contra fun h ↦
    (not_le.mpr ((le_max_left _ _).trans_lt hi)) (hα h)
  have : b = 0 := hβ {i} (by simpa using (le_max_right _ _).trans hi.le)
    (fun _ ↦ b) (by simp) (by simpa using hm) i (by simp)
  exact hb (this ▸ map_zero _)

private theorem dense_H (hX : Good X) (N : AddSubgroup (G L X))
    (hc : IsClosed (N : Set (G L X))) :
    (N : Set (G L X)) ⊆ closure ((H L X : Set (G L X)) ∩ (N : Set (G L X))) := by
  classical
  intro x hx
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨s, v, hv, hs⟩ := isOpen_pi_iff.mp ho x.val hu
  obtain ⟨z, hz⟩ := x.property
  obtain ⟨p, r, D, hd, h, -⟩ := code_sequence L X (fun _ ↦ z)
  let b (i) := r 0 (p i)
  have hb : (range b).Countable :=
    (countable_range (r 0)).mono (range_comp_subset_range p (r 0))
  obtain ⟨β, hi⟩ := finite_tests hX b hb
  let E := (D ∪ Iio β) ∪ (s : Set OmegaOne)
  have he : E.Countable := (hd.union (OmegaOne.countable_Iio β)).union s.countable_toSet
  let J := {i | i ∉ E ∧ x.val i ≠ 0}
  have ht (i) (hj : i ∈ J) : x.val i = char (X i) (b i) :=
    (congrFun hz i).symm.trans (congrArg Prod.fst (h 0 i (fun hh ↦ hj.1 (.inl (.inl hh)))))
  let S := N.map (G L X).subtype
  let W := S.topologicalClosure ⊓ onSupport x.val
  have hw : IsClosed (W : Set Torus) :=
    S.isClosed_topologicalClosure.inter (closed_support _)
  let y : W := ⟨x.val, S.le_topologicalClosure ⟨x, hx, rfl⟩, fun _ h ↦ h⟩
  have hq : Surjective (restrictHom W J) := by
    refine onto hw y J fun a ha k hk ↦ ?_
    have heq : (fun i : ↥a ↦ (2 : ℤ) • y.val i) =
        (fun i : ↥a ↦ (2 : ℤ) • char (X i) (b i)) := by
      exact funext fun i ↦ congrArg _ (ht i (ha _ i.property))
    rw [heq] at hk
    refine hi a (fun i hh ↦ ?_) k hk
    have hj := ha i hh
    exact ⟨le_of_not_gt fun h ↦ hj.1 (.inl (.inr h)), fun hz ↦
      hj.2 ((ht i hj).trans ((congrArg _ hz).trans (map_zero _)))⟩
  have hwz (w : W) (i) (hie : i ∉ E) (hij : i ∉ J) : w.val i = 0 :=
    w.property.2 i (by_contra fun h ↦ hij ⟨hie,h⟩)
  obtain ⟨w, hw', heq⟩ := sparse_lift hw y E he J hwz hq
  let t : G L X := ⟨w.val, small_subset L X _ hw'⟩
  have hN : t ∈ (N : Set (G L X)) := by
    rw [← hc.closure_eq, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    exact w.property.1
  exact ⟨w.val, hs (fun i hii ↦ (heq i (.inr hii)).symm ▸ (hv i hii).2), t, ⟨hw', hN⟩, rfl⟩

open RecentProgress3Part1

private theorem nilpotent (A : Type) [CommGroup A] : IsNilpotentGroup A := by
  refine ⟨1, ?_⟩
  change (Subgroup.closure {g : A | ∃ a ∈ (univ : Set A), ∃ b ∈ (univ : Set A),
      g = a * b * a⁻¹ * b⁻¹} : Set A) = {1}
  suffices (Subgroup.closure {g : A | ∃ a ∈ (univ : Set A), ∃ b ∈ (univ : Set A),
      g = a * b * a⁻¹ * b⁻¹}) = ⊥ by rw [this]; rfl
  apply eq_bot_iff.mpr
  apply (Subgroup.closure_le _).mpr
  rintro _ ⟨a, -, b, -, rfl⟩
  change a * b * a⁻¹ * b⁻¹ = 1
  rw [mul_comm a b, mul_assoc b, mul_inv_cancel, mul_one, mul_inv_cancel]

/-- A negative answer to TBE-OP-3586 under CH, already for an abelian group. -/
public theorem op3586_not_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ CountablyCompactNilpotentGroupNoProperTotallyDenseCCSubgroup := by
  obtain ⟨L⟩ := exists_family hCH
  obtain ⟨X, hX⟩ := exists_good hCH
  intro h
  exact proper_H L X hX (h (Multiplicative (G L X)) (H L X).toSubgroup inferInstance
    (inferInstance : T2Space (G L X)) (compact_G L X hX) (nilpotent _)
    (fun N _ hc ↦ dense_H L X hX N.toAddSubgroup hc) (compact_H L X))

end TopologyByExample.OpenProblems.Resolved.EssentialCC
