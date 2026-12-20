/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotSquare
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Finite-coordinate motions of the Hilbert cube

Reserve one coordinate to play the role of the first coordinate of a square.
On its zero face we can approximate prescribed output values in finitely many
coordinates if these values depend only on the remaining coordinates. Accurate
estimates of the input values allow control on the whole cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set unitInterval Function

namespace TopologyByExample.Unknot

/-- The Hilbert cube in its countable product representation. -/
abbrev Cube := ℕ → I

private theorem on_pair {k i : ℕ} (hki : k ≠ i) (f : Cube → I × I → I × I)
    (hc : Continuous fun z : Cube × I × I ↦ f z.1 z.2)
    (hb : ∀ x, Bijective (f x)) (hf : ∀ x y, (∀ j, j ≠ k → j ≠ i → x j = y j) → f x = f y) :
    ∃ h : Cube ≃ₜ Cube, ∀ x, (h x k, h x i) = f x (x k, x i) ∧
      ∀ j, j ≠ k → j ≠ i → h x j = x j := by
  let put : Cube → I × I → Cube := fun x p ↦ update (update x k p.1) i p.2
  have hp (x : Cube) (p : I × I) : (put x p k, put x p i) = p := by simp [put, hki]
  have hr (x : Cube) (p : I × I) (j : ℕ) (h : j ≠ k) (h' : j ≠ i) :
      put x p j = x j := by simp [put, h, h']
  let g := fun x : Cube ↦ put x (f x (x k, x i))
  have hg : Continuous g := by
    have hm := hc.comp (f := fun x : Cube ↦ (x, x k, x i)) (by fun_prop)
    exact (continuous_id.update k hm.fst).update i hm.snd
  have hbg : Bijective g := by
    constructor
    · intro x y he
      have hxy (j) (hj : j ≠ k) (hji : j ≠ i) : x j = y j := by
        rw [← hr x (f x (x k, x i)) j hj hji, ← hr y (f y (y k, y i)) j hj hji]
        exact congrFun he j
      have he' : f x (x k, x i) = f y (y k, y i) := by
        rw [← hp x (f x (x k, x i)), ← hp y (f y (y k, y i))]
        exact congrArg (fun z : Cube ↦ (z k,z i)) he
      rw [hf x y hxy] at he'
      obtain ⟨hk, hi⟩ := Prod.mk.inj ((hb y).injective he')
      funext j
      by_cases hj : j = k
      · exact hj.symm ▸ hk
      by_cases hji : j = i
      · exact hji.symm ▸ hi
      exact hxy j hj hji
    · intro y
      obtain ⟨p, he⟩ := (hb y).surjective (y k, y i)
      refine ⟨put y p, ?_⟩
      unfold g
      rw [hf _ y (hr y p), hp, he]
      funext j
      by_cases hj : j = k
      · subst j; simp [put, hki]
      by_cases hji : j = i
      · subst j; simp [put]
      simp [put, hj, hji]
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g hbg) hg,
    fun x ↦ ⟨hp x _, hr x _⟩⟩

private theorem slides (E : Finset ℕ) {k : ℕ} (hk : k ∉ E)
    {α : ℝ} (hα : 0 < α) (hα' : α < 1)
    {F Z : Cube → Cube} (hF : Continuous F) (hZ : Continuous Z)
    (hread : ∀ x y : Cube, (∀ j, j ≠ k → j ∉ E → x j = y j) → F x = F y ∧ Z x = Z y) :
    ∃ h : Cube ≃ₜ Cube, ∀ x,
      (∀ j, j ≠ k → j ∉ E → h x j = x j) ∧
      (∀ i ∈ E, |(h x i : ℝ) - x i| ≤ |(F x i : ℝ) - Z x i|) ∧
      (x k = 0 → h x k = 0 ∧
        ∀ i ∈ E, |(h x i : ℝ) - F x i| ≤ |(x i : ℝ) - Z x i| + α ∧
          (F x i = 0 → Z x i = 1 → (h x i : ℝ) ≤ α)) := by
  obtain ⟨f, hc, hb, hm, hface, hfull⟩ := exists_slide hα hα'
  induction E using Finset.induction_on with
  | empty => exact ⟨Homeomorph.refl _, by simp⟩
  | @insert i E hi ih =>
    have hnot {j} (hj : j ∉ insert i E) : j ≠ i ∧ j ∉ E := by simpa using hj
    obtain ⟨hki, hk'⟩ := hnot hk
    obtain ⟨h, hh⟩ := ih hk' fun x y hxy ↦
      hread x y fun j hj hji ↦ hxy j hj (hnot hji).2
    let g := fun x : Cube ↦ f (F x i) (Z x i)
    have hg : Continuous fun z : Cube × I × I ↦ g z.1 z.2 := by
      exact hc.comp (f := fun z : Cube × I × I ↦ (F z.1 i, Z z.1 i, z.2)) (by fun_prop)
    have hgr (x y : Cube) (hxy : ∀ j, j ≠ k → j ≠ i → x j = y j) : g x = g y := by
      obtain ⟨h₁,h₂⟩ := hread x y fun j hj hji ↦ hxy j hj (hnot hji).1
      simp only [g, h₁, h₂]
    obtain ⟨t, ht⟩ := on_pair hki g hg (fun x ↦ hb _ _) hgr
    refine ⟨h.trans t, fun x ↦ ?_⟩
    obtain ⟨hx, hxm, hxf⟩ := hh x
    obtain ⟨he, ht'⟩ := ht (h x)
    have he' : (t (h x) k, t (h x) i) = f (F x i) (Z x i) (h x k, x i) := by
      obtain ⟨h₁,h₂⟩ := hread (h x) x fun j hj hji ↦ hx j hj (hnot hji).2
      simpa only [g, h₁, h₂, hx i hki.symm hi] using he
    have htE (j) (hj : j ∈ E) : t (h x) j = h x j :=
      ht' j (ne_of_mem_of_not_mem hj hk') (ne_of_mem_of_not_mem hj hi)
    simp only [Homeomorph.trans_apply, Finset.forall_mem_insert]
    refine ⟨fun j hj hji ↦ ?_, ⟨?_, fun j hj ↦ ?_⟩, fun h₀ ↦ ?_⟩
    · obtain ⟨hj₁,hj₂⟩ := hnot hji
      exact (ht' j hj hj₁).trans (hx j hj hj₂)
    · simpa only [← congrArg Prod.snd he'] using hm (F x i) (Z x i) (h x k, x i)
    · rw [htE j hj]
      exact hxm j hj
    · obtain ⟨hz, hf⟩ := hxf h₀
      rw [hz] at he'
      have hk₁ := congrArg Prod.fst he'
      have hi₁ := congrArg Prod.snd he'
      refine ⟨hk₁.trans (hface _ _ _).1, ?_, fun j hj ↦ ?_⟩
      · refine ⟨by simpa only [← hi₁] using (hface (F x i) (Z x i) (x i)).2, ?_⟩
        intro h₁ h₂
        rw [h₁, h₂] at hi₁
        simpa only [← hi₁] using hfull (x i)
      · rw [htE j hj]
        exact hf j hj

private theorem reset (E : Finset ℕ) {k : ℕ} (hk : k ∉ E) {α : ℝ} (hα : 0 < α) (hα' : α < 1) :
    ∃ h : Cube ≃ₜ Cube, ∀ x, (∀ j, j ≠ k → j ∉ E → h x j = x j) ∧
      (x k = 0 → h x k = 0 ∧ ∀ i ∈ E, (h x i : ℝ) ≤ α) := by
  obtain ⟨h, hh⟩ := slides E hk hα hα' (F := fun _ _ ↦ 0) (Z := fun _ _ ↦ 1)
    continuous_const continuous_const (fun _ _ _ ↦ ⟨rfl, rfl⟩)
  refine ⟨h, fun x ↦ ⟨(hh x).1, fun hx ↦ ?_⟩⟩
  obtain ⟨he, ht⟩ := (hh x).2.2 hx
  exact ⟨he, fun i hi ↦ (ht i hi).2 rfl rfl⟩

private theorem write (E : Finset ℕ) {k : ℕ} (hk : k ∉ E) {α : ℝ} (hα : 0 < α)
    (hα' : α < 1) {F : Cube → Cube} (hF : Continuous F)
    (hread : ∀ x y : Cube, (∀ j, j ≠ k → j ∉ E → x j = y j) → F x = F y) :
    ∃ h : Cube ≃ₜ Cube, ∀ x, (∀ j, j ≠ k → j ∉ E → h x j = x j) ∧
      (x k = 0 → h x k = 0 ∧ ∀ i ∈ E, |(h x i : ℝ) - F x i| ≤ 2 * α) := by
  obtain ⟨g, hg⟩ := reset E hk hα hα'
  obtain ⟨h, hh⟩ := slides E hk hα hα' hF (Z := fun _ _ ↦ 0) continuous_const
    (fun x y hxy ↦ ⟨hread x y hxy, rfl⟩)
  refine ⟨g.trans h, fun x ↦ ?_⟩
  obtain ⟨hg₀, hg₁⟩ := hg x
  obtain ⟨hh₀, -, hh₁⟩ := hh (g x)
  refine ⟨fun j hj hji ↦ (hh₀ j hj hji).trans (hg₀ j hj hji), fun hx ↦ ?_⟩
  obtain ⟨he, ht⟩ := hg₁ hx
  obtain ⟨he', ht'⟩ := hh₁ he
  refine ⟨he', fun i hi ↦ ?_⟩
  have hm := (ht' i hi).1
  rw [hread _ _ hg₀, Set.Icc.coe_zero, sub_zero, abs_of_nonneg (g x i).property.1] at hm
  rw [Homeomorph.trans_apply]
  linarith [ht i hi]

private theorem write_controlled {D E : Finset ℕ} (hD : D ⊆ E)
    {k : ℕ} (hk : k ∉ E) {α : ℝ} (hα : 0 < α) (hα' : α < 1)
    {F Z : Cube → Cube} (hF : Continuous F) (hZ : Continuous Z)
    (hread : ∀ x y : Cube, (∀ j, j ≠ k → j ∉ E → x j = y j) → Z x = Z y) :
    ∃ h : Cube ≃ₜ Cube, ∀ x,
      (∀ i ∈ D, |(h x i : ℝ) - x i| ≤ |(F (Z x) i : ℝ) - Z x i|) ∧
      (x k = 0 → (∀ i ∈ D, |(x i : ℝ) - Z x i| ≤ 2 * α) →
        ∀ i ∈ E, |(h x i : ℝ) - F (Z x) i| ≤ 3 * α) := by
  have hk' : k ∉ E \ D := fun ht ↦ hk (Finset.mem_sdiff.mp ht).1
  have hread' (x y : Cube) (hxy : ∀ j, j ≠ k → j ∉ E \ D → x j = y j) : Z x = Z y :=
    hread x y fun j hj hji ↦ hxy j hj fun ht ↦ hji (Finset.mem_sdiff.mp ht).1
  obtain ⟨g, hg⟩ := write _ hk' hα hα' (hF.comp hZ) fun x y hxy ↦ congrArg F (hread' x y hxy)
  obtain ⟨h, hh⟩ := slides D (fun ht ↦ hk (hD ht)) hα hα' (hF.comp hZ) hZ fun x y hxy ↦ by
    have he := hread x y fun j hj hji ↦ hxy j hj fun ht ↦ hji (hD ht)
    exact ⟨congrArg F he, he⟩
  refine ⟨g.trans h, fun x ↦ ?_⟩
  obtain ⟨hg₀, hg₁⟩ := hg x
  obtain ⟨hh₀, hh₁, hh₂⟩ := hh (g x)
  have hz := hread' _ _ hg₀
  have hgD (i) (hi : i ∈ D) : g x i = x i :=
    hg₀ i (ne_of_mem_of_not_mem (hD hi) hk) fun ht ↦ (Finset.mem_sdiff.mp ht).2 hi
  simp only [Homeomorph.trans_apply, comp_apply, hz] at hh₁ hh₂ ⊢
  constructor
  · intro i hi
    simpa only [hgD i hi] using hh₁ i hi
  · intro hx hdx i hi
    obtain ⟨h₀, h₁⟩ := hg₁ hx
    by_cases hid : i ∈ D
    · have hv := ((hh₂ h₀).2 i hid).1
      rw [hgD i hid] at hv
      linarith [hdx i hid]
    · rw [hh₀ i (ne_of_mem_of_not_mem hi hk) hid]
      exact (h₁ i (Finset.mem_sdiff.mpr ⟨hi, hid⟩)).trans (by linarith)

/-- Approximate the action of `F` on a face. The input `z` actually used is close to
the original on any specified finite set `B`. On `D` the motion on the entire cube
is no greater than the corresponding displacement under `F` at some point. -/
theorem approximate_face {D E B : Finset ℕ} (hD : D ⊆ E) (hE : E ⊆ B)
    {k : ℕ} (hk : k ∉ B) {α : ℝ} (hα : 0 < α) (hα' : α < 1)
    {F : Cube → Cube} (hF : Continuous F) :
    ∃ h : Cube ≃ₜ Cube, ∀ x, ∃ z : Cube,
      (∀ i ∈ D, |(h x i : ℝ) - x i| ≤ |(F z i : ℝ) - z i|) ∧
      (x k = 0 → (∀ i ∈ B, |(z i : ℝ) - x i| ≤ 2 * α) ∧
        ∀ i ∈ E, |(h x i : ℝ) - F z i| ≤ 3 * α) := by
  obtain ⟨N, hN⟩ := (insert k B).exists_nat_subset_range
  have hkN := Finset.mem_range.mp (hN (Finset.mem_insert_self _ _))
  have hBN (i) (hi : i ∈ B) := Finset.mem_range.mp (hN (Finset.mem_insert_of_mem hi))
  let L := B.image (N + ·)
  have hL (j) (hj : j ∈ L) : N ≤ j := by
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hj
    exact Nat.le_add_right _ _
  let store := fun x : Cube ↦ fun j ↦ if j ∈ L then x (j - N) else (0 : I)
  have hstore : Continuous store := by
    apply continuous_pi
    intro j
    unfold store
    by_cases hj : j ∈ L <;> simp only [hj, ite_true, ite_false] <;> fun_prop
  have hread (x y : Cube) (hxy : ∀ j, j ≠ k → j ∉ L → x j = y j) : store x = store y := by
    funext j
    unfold store
    split
    · next hj =>
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hj
      rw [Nat.add_sub_cancel_left]
      exact hxy i (ne_of_mem_of_not_mem hi hk) fun ht ↦ (hBN i hi).not_ge (hL _ ht)
    · rfl
  obtain ⟨g, hg⟩ := write L (fun ht ↦ hkN.not_ge (hL _ ht)) hα hα' hstore hread
  let Z := fun x : Cube ↦ fun i ↦ x (N + i)
  have hZ : Continuous Z := continuous_pi fun i ↦ continuous_apply _
  have hdep (x y : Cube) (hxy : ∀ j, j ≠ k → j ∉ E → x j = y j) : Z x = Z y := by
    funext i
    exact hxy _ (by omega) fun ht ↦ (hBN _ (hE ht)).not_ge (Nat.le_add_right _ _)
  obtain ⟨h, hh⟩ := write_controlled hD (fun ht ↦ hk (hE ht)) hα hα' hF hZ hdep
  refine ⟨g.trans h, fun x ↦ ⟨Z (g x), ?_, fun hx ↦ ?_⟩⟩
  · intro i hi
    have hi' := hE (hD hi)
    have he := (hg x).1 i (ne_of_mem_of_not_mem hi' hk) fun ht ↦ (hBN i hi').not_ge (hL _ ht)
    simpa only [Homeomorph.trans_apply, he] using (hh (g x)).1 i hi
  · obtain ⟨h₀, h₁⟩ := (hg x).2 hx
    have hz (i) (hi : i ∈ B) : |(Z (g x) i : ℝ) - x i| ≤ 2 * α := by
      have hil : N + i ∈ L := Finset.mem_image.mpr ⟨i, hi, rfl⟩
      simpa only [Z, store, ite_eq_left hil, Nat.add_sub_cancel_left] using h₁ _ hil
    refine ⟨hz, (hh (g x)).2 h₀ fun i hi ↦ ?_⟩
    have hi' := hE (hD hi)
    have he := (hg x).1 i (ne_of_mem_of_not_mem hi' hk) fun ht ↦ (hBN i hi').not_ge (hL _ ht)
    rw [he, abs_sub_comm]
    exact hz i hi'

end TopologyByExample.Unknot
