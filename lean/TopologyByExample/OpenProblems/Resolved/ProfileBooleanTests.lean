/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import Mathlib.GroupTheory.FiniteAbelian.Basic
import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
import Mathlib.Tactic

/-!
# Character tests on Boolean groups

For a compact metrizable group of exponent two, every countable
subgroup is characterized. Finite batches of characters vanishing on
the first few generators test membership in neighborhoods of the
finite subgroups they generate.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BooleanTests


open SpmAndArxivSurveys Solutions.CompactAbelian TopologicalSpace

variable {X : Type} [CommGroup X] [TopologicalSpace X]

/-- Values of a character on a Boolean group are signs. -/
public theorem sign_cases {z : Circle} (h : z ^ 2 = 1) : z = 1 ∨ z = -1 := by
  have he : (z : ℂ) ^ 2 = 1 := by rw [← Circle.coe_pow, h, Circle.coe_one]
  exact (sq_eq_one_iff.mp he).imp Circle.ext Circle.ext

omit [TopologicalSpace X] in
theorem eventually_one (h2 : ∀ x : X, x ^ 2 = 1) (v : ℕ → (X →* Circle)) (x : X) :
    Tendsto (fun n => v n x) atTop (𝓝 1) ↔ ∀ᶠ n in atTop, v n x = 1 := by
  have hn : (1 : Circle) ≠ -1 := by
    intro h
    have : (1:ℂ) = -1 := congrArg Subtype.val h
    norm_num at this
  constructor
  · intro ht
    have h : ∀ᶠ n in atTop, v n x ≠ -1 :=
      ht (isClosed_singleton.isOpen_compl.mem_nhds hn)
    filter_upwards [h] with n hne
    exact (sign_cases (by rw [← map_pow, h2, map_one])).resolve_right hne
  exact fun h => tendsto_const_nhds.congr' (h.mono fun _ e => e.symm)

variable [IsTopologicalGroup X] [T2Space X] [CompactSpace X]

theorem separate {H : Subgroup X} (hf : (H : Set X).Finite) {x : X} (hx : x ∉ H) :
    ∃ χ : ContinuousMonoidHom X Circle, (∀ y ∈ H, χ y = 1) ∧ χ x ≠ 1 := by
  have : IsClosed (H : Set X) := hf.isClosed
  let q := QuotientGroup.mk' H
  have hq : Continuous q := continuous_quotient_mk'
  obtain ⟨χ, hχ⟩ := charsSeparate_of_compact (X ⧸ H) (q x)
    (fun he => hx (QuotientGroup.eq_one_iff _ |>.mp he))
  exact ⟨⟨χ.toMonoidHom.comp q, χ.continuous.comp hq⟩, fun y hy => by
    change χ (q y) = 1
    rw [show q y = 1 from (QuotientGroup.eq_one_iff _).mpr hy, map_one], hχ⟩

theorem finite_tests {H : Subgroup X} (hf : (H : Set X).Finite)
    {U : Set X} (hu : IsOpen U) (hh : (H : Set X) ⊆ U) :
    ∃ T : Finset (ContinuousMonoidHom X Circle),
      (∀ χ ∈ T, ∀ y ∈ H, χ y = 1) ∧ ∀ x, (∀ χ ∈ T, χ x = 1) → x ∈ U := by
  classical
  let L := {χ : ContinuousMonoidHom X Circle // ∀ y ∈ H, χ y = 1}
  let O (χ : L) := χ.val ⁻¹' {1}ᶜ
  obtain ⟨F,hF⟩ := hu.isClosed_compl.isCompact.elim_finite_subcover O
    (fun χ => isClosed_singleton.isOpen_compl.preimage χ.val.continuous) (by
      intro x hx
      obtain ⟨χ,hχ,h⟩ := separate hf (fun he => hx (hh he))
      exact mem_iUnion.mpr ⟨⟨χ,hχ⟩,h⟩)
  refine ⟨F.image Subtype.val, ?_, ?_⟩
  · intro χ h
    obtain ⟨x,_,rfl⟩ := Finset.mem_image.mp h
    exact x.property
  intro x hx
  by_contra he
  obtain ⟨χ,hχ,ho⟩ := mem_iUnion₂.mp (hF he)
  exact ho (hx _ (Finset.mem_image_of_mem _ hχ))

omit [TopologicalSpace X] [IsTopologicalGroup X] [T2Space X] [CompactSpace X] in
theorem exhaust (h2 : ∀ x : X, x ^ 2 = 1) {H : Subgroup X} (hc : (H : Set X).Countable) :
    ∃ F : ℕ → Subgroup X, Monotone F ∧ (∀ n, (F n : Set X).Finite) ∧
      ∀ x, x ∈ H ↔ ∃ n, x ∈ F n := by
  have : Countable H := hc
  obtain ⟨f,hf⟩ := exists_surjective_nat H
  let S (n : ℕ) := (fun i => (f i).val) '' Iic n
  let F (n) := Subgroup.closure (S n)
  refine ⟨F, fun _ _ h => Subgroup.closure_mono (image_mono (Iic_subset_Iic.mpr h)), ?_, ?_⟩
  · intro n
    have : Group.FG (F n) := (Group.fg_iff_subgroup_fg _).mpr
      ((Subgroup.fg_iff _).mpr ⟨S n, rfl, (finite_Iic n).image _⟩)
    have : Finite (F n) := CommGroup.finite_of_fg_isMulTorsion _ fun x =>
      isOfFinOrder_iff_pow_eq_one.mpr ⟨2, by decide, Subtype.ext (h2 x.val)⟩
    exact toFinite _
  intro x
  constructor
  · intro hx
    obtain ⟨n,hn⟩ := hf ⟨x,hx⟩
    exact ⟨n, Subgroup.subset_closure ⟨n, mem_Iic.mpr le_rfl, congrArg Subtype.val hn⟩⟩
  rintro ⟨n,hn⟩
  exact (Subgroup.closure_le H).mpr (image_subset_iff.mpr fun i _ => (f i).property) hn

omit [IsTopologicalGroup X] [T2Space X] [CompactSpace X] in
theorem concatenate (T : ℕ → Finset (ContinuousMonoidHom X Circle)) :
    ∃ v : ℕ → ContinuousMonoidHom X Circle, ∀ x,
      (∀ᶠ n in atTop, v n x = 1) ↔ ∀ᶠ n in atTop, ∀ χ ∈ T n, χ x = 1 := by
  classical
  let J := Σ n, ↥(T n)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat J
  let v := extend e (fun j : J => j.2.val) (fun _ => 1)
  have hv (a : J) : v (e a) = a.2.val := he.extend_apply _ _ a
  refine ⟨v, fun x => ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  constructor
  · intro h
    have hf : {n | v n x ≠ 1}.Finite := h
    apply (((hf.preimage he.injOn).image Sigma.fst).subset)
    intro n hn
    obtain ⟨χ,hχ,hx⟩ := not_forall₂.mp hn
    exact ⟨⟨n,χ,hχ⟩, show v (e _) x ≠ 1 by rw [hv]; exact hx, rfl⟩
  intro h
  have hf : {n | ¬ ∀ χ ∈ T n, χ x = 1}.Finite := h
  have hs := hf.sigma (t := fun n => (univ : Set ↥(T n))) (fun n _ => finite_univ)
  apply (hs.image e).subset
  intro n hn
  change v n x ≠ 1 at hn
  by_cases hn' : ∃ j, e j = n
  · obtain ⟨j,rfl⟩ := hn'
    rw [hv] at hn
    exact ⟨j, ⟨fun hc => hn (hc j.2.val j.2.property), trivial⟩, rfl⟩
  simp [v, hn'] at hn

omit [CompactSpace X] in
theorem small (F : Subgroup X) (hf : (F : Set X).Finite) :
    ∃ W ∈ 𝓝 (1 : X), ∀ x y, x ∈ W → y ∈ W → x / y ∈ F → x = y := by
  let U := ((F : Set X) \ {1})ᶜ
  have hu : U ∈ 𝓝 (1 : X) := (hf.sdiff (t := {1})).isClosed.isOpen_compl.mem_nhds
    (by simp)
  have hd : Tendsto (fun p : X × X => p.1 / p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
    rw [← nhds_prod_eq]
    simpa using continuous_div'.tendsto ((1,1) : X × X)
  obtain ⟨A,ha,B,hb,h⟩ := Filter.mem_prod_iff.mp (hd hu)
  refine ⟨A ∩ B, inter_mem ha hb, fun x y hx hy hxy => ?_⟩
  exact div_eq_one.mp (by_contra fun he => h (a := (x,y)) ⟨hx.1,hy.2⟩ ⟨hxy,he⟩)

/-- Countable subgroups of compact metrizable Boolean groups are characterized. -/
public theorem characterized [FirstCountableTopology X] (h2 : ∀ x : X, x ^ 2 = 1)
    {H : Subgroup X} (hc : (H : Set X).Countable) : IsCharacterizedSubgroup H := by
  obtain ⟨F, hm, hf, hF⟩ := exhaust h2 hc
  obtain ⟨B,hB⟩ := (𝓝 (1:X)).exists_antitone_basis
  choose W hw he using fun n => small (F (n+1)) (hf (n+1))
  let V (n : ℕ) := interior (B n ∩ W n ∩ W (n-1))
  have hv (n) : 1 ∈ V n := mem_interior_iff_mem_nhds.mpr
    (inter_mem (inter_mem (hB.mem n) (hw n)) (hw _))
  let O (n : ℕ) := {x : X | ∃ y ∈ F n, y / x ∈ V n}
  have ho (n) : IsOpen (O n) := by
    rw [isOpen_iff_mem_nhds]
    rintro x ⟨y,hy,he⟩
    exact mem_of_superset (((continuous_const (y := y)).div' continuous_id).tendsto x
      (isOpen_interior.mem_nhds he)) (fun z hz => ⟨y,hy,hz⟩)
  have hs (n) : (F n : Set X) ⊆ O n := fun x hx => ⟨x, hx, by simpa using hv n⟩
  choose T ht hT using fun n => finite_tests (hf n) (ho n) (hs n)
  obtain ⟨v,hv'⟩ := concatenate T
  refine ⟨fun n => (v n).toMonoidHom, fun n => (v n).continuous, fun x => ?_⟩
  rw [eventually_one h2]
  change x ∈ H ↔ ∀ᶠ n in atTop, v n x = 1
  rw [hv']
  constructor
  · intro hx
    obtain ⟨k,hk⟩ := (hF x).mp hx
    exact (eventually_ge_atTop k).mono fun n hn χ hχ => ht n χ hχ x (hm hn hk)
  intro hall
  obtain ⟨N,hN⟩ := eventually_atTop.mp hall
  choose y hy hnear using fun n => (show ∃ z ∈ F (N+n), z / x ∈ V (N+n) from
    hT (N+n) x (hN (N+n) (by omega)))
  have heq (n) : y n = y 0 := by
    induction n with
    | zero => rfl
    | succ n ih =>
      refine Eq.trans ?_ ih
      apply (div_left_inj (a := x)).mp
      apply he (N+n)
      · simpa only [← Nat.add_assoc, Nat.add_sub_cancel] using (interior_subset (hnear (n+1))).2
      · exact (interior_subset (hnear n)).1.2
      rw [div_div_div_cancel_right]
      exact (F _).div_mem (hy (n+1)) (hm (Nat.le_succ _) (hy n))
  have ht' : Tendsto (fun _ : ℕ => y 0 / x) atTop (𝓝 1) :=
    hB.tendsto fun n => hB.antitone (show n ≤ N+n by omega)
      (by rw [← heq n]; exact (interior_subset (hnear n)).1.1)
  have hxy := div_eq_one.mp (tendsto_nhds_unique tendsto_const_nhds ht')
  exact hxy ▸ (hF _).mpr ⟨_,hy 0⟩

end TopologyByExample.OpenProblems.Resolved.BooleanTests
