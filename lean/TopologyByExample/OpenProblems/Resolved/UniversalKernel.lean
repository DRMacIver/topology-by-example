/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalClass
public import TopologyByExample.OpenProblems.Resolved.Thicken
public import TopologyByExample.OpenProblems.Resolved.RankInd
public import TopologyByExample.OpenProblems.Resolved.AlexandroffFill

/-!
# Universal `T₀`-spaces with prescribed dimensional kernel

The dimensional kernel of a space of small inductive dimension `α` is the set of the points at
which the dimension is equal to `α`. Let `τ` be an infinite cardinal.

* For each natural number `n` there is a `T₀`-space of weight at most `τ` and of dimension `n` at
  each of its points which contains every `T₀`-space of weight at most `τ` and of dimension at
  most `n`. In particular there are universal spaces for the spaces with full kernel, and for the
  spaces with dense kernel.
* For each limit ordinal `α < τ⁺` there is a universal space for the `T₀`-spaces of weight at most
  `τ`, of transfinite dimension `α` and with empty kernel.

This answers questions of Georgiou, Iliadis, Megaritis and Prinos.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalKernel

open IndRelation AlexandroffDim UniversalT0 RankInd OpenProblems.QagtPartQ2

/-! ### The finite space -/

section Gadget

variable {n : ℕ}

instance (n : ℕ) : PartialOrder (Gadget n) where
  le := Gadget.Le
  le_refl x := by rcases x with ⟨b, i⟩ | b <;> simp [Gadget.Le]
  le_trans x y z := by
    rcases x with ⟨b, i⟩ | b <;> rcases y with ⟨c, j⟩ | c <;> rcases z with ⟨a, k⟩ | a <;>
      simp only [Gadget.Le, imp_self, implies_true, false_implies, and_imp]
    · exact fun h1 h2 h3 h4 ↦ ⟨h1.trans h3, h2.trans h4⟩
    · exact fun h1 h2 ↦ h1.trans h2
  le_antisymm x y := by
    rcases x with ⟨b, i⟩ | b <;> rcases y with ⟨c, j⟩ | c <;>
      simp only [Gadget.Le, and_imp, false_implies, implies_true]
    · rintro rfl h1 - h2
      rw [le_antisymm h1 h2]
    · rintro rfl -
      rfl

theorem le_def {x y : Gadget n} : x ≤ y ↔ Gadget.Le x y := Iff.rfl

instance (n : ℕ) : TopologicalSpace (Gadget n) := Topology.upperSet _

instance (n : ℕ) : Topology.IsUpperSet (Gadget n) := ⟨rfl⟩

/-- The height of an element. -/
def ht : Gadget n → ℕ
  | .low _ i => i
  | .high _ => n

theorem ht_lt (x y : Gadget n) (h : x < y) : ht x < ht y := by
  obtain ⟨h1, h2⟩ := lt_iff_le_not_ge.1 h
  rw [le_def] at h1 h2
  rcases x with ⟨b, i⟩ | b <;> rcases y with ⟨c, j⟩ | c <;> simp only [Gadget.Le, ht] at *
  · obtain ⟨rfl, h1⟩ := h1
    exact Fin.lt_def.1 (not_le.1 fun h ↦ h2 ⟨rfl, h⟩)
  · exact i.is_lt
  · exact (h2 h1.symm).elim

theorem low_strictMono (b : Bool) : StrictMono fun i : Fin n ↦ Gadget.low b i := fun _ _ h ↦
  lt_iff_le_not_ge.2 ⟨⟨rfl, h.le⟩, fun h' ↦ h.not_ge h'.2⟩

theorem low_le_high (b c : Bool) (i : Fin n) : Gadget.low b i ≤ Gadget.high c := trivial

theorem isOpen_high : IsOpen {(Gadget.high true : Gadget n)} := by
  convert isOpen_Ici (Gadget.high true : Gadget n) using 1
  ext x
  rcases x with ⟨b, i⟩ | b
  · refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · cases mem_singleton_iff.1 h
    · exact (le_def.1 (mem_Ici.1 h)).elim
  · refine ⟨fun h ↦ (mem_singleton_iff.1 h).ge, fun h ↦ ?_⟩
    have h' : true = b := le_def.1 (mem_Ici.1 h)
    rw [← h']
    rfl

theorem D_gadget : D ((n : Ordinal.{0}) + 1) (univ : Set (Gadget n)) := by
  have := D_of_rank ht_lt (n + 1) (S := univ) fun x _ ↦ Nat.lt_succ_of_le (by
    rcases x with ⟨b, i⟩ | b
    · exact i.is_lt.le
    · exact le_rfl)
  exact_mod_cast this

theorem D_closure : D (n : Ordinal.{0}) (closure {(Gadget.high true : Gadget n)} \
    {Gadget.high true}) := by
  refine D_of_rank ht_lt n ?_
  rintro x ⟨hx, hn⟩
  obtain ⟨y, hy, rfl⟩ := mem_closure_iff.1 hx _ (isOpen_Ici x) self_mem_Ici
  exact ht_lt x _ (lt_of_le_of_ne hy hn)

theorem low_mem_closure {S : Set (Gadget n)} {c : Bool} (h : Gadget.high c ∈ S) (b : Bool)
    (i : Fin n) : Gadget.low b i ∈ closure S :=
  mem_closure_iff.2 fun _ hO hi ↦ ⟨_, Ici_subset hO hi (low_le_high b c i), h⟩

theorem not_D_closure {γ : Ordinal.{0}} (hγ : γ < n) :
    ¬ D γ (closure {(Gadget.high true : Gadget n)} \ {Gadget.high true}) := fun h ↦ by
  refine hγ.not_ge (le_of_chain n (low_strictMono true) (fun i ↦ ?_) h)
  refine ⟨low_mem_closure (mem_singleton _) true i, fun h' ↦ ?_⟩
  cases mem_singleton_iff.1 h'

theorem not_at_gadget (x : Gadget n) : ¬ At (n : Ordinal.{0}) x univ := fun h ↦ by
  obtain ⟨V, hV, hxV, hVU, γ, hγ, hD⟩ := h (Ici x) (isOpen_Ici x) self_mem_Ici
  obtain rfl := hVU.antisymm (Ici_subset hV hxV)
  obtain ⟨b, hb⟩ : ∃ b, ∀ i : Fin n, Gadget.low b i ∈ bd univ (Ici x) := by
    rcases x with ⟨b, i⟩ | b
    · refine ⟨!b, fun j ↦ ⟨⟨mem_univ _, low_mem_closure (c := true)
        (mem_inter (mem_univ _) (mem_Ici.2 (low_le_high _ _ _))) _ j⟩, fun h' ↦ ?_⟩⟩
      have : b = !b := (le_def.1 (mem_Ici.1 h')).1
      cases b <;> cases this
    · exact ⟨true, fun j ↦ ⟨⟨mem_univ _, low_mem_closure (mem_inter (mem_univ _) self_mem_Ici) _ j⟩,
        fun h' ↦ (le_def.1 (mem_Ici.1 h')).elim⟩⟩
  exact hγ.not_ge (le_of_chain n (low_strictMono b) hb hD)

end Gadget

/-! ### Finite dimension -/

/-- Every space of dimension at most `n` embeds into a space of dimension `n` at each point. -/
theorem exists_thick {n : ℕ} {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) (X : Type) [TopologicalSpace X]
    [T0Space X] (hw : topWeight X ≤ τ) (hX : D ((n : Ordinal.{0}) + 1) (univ : Set X)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T0Space Y ∧ topWeight Y ≤ τ ∧
      (∀ y : Y, At ((n : Ordinal.{0}) + 1) y univ ∧ ¬ At (n : Ordinal.{0}) y univ) ∧
      ∃ e : X → Y, IsEmbedding e := by
  obtain ⟨B, hB, hb⟩ := exists_base (I := τ.out) hτ (Cardinal.mk_out τ).ge hw
  let I := {i : τ.out // (B i).Nonempty}
  let B' : I → Set X := fun i ↦ B i
  have hb' : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ i, x ∈ B' i ∧ B' i ⊆ U := by
    intro x U hU hx
    obtain ⟨i, h1, h2⟩ := hb x U hU hx
    exact ⟨⟨i, x, h1⟩, h1, h2⟩
  let _ : TopologicalSpace (Thicken.Space X I (Gadget n)) := Thicken.topology B' (.high true)
  have h0 : T0Space (Thicken.Space X I (Gadget n)) := by
    have := AlexandroffDim.t0Space (X := Gadget n)
    exact Thicken.t0Space isOpen_high
  refine ⟨Thicken.Space X I (Gadget n), inferInstance, h0,
    Thicken.topWeight_le hτ ((Cardinal.mk_subtype_le _).trans (Cardinal.mk_out τ).le) isOpen_high
      (fun i ↦ hB i) hb', fun y ↦ ⟨?_, ?_⟩, Thicken.Space.old, ?_⟩
  · exact D_iff.1 (Thicken.D_univ isOpen_high (fun i ↦ i.property) hX D_gadget D_closure) y
      (mem_univ y)
  · exact Thicken.not_at isOpen_high hb' not_at_gadget (fun γ hγ ↦ not_D_closure hγ) y
  · exact ⟨Thicken.isInducing_old isOpen_high, fun x y h ↦ by cases h; rfl⟩

/-- The universal space of finite dimension. -/
theorem exists_full (n : ℕ) {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) :
    ∃ (T : Type) (_ : TopologicalSpace T), T0Space T ∧ topWeight T ≤ τ ∧
      SmallInductiveDimLe n T ∧ SmallIndEq n T ∧ dimKernelNat n T = univ ∧
      ∀ (X : Type) [TopologicalSpace X], T0Space X → topWeight X ≤ τ → SmallInductiveDimLe n X →
        ∃ e : X → T, IsEmbedding e := by
  obtain ⟨T, _, h0, hw, h1, h2⟩ := exists_class hτ ((n : Ordinal.{0}) + 1)
    ((Cardinal.lt_aleph0.2 ⟨n + 1, by simp⟩).le.trans hτ)
    (fun X _ ↦ ∀ x : X, At ((n : Ordinal.{0}) + 1) x univ ∧ ¬ At (n : Ordinal.{0}) x univ)
    fun X Y _ _ e h y ↦ ⟨At.of_isInducing e.symm.isInducing (subset_univ _) (h _).1, fun h' ↦
      (h (e.symm y)).2 (At.of_isInducing e.isInducing (subset_univ _) (by simpa using h'))⟩
  have hle : ∀ t : T, At ((n : Ordinal.{0}) + 1) t univ := fun t ↦ by
    obtain ⟨X, _, e, x, hP, he, rfl, hT⟩ := h2 t
    exact hT _ le_rfl (hP x).1
  have hnot : ∀ t : T, ¬ At (n : Ordinal.{0}) t univ := fun t h ↦ by
    obtain ⟨X, _, e, x, hP, he, rfl, hT⟩ := h2 t
    exact (hP x).2 (h.of_isInducing he.isInducing (subset_univ _))
  have hlt : ∀ m < n, (m : Ordinal.{0}) + 1 ≤ n := fun m hm ↦ by exact_mod_cast hm
  have hemb : ∀ (X : Type) [TopologicalSpace X], T0Space X → topWeight X ≤ τ →
      SmallInductiveDimLe n X → ∃ e : X → T, IsEmbedding e := by
    intro X _ _ hX hd
    obtain ⟨Y, _, hY, hYw, hYd, e, he⟩ := exists_thick hτ X hX ((small_iff n X).1 hd)
    obtain ⟨f, hf⟩ := h1 Y hY hYw hYd
    exact ⟨_, hf.comp he⟩
  have hne : Nonempty T := by
    obtain ⟨e, -⟩ := h1 (Gadget n) AlexandroffDim.t0Space
      (AlexandroffDim.topWeight_le ((Cardinal.lt_aleph0_of_finite _).le.trans hτ))
      fun x ↦ ⟨D_iff.1 D_gadget x (mem_univ x), not_at_gadget x⟩
    exact ⟨e (.high true)⟩
  have hn : SmallInductiveDimLe n T := (small_iff n T).2 (D_iff.2 fun t _ ↦ hle t)
  refine ⟨T, inferInstance, h0, hw, hn, ⟨hn, fun _ ↦ hne, fun m hm h ↦ ?_⟩, ?_, hemb⟩
  · obtain ⟨t⟩ := hne
    exact hnot t ((D_iff.1 ((small_iff m T).1 h) t (mem_univ t)).mono_index (hlt m hm))
  · exact eq_univ_of_forall fun t ↦ ⟨(smallAt_iff n t).2 (hle t), fun m hm h ↦
      hnot t (((smallAt_iff m t).1 h).mono_index (hlt m hm))⟩

/-- TBE-OP-4713: there is a universal space for the `T₀`-spaces of weight at most `τ` and of small
inductive dimension at most `n` whose dimensional kernel is the whole space. -/
theorem op4713 : MegaritisUniversalT0WeightTauIndLeNFullKernel := fun n _ hτ ↦ by
  obtain ⟨T, _, h1, h2, h3, h4, h5, h6⟩ := exists_full n hτ
  exact ⟨T, inferInstance, h1, h2, h3, ⟨n, le_rfl, h4, h5⟩, fun X _ hX hw hd _ ↦ h6 X hX hw hd⟩

/-- TBE-OP-4747: there is a universal space for the `T₀`-spaces of weight at most `τ` and of small
inductive dimension at most `n` whose dimensional kernel is dense. -/
theorem op4747 : MegaritisUniversalT0WeightTauIndLeNDenseKernel := fun n _ hτ ↦ by
  obtain ⟨T, _, h1, h2, h3, h4, h5, h6⟩ := exists_full n hτ
  exact ⟨T, inferInstance, h1, h2, h3, ⟨n, le_rfl, h4, h5 ▸ dense_univ⟩,
    fun X _ hX hw hd _ ↦ h6 X hX hw hd⟩

/-! ### Limit ordinals -/

theorem one_add_lt {α β : Ordinal.{0}} (hα : ∀ β < α, β + 1 < α) (h : β < α) : 1 + β < α := by
  rcases lt_or_ge β Ordinal.omega0 with hβ | hβ
  · obtain ⟨m, rfl⟩ := Ordinal.lt_omega0.1 hβ
    have := hα _ h
    rwa [← Nat.cast_one, ← Nat.cast_add, add_comm, Nat.cast_add, Nat.cast_one]
  · rwa [Ordinal.one_add_of_omega0_le hβ]

/-- TBE-OP-4714: for a limit ordinal `α < τ⁺` there is a universal space for the `T₀`-spaces of
weight at most `τ`, of small inductive dimension `α` and with empty dimensional kernel. -/
theorem op4714 : MegaritisUniversalT0WeightTauLimitIndEmptyKernel := by
  intro α τ h0 hα hτ hατ
  have hc : α.card ≤ τ := by
    rwa [Cardinal.lt_ord, Order.lt_succ_iff] at hατ
  obtain ⟨T, _, hT0, hw, h1, h2⟩ := exists_class hτ α hc
    (fun X _ ↦ ∀ x : X, ∃ β < α, At β x univ)
    fun X Y _ _ e h y ↦ by
      obtain ⟨β, hβ, h⟩ := h (e.symm y)
      exact ⟨β, hβ, At.of_isInducing e.symm.isInducing (subset_univ _) h⟩
  have hT : ∀ t : T, ∃ β < α, At β t univ := fun t ↦ by
    obtain ⟨X, _, e, x, hP, he, rfl, hT⟩ := h2 t
    obtain ⟨β, hβ, h⟩ := hP x
    exact ⟨β, hβ, hT β hβ.le h⟩
  have hω : Ordinal.omega0 ≤ α := by
    by_contra! h
    obtain ⟨m, rfl⟩ := Ordinal.lt_omega0.1 h
    cases m with
    | zero => simp at h0
    | succ m =>
      have := hα m (by exact_mod_cast m.lt_succ_self)
      exact absurd this (by exact_mod_cast lt_irrefl (m + 1))
  have hDT : D α (univ : Set T) := D_iff.2 fun t _ ↦ by
    obtain ⟨β, hβ, h⟩ := hT t
    exact h.mono_index hβ.le
  refine ⟨T, inferInstance, hT0, hw, ⟨transfinite_iff.2 (hDT.mono_index ?_),
    fun h ↦ (h0.ne' h).elim, fun β hβ h ↦ ?_⟩, ?_, fun X _ hX hXw hXd hXk ↦ h1 X hX hXw fun x ↦ ?_⟩
  · rw [Ordinal.one_add_of_omega0_le hω]
  · let _ : TopologicalSpace α.ToType := Topology.upperSet _
    have : Topology.IsUpperSet α.ToType := ⟨rfl⟩
    have ht : Ordinal.type (α := α.ToType) (· < ·) = α := Ordinal.type_toType α
    obtain ⟨e, he⟩ := h1 α.ToType AlexandroffDim.t0Space
      (AlexandroffDim.topWeight_le (by rwa [Cardinal.mk_toType]))
      fun x ↦ ⟨_, hα _ ((Ordinal.typein_lt_type (α := α.ToType) (· < ·) x).trans_eq ht),
        at_univ (r := Ordinal.typein (α := α.ToType) (· < ·))
          (fun a b hab ↦ (Ordinal.typein_lt_typein (α := α.ToType) (· < ·)).2 hab) x⟩
    have := type_le (D.of_isInducing he.isInducing _ (subset_univ _) (transfinite_iff.1 h))
    rw [ht] at this
    exact (one_add_lt hα hβ).not_ge this
  · refine eq_empty_of_forall_notMem fun t ht ↦ ?_
    obtain ⟨β, hβ, h⟩ := hT t
    exact ht.2 β hβ (transfiniteAt_iff.2 (h.mono_index le_add_self))
  · by_contra! hx
    refine (hXk ▸ (⟨transfiniteAt_iff.2 (D_iff.1 (transfinite_iff.1 hXd.1) x (mem_univ x)),
      fun β hβ h ↦ hx _ (one_add_lt hα hβ) (transfiniteAt_iff.1 h)⟩ :
        x ∈ dimKernelTransfinite α X) : x ∈ (∅ : Set X))

end TopologyByExample.OpenProblems.Resolved.UniversalKernel
