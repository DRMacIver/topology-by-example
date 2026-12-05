import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_D_UP1_UP2
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the family `ℬ` of 8.1.18, the entourages of the diagonal of the form
-- `{(x,y) : ρ(x,y) < 1/2^i}` with `ρ ∈ 𝒫` and `i ≥ 1`. Only this item uses it.
/-- Engelking 8.1.18 (local): the family of entourages `{(x,y) : ρ(x,y) < 1/2^i}` with `ρ ∈ 𝒫`
and `i = 1, 2, …`, restricted to entourages of the diagonal. -/
def pseudometricBase {X : Type u} (P : Set (X → X → ℝ)) : Set (Set (X × X)) :=
  {V | IsDiagEntourage V ∧ ∃ ρ ∈ P, ∃ i : ℕ, 1 ≤ i ∧ V = pseudoEntourage ρ i}

/-- The entourage `{(x,y) : ρ(x,y) < 1/2^i}` of a pseudometric is an entourage of the diagonal. -/
private lemma diag_pseudoEntourage {X : Type u} {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  refine ⟨?_, ?_⟩
  · intro p hp
    have hab : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [← hab, hρ.1 p.1]
    positivity
  · ext ⟨a, b⟩
    show ρ b a < 1 / (2 : ℝ) ^ i ↔ ρ a b < 1 / (2 : ℝ) ^ i
    rw [hρ.2.2.1 a b]

/-- Larger exponents give smaller numbers `1/2^i`. -/
private lemma one_div_two_pow_le {i j : ℕ} (h : i ≤ j) : (1 : ℝ) / 2 ^ j ≤ 1 / 2 ^ i :=
  one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) h)

/-- Every positive real is above some `1/2^i` with `i ≥ 1`. -/
private lemma exists_nat_one_div_two_pow_lt {d : ℝ} (hd : 0 < d) :
    ∃ i : ℕ, 1 ≤ i ∧ 1 / (2 : ℝ) ^ i < d := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hd (by norm_num : (1 / 2 : ℝ) < 1)
  refine ⟨n + 1, by omega, ?_⟩
  have h1 : (1 : ℝ) / 2 ^ (n + 1) = (1 / 2) ^ n * (1 / 2) := by
    rw [← pow_succ, one_div_pow]
  have h0 : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
  rw [h1]
  linarith

/-- Membership in the generated family, from a member `ρ ∈ 𝒫` and an index `i ≥ 1`. -/
private lemma mem_uniformityOfPseudometrics_of {X : Type u} {P : Set (X → X → ℝ)}
    (hpm : ∀ ρ ∈ P, IsPseudometric ρ) {ρ : X → X → ℝ} (hρ : ρ ∈ P) {i : ℕ} (hi : 1 ≤ i)
    {V : Set (X × X)} (hV : pseudoEntourage ρ i ⊆ V) (hdV : IsDiagEntourage V) :
    V ∈ uniformityOfPseudometrics P :=
  ⟨hdV, ρ, hρ, i, hi, diag_pseudoEntourage (hpm ρ hρ) i, hV⟩

/-- The generated family is a uniformity when `𝒫` is non-empty, has (UP1)-(UP2) and consists of
pseudometrics. -/
private lemma isUniformity_of_pseudometrics {X : Type u} (P : Set (X → X → ℝ))
    (hP : IsUniformPseudometricFamily P) (hpm : ∀ ρ ∈ P, IsPseudometric ρ) (hne : P.Nonempty) :
    IsUniformity (uniformityOfPseudometrics P) := by
  obtain ⟨ρ0, hρ0⟩ := hne
  refine ⟨⟨pseudoEntourage ρ0 1, mem_uniformityOfPseudometrics_of hpm hρ0 le_rfl subset_rfl
    (diag_pseudoEntourage (hpm ρ0 hρ0) 1)⟩, ?_, ?_, ?_, ?_, ?_⟩
  · rintro V ⟨hd, -⟩
    exact hd
  · rintro V ⟨hdV, ρ, hρ, i, hi, -, hsub⟩ W hW hVW
    exact mem_uniformityOfPseudometrics_of hpm hρ hi (hsub.trans hVW) hW
  · rintro V₁ ⟨hd1, ρ1, h1P, i1, hi1, -, hs1⟩ V₂ ⟨hd2, ρ2, h2P, i2, hi2, -, hs2⟩
    have hmaxP := hP.up1 ρ1 h1P ρ2 h2P
    refine ⟨hd1.inter hd2, fun x y => max (ρ1 x y) (ρ2 x y), hmaxP, i1 + i2, by omega,
      diag_pseudoEntourage (hpm _ hmaxP) _, ?_⟩
    rintro ⟨x, y⟩ hp
    have hp' : max (ρ1 x y) (ρ2 x y) < 1 / (2 : ℝ) ^ (i1 + i2) := hp
    have hlt : max (ρ1 x y) (ρ2 x y) < 1 / (2 : ℝ) ^ i1 :=
      lt_of_lt_of_le hp' (one_div_two_pow_le (by omega))
    have hlt' : max (ρ1 x y) (ρ2 x y) < 1 / (2 : ℝ) ^ i2 :=
      lt_of_lt_of_le hp' (one_div_two_pow_le (by omega))
    exact ⟨hs1 (lt_of_le_of_lt (le_max_left _ _) hlt), hs2 (lt_of_le_of_lt (le_max_right _ _) hlt')⟩
  · rintro V ⟨hdV, ρ, hρ, i, hi, -, hsub⟩
    refine ⟨pseudoEntourage ρ (i + 1),
      mem_uniformityOfPseudometrics_of hpm hρ (by omega) subset_rfl
        (diag_pseudoEntourage (hpm ρ hρ) (i + 1)), ?_⟩
    rintro ⟨x, z⟩ ⟨y, h1, h2⟩
    apply hsub
    have h1' : ρ x y < 1 / (2 : ℝ) ^ (i + 1) := h1
    have h2' : ρ y z < 1 / (2 : ℝ) ^ (i + 1) := h2
    have htri := (hpm ρ hρ).2.2.2 x y z
    have hhalf : (1 : ℝ) / 2 ^ (i + 1) * 2 = 1 / 2 ^ i := by
      rw [pow_succ]
      field_simp
    show ρ x z < 1 / (2 : ℝ) ^ i
    linarith
  · apply Subset.antisymm
    · intro p hp
      rcases p with ⟨x, y⟩
      by_contra hnot
      have hxy : x ≠ y := fun h => hnot (show x = y from h)
      obtain ⟨ρ, hρ, hpos⟩ := hP.up2 x y hxy
      obtain ⟨i, hi, hlt⟩ := exists_nat_one_div_two_pow_lt hpos
      have hV := mem_uniformityOfPseudometrics_of hpm hρ hi subset_rfl
        (diag_pseudoEntourage (hpm ρ hρ) i)
      have h2 : ρ x y < 1 / (2 : ℝ) ^ i := Set.mem_sInter.1 hp _ hV
      linarith
    · intro p hp V hV
      exact hV.1.1 hp

/-- Engelking 8.1.18, first claim: the family `ℬ` lies in `𝒟_X`. -/
theorem pseudometricBase_subset_diagEntourages {X : Type u} (P : Set (X → X → ℝ))
    (hP : IsUniformPseudometricFamily P) (hpm : ∀ ρ ∈ P, IsPseudometric ρ) :
    pseudometricBase P ⊆ diagEntourages X := by
  have _hP := hP
  have _hpm := hpm
  rintro V ⟨hdV, -⟩
  exact hdV

/-- Engelking 8.1.18, first claim: the uniformity generated by a family of pseudometrics with
(UP1)-(UP2) is a uniformity on the set `X`. The family is assumed non-empty (decision D7): for
`𝒫 = ∅` the generated family is empty, and a uniformity must be non-empty, whatever `X` is. -/
theorem isUniformity_uniformityOfPseudometrics {X : Type u} (P : Set (X → X → ℝ))
    (hP : IsUniformPseudometricFamily P) (hpm : ∀ ρ ∈ P, IsPseudometric ρ) (hne : P.Nonempty) :
    IsUniformity (uniformityOfPseudometrics P) :=
  isUniformity_of_pseudometrics P hP hpm hne

/-- Engelking 8.1.18, first claim: the family `ℬ` is a base for the uniformity generated by
the family `𝒫` of pseudometrics. -/
theorem isBaseForUniformity_pseudometricBase {X : Type u} (P : Set (X → X → ℝ))
    (hP : IsUniformPseudometricFamily P) (hpm : ∀ ρ ∈ P, IsPseudometric ρ) :
    IsBaseForUniformity (uniformityOfPseudometrics P) (pseudometricBase P) := by
  have _hP := hP
  refine ⟨?_, ?_⟩
  · rintro V ⟨hdV, ρ, hρ, i, hi, rfl⟩
    exact mem_uniformityOfPseudometrics_of hpm hρ hi subset_rfl hdV
  · rintro V ⟨hdV, ρ, hρ, i, hi, -, hsub⟩
    exact ⟨pseudoEntourage ρ i, ⟨diag_pseudoEntourage (hpm ρ hρ) i, ρ, hρ, i, hi, rfl⟩, hsub⟩

/-- Engelking 8.1.18, second claim: every pseudometric of the family `𝒫` is uniform with respect
to the uniformity generated by `𝒫`. -/
theorem isUniformPseudometric_of_mem_uniformityOfPseudometrics {X : Type u}
    (P : Set (X → X → ℝ)) (hP : IsUniformPseudometricFamily P) (hpm : ∀ ρ ∈ P, IsPseudometric ρ)
    {ρ : X → X → ℝ} (hρ : ρ ∈ P) :
    IsUniformPseudometric (uniformityOfPseudometrics P) ρ := by
  have _hP := hP
  refine ⟨hpm ρ hρ, fun ε hε => ?_⟩
  obtain ⟨i, hi, hlt⟩ := exists_nat_one_div_two_pow_lt hε
  refine ⟨pseudoEntourage ρ i,
    mem_uniformityOfPseudometrics_of hpm hρ hi subset_rfl (diag_pseudoEntourage (hpm ρ hρ) i),
    fun x y hxy => lt_trans (show ρ x y < 1 / (2 : ℝ) ^ i from hxy) hlt⟩

/-- Engelking 8.1.18, third claim: if `X` is a topological space, the pseudometrics of `𝒫` are
continuous on `X × X`, and points are separated from non-empty closed sets by some member of `𝒫`
(the infimum of the distances to the set is positive), then the uniformity generated by `𝒫` is a
uniformity on the space `X`. The family is assumed non-empty (decision D7): for `𝒫 = ∅` the
generated family is empty, which is not a uniformity, and the separation hypothesis is vacuous
when `X` has no non-empty closed set avoiding a point, so it does not rule this out. -/
theorem isUniformityOnSpace_uniformityOfPseudometrics {X : Type u} [TopologicalSpace X]
    (P : Set (X → X → ℝ)) (hP : IsUniformPseudometricFamily P) (hpm : ∀ ρ ∈ P, IsPseudometric ρ)
    (hne : P.Nonempty) (hcont : ∀ ρ ∈ P, Continuous (fun p : X × X => ρ p.1 p.2))
    (hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ ρ ∈ P, 0 < sInf ((fun a => ρ x a) '' A)) :
    IsUniformityOnSpace X (uniformityOfPseudometrics P) := by
  refine ⟨isUniformity_of_pseudometrics P hP hpm hne, ?_⟩
  intro G
  constructor
  · intro hG x hx
    by_cases hA : Gᶜ.Nonempty
    · obtain ⟨ρ, hρ, hpos⟩ := hsep x Gᶜ hA hG.isClosed_compl (fun h => h hx)
      obtain ⟨i, hi, hlt⟩ := exists_nat_one_div_two_pow_lt hpos
      refine ⟨pseudoEntourage ρ i,
        mem_uniformityOfPseudometrics_of hpm hρ hi subset_rfl (diag_pseudoEntourage (hpm ρ hρ) i),
        ?_⟩
      intro y hy
      by_contra hyG
      have hyA : y ∈ Gᶜ := hyG
      have hy' : ρ x y < 1 / (2 : ℝ) ^ i := hy
      have hle : sInf ((fun a => ρ x a) '' Gᶜ) ≤ ρ x y :=
        csInf_le ⟨0, by rintro _ ⟨a, -, rfl⟩; exact (hpm ρ hρ).2.1 x a⟩ ⟨y, hyA, rfl⟩
      linarith
    · obtain ⟨ρ, hρ⟩ := hne
      refine ⟨pseudoEntourage ρ 1,
        mem_uniformityOfPseudometrics_of hpm hρ le_rfl subset_rfl (diag_pseudoEntourage (hpm ρ hρ) 1),
        ?_⟩
      intro y _
      by_contra hyG
      exact hA ⟨y, hyG⟩
  · intro hG
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨V, hV, hballG⟩ := hG x hx
    obtain ⟨-, ρ, hρ, i, hi, -, hsub⟩ := hV
    have hcx : Continuous (fun y : X => ρ x y) :=
      (hcont ρ hρ).comp (continuous_const.prodMk continuous_id)
    refine ⟨{y | ρ x y < 1 / (2 : ℝ) ^ i}, ?_, isOpen_lt hcx continuous_const, ?_⟩
    · intro y hy
      apply hballG
      exact hsub hy
    · show ρ x x < 1 / (2 : ℝ) ^ i
      rw [(hpm ρ hρ).1 x]
      positivity

end Engelking
