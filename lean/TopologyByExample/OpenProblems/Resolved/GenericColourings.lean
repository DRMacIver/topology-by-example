/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.TriodExits
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.OpenProblemTheorems
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Generic two-colourings of spaces which are cleavable over the triod

A compact Hausdorff space which is cleavable over the simple triod is metrizable. We construct
two-colourings of such a space by a recursion whose length is the cardinality of the continuum, such
that a map to the triod with monochromatic fibres has only few nontrivial fibres, and such that
monochromatic closed sets are small.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TriodCleavable

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

omit [T2Space X] in
theorem firstCountable (h : IsCleavableOver X Tri) : FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨f, hf, hx⟩ := h {x}
  have h1 : 𝓝 x = comap f (𝓝 (f x)) := by
    refine le_antisymm hf.continuousAt.le_comap fun U hU ↦ ?_
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
    refine ⟨(f '' Vᶜ)ᶜ, (hV.isClosed_compl.isCompact.image hf).isClosed.isOpen_compl.mem_nhds ?_,
      fun y hy ↦ hVU ?_⟩
    · rintro ⟨y, hy, hyx⟩
      have h2 : y ∈ f ⁻¹' (f '' {x}) := ⟨x, rfl, hyx.symm⟩
      rw [hx] at h2
      exact hy (h2 ▸ hxV)
    · by_contra hyV
      exact hy ⟨y, hyV, rfl⟩
  rw [h1]
  infer_instance

/-- A compact Hausdorff space which is cleavable over the triod is metrizable. -/
theorem exists_isEmbedding (h : IsCleavableOver X Tri) :
    ∃ e : X → ℕ → Tri, IsEmbedding e := by
  have := firstCountable h
  have h1 : #X ≤ #(ℕ → Bool) := by
    rw [mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0]
    exact OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum
  obtain ⟨c⟩ := le_def _ _ |>.1 h1
  choose g hg hgc using fun n ↦ h {x | c x n = true}
  have hc : Continuous fun x n ↦ g n x := continuous_pi hg
  refine ⟨_, (hc.isClosedEmbedding fun x y hxy ↦ c.injective (funext fun n ↦ ?_)).isEmbedding⟩
  have h2 : g n x = g n y := congrFun hxy n
  have h3 : ∀ z, c z n = true ↔ g n z ∈ g n '' {x | c x n = true} := fun z ↦ by
    change z ∈ {x | c x n = true} ↔ _
    rw [← mem_preimage, hgc n]
  have h4 := h3 x
  rw [h2, ← h3 y] at h4
  exact Bool.eq_iff_iff.2 h4

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] in
theorem exists_pair_not_mem {P : ℝ → X × X}
    (hP : ∀ s t x, (x = (P s).1 ∨ x = (P s).2) → (x = (P t).1 ∨ x = (P t).2) → s = t)
    {B : Set X} (hB : Small B) : ∃ t, (P t).1 ∉ B ∧ (P t).2 ∉ B := by
  by_contra! hc
  have h1 : ∀ t, ∃ b : B, b.val = (P t).1 ∨ b.val = (P t).2 := fun t ↦ by
    by_cases ht : (P t).1 ∈ B
    · exact ⟨⟨_, ht⟩, .inl rfl⟩
    · exact ⟨⟨_, hc t ht⟩, .inr rfl⟩
  choose b hb using h1
  have h2 := mk_le_of_injective (f := b) fun s t hst ↦ hP s t _ (hb s) (hst ▸ hb t)
  rw [mk_real] at h2
  exact h2.not_gt hB

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] in
/-- Disjoint pairs can be chosen in continuum many families of disjoint pairs. -/
theorem exists_disjoint_pairs {I : Type} (hI : #I ≤ 𝔠) (P : I → ℝ → X × X)
    (hP : ∀ i s t x, (x = (P i s).1 ∨ x = (P i s).2) → (x = (P i t).1 ∨ x = (P i t).2) → s = t) :
    ∃ t : I → ℝ, ∀ i j x, (x = (P i (t i)).1 ∨ x = (P i (t i)).2) →
      (x = (P j (t j)).1 ∨ x = (P j (t j)).2) → i = j := by
  classical
  let W := (𝔠 : Cardinal.{0}).ord.ToType
  have hW : #I ≤ #W := by rwa [mk_ord_toType]
  obtain ⟨c⟩ := le_def _ _ |>.1 hW
  have hwf : WellFounded (InvImage (· < ·) c) := InvImage.wf _ wellFounded_lt
  let B : (i : I) → ((j : I) → InvImage (· < ·) c j i → ℝ) → Set X := fun i F ↦
    (range fun j : {j // InvImage (· < ·) c j i} ↦ (P j.val (F j.val j.property)).1) ∪
      range fun j : {j // InvImage (· < ·) c j i} ↦ (P j.val (F j.val j.property)).2
  have hB : ∀ i F, Small (B i F) := by
    intro i F
    have h1 : #{j // InvImage (· < ·) c j i} < 𝔠 := by
      refine (mk_le_of_injective (f := fun j : {j // InvImage (· < ·) c j i} ↦
        (⟨c j.val, j.property⟩ : Iio (c i))) fun a b hab ↦ ?_).trans_lt
        ((mk_Iio_lt (c i) (by simp [W])).trans_eq (mk_ord_toType 𝔠))
      exact Subtype.ext (c.injective (congrArg Subtype.val hab))
    exact Small.union (mk_range_le.trans_lt h1) (mk_range_le.trans_lt h1)
  let t : I → ℝ := hwf.fix fun i F ↦ (exists_pair_not_mem (hP i) (hB i F)).choose
  have ht : ∀ i, (P i (t i)).1 ∉ B i (fun j _ ↦ t j) ∧ (P i (t i)).2 ∉ B i (fun j _ ↦ t j) := by
    intro i
    have h1 := (exists_pair_not_mem (hP i) (hB i fun j _ ↦ t j)).choose_spec
    have h2 : t i = (exists_pair_not_mem (hP i) (hB i fun j _ ↦ t j)).choose := hwf.fix_eq _ i
    rwa [← h2] at h1
  have key : ∀ i j x, c j < c i → (x = (P i (t i)).1 ∨ x = (P i (t i)).2) →
      (x = (P j (t j)).1 ∨ x = (P j (t j)).2) → False := by
    intro i j x hji hi hj
    have h1 : x ∈ B i (fun j _ ↦ t j) := by
      rcases hj with hj | hj
      · exact .inl ⟨⟨j, hji⟩, hj.symm⟩
      · exact .inr ⟨⟨j, hji⟩, hj.symm⟩
    rcases hi with hi | hi
    · exact (ht i).1 (hi ▸ h1)
    · exact (ht i).2 (hi ▸ h1)
  refine ⟨t, fun i j x hi hj ↦ ?_⟩
  rcases lt_trichotomy (c i) (c j) with h1 | h1 | h1
  · exact (key j i x h1 hj hi).elim
  · exact c.injective h1
  · exact (key i j x h1 hi hj).elim

omit [CompactSpace X] [T2Space X] in
theorem mk_maps_le [SecondCountableTopology X] : #C(X, Tri) ≤ 𝔠 := by
  obtain ⟨s, hs, hd⟩ := TopologicalSpace.exists_countable_dense X
  have := hs.to_subtype
  have hi : Function.Injective fun (f : C(X, Tri)) (x : s) ↦ f x := fun f g h ↦
    ContinuousMap.coe_injective (Continuous.ext_on hd f.continuous g.continuous
      fun x hx ↦ congrFun h ⟨x, hx⟩)
  calc #C(X, Tri) ≤ #(s → Tri) := mk_le_of_injective hi
    _ = #Tri ^ #s := by simp
    _ ≤ 𝔠 ^ ℵ₀ := (power_le_power_right cardinal_mk_le_continuum_of_secondCountable_t0).trans
      (power_le_power_left continuum_ne_zero mk_le_aleph0)
    _ = 𝔠 := continuum_power_aleph0

/-- The values which a map takes at two points outside of the set `Z`. -/
def Doubled (f : X → Tri) (Z : Set X) : Set Tri :=
  {t | ∃ x y, x ∉ Z ∧ y ∉ Z ∧ x ≠ y ∧ f x = t ∧ f y = t}

/-- The map `f` respects the colouring `S`, has few values which are doubled outside of `Z`, and
monochromatic closed sets are small outside of `Z`. -/
structure Generic (f : X → Tri) (S Z : Set X) : Prop where
  /-- The map is continuous. -/
  cont : Continuous f
  /-- The fibres are monochromatic. -/
  cleave : ∀ x y, f x = f y → x ∈ S → y ∈ S
  /-- There are few doubled values. -/
  doubled : Small (Doubled f Z)
  /-- Monochromatic closed sets are small. -/
  closed : ∀ C, IsClosed C → C ⊆ S ∨ Disjoint C S → Small (C \ Z)

omit [CompactSpace X] [T2Space X] in
/-- A generic colouring with prescribed colours on `Z`, and a map which respects it. -/
theorem exists_generic [SecondCountableTopology X] (h : IsCleavableOver X Tri) {Z S₀ : Set X}
    (hS : S₀ ⊆ Z) : ∃ (f : X → Tri) (S : Set X), S ∩ Z = S₀ ∧ Generic f S Z := by
  classical
  let I := {f : C(X, Tri) // ¬ Small (Doubled f Z)} ⊕
    {C : {C : Set X // IsClosed C} // ¬ Small (C.val \ Z)}
  have hI : #I ≤ 𝔠 := by
    rw [mk_sum, lift_id, lift_id]
    refine (add_le_add ((mk_subtype_le _).trans mk_maps_le)
      ((mk_subtype_le _).trans Dimension.Wage.mk_isClosed_le)).trans ?_
    exact continuum_add_self.le
  have hpairs : ∀ i : I, ∃ P : ℝ → X × X,
      (∀ s t x, (x = (P s).1 ∨ x = (P s).2) → (x = (P t).1 ∨ x = (P t).2) → s = t) ∧
      (∀ t, (P t).1 ∉ Z ∧ (P t).2 ∉ Z ∧ (P t).1 ≠ (P t).2) ∧
      (match i with
        | .inl f => ∀ t, f.val (P t).1 = f.val (P t).2
        | .inr C => ∀ t, (P t).1 ∈ C.val.val ∧ (P t).2 ∈ C.val.val) := by
    rintro (⟨f, hf⟩ | ⟨C, hC⟩)
    · have h1 : #ℝ ≤ #(Doubled f Z) := by
        rw [mk_real]
        exact not_lt.1 hf
      obtain ⟨c⟩ := le_def _ _ |>.1 h1
      choose x y hx hy hxy hfx hfy using fun t ↦ (c t).property
      refine ⟨fun t ↦ (x t, y t), fun s t z hs ht ↦ ?_, fun t ↦ ⟨hx t, hy t, hxy t⟩,
        fun t ↦ (hfx t).trans (hfy t).symm⟩
      have h2 : ∀ s, (z = x s ∨ z = y s) → f z = (c s).val := by
        rintro s (rfl | rfl)
        · exact hfx s
        · exact hfy s
      exact c.injective (Subtype.ext ((h2 s hs).symm.trans (h2 t ht)))
    · have h1 : #(ℝ × Bool) ≤ #(C.val \ Z : Set X) := by
        rw [mk_prod, lift_id, lift_id, mk_real, mk_bool]
        refine le_trans ?_ (not_lt.1 hC)
        exact (mul_le_mul_right (nat_lt_continuum 2).le _).trans continuum_mul_self.le
      obtain ⟨c⟩ := le_def _ _ |>.1 h1
      refine ⟨fun t ↦ ((c (t, false)).val, (c (t, true)).val), fun s t z hs ht ↦ ?_, fun t ↦
        ⟨(c _).property.2, (c _).property.2, fun h2 ↦ ?_⟩, fun t ↦
        ⟨(c _).property.1, (c _).property.1⟩⟩
      · have h2 : ∀ s, (z = (c (s, false)).val ∨ z = (c (s, true)).val) →
            ∃ b, z = (c (s, b)).val := by
          rintro s (h | h)
          · exact ⟨_, h⟩
          · exact ⟨_, h⟩
        obtain ⟨a, ha⟩ := h2 s hs
        obtain ⟨b, hb⟩ := h2 t ht
        exact congrArg Prod.fst (c.injective (Subtype.ext (ha.symm.trans hb)))
      · have := congrArg Prod.snd (c.injective (Subtype.ext h2))
        exact Bool.false_ne_true this
  choose P hP1 hP2 hP3 using hpairs
  obtain ⟨t, ht⟩ := exists_disjoint_pairs hI P hP1
  let S : Set X := S₀ ∪ range fun i ↦ (P i (t i)).1
  have hS1 : ∀ i, (P i (t i)).1 ∈ S := fun i ↦ .inr ⟨i, rfl⟩
  have hS2 : ∀ i, (P i (t i)).2 ∉ S := by
    rintro i (hi | ⟨j, hj⟩)
    · exact (hP2 i (t i)).2.1 (hS hi)
    · have h1 := ht i j _ (.inr rfl) (.inl hj.symm)
      subst h1
      exact (hP2 i (t i)).2.2 hj
  obtain ⟨f, hf, hfS⟩ := h S
  have hfS' : ∀ x y, f x = f y → x ∈ S → y ∈ S := fun x y hxy hx ↦ by
    rw [← hfS]
    exact ⟨x, hx, hxy⟩
  refine ⟨f, S, ?_, hf, hfS', ?_, fun C hC hCS ↦ ?_⟩
  · ext x
    constructor
    · rintro ⟨hx | ⟨i, rfl⟩, hxZ⟩
      · exact hx
      · exact ((hP2 i (t i)).1 hxZ).elim
    · exact fun hx ↦ ⟨.inl hx, hS hx⟩
  · by_contra hc
    let i : I := .inl ⟨⟨f, hf⟩, hc⟩
    exact hS2 i (hfS' _ _ (hP3 i (t i)) (hS1 i))
  · by_contra hc
    let i : I := .inr ⟨⟨C, hC⟩, hc⟩
    have h1 : (P i (t i)).1 ∈ C ∧ (P i (t i)).2 ∈ C := hP3 i (t i)
    rcases hCS with h2 | h2
    · exact hS2 i (h2 h1.2)
    · exact h2.le_bot ⟨h1.1, hS1 i⟩

end TopologyByExample.OpenProblems.Resolved.TriodCleavable
