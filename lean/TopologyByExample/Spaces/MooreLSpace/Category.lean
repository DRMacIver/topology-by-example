/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
import TopologyByExample.Spaces.TightSigma.Sequences

/-!
# Convergence and category in Moore's L-space

The points of the space have countable supports, so the space is Fréchet–Urysohn. It is
not Baire. For each `δ` the points above `δ` are covered by the closed sets on which the
oscillation count at `δ` is bounded. If the space were Baire, there would be a nonempty
open set of points above `δ` with bounded oscillation count at `δ`. The Δ-system lemma,
Kronecker's theorem and the oscillation hypothesis, applied to these open sets with `δ`
added to the coordinates, give a point of one of them with a larger count.

The first two points form an open set, as there are no oscillations at the ordinal one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

variable (z : Ω → UnitAddCircle) (c : Ω → Ω → ℕ)

/-- The points of the circle power have countable supports. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace (MooreSpace z c) := by
  let P (x : Ω → UnitAddCircle) : Prop := (Function.support x).Countable
  have : FrechetUrysohnSpace {x // P x} := TightSigma.frechet_of_support fun _ h ↦ h
  have hP (x : MooreSpace z c) : P (embed z c x) := by
    refine (OmegaOne.countable_Iio x.toΩ).mono fun α hα ↦ ?_
    by_contra h
    exact hα (ite_eq_right h)
  let j (x : MooreSpace z c) : {x // P x} := ⟨embed z c x, hP x⟩
  have hj : IsInducing j := IsInducing.of_comp
    ((isInducing_embed z c).continuous.subtype_mk _) continuous_subtypeVal (isInducing_embed z c)
  exact hj.frechetUrysohnSpace

/-- Points above `δ` in a Baire space include an open set with bounded counts at `δ`. -/
private theorem exists_bounded_open (hz : LinearIndependent ℤ z) [BaireSpace (MooreSpace z c)]
    (δ : Ω) : ∃ (n : ℕ) (x : MooreSpace z c) (U : Set (MooreSpace z c)), IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, δ < y.toΩ ∧ c δ y.toΩ ≤ n := by
  have hcont : Continuous fun y : MooreSpace z c ↦ embed z c y δ :=
    (continuous_apply δ).comp (isInducing_embed z c).continuous
  let T (n : ℕ) : Set UnitAddCircle := insert 0 ((fun j : ℕ ↦ (j + 1) • z δ) '' Iic n)
  let F (n : ℕ) : Set (MooreSpace z c) := {y | embed z c y δ ∈ T n}
  have hF (n) : IsClosed (F n) :=
    (((finite_Iic n).image _).insert 0).isClosed.preimage hcont
  have hcov : ⋃ n, F n = univ := by
    refine eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨c δ y.toΩ, ?_⟩
    change point z c y.toΩ δ ∈ T (c δ y.toΩ)
    by_cases h : δ < y.toΩ
    · exact Or.inr ⟨_, mem_Iic.mpr le_rfl, (ite_eq_left h).symm⟩
    · exact Or.inl (ite_eq_right h)
  have hO : IsOpen {y : MooreSpace z c | embed z c y δ ≠ 0} :=
    isOpen_ne_fun hcont continuous_const
  have hne (y : MooreSpace z c) : embed z c y δ ≠ 0 ↔ δ < y.toΩ := by
    change point z c y.toΩ δ ≠ 0 ↔ _
    by_cases h : δ < y.toΩ
    · simpa [point, h] using nsmul_ne_zero_of_linearIndependent hz δ (Nat.succ_ne_zero _)
    · simp [point, h]
  obtain ⟨x, hx, hi⟩ := (dense_iUnion_interior_of_closed hF hcov).inter_open_nonempty _ hO
    ⟨⟨succ δ⟩, (hne _).mpr (lt_succ δ)⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hi
  refine ⟨n, x, _, hO.inter isOpen_interior, ⟨hx, hn⟩, fun y hy ↦ ?_⟩
  have hlt := (hne y).mp hy.1
  refine ⟨hlt, ?_⟩
  rcases interior_subset hy.2 with h | ⟨j, hj, h⟩
  · exact absurd h hy.1
  · have h' : (j + 1) • z δ = (c δ y.toΩ + 1) • z δ := h.trans (ite_eq_left hlt)
    have hinj : Function.Injective fun m : ℕ ↦ m • z δ := by
      intro m m' hm
      wlog hle : m ≤ m' generalizing m m'
      · exact (this hm.symm (le_of_not_ge hle)).symm
      by_contra hne'
      have hs : (m' - m) • z δ + m • z δ = m • z δ := by
        rw [← add_nsmul, Nat.sub_add_cancel hle]
        exact hm.symm
      exact nsmul_ne_zero_of_linearIndependent hz δ (Nat.sub_ne_zero_of_lt
        (lt_of_le_of_ne hle hne')) (add_eq_right.mp hs)
    have := hinj h'
    have hj' : j ≤ n := hj
    omega

/-- The space is not Baire. -/
theorem not_baireSpace (hz : LinearIndependent ℤ z) (hc : OscHypothesis c)
    (hK : UniformKronecker) : ¬BaireSpace (MooreSpace z c) := by
  intro _
  choose n x U hUo hxU hUn using exists_bounded_open z c hz
  let β : Ω → Ω := fun ξ ↦ (x ξ).toΩ
  have hβ (ξ) : ξ < β ξ := (hUn ξ _ (hxU ξ)).1
  -- Basic neighbourhoods.
  have hbasic : ∀ ξ, ∃ (F : Finset Ω) (V : Ω → Set UnitAddCircle),
      (∀ α ∈ F, V α ∈ countableBasis UnitAddCircle ∧ point z c (β ξ) α ∈ V α) ∧
      ∀ y : MooreSpace z c, (∀ α ∈ F, point z c y.toΩ α ∈ V α) → y ∈ U ξ := fun ξ ↦ by
    obtain ⟨U', hU'o, hU'⟩ := isOpen_induced_iff.mp (hUo ξ)
    have hx' : point z c (β ξ) ∈ U' := by
      have := hxU ξ
      rw [← hU'] at this
      exact this
    obtain ⟨F, V, hFV, hsub⟩ := exists_basic_nhds hU'o hx'
    refine ⟨F, V, hFV, fun y hy ↦ ?_⟩
    rw [← hU']
    exact hsub hy
  choose F V hFV hFU using hbasic
  -- The Δ-system.
  let G : Ω → Finset Ω := fun ξ ↦ insert ξ (F ξ)
  have hG : ∀ ξ, ξ ∈ G ξ := fun ξ ↦ Finset.mem_insert_self _ _
  have hGunc : ¬(G '' univ).Countable := fun hcount ↦ by
    have : (univ : Set Ω).Countable := (hcount.biUnion fun t _ ↦ t.finite_toSet.countable).mono
      fun ξ _ ↦ mem_biUnion (mem_image_of_mem G (mem_univ ξ)) (hG ξ)
    exact not_countable (countable_univ_iff.mp this)
  obtain ⟨S₀, -, hS₀, hG₀⟩ := exists_injOn_not_bddAbove G hGunc
  obtain ⟨S₁, -, hS₁, R, hR⟩ := exists_indexed_deltaSystem hS₀ G hG₀
  let S₁' := S₁ \ (R : Set Ω)
  have hS₁' : ¬BddAbove S₁' := not_bddAbove_diff hS₁ R.finite_toSet.countable
  have hRF : ∀ ξ ∈ S₁', R ⊆ F ξ := fun ξ hξ r hr ↦ by
    obtain ⟨η, hη, hne⟩ : ∃ η ∈ S₁', η ≠ ξ := by
      by_contra! h
      exact hS₁' ⟨ξ, fun η hη ↦ (h η hη).le⟩
    have hrG : r ∈ G ξ := by
      rw [← hR ξ hξ.1 η hη.1 hne.symm] at hr
      exact (Finset.mem_inter.mp hr).1
    rcases Finset.mem_insert.mp hrG with h | h
    · exact absurd (h ▸ hr) hξ.2
    · exact h
  have hdisj : ∀ ξ ∈ S₁', ∀ η ∈ S₁', ∀ y, y ∈ G ξ \ R → y ∈ G η \ R → ξ = η := by
    intro ξ hξ η hη y hyξ hyη
    by_contra hne
    have : y ∈ G ξ ∩ G η := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hyξ).1,
      (Finset.mem_sdiff.mp hyη).1⟩
    rw [hR ξ hξ.1 η hη.1 hne] at this
    exact (Finset.mem_sdiff.mp hyξ).2 this
  -- Pigeonholes on the size, the bound on the counts and the root basis sets.
  obtain ⟨⟨k, M⟩, hS₂⟩ := exists_not_bddAbove_fiber hS₁' fun ξ ↦ ((G ξ \ R).card, n ξ)
  let S₂ := S₁' ∩ (fun ξ ↦ ((G ξ \ R).card, n ξ)) ⁻¹' {(k, M)}
  have hcard : ∀ ξ ∈ S₂, (G ξ \ R).card = k ∧ n ξ = M := fun ξ hξ ↦ Prod.mk.inj hξ.2
  obtain ⟨Vr, -, hS₃⟩ := exists_not_bddAbove_fiber_of_mapsTo hS₂ (f := fun ξ (r : R) ↦ V ξ r)
    (countable_pi fun _ ↦ countable_countableBasis UnitAddCircle)
    (fun ξ hξ r ↦ (hFV ξ r (hRF ξ hξ.1 r.property)).1)
  let S₃ := S₂ ∩ (fun ξ (r : R) ↦ V ξ r) ⁻¹' {Vr}
  have hVr : ∀ ξ ∈ S₃, ∀ r (hr : r ∈ R), V ξ r = Vr ⟨r, hr⟩ := fun ξ hξ r hr ↦
    congrFun hξ.2 ⟨r, hr⟩
  -- The enumeration of the coordinates outside the root.
  let a : Ω → Fin k → Ω := fun ξ i ↦
    if h : (G ξ \ R).card = k then (G ξ \ R).orderEmbOfFin h i else ⊥
  have ha : ∀ ξ ∈ S₂, Function.Injective (a ξ) ∧ ∀ y, y ∈ G ξ \ R ↔ ∃ i, a ξ i = y := by
    intro ξ hξ
    have h : (G ξ \ R).card = k := (hcard ξ hξ).1
    have : a ξ = (G ξ \ R).orderEmbOfFin h := funext fun i ↦ dite_eq_left h
    rw [this]
    refine ⟨(G ξ \ R).orderEmbOfFin h |>.injective, fun y ↦ ?_⟩
    rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ h]
    rfl
  -- Kronecker bounds.
  have hkr : ∀ ξ ∈ S₃, ∃ N : ℕ, ∀ u : Fin k → UnitAddCircle, ∃ m ≤ N,
      u + m • (z ∘ a ξ) ∈ Set.pi {i | a ξ i ∈ F ξ} fun i ↦ V ξ (a ξ i) := by
    intro ξ hξ
    refine hK k (z ∘ a ξ) (hz.comp _ (ha ξ hξ.1).1) _
      (isOpen_set_pi (Set.toFinite _) fun i hi ↦ isOpen_of_mem_countableBasis (hFV ξ _ hi).1)
      ⟨fun i ↦ point z c (β ξ) (a ξ i), fun i hi ↦ (hFV ξ _ hi).2⟩
  choose! N hN using hkr
  obtain ⟨N₀, hS₄⟩ := exists_not_bddAbove_fiber hS₃ N
  let S₄ := S₃ ∩ N ⁻¹' {N₀}
  have hfail : ∀ γ, (S₄ ∩ {ξ | ¬∀ y ∈ G ξ \ R, γ < y}).Countable := by
    intro γ
    refine ((OmegaOne.countable_Iic γ).biUnion fun y _ ↦
      (show {ξ | ξ ∈ S₁' ∧ y ∈ G ξ \ R}.Subsingleton from
        fun ξ hξ η hη ↦ hdisj ξ hξ.1 η hη.1 y hξ.2 hη.2).countable).mono ?_
    rintro ξ ⟨hξ, hfa⟩
    simp only [mem_ofPred_eq, not_forall, not_lt] at hfa
    obtain ⟨y, hy, hyγ⟩ := hfa
    exact mem_biUnion (x := y) hyγ ⟨hξ.1.1.1, hy⟩
  -- The oscillation hypothesis.
  have hA : ∀ γ, ∃ a' ∈ a '' S₄, ∀ i, γ < a' i := by
    intro γ
    obtain ⟨ξ, hξ, hξ'⟩ := nonempty_of_not_bddAbove (not_bddAbove_diff hS₄ (hfail γ))
    have hP : ∀ y ∈ G ξ \ R, γ < y := by
      by_contra h
      exact hξ' ⟨hξ, h⟩
    exact ⟨a ξ, ⟨ξ, hξ, rfl⟩, fun i ↦ hP _ (((ha ξ hξ.1.1).2 _).mpr ⟨i, rfl⟩)⟩
  have hB : ∀ γ, ∃ b ∈ β '' S₄, γ < b := by
    intro γ
    obtain ⟨ξ, hξ, hξ'⟩ := nonempty_of_not_bddAbove
      (not_bddAbove_diff hS₄ (OmegaOne.countable_Iic γ))
    exact ⟨β ξ, ⟨ξ, hξ, rfl⟩, (not_le.mp hξ').trans (hβ ξ)⟩
  obtain ⟨_, ⟨ξ, hξ, rfl⟩, b, hbB, hab, hcb⟩ :=
    hc k (a '' S₄) (β '' S₄) hA hB (N₀ + (M + 1))
  choose η hη hηb using hbB
  obtain ⟨m, hm, hmW⟩ := hN ξ hξ.1 fun i ↦ (c (a ξ i) (b 0) + 1 + (M + 1)) • z (a ξ i)
  have hNξ : N ξ = N₀ := hξ.2
  rw [hNξ] at hm
  let m' : Fin (N₀ + (M + 1) + 1) := ⟨m + (M + 1), by omega⟩
  have hm' : (m' : ℕ) = m + (M + 1) := rfl
  have hmem : x (η m') ∈ U ξ := by
    refine hFU ξ _ fun α hα ↦ ?_
    change point z c (β (η m')) α ∈ V ξ α
    by_cases hαR : α ∈ R
    · rw [hVr ξ hξ.1 α hαR, ← hVr (η m') (hη m').1 α hαR]
      exact (hFV (η m') α (hRF _ (hη m').1.1.1 hαR)).2
    · obtain ⟨i, rfl⟩ := ((ha ξ hξ.1.1).2 α).mp
        (Finset.mem_sdiff.mpr ⟨Finset.mem_insert_of_mem hα, hαR⟩)
      have hi := hmW i hα
      rw [hηb m']
      simp only [Pi.add_apply, Pi.smul_apply, Function.comp_apply] at hi
      rw [← add_nsmul] at hi
      simp only [point, ite_eq_left (hab i m'), hcb i m', hm']
      convert hi using 2
      omega
  obtain ⟨j, hj⟩ := ((ha ξ hξ.1.1).2 ξ).mp
    (Finset.mem_sdiff.mpr ⟨hG ξ, hξ.1.1.1.2⟩)
  have hle := (hUn ξ _ hmem).2
  have hcount := hcb j m'
  rw [hj, ← hηb m', hm'] at hcount
  have hM := (hcard ξ hξ.1.1).2
  change c ξ (β (η m')) ≤ n ξ at hle
  omega

/-- There are no oscillations at the successor of the least ordinal. -/
theorem osc_succ_bot {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω} (hL : LowerTraceAxioms L) (β : Ω) :
    osc e L (succ ⊥) β = 0 := by
  have hm (x : Ω) (hx : x ∈ (L (succ ⊥) β).sort (· ≤ ·)) : x = ⊥ :=
    le_bot_iff.mp (lt_succ_iff.mp (hL.lt _ β (lt_succ ⊥) x ((Finset.mem_sort _).mp hx)))
  rcases le_or_gt (e (succ ⊥) ⊥) (e β ⊥) with h | h
  · exact oscList_eq_zero_of_le fun x hx ↦ hm x hx ▸ h
  · exact oscList_eq_zero_of_lt fun x hx ↦ hm x hx ▸ h

/-- If the counts at the ordinal one are constant, the least ordinal is an isolated point. -/
theorem isOpen_singleton_bot (hz : LinearIndependent ℤ z) {k : ℕ}
    (h1 : ∀ β, c (succ ⊥) β = k) : IsOpen ({⟨⊥⟩} : Set (MooreSpace z c)) := by
  have hcont (α) : Continuous fun y : MooreSpace z c ↦ embed z c y α :=
    (continuous_apply α).comp (isInducing_embed z c).continuous
  have hset : ({⟨⊥⟩} : Set (MooreSpace z c)) =
      {y | embed z c y (succ ⊥) ≠ (k + 1) • z (succ ⊥)} ∩
        {y | embed z c y ⊥ ≠ (c ⊥ (succ ⊥) + 1) • z ⊥} := by
    ext ⟨β⟩
    change MooreSpace.mk β = ⟨⊥⟩ ↔ point z c β (succ ⊥) ≠ _ ∧ point z c β ⊥ ≠ _
    constructor
    · intro h
      obtain rfl := MooreSpace.mk.inj h
      have hs : ¬succ (⊥ : Ω) < ⊥ := not_lt_bot
      simp only [point, hs, lt_self_iff_false, ↓reduceIte]
      exact ⟨(nsmul_ne_zero_of_linearIndependent hz _ (Nat.succ_ne_zero _)).symm,
        (nsmul_ne_zero_of_linearIndependent hz _ (Nat.succ_ne_zero _)).symm⟩
    · rintro ⟨h2, h3⟩
      congr 1
      by_contra hne
      have hb : ⊥ < β := bot_lt_iff_ne_bot.mpr hne
      rcases (succ_le_of_lt hb).eq_or_lt with rfl | hlt
      · exact h3 (ite_eq_left hb)
      · exact h2 ((ite_eq_left hlt).trans (by rw [h1]))
  rw [hset]
  exact (isOpen_ne_fun (hcont _) continuous_const).inter
    (isOpen_ne_fun (hcont _) continuous_const)

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
