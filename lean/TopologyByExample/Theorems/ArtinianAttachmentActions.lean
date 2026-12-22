/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentSeparation
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.ArtinianActions
import Mathlib.Tactic.TypeStar

/-!
# Actions on attached chains

Once the old subspace is invariant, a homeomorphism of the attachment is
determined by its restriction to that subspace. Incomparable marks tell
the chains apart, and an automorphism of a chain is trivial. Any symmetry
of the old space permuting the marks extends over the chains.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ChainAttachment

variable {X ι : Type*} {a : ι → X} {n : ℕ} {m : Fin (n + 1)} [TopologicalSpace X]

/-- The old subspace is preserved by all symmetries. -/
abbrev PreservesOld (a : ι → X) {n : ℕ} (m : Fin (n + 1)) : Prop :=
  ∀ e : ChainAttachment a m ≃ₜ ChainAttachment a m, ∀ x, ∃ y, e (old x) = old y

/-- If the original space has no closed points and the chains extend past
the marks, the old points are precisely those without a closed specialisation. -/
theorem preserves_of_no_closed (hm : m < ⊤) (h : ¬HasClosedPoint X) :
    PreservesOld a m := by
  intro e x
  cases he : e (old x) with
  | old y => exact ⟨y, rfl⟩
  | arm i j =>
    have hs : e (old x) ⤳ arm i ⊤ := he.symm ▸ arm_spec.mpr ⟨rfl, le_top⟩
    have ht : old x ⤳ e.symm (arm i ⊤) := by simpa using hs.map e.symm.continuous
    have hc : IsClosed {e.symm (arm i ⊤)} := by
      simpa using e.symm.isClosedMap _ (arm_isClosed.mpr ⟨rfl, hm⟩ :
        IsClosed ({arm i ⊤} : Set (ChainAttachment a m)))
    cases hy : e.symm (arm i ⊤) with
    | old y => rw [hy] at hc; exact (h ⟨y, old_isClosed.mp hc⟩).elim
    | arm k l => rw [hy] at ht; exact (no_spec _ _ _ ht).elim

/-- For single predecessors below closed marks, the old space is invariant
if each isolated old point specialises to a different nonclosed point. -/
theorem preserves_of_closed (hc : ∀ i, IsClosed ({a i} : Set X))
    (h : ∀ x : X, IsOpen {x} → ∃ y, x ⤳ y ∧ x ≠ y ∧ ¬IsClosed {y}) :
    PreservesOld a (0 : Fin 1) := by
  intro e x
  cases he : e (old x) with
  | old y => exact ⟨y, rfl⟩
  | arm i j =>
    have hi : IsOpen ({x} : Set X) := by
      have he' : old ⁻¹' (e ⁻¹' range (arm i)) = {x} := by
        ext y
        constructor
        · rintro ⟨k, hk⟩
          have hkj : k = j := by omega
          exact old.inj (e.injective (hk.symm.trans ((congrArg _ hkj).trans he.symm)))
        rintro rfl
        exact ⟨j, he.symm⟩
      rw [← he']
      exact ((open_arm i).preimage e.continuous).preimage old_closed.continuous
    obtain ⟨y, hs, hn, ht⟩ := h x hi
    have hy := (old_spec.mpr hs).map e.continuous
    rw [he] at hy
    cases hz : e (old y) with
    | old z =>
      rw [hz] at hy
      have heq : z = a i := (across.mp hy).2.mem_closed (hc i) (mem_singleton _)
      have ho : IsClosed {e (old y)} := hz.symm ▸ old_isClosed.mpr (heq.symm ▸ hc i)
      refine (ht ((old_isClosed (a := a) (m := (0 : Fin 1))).mp ?_)).elim
      have he' : e ⁻¹' {e (old y)} = {old y} := by ext; simp
      rw [← he']
      exact ho.preimage e.continuous
    | arm k l =>
      rw [hz] at hy
      obtain ⟨rfl, _⟩ := arm_spec.mp hy
      have hj : j = l := by omega
      exact (hn (old.inj (e.injective (he.trans ((congrArg _ hj).trans hz.symm))))).elim

private theorem restrict (h : PreservesOld a m) (e : ChainAttachment a m ≃ₜ ChainAttachment a m) :
    ∃ f : X ≃ₜ X, ∀ x, e (old x) = old (f x) := by
  choose g hg using h
  have hg' (d : ChainAttachment a m ≃ₜ ChainAttachment a m) : Continuous (g d) := by
    rw [(old_closed (a := a) (m := m)).isEmbedding.continuous_iff,
      show old ∘ g d = d ∘ old from funext fun x ↦ (hg d x).symm]
    exact d.continuous.comp old_closed.continuous
  exact ⟨{
    toFun := g e
    invFun := g e.symm
    left_inv := fun x ↦ old.inj (by rw [← hg, ← hg, e.symm_apply_apply])
    right_inv := fun x ↦ old.inj (by rw [← hg, ← hg, e.apply_symm_apply])
    continuous_toFun := hg' _
    continuous_invFun := hg' _ }, hg _⟩

/-- Independent relabelling of the old points and the attached chains. -/
@[expose] def relabel (f : X ≃ₜ X) (s : Equiv.Perm ι) : ChainAttachment a m → ChainAttachment a m
  | old x => old (f x)
  | arm i j => arm (s i) j

private theorem continuous_relabel (f : X ≃ₜ X) (s : Equiv.Perm ι) (hs : ∀ i, f (a i) = a (s i)) :
    Continuous (relabel (a := a) (m := m) f s) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu.1.preimage f.continuous,
    fun i _ _ hj ht ↦ hu.2.1 (s i) _ _ hj ht, fun i ht ↦ hu.2.2 (s i) ?_⟩
  rw [← hs]
  exact ht

private def action (f : X ≃ₜ X) (s : Equiv.Perm ι) (hs : ∀ i, f (a i) = a (s i)) :
    ChainAttachment a m ≃ₜ ChainAttachment a m where
  toFun := relabel f s
  invFun := relabel f.symm s.symm
  left_inv := by rintro (x | ⟨i, j⟩) <;> simp [relabel]
  right_inv := by rintro (x | ⟨i, j⟩) <;> simp [relabel]
  continuous_toFun := continuous_relabel _ _ hs
  continuous_invFun := continuous_relabel _ _ fun i ↦ by rw [← Equiv.apply_symm_apply s i, ← hs,
    Homeomorph.symm_apply_apply, Equiv.symm_apply_apply]

variable [Finite ι] [ArtinianSpace X] [T0Space X]

private theorem compare (e f : ChainAttachment a m ≃ₜ ChainAttachment a m) (z : ChainAttachment a m)
    (h : e z ⤳ f z) : e z = f z := by
  have h' := ArtinianSpace.reverse_specializes (f.symm.trans e) (f z) (by simpa using h)
  exact (h.antisymm (by simpa using h')).eq

private theorem unique (h : PreservesOld a m) (ha : ∀ i j, a i ⤳ a j → i = j)
    (e f : ChainAttachment a m ≃ₜ ChainAttachment a m) (he : ∀ x, e (old x) = f (old x))
    (s : Equiv.Perm ι) (hf : ∀ i, f (old (a i)) = old (a (s i))) :
    e = f := by
  have aux (d : ChainAttachment a m ≃ₜ ChainAttachment a m)
      (hd : ∀ i, d (old (a i)) = old (a (s i))) (i : ι) (j : Fin (n + 1)) :
      ∃ k, d (arm i j) = arm (s i) k := by
    have arm_image (k) : ∃ t l, d (arm i k) = arm t l := by
      cases ht : d (arm i k) with
      | arm t l => exact ⟨t, l, rfl⟩
      | old x =>
        obtain ⟨y, hy⟩ := h d.symm x
        rw [← ht, d.symm_apply_apply] at hy
        contradiction
    obtain ⟨t, l, ht⟩ := arm_image 0
    have hb := (below i (Fin.zero_le m)).map d.continuous
    rw [ht, hd] at hb
    have heq := ha _ _ (across.mp hb).2
    obtain ⟨u, k, hu⟩ := arm_image j
    have hp := (arm_spec.mpr (show i = i ∧ 0 ≤ j from ⟨rfl, Fin.zero_le _⟩)).map d.continuous
    rw [ht, hu] at hp
    exact ⟨k, hu.trans (congrArg (fun v ↦ arm v k) ((arm_spec.mp hp).1.symm.trans heq))⟩
  refine Homeomorph.ext ?_
  rintro (x | ⟨i, j⟩)
  · exact he x
  obtain ⟨k, hk⟩ := aux e (fun t ↦ (he _).trans (hf t)) i j
  obtain ⟨l, hl⟩ := aux f hf i j
  rcases le_total k l with hkl | hlk
  · exact compare e f _ (by rw [hk, hl]; exact arm_spec.mpr ⟨rfl, hkl⟩)
  exact (compare f e _ (by rw [hk, hl]; exact arm_spec.mpr ⟨rfl, hlk⟩)).symm

/-- If the old subspace is invariant, the group is unchanged. Its action
on each copy of the marked points is the original action on the marks. -/
theorem actions (h : PreservesOld a m) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i)) :
    ∃ F : (X ≃ₜ X) ≃* (ChainAttachment a m ≃ₜ ChainAttachment a m),
      (∀ f x, F f (old x) = old (f x)) ∧ ∀ f i j, F f (arm i j) = arm i j ↔ f (a i) = a i := by
  choose s hs using hp
  have hinj : Function.Injective a := fun i j he ↦ ha i j (he ▸ specializes_rfl)
  let F (f) := action (m := m) f (s f) (hs f)
  have hmark (f) (i) : F f (old (a i)) = old (a (s f i)) := congrArg old (hs f i)
  have hu (f : X ≃ₜ X) (e : ChainAttachment a m ≃ₜ ChainAttachment a m)
      (he : ∀ x, e (old x) = old (f x)) : e = F f := unique h ha e (F f) he (s f) (hmark f)
  let G : (X ≃ₜ X) →* (ChainAttachment a m ≃ₜ ChainAttachment a m) :=
    { toFun := F
      map_one' := (hu _ 1 fun _ ↦ rfl).symm
      map_mul' f g := (hu _ (F f * F g) fun _ ↦ rfl).symm }
  have hin : Function.Injective G := fun f g he ↦ Homeomorph.ext fun x ↦
    old.inj (congrArg (fun e : ChainAttachment a m ≃ₜ ChainAttachment a m ↦ e (old x)) he)
  have hsur : Function.Surjective G := by
    intro e
    obtain ⟨f, hf⟩ := restrict h e
    exact ⟨f, (hu f e hf).symm⟩
  refine ⟨MulEquiv.ofBijective G ⟨hin, hsur⟩, fun _ _ ↦ rfl, fun f i j ↦ ?_⟩
  change arm (s f i) j = (arm i j : ChainAttachment a m) ↔ f (a i) = a i
  rw [hs, arm.injEq, hinj.eq_iff]
  simp

/-- Nontriviality of each point stabiliser. -/
abbrev Stabilizers (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ z, ∃ e : Z ≃ₜ Z, e z = z ∧ e ≠ Homeomorph.refl Z

/-- Homeomorphism fixed points and nontrivial point stabilisers are unchanged. -/
theorem action_signs (h : PreservesOld a m) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i)) :
    (HomeomorphismFixedPointProperty (ChainAttachment a m) ↔ HomeomorphismFixedPointProperty X) ∧
    (Stabilizers (ChainAttachment a m) ↔ Stabilizers X) := by
  obtain ⟨F, ho, ht⟩ := actions h ha hp
  have hf (f : X ≃ₜ X) (x : X) : F f (old x) = old x ↔ f x = x := by
    rw [ho, old.injEq]
  have hn (f : X ≃ₜ X) : F f ≠ Homeomorph.refl _ ↔ f ≠ Homeomorph.refl _ := by
    change F f ≠ 1 ↔ f ≠ 1
    rw [← F.map_one, F.injective.ne_iff]
  refine ⟨⟨fun hc ↦ ⟨fun f ↦ ?_⟩, fun hc ↦ ⟨fun e ↦ ?_⟩⟩, ?_, ?_⟩
  · obtain ⟨(x | ⟨i, j⟩), hz⟩ := hc.out (F f)
    · exact ⟨x, (hf _ _).mp hz⟩
    exact ⟨a i, (ht _ _ _).mp hz⟩
  · obtain ⟨f, rfl⟩ := F.surjective e
    obtain ⟨x, hx⟩ := hc.out f
    exact ⟨old x, (hf _ _).mpr hx⟩
  · intro hc x
    obtain ⟨e, he, he'⟩ := hc (old x)
    obtain ⟨f, rfl⟩ := F.surjective e
    exact ⟨f, (hf _ _).mp he, (hn f).mp he'⟩
  rintro hc (x | ⟨i, j⟩)
  · obtain ⟨f, hfixed, hne⟩ := hc x
    exact ⟨F f, (hf _ _).mpr hfixed, (hn _).mpr hne⟩
  obtain ⟨f, hfixed, hne⟩ := hc (a i)
  exact ⟨F f, (ht _ _ _).mpr hfixed, (hn _).mpr hne⟩

end TopologyByExample.ChainAttachment
