/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CuratedPruningPass3Spaces
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A rigid space containing `βℕ` that is not a `d`-space

Let `Up` be `ℕ` whose open sets are the upper sets, and take the sum `RigidBetaNat ⊕ Up` with the
library's rigid space `RigidBetaNat` containing `βℕ`.

* `Up` is rigid: its specialisation order is the order of `ℕ`, which has no nontrivial
  automorphism.
* The points of `Up` are characterised topologically: they have no finite open neighbourhood, and
  some other point without a finite open neighbourhood lies in each of their open neighbourhoods.
  Points of `RigidBetaNat` either have finite open neighbourhoods or are free ultrafilters, which
  are separated from all other free ultrafilters by open sets. So a homeomorphism of the sum
  preserves both summands, and is the identity on each.
* The directed set `Up` has no upper bound in the specialisation order, so the sum is not a
  `d`-space.

The declarations are in the namespace `TopologyByExample.UpperNatRigidSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UpperNatRigidSum

/-- `ℕ`, to be given the topology of upper sets. -/
def Up : Type := ℕ

/-- The identity from `ℕ`. -/
def up : ℕ → Up := id

/-- The identity to `ℕ`. -/
def down : Up → ℕ := id

instance : TopologicalSpace Up where
  IsOpen U := IsUpperSet (up ⁻¹' U)
  isOpen_univ := isUpperSet_univ
  isOpen_inter _ _ hs ht := hs.inter ht
  isOpen_sUnion _ h := by
    rw [preimage_sUnion]
    exact isUpperSet_iUnion₂ fun U hU ↦ h U hU

theorem isOpen_Up {U : Set Up} : IsOpen U ↔ IsUpperSet (up ⁻¹' U) := Iff.rfl

theorem specializes_iff {m n : ℕ} : up m ⤳ up n ↔ n ≤ m := by
  rw [specializes_iff_forall_open]
  refine ⟨fun h ↦ h {x | n ≤ down x} (fun a b hab ha ↦ le_trans ha hab) (le_refl n), ?_⟩
  intro hnm U hU hn
  exact hU hnm hn

theorem rigidSpace_Up : RigidSpace Up := by
  refine ⟨fun φ ↦ ?_⟩
  have hmono : ∀ ψ : Up ≃ₜ Up, StrictMono fun n ↦ down (ψ (up n)) := by
    intro ψ
    refine Monotone.strictMono_of_injective (fun m n hmn ↦ ?_) fun m n h ↦ ψ.injective h
    have : up n ⤳ up m := specializes_iff.2 hmn
    exact specializes_iff.1 (this.map ψ.continuous)
  ext x
  change down (φ x) = down x
  have h1 : down x ≤ down (φ (up (down x))) := (hmono φ).id_le (down x)
  have h2 : down x ≤ down (φ.symm (up (down x))) := (hmono φ.symm).id_le (down x)
  have h3 := (hmono φ).monotone h2
  have h4 : down (φ (up (down (φ.symm (up (down x)))))) = down x := by
    change down (φ (φ.symm x)) = down x
    rw [φ.apply_symm_apply]
  exact le_antisymm (h4 ▸ h3) h1

section Invariants

variable {X : Type*} [TopologicalSpace X]

/-- The point has a finite open neighbourhood. -/
def P1 (x : X) : Prop := ∃ U, IsOpen U ∧ x ∈ U ∧ U.Finite

/-- Some other point without a finite open neighbourhood lies in every open neighbourhood. -/
def P2 (x : X) : Prop := ∃ y, y ≠ x ∧ ¬P1 y ∧ ∀ U, IsOpen U → x ∈ U → y ∈ U

/-- The combined invariant singling out the points of `Up` in the sum. -/
def T (x : X) : Prop := ¬P1 x ∧ P2 x

theorem P1_map (h : X ≃ₜ X) {x : X} (hx : P1 x) : P1 (h x) :=
  let ⟨U, hU, hxU, hUf⟩ := hx
  ⟨h '' U, h.isOpenMap U hU, mem_image_of_mem h hxU, hUf.image h⟩

theorem P1_iff (h : X ≃ₜ X) (x : X) : P1 (h x) ↔ P1 x :=
  ⟨fun H ↦ by simpa using P1_map h.symm H, P1_map h⟩

theorem T_map (h : X ≃ₜ X) {x : X} (hx : T x) : T (h x) := by
  obtain ⟨hx1, y, hyx, hy, hyU⟩ := hx
  exact ⟨(P1_iff h x).not.2 hx1, h y, h.injective.ne hyx, (P1_iff h y).not.2 hy,
    fun U hU hxU ↦ hyU (h ⁻¹' U) (hU.preimage h.continuous) hxU⟩

theorem T_iff (h : X ≃ₜ X) (x : X) : T (h x) ↔ T x :=
  ⟨fun H ↦ by simpa using T_map h.symm H, T_map h⟩

end Invariants

/-- The sum of the rigid space containing `βℕ` with `Up`. -/
abbrev S : Type := RigidBetaNat ⊕ Up

open Sum

theorem not_P1_inr (n : Up) : ¬P1 (inr n : S) := by
  rintro ⟨U, hU, hnU, hUf⟩
  have hV : IsUpperSet (up ⁻¹' (inr ⁻¹' U : Set Up)) := isOpen_Up.1 (hU.preimage continuous_inr)
  have hfin : (inr ⁻¹' U : Set Up).Finite := hUf.preimage inr_injective.injOn
  refine ((Set.Ici_infinite (down n)).image (f := up) (fun _ _ _ _ h ↦ h)) (hfin.subset ?_)
  rintro _ ⟨k, hk, rfl⟩
  exact hV hk hnU

theorem T_inr (n : Up) : T (inr n : S) := by
  refine ⟨not_P1_inr n, inr (up (down n + 1)), fun h ↦ ?_, not_P1_inr _, fun U hU hnU ↦ ?_⟩
  · exact Nat.succ_ne_self (down n) (inr_injective h)
  · exact isOpen_Up.1 (hU.preimage continuous_inr) (Nat.le_succ (down n)) hnU

theorem P1_inl_fib (p : UpperSetSigma ℕ) : P1 (inl (RigidBetaNat.fib p) : S) := by
  obtain ⟨U, hU, hpU, hUf⟩ := (RigidBetaNat.has_finite_open_iff _).2 ⟨p, rfl⟩
  exact ⟨inl '' U, isOpenMap_inl U hU, mem_image_of_mem _ hpU, hUf.image _⟩

theorem not_P2_inl_free (u : {u : Ultrafilter ℕ // ∀ n : ℕ, u ≠ pure n}) :
    ¬P2 (inl (RigidBetaNat.free u) : S) := by
  rintro ⟨y, hyx, hy, hyU⟩
  obtain ⟨b, rfl⟩ : y ∈ range inl := hyU _ isOpen_range_inl (mem_range_self _)
  cases b with
  | fib p => exact hy (P1_inl_fib p)
  | free v =>
    have hvu : v.val ≠ u.val := fun h ↦ hyx (by rw [Subtype.ext h])
    have key : ∀ w, RigidBetaNat.emb w ∈ RigidBetaNat.liftOpen ({v.val}ᶜ) ↔ w ≠ v.val :=
      fun w ↦ by rw [← mem_preimage, RigidBetaNat.emb_preimage_liftOpen]; rfl
    obtain ⟨c, hc, hcv⟩ := hyU (inl '' RigidBetaNat.liftOpen {v.val}ᶜ)
      (isOpenMap_inl _ (RigidBetaNat.isOpen_liftOpen isOpen_compl_singleton))
      ⟨_, by rw [← RigidBetaNat.emb_free u]; exact (key _).2 hvu.symm, rfl⟩
    rw [inl_injective hcv, ← RigidBetaNat.emb_free v, key] at hc
    exact hc rfl

theorem T_iff_mem_range (x : S) : T x ↔ x ∈ range inr := by
  refine ⟨fun hT ↦ ?_, ?_⟩
  · rcases x with (a | n)
    · cases a with
      | fib p => exact absurd (P1_inl_fib p) hT.1
      | free u => exact absurd hT.2 (not_P2_inl_free u)
    · exact ⟨n, rfl⟩
  · rintro ⟨n, rfl⟩
    exact T_inr n

theorem mem_range_inl_iff (x : S) : x ∈ range inl ↔ x ∉ range inr := by
  rcases x with (a | n) <;> simp

theorem rigidSpace_S : RigidSpace S := by
  refine ⟨fun h ↦ ?_⟩
  have hr : ∀ x : S, x ∈ range inr ↔ h x ∈ range inr := fun x ↦ by
    rw [← T_iff_mem_range, ← T_iff_mem_range, T_iff]
  have hl : ∀ x : S, x ∈ range inl ↔ h x ∈ range inl := fun x ↦ by
    rw [mem_range_inl_iff, mem_range_inl_iff, hr]
  let eA := (IsEmbedding.inl (X := RigidBetaNat) (Y := Up)).toHomeomorph
  let eB := (IsEmbedding.inr (X := RigidBetaNat) (Y := Up)).toHomeomorph
  have hA := (inferInstance : RigidSpace RigidBetaNat).out (eA.trans ((h.subtype hl).trans eA.symm))
  have hB := rigidSpace_Up.out (eB.trans ((h.subtype hr).trans eB.symm))
  ext x
  rcases x with (a | n)
  · have := congrArg Subtype.val (congrArg eA (DFunLike.congr_fun hA a))
    simpa [eA] using this
  · have := congrArg Subtype.val (congrArg eB (DFunLike.congr_fun hB n))
    simpa [eB] using this

theorem specLE_inr {m n : ℕ} : SpecLE (inr (up m) : S) (inr (up n)) ↔ m ≤ n := by
  rw [specLE_iff_specializes, IsEmbedding.inr.isInducing.specializes_iff, specializes_iff]

theorem not_dSpace_S : ¬DSpace S := by
  intro hD
  obtain ⟨s, ⟨hub, -⟩, -⟩ := hD.exists_lub_and_mem_closure (range inr)
    ⟨inr (up 0), mem_range_self _⟩ (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      refine ⟨inr (up (max (down a) (down b))), mem_range_self _, ?_, ?_⟩
      · exact specLE_inr.2 (le_max_left _ _)
      · exact specLE_inr.2 (le_max_right _ _))
  rcases s with (a | m)
  · have h0 : (inr (up 0) : S) ∈ closure {inl a} := hub _ (mem_range_self _)
    have hsub : closure {(inl a : S)} ⊆ range inl :=
      isClosed_range_inl.closure_subset_iff.2 (singleton_subset_iff.2 (mem_range_self a))
    obtain ⟨b, hb⟩ := hsub h0
    exact inl_ne_inr hb
  · have := specLE_inr.1 (hub (inr (up (down m + 1))) (mem_range_self _))
    exact Nat.not_succ_le_self _ this

end TopologyByExample.UpperNatRigidSum
