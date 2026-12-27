/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Promises to an ultrafilter

A set of stems is given together with an extension relation in which every extension adds
finitely many natural numbers. A promise names a relation between stems and pairs of natural
numbers and a function of a fixed family. A set of natural numbers keeps the promise if above
every stem, by adding only its elements, one finds pairs in the relation below the function, with
first coordinate as large as we like. A set of promises is consistent if in every partition of ω
into finitely many pieces of the model one piece is unbounded and keeps all the promises. A
consistent set of promises is kept by all the sets of some ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- No single relation of the model eventually escapes all the sections of `B`. -/
def Unbounded (N : Set ZFSet.{u}) (O B : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, (∀ n ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega, ZFSet.pair n v ∈ D) →
    ∃ ξ ∈ O, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ⊆ n ∧ ∃ v ∈ ZFSet.omega,
      ZFSet.pair n v ∈ D ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B

/-- A countable set `S` of stems with extension relation `L`, where `E` lists the natural numbers
added by an extension, and with root `r`. -/
structure Stems (N : Set ZFSet.{u}) (S L E r : ZFSet.{u}) : Prop where
  /-- The set of stems belongs to the model. -/
  mem : S ∈ N
  /-- The extension relation belongs to the model. -/
  rel : L ∈ N
  /-- The list of added numbers belongs to the model. -/
  new : E ∈ N
  /-- The root is a stem. -/
  root : r ∈ S
  /-- There are countably many stems. -/
  countable : IsCountableIn N S
  /-- An extension adds finitely many numbers. -/
  finite : ∀ s ∈ S, ∀ t ∈ S, ZFSet.pair s t ∈ L → ∃ b ∈ ZFSet.omega,
    ∀ k ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair t k) ∈ E → k ∈ b
  /-- Any single number can be added. -/
  add : ∀ s ∈ S, ∀ k ∈ ZFSet.omega, ∃ t ∈ S, ZFSet.pair s t ∈ L ∧
    (∀ j ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair t j) ∈ E → j = k) ∧
    ZFSet.pair r (ZFSet.pair t k) ∈ E

/-- The stem `t` extends `s` by elements of `A`. -/
def Reach (L E s t A : ZFSet.{u}) : Prop :=
  ZFSet.pair s t ∈ L ∧ ∀ k ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair t k) ∈ E → k ∈ A

/-- The set `A` keeps the promise `(α, ξ)` at the stem `s` beyond `m`. -/
def Keeps (S L E B C α ξ s m A : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, m ⊆ n ∧ ∃ t ∈ S, Reach L E s t A ∧ ∃ v ∈ ZFSet.omega,
    ZFSet.pair α (ZFSet.pair t (ZFSet.pair n v)) ∈ C ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B

/-- The set `A` is bounded or breaks a promise in `F`. -/
def Fails (O S L E B C F A : ZFSet.{u}) : Prop :=
  (∃ m ∈ ZFSet.omega, ∀ k ∈ A, k ∈ m) ∨ ∃ α ∈ O, ∃ ξ ∈ O, ZFSet.pair α ξ ∈ F ∧
    ∃ s ∈ S, ∃ m ∈ ZFSet.omega, ¬ Keeps S L E B C α ξ s m A

/-- Every partition of ω into finitely many pieces in the model has a piece that does not fail. -/
def Consistent (N : Set ZFSet.{u}) (O S L E B C F : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∀ h ∈ N, ZFSet.IsFunc ZFSet.omega k h → ∃ j ∈ k, ∃ A ∈ N,
    A ⊆ ZFSet.omega ∧ (∀ x ∈ ZFSet.omega, x ∈ A ↔ ZFSet.pair x j ∈ h) ∧ ¬ Fails O S L E B C F A

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O S L E r B C F F' A A' α ξ s m t : ZFSet.{u}}

/-- Enlarging the set `A` keeps the relation `Reach`. -/
theorem Reach.mono (h : Reach L E s t A) (hA : A ⊆ A') : Reach L E s t A' :=
  ⟨h.1, fun k hk he ↦ hA (h.2 k hk he)⟩

/-- Enlarging the set `A` keeps the property `Keeps`. -/
theorem Keeps.mono (h : Keeps S L E B C α ξ s m A) (hA : A ⊆ A') :
    Keeps S L E B C α ξ s m A' := by
  obtain ⟨n, hn, hm, t, ht, hr, h⟩ := h
  exact ⟨n, hn, hm, t, ht, hr.mono hA, h⟩

/-- The property `Fails` passes to smaller sets `A`. -/
theorem Fails.anti (h : Fails O S L E B C F A) (hA : A' ⊆ A) : Fails O S L E B C F A' := by
  obtain ⟨m, hm, h⟩ | ⟨α, hα, ξ, hξ, hF, s, hs, m, hm, h⟩ := h
  · exact .inl ⟨m, hm, fun k hk ↦ h k (hA hk)⟩
  · exact .inr ⟨α, hα, ξ, hξ, hF, s, hs, m, hm, fun hk ↦ h (hk.mono hA)⟩

/-- The property `Fails` passes to larger sets `F`. -/
theorem Fails.mono (h : Fails O S L E B C F A) (hF : F ⊆ F') : Fails O S L E B C F' A :=
  h.imp_right fun ⟨α, hα, ξ, hξ, h, hs⟩ ↦ ⟨α, hα, ξ, hξ, hF h, hs⟩

/-- A finite number of bounds has a common bound. -/
theorem exists_common_bound {P : ℕ → ℕ → Prop} (hP : ∀ i b c, b ≤ c → P i b → P i c) (n : ℕ)
    (h : ∀ i < n, ∃ b, P i b) : ∃ b, ∀ i < n, P i b := by
  choose! f hf using h
  exact ⟨(Finset.range n).sup f, fun i hi ↦ hP i _ _
    (Finset.le_sup (f := f) (Finset.mem_range.mpr hi)) (hf i hi)⟩

/-- The fibre of a relation of the model belongs to the model. -/
theorem fibre_mem {h j : ZFSet.{u}} (hh : h ∈ N) (hj : j ∈ N) :
    ZFSet.sep (fun x ↦ ZFSet.pair x j ∈ h) ZFSet.omega ∈ N := by
  refine sep_mem' omega_mem ?_
  zfdef

/-- Finitely many failing sets have a partition of their union in the model. -/
private theorem exists_partition (T : Finset ZFSet.{u})
    (hT : ∀ A ∈ T, A ∈ N ∧ A ⊆ ZFSet.omega ∧ Fails O S L E B C F A) :
    ∃ k : ℕ, ∃ X ∈ N, X ⊆ ZFSet.omega ∧ (∀ x, x ∈ X ↔ ∃ A ∈ T, x ∈ A) ∧
      ∃ h ∈ N, ZFSet.IsFunc X (zfNat k) h ∧
        ∀ j ∈ zfNat k, ∀ A, (∀ x ∈ A, ZFSet.pair x j ∈ h) → Fails O S L E B C F A := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    refine ⟨0, ∅, empty_mem N, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, by simp, ∅,
      empty_mem N, ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | insert A T _ ih =>
    obtain ⟨k, X, hX, hXω, hXT, h, hh, hf, hfail⟩ := ih fun A hA ↦
      hT A (Finset.mem_insert_of_mem hA)
    obtain ⟨hA, hAω, hAf⟩ := hT A (Finset.mem_insert_self _ _)
    have hk : (zfNat k : ZFSet.{u}) ∈ N := trans omega_mem (zfNat_mem_omega k)
    have hsucc : (zfNat (k + 1) : ZFSet.{u}) = insert (zfNat k) (zfNat k) := rfl
    have hD : ∀ x, x ∈ A \ X ↔ x ∈ A ∧ x ∉ X := fun _ ↦ ZFSet.mem_sdiff
    refine ⟨k + 1, A ∪ X, union_mem hA hX, ?_, ?_, h ∪ ZFSet.prod (A \ X) {zfNat k},
      union_mem hh (prod_mem (sdiff_mem hA hX) (singleton_mem hk)), ⟨?_, ?_⟩, ?_⟩
    · intro x hx
      exact (ZFSet.mem_union.mp hx).elim (fun h ↦ hAω h) (fun h ↦ hXω h)
    · intro x
      rw [ZFSet.mem_union, hXT]
      simp
    · intro p hp
      rcases ZFSet.mem_union.mp hp with hp | hp
      · obtain ⟨x, hx, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (.inr hx),
          hsucc ▸ ZFSet.mem_insert_of_mem _ hj⟩
      · obtain ⟨x, hx, j, hj, rfl⟩ := ZFSet.mem_prod.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (.inl ((hD x).mp hx).1),
          hsucc ▸ ZFSet.mem_insert_iff.mpr (.inl (ZFSet.mem_singleton.mp hj))⟩
    · intro x hx
      by_cases hxX : x ∈ X
      · obtain ⟨j, hj, hu⟩ := hf.2 x hxX
        refine ⟨j, ZFSet.mem_union.mpr (.inl hj), fun i hi ↦ ?_⟩
        rcases ZFSet.mem_union.mp hi with hi | hi
        · exact hu i hi
        · exact (((hD x).mp (ZFSet.pair_mem_prod.mp hi).1).2 hxX).elim
      · have hxA := (ZFSet.mem_union.mp hx).resolve_right hxX
        refine ⟨zfNat k, ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
          ⟨(hD x).mpr ⟨hxA, hxX⟩, ZFSet.mem_singleton.mpr rfl⟩)), fun i hi ↦ ?_⟩
        rcases ZFSet.mem_union.mp hi with hi | hi
        · exact (hxX (ZFSet.pair_mem_prod.mp (hf.1 hi)).1).elim
        · exact ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hi).2
    · intro j hj Y hY
      rcases ZFSet.mem_insert_iff.mp (hsucc ▸ hj) with rfl | hj
      · refine hAf.anti fun x hx ↦ ?_
        rcases ZFSet.mem_union.mp (hY x hx) with hi | hi
        · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hf.1 hi)).2).elim
        · exact ((hD x).mp (ZFSet.pair_mem_prod.mp hi).1).1
      · refine hfail j hj Y fun x hx ↦ (ZFSet.mem_union.mp (hY x hx)).resolve_right fun hi ↦ ?_
        rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hi).2] at hj
        exact ZFSet.mem_irrefl _ hj

/-- A consistent set of promises is kept by the sets of an ultrafilter. -/
theorem Consistent.exists_ultrafilter (h : Consistent N O S L E B C F) :
    ∃ W : Ultrafilter ZFSet.{u}, {x | x ∈ ZFSet.omega} ∈ W ∧
      ∀ A ∈ N, A ⊆ ZFSet.omega → {x | x ∈ A} ∈ W → ¬ Fails O S L E B C F A := by
  classical
  let 𝒮 : Set (Set ZFSet.{u}) := {X | ∃ A ∈ N, A ⊆ ZFSet.omega ∧ Fails O S L E B C F A ∧
    X = {x | x ∈ ZFSet.omega ∧ x ∉ A}}
  have h0 : Fails O S L E B C F ∅ :=
    .inl ⟨∅, ZFSet.omega_zero, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hne : (Filter.generate 𝒮).NeBot := by
    refine Filter.generate_neBot_iff.mpr fun t ht hfin ↦ ?_
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hch : ∀ X ∈ t, ∃ A ∈ N, A ⊆ ZFSet.omega ∧ Fails O S L E B C F A ∧
      X = {x | x ∈ ZFSet.omega ∧ x ∉ A} := fun X hX ↦ ht hX
    choose! a haN haω haf haX using hch
    obtain ⟨k, X, hX, hXω, hXT, g, hg, hgf, hfail⟩ := exists_partition (N := N)
      (O := O) (S := S) (L := L) (E := E) (B := B) (C := C) (F := F)
      (insert ∅ (hfin.toFinset.image a)) (by
        intro A hA
        rcases Finset.mem_insert.mp hA with rfl | hA
        · exact ⟨empty_mem N, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, h0⟩
        obtain ⟨X, hX, rfl⟩ := Finset.mem_image.mp hA
        have hX := hfin.mem_toFinset.mp hX
        exact ⟨haN X hX, haω X hX, haf X hX⟩)
    have hXe : X = ZFSet.omega := by
      ext x
      refine ⟨fun h ↦ hXω h, fun hx ↦ ?_⟩
      by_contra hn
      have : x ∈ ⋂₀ t := fun Y hY ↦ by
        rw [haX Y hY]
        refine ⟨hx, fun hxa ↦ hn ((hXT x).mpr ⟨a Y, ?_, hxa⟩)⟩
        exact Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (hfin.mem_toFinset.mpr hY))
      exact (hemp ▸ this : x ∈ (∅ : Set ZFSet.{u}))
    subst hXe
    obtain ⟨j, hj, A, _, hAω, hA, hn⟩ := h _ (zfNat_mem_omega k) g hg hgf
    exact hn (hfail j hj A fun x hx ↦ (hA x (hAω hx)).mp hx)
  let W := Ultrafilter.of (Filter.generate 𝒮)
  have hW : ∀ X ∈ 𝒮, X ∈ W := fun X hX ↦
    Ultrafilter.of_le (Filter.generate 𝒮) (Filter.mem_generate_of_mem hX)
  refine ⟨W, W.toFilter.mem_of_superset (hW _ ⟨∅, empty_mem N,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, h0, rfl⟩) fun _ h ↦ h.1, fun A hA hAω hAW hf ↦ ?_⟩
  have := W.toFilter.inter_mem hAW (hW _ ⟨A, hA, hAω, hf, rfl⟩)
  refine W.empty_notMem (W.toFilter.mem_of_superset this fun x hx ↦ hx.2.2 hx.1)

end TopologyByExample.Forcing.CanjarIteration
