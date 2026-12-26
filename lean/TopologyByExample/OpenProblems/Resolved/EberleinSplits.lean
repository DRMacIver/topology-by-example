/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonSystem
public import TopologyByExample.OpenProblems.Resolved.SeparatorSteps
public import TopologyByExample.OpenProblems.Resolved.FamilyEberlein
public import TopologyByExample.OpenProblems.Resolved.CorsonSplits

/-!
# Compacta which split over the Eberlein compacta are Eberlein compact

Let `X` be a compact Hausdorff space such that every subset of `X` is split by a continuous map into
some `c₀(Δ)`. Then `X` is Corson compact, and so it has a system of coordinate functions. For every
chain of this system the points of `X` have ranks in `ω₁` which decrease under the retractions of
the chain. Since `ℵ₁ ≤ 𝔠`, one map into a space `c₀(Δ)` separates points of different ranks. This
gives the finiteness condition for coloured families, and `X` is Eberlein compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.Retractions

/-- A bounded change of scale of the real line. -/
noncomputable def squash (s : ℝ) : ℝ := s / (1 + |s|)

theorem continuous_squash : Continuous squash :=
  continuous_id.div (continuous_const.add continuous_abs) fun s ↦ by positivity

theorem abs_squash (s : ℝ) : |squash s| = |s| / (1 + |s|) := by
  rw [squash, abs_div, abs_of_pos (by positivity : (0 : ℝ) < 1 + |s|)]

theorem abs_squash_le_one (s : ℝ) : |squash s| ≤ 1 := by
  rw [abs_squash]
  exact div_le_one_of_le₀ (by linarith [abs_nonneg s]) (by positivity)

theorem abs_squash_le (s : ℝ) : |squash s| ≤ |s| := by
  rw [abs_squash]
  exact div_le_self (abs_nonneg s) (by linarith [abs_nonneg s])

theorem squash_injective : Injective squash := by
  intro s t h
  have h1 : |s| / (1 + |s|) = |t| / (1 + |t|) := by rw [← abs_squash, ← abs_squash, h]
  have hs : (0 : ℝ) < 1 + |s| := by positivity
  have ht : (0 : ℝ) < 1 + |t| := by positivity
  have h2 : |s| = |t| := by
    rw [div_eq_div_iff hs.ne' ht.ne'] at h1
    linarith
  rw [squash, squash, h2] at h
  exact (div_left_inj₀ ht.ne').1 h

variable {X : Type} [TopologicalSpace X]

/-- A family of continuous functions which is `c₀` at each point. -/
structure C0Family (X : Type) [TopologicalSpace X] where
  /-- The index type. -/
  Δ : Type
  /-- The functions. -/
  f : Δ → X → ℝ
  continuous_f : ∀ γ, Continuous (f γ)
  finite : ∀ x, ∀ ε > 0, {γ | ε ≤ |f γ x|}.Finite

/-- Countably many `c₀`-families can be replaced by one. -/
theorem C0Family.exists_combine (F : ℕ → C0Family X) : ∃ G : C0Family X,
    ∀ x y, (∀ γ, G.f γ x = G.f γ y) → ∀ n γ, (F n).f γ x = (F n).f γ y := by
  refine ⟨{
    Δ := Σ n, (F n).Δ
    f := fun s x ↦ (1 / 2 : ℝ) ^ s.1 * squash ((F s.1).f s.2 x)
    continuous_f := fun s ↦
      continuous_const.mul (continuous_squash.comp ((F s.1).continuous_f s.2))
    finite := fun x ε hε ↦ ?_ }, fun x y h n γ ↦ ?_⟩
  · obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    refine ((finite_Iio N).biUnion fun n _ ↦
      ((F n).finite x ε hε).image (Sigma.mk n)).subset ?_
    rintro ⟨n, γ⟩ h
    replace h : ε ≤ |(1 / 2 : ℝ) ^ n * squash ((F n).f γ x)| := h
    rw [abs_mul, abs_of_pos (by positivity)] at h
    refine mem_iUnion₂.2 ⟨n, ?_, γ, ?_, rfl⟩
    · by_contra hn
      have h1 := h.trans (mul_le_of_le_one_right (by positivity) (abs_squash_le_one _))
      exact absurd (h1.trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (not_lt.1 hn)))
        (not_le.2 hN)
    · exact (h.trans (mul_le_of_le_one_left (abs_nonneg _)
        (pow_le_one₀ (by norm_num) (by norm_num)))).trans (abs_squash_le _)
  · exact squash_injective (mul_left_cancel₀ (by positivity) (h ⟨n, γ⟩))

/-- Every subset of `X` is split by a continuous map into some `c₀(Δ)`. -/
def SplitsC0 (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, ∃ F : C0Family X, ∀ x ∈ A, ∀ y ∉ A, ∃ γ, F.f γ x ≠ F.f γ y

theorem SplitsC0.splits (h : SplitsC0 X) : CorsonSplitting.Splits X := by
  intro A
  obtain ⟨F, hF⟩ := h A
  refine ⟨F.Δ, F.f, F.continuous_f, fun x ↦ ?_, hF⟩
  refine (countable_iUnion fun n : ℕ ↦
    (F.finite x (1 / ((n : ℝ) + 1)) (by positivity)).countable).mono fun γ hγ ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hγ)
  exact mem_iUnion.2 ⟨n, hn.le⟩

/-- If every element has countably many predecessors in a well-founded relation, there is a map to
the subsets of `ℕ` which separates each element from its predecessors. -/
theorem exists_rank {V : Type} (r : V → V → Prop) (hr : WellFounded r)
    (hc : ∀ u, {y | r y u}.Countable) : ∃ χ : V → Set ℕ, ∀ y u, r y u → χ y ≠ χ u := by
  classical
  let Ω := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hb (S : Set Ω) (hS : S.Countable) : ∃ b, ∀ s ∈ S, s < b := by
    by_contra hcon
    push Not at hcon
    have h1 : (univ : Set Ω) ⊆ ⋃ s ∈ S, Iic s := fun b _ ↦ by
      obtain ⟨s, hs, hbs⟩ := hcon b
      exact mem_iUnion₂.2 ⟨s, hs, hbs⟩
    have h2 (s : Ω) : (Iic s).Countable := by
      rw [← insert_Iio]
      refine Countable.insert _ (le_aleph0_iff_set_countable.1 ?_)
      rw [← Order.lt_succ_iff, succ_aleph0]
      simpa [Ω] using mk_Iio_lt s (by simp [Ω])
    have h3 := le_aleph0_iff_set_countable.2 (Countable.mono h1 (hS.biUnion fun s _ ↦ h2 s))
    rw [mk_univ, mk_ord_toType] at h3
    exact absurd h3 (not_le.2 aleph0_lt_aleph_one)
  have hΩ : Nonempty Ω := let ⟨b, _⟩ := hb ∅ countable_empty; ⟨b⟩
  choose! b hb using hb
  let ρ : V → Ω := hr.fix fun u ρ ↦ b (range fun y : {y | r y u} ↦ ρ y.val y.property)
  have hρ (u : V) : ρ u = b (range fun y : {y | r y u} ↦ ρ y.val) := hr.fix_eq _ u
  have hlt (y u : V) (h : r y u) : ρ y < ρ u := by
    have := (hc u).to_subtype
    rw [hρ u]
    exact hb _ (countable_range _) _ ⟨⟨y, h⟩, rfl⟩
  have hle : #Ω ≤ #(Set ℕ) := by
    rw [mk_ord_toType, mk_set_nat]
    exact aleph_one_le_continuum
  obtain ⟨φ⟩ := hle
  exact ⟨fun u ↦ φ (ρ u), fun y u h heq ↦ (hlt y u h).ne (φ.injective heq)⟩

variable [CompactSpace X] [T2Space X]

namespace System

omit [T2Space X] in
/-- If each point is moved by countably many steps of the chain, some map to the subsets of `ℕ`
separates each point from its images under the retractions which are different from it. -/
theorem Chain.exists_rank {𝒮 : System X} {A : Set X} (C : 𝒮.Chain A)
    (hj : ∀ x, {β | 𝒮.ret (C.L β) x ≠ 𝒮.ret (C.R β) x}.Countable) :
    ∃ χ : X → Set ℕ, ∀ β u, 𝒮.ret (C.L β) u ≠ u → χ (𝒮.ret (C.L β) u) ≠ χ u := by
  have hacc (β : C.I) : ∀ y, 𝒮.ret (C.L β) y = y →
      Acc (fun y u ↦ ∃ β, y = 𝒮.ret (C.L β) u ∧ y ≠ u) y := by
    induction β using WellFoundedLT.induction with
    | ind β ih =>
      intro y hy
      refine Acc.intro _ ?_
      rintro _ ⟨β', rfl, hne⟩
      have hlt : β' < β := by
        by_contra hle
        refine hne ?_
        rw [← hy]
        exact ret_ret_of_superset (C.closed_L β) (C.closed_L β') (C.L_mono (not_lt.1 hle)) y
      exact ih β' hlt _ (ret_ret_of_subset (C.closed_L β') (C.closed_L β') Subset.rfl y)
  have hwf : WellFounded fun y u ↦ ∃ β, y = 𝒮.ret (C.L β) u ∧ y ≠ u := by
    refine ⟨fun u ↦ Acc.intro _ ?_⟩
    rintro _ ⟨β, rfl, -⟩
    exact hacc β _ (ret_ret_of_subset (C.closed_L β) (C.closed_L β) Subset.rfl u)
  obtain ⟨χ, hχ⟩ := Retractions.exists_rank _ hwf fun u ↦ by
    let P : Set X := {y | ∃ β, ∀ β' ≥ β, 𝒮.ret (C.L β') u = y}
    have hP : P.Subsingleton := by
      rintro y ⟨β, hβ⟩ y' ⟨β', hβ'⟩
      rw [← hβ _ (le_max_left β β'), hβ' _ (le_max_right β β')]
    refine (hP.countable.union ((hj u).image fun β ↦ 𝒮.ret (C.L β) u)).mono ?_
    rintro y ⟨β, rfl, -⟩
    by_cases hcon : ∀ β' ≥ β, 𝒮.ret (C.L β') u = 𝒮.ret (C.L β) u
    · exact Or.inl ⟨β, hcon⟩
    right
    have hne : {β' | β ≤ β' ∧ 𝒮.ret (C.L β') u ≠ 𝒮.ret (C.L β) u}.Nonempty := by
      push Not at hcon
      exact hcon
    let δ := wellFounded_lt.min _ hne
    obtain ⟨hβδ, hδ⟩ : β ≤ δ ∧ 𝒮.ret (C.L δ) u ≠ 𝒮.ret (C.L β) u := wellFounded_lt.min_mem _ hne
    have hmin (j : C.I) (h1 : β ≤ j) (h2 : j < δ) : 𝒮.ret (C.L j) u = 𝒮.ret (C.L β) u := by
      by_contra h3
      exact wellFounded_lt.not_lt_min
        {β' | β ≤ β' ∧ 𝒮.ret (C.L β') u ≠ 𝒮.ret (C.L β) u} ⟨h1, h3⟩ h2
    obtain ⟨t, ht, hne'⟩ : ∃ t, (𝒮.supp t : Set X) ⊆ C.L δ ∧
        𝒮.fn t (𝒮.ret (C.L β) u) ≠ 𝒮.fn t u := by
      by_contra h
      push Not at h
      exact hδ (ret_eq (C.closed_L δ) (closure_mono (C.L_mono hβδ) (ret_mem (C.closed_L β) u)) h)
    have hβt : ¬ (𝒮.supp t : Set X) ⊆ C.L β := fun h ↦ hne' (fn_ret (C.closed_L β) h u)
    rcases C.subset_L δ _ ht with h | ⟨j, hjδ, h⟩
    · exact absurd (h.trans (C.Z_subset_L β)) hβt
    · have hβj : β ≤ j := by
        by_contra hlt
        exact hβt (h.trans (C.R_subset_L (not_le.1 hlt)))
      refine ⟨j, fun heq ↦ hne' ?_, hmin j hβj hjδ⟩
      rw [← hmin j hβj hjδ, heq, fn_ret (C.closed_R j) h]
  exact ⟨χ, fun β u h ↦ hχ _ _ ⟨β, rfl, h⟩⟩

end System

/-- A compact Hausdorff space which splits over the Eberlein compacta is Eberlein compact. -/
theorem eberleinCompactSpace_of_splitsC0 (h : SplitsC0 X) : EberleinCompactSpace X := by
  classical
  obtain ⟨K⟩ := nonempty_corsonCoordinates (CorsonGluing.corsonCompactSpace_of_splits h.splits)
  let 𝒮 := K.system
  obtain ⟨Φ⟩ := System.nonempty_family (𝒮 := 𝒮) (good := fun _ ↦ True) (fun _ ↦ trivial)
    (fun _ _ _ _ ↦ trivial) (by
      intro A C hA F ε hε
      obtain ⟨χ, hχ⟩ := C.exists_rank (K.countable_jumps C)
      choose G₀ hG₀ using fun n : ℕ ↦ h {u | n ∈ χ u}
      obtain ⟨G, hG⟩ := C0Family.exists_combine G₀
      have hsep (β u) (hne : 𝒮.ret (C.L β) u ≠ u) :
          ∃ γ, G.f γ (𝒮.ret (C.L β) u) ≠ G.f γ u := by
        by_contra hcon
        push Not at hcon
        have h1 := hG _ _ hcon
        refine hχ β u hne (Set.ext fun n ↦ ⟨fun h2 ↦ ?_, fun h2 ↦ ?_⟩)
        · by_contra h3
          obtain ⟨γ, hγ⟩ := hG₀ n _ h2 u h3
          exact hγ (h1 n γ)
        · by_contra h3
          obtain ⟨γ, hγ⟩ := hG₀ n u h2 _ h3
          exact hγ (h1 n γ).symm
      let g : (Σ β, (F β).Γ) → X → ℝ := fun s ↦ C.diff s.1 ((F s.1).f s.2)
      have hgR (s x) : g s (𝒮.ret (C.R s.1) x) = g s x := by
        simp only [g, System.Chain.diff]
        rw [(F s.1).f_ret, System.ret_ret_of_subset (C.closed_L _) (C.closed_R _) (C.L_subset_R _)]
      have hgL (s x) : g s (𝒮.ret (C.L s.1) x) = 0 := by
        simp only [g, System.Chain.diff]
        rw [System.ret_ret_of_subset (C.closed_L _) (C.closed_L _) Subset.rfl, sub_self, zero_div]
      have hgc (s) : Continuous (g s) :=
        (((F s.1).continuous_f s.2).sub (((F s.1).continuous_f s.2).comp
          (System.continuous_ret (C.closed_L _)))).div_const 2
      have hex (s) : ∃ m k : ℕ, ∃ H : Fin k → G.Δ, ∀ β ≤ s.1, ∀ u, ε ≤ |g s u| →
          ∃ r, 1 / ((m : ℝ) + 1) < |G.f (H r) u - G.f (H r) (𝒮.ret (C.L β) u)| := by
        obtain ⟨m, H, hH⟩ := C.exists_finite_separators G.continuous_f hsep (hgc s) (hgL s) hε
        refine ⟨m, H.card, fun r ↦ (H.equivFin.symm r).val, fun β hβ u hu ↦ ?_⟩
        obtain ⟨γ, hγ, h1⟩ := hH β hβ u hu
        exact ⟨H.equivFin ⟨γ, hγ⟩, by simpa using h1⟩
      choose m k hmk using hex
      refine ⟨fun s ↦ Nat.pair (m s) (k s), fun x N ↦ ?_⟩
      let Γ' := {s // m s = (Nat.unpair N).1 ∧ k s = (Nat.unpair N).2}
      have hΓ (s : Γ') : ∃ H : Fin (Nat.unpair N).2 → G.Δ, ∀ β ≤ s.val.1, ∀ u, ε ≤ |g s.val u| →
          ∃ r, 1 / (((Nat.unpair N).1 : ℝ) + 1) <
            |G.f (H r) u - G.f (H r) (𝒮.ret (C.L β) u)| := by
        have h1 := hmk s.val
        rw [s.property.1, s.property.2] at h1
        exact h1
      choose H hH using hΓ
      refine (C.finite_steps_of_separators G.continuous_f G.finite (a := fun s : Γ' ↦ s.val.1)
        (g := fun s ↦ g s.val) (fun s ↦ hgR s.val) hH x).subset ?_
      rintro β ⟨γ, rfl, h1⟩
      exact ⟨⟨⟨β, γ⟩, by simp⟩, h1, rfl⟩) univ 𝒮.closed_univ
  exact eberleinCompactSpace_of_family Φ.continuous_f Φ.abs_le
    (fun u v ↦ Φ.separates u (by simp) v (by simp)) Φ.finite

end TopologyByExample.OpenProblems.Resolved.Retractions

end
