/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Algebra.FilterBasis

/-!
# The coproduct topology on a weak product of abelian groups

Let `X i` be abelian topological groups. The coproduct topology on the weak product is the finest
group topology for which the embeddings of the finite subproducts are continuous. For each family
of neighbourhoods `U n i` of the identity of `X i`, where `n` is a natural number, let `N U` be the
set of all `x` in the weak product for which there is an injection `σ` from the support of `x` to
the natural numbers with `x i ∈ U (σ i) i`. These sets are a neighbourhood base at the identity.

This description uses only the spaces `X i` and their base points. A comparison of the translates
shows that two families of abelian topological group structures with the same identities give the
same coproduct topology. This refutes TBE-OP-3950, Problem L6 of *Open Problems from Topology
Proceedings*, edited by Pearl.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.WeakProduct

variable {I : Type} {X : I → Type} {e : ∀ i, X i}

/-- The weak product. -/
private abbrev W (e : ∀ i, X i) : Type := {f : ∀ i, X i // {i : I | f i ≠ e i}.Finite}

/-- The basic neighbourhood that belongs to a family of sets. -/
private def N (e : ∀ i, X i) (U : ℕ → ∀ i, Set (X i)) : Set (W e) :=
  {x | ∃ σ : I → ℕ, InjOn σ {i | x.val i ≠ e i} ∧ ∀ i, x.val i ≠ e i → x.val i ∈ U (σ i) i}

/-- The families of neighbourhoods of the base points. -/
private def Nhd [∀ i, TopologicalSpace (X i)] (e : ∀ i, X i) (U : ℕ → ∀ i, Set (X i)) : Prop :=
  ∀ n i, U n i ∈ 𝓝 (e i)

private theorem N_mono {U V : ℕ → ∀ i, Set (X i)} (h : ∀ n i, U n i ⊆ V n i) : N e U ⊆ N e V :=
  fun _ ⟨σ, h1, h2⟩ ↦ ⟨σ, h1, fun i hi ↦ h _ _ (h2 i hi)⟩

/-- A change of finitely many coordinates. -/
private theorem exists_change [∀ i, TopologicalSpace (X i)] {F : Set I} (hF : F.Finite)
    (L : ∀ i, X i → X i) (hL : ∀ i, ContinuousAt (L i) (e i)) (hLe : ∀ i, L i (e i) = e i)
    (hLF : ∀ i ∉ F, ∀ y, L i y = y) {U : ℕ → ∀ i, Set (X i)} (hU : Nhd e U) :
    ∃ V, Nhd e V ∧ ∀ x ∈ N e V, ∀ y : W e, (∀ i, y.val i = L i (x.val i)) → y ∈ N e U := by
  classical
  have := hF.to_subtype
  obtain ⟨f, hf⟩ := exists_injective_nat F
  obtain ⟨b, hb⟩ := (finite_range f).bddAbove
  let ρ (i : I) : ℕ := if h : i ∈ F then f ⟨i, h⟩ else 0
  have hρ (i) (h : i ∈ F) : ρ i = f ⟨i, h⟩ := dite_eq_left h
  refine ⟨fun n i ↦ if i ∈ F then L i ⁻¹' U (ρ i) i else U (n + b + 1) i, fun n i ↦ ?_, ?_⟩
  · by_cases h : i ∈ F
    · simp only [h, ite_true]
      exact hL i (by rw [hLe]; exact hU _ i)
    · simp only [h, ite_false]
      exact hU _ i
  · rintro x ⟨σ, h1, h2⟩ y hy
    have hx (i) (hi : y.val i ≠ e i) : x.val i ≠ e i := fun h ↦ hi (by rw [hy, h, hLe])
    refine ⟨fun i ↦ if i ∈ F then ρ i else σ i + b + 1, fun i hi j hj hij ↦ ?_, fun i hi ↦ ?_⟩
    · by_cases h : i ∈ F <;> by_cases h' : j ∈ F <;> simp only [h, h', ite_true, ite_false] at hij
      · rw [hρ i h, hρ j h'] at hij
        exact congrArg Subtype.val (hf hij)
      · have := hb ⟨⟨i, h⟩, rfl⟩
        rw [hρ i h] at hij
        omega
      · have := hb ⟨⟨j, h'⟩, rfl⟩
        rw [hρ j h'] at hij
        omega
      · exact h1 (hx i hi) (hx j hj) (by omega)
    · have := h2 i (hx i hi)
      by_cases h : i ∈ F
      · simp only [h, ite_true] at this ⊢
        rw [hy]
        exact this
      · simp only [h, ite_false] at this ⊢
        rwa [hy, hLF i h]

section Group

variable [∀ i, TopologicalSpace (X i)] [∀ i, CommGroup (X i)] [∀ i, IsTopologicalGroup (X i)]
  [CommGroup (W e)] (he : ∀ i, (1 : X i) = e i)
  (hmul : ∀ (x y : W e) (i), (x * y).val i = x.val i * y.val i)

include hmul in
omit [∀ (i : I), IsTopologicalGroup (X i)] in
omit [(i : I) → TopologicalSpace (X i)] in
private theorem coe_one (i : I) : (1 : W e).val i = 1 := by
  have := hmul 1 1 i
  rw [mul_one] at this
  exact (mul_eq_left.1 this.symm)

include hmul in
omit [∀ (i : I), IsTopologicalGroup (X i)] in
omit [(i : I) → TopologicalSpace (X i)] in
private theorem coe_inv (x : W e) (i : I) : (x⁻¹).val i = (x.val i)⁻¹ := by
  refine eq_inv_of_mul_eq_one_left ?_
  rw [← hmul, inv_mul_cancel, coe_one hmul]

include he hmul in
private theorem exists_mul {U : ℕ → ∀ i, Set (X i)} (hU : Nhd e U) :
    ∃ V, Nhd e V ∧ N e V * N e V ⊆ N e U := by
  have h (n : ℕ) (i : I) : ∃ A ∈ 𝓝 (1 : X i), A * A ⊆ U (2 * n) i ∩ U (2 * n + 1) i := by
    obtain ⟨A, hA, hA1, hAU⟩ := exists_open_nhds_one_mul_subset
      (show U (2 * n) i ∩ U (2 * n + 1) i ∈ 𝓝 1 from he i ▸ inter_mem (hU _ i) (hU _ i))
    exact ⟨A, hA.mem_nhds hA1, hAU⟩
  choose A hA hAU using h
  let V (n : ℕ) (i : I) : Set (X i) := ⋂ m ∈ Finset.range (n + 1), A m i
  have hV : Nhd e V := fun n i ↦ (biInter_finset_mem _).2 fun m _ ↦ he i ▸ hA m i
  have hanti {m n : ℕ} (h : m ≤ n) (i) : V n i ⊆ A m i :=
    biInter_subset_of_mem (Finset.mem_range.2 (by omega))
  have h1 (n i) : (1 : X i) ∈ A n i := mem_of_mem_nhds (hA n i)
  refine ⟨V, hV, ?_⟩
  rintro _ ⟨x, ⟨σ, hσ, hσV⟩, y, ⟨τ, hτ, hτV⟩, rfl⟩
  classical
  let p (i : I) : Prop := x.val i ≠ e i ∧ (y.val i = e i ∨ σ i ≤ τ i)
  have hq (i) (hi : (x * y).val i ≠ e i) (hp : ¬ p i) : y.val i ≠ e i ∧
    (x.val i = e i ∨ τ i ≤ σ i) := by
    by_cases hx : x.val i = e i
    · refine ⟨fun hy ↦ hi ?_, .inl hx⟩
      rw [hmul, hx, hy, ← he, mul_one]
    · simp only [p, not_and_or, not_or, not_not, not_le, hx, false_or] at hp
      exact ⟨hp.1, .inr hp.2.le⟩
  refine ⟨fun i ↦ if p i then 2 * σ i else 2 * τ i + 1, fun i hi j hj hij ↦ ?_, fun i hi ↦ ?_⟩
  · by_cases h : p i <;> by_cases h' : p j <;> simp only [h, h', ite_true, ite_false] at hij
    · exact hσ h.1 h'.1 (by omega)
    · omega
    · omega
    · exact hτ (hq i hi h).1 (hq j hj h').1 (by omega)
  · change (x * y).val i ∈ _
    rw [hmul]
    by_cases h : p i
    · simp only [h, ite_true]
      refine (hAU (σ i) i ⟨_, hanti le_rfl i (hσV i h.1), _, ?_, rfl⟩).1
      by_cases hy : y.val i = e i
      · rw [hy, ← he]
        exact h1 _ _
      · exact hanti (h.2.resolve_left hy) i (hτV i hy)
    · simp only [h, ite_false]
      have h' := hq i hi h
      refine (hAU (τ i) i ⟨_, ?_, _, hanti le_rfl i (hτV i h'.1), rfl⟩).2
      by_cases hx : x.val i = e i
      · rw [hx, ← he]
        exact h1 _ _
      · exact hanti (h'.2.resolve_left hx) i (hσV i hx)

/-- The sets `N U` are a neighbourhood base at the identity for a group topology. -/
@[instance_reducible]
private def basis : GroupFilterBasis (W e) where
  sets := {S | ∃ U, Nhd e U ∧ N e U = S}
  nonempty := ⟨_, fun _ _ ↦ univ, fun _ _ ↦ univ_mem, rfl⟩
  inter_sets := by
    rintro _ _ ⟨U, hU, rfl⟩ ⟨V, hV, rfl⟩
    exact ⟨_, ⟨fun n i ↦ U n i ∩ V n i, fun n i ↦ inter_mem (hU n i) (hV n i), rfl⟩,
      subset_inter (N_mono fun _ _ ↦ inter_subset_left) (N_mono fun _ _ ↦ inter_subset_right)⟩
  one' := by
    rintro _ ⟨U, hU, rfl⟩
    have h (i) : (1 : W e).val i = e i := (coe_one hmul i).trans (he i)
    exact ⟨fun _ ↦ 0, fun i hi ↦ absurd (h i) hi, fun i hi ↦ absurd (h i) hi⟩
  mul' := by
    rintro _ ⟨U, hU, rfl⟩
    obtain ⟨V, hV, h⟩ := exists_mul he hmul hU
    exact ⟨_, ⟨V, hV, rfl⟩, h⟩
  inv' := by
    rintro _ ⟨U, hU, rfl⟩
    refine ⟨_, ⟨fun n i ↦ (U n i)⁻¹, fun n i ↦ ?_, rfl⟩, ?_⟩
    · have := inv_mem_nhds_one (X i) (he i ▸ hU n i)
      exact he i ▸ this
    · rintro x ⟨σ, h1, h2⟩
      have h (i) (hi : (x⁻¹).val i ≠ e i) : x.val i ≠ e i := fun h ↦ hi (by
        rw [coe_inv hmul, h, ← he, inv_one])
      refine ⟨σ, fun i hi j hj ↦ h1 (h i hi) (h j hj), fun i hi ↦ ?_⟩
      rw [coe_inv hmul]
      exact h2 i (h i hi)
  conj' := by
    rintro x _ ⟨U, hU, rfl⟩
    exact ⟨_, ⟨U, hU, rfl⟩, fun y hy ↦ by simpa using hy⟩

/-- The embeddings of the finite subproducts. -/
private abbrev IsFinEmb (F : Finset I) (emb : (∀ i : F, X i.val) → W e) : Prop :=
  (∀ p (i : F), (emb p).val i.val = p i) ∧ ∀ p (i : I), i ∉ F → (emb p).val i = e i

include he hmul in
private theorem exists_topology : ∃ _ : TopologicalSpace (W e),
    IsTopologicalGroup (W e) ∧
    (∀ (F : Finset I) (emb : (∀ i : F, X i.val) → W e), IsFinEmb F emb → Continuous emb) ∧
    ∀ (w : W e) (U), Nhd e U → (w * ·) '' N e U ∈ 𝓝 w := by
  let B := basis he hmul
  let t := B.topology
  have hB : IsTopologicalGroup (W e) := B.isTopologicalGroup
  have h1 (w : W e) (U) (hU : Nhd e U) : (w * ·) '' N e U ∈ 𝓝 w :=
    (B.nhds_hasBasis w).mem_of_mem ⟨U, hU, rfl⟩
  refine ⟨t, hB, fun F emb hemb ↦ continuous_iff_continuousAt.2 fun p ↦ ?_, h1⟩
  refine (B.nhds_hasBasis _).tendsto_right_iff.2 ?_
  rintro _ ⟨U, hU, rfl⟩
  classical
  obtain ⟨f, hf⟩ := exists_injective_nat F
  have h2 : ∀ᶠ q in 𝓝 p, ∀ i : F, (p i)⁻¹ * q i ∈ U (f i) i := by
    refine eventually_all.2 fun i ↦ ?_
    have : Continuous fun q : ∀ i : F, X i.val ↦ (p i)⁻¹ * q i := by fun_prop
    exact this.continuousAt.eventually_mem (by simpa [he] using hU (f i) i)
  filter_upwards [h2] with q hq
  refine ⟨(emb p)⁻¹ * emb q, ⟨fun i ↦ if h : i ∈ F then f ⟨i, h⟩ else 0, ?_, ?_⟩, by simp⟩
  · have h3 (i) (hi : ((emb p)⁻¹ * emb q).val i ≠ e i) : i ∈ F := by
      by_contra h
      refine hi ?_
      rw [hmul, coe_inv hmul, hemb.2 p i h, hemb.2 q i h, inv_mul_cancel, he]
    intro i hi j hj hij
    simp only [h3 i hi, h3 j hj, dite_eq_left] at hij
    exact congrArg Subtype.val (hf hij)
  · intro i hi
    by_cases h : i ∈ F
    · simp only [h, dite_eq_left]
      rw [hmul, coe_inv hmul, hemb.1 p ⟨i, h⟩, hemb.1 q ⟨i, h⟩]
      exact hq ⟨i, h⟩
    · refine absurd ?_ hi
      rw [hmul, coe_inv hmul, hemb.2 p i h, hemb.2 q i h, inv_mul_cancel, he]

private theorem prod_mem {M : Type*} [CommMonoid M] {O : ℕ → Set M} (h1 : ∀ n, 1 ∈ O n)
    (h : ∀ n, O (n + 1) * O (n + 1) ⊆ O n) {J : Type*} (σ : J → ℕ) (z : J → M) (S : Finset J)
    (hσ : InjOn σ S) (hz : ∀ j ∈ S, z j ∈ O (σ j + 1)) (n : ℕ) (hn : ∀ j ∈ S, n ≤ σ j) :
    ∏ j ∈ S, z j ∈ O n := by
  classical
  have hanti : Antitone O := antitone_nat_of_succ_le fun n y hy ↦ h n ⟨y, hy, 1, h1 _, mul_one y⟩
  induction S using Finset.strongInduction generalizing n with
  | H S ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · simpa using h1 n
    · obtain ⟨j, hj, hmin⟩ := S.exists_min_image σ hS
      rw [← Finset.mul_prod_erase S z hj]
      refine hanti (hn j hj) (h _ ⟨_, hz j hj, _, ?_, rfl⟩)
      refine ih _ (Finset.erase_ssubset hj) (hσ.mono (Finset.coe_subset.2
        (Finset.erase_subset _ _)))
        (fun k hk ↦ hz k (Finset.mem_of_mem_erase hk)) _ fun k hk ↦ ?_
      have h2 := hmin k (Finset.mem_of_mem_erase hk)
      have h3 : σ j ≠ σ k := fun h ↦
        Finset.ne_of_mem_erase hk (hσ (Finset.mem_of_mem_erase hk) hj h.symm)
      omega

include he hmul in
omit [∀ (i : I), IsTopologicalGroup (X i)] in
private theorem exists_subset [TopologicalSpace (W e)] [IsTopologicalGroup (W e)]
    (hemb : ∀ (F : Finset I) (emb : (∀ i : F, X i.val) → W e), IsFinEmb F emb → Continuous emb)
    (w : W e) {O : Set (W e)} (hO : O ∈ 𝓝 w) : ∃ U, Nhd e U ∧ ∀ x ∈ N e U, w * x ∈ O := by
  classical
  let single (i : I) (y : X i) : W e := ⟨update e i y, (finite_singleton i).subset fun j hj ↦ by
    by_contra h
    exact hj (update_of_ne h _ _)⟩
  have hsingle (i) : Continuous (single i) := by
    let emb (p : ∀ j : ({i} : Finset I), X j.val) : W e :=
      ⟨fun j ↦ if h : j ∈ ({i} : Finset I) then p ⟨j, h⟩ else e j,
        (finite_singleton i).subset fun j hj ↦ by
          by_contra h
          exact hj (dite_eq_right fun h' ↦ h (Finset.mem_singleton.1 h'))⟩
    have h1 : Continuous emb := hemb _ emb ⟨fun p j ↦ dite_eq_left j.property, fun p j hj ↦
      dite_eq_right hj⟩
    have h2 : single i = emb ∘ fun y j ↦ update e i y j.val := by
      refine funext fun y ↦ Subtype.ext (funext fun j ↦ ?_)
      by_cases h : j ∈ ({i} : Finset I)
      · exact (dite_eq_left (c := j ∈ ({i} : Finset I)) (t := fun _ ↦ update e i y j) h).symm
      · exact (update_of_ne (fun h' ↦ h (Finset.mem_singleton.2 h')) _ _).trans (dite_eq_right
        (c := j ∈ ({i} : Finset I)) (t := fun _ ↦ update e i y j) (e := fun _ ↦ e j) h).symm
    rw [h2]
    exact h1.comp (continuous_pi fun j ↦
      (continuous_apply j.val).comp (continuous_const.update i continuous_id))
  have hs (V : {V : Set (W e) // V ∈ 𝓝 1}) : ∃ V' : {V : Set (W e) // V ∈ 𝓝 1},
      V'.val * V'.val ⊆ V.val := by
    obtain ⟨A, hA, hA1, hAV⟩ := exists_open_nhds_one_mul_subset V.property
    exact ⟨⟨A, hA.mem_nhds hA1⟩, hAV⟩
  choose s hs using hs
  have hO' : (w * ·) ⁻¹' O ∈ 𝓝 (1 : W e) :=
    (continuous_const_mul w).continuousAt.preimage_mem_nhds (by simpa using hO)
  let A : ℕ → {V : Set (W e) // V ∈ 𝓝 1} := fun n ↦ n.rec ⟨_, hO'⟩ fun _ V ↦ s V
  have hA (n) : (A (n + 1)).val * (A (n + 1)).val ⊆ (A n).val := hs (A n)
  have hse (i) : single i (e i) = 1 := Subtype.ext (funext fun j ↦ by
    rw [coe_one hmul, he]
    exact congrFun (update_eq_self i e) j)
  refine ⟨fun n i ↦ single i ⁻¹' (A (n + 1)).val, fun n i ↦
    (hsingle i).continuousAt.preimage_mem_nhds (by rw [hse]; exact (A (n + 1)).property), ?_⟩
  rintro x ⟨σ, h1, h2⟩
  have hx : x = ∏ i ∈ x.property.toFinset, single i (x.val i) := by
    refine Subtype.ext (funext fun j ↦ ?_)
    let ev : W e →* X j := ⟨⟨fun x ↦ x.val j, coe_one hmul j⟩, fun x y ↦ hmul x y j⟩
    change ev x = ev _
    rw [map_prod]
    have h3 (i) (h : i ≠ j) : ev (single i (x.val i)) = 1 :=
      (update_of_ne h.symm _ _).trans (he j).symm
    have h4 : ev (single j (x.val j)) = x.val j := update_self _ _ _
    by_cases h : x.val j = e j
    · rw [Finset.prod_eq_one fun i hi ↦ ?_]
      · exact h.trans (he j).symm
      · by_cases hij : i = j
        · subst hij
          exact absurd h (x.property.mem_toFinset.1 hi)
        · exact h3 i hij
    · rw [Finset.prod_eq_single_of_mem j (x.property.mem_toFinset.2 h) fun i _ hi ↦ h3 i hi]
      exact h4.symm
  have := prod_mem (O := fun n ↦ (A n).val) (fun n ↦ mem_of_mem_nhds (A n).property) hA σ
    (fun i ↦ single i (x.val i)) x.property.toFinset (by simpa using h1)
    (fun i hi ↦ h2 i (x.property.mem_toFinset.1 hi)) 0 fun _ _ ↦ Nat.zero_le _
  rw [← hx] at this
  exact this

end Group

private theorem hcont {Y : Type} [TopologicalSpace Y] (g : CommGroup Y)
    (_ : IsTopologicalGroup Y) (a : Y) : Continuous (g.mul a) :=
  continuous_const_mul a

private theorem topology_le [∀ i, TopologicalSpace (X i)] (g₁ g₂ : ∀ i, CommGroup (X i))
    (hg₁ : ∀ i, @IsTopologicalGroup (X i) _ (g₁ i).toGroup)
    (hg₂ : ∀ i, @IsTopologicalGroup (X i) _ (g₂ i).toGroup)
    (he₁ : ∀ i, (g₁ i).one = e i) (he₂ : ∀ i, (g₂ i).one = e i) (G₁ G₂ : CommGroup (W e))
    {t₁ t₂ : TopologicalSpace (W e)}
    (h1 : ∀ x y i, (G₁.mul x y).val i = (g₁ i).mul (x.val i) (y.val i))
    (h2 : ∀ x y i, (G₂.mul x y).val i = (g₂ i).mul (x.val i) (y.val i))
    (h3 : ∀ t' : TopologicalSpace (W e), @IsTopologicalGroup (W e) t' G₁.toGroup →
      (∀ (F : Finset I) (emb : (∀ i : F, X i.val) → W e), IsFinEmb F emb →
        @Continuous _ (W e) _ t' emb) → t₁ ≤ t')
    (h4 : @IsTopologicalGroup (W e) t₂ G₂.toGroup)
    (h5 : ∀ (F : Finset I) (emb : (∀ i : F, X i.val) → W e), IsFinEmb F emb →
      @Continuous _ (W e) _ t₂ emb) : t₁ ≤ t₂ := by
  obtain ⟨t, ht1, ht2, ht3⟩ := @exists_topology I X e _ g₁ hg₁ G₁ he₁ h1
  refine (h3 t ht1 ht2).trans (le_of_nhds_le_nhds fun w O hO ↦ ?_)
  obtain ⟨U, hU, hUO⟩ := @exists_subset I X e _ g₂ G₂ he₂ h2 t₂ h4 h5 w O hO
  let L (i : I) (y : X i) : X i := (g₂ i).mul ((g₂ i).inv (w.val i)) ((g₁ i).mul (w.val i) y)
  have hLc (i) : Continuous (L i) :=
    (hcont (g₂ i) (hg₂ i) _).comp (hcont (g₁ i) (hg₁ i) _)
  have hone₁ (i) (y : X i) : (g₁ i).mul y (e i) = y := by
    rw [← he₁]
    exact (g₁ i).mul_one y
  have hone₁' (i) (y : X i) : (g₁ i).mul (e i) y = y := by
    rw [← he₁]
    exact (g₁ i).one_mul y
  have hinv (i) (y : X i) : (g₂ i).mul ((g₂ i).inv y) y = e i := by
    rw [← he₂]
    exact (g₂ i).inv_mul_cancel y
  have hL (i) : L i (e i) = e i := by simp only [L, hone₁, hinv]
  obtain ⟨V, hV, hVU⟩ := exists_change w.property L (fun i ↦ (hLc i).continuousAt) hL
    (fun i hi y ↦ by
    have hi' : w.val i = e i := not_not.1 hi
    simp only [L, hi', hone₁']
    let := g₂ i
    change (e i)⁻¹ * y = y
    rw [← he₂]
    change (1 : X i)⁻¹ * y = y
    simp) hU
  refine mem_of_superset (ht3 w V hV) ?_
  rintro _ ⟨x, hx, rfl⟩
  let y : W e := ⟨fun i ↦ L i (x.val i), x.property.subset fun i hi h ↦ hi (by
    change x.val i = e i at h
    change L i (x.val i) = e i
    rw [h, hL])⟩
  have := hUO y (hVU x hx y fun _ ↦ rfl)
  convert this using 1
  refine Subtype.ext (funext fun i ↦ (h1 w x i).trans (Eq.trans ?_ (h2 w y i).symm))
  let := g₂ i
  exact (mul_inv_cancel_left (w.val i) ((g₁ i).mul (w.val i) (x.val i))).symm

/-- TBE-OP-3950 is false: the coproduct topology on a weak product of abelian topological groups
does not depend on the group operations. -/
public theorem op3950 :
    ¬ PearlTopologyProceedings1.PearlL06CoproductTopologyWeakProductDependsOp := by
  rintro ⟨I, X, _, e, g₁, g₂, hg, G₁, G₂, t₁, t₂, h1, h2, h3, h4, h5, h6, h7, h8, hne⟩
  exact hne (le_antisymm
    (topology_le g₁ g₂ (fun i ↦ (hg i).1) (fun i ↦ (hg i).2.1) (fun i ↦ (hg i).2.2.1)
      (fun i ↦ (hg i).2.2.2) G₁ G₂ h1 h2 h5 h6 h7)
    (topology_le g₂ g₁ (fun i ↦ (hg i).2.1) (fun i ↦ (hg i).1) (fun i ↦ (hg i).2.2.2)
      (fun i ↦ (hg i).2.2.1) G₂ G₁ h2 h1 h8 h3 h4))

end TopologyByExample.OpenProblems.Resolved.WeakProduct
