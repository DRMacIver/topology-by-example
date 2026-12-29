/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Order
public import TopologyByExample.Forcing.FilterLaver.Property
public import TopologyByExample.Forcing.HechlerIteration.Preserve

/-!
# The iterand named by a list of sets

Take the complements of the rows of the relation on ω₁, restricted to ω.
If they list an ideal with the test property, use the associated
filter-Laver forcing. Use Hechler forcing for the remaining lists.
Both possibilities preserve narrow sequences. The proof of the preorder
properties follows Claude (Anthropic's AI model) in `FilterLaver.Property`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S I J O R A e : ZFSet.{u}}

/-- The list represents the ideal and its test property holds. -/
def Represents (V : Set ZFSet.{u}) [TransitiveModel V] (O S I : ZFSet.{u}) : Prop :=
  IdealIn V I ∧ TestedIn V I ∧
    ∀ X ∈ powersetIn V ZFSet.omega, X ∈ I ↔
      ∃ a ∈ O, ∀ k ∈ ZFSet.omega, k ∈ X ↔ ZFSet.pair a k ∉ S

theorem Represents.unique (hi : Represents V O S I) (hj : Represents V O S J) :
    I = J :=
  ZFSet.ext fun _ ↦ ⟨fun h ↦ (hj.2.2 _ (hi.1.1 h)).mpr ((hi.2.2 _ (hi.1.1 h)).mp h),
    fun h ↦ (hi.2.2 _ (hj.1.1 h)).mpr ((hj.2.2 _ (hj.1.1 h)).mp h)⟩

/-- The rule for choosing a copy on the ordinal O. -/
def Fits (V : Set ZFSet.{u}) [TransitiveModel V] (R S O : ZFSet.{u}) : Prop :=
  (∃ I ∈ V, Represents V O S I ∧ ∃ e ∈ V, Avoid.IsCopy (assignments V I) R O e) ∨
    (¬ ∃ I ∈ V, Represents V O S I) ∧ ∃ e ∈ V, Hechler.IsCopy V R O e

theorem Fits.actual (h : Fits V R S O) (hI : I ∈ V) (hi : Represents V O S I) :
    ∃ e ∈ V, Avoid.IsCopy (assignments V I) R O e := by
  rcases h with ⟨J, -, hj, h⟩ | ⟨hn, -⟩
  · exact (hj.unique hi) ▸ h
  exact (hn ⟨I, hI, hi⟩).elim

theorem exists_fits (hCH : CHIn V) (S : ZFSet.{u}) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Fits V R S (aleph1In V) := by
  by_cases h : ∃ I ∈ V, Represents V (aleph1In V) S I
  · obtain ⟨I, hI, hi⟩ := h
    obtain ⟨R, hR, hRs, he⟩ := Tower.exists_isCopy hCH (assignments_mem hI)
      ZFSet.sep_subset (empty_assignments hi.1)
    exact ⟨R, hR, hRs, .inl ⟨I, hI, hi, he⟩⟩
  obtain ⟨R, hR, hRs, he⟩ := Hechler.exists_isCopy hCH
  exact ⟨R, hR, hRs, .inr ⟨h, he⟩⟩

namespace Fits

/-- A relation that fits a family is a preorder with largest element `∅`. -/
theorem preorder (h : Fits V R S O) (h0 : ∅ ∈ O) (hRO : R ⊆ ZFSet.prod O O) :
    (∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  have ht {ξ η ζ : ZFSet.{u}} (h1 : ZFSet.pair ξ η ∈ R) (h2 : ZFSet.pair η ζ ∈ R) :
      ξ ∈ O ∧ η ∈ O ∧ ζ ∈ O :=
    ⟨(ZFSet.pair_mem_prod.mp (hRO h1)).1, ZFSet.pair_mem_prod.mp (hRO h2)⟩
  rcases h with ⟨_, -, -, e, -, h⟩ | ⟨-, e, -, h⟩
  · exact ⟨fun ξ hξ ↦ h.refl hξ, fun ξ hξ ↦ h.le_zero hξ, fun ξ η ζ h1 h2 ↦
      let ⟨a, b, c⟩ := ht h1 h2; h.trans a b c h1 h2⟩
  · exact ⟨fun ξ hξ ↦ h.refl hξ, fun ξ hξ ↦ h.le_zero h0 hξ, fun ξ η ζ h1 h2 ↦
      let ⟨a, b, c⟩ := ht h1 h2; h.trans a b c h1 h2⟩

/-- A poset that fits a family is σ-centred. -/
theorem isSigmaCentredIn (h : Fits V R S O) {P : ForcingPoset V}
    (hP : P.P = O) (hR : P.le = R) : IsSigmaCentredIn V P := by
  rcases h with ⟨I, hi, hh, e, he, h⟩ | ⟨-, e, he, h⟩
  · exact h.isSigmaCentredIn_of_union (assignments_mem hi) (empty_assignments hh.1)
      (fun _ h _ h' ↦ union_assignments hh.1 h h') hP hR he
  · exact h.isSigmaCentredIn hP hR he

/-- Every allowed order preserves all narrow sequences of the preceding model. -/
theorem robust (h : Fits V R S (aleph1In V)) (hA : A ∈ V)
    (hN : Tower.Narrow V A (aleph1In V))
    (hR : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) : Tower.Robust V A (aleph1In V) R := by
  rcases h with ⟨I, hi, ⟨hI, ht, -⟩, e, he, hc⟩ | ⟨-, e, he, hc⟩
  · refine hN.robust_of_test hA ?_
    intro Neg hn Pos hnm hpm hnp ξ hex
    have sel (Y K : ZFSet.{u}) (hY : Y ∈ V) (hK : K ∈ V) (hs : K ⊆ ZFSet.prod FS ZFSet.omega)
        (hg : ∀ t ∈ FS.{u}, ∀ j ∈ ZFSet.omega.{u}, ∃ ψ ∈ assignments V I,
          ∀ k ∈ ZFSet.omega.{u}, Avoid.Gap Y t k j → ZFSet.pair t k ∈ ψ)
        (hno : ∀ t ∈ FS.{u}, ∀ E ∈ powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega), True →
          ¬ Selects (assignments V I) K Y t E) : K ∈ assignments V I := by
      refine mem_assignments.mpr ⟨hK, hs, fun t ht' hp ↦ ?_⟩
      obtain ⟨E, hE, hsel⟩ := select_successors hI ht ht' hK hY hp fun j hj hy ↦ by
        obtain ⟨ψ, hψ, ha⟩ := hg t ht' j hj
        exact (mem_assignments.mp hψ).2.2 t ht' (positive_mono hy ha)
      exact hno t ht' E hE trivial hsel
    obtain ⟨Y, hY, W, hW, -, -, hits⟩ := exists_test_sets_of_selects (C := fun _ ↦ True) hc
      (assignments_mem hi) (fun _ h _ h' ↦ union_assignments hI h h') aleph1In_mem he
      (by unfold Definable1; zfdef) sel hn hnm hpm hnp hR hex
    exact ⟨Y, hY, W, hW, hits⟩
  · exact hc.robust aleph1In_mem he hR hA hN

end Fits

end TopologyByExample.Forcing.Malykhin
