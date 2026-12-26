/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Retractions
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Chains of retractions and coloured families of functions

Let `𝒮` be a system of functions on a compact space `X`. An uncountable closed set `A ⊆ X` is the
union of a well-ordered chain of smaller closed sets. By induction on the size of `A` this gives a
family of continuous functions which separates the points of the closure of `A` and has a prescribed
smallness property, if the differences of the functions along each chain have this property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Retractions

namespace System

variable {X : Type} [TopologicalSpace X]

/-- A well-ordered chain of closed sets `Z ⊆ L β ⊆ R β ⊆ A`, where `L α` is the union of `Z` and
the sets `R β`, `β < α`, and `A` is the union of `Z` and all sets `R β`. -/
structure Chain (𝒮 : System X) (A : Set X) where
  /-- The index set. -/
  I : Type
  [linearOrder : LinearOrder I]
  [wellFoundedLT : WellFoundedLT I]
  /-- The first set. -/
  Z : Set X
  /-- The set before step `β`. -/
  L : I → Set X
  /-- The set after step `β`. -/
  R : I → Set X
  countable_Z : Z.Countable
  closed_Z : 𝒮.Closed Z
  closed_L : ∀ β, 𝒮.Closed (L β)
  closed_R : ∀ β, 𝒮.Closed (R β)
  Z_subset_L : ∀ β, Z ⊆ L β
  L_subset_R : ∀ β, L β ⊆ R β
  R_subset_L : ∀ {β α}, β < α → R β ⊆ L α
  R_subset : ∀ β, R β ⊆ A
  Z_subset : Z ⊆ A
  subset_L : ∀ α (P : Finset X), (P : Set X) ⊆ L α → (P : Set X) ⊆ Z ∨ ∃ β < α, (P : Set X) ⊆ R β
  subset_A : ∀ P : Finset X, (P : Set X) ⊆ A → (P : Set X) ⊆ Z ∨ ∃ β, (P : Set X) ⊆ R β
  mk_R_lt : ∀ β, #(R β) < #A

attribute [instance] Chain.linearOrder Chain.wellFoundedLT

/-- Every uncountable closed set is the union of a chain. -/
theorem exists_chain (𝒮 : System X) {A : Set X} (hA : 𝒮.Closed A) (hu : ℵ₀ < #A) :
    Nonempty (𝒮.Chain A) := by
  let I := (#A).ord.ToType
  obtain ⟨e⟩ : Nonempty (I ≃ A) := Cardinal.eq.1 (by simp [I])
  let v : I → X := fun i ↦ e i
  have hvA (s : Set I) : v '' s ⊆ A := by
    rintro _ ⟨i, -, rfl⟩
    exact (e i).property
  have hsmall (s : Set I) (hs : #s < #A) : #(𝒮.hull (v '' s)) < #A :=
    (𝒮.mk_hull_le _).trans_lt (max_lt (mk_image_le.trans_lt hs) hu)
  have hIio (i : I) : #(Iio i) < #A := by
    simpa [I] using mk_Iio_lt i (by simp [I])
  have hIic (i : I) : #(Iic i) < #A := by
    rw [← insert_Iio]
    refine (mk_insert_le).trans_lt (add_lt_of_lt hu.le (hIio i) (one_lt_aleph0.trans hu))
  have hU (s : Set I) (P : Finset X) (hP : (P : Set X) ⊆ 𝒮.hull (v '' s)) :
      (P : Set X) ⊆ 𝒮.hull ∅ ∨ ∃ β ∈ s, (P : Set X) ⊆ 𝒮.hull (v '' Iic β) := by
    rcases s.eq_empty_or_nonempty with rfl | hs
    · left
      simpa using hP
    right
    have : Nonempty s := hs.to_subtype
    have hmono : Monotone fun β : s ↦ 𝒮.hull (v '' Iic (β : I)) := fun β γ h ↦
      𝒮.hull_mono (image_mono (Iic_subset_Iic.2 h))
    have hcl := 𝒮.closed_iUnion (fun β : s ↦ 𝒮.closed_hull (v '' Iic (β : I))) hmono.directed_le
    have hsub : 𝒮.hull (v '' s) ⊆ ⋃ β : s, 𝒮.hull (v '' Iic (β : I)) := by
      refine 𝒮.hull_subset hcl ?_
      rintro _ ⟨i, hi, rfl⟩
      exact mem_iUnion.2 ⟨⟨i, hi⟩, 𝒮.subset_hull _ (mem_image_of_mem v (mem_Iic.2 le_rfl))⟩
    obtain ⟨β, hβ⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion
      (hP.trans hsub)
    exact ⟨β, β.property, hβ⟩
  have hAu : 𝒮.hull (v '' univ) = A := by
    refine (𝒮.hull_subset hA (hvA _)).antisymm ?_
    refine Subset.trans (fun a ha ↦ ?_) (𝒮.subset_hull _)
    exact ⟨e.symm ⟨a, ha⟩, mem_univ _, by simp [v]⟩
  exact ⟨{
    I := I
    Z := 𝒮.hull ∅
    L := fun β ↦ 𝒮.hull (v '' Iio β)
    R := fun β ↦ 𝒮.hull (v '' Iic β)
    countable_Z := by
      rw [← le_aleph0_iff_set_countable]
      simpa using 𝒮.mk_hull_le ∅
    closed_Z := 𝒮.closed_hull _
    closed_L := fun _ ↦ 𝒮.closed_hull _
    closed_R := fun _ ↦ 𝒮.closed_hull _
    Z_subset_L := fun _ ↦ 𝒮.hull_mono (empty_subset _)
    L_subset_R := fun _ ↦ 𝒮.hull_mono (image_mono Iio_subset_Iic_self)
    R_subset_L := fun h ↦ 𝒮.hull_mono (image_mono fun _ hx ↦ (mem_Iic.1 hx).trans_lt h)
    R_subset := fun _ ↦ 𝒮.hull_subset hA (hvA _)
    Z_subset := 𝒮.hull_subset hA (empty_subset _)
    subset_L := fun α P hP ↦ hU _ P hP
    subset_A := fun P hP ↦ by simpa using hU univ P (hP.trans hAu.ge)
    mk_R_lt := fun β ↦ hsmall _ (hIic β) }⟩

variable {𝒮 : System X} {A : Set X} [CompactSpace X]

omit [CompactSpace X] in
theorem Chain.L_mono (C : 𝒮.Chain A) : Monotone C.L := fun β α h ↦ by
  rcases h.eq_or_lt with rfl | h
  · exact Subset.rfl
  · exact (C.L_subset_R β).trans (C.R_subset_L h)

omit [CompactSpace X] in
theorem Chain.L_subset (C : 𝒮.Chain A) (β : C.I) : C.L β ⊆ A :=
  (C.L_subset_R β).trans (C.R_subset β)

/-- If the equality of the retractions at `u` and `v` passes from each `L β` to `R β`, then `u` and
`v` are not separated by any function with parameters in `A`. -/
theorem Chain.fn_eq (C : 𝒮.Chain A) {u v : X} (h0 : 𝒮.ret C.Z u = 𝒮.ret C.Z v)
    (h : ∀ β, 𝒮.ret (C.L β) u = 𝒮.ret (C.L β) v → 𝒮.ret (C.R β) u = 𝒮.ret (C.R β) v) :
    ∀ t, (𝒮.supp t : Set X) ⊆ A → 𝒮.fn t u = 𝒮.fn t v := by
  have key (B : Set X) (hB : 𝒮.Closed B) (heq : 𝒮.ret B u = 𝒮.ret B v) (t : 𝒮.T)
      (ht : (𝒮.supp t : Set X) ⊆ B) : 𝒮.fn t u = 𝒮.fn t v := by
    rw [← fn_ret hB ht, heq, fn_ret hB ht]
  have hR (β : C.I) : 𝒮.ret (C.R β) u = 𝒮.ret (C.R β) v := by
    induction β using WellFoundedLT.induction with
    | ind β ih =>
      refine h β (ret_eq (C.closed_L β) (ret_mem (C.closed_L β) v) fun t ht ↦ ?_)
      rw [fn_ret (C.closed_L β) ht]
      rcases C.subset_L β _ ht with h1 | ⟨α, hα, h1⟩
      · exact (key _ C.closed_Z h0 t h1).symm
      · exact (key _ (C.closed_R α) (ih α hα) t h1).symm
  intro t ht
  rcases C.subset_A _ ht with h1 | ⟨α, h1⟩
  · exact key _ C.closed_Z h0 t h1
  · exact key _ (C.closed_R α) (hR α) t h1

variable (𝒮) in
/-- A family of functions with values in `[-1, 1]` and the property `good`, which are determined by
the retraction onto the closure of `A` and separate the points of this closure. For each `ε` the
functions can be coloured with countably many colours such that at each point only finitely many
functions of each colour have absolute value at least `ε`. -/
structure Family (good : (X → ℝ) → Prop) (A : Set X) where
  /-- The index type. -/
  Γ : Type
  /-- The functions. -/
  f : Γ → X → ℝ
  continuous_f : ∀ γ, Continuous (f γ)
  abs_le : ∀ γ x, |f γ x| ≤ 1
  good_f : ∀ γ, good (f γ)
  f_ret : ∀ γ x, f γ (𝒮.ret A x) = f γ x
  separates : ∀ u ∈ closure A, ∀ v ∈ closure A, (∀ γ, f γ u = f γ v) → u = v
  finite : ∀ ε > 0, ∃ c : Γ → ℕ, ∀ x k, {γ | c γ = k ∧ ε ≤ |f γ x|}.Finite

/-- The difference of a function along one step of a chain. -/
noncomputable def Chain.diff (C : 𝒮.Chain A) (β : C.I) (f : X → ℝ) (x : X) : ℝ :=
  (f x - f (𝒮.ret (C.L β) x)) / 2

variable {good : (X → ℝ) → Prop}

/-- A coloured family for `A` from coloured families for the sets `R β` of a chain. -/
theorem Chain.nonempty_family (C : 𝒮.Chain A) (hA : 𝒮.Closed A) (hfn : ∀ t, good (𝒮.fn t))
    (hgood : ∀ β f, good f → good (C.diff β f)) (F : ∀ β, 𝒮.Family good (C.R β))
    (H : ∀ ε > 0, ∃ d : (Σ β, (F β).Γ) → ℕ, ∀ x k,
      {β | ∃ γ, d ⟨β, γ⟩ = k ∧ ε ≤ |C.diff β ((F β).f γ) x|}.Finite) :
    Nonempty (𝒮.Family good A) := by
  have hTc : {t | (𝒮.supp t : Set X) ⊆ C.Z}.Countable := by
    have : {t | (𝒮.supp t : Set X) ⊆ C.Z} ⊆
        ⋃ P ∈ {P : Finset X | (P : Set X) ⊆ C.Z}, {t | 𝒮.supp t ⊆ P} := fun t ht ↦
      mem_iUnion₂.2 ⟨𝒮.supp t, ht, Finset.Subset.refl _⟩
    refine Countable.mono this (Countable.biUnion ?_ fun P _ ↦ 𝒮.countable P)
    refine ((Set.countable_ofPred_finite_subset C.countable_Z).preimage_of_injOn
      (f := fun E : Finset X ↦ (E : Set X)) Finset.coe_injective.injOn).mono fun E hE ↦ ?_
    exact ⟨E.finite_toSet, hE⟩
  obtain ⟨enc, henc⟩ := hTc.to_subtype.exists_injective_nat
  let f : {t | (𝒮.supp t : Set X) ⊆ C.Z} ⊕ (Σ β, (F β).Γ) → X → ℝ :=
    Sum.elim (fun t ↦ 𝒮.fn t) fun s ↦ C.diff s.1 ((F s.1).f s.2)
  refine ⟨{
    Γ := {t | (𝒮.supp t : Set X) ⊆ C.Z} ⊕ (Σ β, (F β).Γ)
    f := f
    continuous_f := ?_
    abs_le := ?_
    good_f := ?_
    f_ret := ?_
    separates := ?_
    finite := ?_ }⟩
  · rintro (t | ⟨β, γ⟩)
    · exact 𝒮.continuous_fn t
    · exact (((F β).continuous_f γ).sub
        (((F β).continuous_f γ).comp (continuous_ret (C.closed_L β)))).div_const 2
  · rintro (t | ⟨β, γ⟩) x
    · exact 𝒮.abs_le t x
    · have h1 := _root_.abs_le.1 ((F β).abs_le γ x)
      have h2 := _root_.abs_le.1 ((F β).abs_le γ (𝒮.ret (C.L β) x))
      change |((F β).f γ x - (F β).f γ (𝒮.ret (C.L β) x)) / 2| ≤ 1
      rw [_root_.abs_le]
      constructor <;> linarith
  · rintro (t | ⟨β, γ⟩)
    · exact hfn t
    · exact hgood β _ ((F β).good_f γ)
  · rintro (t | ⟨β, γ⟩) x
    · exact fn_ret hA (t.property.trans C.Z_subset) x
    · change ((F β).f γ (𝒮.ret A x) - (F β).f γ (𝒮.ret (C.L β) (𝒮.ret A x))) / 2 =
        ((F β).f γ x - (F β).f γ (𝒮.ret (C.L β) x)) / 2
      rw [ret_ret_of_subset (C.closed_L β) hA (C.L_subset β), ← (F β).f_ret γ (𝒮.ret A x),
        ret_ret_of_subset (C.closed_R β) hA (C.R_subset β), (F β).f_ret]
  · intro u hu v hv h
    refine 𝒮.separates A u v hu hv (C.fn_eq ?_ fun β hβ ↦ ?_)
    · refine ret_eq C.closed_Z (ret_mem C.closed_Z v) fun t ht ↦ ?_
      rw [fn_ret C.closed_Z ht]
      exact (h (Sum.inl ⟨t, ht⟩)).symm
    · refine (F β).separates _ (ret_mem (C.closed_R β) u) _ (ret_mem (C.closed_R β) v) fun γ ↦ ?_
      rw [(F β).f_ret, (F β).f_ret]
      have h1 : ((F β).f γ u - (F β).f γ (𝒮.ret (C.L β) u)) / 2 =
        ((F β).f γ v - (F β).f γ (𝒮.ret (C.L β) v)) / 2 := h (Sum.inr ⟨β, γ⟩)
      rw [hβ] at h1
      linarith
  · intro ε hε
    obtain ⟨d, hd⟩ := H ε hε
    choose c hc using fun β ↦ (F β).finite ε hε
    refine ⟨Sum.elim (fun t ↦ Nat.pair 0 (enc t))
      fun s ↦ Nat.pair 1 (Nat.pair (c s.1 s.2) (d s)), fun x k ↦ ?_⟩
    have h1 : (Sum.inl '' {t | enc t = (Nat.unpair k).2} ∪ Sum.inr ''
        ⋃ β ∈ {β | ∃ γ, d ⟨β, γ⟩ = (Nat.unpair (Nat.unpair k).2).2 ∧
          ε ≤ |C.diff β ((F β).f γ) x|},
        (Sigma.mk β) '' ({γ | c β γ = (Nat.unpair (Nat.unpair k).2).1 ∧ ε ≤ |(F β).f γ x|} ∪
          {γ | c β γ = (Nat.unpair (Nat.unpair k).2).1 ∧
            ε ≤ |(F β).f γ (𝒮.ret (C.L β) x)|}) :
        Set ({t | (𝒮.supp t : Set X) ⊆ C.Z} ⊕ (Σ β, (F β).Γ))).Finite := by
      refine (Set.Finite.image _ ?_).union (Set.Finite.image _ ?_)
      · exact Set.Subsingleton.finite fun a ha b hb ↦ henc (ha.trans hb.symm)
      · exact (hd x _).biUnion fun β _ ↦ ((hc β x _).union (hc β _ _)).image _
    refine h1.subset ?_
    rintro (t | ⟨β, γ⟩) ⟨rfl, h⟩
    · left
      exact ⟨t, by simp, rfl⟩
    · right
      refine ⟨⟨β, γ⟩, mem_iUnion₂.2 ⟨β, ⟨γ, by simp, h⟩, γ, ?_, rfl⟩, rfl⟩
      by_cases hx : ε ≤ |(F β).f γ x|
      · exact Or.inl ⟨by simp, hx⟩
      · refine Or.inr ⟨by simp, ?_⟩
        by_contra hy
        have h2 : ε ≤ |((F β).f γ x - (F β).f γ (𝒮.ret (C.L β) x)) / 2| := h
        have h3 := abs_lt.1 (not_le.1 hx)
        have h4 := abs_lt.1 (not_le.1 hy)
        refine absurd h2 (not_le.2 (abs_lt.2 ⟨?_, ?_⟩)) <;> linarith

/-- Coloured families for all closed sets, by induction on their size. -/
theorem nonempty_family (hfn : ∀ t, good (𝒮.fn t))
    (hgood : ∀ L f, 𝒮.Closed L → good f → good fun x ↦ (f x - f (𝒮.ret L x)) / 2)
    (H : ∀ (A : Set X) (C : 𝒮.Chain A) (_ : 𝒮.Closed A) (F : ∀ β, 𝒮.Family good (C.R β)), ∀ ε > 0,
      ∃ d : (Σ β, (F β).Γ) → ℕ, ∀ x k,
        {β | ∃ γ, d ⟨β, γ⟩ = k ∧ ε ≤ |C.diff β ((F β).f γ) x|}.Finite) :
    ∀ A, 𝒮.Closed A → Nonempty (𝒮.Family good A) := by
  suffices h : ∀ κ : Cardinal.{0}, ∀ A : Set X, #A = κ → 𝒮.Closed A →
      Nonempty (𝒮.Family good A) from
    fun A ↦ h _ A rfl
  intro κ
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    rintro A rfl hA
    by_cases hu : ℵ₀ < #A
    · obtain ⟨C⟩ := 𝒮.exists_chain hA hu
      have F (β : C.I) : Nonempty (𝒮.Family good (C.R β)) :=
        ih _ (C.mk_R_lt β) _ rfl (C.closed_R β)
      exact C.nonempty_family hA hfn (fun β f hf ↦ hgood _ f (C.closed_L β) hf)
        (fun β ↦ (F β).some) (H A C hA _)
    · have hc : A.Countable := le_aleph0_iff_set_countable.1 (not_lt.1 hu)
      let C : 𝒮.Chain A := {
        I := Empty
        Z := A
        L := Empty.elim
        R := Empty.elim
        countable_Z := hc
        closed_Z := hA
        closed_L := fun β ↦ β.elim
        closed_R := fun β ↦ β.elim
        Z_subset_L := fun β ↦ β.elim
        L_subset_R := fun β ↦ β.elim
        R_subset_L := fun {β} ↦ β.elim
        R_subset := fun β ↦ β.elim
        Z_subset := Subset.rfl
        subset_L := fun β ↦ β.elim
        subset_A := fun P hP ↦ Or.inl hP
        mk_R_lt := fun β ↦ β.elim }
      exact C.nonempty_family hA hfn (fun β ↦ β.elim) (fun β ↦ β.elim)
        fun ε _ ↦ ⟨fun _ ↦ 0, fun x k ↦ Set.toFinite _⟩

end System

end TopologyByExample.OpenProblems.Resolved.Retractions

end
