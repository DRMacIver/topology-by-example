/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
TBE-OP-3132: not every Sokolov space has a point-countable π-base.

Witness: the countable subspace `D ⊆ Bool^(ℕ → Bool)` of functions that factor through restriction
to finitely many coordinates. Countable Tychonoff spaces are Sokolov (take `f = id`); a
point-countable π-base of a countable space is countable; and `D` has no countable π-base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3132

open TopologyByExample.OpenProblems.QagtPartQ2

/-- The (uncountable) index set: Cantor space as a type. -/
abbrev I := ℕ → Bool

/-- Functions on `I` depending only on the first `n` coordinates. -/
def lift (n : ℕ) (g : (Fin n → Bool) → Bool) : I → Bool := fun i => g (fun k => i k)

/-- The countable set of finitely determined functions. -/
def D : Set (I → Bool) := ⋃ n, range (lift n)

lemma D_countable : D.Countable := countable_iUnion fun _ => countable_range _

instance : Countable D := D_countable.to_subtype

lemma I_not_countable (A : Set I) (hA : A.Countable) : ∃ t, t ∉ A := by
  by_contra h
  push Not at h
  have huniv : (univ : Set I).Countable := hA.mono fun x _ => h x
  have : Countable I := countable_univ_iff.mp huniv
  have hne : Nonempty I := ⟨fun _ => false⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat I
  obtain ⟨m, hm⟩ := hf (fun n => !(f n n))
  have := congrFun hm m
  cases h' : f m m <;> simp_all

/-- Extension lemma: a finitely determined function can be modified to take value `true` at a
new point `t` while keeping its values on a finite set not containing `t`. -/
lemma extend (x : I → Bool) (hx : x ∈ D) (s : Finset I) (t : I) (ht : t ∉ s) :
    ∃ y ∈ D, (∀ i ∈ s, y i = x i) ∧ y t = true := by
  classical
  obtain ⟨n, g, rfl⟩ := mem_iUnion.mp hx
  have hk : ∀ i ∈ s, ∃ k, i k ≠ t k := by
    intro i hi
    by_contra hc
    push Not at hc
    exact ht (funext hc ▸ hi)
  choose! k hk using hk
  set m := n + s.sup k + 1 with hm
  let h : (Fin m → Bool) → Bool := fun r =>
    if r = (fun j : Fin m => t j) then true
    else g (fun j : Fin n => r (Fin.castLE (by omega) j))
  refine ⟨lift m h, mem_iUnion.mpr ⟨m, h, rfl⟩, ?_, ?_⟩
  · intro i hi
    have hlt : k i < m := by
      have := Finset.le_sup (f := k) hi
      omega
    have hne : (fun j : Fin m => i j) ≠ (fun j : Fin m => t j) := by
      intro he
      exact hk i hi (congrFun he ⟨k i, hlt⟩)
    simp only [lift, h, hne, ite_false]
    rfl
  · simp [lift, h]

/-- Every open set of `D` contains a cylinder around each of its points. -/
lemma cyl (U : Set D) (hU : IsOpen U) (x : D) (hx : x ∈ U) :
    ∃ s : Finset I, ∀ y : D, (∀ i ∈ s, y.val i = x.val i) → y ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨s, u, hu, hsub⟩ := isOpen_pi_iff.mp hV x.val hx
  refine ⟨s, fun y hy => hsub ?_⟩
  intro i hi
  rw [hy i hi]
  exact (hu i hi).2

lemma isSokolov : IsSokolovSpace D := by
  refine ⟨inferInstance, fun F _ => ⟨id, continuous_id, ?_, fun n p hp => hp⟩⟩
  refine ⟨range (fun y : range (id : D → D) => ({y} : Set (range (id : D → D)))),
    countable_range _, ?_⟩
  intro U _ x hx
  exact ⟨{x}, ⟨x, rfl⟩, rfl, by simpa using hx⟩

lemma not_pcpb : ¬ HasPointCountablePiBase D := by
  rintro ⟨P, hP, hπ, hpc⟩
  -- P is countable
  have hPc : P.Countable := by
    refine (countable_iUnion fun x : D => hpc x).mono ?_
    intro U hU
    obtain ⟨x, hx⟩ := (hP U hU).2
    exact mem_iUnion.mpr ⟨x, hU, hx⟩
  have hs : ∀ U ∈ P, ∃ x ∈ U, ∃ s : Finset I, ∀ y : D, (∀ i ∈ s, y.val i = x.val i) → y ∈ U := by
    intro U hU
    obtain ⟨x, hx⟩ := (hP U hU).2
    exact ⟨x, hx, cyl U (hP U hU).1 x hx⟩
  choose x hx s hs using hs
  have hA : (⋃ U, ⋃ (hU : U ∈ P), ((s U hU : Finset I) : Set I)).Countable :=
    hPc.biUnion fun U hU => (s U hU).countable_toSet
  obtain ⟨t, ht⟩ := I_not_countable _ hA
  let W : Set D := {z | z.val t = false}
  have hWo : IsOpen W := by
    have hc : Continuous (fun z : D => z.val t) := (continuous_apply t).comp continuous_subtypeVal
    exact hc.isOpen_preimage ({false} : Set Bool) (isOpen_discrete _)
  have hWn : W.Nonempty :=
    ⟨⟨lift 0 (fun _ => false), mem_iUnion.mpr ⟨0, _, rfl⟩⟩, rfl⟩
  obtain ⟨U, hU, hUW⟩ := hπ W hWo hWn
  have htU : t ∉ s U hU := fun h => ht (mem_iUnion₂.mpr ⟨U, hU, h⟩)
  obtain ⟨y, hyD, hya, hyt⟩ := extend (x U hU).val (x U hU).property (s U hU) t htU
  have hyU : (⟨y, hyD⟩ : D) ∈ U := hs U hU ⟨y, hyD⟩ hya
  have := hUW hyU
  simp [W, hyt] at this

/-- Verified resolution of TBE-OP-3132. -/
public theorem disproved : ¬ TkachukSokolovHasPointCountablePiBase :=
  fun h => not_pcpb (h D isSokolov)

end TopologyByExample.OpenProblems.Solutions.TbeOp3132
