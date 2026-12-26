/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.Core
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# A paratopological group whose associated topological group is Polish

Let `G` be the additive group of pairs `(m, x)`, where `m` is a finitely supported sequence of
integers and `x` is a sequence of finitely supported sequences of integers. For each `k` let `P k`
be the semigroup of all pairs such that

* for `j < k` the sequence `x j` is nonnegative and vanishes below `k`, and `m j` is its sum;
* for `j ≥ k` the integer `m j` is nonnegative.

These sets are a base at the origin of a second-countable Hausdorff paratopological group
topology. The associated topological group is the product of the discrete group of all `m` and the
Polish group of all `x`. The set of pairs with `m ≥ -n` is open in `G`, but each closed subset of
it meets `{0} × {x}` in a nowhere dense set. By the Baire category theorem the set of pairs with
`m ≥ 0` is an open set that is not an `F_σ`-set, and `G` has no countable closed network for a
cover by compact sets.

This answers TBE-OP-4196 and TBE-OP-4433, on Tkachenko's survey in *Recent Progress in General
Topology III*, as they are stated in the catalogue. The two statements use different definitions
of a Lindelöf `Σ`-space, and `G` is one in the sense of the second statement only.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.LindelofSigma

/-- The discrete countable group of finitely supported sequences of integers. -/
private def E : Type := ℕ →₀ ℤ

private noncomputable instance : AddCommGroup E := inferInstanceAs (AddCommGroup (ℕ →₀ ℤ))
private instance : FunLike E ℕ ℤ := inferInstanceAs (FunLike (ℕ →₀ ℤ) ℕ ℤ)
private instance : Countable E := inferInstanceAs (Countable (ℕ →₀ ℤ))
private instance : TopologicalSpace E := ⊥
private instance : DiscreteTopology E := ⟨rfl⟩

@[simp] private theorem add_apply (a b : E) (i : ℕ) : (a + b) i = a i + b i := rfl
@[simp] private theorem zero_apply (i : ℕ) : (0 : E) i = 0 := rfl

/-- The sum of the coordinates. -/
private noncomputable def total : E →+ ℤ :=
  (Finsupp.liftAddHom fun _ : ℕ ↦ AddMonoidHom.id ℤ : (ℕ →₀ ℤ) →+ ℤ)

/-- A multiple of a unit vector. -/
private noncomputable def single (i : ℕ) (c : ℤ) : E := Finsupp.single i c

private theorem total_single (i : ℕ) (c : ℤ) : total (single i c) = c :=
  Finsupp.liftAddHom_apply_single _ _ _

private theorem single_self (i : ℕ) (c : ℤ) : single i c i = c := Finsupp.single_eq_same

private theorem single_ne {i j : ℕ} (c : ℤ) (h : j ≠ i) : single i c j = 0 :=
  Finsupp.single_eq_of_ne h

/-- The underlying group; its product topology is the one of the associated topological group. -/
private abbrev A : Type := E × (ℕ → E)

/-- The basic semigroups. -/
private def P (k : ℕ) : Set A := {g | (∀ j < k, (∀ i, 0 ≤ g.2 j i) ∧ (∀ i < k, g.2 j i = 0) ∧
  g.1 j = total (g.2 j)) ∧ ∀ j, k ≤ j → 0 ≤ g.1 j}

private theorem P_add {k : ℕ} {a b : A} (ha : a ∈ P k) (hb : b ∈ P k) : a + b ∈ P k := by
  refine ⟨fun j hj ↦ ⟨fun i ↦ ?_, fun i hi ↦ ?_, ?_⟩, fun j hj ↦ ?_⟩
  · exact add_nonneg ((ha.1 j hj).1 i) ((hb.1 j hj).1 i)
  · change a.2 j i + b.2 j i = 0
    rw [(ha.1 j hj).2.1 i hi, (hb.1 j hj).2.1 i hi, add_zero]
  · change a.1 j + b.1 j = total (a.2 j + b.2 j)
    rw [map_add, (ha.1 j hj).2.2, (hb.1 j hj).2.2]
  · exact add_nonneg (ha.2 j hj) (hb.2 j hj)

private theorem total_nonneg {e : E} (h : ∀ i, 0 ≤ e i) : 0 ≤ total e := by
  change 0 ≤ Finsupp.sum (e : ℕ →₀ ℤ) fun _ c ↦ c
  exact Finset.sum_nonneg fun i _ ↦ h i

private theorem P_anti {k l : ℕ} (h : k ≤ l) : P l ⊆ P k := fun a ha ↦
  ⟨fun j hj ↦ ⟨(ha.1 j (hj.trans_le h)).1, fun i hi ↦ (ha.1 j (hj.trans_le h)).2.1 i
    (hi.trans_le h),
    (ha.1 j (hj.trans_le h)).2.2⟩, fun j _ ↦ by
    by_cases h' : j < l
    · rw [(ha.1 j h').2.2]
      exact total_nonneg (ha.1 j h').1
    · exact ha.2 j (not_lt.1 h')⟩

private noncomputable def S : ZeroNhds.System A ℕ where
  U := P
  ne := ⟨0⟩
  zero_mem _ := ⟨fun _ _ ↦ ⟨fun _ ↦ le_rfl, fun _ _ ↦ rfl, (map_zero total).symm⟩, fun _ _ ↦ le_rfl⟩
  dir k l := ⟨max k l, subset_inter (P_anti (le_max_left k l)) (P_anti (le_max_right k l))⟩
  opn k _ hp := ⟨k, fun _ hu ↦ P_add hp hu⟩

/-- The paratopological group. -/
private abbrev G : Type := Multiplicative A

/-- The topology of the paratopological group. -/
private noncomputable abbrev τ : TopologicalSpace G := S.top

private theorem t2 : @T2Space G τ := S.t2 fun g hg ↦ by
  by_contra! h
  refine hg (Prod.ext (DFunLike.ext _ _ fun j ↦ ?_)
    (funext fun j ↦ DFunLike.ext _ _ fun i ↦ ?_))
  · obtain ⟨u, hu, v, hv, he⟩ := h (j + 1)
    have h1 := (hu.1 j j.lt_succ_self).2.2
    have h2 := (hv.1 j j.lt_succ_self).2.2
    have h3 : ∀ i, g.2 j i = 0 := fun i ↦ by
      obtain ⟨u, hu, v, hv, he⟩ := h (max i j + 1)
      have h1 := (hu.1 j (by omega)).2.1 i (by omega)
      have h2 := (hv.1 j (by omega)).2.1 i (by omega)
      rw [← he] at h2
      change g.2 j i + u.2 j i = 0 at h2
      rwa [h1, add_zero] at h2
    have h4 : g.2 j = 0 := DFunLike.ext _ _ h3
    rw [← he] at h2
    change g.1 j + u.1 j = total (g.2 j + u.2 j) at h2
    rw [h4, zero_add, h1, add_eq_right] at h2
    exact h2
  · obtain ⟨u, hu, v, hv, he⟩ := h (max i j + 1)
    have h1 := (hu.1 j (by omega)).2.1 i (by omega)
    have h2 := (hv.1 j (by omega)).2.1 i (by omega)
    rw [← he] at h2
    change g.2 j i + u.2 j i = 0 at h2
    rwa [h1, add_zero] at h2

/-- The product topology is finer. -/
private theorem prod_le : (inferInstance : TopologicalSpace A) ≤ τ := by
  intro s hs
  refine isOpen_iff_mem_nhds.2 fun a ha ↦ ?_
  obtain ⟨k, hk⟩ := S.isOpen_iff.1 hs a ha
  have h1 : IsOpen {b : A | b.1 = a.1 ∧ ∀ j ∈ Finset.range k, b.2 j = a.2 j} := by
    have : {b : A | b.1 = a.1 ∧ ∀ j ∈ Finset.range k, b.2 j = a.2 j} =
        (Prod.fst ⁻¹' {a.1}) ∩ ⋂ j ∈ Finset.range k, (fun b : A ↦ b.2 j) ⁻¹' {a.2 j} := by
      ext b
      simp
    rw [this]
    exact ((isOpen_discrete _).preimage continuous_fst).inter (isOpen_biInter_finset fun j _ ↦
      (isOpen_discrete _).preimage ((continuous_apply j).comp continuous_snd))
  filter_upwards [h1.mem_nhds ⟨rfl, fun _ _ ↦ rfl⟩] with b hb
  have h2 : b - a ∈ P k := by
    have h3 (j) : (b - a).1 j = 0 := by
      change (b.1 - a.1) j = 0
      rw [hb.1, sub_self]
      rfl
    have h4 (j) (hj : j < k) : (b - a).2 j = 0 := by
      change b.2 j - a.2 j = 0
      rw [hb.2 j (Finset.mem_range.2 hj), sub_self]
    refine ⟨fun j hj ↦ ?_, fun j _ ↦ (h3 j).ge⟩
    rw [h4 j hj, h3, map_zero]
    exact ⟨fun _ ↦ le_rfl, fun _ _ ↦ rfl, rfl⟩
  have := hk _ h2
  rwa [add_sub_cancel] at this

/-! ### The category argument -/

/-- The open sets. -/
private def W (n : ℕ) : Set A := {g | ∀ j, -(n : ℤ) ≤ g.1 j}

private theorem isOpen_W (n : ℕ) : IsOpen[τ] (W n) :=
  S.isOpen_iff.2 fun _ ha ↦ ⟨0, fun _ hu j ↦ (ha j).trans (le_add_of_nonneg_right
    (hu.2 j j.zero_le))⟩

private theorem exists_W (a : A) : ∃ n, a ∈ W n := by
  have h : (range a.1).Finite := by
    refine ((a.1 : ℕ →₀ ℤ).support.finite_toSet.image a.1).insert 0 |>.subset ?_
    rintro _ ⟨j, rfl⟩
    by_cases hj : a.1 j = 0
    · exact .inl hj
    · exact .inr ⟨j, Finsupp.mem_support_iff.2 hj, rfl⟩
  obtain ⟨b, hb⟩ := h.bddBelow
  exact ⟨b.natAbs, fun j ↦ by have := hb (mem_range_self j); omega⟩

/-- Closed subsets of the open sets are nowhere dense in the subgroup of all `(0, x)`. -/
private theorem interior_eq_empty {n : ℕ} {C : Set A} (hC : IsClosed[τ] C) (hW : C ⊆ W n) :
    interior ((fun x : ℕ → E ↦ ((0 : E), x)) ⁻¹' C) = ∅ := by
  classical
  by_contra! h
  obtain ⟨a, ha⟩ := h
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 isOpen_interior a ha
  obtain ⟨k, hk⟩ : ∃ k, ∀ i ∈ I, i < k := ⟨I.sup id + 1, fun i hi ↦
    Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)⟩
  have h1 (b : ℕ → E) (hb : ∀ j ≠ k, b j = a j) : ((0 : E), b) ∈ C := by
    have h2 : b ∈ (I : Set ℕ).pi u := fun i hi ↦ by
      rw [hb i (hk i hi).ne]
      exact (hu i hi).2
    exact interior_subset (s := (fun x : ℕ → E ↦ ((0 : E), x)) ⁻¹' C) (hI h2)
  let y : A := (single k (-(n + 1)), a)
  have hy : y ∈ C := by
    rw [← @IsClosed.closure_eq _ τ _ hC]
    refine S.mem_closure_iff.2 fun l ↦ ?_
    let v : E := single (max l (k + 1)) (n + 1)
    refine ⟨(single k (n + 1), Pi.single k v), P_anti (le_max_left l (k + 1)) ?_, ?_⟩
    · refine ⟨fun j hj ↦ ?_, fun j hj ↦ ?_⟩
      · by_cases h : j = k
        · subst h
          dsimp only
          rw [Pi.single_eq_same, single_self, total_single]
          refine ⟨fun i ↦ ?_, fun i hi ↦ single_ne _ hi.ne, rfl⟩
          by_cases h : i = max l (j + 1)
          · rw [h, single_self]
            positivity
          · exact (single_ne _ h).ge
        · dsimp only
          rw [Pi.single_eq_of_ne h, single_ne _ h, map_zero]
          exact ⟨fun _ ↦ le_rfl, fun _ _ ↦ rfl, rfl⟩
      · exact (single_ne _ (by omega)).ge
    · have h2 : y + (single k (n + 1), Pi.single k v) = ((0 : E), a + Pi.single k v) := by
        refine Prod.ext (DFunLike.ext _ _ fun j ↦ ?_) rfl
        change single k (-(n + 1)) j + single k (n + 1) j = 0
        by_cases h : j = k
        · rw [h, single_self, single_self, neg_add_cancel]
        · rw [single_ne _ h, single_ne _ h, add_zero]
      rw [h2]
      exact h1 _ fun j hj ↦ by rw [Pi.add_apply, Pi.single_eq_of_ne hj, add_zero]
  have h3 := hW hy k
  change -(n : ℤ) ≤ single k (-(n + 1)) k at h3
  rw [single_self] at h3
  omega

private theorem not_cover {𝒩 : Set (Set A)} (hc : 𝒩.Countable) (hC : ∀ N ∈ 𝒩, IsClosed[τ] N)
    (hW : ∀ N ∈ 𝒩, ∃ n, N ⊆ W n) (hcov : ∀ x : ℕ → E, ∃ N ∈ 𝒩, ((0 : E), x) ∈ N) : False := by
  have := hc.to_subtype
  have h1 : Continuous fun x : ℕ → E ↦ ((0 : E), x) := by fun_prop
  obtain ⟨N, hN⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun N : 𝒩 ↦ (fun x : ℕ → E ↦ ((0 : E), x)) ⁻¹' N.val)
    (fun N ↦ (IsClosed.mono (hC _ N.property) prod_le).preimage h1)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨N, hN, hx⟩ := hcov x
      exact mem_iUnion.2 ⟨⟨N, hN⟩, hx⟩)
  obtain ⟨n, hn⟩ := hW _ N.property
  exact hN.ne_empty (interior_eq_empty (hC _ N.property) hn)

/-! ### The two answers -/

private theorem para : @IsParatopologicalGroup G _ τ :=
  S.isParatopologicalGroup fun k ↦ ⟨k, fun _ hu _ hv ↦ P_add hu hv⟩

/-- **TBE-OP-4433** is false: in a Hausdorff paratopological group that is a continuous image of a
separable metrizable space, the closure of a union of `G_δ`-sets need not be a `G_δ`-set. -/
public theorem op4433 :
    ¬ RecentProgress3Part2.TkachenkoLindelofSigmaParatopClosureGDeltaUnionIsGDelta := by
  intro h
  have hM : ∃ (K M : Type) (_ : TopologicalSpace K) (_ : TopologicalSpace M)
      (F : Set (K × M)) (f : F → G), CompactSpace K ∧ T2Space K ∧ SeparableSpace M ∧
      MetrizableSpace M ∧ IsClosed F ∧ @Continuous _ _ _ τ f ∧ Surjective f :=
    ⟨Unit, A, inferInstance, inferInstance, univ, fun z ↦ Multiplicative.ofAdd z.val.2,
      inferInstance, inferInstance, inferInstance, inferInstance, isClosed_univ,
      continuous_le_rng prod_le (continuous_snd.comp continuous_subtypeVal),
      fun a ↦ ⟨⟨((), a.toAdd), mem_univ _⟩, rfl⟩⟩
  let : TopologicalSpace G := τ
  have : T2Space G := t2
  have : FirstCountableTopology G := S.firstCountable
  have h1 := h G para t2 hM ((fun a : G ↦ {a}) '' (W 0 : Set G)ᶜ)
    (by rintro _ ⟨a, -, rfl⟩; exact .singleton a)
  rw [sUnion_image, biUnion_of_singleton, (isOpen_W 0).isClosed_compl.closure_eq] at h1
  obtain ⟨U, hU, hUW⟩ := h1.eq_iInter_nat
  have hUW' : W 0 = ⋃ n, (U n)ᶜ := by
    rw [← compl_iInter, ← hUW]
    exact (compl_compl _).symm
  refine not_cover (countable_range fun n ↦ (U n)ᶜ) ?_ ?_ fun x ↦ ?_
  · rintro _ ⟨n, rfl⟩
    exact (hU n).isClosed_compl
  · rintro _ ⟨n, rfl⟩
    exact ⟨0, hUW' ▸ subset_iUnion (fun n ↦ (U n)ᶜ) n⟩
  · have h2 : ((0 : E), x) ∈ W 0 := fun j ↦ le_of_eq (by simp)
    rw [hUW'] at h2
    obtain ⟨n, hn⟩ := mem_iUnion.1 h2
    exact ⟨_, mem_range_self n, hn⟩

private theorem exists_cylinder {s : Set A} (hs : IsOpen s) {a : A} (ha : a ∈ s) :
    ∃ k, ∀ b : A, b.1 = a.1 → (∀ j < k, b.2 j = a.2 j) → b ∈ s := by
  obtain ⟨U, hU, V, hV, h⟩ := mem_nhds_prod_iff.1 (hs.mem_nhds ha)
  obtain ⟨V', hV', ho, h1⟩ := mem_nhds_iff.1 hV
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 ho a.2 h1
  refine ⟨I.sup id + 1, fun b h2 h3 ↦ h ⟨h2 ▸ mem_of_mem_nhds hU, hV' (hI fun i hi ↦ ?_)⟩⟩
  rw [h3 i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))]
  exact (hu i hi).2

private theorem eq_zero {k : ℕ} {g : A} (h1 : g ∈ P k) (h2 : -g ∈ P k) :
    g.1 = 0 ∧ ∀ j < k, g.2 j = 0 := by
  have h3 (j) (hj : j < k) : g.2 j = 0 := DFunLike.ext _ _ fun i ↦
    le_antisymm (neg_nonneg.1 ((h2.1 j hj).1 i)) ((h1.1 j hj).1 i)
  refine ⟨DFunLike.ext _ _ fun j ↦ ?_, h3⟩
  by_cases hj : j < k
  · rw [(h1.1 j hj).2.2, h3 j hj, map_zero]
    rfl
  · exact le_antisymm (neg_nonneg.1 (h2.2 j (not_lt.1 hj))) (h1.2 j (not_lt.1 hj))

private theorem associated_eq : RecentProgress3Part2.associatedGroupTopology τ =
    (inferInstance : TopologicalSpace A) := by
  refine le_antisymm (fun s hs ↦ ?_) (le_generateFrom ?_)
  · refine (@isOpen_iff_forall_mem_open _ (RecentProgress3Part2.associatedGroupTopology τ) _).2
      fun (a : A) ha ↦ ?_
    obtain ⟨k, hk⟩ := exists_cylinder hs ha
    let U : Set G := {x : A | x - a ∈ P k}
    let V : Set G := {x : A | -x - -a ∈ P k}
    refine ⟨U ∩ V, fun (x : A) hx ↦ ?_, @IsOpen.inter _
      (RecentProgress3Part2.associatedGroupTopology τ)
      _ _ (isOpen_generateFrom_of_mem (.inl (S.isOpen_translate a k)))
      (isOpen_generateFrom_of_mem (.inr ⟨_, S.isOpen_translate (-a) k, rfl⟩)), ?_, ?_⟩
    · have h2 : -(x - a) ∈ P k := by
        have : -x - -a ∈ P k := hx.2
        rwa [show -(x - a) = -x - -a by abel]
      obtain ⟨h3, h4⟩ := eq_zero hx.1 h2
      exact hk x (sub_eq_zero.1 h3) fun j hj ↦ sub_eq_zero.1 (h4 j hj)
    · change a - a ∈ P k
      rw [sub_self]
      exact S.zero_mem k
    · change -a - -a ∈ P k
      rw [sub_self]
      exact S.zero_mem k
  · rintro U (hU | ⟨V, hV, rfl⟩)
    · exact prod_le U hU
    · exact (prod_le V hV).preimage (continuous_neg (G := A))

/-- **TBE-OP-4196** is false: a Hausdorff paratopological group whose associated topological group
is a Lindelöf `Σ`-space need not have a countable closed network for a cover by compact sets. -/
public theorem op4196 :
    ¬ RecentProgress3Part2.TkachenkoAssociatedLindelofSigmaGroupImpliesParatopLindelofSigma := by
  intro h
  have h1 := @h G _ τ para t2 (by
    rw [associated_eq]
    refine ⟨range fun a : A ↦ {a}, closure '' countableBasis A, ?_, ?_,
      (countable_countableBasis A).image _, ?_, ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact isCompact_singleton
    · exact eq_univ_of_forall fun a ↦ ⟨{a}, mem_range_self a, rfl⟩
    · rintro _ ⟨N, -, rfl⟩
      exact isClosed_closure
    · rintro _ ⟨a, rfl⟩ U hU ha
      obtain ⟨V, ⟨hV, haV⟩, hVU⟩ := (((isBasis_countableBasis A).nhds_basis_closure a).mem_iff).1
        (hU.mem_nhds (singleton_subset_iff.1 ha))
      exact ⟨_, mem_image_of_mem _ haV, singleton_subset_iff.2 (subset_closure hV), hVU⟩)
  obtain ⟨𝒦, 𝒩, hK, hcov, hc, hN, h1⟩ := h1
  refine not_cover (𝒩 := {N ∈ 𝒩 | ∃ n, N ⊆ W n}) (hc.mono (sep_subset _ _))
    (fun N h ↦ hN N h.1) (fun N h ↦ h.2) fun x ↦ ?_
  obtain ⟨K, hKK, hx⟩ : ((0 : E), x) ∈ ⋃₀ 𝒦 := hcov ▸ mem_univ _
  obtain ⟨n, hn⟩ : ∃ n, K ⊆ W n := by
    let : TopologicalSpace G := τ
    let W' : ℕ → Set G := W
    refine (hK K hKK).elim_directed_cover W' isOpen_W (fun a _ ↦ mem_iUnion.2 (exists_W a)) ?_
    refine Monotone.directed_le fun n m h a (ha : a ∈ W n) j ↦ ?_
    exact (neg_le_neg (Int.ofNat_le.2 h)).trans (ha j)
  obtain ⟨N, hNN, hKN, hNW⟩ := h1 K hKK (W n) (isOpen_W n) hn
  exact ⟨N, ⟨hNN, n, hNW⟩, hKN hx⟩

end TopologyByExample.OpenProblems.Resolved.LindelofSigma
