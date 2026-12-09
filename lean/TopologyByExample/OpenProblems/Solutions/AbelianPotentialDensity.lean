/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.AbelianZariski
public import TopologyByExample.OpenProblems.TopologicalGroups
public import Mathlib.Data.ZMod.Basic

/-!
# Zariski density does not suffice for potential density

This formalizes the doubling obstruction of D. Dikranjan and D. Shakhmatov, *Hewitt–Marczewski–
Pondiczery type theorem for abelian groups and Markov's potential density*, Lemma 3.1 and
Example 3.3. It answers both parts of Question 45 in their chapter in *Open Problems in
Topology II*. A large Boolean factor ensures the cardinal bound for the original set.
Doubling kills this factor and leaves only countably many points of the set in a group
too large for those points to be dense.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function TopologyByExample.GroupTopologies
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.TopologicalGroups
open TopologyByExample.OpenProblems.Solutions.AbelianZariski
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity

private abbrev J := Set (Set ℤ)
private abbrev L := J → ℤ
private abbrev B := L → ZMod 2
private abbrev G := Multiplicative (B × L)
private def axis (k : ℤ) : G := Multiplicative.ofAdd (0, fun _ => k)
private def largeSet : Set G := {g | ∃ k : ℤ, g.toAdd.2 = fun _ => k}

private theorem axis_injective : Injective axis := fun _ _ h =>
  congrArg (fun g : G => g.toAdd.2 ∅) h

private theorem axis_subset : range axis ⊆ largeSet := by
  rintro _ ⟨k, rfl⟩
  exact ⟨k, rfl⟩

private theorem size_bound : #G ≤ (2 : Cardinal) ^ ((2 : Cardinal) ^ #largeSet) := by
  classical
  let encode (v : L) (w : L) : ZMod 2 := if v = w then 1 else 0
  have hein : Injective encode := by
    intro v w h
    by_contra hvw
    simpa [encode, Ne.symm hvw] using congrFun h v
  have hLB : #L ≤ #B := Cardinal.mk_le_of_injective hein
  have hBS : #B ≤ #largeSet := by
    let embed (b : B) : largeSet := ⟨Multiplicative.ofAdd (b, 0), 0, rfl⟩
    exact Cardinal.mk_le_of_injective (f := embed) fun _ _ h =>
      congrArg (fun g : largeSet => g.val.toAdd.1) h
  have hL : ℵ₀ ≤ #L := Cardinal.aleph0_le_mk _
  calc
    #G = #B * #L := by change #(B × L) = _; simp
    _ = #B := by rw [Cardinal.mul_eq_max (hL.trans hLB) hL, max_eq_left hLB]
    _ ≤ #largeSet := hBS
    _ ≤ _ := ((Cardinal.cantor _).trans (Cardinal.cantor _)).le

private theorem largeSet_zariski {F : Set G} (hs : largeSet ⊆ F) (hF : IsAlgebraicSet F) :
    F = univ := by
  apply algebraic_eq_univ_of_finite_inter (infinite_range_of_injective axis_injective) _
    (axis_subset.trans hs) hF
  intro w
  obtain ⟨c, n, h⟩ := exists_const_mul_zpow w
  by_cases hn : n = 0
  · by_cases hc : c = 1
    · left
      exact eq_univ_of_forall fun x => by simpa [elementarySet, h, hn] using hc
    · right
      have hz : elementarySet w = ∅ := by ext x; simp [elementarySet, h, hn, hc]
      simp [hz]
  · right
    apply Set.Subsingleton.finite
    rintro x ⟨⟨i, rfl⟩, hi⟩ y ⟨⟨j, rfl⟩, hj⟩
    have hi' : c * axis i ^ n = 1 := (h _).symm.trans hi
    have hj' : c * axis j ^ n = 1 := (h _).symm.trans hj
    have he := congrArg (fun g : G => g.toAdd.2 ∅) (mul_left_cancel (hi'.trans hj'.symm))
    change n • i = n • j at he
    exact congrArg axis (by simpa [zsmul_eq_mul, hn] using he)

/-- The points of a Hausdorff closure are distinguished by traces of neighborhoods on
any family whose range they belong to the closure of. -/
private theorem trace_injective {X I : Type} [TopologicalSpace X] [T2Space X] (f : I → X) :
    InjOn (fun x : X => {s : Set I | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ f ⁻¹' U = s})
      (closure (range f)) := by
  intro x _ y hy h
  by_contra hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation hxy
  have ht : f ⁻¹' U ∈ {s : Set I | ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ f ⁻¹' W = s} :=
    (Set.ext_iff.mp h (f ⁻¹' U)).mp ⟨U, hU, hxU, rfl⟩
  obtain ⟨W, hW, hyW, hpre⟩ := ht
  obtain ⟨_, ⟨hw, hv⟩, i, rfl⟩ := mem_closure_iff.mp hy (W ∩ V) (hW.inter hV) ⟨hyW, hyV⟩
  exact Set.disjoint_left.mp hd (show i ∈ f ⁻¹' U from hpre ▸ hw) hv

private theorem not_dense (t : TopologicalSpace G) (hG : @IsTopologicalGroup G t _)
    (hT : @T2Space G t) (hd : @Dense G t largeSet) : False := by
  let := t
  let := hG
  let := hT
  classical
  let double (g : G) := g * g
  have hc : Continuous double := continuous_id.mul continuous_id
  have hsub : double '' largeSet ⊆ range axis := by
    rintro _ ⟨g, ⟨k, hk⟩, rfl⟩
    refine ⟨k + k, ?_⟩
    change ((0 : B), fun _ : J => k + k) = g.toAdd + g.toAdd
    apply Prod.ext
    · funext i
      change 0 = g.toAdd.1 i + g.toAdd.1 i
      rw [← two_mul, show (2 : ZMod 2) = 0 by decide, zero_mul]
    · funext i
      change k + k = g.toAdd.2 i + g.toAdd.2 i
      rw [hk]
  have hcl (g : G) : double g ∈ closure (range axis) :=
    closure_mono hsub (image_closure_subset_closure_image hc ⟨g, hd g, rfl⟩)
  let code (s : Set J) : G := Multiplicative.ofAdd (0, fun j => if j ∈ s then 1 else 0)
  have hcode : Injective (double ∘ code) := by
    intro s t he
    ext j
    have he' := congrArg (fun g : G => g.toAdd.2 j) he
    change (if j ∈ s then (1 : ℤ) else 0) + (if j ∈ s then 1 else 0) =
      (if j ∈ t then 1 else 0) + (if j ∈ t then 1 else 0) at he'
    by_cases hs : j ∈ s <;> by_cases ht : j ∈ t <;> simp_all
  apply cantor_injective fun s : Set J =>
    {a : Set ℤ | ∃ U : Set G, IsOpen U ∧ double (code s) ∈ U ∧ axis ⁻¹' U = a}
  intro s t h
  exact hcode (trace_injective axis (hcl (code s)) (hcl (code t)) h)

/-- Question 45(i) (TBE-OP-1971) fails even when the Zariski-dense set contains an infinite
cyclic subgroup. -/
theorem not_potentially_dense :
    ¬ DikranjanShakhmatovPotentialDensityAbelian := by
  intro h
  obtain ⟨t, hG, hT, hd⟩ := h G largeSet
    ((infinite_range_of_injective axis_injective).mono axis_subset) size_bound
    (fun _ hF hs => largeSet_zariski hs hF)
  exact @not_dense t hG hT hd

/-- Question 45(ii) (TBE-OP-3312) also has a negative answer for the same group and subset. -/
theorem not_potentially_dense_precompact :
    ¬ DikranjanShakhmatovPotentialDensityPrecompactAbelian := by
  classical
  intro h
  obtain ⟨t, hG, hT, hd⟩ := h G largeSet
    ((infinite_range_of_injective axis_injective).mono axis_subset) size_bound (by
      intro S hs x
      have hF : IsAlgebraicSet (⋃ w ∈ S, elementarySet w) := by
        refine ⟨{S}, ?_⟩
        change (⋃ w ∈ S, elementarySet w) = ⋂ s ∈ ({S} : Set _), ⋃ w ∈ s, elementarySet w
        simp
      exact largeSet_zariski hs hF ▸ mem_univ x)
  exact @not_dense t hG.1 hT hd

end TopologyByExample.OpenProblems.Solutions.AbelianPotentialDensity
