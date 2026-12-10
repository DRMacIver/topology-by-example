/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
public import TopologyByExample.Slices.FiniteT0.Homology

/-!
# The Euler characteristic of a finite T₀ space

The rational Euler characteristic of a finite T₀ space is the alternating count of the
nonempty chains of its specialization order.

The proof inducts on the number of points. For a minimal point `b`, the principal upper set
`U = [b, ∞)` is open and contractible, and `V = X ∖ {b}` is open; Mayer–Vietoris for this cover,
with `U ∩ V = (b, ∞)`, gives `χ(X) = χ(V) + 1 - χ((b, ∞))`, which is also the recursion obeyed by
the chain count. The additivity of Euler characteristics along the Mayer–Vietoris sequence is a
rank–nullity computation (Mathlib's `Module.sum_neg_one_pow_finrank_eq_zero_of_exact` concerns
sequences indexed by `Fin`, which does not match the three-periodic indexing here).

## Main definitions and results

* `TopologyByExample.FiniteT0.eulerNumber`: one minus the signed count of the chains of the
  specialization order, that is the alternating count of its nonempty chains.
* `TopologyByExample.FiniteT0.ratEulerSum_eq_eulerNumber`: for a bound at least the number of
  points, the alternating sum of the rational Betti numbers is the Euler number.
* `TopologyByExample.FiniteT0.eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero`.
* `TopologyByExample.FiniteT0.eulerNumber_eq_sum_upHeight`: the closed formula
  `χ(X) = ∑_b h(b)` with `h(b) = 1 - ∑_{c > b} h(c)` (`upHeight_eq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Module

namespace TopologyByExample.FiniteT0

universe u

/-! ### Euler characteristics of exact sequences -/

section ExactSequence

variable {K : Type*} [DivisionRing K]
  {A B C : ℕ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, Module K (A n)]
  [∀ n, AddCommGroup (B n)] [∀ n, Module K (B n)]
  [∀ n, AddCommGroup (C n)] [∀ n, Module K (C n)]
  [∀ n, Module.Finite K (A n)] [∀ n, Module.Finite K (B n)] [∀ n, Module.Finite K (C n)]

/-- In a long exact sequence `⋯ → A n → B n → C n → A (n - 1) → ⋯ → C 0 → 0` of
finite-dimensional vector spaces whose term `C N` vanishes, the alternating sum of
`dim A n - dim B n + dim C n` over the degrees below `N` vanishes. -/
theorem sum_alternating_finrank_of_exact
    (f : ∀ n, A n →ₗ[K] B n) (g : ∀ n, B n →ₗ[K] C n) (d : ∀ n, C (n + 1) →ₗ[K] A n)
    (hfg : ∀ n, Function.Exact (f n) (g n)) (hgd : ∀ n, Function.Exact (g (n + 1)) (d n))
    (hdf : ∀ n, Function.Exact (d n) (f n)) (hg : Function.Surjective (g 0))
    (N : ℕ) (hN : Subsingleton (C N)) :
    ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n *
      ((finrank K (A n) : ℤ) - finrank K (B n) + finrank K (C n)) = 0 := by
  let r n := finrank K (LinearMap.range (d n))
  let p n := finrank K (LinearMap.range (f n))
  let q n := finrank K (LinearMap.range (g n))
  have hA n : finrank K (A n) = p n + r n := by
    rw [← (f n).finrank_range_add_finrank_ker, LinearMap.exact_iff.mp (hdf n)]
  have hB n : finrank K (B n) = q n + p n := by
    rw [← (g n).finrank_range_add_finrank_ker, LinearMap.exact_iff.mp (hfg n)]
  have hC₀ : finrank K (C 0) = q 0 := by
    change _ = finrank K (LinearMap.range (g 0))
    rw [LinearMap.range_eq_top.mpr hg, finrank_top]
  have hC n : finrank K (C (n + 1)) = r n + q (n + 1) := by
    rw [← (d n).finrank_range_add_finrank_ker, LinearMap.exact_iff.mp (hgd n)]
  have key : ∀ M, ∑ n ∈ Finset.range (M + 1), (-1 : ℤ) ^ n *
      ((finrank K (A n) : ℤ) - finrank K (B n) + finrank K (C n)) = (-1) ^ M * (r M : ℤ) := by
    intro M
    induction M with
    | zero =>
      rw [Finset.sum_range_one, hA, hB, hC₀]
      push_cast
      ring
    | succ M ih =>
      rw [Finset.sum_range_succ, ih, hA, hB, hC]
      push_cast
      ring
  cases N with
  | zero => simp
  | succ M =>
    rw [key]
    have : r M = 0 := by
      have h1 : r M ≤ finrank K (C (M + 1)) := (d M).finrank_range_le
      rw [finrank_zero_of_subsingleton] at h1
      omega
    simp [this]

end ExactSequence

/-! ### The rational Euler sum and Mayer–Vietoris -/

/-- The alternating sum of the rational Betti numbers in the degrees below `N`. -/
noncomputable def ratEulerSum (X : Type u) [TopologicalSpace X] (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.range N, (-1 : ℤ) ^ n * (finrank ℚ (SingularHomology ℚ X n) : ℤ)

/-- Mayer–Vietoris for the rational Euler sum of an open cover, when every rational homology
group involved is finite-dimensional and the homology of the whole space vanishes in degree
`N`. -/
theorem ratEulerSum_mayerVietoris {X : Type u} [TopologicalSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [hfX : ∀ n, Module.Finite ℚ (SingularHomology ℚ X n)]
    [hfU : ∀ n, Module.Finite ℚ (SingularHomology ℚ U n)]
    [hfV : ∀ n, Module.Finite ℚ (SingularHomology ℚ V n)]
    [hfI : ∀ n, Module.Finite ℚ (SingularHomology ℚ (U ∩ V : Set X) n)]
    (N : ℕ) (hN : Subsingleton (SingularHomology ℚ X N)) :
    ratEulerSum X N = ratEulerSum U N + ratEulerSum V N - ratEulerSum (U ∩ V : Set X) N := by
  have h := sum_alternating_finrank_of_exact (K := ℚ)
    (A := fun n ↦ SingularHomology ℚ (U ∩ V : Set X) n)
    (B := fun n ↦ SingularHomology ℚ U n × SingularHomology ℚ V n)
    (C := fun n ↦ SingularHomology ℚ X n)
    (fun n ↦ mayerVietorisIn ℚ U V n) (fun n ↦ mayerVietorisOut ℚ U V n)
    (fun n ↦ mayerVietorisBoundary ℚ hU hV hUV n)
    (mayerVietoris_exact_mid ℚ hU hV hUV) (mayerVietoris_exact_right ℚ hU hV hUV)
    (mayerVietoris_exact_left ℚ hU hV hUV) (mayerVietoris_surjective_zero ℚ hU hV hUV) N hN
  simp only [finrank_prod] at h
  unfold ratEulerSum
  rw [← sub_eq_zero, ← h, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib,
    ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun n _ ↦ ?_
  push_cast
  ring

/-- The rational Euler sum of a contractible space is `1` in every positive bound. -/
theorem ratEulerSum_of_contractible (X : Type u) [TopologicalSpace X] [ContractibleSpace X]
    {N : ℕ} (hN : 1 ≤ N) : ratEulerSum X N = 1 := by
  obtain ⟨M, rfl⟩ := Nat.exists_eq_add_of_le' hN
  unfold ratEulerSum
  rw [Finset.sum_range_succ']
  have h0 : finrank ℚ (SingularHomology ℚ X 0) = 1 := by
    rw [(pathConnectedSingularHomologyZeroEquiv ℚ (X := X)).finrank_eq, finrank_self]
  have hpos (n : ℕ) : finrank ℚ (SingularHomology ℚ X (n + 1)) = 0 := by
    have := contractible_singularHomology_subsingleton ℚ (X := X) (n := n + 1) (by omega)
    exact finrank_zero_of_subsingleton
  simp [h0, hpos]

/-- The rational Euler sum vanishes on any space whose homology vanishes below the bound. -/
theorem ratEulerSum_of_subsingleton (X : Type u) [TopologicalSpace X] (N : ℕ)
    (h : ∀ n, Subsingleton (SingularHomology ℚ X n)) : ratEulerSum X N = 0 := by
  unfold ratEulerSum
  refine Finset.sum_eq_zero fun n _ ↦ ?_
  have := h n
  simp [finrank_zero_of_subsingleton]

/-! ### Finite-dimensionality of rational homology -/

section FiniteDimensional

private theorem moduleFinite_ratHomology_zero {X : Type u} [TopologicalSpace X] [Finite X] :
    Module.Finite ℚ (SingularHomology ℚ X 0) := by
  let J := ZerothHomotopy (TopCat.of X)
  let : Finite J := Finite.of_surjective ZerothHomotopy.mk ZerothHomotopy.mk_surjective
  let e : SingularHomology ℚ X 0 ≅ ModuleCat.of ℚ (J →₀ ℚ) :=
    (TopCat.of X).singularHomology₀Iso (ModuleCat.of ℚ (ULift.{u} ℚ)) ≪≫ sigmaULiftIsoFinsupp ℚ J
  exact Module.Finite.equiv e.toLinearEquiv.symm

/-- A nonempty finite space with an upper set topology has a minimal point `b`; its principal
upper set and the complement of `{b}` form an open cover. -/
theorem exists_minimal_openCover {Y : Type u} [TopologicalSpace Y]
    [PartialOrder Y] [Topology.IsUpperSet Y] [Finite Y] [Nonempty Y] :
    ∃ b : Y, (∀ x, x ≤ b → x = b) ∧ IsOpen (Ici b) ∧ IsOpen ({b}ᶜ : Set Y) ∧
      Ici b ∪ {b}ᶜ = univ := by
  classical
  obtain ⟨x⟩ := (inferInstance : Nonempty Y)
  obtain ⟨a, _, ha⟩ := Finite.exists_le_maximal
    (α := Yᵒᵈ) (p := fun _ ↦ True) (a := OrderDual.toDual x) trivial
  let b : Y := OrderDual.ofDual a
  have hb : IsMin b := fun _ h ↦ ha.2 trivial h
  refine ⟨b, fun y hy ↦ le_antisymm hy (hb hy), Topology.IsUpperSet.isOpen_iff_isUpperSet.2
    (IsUpperSet.Ici b), ((isClosed_singleton_iff_isMin b).2 hb).isOpen_compl,
    eq_univ_of_forall ?_⟩
  intro y
  by_cases h : y = b
  · subst y
    exact Or.inl (mem_Ici.mpr le_rfl)
  · exact Or.inr (by simpa using h)

/-- Every rational homology group of a finite T₀ space is finite-dimensional. -/
theorem moduleFinite_ratHomology {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    (n : ℕ) : Module.Finite ℚ (SingularHomology ℚ X n) := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ k, Module.Finite ℚ (SingularHomology ℚ Y k)
  suffices h : ∀ m, P m by exact h (Nat.card X) X rfl n
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm
    rintro (_ | k)
    · exact moduleFinite_ratHomology_zero
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      let _ := isEmpty_singularHomology_subsingleton ℚ (X := Y) (k + 1)
      infer_instance
    | inr hN =>
      let _ := hN
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, -, hU, hV, hUV⟩ := exists_minimal_openCover (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let : Subsingleton (SingularHomology ℚ U (k + 1)) :=
        contractible_singularHomology_subsingleton ℚ (Nat.succ_pos _)
      let _ := Fintype.ofFinite Y
      let _ := Fintype.ofFinite V
      let _ := Fintype.ofFinite (U ∩ V : Set Y)
      have hcard : Nat.card V < m := by
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt (show b ∉ V by simp [V])
      have hcardUV : Nat.card (U ∩ V : Set Y) < m := by
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt (show b ∉ (U ∩ V : Set Y) by simp [V])
      let _ := ih (Nat.card V) hcard V rfl (k + 1)
      let _ := ih (Nat.card (U ∩ V : Set Y)) hcardUV (U ∩ V : Set Y) rfl k
      let : Module ℚ (SingularHomology ℚ U (k + 1) × SingularHomology ℚ V (k + 1)) :=
        Prod.instModule
      let _ := isNoetherian_of_range_eq_ker (mayerVietorisOut ℚ U V (k + 1))
        (mayerVietorisBoundary ℚ hU hV hUV k)
        ((LinearMap.exact_iff.mp (mayerVietoris_exact_right ℚ hU hV hUV k)).symm)
      infer_instance

end FiniteDimensional

/-! ### Signed counts of chains -/

section Chains

variable {α β : Type*}

open Classical in
/-- The signed count of the chains of a relation `r` inside a finite set `s`, the empty chain
included: a chain `t` contributes `(-1) ^ t.card`. This is one minus the Euler characteristic of
the order complex of `s`. -/
noncomputable def chainSum (r : α → α → Prop) (s : Finset α) : ℤ :=
  ∑ t ∈ s.powerset, if IsChain r (t : Set α) then (-1) ^ t.card else 0

/-- The empty set has only the empty chain. -/
@[simp]
theorem chainSum_empty (r : α → α → Prop) : chainSum r ∅ = 1 := by
  simp [chainSum, IsChain]

/-- One minus the chain sum is the alternating count of the nonempty chains, a chain with `k`
points counting `(-1) ^ (k + 1)`. -/
theorem one_sub_chainSum_eq (r : α → α → Prop) (s : Finset α) [DecidablePred fun t : Finset α ↦
    t.Nonempty ∧ IsChain r (t : Set α)] :
    1 - chainSum r s = ∑ t ∈ s.powerset.filter (fun t : Finset α ↦
      t.Nonempty ∧ IsChain r (t : Set α)), (-1) ^ (t.card + 1) := by
  classical
  rw [Finset.sum_filter]
  have hsum : chainSum r s + ∑ t ∈ s.powerset,
      (if t.Nonempty ∧ IsChain r (t : Set α) then (-1 : ℤ) ^ (t.card + 1) else 0) =
      ∑ t ∈ s.powerset, if (∅ : Finset α) = t then (1 : ℤ) else 0 := by
    unfold chainSum
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun t _ ↦ ?_
    rcases t.eq_empty_or_nonempty with rfl | ht
    · simp [IsChain]
    · have hne : (∅ : Finset α) ≠ t := ht.ne_empty.symm
      by_cases hc : IsChain r (t : Set α) <;> simp [hc, ht, hne, pow_succ]
  rw [Finset.sum_ite_eq, ite_eq_left (Finset.empty_mem_powerset s)] at hsum
  linarith

/-- Chain sums depend only on the relation through its chains. -/
theorem chainSum_congr {r r' : α → α → Prop} (h : ∀ x y, r x y ↔ r' x y) (s : Finset α) :
    chainSum r s = chainSum r' s := by
  have : r = r' := funext fun x ↦ funext fun y ↦ propext (h x y)
  subst this
  rfl

/-- Transport chain sums along an embedding. -/
theorem chainSum_map (r : α → α → Prop) (e : β ↪ α) (s : Finset β) :
    chainSum r (s.map e) = chainSum (fun x y ↦ r (e x) (e y)) s := by
  classical
  unfold chainSum
  symm
  refine Finset.sum_bij (fun t _ ↦ t.map e) (fun t ht ↦ ?_) (fun t _ u _ h ↦ ?_)
    (fun u hu ↦ ?_) (fun t _ ↦ ?_)
  · exact Finset.mem_powerset.mpr (Finset.map_subset_map.mpr (Finset.mem_powerset.mp ht))
  · exact Finset.map_injective e h
  · obtain ⟨t, ht, rfl⟩ := Finset.subset_map_iff.mp (Finset.mem_powerset.mp hu)
    exact ⟨t, Finset.mem_powerset.mpr ht, rfl⟩
  · have hc : IsChain r ((t.map e : Finset α) : Set α) ↔
        IsChain (fun x y ↦ r (e x) (e y)) (t : Set β) := by
      rw [Finset.coe_map]
      exact e.injective.injOn.pairwise_image
    simp only [Finset.card_map, hc]

/-- The chain sum of the whole of a subtype is the chain sum of the corresponding subset. -/
theorem chainSum_univ_subtype [Fintype α] (r : α → α → Prop) (p : α → Prop)
    [Fintype (Subtype p)] [DecidablePred p] :
    chainSum (fun x y : Subtype p ↦ r x y) Finset.univ = chainSum r (Finset.univ.filter p) := by
  refine (chainSum_map r (Function.Embedding.subtype p) Finset.univ).symm.trans ?_
  congr 1
  ext x
  simp only [Finset.mem_map, Finset.mem_univ, true_and, Function.Embedding.subtype_apply,
    Finset.mem_filter]
  exact ⟨fun ⟨y, hy⟩ ↦ hy ▸ y.property, fun hx ↦ ⟨⟨x, hx⟩, rfl⟩⟩

/-- Removing a point `b` that is minimal in `s` (no `x ≠ b` with `r b x`): chains through `b`
are `b` together with a chain of points `x` with `r x b`. -/
theorem chainSum_eq_erase [DecidableEq α] (r : α → α → Prop) {s : Finset α} {b : α}
    (hb : b ∈ s) (hmin : ∀ x ∈ s, r b x → x = b) [DecidablePred fun x ↦ r x b] :
    chainSum r s =
      chainSum r (s.erase b) - chainSum r ((s.erase b).filter fun x ↦ r x b) := by
  classical
  have hnot : b ∉ s.erase b := Finset.notMem_erase b s
  conv_lhs => rw [← Finset.insert_erase hb]
  unfold chainSum
  rw [Finset.sum_powerset_insert hnot, sub_eq_add_neg, ← Finset.sum_neg_distrib]
  congr 1
  have hchain (t : Finset α) (ht : t ⊆ s.erase b) : IsChain r ((insert b t : Finset α) : Set α) ↔
      IsChain r (t : Set α) ∧ ∀ x ∈ t, r x b := by
    rw [Finset.coe_insert]
    unfold IsChain
    rw [Set.pairwise_insert]
    refine and_congr Iff.rfl ⟨fun h x hx ↦ ?_, fun h x hx hne ↦ ?_⟩
    · have hxs := Finset.mem_erase.mp (ht hx)
      rcases (h x hx (Ne.symm hxs.1)).1 with h' | h'
      · exact absurd (hmin x hxs.2 h') hxs.1
      · exact h'
    · exact ⟨Or.inr (h x hx), Or.inl (h x hx)⟩
  rw [← Finset.sum_subset
    (Finset.powerset_mono.mpr (Finset.filter_subset (fun x ↦ r x b) (s.erase b)))]
  · refine Finset.sum_congr rfl fun t ht ↦ ?_
    have ht' : t ⊆ s.erase b := (Finset.mem_powerset.mp ht).trans (Finset.filter_subset _ _)
    have hall : ∀ x ∈ t, r x b := fun x hx ↦
      (Finset.mem_filter.mp (Finset.mem_powerset.mp ht hx)).2
    have hbt : b ∉ t := fun h ↦ hnot (ht' h)
    rw [if_congr (hchain t ht') rfl rfl]
    by_cases hc : IsChain r (t : Set α)
    · rw [ite_eq_left ⟨hc, hall⟩, ite_eq_left hc, Finset.card_insert_of_notMem hbt, pow_succ]
      ring
    · rw [ite_eq_right fun h ↦ hc h.1, ite_eq_right hc, neg_zero]
  · intro t ht hnt
    have ht' : t ⊆ s.erase b := Finset.mem_powerset.mp ht
    have hall : ¬ ∀ x ∈ t, r x b := fun h ↦ hnt (Finset.mem_powerset.mpr fun x hx ↦
      Finset.mem_filter.mpr ⟨ht' hx, h x hx⟩)
    exact ite_eq_right fun h ↦ hall ((hchain t ht').mp h).2

end Chains

/-! ### The combinatorial Euler number -/

/-- The combinatorial Euler number of a finite space: the alternating count of the nonempty
chains of its specialization order, a chain with `k` points counting `(-1) ^ (k + 1)`. -/
noncomputable def eulerNumber (X : Type u) [TopologicalSpace X] [Finite X] : ℤ :=
  letI := Fintype.ofFinite X
  1 - chainSum (fun x y : X ↦ x ⤳ y) Finset.univ

/-- The Euler number for any `Fintype` structure. -/
theorem eulerNumber_eq (X : Type u) [TopologicalSpace X] [Fintype X] :
    eulerNumber X = 1 - chainSum (fun x y : X ↦ x ⤳ y) Finset.univ := by
  change 1 - chainSum _ (@Finset.univ X (Fintype.ofFinite X)) = _
  rw [Subsingleton.elim (Fintype.ofFinite X) ‹Fintype X›]

/-- The Euler number of the subspace on a set `S`, as a chain sum in the ambient space. -/
theorem eulerNumber_subtype {X : Type u} [TopologicalSpace X] [Fintype X] (S : Set X)
    [DecidablePred (· ∈ S)] :
    eulerNumber S = 1 - chainSum (fun x y : X ↦ x ⤳ y) (Finset.univ.filter (· ∈ S)) := by
  let _ := Fintype.ofFinite S
  rw [eulerNumber_eq, ← chainSum_univ_subtype]
  congr 1
  exact chainSum_congr (fun x y ↦ subtype_specializes_iff x y) _

/-- One-point removal for the Euler number: for a minimal point `b` of a finite T₀ space,
`χ(X) = χ(X ∖ {b}) + 1 - χ(U_b ∖ {b})`. -/
theorem eulerNumber_removal {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    [PartialOrder X] [Topology.IsUpperSet X] {b : X} (hb : ∀ x, x ≤ b → x = b) :
    eulerNumber X = eulerNumber ({b}ᶜ : Set X) + 1 - eulerNumber (Ici b ∩ {b}ᶜ : Set X) := by
  classical
  let _ := Fintype.ofFinite X
  rw [eulerNumber_eq, eulerNumber_subtype, eulerNumber_subtype,
    chainSum_eq_erase _ (Finset.mem_univ b) (fun x _ h ↦ hb x
      (Topology.IsUpperSet.specializes_iff_le.mp h))]
  have h1 : Finset.univ.filter (· ∈ ({b}ᶜ : Set X)) = Finset.univ.erase b := by
    ext x; simp
  have h2 : Finset.univ.filter (· ∈ (Ici b ∩ {b}ᶜ : Set X)) =
      (Finset.univ.erase b).filter fun x ↦ x ⤳ b := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, mem_inter_iff,
      mem_Ici, mem_compl_iff, mem_singleton_iff, Topology.IsUpperSet.specializes_iff_le]
    tauto
  rw [h1, h2]
  ring

/-! ### The Euler characteristic of a finite T₀ space -/

/-- Rational homology of a finite T₀ space vanishes from the degree equal to its number of
points, and below any bound at least that, its rational Euler sum is the Euler number. -/
theorem ratEulerSum_eq_eulerNumber {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    {N : ℕ} (hN : Nat.card X ≤ N) : ratEulerSum X N = eulerNumber X := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ N, m ≤ N → ratEulerSum Y N = eulerNumber Y
  suffices h : ∀ m, P m by exact h _ X rfl N hN
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm N hN
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := Fintype.ofFinite Y
      rw [ratEulerSum_of_subsingleton Y N (isEmpty_singularHomology_subsingleton ℚ),
        eulerNumber_eq, Finset.univ_eq_empty, chainSum_empty, sub_self]
    | inr hNe =>
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, hb, hU, hV, hUV⟩ := exists_minimal_openCover (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let _ := Fintype.ofFinite Y
      have card_lt (S : Set Y) (hs : b ∉ S) : Nat.card S < m := by
        let _ := Fintype.ofFinite S
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt hs
      have hVcard := card_lt V (by simp [V])
      have hIcard := card_lt (U ∩ V) (by simp [V])
      have hm1 : 1 ≤ m := hm ▸ Nat.card_pos
      have hVY : Subsingleton (SingularHomology ℚ Y N) :=
        singularHomology_subsingleton_of_card_le ℚ N (hm ▸ hN)
      have := ratEulerSum_mayerVietoris (X := Y) hU hV hUV
        (hfX := fun n ↦ moduleFinite_ratHomology n) (hfU := fun n ↦ moduleFinite_ratHomology n)
        (hfV := fun n ↦ moduleFinite_ratHomology n) (hfI := fun n ↦ moduleFinite_ratHomology n)
        N hVY
      rw [this, ratEulerSum_of_contractible U (by omega),
        ih _ hVcard V rfl N (by omega), ih _ hIcard (U ∩ V : Set Y) rfl N (by omega),
        eulerNumber_removal hb]
      ring

/-- The rational Euler sum up to the number of points computes the Euler number. -/
theorem ratEulerSum_card_eq_eulerNumber (X : Type u) [TopologicalSpace X] [Finite X]
    [T0Space X] : ratEulerSum X (Nat.card X) = eulerNumber X :=
  ratEulerSum_eq_eulerNumber le_rfl

private theorem ratEulerSum_eq_of_vanish {X : Type u} [TopologicalSpace X] {N M : ℕ}
    (hNM : N ≤ M) (h : ∀ n, N ≤ n → Subsingleton (SingularHomology ℚ X n)) :
    ratEulerSum X M = ratEulerSum X N := by
  unfold ratEulerSum
  symm
  refine Finset.sum_subset (Finset.range_subset_range.mpr hNM) fun n _ hn ↦ ?_
  have := h n (by simpa using hn)
  simp [finrank_zero_of_subsingleton]

/-- **Euler characteristic of a finite T₀ space.** A finite T₀ space has vanishing Euler
characteristic if and only if the alternating count of the nonempty chains of its specialization
order vanishes. -/
theorem eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero (X : Type u) [TopologicalSpace X]
    [Finite X] [T0Space X] : EulerCharacteristicZeroSpace X ↔ eulerNumber X = 0 := by
  constructor
  · rintro ⟨N, hvan, -, hsum⟩
    rw [← ratEulerSum_eq_eulerNumber (le_max_right N (Nat.card X)),
      ratEulerSum_eq_of_vanish (le_max_left N (Nat.card X)) hvan]
    exact hsum
  · intro h
    refine ⟨⟨Nat.card X, fun n hn ↦ singularHomology_subsingleton_of_card_le ℚ n hn,
      fun n ↦ moduleFinite_ratHomology n, ?_⟩⟩
    rw [← h, ← ratEulerSum_card_eq_eulerNumber]
    rfl

/-! ### The closed formula -/

section ClosedFormula

variable {α : Type*}

/-- Chains do not see the direction of a relation. -/
theorem chainSum_swap (r : α → α → Prop) (s : Finset α) :
    chainSum (fun x y ↦ r y x) s = chainSum r s := by
  classical
  unfold chainSum
  refine Finset.sum_congr rfl fun t _ ↦ if_congr ?_ rfl rfl
  exact ⟨fun h _ hx _ hy hne ↦ (h hx hy hne).symm, fun h _ hx _ hy hne ↦ (h hx hy hne).symm⟩

variable [PartialOrder α]

/-- Grouping the nonempty chains of a finite subset of a partial order by their least points:
`χ(s) = ∑_{b ∈ s} (1 - χ(s ∩ (b, ∞)))`. -/
theorem one_sub_chainSum_eq_sum [DecidableRel (α := α) (· < ·)]
    (s : Finset α) :
    1 - chainSum (· ≤ ·) s = ∑ b ∈ s, chainSum (· ≤ ·) (s.filter (b < ·)) := by
  classical
  induction s using Finset.strongInduction with
  | H s ih =>
  rcases s.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨b, hb, hmin⟩ := s.exists_minimal hne
  have hmin' (x : α) (hx : x ∈ s) (hxb : x ≤ b) : x = b := le_antisymm hxb (hmin hx hxb)
  have hrem := chainSum_eq_erase (fun x y : α ↦ y ≤ x) hb (fun x hx h ↦ hmin' x hx h)
  have hsw (t : Finset α) : chainSum (fun x y : α ↦ y ≤ x) t = chainSum (· ≤ ·) t :=
    chainSum_swap (· ≤ ·) t
  rw [hsw, hsw, hsw] at hrem
  have hT : (s.erase b).filter (fun x ↦ b ≤ x) = s.filter (b < ·) := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_erase, lt_iff_le_and_ne, ne_comm]
    tauto
  have hrest : ∀ x ∈ s.erase b, (s.erase b).filter (x < ·) = s.filter (x < ·) := by
    intro x hx
    ext y
    simp only [Finset.mem_filter, Finset.mem_erase]
    refine ⟨fun h ↦ ⟨h.1.2, h.2⟩, fun h ↦ ⟨⟨fun hyb ↦ ?_, h.1⟩, h.2⟩⟩
    subst hyb
    exact (Finset.mem_erase.mp hx).1 (hmin' x (Finset.mem_erase.mp hx).2 h.2.le)
  rw [hrem, hT, ← Finset.add_sum_erase s _ hb,
    ← Finset.sum_congr rfl fun x hx ↦ congrArg (chainSum (· ≤ ·)) (hrest x hx),
    ← ih _ (Finset.erase_ssubset hb)]
  ring

/-- The height function of the closed formula: the signed count of all chains strictly above a
point, the empty chain included. -/
noncomputable def upHeight [Fintype α] [DecidableRel (α := α) (· < ·)] (b : α) : ℤ :=
  chainSum (· ≤ ·) (Finset.univ.filter (b < ·))

/-- The recursion for the height: `h(b) = 1 - ∑_{c > b} h(c)`. -/
theorem upHeight_eq [Fintype α] [DecidableRel (α := α) (· < ·)] (b : α) :
    upHeight b = 1 - ∑ c ∈ Finset.univ.filter (b < ·), upHeight c := by
  classical
  unfold upHeight
  rw [eq_sub_iff_add_eq, ← eq_sub_iff_add_eq', one_sub_chainSum_eq_sum]
  refine Finset.sum_congr rfl fun c hc ↦ congrArg _ ?_
  have hbc : b < c := (Finset.mem_filter.mp hc).2
  ext y
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h ↦ ⟨hbc.trans h, h⟩, fun h ↦ h.2⟩

/-- The chain formula for the Euler number of a finite partial order as the sum of its
heights. -/
theorem one_sub_chainSum_univ_eq_sum_upHeight [Fintype α] [DecidableRel (α := α) (· < ·)] :
    1 - chainSum (· ≤ ·) (Finset.univ : Finset α) = ∑ b : α, upHeight b :=
  one_sub_chainSum_eq_sum _

/-- The Euler number of a finite partial order with the upper set topology counts the chains of
the order. -/
theorem eulerNumber_eq_chainSum_le {X : Type u} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [Fintype X] :
    eulerNumber X = 1 - chainSum (· ≤ ·) (Finset.univ : Finset X) := by
  rw [eulerNumber_eq, ← chainSum_swap]
  congr 2
  exact funext fun _ ↦ funext fun _ ↦ propext Topology.IsUpperSet.specializes_iff_le

/-- The Euler number of a finite partial order with the upper set topology is the sum of the
heights of its points. -/
theorem eulerNumber_eq_sum_upHeight {X : Type u} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [Fintype X] [DecidableRel (α := X) (· < ·)] :
    eulerNumber X = ∑ b : X, upHeight b := by
  rw [eulerNumber_eq_chainSum_le, one_sub_chainSum_univ_eq_sum_upHeight]

end ClosedFormula

end TopologyByExample.FiniteT0
