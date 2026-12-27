/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle016
public import TopologyByExample.Spaces.CubeBeta.Layers.Domains

/-!
# Transitivity on the countable atomless families

Match two families via clopens of Cantor space and extend the resulting
correspondence by the back-and-forth theorem. This also records directly
the invariance of the family of all allowed domains under reindexing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Prescribing a countable correspondence in Parovičenko's argument

Starting with a countable family of clopen pairs with identical finite
patterns, extend in both directions along given enumerations of length ω₁.
The resulting homeomorphism respects every pair prescribed at the start.
-/

section

open Set Function TopologicalSpace

open ClopenPatterns ClopenPatterns.BackAndForth

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
  [T2Space X] [T2Space Y] [Nonempty X] [Nonempty Y]

theorem extend_patterns (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    {A : OmegaOne → Clopens X} {B : OmegaOne → Clopens Y}
    (hA : Surjective A) (hB : Surjective B) (S : State X Y) :
    ∃ e : X ≃ₜ Y, ∀ b c, (b, c) ∈ S.pairs → ∀ x, e x ∈ c ↔ x ∈ b := by
  classical
  have step (a : OmegaOne) (old : Iio a → State X Y) :
      ∃ T : State X Y, Good old → (∀ b, S.pairs ⊆ (old b).pairs) →
        S.pairs ⊆ T.pairs ∧ StepSpec old (A a) (B a) T := by
    by_cases h : Good old ∧ ∀ b, S.pairs ⊆ (old b).pairs
    · rcases isEmpty_or_nonempty (Iio a) with h' | hb
      · obtain ⟨T, ht, hu, hv⟩ := S.exists_extend hSX hGX hSY hGY (A a) (B a)
        exact ⟨T, fun _ _ ↦ ⟨ht, isEmptyElim, hu, hv⟩⟩
      obtain ⟨b⟩ := hb
      obtain ⟨T, ht⟩ := exists_step hSX hGX hSY hGY old h.1 (A a) (B a)
      exact ⟨T, fun _ _ ↦ ⟨(h.2 b).trans (ht.1 b), ht⟩⟩
    exact ⟨S, fun hg hs ↦ (h ⟨hg, hs⟩).elim⟩
  choose f hf using step
  let p : OmegaOne → State X Y :=
    wellFounded_lt.fix fun a old ↦ f a (fun b ↦ old b.val b.property)
  have hp (a : OmegaOne) : S.pairs ⊆ (p a).pairs ∧
      StepSpec (fun b : Iio a ↦ p b.val) (A a) (B a) (p a) := by
    have hw := (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop))
    induction a using hw.induction with
    | h a ih =>
      have he : p a = f a (fun b ↦ p b.val) := by
        conv_lhs => unfold p; rw [WellFounded.fix_eq]
      rw [he]
      exact hf a _ (fun b c hbc ↦ (ih c.val c.property).2.1 ⟨b.val, hbc⟩)
        fun b ↦ (ih b.val b.property).1
  let R := ⋃ a, (p a).pairs
  have hm : Monotone fun a ↦ (p a).pairs := by
    intro a b hab
    rcases hab.eq_or_lt with rfl | h
    · exact subset_rfl
    exact (hp b).2.1 ⟨a, h⟩
  have hr : Corresponds R := Corresponds.iUnion (fun i ↦ (p i).corresponds) hm.directed_le
  have hl : Surjective fun i : R ↦ i.val.1 := by
    intro b
    obtain ⟨a, rfl⟩ := hA b
    obtain ⟨c, hc⟩ := (hp a).2.2.1
    exact ⟨⟨(A a, c), mem_iUnion.mpr ⟨a, hc⟩⟩, rfl⟩
  have hu : Surjective fun i : R ↦ i.val.2 := by
    intro c
    obtain ⟨a, rfl⟩ := hB c
    obtain ⟨b, hb⟩ := (hp a).2.2.2
    exact ⟨⟨(b, B a), mem_iUnion.mpr ⟨a, hb⟩⟩, rfl⟩
  obtain ⟨e, he⟩ := hr.samePatterns.exists_homeomorph_signature hl hu
  refine ⟨e, fun b c hbc x ↦ ?_⟩
  let i : R := ⟨(b, c), mem_iUnion.mpr ⟨⊥, (hp ⊥).1 hbc⟩⟩
  simpa only [signature, decide_eq_decide, i] using congrFun (he x) i

end

section

open Set Function TopologicalSpace Topology

namespace Atomless

open ClopenPatterns

variable {X : Type} [TopologicalSpace X]

/-- Permutation induced on the clopens by a homeomorphism. -/
def perm (e : X ≃ₜ X) : Clopens X ≃ Clopens X where
  toFun := pull e.symm.continuous
  invFun := pull e.continuous
  left_inv b := by ext x; change e.symm (e x) ∈ b ↔ x ∈ b; simp
  right_inv b := by ext x; change e (e.symm x) ∈ b ↔ x ∈ b; simp

theorem mem_perm (e : X ≃ₜ X) (x : X) (b : Clopens X) :
    e x ∈ perm e b ↔ x ∈ b := by
  change e.symm (e x) ∈ b ↔ x ∈ b
  simp

variable [CompactSpace X] {D E : Set (Clopens X)}

theorem Good.image (e : X ≃ₜ X) (hd : Good D) : Good (perm e '' D) := by
  refine ⟨hd.small.image _, ?_, ?_⟩
  · intro F hf b hb
    refine ⟨(perm e).symm b, hd.of_agree ?_, Equiv.apply_symm_apply ..⟩
    intro x y hxy
    apply hb (e x) (e y)
    intro c hc
    obtain ⟨d, hd', rfl⟩ := hf hc
    exact (mem_perm _ _ _).trans ((hxy _ hd').trans (mem_perm _ _ _).symm)
  rintro _ ⟨b, hb, rfl⟩ ⟨x, hx⟩
  obtain ⟨c, hc, y, hy, z, hz, h, h'⟩ := hd.split b hb ⟨e.symm x, hx⟩
  exact ⟨_, mem_image_of_mem _ hc, e y, (mem_perm ..).mpr hy, e z, (mem_perm ..).mpr hz,
    (mem_perm ..).mpr h, mt (mem_perm ..).mp h'⟩

theorem good_image_iff (e : X ≃ₜ X) : Good (perm e '' D) ↔ Good D := by
  refine ⟨fun h ↦ ?_, Good.image e⟩
  have he : perm e.symm = (perm e).symm := rfl
  simpa [he, image_image] using h.image e.symm

omit [CompactSpace X] in
private theorem pull_patterns {q : X → ℕ → Bool} (hc : Continuous q) (hs : Surjective q) :
    SamePatterns (pull hc) id := by
  classical
  have he (s : Finset (Clopens (ℕ → Bool) × Bool)) (x : X) :
      x ∈ cell (pull hc) s ↔ q x ∈ cell id s := by
    simp only [mem_cell_iff, signature, pull, Clopens.mem_mk, mem_preimage, id, SetLike.mem_coe]
  intro s
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨_, (he s x).mp hx⟩
  rintro ⟨z, hz⟩
  obtain ⟨x, rfl⟩ := hs z
  exact ⟨x, (he s x).mpr hz⟩

variable [T2Space X] [ZeroDimensionalSpace X] [Nonempty X]

theorem transport (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    {A : OmegaOne → Clopens X} (hA : Surjective A) (hd : Good D) (he : Good E) :
    ∃ e : X ≃ₜ X, perm e '' D = E := by
  obtain ⟨q, hq, hs, hh⟩ := hd.quotient
  obtain ⟨r, hr, ht, hk⟩ := he.quotient
  have hD := hd.pull_range hq hs hh
  have hE := he.pull_range hr ht hk
  let R := range fun b ↦ (pull hq b, pull hr b)
  have hc : R.Countable := (hd.small.prod he.small).mono <| by
    rintro _ ⟨b, rfl⟩
    exact ⟨hD ▸ mem_range_self _, hE ▸ mem_range_self _⟩
  have hp : SamePatterns (pull hq) (pull hr) :=
    fun s ↦ (pull_patterns hq hs s).trans (pull_patterns hr ht s).symm
  obtain ⟨e, hm⟩ := extend_patterns hS hG hS hG hA hA ⟨R, hc, corresponds_range hp⟩
  refine ⟨e, ?_⟩
  rw [← hD, ← hE, ← range_comp]
  apply congrArg range
  funext b
  apply SetLike.ext
  intro x
  obtain ⟨y, rfl⟩ := e.surjective x
  exact (mem_perm _ _ _).trans (hm _ _ (mem_range_self b) y).symm

end Atomless

end

end TopologyByExample.CubeBeta.Layers
