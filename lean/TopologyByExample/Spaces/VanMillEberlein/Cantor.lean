/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.VanMillEberlein.Basic
public import TopologyByExample.Theorems.VanMillEberleinGlue

/-!
# Clopen subsets of the Cantor space

Facts about the Cantor space `ℕ → Bool` used for van Mill's homogeneous compactum:

* `VanMillEberlein.nonempty_homeomorph_sum_cantor`: `K ⊕ K ≃ₜ K`;
* `VanMillEberlein.nonempty_homeomorph_cantor_of_isClopen`: every nonempty clopen subset of `K` is
  homeomorphic to `K` (it is a finite disjoint union of cylinders of one length);
* `VanMillEberlein.exists_homeomorph_compl_punctured`: for a clopen set `S` missing `zero`, the
  complement of `S` is homeomorphic to `K` by a homeomorphism fixing `zero`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology PiNat

namespace TopologyByExample.VanMillEberlein

/-- Prepend a bit to a point of the Cantor space. -/
def cons (b : Bool) (c : Cantor) : Cantor := fun i => Nat.casesOn i b c

theorem continuous_cons (b : Bool) : Continuous (cons b) :=
  continuous_pi fun i => by
    cases i with
    | zero => exact continuous_const
    | succ i => exact continuous_apply i

theorem nonempty_homeomorph_sum_cantor : Nonempty (Cantor ⊕ Cantor ≃ₜ Cantor) := by
  let F : Cantor ⊕ Cantor → Cantor := Sum.elim (cons false) (cons true)
  have hF : Continuous F := (continuous_cons false).sumElim (continuous_cons true)
  have hinj : Function.Injective F := by
    rintro (a | a) (b | b) h <;> simp only [F, Sum.elim_inl, Sum.elim_inr] at h
    · exact congrArg Sum.inl (funext fun i => congrFun h (i + 1))
    · exact absurd (congrFun h 0) (by simp [cons])
    · exact absurd (congrFun h 0) (by simp [cons])
    · exact congrArg Sum.inr (funext fun i => congrFun h (i + 1))
  have hrange : range F = univ := by
    refine eq_univ_of_forall fun c => ?_
    have hc : c = cons (c 0) (fun i => c (i + 1)) := funext fun i => by cases i <;> rfl
    cases h0 : c 0
    · exact ⟨Sum.inl fun i => c (i + 1), by rw [hc, h0]; rfl⟩
    · exact ⟨Sum.inr fun i => c (i + 1), by rw [hc, h0]; rfl⟩
  obtain ⟨e⟩ := nonempty_homeomorph_of_range hF hinj hrange
  exact ⟨e.trans (Homeomorph.Set.univ Cantor)⟩

/-- A cylinder is homeomorphic to the Cantor space. -/
theorem nonempty_homeomorph_cylinder (c : Cantor) (k : ℕ) :
    Nonempty (Cantor ≃ₜ cylinder c k) := by
  classical
  let P : Cantor → Cantor := fun d i => if i < k then c i else d (i - k)
  have hP : Continuous P := continuous_pi fun i => by
    by_cases h : i < k
    · simp only [P, h, ite_true]
      exact continuous_const
    · simp only [P, h, ite_false]
      exact continuous_apply (i - k)
  have hinj : Function.Injective P := fun d d' h => funext fun j => by
    have := congrFun h (j + k)
    simpa [P] using this
  have hrange : range P = cylinder c k := by
    ext e
    constructor
    · rintro ⟨d, rfl⟩
      exact mem_cylinder_iff.2 fun i hi => by simp [P, hi]
    · intro he
      refine ⟨fun j => e (j + k), funext fun i => ?_⟩
      by_cases h : i < k
      · simp [P, h, (mem_cylinder_iff.1 he i h).symm]
      · simp only [P, h, ite_false]
        congr 1
        omega
  exact nonempty_homeomorph_of_range hP hinj hrange

/-- A clopen subset of the Cantor space is a union of cylinders of one length. -/
theorem exists_cylinder_length {U : Set Cantor} (hU : IsClopen U) :
    ∃ k, ∀ x ∈ U, cylinder x k ⊆ U := by
  classical
  have key : ∀ x : U, ∃ k, cylinder (x : Cantor) k ⊆ U :=
    fun x => exists_cylinder_subset hU.isOpen x.property
  choose k hk using key
  obtain ⟨T, hT⟩ := hU.isClosed.isCompact.elim_finite_subcover
    (fun x : U => cylinder (x : Cantor) (k x)) (fun x => isOpen_cylinder _ _ _)
    fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, self_mem_cylinder _ _⟩
  refine ⟨T.sup k, fun x hx => ?_⟩
  obtain ⟨y, hyT, hxy⟩ := mem_iUnion₂.1 (hT hx)
  refine (cylinder_anti x (Finset.le_sup hyT)).trans ?_
  rw [mem_cylinder_iff_eq.1 hxy]
  exact hk y

/-- Every nonempty clopen subset of the Cantor space is homeomorphic to it. -/
theorem nonempty_homeomorph_cantor_of_isClopen {U : Set Cantor} (hU : IsClopen U)
    (hne : U.Nonempty) : Nonempty (U ≃ₜ Cantor) := by
  classical
  obtain ⟨k, hk⟩ := exists_cylinder_length hU
  let ext : (Fin k → Bool) → Cantor := fun w i => if h : i < k then w ⟨i, h⟩ else false
  let I : Finset (Fin k → Bool) := Finset.univ.filter fun w => ext w ∈ U
  have hext : ∀ x : Cantor, ext (fun i : Fin k => x i) ∈ cylinder x k :=
    fun x => mem_cylinder_iff.2 fun i hi => by simp [ext, hi]
  have hUeq : U = ⋃ w ∈ I, cylinder (ext w) k := by
    ext x
    simp only [mem_iUnion, exists_prop, I, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hx
      refine ⟨fun i => x i, ?_, ?_⟩
      · exact hk x hx (hext x)
      · exact (mem_cylinder_comm _ _ _).1 (hext x)
    · rintro ⟨w, hw, hxw⟩
      exact hk _ hw hxw
  obtain ⟨x, hx⟩ := hne
  have hI : I.Nonempty :=
    ⟨fun i => x i, by simpa [I] using hk x hx (hext x)⟩
  have hd : (I : Set (Fin k → Bool)).PairwiseDisjoint fun w => cylinder (ext w) k := by
    intro w _ w' _ hww'
    refine Set.disjoint_left.2 fun y hy hy' => hww' (funext fun i => ?_)
    have h1 := (mem_cylinder_iff.1 hy) i i.isLt
    have h2 := (mem_cylinder_iff.1 hy') i i.isLt
    simpa [ext] using h1.symm.trans h2
  obtain ⟨e⟩ := nonempty_homeomorph_biUnion nonempty_homeomorph_sum_cantor hI hd
    fun w _ => (nonempty_homeomorph_cylinder (ext w) k).map Homeomorph.symm
  exact ⟨(Homeomorph.setCongr hUeq).trans e⟩

/-- For a punctured clopen set `S`, its complement is homeomorphic to the Cantor space by a
homeomorphism fixing `zero`. -/
theorem exists_homeomorph_compl_punctured {S : Set Cantor} (hS : Punctured S) :
    ∃ h : ↥Sᶜ ≃ₜ Cantor, h ⟨zero, hS.2⟩ = zero := by
  classical
  obtain ⟨k, hk⟩ := exists_cylinder_subset hS.1.isClosed.isOpen_compl hS.2
  let N := cylinder zero (k + 1)
  have hNc : IsClopen N := isClopen_cylinder _ _
  have hNS : N ⊆ Sᶜ := (cylinder_anti zero (Nat.le_succ k)).trans hk
  let r : Cantor := fun i => decide (i = k)
  have hrk : r ∈ cylinder zero k :=
    mem_cylinder_iff.2 fun i hi => by simp [r, zero, Nat.ne_of_lt hi]
  have hrN : r ∉ N := fun h => by
    have := (mem_cylinder_iff.1 h) k (Nat.lt_succ_self k)
    simp [r, zero] at this
  let R := Sᶜ \ N
  have hRc : IsClopen R := hS.1.compl.diff hNc
  obtain ⟨φR⟩ := nonempty_homeomorph_cantor_of_isClopen hRc ⟨r, hk hrk, hrN⟩
  obtain ⟨φN⟩ := nonempty_homeomorph_cantor_of_isClopen hNc.compl ⟨r, hrN⟩
  let φ : ↥Nᶜ ≃ₜ ↥R := φN.trans φR.symm
  let G : Cantor → Cantor := fun c => if hc : c ∈ N then c else (φ ⟨c, hc⟩ : Cantor)
  have hG : Continuous G := by
    refine continuous_of_continuousOn_isClopen hNc ?_ ?_
    · refine continuousOn_id.congr fun c hc => ?_
      simp [G, hc]
    · rw [continuousOn_iff_continuous_domRestrict]
      have : Nᶜ.domRestrict G = fun c => (φ c : Cantor) := by
        funext c
        have hc : (c : Cantor) ∉ N := c.property
        simp [G, hc]
      rw [this]
      exact continuous_subtypeVal.comp φ.continuous
  have hinj : Function.Injective G := by
    intro a b hab
    by_cases ha : a ∈ N <;> by_cases hb : b ∈ N <;> simp only [G, ha, hb, dite_true,
      dite_false] at hab
    · exact hab
    · exact absurd (hab ▸ (φ ⟨b, hb⟩).property.2) (by simpa using ha)
    · exact absurd (hab ▸ (φ ⟨a, ha⟩).property.2) (by simpa using hb)
    · exact congrArg Subtype.val (φ.injective (Subtype.ext hab))
  have hrange : range G = Sᶜ := by
    ext c
    constructor
    · rintro ⟨a, rfl⟩
      by_cases ha : a ∈ N
      · simpa [G, ha] using hNS ha
      · simpa [G, ha] using (φ ⟨a, ha⟩).property.1
    · intro hc
      by_cases hcN : c ∈ N
      · exact ⟨c, by simp [G, hcN]⟩
      · refine ⟨φ.symm ⟨c, hc, hcN⟩, ?_⟩
        have hn : (φ.symm ⟨c, hc, hcN⟩ : Cantor) ∉ N := (φ.symm ⟨c, hc, hcN⟩).property
        simp [G, hn]
  let e : Cantor ≃ₜ ↥Sᶜ :=
    (hG.isClosedEmbedding hinj).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr hrange)
  have hzN : zero ∈ N := self_mem_cylinder _ _
  have he : e zero = ⟨zero, hS.2⟩ := Subtype.ext (show G zero = zero by simp [G, hzN])
  exact ⟨e.symm, by rw [← he, Homeomorph.symm_apply_apply]⟩

end TopologyByExample.VanMillEberlein
