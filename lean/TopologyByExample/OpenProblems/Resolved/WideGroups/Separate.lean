/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Fusion
public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Criterion

/-!
# Extending the local character

Well-order the equations, adding their proposed limits one at a time.
A countable subsystem around each nonzero point suffices for separating
that point. The character then extends along the whole well-order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open PowerSpectrum MixedGroups

variable {I J G : Type} [AddCommGroup G] [LinearOrder J] [WellFoundedLT J]

theorem separate (A : System J G) (P : Labels I) (d : J → I)
    (S : I → AddSubgroup (ℕ → G)) (hm : ∀ j, (fun n ↦ A.s j n - A.e j) ∈ S (d j))
    (h : ∀ i, Escapes (P.p i) (S i)) {x : G} (hx : x ≠ 0) :
    ∃ φ : G →+ UnitAddCircle, φ x ≠ 0 ∧
      ∀ j, Tendsto (φ ∘ A.s j) (P.p (d j)) (𝓝 (φ (A.e j))) := by
  obtain ⟨B, hc, hxB, hB⟩ := A.countable_subsystem x
  let T := {j | A.e j ∈ B}
  have : Countable T := (hc.preimage A.inj).to_subtype
  have : Countable B := hc.to_subtype
  have hx' : (⟨x, hxB⟩ : B) ≠ 0 := fun he ↦ hx (congrArg Subtype.val he)
  let s (j : T) (n : ℕ) : B := ⟨A.s j.val n - A.e j.val, B.sub_mem
    (A.covered hB _ j.property n) j.property⟩
  let π : (ℕ → B) →+ (ℕ → G) := {
    toFun := fun a n ↦ (a n).val
    map_zero' := rfl
    map_add' := fun _ _ ↦ rfl }
  have hv (i) : Escapes (P.p i) ((S i).comap π) := by
    intro a ha g hg
    exact Subtype.ext (h i (π a) ha g.val (hg.mono fun n hn ↦ congrArg Subtype.val hn))
  obtain ⟨ψ, hψ, ht⟩ := solve hx' P (fun j : T ↦ d j.val) s
    (fun i ↦ (S i).comap π) (fun j ↦ hm j.val) hv
  obtain ⟨χ, he⟩ := (Module.Baer.of_divisible UnitAddCircle).extension_property_addMonoidHom
    B.subtype B.subtype_injective ψ
  have heq (y : B) : χ y.val = ψ y := DFunLike.congr_fun he y
  have hs (j) (hj : A.e j ∈ B) : Tendsto (χ ∘ A.s j) (P.p (d j)) (𝓝 (χ (A.e j))) := by
    have ht' : Tendsto (fun n ↦ χ (A.s j n - A.e j)) (P.p (d j)) (𝓝 0) :=
      (ht ⟨j, hj⟩).congr fun n ↦ (heq (s ⟨j, hj⟩ n)).symm
    simpa [Function.comp_def] using ht'.add_const (χ (A.e j))
  obtain ⟨φ, hφ, hlim⟩ := A.extend hB χ (fun j ↦ P.p (d j)) hs
  exact ⟨φ, ((hφ _ hxB).trans (heq ⟨x, hxB⟩)).trans_ne hψ, hlim⟩

theorem assign {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) (hI : ∀ j : J, #(Iio j) < κ)
    (m : J → ℕ) (s : J → ℕ → G) (hk : ∀ j n, m j • s j n = 0)
    (h : ∀ j, Supply G κ (m j)) :
    ∃ A : System J G, A.s = s ∧ A.m = m := by
  let C j := range (s j)
  let P (j : J) (f : ∀ k, k < j → G) (x : G) :=
    x ∉ prior C j f ∧ m j • x = 0 ∧ ∀ q : ℤ, q • x ∈ prior C j f → (m j : ℤ) ∣ q
  obtain ⟨e, he⟩ := recursive_choice P fun j f _ ↦
    h j _ (prior_small hκ hI (fun _ ↦ countable_range _) j f)
  exact ⟨{
    m := m
    s := s
    e := e
    H := fun j ↦ prior C j (fun k _ ↦ e k)
    mem := fun j n ↦ prior_mem (mem_range_self n)
    monotone := fun _ _ hj ↦ prior_mono C e hj
    free := fun j ↦ (he j).2.2
    fresh := fun j ↦ (he j).1
    kill := fun j ↦ (he j).2.1
    kill_seq := hk }, rfl, rfl⟩

end TopologyByExample.OpenProblems.Resolved.WideGroups
