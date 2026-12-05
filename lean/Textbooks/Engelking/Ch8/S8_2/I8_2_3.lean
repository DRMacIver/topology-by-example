import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_10
import Engelking.Ch8.S8_2.I8_2_1
open Set Topology
namespace Engelking

universe u

section Helpers

/-- Auxiliary: `x ~ y` iff `ρ(x,y) = 0`, for a pseudometric `ρ`. -/
private def aux823Setoid {X : Type u} (ρ : X → X → ℝ) (h : IsPseudometric ρ) : Setoid X where
  r x y := ρ x y = 0
  iseqv :=
    ⟨fun x => h.1 x,
     fun {x y} hxy => by
       have hxy' : ρ x y = 0 := hxy
       show ρ y x = 0
       rw [h.2.2.1 y x]
       exact hxy',
     fun {x y z} hxy hyz => by
       have hxy' : ρ x y = 0 := hxy
       have hyz' : ρ y z = 0 := hyz
       show ρ x z = 0
       have h1 := h.2.2.2 x y z
       have h2 := h.2.1 x z
       linarith⟩

private lemma aux823_left {X : Type u} {ρ : X → X → ℝ} (h : IsPseudometric ρ) {a a' b : X}
    (ha : ρ a a' = 0) : ρ a b = ρ a' b := by
  have h1 := h.2.2.2 a a' b
  have h2 := h.2.2.2 a' a b
  have h3 := h.2.2.1 a' a
  linarith

private lemma aux823_right {X : Type u} {ρ : X → X → ℝ} (h : IsPseudometric ρ) {a b b' : X}
    (hb : ρ b b' = 0) : ρ a b = ρ a b' := by
  rw [h.2.2.1 a b, h.2.2.1 a b']
  exact aux823_left h hb

/-- Auxiliary: the metric `ρ̄([x],[y]) = ρ(x,y)` on the quotient by `ρ = 0`. -/
private noncomputable def aux823Dist {X : Type u} {ρ : X → X → ℝ} (h : IsPseudometric ρ) :
    Quotient (aux823Setoid ρ h) → Quotient (aux823Setoid ρ h) → ℝ :=
  Quotient.lift₂ ρ fun a₁ a₂ b₁ b₂ ha hb =>
    (aux823_left h (a := a₁) (a' := b₁) (b := a₂) ha).trans
      (aux823_right h (a := b₁) (b := a₂) (b' := b₂) hb)

private lemma aux823_isMetric {X : Type u} {ρ : X → X → ℝ} (h : IsPseudometric ρ) :
    IsMetric (aux823Dist h) := by
  unfold IsMetric IsPseudometric
  refine ⟨⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩, fun x y => ?_⟩
  · exact Quotient.inductionOn x fun a => h.1 a
  · exact Quotient.inductionOn₂ x y fun a b => h.2.1 a b
  · exact Quotient.inductionOn₂ x y fun a b => h.2.2.1 a b
  · exact Quotient.inductionOn₃ x y z fun a b c => h.2.2.2 a b c
  · refine Quotient.inductionOn₂ x y ?_
    intro a b hab
    exact Quotient.sound (show ρ a b = 0 from hab)

/-- Auxiliary: membership in the uniformity of a pseudometric. -/
private lemma aux823_mem_metric {Y : Type u} {d : Y → Y → ℝ} (hd : IsPseudometric d)
    {V : Set (Y × Y)} :
    V ∈ metricUniformity d ↔ IsDiagEntourage V ∧ ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage d i ⊆ V := by
  unfold metricUniformity uniformityOfPseudometrics
  simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff]
  constructor
  · rintro ⟨hV, ρ', rfl, i, hi, -, hsub⟩
    exact ⟨hV, i, hi, hsub⟩
  · rintro ⟨hV, i, hi, hsub⟩
    refine ⟨hV, d, rfl, i, hi, ?_, hsub⟩
    constructor
    · intro p hp
      have hp' : p.1 = p.2 := hp
      show d p.1 p.2 < 1 / (2:ℝ) ^ i
      rw [hp', hd.1 p.2]
      positivity
    · ext p
      show d p.2 p.1 < 1 / (2:ℝ) ^ i ↔ d p.1 p.2 < 1 / (2:ℝ) ^ i
      rw [hd.2.2.1 p.2 p.1]

/-- Auxiliary: the sets `{p | ρ(p) < 1/2^i}` are entourages of the diagonal. -/
private lemma aux823_diag {Y : Type u} {d : Y → Y → ℝ} (hpd : IsPseudometric d) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage d i) := by
  constructor
  · intro p hp
    have hp' : p.1 = p.2 := hp
    show d p.1 p.2 < 1 / (2:ℝ) ^ i
    rw [hp', hpd.1 p.2]
    positivity
  · ext p
    show d p.2 p.1 < 1 / (2:ℝ) ^ i ↔ d p.1 p.2 < 1 / (2:ℝ) ^ i
    rw [hpd.2.2.1 p.2 p.1]

/-- Auxiliary: the metric uniformity of a metric is a uniformity. -/
private lemma aux823_isUniformity {Y : Type u} {d : Y → Y → ℝ} (hd : IsMetric d) :
    IsUniformity (metricUniformity d) := by
  have hpd : IsPseudometric d := hd.1
  have hdiag : ∀ i : ℕ, IsDiagEntourage (pseudoEntourage d i) := aux823_diag hpd
  have hanti : ∀ i k : ℕ, i ≤ k → pseudoEntourage d k ⊆ pseudoEntourage d i := by
    intro i k hik p hp
    have hp' : d p.1 p.2 < 1 / (2:ℝ) ^ k := hp
    show d p.1 p.2 < 1 / (2:ℝ) ^ i
    have hle : (1:ℝ) / 2 ^ k ≤ 1 / 2 ^ i :=
      one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hik)
    linarith
  refine ⟨⟨pseudoEntourage d 1, (aux823_mem_metric hpd).2 ⟨hdiag 1, 1, le_rfl, subset_rfl⟩⟩,
    ?_, ?_, ?_, ?_, ?_⟩
  · intro V hV
    exact ((aux823_mem_metric hpd).1 hV).1
  · intro V hV W hW hVW
    obtain ⟨-, i, hi, hE⟩ := (aux823_mem_metric hpd).1 hV
    exact (aux823_mem_metric hpd).2 ⟨hW, i, hi, hE.trans hVW⟩
  · intro V₁ h₁ V₂ h₂
    obtain ⟨d₁, i, hi, e₁⟩ := (aux823_mem_metric hpd).1 h₁
    obtain ⟨d₂, j, hj, e₂⟩ := (aux823_mem_metric hpd).1 h₂
    exact (aux823_mem_metric hpd).2 ⟨d₁.inter d₂, i + j, by omega,
      subset_inter ((hanti i (i + j) (by omega)).trans e₁)
        ((hanti j (i + j) (by omega)).trans e₂)⟩
  · intro V hV
    obtain ⟨-, i, hi, hE⟩ := (aux823_mem_metric hpd).1 hV
    refine ⟨pseudoEntourage d (i + 1),
      (aux823_mem_metric hpd).2 ⟨hdiag (i + 1), i + 1, by omega, subset_rfl⟩, ?_⟩
    intro p hp
    obtain ⟨z, h1, h2⟩ := hp
    apply hE
    have h1' : d p.1 z < 1 / (2:ℝ) ^ (i + 1) := h1
    have h2' : d z p.2 < 1 / (2:ℝ) ^ (i + 1) := h2
    have hT := hpd.2.2.2 p.1 z p.2
    have e : (1:ℝ) / 2 ^ i = 1 / 2 ^ (i + 1) + 1 / 2 ^ (i + 1) := by
      rw [pow_succ]; ring
    show d p.1 p.2 < 1 / (2:ℝ) ^ i
    linarith
  · apply Subset.antisymm
    · intro p hp
      have hzero : d p.1 p.2 = 0 := by
        by_contra hne
        have hpos : 0 < d p.1 p.2 := lt_of_le_of_ne (hpd.2.1 p.1 p.2) (Ne.symm hne)
        obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hpos (by norm_num : (1 / 2 : ℝ) < 1)
        have hmem : p ∈ pseudoEntourage d (n + 1) :=
          Set.mem_sInter.1 hp _ ((aux823_mem_metric hpd).2 ⟨hdiag (n + 1), n + 1, by omega, subset_rfl⟩)
        have hmem' : d p.1 p.2 < 1 / (2:ℝ) ^ (n + 1) := hmem
        have h1 : (1 / (2:ℝ)) ^ n = 1 / 2 ^ n := one_div_pow _ _
        have h2 : (1:ℝ) / 2 ^ (n + 1) ≤ 1 / 2 ^ n :=
          one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
        rw [h1] at hn
        linarith
      show p.1 = p.2
      exact hd.2 p.1 p.2 hzero
    · intro p hp
      refine Set.mem_sInter.2 fun V hV => ?_
      exact (((aux823_mem_metric hpd).1 hV).1.1) hp

/-- Auxiliary: the chain of entourages `V_1 = V`, `V_{n+2} = next V_{n+1}`, with `V_0 = X × X`. -/
private def aux823Chain {X : Type u} (next : Set (X × X) → Set (X × X)) (V : Set (X × X)) :
    ℕ → Set (X × X)
  | 0 => univ
  | 1 => V
  | n + 2 => next (aux823Chain next V (n + 1))

/-- Auxiliary: every member of `𝒰` contains `W₂` with `3W₂ ⊆ W`. -/
private lemma aux823_next {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {W : Set (X × X)} (hW : W ∈ U) : ∃ W' ∈ U, relPow W' 3 ⊆ W := by
  obtain ⟨W₁, hW₁, h₁⟩ := hU.comp W hW
  obtain ⟨W₂, hW₂, h₂⟩ := hU.comp W₁ hW₁
  refine ⟨W₂, hW₂, ?_⟩
  have hd₂ : SetRel.id ⊆ W₂ := (hU.diag W₂ hW₂).1
  have hsub : W₂ ⊆ W₁ := by
    intro p hp
    exact h₂ (show p ∈ SetRel.comp W₂ W₂ from
      ⟨p.1, hd₂ (show (p.1, p.1) ∈ SetRel.id from rfl), hp⟩)
  intro p hp
  have hp' : p ∈ SetRel.comp (SetRel.comp W₂ W₂) W₂ := hp
  obtain ⟨z, hz₁, hz₂⟩ := hp'
  exact h₁ (show p ∈ SetRel.comp W₁ W₁ from ⟨z, h₂ hz₁, hsub hz₂⟩)

/-- Auxiliary: the chain sequence consists of members of `𝒰`. -/
private lemma aux823_chain_mem {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {next : Set (X × X) → Set (X × X)} (hnext : ∀ W ∈ U, next W ∈ U) {V : Set (X × X)}
    (hV : V ∈ U) : ∀ n, aux823Chain next V n ∈ U := by
  have huniv : (univ : Set (X × X)) ∈ U := by
    refine hU.up V hV univ ⟨subset_univ _, ?_⟩ (subset_univ V)
    ext p
    simp [SetRel.inv]
  have hall : ∀ n, aux823Chain next V n ∈ U ∧ aux823Chain next V (n + 1) ∈ U := by
    intro n
    induction n with
    | zero => exact ⟨huniv, hV⟩
    | succ n ih => exact ⟨ih.2, hnext _ ih.2⟩
  exact fun n => (hall n).1

/-- Auxiliary: the chain sequence satisfies the step condition of 8.1.10. -/
private lemma aux823_chain_step {X : Type u} {U : Set (Set (X × X))}
    {next : Set (X × X) → Set (X × X)} (hnext : ∀ W ∈ U, next W ∈ U ∧ relPow (next W) 3 ⊆ W)
    {V : Set (X × X)} (hV : V ∈ U) (hmem : ∀ n, aux823Chain next V n ∈ U) :
    ∀ i : ℕ, 1 ≤ i → relPow (aux823Chain next V (i + 1)) 3 ⊆ aux823Chain next V i := by
  intro i hi
  rcases i with _ | _ | m
  · exact absurd hi (by norm_num)
  · exact (hnext V hV).2
  · exact (hnext _ (hmem (m + 1 + 1))).2

/-- Auxiliary: the main construction, given a family of pseudometrics `ρ_V` (`V ∈ 𝒰`) with the
properties coming from 8.1.10. -/
private theorem aux823_main {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (ρ : Set (X × X) → X → X → ℝ)
    (hρ : ∀ V ∈ U, IsPseudometric (ρ V) ∧
      (∀ i : ℕ, 1 ≤ i → ∃ W ∈ U, W ⊆ {p : X × X | ρ V p.1 p.2 < 1 / (2:ℝ) ^ i}) ∧
      {p : X × X | ρ V p.1 p.2 < 1 / (2:ℝ) ^ 1} ⊆ V) :
    ∃ (ι : Type u) (Z : ι → Type u) (V : ∀ s, Set (Set (Z s × Z s))),
      (∀ s, IsUniformity (V s) ∧ IsMetrizableUniformity (V s)) ∧
        ∃ M : Set (∀ s, Z s),
          UniformlyIsomorphic U (subspaceUniformity (productUniformity V) M) := by
  have hpm : ∀ s : {V : Set (X × X) // V ∈ U}, IsPseudometric (ρ s.1) :=
    fun s => (hρ s.1 s.2).1
  have hcov : ∀ s : {V : Set (X × X) // V ∈ U}, ∀ i : ℕ, 1 ≤ i →
      ∃ W ∈ U, W ⊆ {p : X × X | ρ s.1 p.1 p.2 < 1 / (2:ℝ) ^ i} :=
    fun s => (hρ s.1 s.2).2.1
  have hsub1 : ∀ s : {V : Set (X × X) // V ∈ U},
      {p : X × X | ρ s.1 p.1 p.2 < 1 / (2:ℝ) ^ 1} ⊆ s.1 :=
    fun s => (hρ s.1 s.2).2.2
  let Z : {V : Set (X × X) // V ∈ U} → Type u :=
    fun s => Quotient (aux823Setoid (ρ s.1) (hpm s))
  let dd : ∀ s : {V : Set (X × X) // V ∈ U}, Z s → Z s → ℝ :=
    fun s => aux823Dist (hpm s)
  let VV : ∀ s : {V : Set (X × X) // V ∈ U}, Set (Set (Z s × Z s)) :=
    fun s => metricUniformity (dd s)
  let F : X → ∀ s : {V : Set (X × X) // V ∈ U}, Z s :=
    fun x s => Quotient.mk (aux823Setoid (ρ s.1) (hpm s)) x
  have hdd : ∀ s, IsMetric (dd s) := fun s => aux823_isMetric (hpm s)
  have hmemE : ∀ (s : {V : Set (X × X) // V ∈ U}) (W : Set (Z s × Z s)),
      W ∈ VV s ↔ IsDiagEntourage W ∧ ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage (dd s) i ⊆ W :=
    fun s W => aux823_mem_metric (hdd s).1
  have hE1 : ∀ s, pseudoEntourage (dd s) 1 ∈ VV s := fun s =>
    (hmemE s _).2 ⟨aux823_diag (hdd s).1 1, 1, le_rfl, subset_rfl⟩
  have hVU : ∀ s, IsUniformity (VV s) := fun s => aux823_isUniformity (hdd s)
  have hcoord : ∀ s, IsUniformlyContinuous U (VV s) (fun x => F x s) := by
    intro s W hW
    obtain ⟨-, i, hi, hWi⟩ := (hmemE s W).1 hW
    obtain ⟨W', hW'U, hW's⟩ := hcov s i hi
    exact ⟨W', hW'U, fun x x' hx =>
      hWi (show (F x s, F x' s) ∈ pseudoEntourage (dd s) i from hW's hx)⟩
  have hF : IsUniformlyContinuous U (productUniformity VV) F :=
    (isUniformlyContinuous_pi_iff_forall_coordinates U hU VV hVU F).2 hcoord
  have hinj : Function.Injective F := by
    intro a b hab
    have hmem : (a, b) ∈ ⋂₀ U := by
      refine Set.mem_sInter.2 fun V hV => ?_
      have h1 : F a ⟨V, hV⟩ = F b ⟨V, hV⟩ := congrFun hab ⟨V, hV⟩
      have h2 : ρ V a b = 0 := Quotient.exact h1
      exact hsub1 ⟨V, hV⟩ (show ρ V a b < 1 / (2:ℝ) ^ 1 by rw [h2]; norm_num)
    rw [hU.sInter_eq] at hmem
    exact hmem
  let g : Set.range F → X := fun y => Classical.choose (Set.mem_range.1 y.2)
  have hgF : ∀ y : Set.range F, F (g y) = y.1 := fun y => Classical.choose_spec (Set.mem_range.1 y.2)
  have hG : IsUniformlyContinuous (subspaceUniformity (productUniformity VV) (Set.range F)) U g := by
    intro W' hW'U
    let s0 : {V : Set (X × X) // V ∈ U} := ⟨W', hW'U⟩
    let W0 : Set ((∀ s, Z s) × (∀ s, Z s)) :=
      {p | ∀ s ∈ ({s0} : Finset {V : Set (X × X) // V ∈ U}), (p.1 s, p.2 s) ∈ pseudoEntourage (dd s) 1}
    have hcyl : W0 ∈ productBase VV :=
      mem_productBase.2 ⟨{s0}, fun s => pseudoEntourage (dd s) 1, fun s => hE1 s, rfl⟩
    have hW0 : W0 ∈ productUniformity VV :=
      ⟨(productBase_isBUBase hVU).2.1 hcyl, W0, hcyl, subset_rfl⟩
    refine ⟨subspacePre (Set.range F) W0, mem_subspaceUniformity.2 ⟨W0, hW0, rfl⟩, ?_⟩
    intro y y' hyy'
    have hyy'' : ∀ s ∈ ({s0} : Finset {V : Set (X × X) // V ∈ U}),
        (y.1 s, y'.1 s) ∈ pseudoEntourage (dd s) 1 := hyy'
    have h0 := hyy'' s0 (Finset.mem_singleton_self s0)
    have e1 : F (g y) s0 = y.1 s0 := congrFun (hgF y) s0
    have e2 : F (g y') s0 = y'.1 s0 := congrFun (hgF y') s0
    have h3 : ρ s0.1 (g y) (g y') < 1 / (2:ℝ) ^ 1 := by
      have h := h0
      rw [← e1, ← e2] at h
      exact h
    exact hsub1 s0 h3
  refine ⟨{V : Set (X × X) // V ∈ U}, Z, VV, fun s => ⟨hVU s, dd s, hdd s, rfl⟩,
    Set.range F, ?_⟩
  unfold UniformlyIsomorphic IsUniformIsomorphism
  refine ⟨fun x => ⟨F x, Set.mem_range_self x⟩, g, ?_, ?_, ?_, ?_⟩
  · intro x
    exact hinj (hgF ⟨F x, Set.mem_range_self x⟩)
  · intro y
    exact Subtype.ext (hgF y)
  · intro W hW
    obtain ⟨W0, hW0, rfl⟩ := mem_subspaceUniformity.1 hW
    obtain ⟨W', hW'U, hW'⟩ := hF W0 hW0
    exact ⟨W', hW'U, fun x x' hx => hW' x x' hx⟩
  · exact hG

end Helpers

/-- Engelking 8.2.3. Every uniform space `(X, 𝒰)` is uniformly isomorphic to a subspace of the
Cartesian product of a family of metrizable uniform spaces: there are a family `(Z_s, 𝒱_s)` of
metrizable uniform spaces, indexed by `ι`, and a subset `M` of the product `∏_s Z_s` such that
`(X, 𝒰)` is uniformly isomorphic to `(M, (∏_s 𝒱_s)_M)`. -/
theorem uniform_space_uniformlyIsomorphic_subspace_productMetrizable {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) :
    ∃ (ι : Type u) (Z : ι → Type u) (V : ∀ s, Set (Set (Z s × Z s))),
      (∀ s, IsUniformity (V s) ∧ IsMetrizableUniformity (V s)) ∧
        ∃ M : Set (∀ s, Z s),
          UniformlyIsomorphic U (subspaceUniformity (productUniformity V) M) := by
  have hnextEx : ∀ W ∈ U, ∃ W' ∈ U, relPow W' 3 ⊆ W := fun W hW => aux823_next hU hW
  choose! next hnext using hnextEx
  have hnextU : ∀ W ∈ U, next W ∈ U := fun W hW => (hnext W hW).1
  have h810 : ∀ V ∈ U, ∃ ρ : X → X → ℝ, IsPseudometric ρ ∧
      ∀ i : ℕ, 1 ≤ i → ({p : X × X | ρ p.1 p.2 < 1 / (2:ℝ) ^ i} ⊆ aux823Chain next V i ∧
        aux823Chain next V i ⊆ {p : X × X | ρ p.1 p.2 ≤ 1 / (2:ℝ) ^ i}) := by
    intro V hV
    exact exists_pseudometric_of_entourage_seq U hU (aux823Chain next V)
      (aux823_chain_mem hU hnextU hV) rfl
      (aux823_chain_step hnext hV (aux823_chain_mem hU hnextU hV))
  choose! ρ hρ using h810
  refine aux823_main U hU ρ ?_
  intro V hV
  refine ⟨(hρ V hV).1, ?_, ?_⟩
  · intro i hi
    refine ⟨aux823Chain next V (i + 1), aux823_chain_mem hU hnextU hV (i + 1), ?_⟩
    intro p hp
    have h1 : ρ V p.1 p.2 ≤ 1 / (2:ℝ) ^ (i + 1) := ((hρ V hV).2 (i + 1) (by omega)).2 hp
    have hpos : (0:ℝ) < 1 / 2 ^ (i + 1) := by positivity
    have e : (1:ℝ) / 2 ^ i = 1 / 2 ^ (i + 1) + 1 / 2 ^ (i + 1) := by
      rw [pow_succ]; ring
    show ρ V p.1 p.2 < 1 / (2:ℝ) ^ i
    linarith
  · exact ((hρ V hV).2 1 le_rfl).1

end Engelking
