/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGuesses.Principle
import TopologyByExample.Theorems.BorelGuesses.LeastNumber

/-!
# Borel sequences as well-founded systems of equations

A relation `C` on `ω₁` gives a system of equations for a set `v` of countable ordinals: an infinite
ordinal `a` belongs to `v` if and only if some `c < a` with `C c a` does not belong to `v`. The set
`v` is determined by its finite members, that is, by a real, and the reals for which a given ordinal
belongs to `v` form a Borel set. Conversely, the codes of `ω₁` Borel sets can be arranged one after
the other, so each sequence of `ω₁` Borel sets is given in this way by one relation `C` and a
function which chooses the ordinals. So the principle that Borel guesses are missed can be stated
without Borel sets, in a form which makes sense in every model of set theory.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.BorelGuesses

open OrdinalCombinatorics

/-- The set `v` solves the equations given by the relation `C` at the ordinals outside `F`. -/
@[expose] def IsSolution (F : Set OmegaOne) (C : OmegaOne → OmegaOne → Prop) (v : Set OmegaOne) :
    Prop :=
  ∀ a, a ∉ F → (a ∈ v ↔ ∃ c < a, C c a ∧ c ∉ v)

private theorem countable_Iio (a : OmegaOne) : (Iio a).Countable :=
  countable_coe_iff.mp inferInstance

variable {F : ℕ → OmegaOne}

/-! ### Solutions -/

/-- Each real gives a solution, and membership in it is a Borel property of the real. -/
private theorem exists_solution (hF : Function.Injective F) (C : OmegaOne → OmegaOne → Prop) :
    ∃ v : (ℕ → Bool) → Set OmegaOne, (∀ b, IsSolution (range F) C (v b)) ∧
      (∀ b n, F n ∈ v b ↔ b n = true) ∧ ∀ a, Measurable fun b ↦ a ∈ v b := by
  let step (b : ℕ → Bool) (a : OmegaOne) (f : ∀ c < a, Prop) : Prop :=
    (∃ n, F n = a ∧ b n = true) ∨ a ∉ range F ∧ ∃ c, ∃ hc : c < a, C c a ∧ ¬ f c hc
  let v (b : ℕ → Bool) : Set OmegaOne := {a | wellFounded_lt.fix (step b) a}
  have hv (b : ℕ → Bool) (a : OmegaOne) : a ∈ v b ↔
      (∃ n, F n = a ∧ b n = true) ∨ a ∉ range F ∧ ∃ c < a, C c a ∧ c ∉ v b := by
    refine (iff_of_eq (wellFounded_lt.fix_eq (step b) a)).trans (or_congr_right
      (and_congr_right fun _ ↦ exists_congr fun c ↦ ?_))
    exact ⟨fun ⟨h, h'⟩ ↦ ⟨h, h'⟩, fun ⟨h, h'⟩ ↦ ⟨h, h'⟩⟩
  refine ⟨v, fun b a ha ↦ ?_, fun b n ↦ ?_, fun a ↦ ?_⟩
  · rw [hv]
    exact ⟨fun h ↦ h.elim (fun ⟨n, hn, _⟩ ↦ (ha ⟨n, hn⟩).elim) And.right, fun h ↦ Or.inr ⟨ha, h⟩⟩
  · rw [hv]
    constructor
    · rintro (⟨m, hm, h⟩ | ⟨h, -⟩)
      exacts [hF hm ▸ h, (h ⟨n, rfl⟩).elim]
    · exact fun h ↦ Or.inl ⟨n, rfl, h⟩
  · induction a using WellFoundedLT.induction with
    | ind a ih =>
      simp only [hv _ a]
      exact (Measurable.exists fun n ↦
        measurable_const.and (measurable_eq (measurable_pi_apply n) true)).or
          (measurable_const.and (measurable_exists_mem (countable_Iio a) fun c hc ↦
            measurable_const.and (ih c hc).not))

/-- A solution is determined by its members in the range of `F`. -/
private theorem IsSolution.eq {C : OmegaOne → OmegaOne → Prop} {v v' : Set OmegaOne}
    (h : IsSolution (range F) C v) (h' : IsSolution (range F) C v')
    (hv : ∀ n, F n ∈ v ↔ F n ∈ v') : v = v' := by
  ext a
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    by_cases ha : a ∈ range F
    · obtain ⟨n, rfl⟩ := ha
      exact hv n
    · rw [h a ha, h' a ha]
      exact exists_congr fun c ↦ and_congr_right fun hc ↦ and_congr_right fun _ ↦ (ih c hc).not

/-! ### Codes of Borel sets -/

/-- Whenever `v` is given by `b` and solves the equations between `l` and `t`, the ordinal `t`
belongs to `v` if and only if `b` belongs to `B`. -/
private def Computes (F : ℕ → OmegaOne) (C : OmegaOne → OmegaOne → Prop) (l t : OmegaOne)
    (B : Set (ℕ → Bool)) : Prop :=
  ∀ (v : Set OmegaOne) (b : ℕ → Bool), (∀ n, F n ∈ v ↔ b n = true) →
    (∀ a, l ≤ a → a ≤ t → (a ∈ v ↔ ∃ c < a, C c a ∧ c ∉ v)) → (t ∈ v ↔ b ∈ B)

private theorem Computes.congr {C C' : OmegaOne → OmegaOne → Prop} {l t : OmegaOne}
    {B : Set (ℕ → Bool)} (h : Computes F C l t B)
    (hC : ∀ c a, l ≤ a → a ≤ t → (C c a ↔ C' c a)) : Computes F C' l t B :=
  fun v b hb hv ↦ h v b hb fun a hl ht ↦ (hv a hl ht).trans (by simp only [hC _ a hl ht])

/-- The set `B` has codes beyond each ordinal from `p` on. -/
private def HasCodes (F : ℕ → OmegaOne) (p : OmegaOne) (B : Set (ℕ → Bool)) : Prop :=
  ∀ l, p ≤ l → ∃ t, l ≤ t ∧ ∃ C, Computes F C l t B

/-- Codes of the members of a sequence can be arranged one after the other. -/
private theorem exists_glued {p : OmegaOne} {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hI : ∀ i : I, (Iio i).Countable) {B : I → Set (ℕ → Bool)} (hB : ∀ i, HasCodes F p (B i))
    {l₀ : OmegaOne} (hl₀ : p ≤ l₀) :
    ∃ (l t : I → OmegaOne) (C : OmegaOne → OmegaOne → Prop),
      ∀ i, l₀ ≤ l i ∧ l i ≤ t i ∧ Computes F C (l i) (t i) (B i) := by
  choose! T hT K hK using hB
  have hbd (s : Set OmegaOne) : ∃ b, l₀ ≤ b ∧ (s.Countable → ∀ x ∈ s, x < b) := by
    by_cases hs : s.Countable
    · obtain ⟨b, hb⟩ := exists_bound_of_countable (hs.insert l₀)
      exact ⟨b, (hb (mem_insert _ _)).le, fun _ x hx ↦ hb (mem_insert_of_mem _ hx)⟩
    · exact ⟨l₀, le_rfl, fun h ↦ (hs h).elim⟩
  choose bd hbd₀ hbd using hbd
  let step (i : I) (f : ∀ j < i, OmegaOne) : OmegaOne :=
    T i (bd (range fun j : Iio i ↦ f j j.property))
  let t : I → OmegaOne := wellFounded_lt.fix step
  let l (i : I) : OmegaOne := bd (range fun j : Iio i ↦ t j)
  have ht (i : I) : t i = T i (l i) := wellFounded_lt.fix_eq step i
  have hl₀' (i : I) : p ≤ l i := hl₀.trans (hbd₀ _)
  have hlt (i : I) : l i ≤ t i := ht i ▸ hT i _ (hl₀' i)
  have hsep {j i : I} (hij : j < i) : t j < l i := by
    have := (hI i).to_subtype
    exact hbd _ (countable_range _) _ ⟨⟨j, hij⟩, rfl⟩
  refine ⟨l, t, fun c a ↦ ∃ i, l i ≤ a ∧ a ≤ t i ∧ K i (l i) c a, fun i ↦ ⟨hbd₀ _, hlt i, ?_⟩⟩
  have h := hK i (l i) (hl₀' i)
  rw [← ht i] at h
  refine h.congr fun c a hla hat ↦ ⟨fun h ↦ ⟨i, hla, hat, h⟩, ?_⟩
  rintro ⟨j, hj, hj', h⟩
  rcases lt_trichotomy i j with hij | rfl | hij
  · exact ((hat.trans_lt (hsep hij)).not_ge hj).elim
  · exact h
  · exact ((hj'.trans_lt (hsep hij)).not_ge hla).elim

/-- The set of the reals which fail to belong to some `B i` has a code if the sets `B i` have
codes. -/
private theorem hasCodes_iUnion_compl {p : OmegaOne} {B : ℕ → Set (ℕ → Bool)}
    (hB : ∀ i, HasCodes F p (B i)) : HasCodes F p (⋃ i, (B i)ᶜ) := by
  classical
  intro l₀ hl₀
  obtain ⟨l, t, C, h⟩ := exists_glued (fun i : ℕ ↦ (finite_Iio i).countable) hB hl₀
  obtain ⟨u, hu⟩ := exists_bound_of_countable (countable_range t)
  have hu (i : ℕ) : t i < u := hu (mem_range_self i)
  refine ⟨u, ((h 0).1.trans (h 0).2.1).trans (hu 0).le,
    fun c a ↦ if a = u then ∃ i, c = t i else C c a, fun v b hb hv ↦ ?_⟩
  have key (i : ℕ) : t i ∈ v ↔ b ∈ B i := by
    refine (h i).2.2 v b hb fun a hla hat ↦ ?_
    have hau := hat.trans_lt (hu i)
    simpa only [ite_eq_right hau.ne] using hv a ((h i).1.trans hla) hau.le
  rw [hv u (((h 0).1.trans (h 0).2.1).trans (hu 0).le) le_rfl]
  simp only [ite_true, mem_iUnion, mem_compl_iff]
  constructor
  · rintro ⟨_, -, ⟨i, rfl⟩, hi⟩
    exact ⟨i, (key i).not.mp hi⟩
  · rintro ⟨i, hi⟩
    exact ⟨t i, hu i, ⟨i, rfl⟩, (key i).not.mpr hi⟩

private theorem HasCodes.compl {p : OmegaOne} {B : Set (ℕ → Bool)} (hB : HasCodes F p B) :
    HasCodes F p Bᶜ := by
  have h := hasCodes_iUnion_compl fun _ : ℕ ↦ hB
  rwa [iUnion_const] at h

/-- Each Borel set has codes. -/
private theorem hasCodes_of_measurableSet {p : OmegaOne} (hp : range F ⊆ Iio p)
    {B : Set (ℕ → Bool)} (hB : MeasurableSet B) : HasCodes F p B := by
  let m : MeasurableSpace (ℕ → Bool) :=
    { MeasurableSet' := HasCodes F p
      measurableSet_empty := fun l _ ↦ ⟨l, le_rfl, fun _ _ ↦ False, fun v b _ hv ↦ by
        simpa using hv l le_rfl le_rfl⟩
      measurableSet_compl := fun _ ↦ HasCodes.compl
      measurableSet_iUnion := fun B hB ↦ by
        simpa using hasCodes_iUnion_compl fun i ↦ (hB i).compl }
  suffices h : MeasurableSpace.pi ≤ m from h B hB
  refine iSup_le fun n ↦ measurable_iff_comap_le.mp ?_
  refine measurable_to_bool ?_
  have h : HasCodes F p {b | b n = true}ᶜ := fun l hl ↦
    ⟨l, le_rfl, fun c _ ↦ c = F n, fun v b hb hv ↦ by
      rw [hv l le_rfl le_rfl, mem_compl_iff, mem_ofPred_eq, ← hb n]
      constructor
      · rintro ⟨_, -, rfl, h⟩
        exact h
      · exact fun h ↦ ⟨_, (hp (mem_range_self n)).trans_le hl, rfl, h⟩⟩
  have h' := h.compl
  rw [compl_compl] at h'
  exact h'

/-! ### The principle -/

/-- **Borel guesses are missed** if and only if, for each system of equations on `ω₁` and each
function `f`, some set `A` of countable ordinals is different from the preimages under `f` of all
solutions of the system. -/
theorem borelGuessesMissed_iff (hF : Function.Injective F) : BorelGuessesMissed ↔
    ∀ (C : OmegaOne → OmegaOne → Prop) (f : OmegaOne → OmegaOne), ∃ A : Set OmegaOne,
      ∀ v, IsSolution (range F) C v → ∃ γ, ¬ (γ ∈ A ↔ f γ ∈ v) := by
  classical
  constructor
  · intro h C f
    obtain ⟨v, hv, hvF, hvm⟩ := exists_solution hF C
    obtain ⟨g, hg⟩ := h (fun γ ↦ {b | f γ ∈ v b}) fun γ ↦ measurableSet_setOfPred.mpr (hvm _)
    refine ⟨{γ | g γ = true}, fun w hw ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := hg fun n ↦ decide (F n ∈ w)
    have he : w = v fun n ↦ decide (F n ∈ w) := hw.eq (hv _) fun n ↦ by simp [hvF]
    refine ⟨γ, fun h' ↦ hγ (h'.trans ?_)⟩
    exact (Set.ext_iff.mp he (f γ))
  · intro h A hA
    obtain ⟨p, hp⟩ := exists_bound_of_countable (countable_range F)
    obtain ⟨l, t, C, hC⟩ := exists_glued (fun i ↦ countable_Iio i)
      (fun γ ↦ hasCodes_of_measurableSet hp (hA γ)) (le_refl p)
    obtain ⟨S, hS⟩ := h C t
    obtain ⟨v, hv, hvF, -⟩ := exists_solution hF C
    refine ⟨fun γ ↦ decide (γ ∈ S), fun b ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := hS (v b) (hv b)
    refine ⟨γ, fun h' ↦ hγ ((decide_eq_true_iff.symm.trans h').trans ?_)⟩
    exact ((hC γ).2.2 (v b) b (hvF b) fun a hla _ ↦
      hv b a fun ha ↦ (hp ha).not_ge ((hC γ).1.trans hla)).symm

end TopologyByExample.BorelGuesses
