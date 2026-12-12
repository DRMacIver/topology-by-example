/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Frames
import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Basis

/-!
# Generating a pointwise stabilizer in the unitary group

Given two overlapping infinite blocks with finite joint orthogonal complement,
the unitary groups of the two blocks generate its pointwise stabilizer in bounded
length. The intermediate frames leave an infinite-dimensional orthogonal complement
so that matching them always extends to a unitary.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

open TopologyByExample.OpenProblems.Solutions.IsometryGroups
open UnitarySOT

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

private theorem add_frame {x y : ℕ → H} (hx : Orthonormal ℂ x) (hy : Orthonormal ℂ y)
    (hxy : ∀ i j, inner ℂ (x i) (y j) = 0) : Orthonormal ℂ (Sum.elim x y) := by
  constructor
  · rintro (i | i)
    · exact hx.norm_eq_one i
    · exact hy.norm_eq_one i
  · rintro (i | i) (j | j) h
    · exact hx.inner_eq_zero (fun e ↦ h (congrArg Sum.inl e))
    · exact hxy i j
    · exact inner_eq_zero_symm.mp (hxy j i)
    · exact hy.inner_eq_zero (fun e ↦ h (congrArg Sum.inr e))

variable [CompleteSpace H] [TopologicalSpace.SeparableSpace H]

private theorem frame_basis {x y : ℕ → H} (hx : Orthonormal ℂ x) (hy : Orthonormal ℂ y)
    (hxy : ∀ i j, inner ℂ (x i) (y j) = 0) :
    ∃ b : HilbertBasis (ℕ ⊕ ℕ) ℂ H, ∀ i, b (.inl i) = x i := by
  classical
  have ho := add_frame hx hy hxy
  have hom := (orthonormal_subtype_range ho.linearIndependent.injective).mpr ho
  obtain ⟨B, b, hs, hb⟩ := hom.exists_hilbertBasis_extension
  let u : ℕ → B := fun i ↦ ⟨x i, hs ⟨Sum.inl i, rfl⟩⟩
  have hu : Function.Injective u := fun i j e ↦
    hx.linearIndependent.injective (congrArg Subtype.val e)
  have hi : (range u)ᶜ.Infinite := by
    let v : ℕ → B := fun i ↦ ⟨y i, hs ⟨Sum.inr i, rfl⟩⟩
    have hv : Function.Injective v := fun i j e ↦
      hy.linearIndependent.injective (congrArg Subtype.val e)
    apply (infinite_range_of_injective hv).mono
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    have hh : Sum.inl j = (Sum.inr i : ℕ ⊕ ℕ) :=
      ho.linearIndependent.injective (congrArg Subtype.val h)
    contradiction
  have hn := b.orthonormal
  rw [hb] at hn
  have hc : Countable B := (basis_countable hn).to_subtype
  obtain ⟨f, hf⟩ := (inferInstance : Countable ↥((range u)ᶜ))
  obtain ⟨g, hg⟩ := Function.Embedding.schroeder_bernstein (hi.natEmbedding _).injective hf
  let e := (Equiv.sumCongr (Equiv.ofInjective u hu) (Equiv.ofBijective g hg)).trans
    (Equiv.Set.sumCompl (range u))
  refine ⟨b.reindex e.symm, fun i ↦ ?_⟩
  rw [HilbertBasis.reindex_apply, Equiv.symm_symm, hb]
  rfl

private def Room (A : Submodule ℂ H) (x : ℕ → H) : Prop :=
  (∀ i, x i ∈ A) ∧ Orthonormal ℂ x ∧
    ∃ y : ℕ → H, (∀ i, y i ∈ A) ∧ Orthonormal ℂ y ∧ ∀ i j, inner ℂ (x i) (y j) = 0

private theorem room_basis {A : Submodule ℂ H} [CompleteSpace A] {x : ℕ → H} (hx : Room A x) :
    ∃ b : HilbertBasis (ℕ ⊕ ℕ) ℂ A, ∀ i, (b (.inl i) : H) = x i := by
  obtain ⟨hxA, hx, y, hyA, hy, hxy⟩ := hx
  let u : ℕ → A := fun i ↦ ⟨x i, hxA i⟩
  let v : ℕ → A := fun i ↦ ⟨y i, hyA i⟩
  have hu : Orthonormal ℂ u := A.subtypeₗᵢ.orthonormal_comp_iff.mp hx
  have hv : Orthonormal ℂ v := A.subtypeₗᵢ.orthonormal_comp_iff.mp hy
  obtain ⟨b, hb⟩ := frame_basis hu hv hxy
  exact ⟨b, fun i ↦ congrArg Subtype.val (hb i)⟩

private theorem match_room {A : Submodule ℂ H} [CompleteSpace A]
    {x y : ℕ → H} (hx : Room A x) (hy : Room A y) :
    ∃ g : UnitarySOT H, (∀ i, g (x i) = y i) ∧ ∀ z ∈ Aᗮ, g z = z := by
  classical
  obtain ⟨b, hb⟩ := room_basis hx
  obtain ⟨c, hc⟩ := room_basis hy
  let a : UnitarySOT A := b.repr.trans c.repr.symm
  obtain ⟨g, h, hg⟩ := extend_unitary A a
  refine ⟨g, fun i ↦ ?_, hg⟩
  rw [← hb, ← hc, h]
  change (c.repr.symm (b.repr (b (.inl i))) : H) = _
  rw [HilbertBasis.repr_self, HilbertBasis.repr_symm_single]

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem avoid {A : Submodule ℂ H} (ha : ¬ FiniteDimensional ℂ A) [CompleteSpace A]
    {S : Set H} (hS : S.Finite) :
    ∃ x ∈ A, ‖x‖ = 1 ∧ ∀ y ∈ S, inner ℂ y x = 0 := by
  let M := Submodule.span ℂ (A.orthogonalProjectionOnto '' S)
  have hf : FiniteDimensional ℂ M := Module.Finite.span_of_finite ℂ (hS.image _)
  have hn : Mᗮ ≠ ⊥ := by
    intro h
    have he := Submodule.orthogonal_eq_bot_iff.mp h
    have ht : FiniteDimensional ℂ (⊤ : Submodule ℂ A) := he ▸ hf
    exact ha (LinearEquiv.finiteDimensional (Submodule.topEquiv (R := ℂ) (M := A)))
  obtain ⟨x, hx, hne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hn
  let u := (‖x‖ : ℂ)⁻¹ • x
  have hu : u ∈ Mᗮ := Mᗮ.smul_mem _ hx
  refine ⟨u, u.property, norm_smul_inv_norm (𝕜 := ℂ) (x := x) hne, fun y hy ↦ ?_⟩
  rw [← Submodule.inner_orthogonalProjectionOnto_eq_of_mem_right]
  exact hu _ (Submodule.subset_span ⟨y, hy, rfl⟩)

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem alternating {A : Submodule ℂ H} (ha : ¬ FiniteDimensional ℂ A)
    [CompleteSpace A] (g : UnitarySOT H) :
    ∃ x : ℕ → H, (∀ i, x i ∈ A) ∧ Orthonormal ℂ x ∧
      ∀ i j, i ≠ j → inner ℂ (g (x i)) (x j) = 0 := by
  let S (n : ℕ) (u : Fin n → H) := range u ∪ range (g ∘ u) ∪ range ((g⁻¹ : UnitarySOT H) ∘ u)
  have hf (n u) : (S n u).Finite :=
    ((finite_range _).union (finite_range _)).union (finite_range _)
  choose v hv using fun n u ↦ avoid ha (hf n u)
  let step (n : ℕ) (f : ∀ m, m < n → H) := v n (fun i ↦ f i i.isLt)
  let x := Nat.strongRec (motive := fun _ ↦ H) step
  have hx (n : ℕ) : x n ∈ A ∧ ‖x n‖ = 1 ∧
      ∀ y ∈ S n (fun i ↦ x i), inner ℂ y (x n) = 0 := by
    have he : x n = v n (fun i ↦ x i) := Nat.strongRec_eq step n
    rw [he]
    exact hv n _
  refine ⟨x, fun i ↦ (hx i).1, ⟨fun i ↦ (hx i).2.1, ?_⟩, ?_⟩
  · intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hx j).2.2 _ (Or.inl (Or.inl ⟨⟨i, h⟩, rfl⟩))
    · exact inner_eq_zero_symm.mp ((hx i).2.2 _ (Or.inl (Or.inl ⟨⟨j, h⟩, rfl⟩)))
  · intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hx j).2.2 _ (Or.inl (Or.inr ⟨⟨i, h⟩, rfl⟩))
    · rw [show g (x i) = toLIE g (x i) from rfl, LinearIsometryEquiv.inner_map_eq_flip]
      exact inner_eq_zero_symm.mp ((hx i).2.2 _ (Or.inr ⟨⟨j, h⟩, rfl⟩))

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem ortho_basis {D : Submodule ℂ H} (b : HilbertBasis ℕ ℂ D) {x : H}
    (hx : ∀ n, inner ℂ x (b n : H) = 0) : x ∈ Dᗮ := by
  rw [Submodule.mem_orthogonal']
  intro y hy
  let z : D := ⟨y, hy⟩
  have h := (b.hasSum_repr z).map D.subtypeₗᵢ D.subtypeₗᵢ.continuous
  let f := innerSL ℂ x
  have h' := h.mapL f
  change f (D.subtypeₗᵢ z) = 0
  apply h'.unique
  convert hasSum_zero (β := ℕ) (α := ℂ) using 1
  ext i
  simp [f, hx]

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem room_of_subseq {A : Submodule ℂ H} {x : ℕ → H} (hm : ∀ i, x i ∈ A)
    (hx : Orthonormal ℂ x) (f g : ℕ → ℕ) (hf : Function.Injective f)
    (hg : Function.Injective g) (hfg : ∀ i j, f i ≠ g j) : Room A (fun i ↦ x (f i)) :=
  ⟨fun i ↦ hm (f i), hx.comp f hf, fun j ↦ x (g j), fun j ↦ hm (g j), hx.comp g hg,
    fun i j ↦ hx.inner_eq_zero (hfg i j)⟩

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem perp_sup {D E : Submodule ℂ H} {x : H} (hd : x ∈ Dᗮ)
    (he : x ∈ Eᗮ) : x ∈ (D ⊔ E)ᗮ := by
  intro v hv
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp hv
  rw [inner_add_left, hd a ha, he b hb, add_zero]

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem room_map {A B : Submodule ℂ H} {x : ℕ → H} (hx : Room A x) (hab : A ≤ B) :
    Room B x := by
  obtain ⟨hm, ho, y, hn, hp, hxy⟩ := hx
  exact ⟨fun i ↦ hab (hm i), ho, y, fun j ↦ hab (hn j), hp, hxy⟩

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem fixes_basis {D : Submodule ℂ H} (b : HilbertBasis ℕ ℂ D)
    (g : UnitarySOT H) (hg : ∀ n, g (b n) = b n) : ∀ x ∈ D, g x = x := by
  intro x hx
  have hs := (b.hasSum_repr ⟨x, hx⟩).map D.subtypeₗᵢ D.subtypeₗᵢ.continuous
  apply ((hs.map (toLIE g) (toLIE g).continuous).unique)
  convert hs using 1
  · funext i
    simp only [Function.comp_apply, map_smul]
    exact congrArg (fun v ↦ (b.repr ⟨x, hx⟩ i) • v) (hg i)
  · rfl

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem fixes_sup {D E : Submodule ℂ H} {g : UnitarySOT H}
    (hd : ∀ x ∈ D, g x = x) (he : ∀ x ∈ E, g x = x) : ∀ x ∈ D ⊔ E, g x = x := by
  intro x hx
  obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp hx
  exact (map_add (toLIE g) a b).trans (congrArg₂ (· + ·) (hd a ha) (he b hb))

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem fixes_inv {F : Submodule ℂ H} {g : UnitarySOT H} (hf : ∀ x ∈ F, g x = x) :
    ∀ x ∈ F, g⁻¹ x = x := fun x hx ↦
  (congrArg (g⁻¹ : UnitarySOT H) (hf x hx).symm).trans (inv_apply_self g x)

omit [TopologicalSpace.SeparableSpace H] [CompleteSpace H] in
private theorem fits {F : Submodule ℂ H} {g : UnitarySOT H} (hf : ∀ x ∈ F, g x = x)
    {x : H} (hx : x ∈ Fᗮ) : g x ∈ Fᗮ := by
  intro y hy
  exact (congrArg (fun v ↦ inner ℂ v (g x)) (hf y hy).symm).trans
    (((toLIE g).inner_map_map y x).trans (hx y hy))

private theorem move_frame {A D E : Submodule ℂ H} [CompleteSpace A]
    (ha : ¬ FiniteDimensional ℂ A) (hE : E ≤ Aᗮ)
    (p : HilbertBasis ℕ ℂ D) (hp : Room A (fun i ↦ (p i : H)))
    (g : UnitarySOT H) (hg : ∀ x ∈ E, g x = x) :
    ∃ a b : UnitarySOT H, (∀ x ∈ Aᗮ, a x = x) ∧ (∀ x ∈ Aᗮ, b x = x) ∧
      Room (D ⊔ E)ᗮ (fun n ↦ (b⁻¹ * g * a) (p n)) := by
  obtain ⟨x, hm, ho, cross⟩ := alternating ha g
  have hx := room_of_subseq hm ho (fun i ↦ 4 * i) (fun i ↦ 4 * i + 2)
    (by intro i j h; dsimp at h; omega) (by intro i j h; dsimp at h; omega)
    (by intro i j; omega)
  have hy := room_of_subseq hm ho (fun i ↦ 2 * i + 1) (fun i ↦ 2 * i)
    (by intro i j h; dsimp at h; omega) (by intro i j h; dsimp at h; omega)
    (by intro i j; omega)
  obtain ⟨a, hap, ha'⟩ := match_room hp hx
  obtain ⟨b, hbp, hb'⟩ := match_room hp hy
  have he (i) : x i ∈ Eᗮ := (Submodule.mem_orthogonal _ _).mpr fun y hy' ↦
    inner_eq_zero_symm.mp (hE hy' _ (hm i))
  have hbE : ∀ y ∈ E, b y = y := fun y hy' ↦ hb' y (hE hy')
  let t : ℕ → H := fun i ↦ b⁻¹ (g (x (2 * i)))
  have ht (i) : t i ∈ (D ⊔ E)ᗮ := by
    refine perp_sup (ortho_basis p (fun j ↦ ?_)) (fits (fixes_inv hbE) (fits hg (he _)))
    change inner ℂ ((toLIE b).symm (g (x (2 * i)))) ↑(p j) = 0
    rw [LinearIsometryEquiv.inner_map_eq_flip]
    change inner ℂ (g (x (2 * i))) (b (p j)) = 0
    rw [hbp]
    exact cross _ _ (by omega)
  have hn : Orthonormal ℂ t :=
    ((ho.comp (fun i ↦ 2 * i) (by intro i j h; dsimp at h; omega)).comp_linearIsometryEquiv
      (toLIE g)).comp_linearIsometryEquiv (toLIE b).symm
  refine ⟨a, b, ha', hb', ?_⟩
  have ht' := room_of_subseq ht hn (fun i ↦ 2 * i) (fun i ↦ 2 * i + 1)
    (by intro i j h; dsimp at h; omega) (by intro i j h; dsimp at h; omega)
    (by intro i j; omega)
  convert ht' using 1
  funext i
  rw [UnitarySOT.mul_apply, UnitarySOT.mul_apply, hap, show 4 * i = 2 * (2 * i) by omega]

/-- The stabilizer of E is a product of five elements alternately supported on A
and fixing D and E pointwise, provided D has infinite dimension and codimension in A. -/
public theorem generate_stabilizer (A D E : Submodule ℂ H) (hA : IsClosed (A : Set H))
    (hD : IsClosed (D : Set H)) (hDE : D ≤ A) (hE : E ≤ Aᗮ) (_he : FiniteDimensional ℂ E)
    (hd : ¬ FiniteDimensional ℂ D) (hr : ¬ FiniteDimensional ℂ (A ⊓ Dᗮ : Submodule ℂ H))
    (g : UnitarySOT H) (hg : ∀ x ∈ E, g x = x) :
    ∃ a b c d e : UnitarySOT H, (∀ x ∈ Aᗮ, a x = x) ∧ (∀ x ∈ Aᗮ, b x = x) ∧
      (∀ x ∈ Aᗮ, c x = x) ∧ (∀ x ∈ D ⊔ E, d x = x) ∧
      (∀ x ∈ D ⊔ E, e x = x) ∧ g = a * d * b * e * c := by
  let R := A ⊓ Dᗮ
  have hR : IsClosed (R : Set H) := hA.inter D.isClosed_orthogonal
  have : CompleteSpace A := hA.isComplete.completeSpace_coe
  have : CompleteSpace D := hD.isComplete.completeSpace_coe
  have : CompleteSpace R := hR.isComplete.completeSpace_coe
  have ha : ¬ FiniteDimensional ℂ A :=
    fun hf ↦ hd (Submodule.finiteDimensional_of_le hDE)
  obtain ⟨p⟩ := countable_basis hd
  obtain ⟨r⟩ := countable_basis (H := R) hr
  have ho : Orthonormal ℂ (fun i ↦ (r i : H)) := r.orthonormal.comp_linearIsometry R.subtypeₗᵢ
  have hp : Room A (fun i ↦ (p i : H)) :=
    ⟨fun i ↦ hDE (p i).property, p.orthonormal.comp_linearIsometry D.subtypeₗᵢ,
      fun i ↦ (r i : H), fun i ↦ (r i).property.1, ho, fun i j ↦
      (r j).property.2 _ (p i).property⟩
  have hz := room_of_subseq (A := R) (x := fun i ↦ (r i : H)) (fun i ↦ (r i).property) ho
    (fun i ↦ 2 * i) (fun i ↦ 2 * i + 1)
    (by intro i j h; dsimp at h; omega) (by intro i j h; dsimp at h; omega)
    (by intro i j; omega)
  have hrb : R ≤ (D ⊔ E)ᗮ := fun _ hx ↦ perp_sup hx.2
    ((Submodule.mem_orthogonal' _ _).mpr fun _ hy ↦ hE hy _ hx.1)
  obtain ⟨a, b, ha', hb', hk⟩ := move_frame ha hE p hp g hg
  let k := b⁻¹ * g * a
  obtain ⟨u, hu, hu'⟩ := match_room hk (room_map hz hrb)
  obtain ⟨v, hv, hv'⟩ := match_room (room_map hz (show R ≤ A from inf_le_left)) hp
  have huf (x) (hx : x ∈ D ⊔ E) : u x = x := hu' x (fun y hy ↦
    inner_eq_zero_symm.mp (hy x hx))
  have hfix : ∀ x ∈ D ⊔ E, (v * u * k) x = x := by
    apply fixes_sup
    · apply fixes_basis p
      intro i
      change v (u ((b⁻¹ * g * a) (p i))) = _
      rw [hu, hv]
    · intro x hx
      change v (u (b⁻¹ (g (a x)))) = x
      rw [ha' x (hE hx), hg x hx, fixes_inv hb' x (hE hx), huf x (Submodule.mem_sup_right hx),
        hv' x (hE hx)]
  refine ⟨b, v⁻¹, a⁻¹, u⁻¹, v * u * k, hb', fixes_inv hv', fixes_inv ha', fixes_inv huf,
    hfix, ?_⟩
  dsimp [k]
  simp only [mul_assoc, inv_mul_cancel_left, mul_inv_cancel_left, mul_inv_cancel, mul_one]

end TopologyByExample.OpenProblems.Solutions.PestovUnitary
