import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_10
import Engelking.Ch8.S8_2.I8_2_3
open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary lemmas about uniformities and metric uniformities -/

/-- The whole space is a member of a uniformity. -/
private lemma i8_2_4_univ_mem {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    (univ : Set (X × X)) ∈ U := by
  obtain ⟨V, hV⟩ := hU.nonempty
  refine hU.up V hV univ ⟨subset_univ _, ?_⟩ (subset_univ _)
  exact Set.eq_univ_of_forall fun _ => trivial

/-- A finite intersection of members of a uniformity is a member. -/
private lemma i8_2_4_finInter_mem {ι : Type*} {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (F : Finset ι) (G : ι → Set (X × X)) (hG : ∀ s, G s ∈ U) :
    {p : X × X | ∀ s ∈ F, p ∈ G s} ∈ U := by
  classical
  refine Finset.induction_on F ?_ ?_
  · simpa using i8_2_4_univ_mem hU
  · intro a F ha ih
    have e : {p : X × X | ∀ s ∈ insert a F, p ∈ G s} =
        G a ∩ {p : X × X | ∀ s ∈ F, p ∈ G s} := by
      ext p
      simp only [Finset.mem_insert, forall_eq_or_imp, mem_inter_iff, Set.mem_ofPred_eq]
    rw [e]
    exact hU.inter _ (hG a) _ ih

/-- Cylinder entourages of a product of diagonal entourages are diagonal entourages. -/
private lemma i8_2_4_cyl_diag {ι : Type*} {Z : ι → Type u} (F : Finset ι)
    (E : ∀ s, Set (Z s × Z s)) (hE : ∀ s, IsDiagEntourage (E s)) :
    IsDiagEntourage {p : (∀ s, Z s) × (∀ s, Z s) | ∀ s ∈ F, (p.1 s, p.2 s) ∈ E s} := by
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    intro s _
    show (p.1 s, p.2 s) ∈ E s
    rw [hp']
    exact (hE s).1 rfl
  · ext p
    exact forall_congr' fun s => imp_congr_right fun _ => isDiag_mem_swap_iff (hE s) _ _

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` of a metric are entourages of the diagonal. -/
private theorem i8_2_4_isDiag_pseudo {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hsymm p.2 p.1]

/-- A diagonal entourage containing `{ρ < 1/2^i}` with `i ≥ 1` lies in the metric uniformity. -/
private theorem i8_2_4_mem_metric_of_sub {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {V : Set (X × X)} (hV : IsDiagEntourage V) {i : ℕ} (hi : 1 ≤ i)
    (hsub : pseudoEntourage ρ i ⊆ V) : V ∈ metricUniformity ρ :=
  ⟨hV, ρ, Set.mem_singleton ρ, i, hi, i8_2_4_isDiag_pseudo hρ i, hsub⟩

/-- `{ρ < 1/2^i}` belongs to the metric uniformity for `i ≥ 1`. -/
private theorem i8_2_4_pseudo_mem_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {i : ℕ} (hi : 1 ≤ i) : pseudoEntourage ρ i ∈ metricUniformity ρ :=
  i8_2_4_mem_metric_of_sub hρ (i8_2_4_isDiag_pseudo hρ i) hi subset_rfl

/-- Members of the metric uniformity contain some `{ρ < 1/2^i}` with `i ≥ 1`. -/
private theorem i8_2_4_exists_sub {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage ρ i ⊆ V := by
  obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  exact ⟨i, hi, hsub⟩

/-- Members of the metric uniformity are entourages of the diagonal. -/
private theorem i8_2_4_isDiag_of_mem {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : IsDiagEntourage V := by
  obtain ⟨hd, _⟩ := hV
  exact hd

/-- The sets `{ρ < 1/2^j}` decrease as `j` grows. -/
private theorem i8_2_4_pseudo_anti {X : Type u} (ρ : X → X → ℝ) {i j : ℕ} (hij : i ≤ j) :
    pseudoEntourage ρ j ⊆ pseudoEntourage ρ i := by
  intro p hp
  have hp' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ j := hp
  have hle : 1 / (2 : ℝ) ^ j ≤ 1 / (2 : ℝ) ^ i :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hij)
  exact lt_of_lt_of_le hp' hle

/-- For a metric `ρ`, `metricUniformity ρ` is a uniformity. -/
private theorem i8_2_4_isUniformity_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) where
  nonempty := ⟨pseudoEntourage ρ 1, i8_2_4_pseudo_mem_metric hρ le_rfl⟩
  diag := fun V hV => i8_2_4_isDiag_of_mem hV
  up := fun V hV W hW hVW => by
    obtain ⟨i, hi, hsub⟩ := i8_2_4_exists_sub hV
    exact i8_2_4_mem_metric_of_sub hρ hW hi (hsub.trans hVW)
  inter := fun V₁ h₁ V₂ h₂ => by
    obtain ⟨i₁, hi₁, hs₁⟩ := i8_2_4_exists_sub h₁
    obtain ⟨i₂, _, hs₂⟩ := i8_2_4_exists_sub h₂
    exact i8_2_4_mem_metric_of_sub hρ
      ((i8_2_4_isDiag_of_mem h₁).inter (i8_2_4_isDiag_of_mem h₂))
      (le_trans hi₁ (le_max_left _ _))
      (subset_inter ((i8_2_4_pseudo_anti ρ (le_max_left i₁ i₂)).trans hs₁)
        ((i8_2_4_pseudo_anti ρ (le_max_right i₁ i₂)).trans hs₂))
  comp := fun V hV => by
    obtain ⟨i, hi, hsub⟩ := i8_2_4_exists_sub hV
    refine ⟨pseudoEntourage ρ (i + 1), i8_2_4_pseudo_mem_metric hρ (by omega), ?_⟩
    intro p hp
    obtain ⟨y, h1, h2⟩ := hp
    have h1' : ρ p.1 y < 1 / (2 : ℝ) ^ (i + 1) := h1
    have h2' : ρ y p.2 < 1 / (2 : ℝ) ^ (i + 1) := h2
    have htri := hρ.1.2.2.2 p.1 y p.2
    have e : 1 / (2 : ℝ) ^ i = 1 / (2 : ℝ) ^ (i + 1) + 1 / (2 : ℝ) ^ (i + 1) := by
      rw [pow_succ]; ring
    exact hsub (show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i by rw [e]; linarith)
  sInter_eq := by
    apply Set.Subset.antisymm
    · intro p hp
      by_contra hne
      have hne' : p.1 ≠ p.2 := fun h => hne (show p ∈ SetRel.id from h)
      have hpos : 0 < ρ p.1 p.2 :=
        lt_of_le_of_ne (hρ.1.2.1 p.1 p.2) (fun h => hne' (hρ.2 p.1 p.2 h.symm))
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hpos (by norm_num : (1 / 2 : ℝ) < 1)
      rw [one_div_pow] at hn
      have hp2 : p ∈ pseudoEntourage ρ (n + 1) :=
        Set.mem_sInter.1 hp _ (i8_2_4_pseudo_mem_metric hρ (by omega : 1 ≤ n + 1))
      have h2 : ρ p.1 p.2 < 1 / (2 : ℝ) ^ (n + 1) := hp2
      have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
      linarith
    · intro p hp
      refine Set.mem_sInter.2 fun V hV => ?_
      have hd := i8_2_4_isDiag_of_mem hV
      exact hd.1 hp

/-! ### Sequences of entourages and pseudometrics -/

/-- If `A` is a member of a uniformity, some member `W` has `W^3 ⊆ A`. -/
private lemma i8_2_4_exists_relPow {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {A : Set (X × X)} (hA : A ∈ U) : ∃ W ∈ U, relPow W 3 ⊆ A := by
  obtain ⟨H, hH, hHH⟩ := hU.comp A hA
  obtain ⟨K, hK, hKK⟩ := hU.comp H hH
  refine ⟨K ∩ H, hU.inter _ hK _ hH, ?_⟩
  rintro ⟨p, q⟩ hpq
  change (p, q) ∈ SetRel.comp (SetRel.comp (K ∩ H) (K ∩ H)) (K ∩ H) at hpq
  obtain ⟨b, ⟨c, h1, h2⟩, h3⟩ := hpq
  have hpb : (p, b) ∈ H := hKK ⟨c, h1.1, h2.1⟩
  exact hHH ⟨b, hpb, h3.2⟩

open Classical in
/-- A choice of a smaller member `W` with `W^3 ⊆ A` (and the identity off the uniformity). -/
private noncomputable def i8_2_4_step {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (A : Set (X × X)) : Set (X × X) :=
  if h : A ∈ U then Classical.choose (i8_2_4_exists_relPow hU h) else A

private lemma i8_2_4_step_spec {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {A : Set (X × X)} (hA : A ∈ U) : i8_2_4_step hU A ∈ U ∧ relPow (i8_2_4_step hU A) 3 ⊆ A := by
  have e : i8_2_4_step hU A = Classical.choose (i8_2_4_exists_relPow hU hA) := by
    unfold i8_2_4_step
    simp only [hA, ↓reduceDIte]
  rw [e]
  exact Classical.choose_spec (i8_2_4_exists_relPow hU hA)

/-- The sequence `V 0 = X × X`, `V 1 = b`, `V (n+2) = step (V (n+1))`. -/
private noncomputable def i8_2_4_seq {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (b : Set (X × X)) : ℕ → Set (X × X)
  | 0 => univ
  | 1 => b
  | (n + 2) => i8_2_4_step hU (i8_2_4_seq hU b (n + 1))

private lemma i8_2_4_seq_mem {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {b : Set (X × X)} (hb : b ∈ U) : ∀ n, i8_2_4_seq hU b n ∈ U ∧ i8_2_4_seq hU b (n + 1) ∈ U := by
  intro n
  induction n with
  | zero => exact ⟨i8_2_4_univ_mem hU, hb⟩
  | succ n ih => exact ⟨ih.2, (i8_2_4_step_spec hU ih.2).1⟩

private lemma i8_2_4_seq_step {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {b : Set (X × X)} (hb : b ∈ U) :
    ∀ i : ℕ, 1 ≤ i → relPow (i8_2_4_seq hU b (i + 1)) 3 ⊆ i8_2_4_seq hU b i := by
  intro i hi
  obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
  exact (i8_2_4_step_spec hU (i8_2_4_seq_mem hU hb n).2).2

/-! ### The quotient pseudometric space -/

/-- The equivalence relation `ρ(x,y) = 0` of a pseudometric. -/
private def i8_2_4_setoid {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) : Setoid X where
  r x y := ρ x y = 0
  iseqv := ⟨fun x => hρ.1 x,
    fun {x y} h => by
      show ρ y x = 0
      rw [hρ.2.2.1 y x]
      exact h,
    fun {x y z} h1 h2 => by
      have t := hρ.2.2.2 x y z
      have n := hρ.2.1 x z
      show ρ x z = 0
      have h1' : ρ x y = 0 := h1
      have h2' : ρ y z = 0 := h2
      linarith⟩

/-- The metric induced by a pseudometric on the quotient by `ρ(x,y) = 0`. -/
private noncomputable def i8_2_4_quotDist {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) :
    Quotient (i8_2_4_setoid ρ hρ) → Quotient (i8_2_4_setoid ρ hρ) → ℝ :=
  Quotient.lift₂ ρ (fun a₁ b₁ a₂ b₂ h1 h2 => by
    have e1 : ρ a₁ a₂ = 0 := h1
    have e2 : ρ b₁ b₂ = 0 := h2
    have t1 := hρ.2.2.2 a₁ a₂ b₁
    have t2 := hρ.2.2.2 a₂ b₂ b₁
    have t3 := hρ.2.2.2 a₂ a₁ b₂
    have t4 := hρ.2.2.2 a₁ b₁ b₂
    have s1 := hρ.2.2.1 a₂ a₁
    have s2 := hρ.2.2.1 b₂ b₁
    apply le_antisymm <;> linarith)

private lemma i8_2_4_quotDist_isMetric {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ) :
    IsMetric (i8_2_4_quotDist ρ hρ) := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro q
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    exact hρ.1 x
  · intro q r
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    obtain ⟨y, rfl⟩ := Quotient.exists_rep r
    exact hρ.2.1 x y
  · intro q r
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    obtain ⟨y, rfl⟩ := Quotient.exists_rep r
    exact hρ.2.2.1 x y
  · intro q r s
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    obtain ⟨y, rfl⟩ := Quotient.exists_rep r
    obtain ⟨z, rfl⟩ := Quotient.exists_rep s
    exact hρ.2.2.2 x y z
  · intro q r h
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    obtain ⟨y, rfl⟩ := Quotient.exists_rep r
    exact Quotient.sound (show ρ x y = 0 from h)

/-! ### The main construction -/

/-- The map `x ↦ (p b x)_b` is a uniform isomorphism of `(X, U)` onto its image in the product of the metric
spaces `(Z b, d b)`, for any data `ρ b`, `V b`, `p b` as in the statement of 8.2.4. -/
private theorem i8_2_4_main {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (B : Set (Set (X × X))) (hB : IsBaseForUniformity U B)
    (ρ : B → X → X → ℝ)
    (V : B → ℕ → Set (X × X))
    (hV1 : ∀ b : B, V b 1 = b.1)
    (hVU : ∀ (b : B) (i : ℕ), V b i ∈ U)
    (hsand : ∀ (b : B) (i : ℕ), 1 ≤ i →
      pseudoEntourage (ρ b) i ⊆ V b i ∧ V b i ⊆ {p | ρ b p.1 p.2 ≤ 1 / (2 : ℝ) ^ i})
    (Z : B → Type u) (d : ∀ b, Z b → Z b → ℝ) (p : ∀ b, X → Z b)
    (hd : ∀ b, IsMetric (d b))
    (hp : ∀ b x y, d b (p b x) (p b y) = ρ b x y) :
    IsUniformIsomorphism U
      (subspaceUniformity (productUniformity (fun b => metricUniformity (d b)))
        (Set.range (fun (x : X) (b : B) => p b x)))
      (fun x => (⟨fun b => p b x, x, rfl⟩ : Set.range (fun (x : X) (b : B) => p b x))) := by
  -- basic consequences of the hypotheses
  have key1 : ∀ (b : B) (x x' : X), ρ b x x' < 1 / (2 : ℝ) ^ 1 → (x, x') ∈ b.1 := by
    intro b x x' h
    have h1 := (hsand b 1 le_rfl).1
    rw [hV1 b] at h1
    exact h1 h
  have key2 : ∀ (b : B) (j : ℕ), 1 ≤ j → ∀ x x' : X,
      (x, x') ∈ V b j → ρ b x x' ≤ 1 / (2 : ℝ) ^ j := by
    intro b j hj x x' h
    exact (hsand b j hj).2 h
  have hBase : ∀ W ∈ U, ∃ b : B, b.1 ⊆ W := by
    intro W hW
    obtain ⟨W', hW', hWW⟩ := hB.2 W hW
    exact ⟨⟨W', hW'⟩, hWW⟩
  -- injectivity of the map
  have hinj : ∀ x x' : X, (∀ b : B, p b x = p b x') → x = x' := by
    intro x x' h
    have hmem : (x, x') ∈ ⋂₀ U := by
      refine Set.mem_sInter.2 fun W hW => ?_
      obtain ⟨b, hb⟩ := hBase W hW
      apply hb
      apply key1 b x x'
      have h0 : ρ b x x' = 0 := by
        rw [← hp b x x', h b, (hd b).1.1]
      rw [h0]
      norm_num
    rw [hU.sInter_eq] at hmem
    exact hmem
  have hFinj : Function.Injective (fun (x : X) (b : B) => p b x) :=
    fun x x' h => hinj x x' (fun b => congrFun h b)
  have hmem : ∀ y : Set.range (fun (x : X) (b : B) => p b x),
      ∃ x : X, (fun (x : X) (b : B) => p b x) x = y.1 := fun y => y.2
  refine ⟨fun y => Classical.choose (hmem y), ?_, ?_, ?_, ?_⟩
  · -- left inverse
    intro x
    apply hFinj
    exact Classical.choose_spec (hmem ⟨fun b => p b x, x, rfl⟩)
  · -- right inverse
    intro y
    exact Subtype.ext (Classical.choose_spec (hmem y))
  · -- the map is uniformly continuous
    intro W' hW'
    obtain ⟨C, hC, rfl⟩ := hW'
    rcases hC with ⟨-, D, hD, hDC⟩
    obtain ⟨Fi, E, hE, hDeq⟩ := mem_productBase.1 hD
    have hi : ∀ s : B, ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage (d s) i ⊆ E s :=
      fun s => i8_2_4_exists_sub (hE s)
    choose I hI1 hIsub using hi
    refine ⟨{p | ∀ s ∈ Fi, p ∈ V s (I s + 1)},
      i8_2_4_finInter_mem hU Fi (fun s => V s (I s + 1)) (fun s => hVU s (I s + 1)), ?_⟩
    intro x x' hx
    have hx' : ∀ s ∈ Fi, (x, x') ∈ V s (I s + 1) := hx
    show ((fun b => p b x), (fun b => p b x')) ∈ C
    apply hDC
    rw [hDeq]
    intro s hs
    apply hIsub s
    show d s (p s x) (p s x') < 1 / (2 : ℝ) ^ (I s)
    have hle := key2 s (I s + 1) (by have := hI1 s; omega) x x' (hx' s hs)
    have hlt : (1 : ℝ) / 2 ^ (I s + 1) < 1 / 2 ^ (I s) := by
      have h0 : (0 : ℝ) < 2 ^ I s := by positivity
      apply one_div_lt_one_div_of_lt h0
      rw [pow_succ]
      linarith
    rw [hp s x x']
    exact lt_of_le_of_lt hle hlt
  · -- the inverse is uniformly continuous
    intro W hW
    obtain ⟨b, hb⟩ := hBase W hW
    have hE0 : ∀ s : B, pseudoEntourage (d s) 1 ∈ metricUniformity (d s) :=
      fun s => i8_2_4_pseudo_mem_metric (hd s) le_rfl
    have hC0 : {q : (∀ s : B, Z s) × (∀ s : B, Z s) |
        ∀ s ∈ ({b} : Finset B), (q.1 s, q.2 s) ∈ (fun s => pseudoEntourage (d s) 1) s} ∈
        productUniformity (fun s => metricUniformity (d s)) :=
      ⟨i8_2_4_cyl_diag ({b} : Finset B) (fun s => pseudoEntourage (d s) 1)
          (fun s => i8_2_4_isDiag_of_mem (hE0 s)),
        _, mem_productBase.2 ⟨{b}, fun s => pseudoEntourage (d s) 1, hE0, rfl⟩, subset_rfl⟩
    refine ⟨subspacePre _ _, ⟨_, hC0, rfl⟩, ?_⟩
    intro y y' hyy
    have hyy' : ∀ s ∈ ({b} : Finset B), (y.1 s, y'.1 s) ∈ pseudoEntourage (d s) 1 := hyy
    have h1 : (y.1 b, y'.1 b) ∈ pseudoEntourage (d b) 1 := hyy' b (Finset.mem_singleton_self b)
    have e1 : p b (Classical.choose (hmem y)) = y.1 b := congrFun (Classical.choose_spec (hmem y)) b
    have e2 : p b (Classical.choose (hmem y')) = y'.1 b :=
      congrFun (Classical.choose_spec (hmem y')) b
    have hdist : d b (p b (Classical.choose (hmem y))) (p b (Classical.choose (hmem y')))
        < 1 / (2 : ℝ) ^ 1 := by
      rw [e1, e2]
      exact h1
    rw [hp] at hdist
    exact hb (key1 b _ _ hdist)

/-! ### Statements of 8.2.4 -/

/-- Engelking 8.2.4 (first clause). Remark on the proof of 8.2.3: if only entourages from a base
`ℬ` of the uniformity are used there, the map `f` of that proof is still a uniform isomorphism onto
its image in the product of the factor spaces.

Here the factor spaces `Z b` (one for each `b ∈ ℬ`) come with pseudometrics `ρ b` and sequences `V b i`
as in the proof of 8.2.3: `V b 0 = X × X`, `V b 1 = b`, `V b i ∈ 𝒰`, `3 V b (i+1) ⊆ V b i` for `i ≥ 1`,
and `{ρ b < 1/2^i} ⊆ V b i ⊆ {ρ b ≤ 1/2^i}` for `i ≥ 1`. The metric `d b` on `Z b` is the one that
`ρ b` induces on the classes, and `p b : X → Z b` is the class map, so that `d b (p b x) (p b y) = ρ b x y`.
The map `f x = (p b x)_{b ∈ ℬ}` is then a uniform isomorphism of `(X, 𝒰)` onto the subspace of the
product. The statement is for any such data; the quotient construction of the book supplies it. -/
theorem uniformSpace_uniformlyIsomorphic_subspace_productMetrizable_of_base
    {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (B : Set (Set (X × X))) (hB : IsBaseForUniformity U B)
    (ρ : B → X → X → ℝ) (hρ : ∀ b, IsUniformPseudometric U (ρ b))
    (V : B → ℕ → Set (X × X))
    (hV : ∀ b : B, V b 0 = univ ∧ V b 1 = b.1 ∧ (∀ i, V b i ∈ U) ∧
      (∀ i, 1 ≤ i → ∀ x y : X,
        (∃ a c : X, (x, a) ∈ V b (i + 1) ∧ (a, c) ∈ V b (i + 1) ∧ (c, y) ∈ V b (i + 1)) →
          (x, y) ∈ V b i) ∧
      (∀ i, 1 ≤ i → pseudoEntourage (ρ b) i ⊆ V b i ∧ V b i ⊆ {p | ρ b p.1 p.2 ≤ 1 / (2 : ℝ) ^ i}))
    (Z : B → Type u) (d : ∀ b, Z b → Z b → ℝ) (p : ∀ b, X → Z b)
    (hd : ∀ b, IsMetric (d b))
    (hp : ∀ b x y, d b (p b x) (p b y) = ρ b x y) :
    IsUniformIsomorphism U
      (subspaceUniformity (productUniformity (fun b => metricUniformity (d b)))
        (Set.range (fun (x : X) (b : B) => p b x)))
      (fun x => (⟨fun b => p b x, x, rfl⟩ : Set.range (fun (x : X) (b : B) => p b x))) := by
  have _hρ_used := hρ
  exact i8_2_4_main U hU B hB ρ V (fun b => (hV b).2.1) (fun b i => (hV b).2.2.1 i)
    (fun b i hi => (hV b).2.2.2.2 i hi) Z d p hd hp

/-- Engelking 8.2.4 (second clause). Every uniform space of weight `m` is uniformly isomorphic to a
subspace of the Cartesian product of `m` metrizable uniform spaces. The index set has cardinality `m`. -/
theorem uniformSpace_uniformlyIsomorphic_subspace_productMetrizable_of_weight
    {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) (m : Cardinal.{u})
    (hw : uniformSpaceWeight U = m) :
    ∃ (S : Type u) (Z : S → Type u) (W : ∀ s, Set (Set (Z s × Z s))) (M : Set (∀ s, Z s)),
      Cardinal.mk S = m ∧
      (∀ s, IsUniformity (W s) ∧ IsMetrizableUniformity (W s)) ∧
      UniformlyIsomorphic U (subspaceUniformity (productUniformity W) M) := by
  -- a base of cardinality equal to the weight
  have hne : {κ : Cardinal.{u} | ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧
      κ = Cardinal.mk B}.Nonempty :=
    ⟨_, U, ⟨subset_rfl, fun V hV => ⟨V, hV, subset_rfl⟩⟩, rfl⟩
  obtain ⟨B, hB, hmB⟩ := csInf_mem hne
  have hBm : Cardinal.mk B = m := by
    rw [← hmB]
    exact hw
  have hBU : ∀ b : B, b.1 ∈ U := fun b => hB.1 b.2
  -- the pseudometrics of the book (Theorem 8.1.10) for the sequences of entourages
  have hseq : ∀ b : B, ∃ ρ : X → X → ℝ, IsPseudometric ρ ∧
      ∀ i : ℕ, 1 ≤ i →
        {p : X × X | ρ p.1 p.2 < 1 / (2 : ℝ) ^ i} ⊆ i8_2_4_seq hU b.1 i ∧
        i8_2_4_seq hU b.1 i ⊆ {p : X × X | ρ p.1 p.2 ≤ 1 / (2 : ℝ) ^ i} := fun b =>
    exists_pseudometric_of_entourage_seq U hU (i8_2_4_seq hU b.1)
      (fun i => (i8_2_4_seq_mem hU (hBU b) i).1) rfl (i8_2_4_seq_step hU (hBU b))
  choose ρ hρ using hseq
  refine ⟨B, fun b => Quotient (i8_2_4_setoid (ρ b) (hρ b).1),
    fun b => metricUniformity (i8_2_4_quotDist (ρ b) (hρ b).1),
    Set.range (fun (x : X) (b : B) => Quotient.mk (i8_2_4_setoid (ρ b) (hρ b).1) x),
    hBm, fun b => ⟨i8_2_4_isUniformity_metric (i8_2_4_quotDist_isMetric (ρ b) (hρ b).1),
      ⟨_, i8_2_4_quotDist_isMetric (ρ b) (hρ b).1, rfl⟩⟩, ?_⟩
  exact ⟨_, i8_2_4_main U hU B hB ρ (fun b i => i8_2_4_seq hU b.1 i) (fun b => rfl)
    (fun b i => (i8_2_4_seq_mem hU (hBU b) i).1) (fun b i hi => (hρ b).2 i hi)
    (fun b => Quotient (i8_2_4_setoid (ρ b) (hρ b).1))
    (fun b => i8_2_4_quotDist (ρ b) (hρ b).1)
    (fun b x => Quotient.mk (i8_2_4_setoid (ρ b) (hρ b).1) x)
    (fun b => i8_2_4_quotDist_isMetric (ρ b) (hρ b).1) (fun b x y => rfl)⟩

end Engelking
