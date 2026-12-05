import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- A chain of `m` steps from `x` to `y`, where step `j` is an entourage `V j`, with weight `w`.
The weight of a chain is the sum of `1/2^j` over its steps. -/
private inductive EChain (V : ℕ → Set (X × X)) : ℕ → X → X → ℝ → Prop
  | nil (x : X) : EChain V 0 x x 0
  | snoc {m : ℕ} {x z y : X} {a : ℝ} {j : ℕ} :
      EChain V m x z a → (z, y) ∈ V j → EChain V (m + 1) x y (a + 1 / 2 ^ j)

private lemma echain_nonneg {V : ℕ → Set (X × X)} {m : ℕ} {x y : X} {w : ℝ}
    (h : EChain V m x y w) : 0 ≤ w := by
  induction h with
  | nil x => exact le_refl 0
  | snoc hc _ ih => exact add_nonneg ih (by positivity)

/-- Concatenation of chains. -/
private lemma echain_concat {V : ℕ → Set (X × X)} {m₁ m₂ : ℕ} {x y z : X} {a b : ℝ}
    (h₁ : EChain V m₁ x y a) (h₂ : EChain V m₂ y z b) : EChain V (m₁ + m₂) x z (a + b) := by
  revert h₁
  induction h₂ with
  | nil y' => intro h₁; simpa using h₁
  | @snoc p y' z' z'' b' j hc hs ih =>
    intro h₁
    have h := EChain.snoc (ih h₁) hs
    have e1 : m₁ + (p + 1) = m₁ + p + 1 := by omega
    have e2 : a + (b' + 1 / 2 ^ j) = a + b' + 1 / 2 ^ j := by ring
    rw [e1, e2]
    exact h

/-- Reversing a chain, using the symmetry of the entourages. -/
private lemma echain_rev {V : ℕ → Set (X × X)}
    (hsymm : ∀ j p q, (p, q) ∈ V j → (q, p) ∈ V j) {m : ℕ} {x y : X} {w : ℝ}
    (h : EChain V m x y w) : EChain V m y x w := by
  induction h with
  | nil x => exact EChain.nil x
  | @snoc p x' z' y' a' j hc hs ih =>
    have h1 : EChain V 1 y' z' (0 + 1 / 2 ^ j) := EChain.snoc (EChain.nil y') (hsymm j z' y' hs)
    have h2 := echain_concat h1 ih
    have e1 : 1 + p = p + 1 := by omega
    have e2 : (0 : ℝ) + 1 / 2 ^ j + a' = a' + 1 / 2 ^ j := by ring
    rw [e1, e2] at h2
    exact h2

/-- Every entourage `V k` with `k ≥ 1` contains the diagonal, and `V (k+1) ⊆ V k` by `3V_{k+1} ⊆ V_k`. -/
private lemma echain_mono {V : ℕ → Set (X × X)} (hdiag : ∀ j x, (x, x) ∈ V j)
    (hstep : ∀ i : ℕ, 1 ≤ i → relPow (V (i + 1)) 3 ⊆ V i) (k : ℕ) (hk : 1 ≤ k) (x y : X)
    (h : (x, y) ∈ V (k + 1)) : (x, y) ∈ V k :=
  hstep k hk (show (x, y) ∈ SetRel.comp (SetRel.comp (V (k + 1)) (V (k + 1))) (V (k + 1)) from
    ⟨y, ⟨x, hdiag (k + 1) x, h⟩, hdiag (k + 1) y⟩)

private lemma echain_V_anti {V : ℕ → Set (X × X)} (hdiag : ∀ j x, (x, x) ∈ V j)
    (hstep : ∀ i : ℕ, 1 ≤ i → relPow (V (i + 1)) 3 ⊆ V i) {k : ℕ} (hk : 1 ≤ k) (d : ℕ)
    (x y : X) : (x, y) ∈ V (k + d) → (x, y) ∈ V k := by
  induction d with
  | zero => intro h; exact h
  | succ d ih =>
    intro h
    exact ih (echain_mono hdiag hstep (k + d) (by omega) x y h)

/-- The splitting of a chain at a threshold `θ`: a prefix of weight `a < θ`, a middle step of
weight `c`, and a suffix of weight `b`, where `a + c` reaches `θ` or the suffix is empty. -/
private def EChainSplit (V : ℕ → Set (X × X)) (θ : ℝ) (m : ℕ) (x y : X) (T : ℝ) : Prop :=
  ∃ n₁ n₂ : ℕ, ∃ z z' : X, ∃ a c b : ℝ, ∃ j : ℕ,
    n₁ + 1 + n₂ = m ∧ EChain V n₁ x z a ∧ EChain V n₂ z' y b ∧ (z, z') ∈ V j ∧
      c = 1 / 2 ^ j ∧ a + c + b = T ∧ a < θ ∧ (θ ≤ a + c ∨ b = 0)

private lemma echain_split {V : ℕ → Set (X × X)} (θ : ℝ) (hθ : 0 < θ) {m : ℕ} {x y : X}
    {T : ℝ} (h : EChain V m x y T) : 0 < m → EChainSplit V θ m x y T := by
  induction h with
  | nil x => intro hm; exact absurd hm (lt_irrefl 0)
  | @snoc p x' z' y' a' j hc hs ih =>
    intro _
    by_cases ha : a' < θ
    · exact ⟨p, 0, z', y', a', 1 / 2 ^ j, 0, j, by omega, hc, EChain.nil y', hs, rfl,
        by ring, ha, Or.inr rfl⟩
    · have hp : 0 < p := by
        rcases Nat.eq_zero_or_pos p with h0 | h0
        · subst h0
          cases hc
          exact absurd hθ ha
        · exact h0
      obtain ⟨n₁, n₂, z₁, z₁', a₁, c₁, b₁, j₁, hlen, hA, hB, hmem, hc1, hsum, ha1, hdis⟩ :=
        ih hp
      refine ⟨n₁, n₂ + 1, z₁, z₁', a₁, c₁, b₁ + 1 / 2 ^ j, j₁, by omega, hA,
        EChain.snoc hB hs, hmem, hc1, by linarith, ha1, ?_⟩
      left
      rcases hdis with h | h
      · exact h
      · have := not_lt.mp ha
        linarith

/-- The greatest lower bound of the weights of chains from `x` to `y`. -/
private noncomputable def echainDist (V : ℕ → Set (X × X)) (x y : X) : ℝ :=
  sInf {w : ℝ | ∃ m : ℕ, EChain V m x y w}

private lemma echainDist_nonneg (V : ℕ → Set (X × X)) (x y : X) : 0 ≤ echainDist V x y := by
  unfold echainDist
  apply Real.sInf_nonneg
  intro w hw
  obtain ⟨m, hm⟩ := hw
  exact echain_nonneg hm

private lemma echainDist_le {V : ℕ → Set (X × X)} {m : ℕ} {x y : X} {w : ℝ}
    (h : EChain V m x y w) : echainDist V x y ≤ w := by
  unfold echainDist
  apply csInf_le
  · refine ⟨0, ?_⟩
    intro v hv
    obtain ⟨m', hm'⟩ := hv
    exact echain_nonneg hm'
  · exact ⟨m, h⟩

private lemma echainSet_nonempty {V : ℕ → Set (X × X)} (hV0 : V 0 = univ) (x y : X) :
    {w : ℝ | ∃ m : ℕ, EChain V m x y w}.Nonempty :=
  ⟨0 + 1 / 2 ^ 0, 1, EChain.snoc (j := 0) (EChain.nil x) (by rw [hV0]; exact mem_univ _)⟩

private lemma echainDist_exists_lt {V : ℕ → Set (X × X)} {x y : X}
    (hne : {w : ℝ | ∃ m : ℕ, EChain V m x y w}.Nonempty) {c : ℝ}
    (h : echainDist V x y < c) : ∃ m : ℕ, ∃ w : ℝ, EChain V m x y w ∧ w < c := by
  unfold echainDist at h
  obtain ⟨w, ⟨m, hm⟩, hwc⟩ := exists_lt_of_csInf_lt hne h
  exact ⟨m, w, hm, hwc⟩

private lemma echainDist_symm (V : ℕ → Set (X × X))
    (hsymm : ∀ j p q, (p, q) ∈ V j → (q, p) ∈ V j) (x y : X) :
    echainDist V x y = echainDist V y x := by
  unfold echainDist
  congr 1
  ext w
  constructor
  · rintro ⟨m, hm⟩
    exact ⟨m, echain_rev hsymm hm⟩
  · rintro ⟨m, hm⟩
    exact ⟨m, echain_rev hsymm hm⟩

private lemma echainDist_triangle {V : ℕ → Set (X × X)} (hV0 : V 0 = univ) (x y z : X) :
    echainDist V x z ≤ echainDist V x y + echainDist V y z := by
  apply le_of_forall_pos_lt_add
  intro ε hε
  obtain ⟨m₁, a, ha, ha'⟩ := echainDist_exists_lt (echainSet_nonempty hV0 x y)
    (show echainDist V x y < echainDist V x y + ε / 2 by linarith)
  obtain ⟨m₂, b, hb, hb'⟩ := echainDist_exists_lt (echainSet_nonempty hV0 y z)
    (show echainDist V y z < echainDist V y z + ε / 2 by linarith)
  have h := echainDist_le (echain_concat ha hb)
  linarith

/-- Key step: a chain of weight `< 1/2^i` (with `i ≥ 1`) forces its endpoints into `V i`. -/
private lemma echain_key {V : ℕ → Set (X × X)} (hdiag : ∀ j x, (x, x) ∈ V j)
    (hstep : ∀ i : ℕ, 1 ≤ i → relPow (V (i + 1)) 3 ⊆ V i) :
    ∀ m : ℕ, ∀ i : ℕ, 1 ≤ i → ∀ x y : X, ∀ w : ℝ, EChain V m x y w →
      w < 1 / (2 : ℝ) ^ i → (x, y) ∈ V i := by
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    intro i hi x y w hc hw
    rcases Nat.eq_zero_or_pos m with h0 | hpos
    · subst h0
      cases hc
      exact hdiag i _
    · obtain ⟨n₁, n₂, z, z', a, c, b, j, hlen, hA, hB, hmem, hcj, hsum, ha, hdis⟩ :=
        echain_split (1 / (2 : ℝ) ^ (i + 1)) (by positivity) hc hpos
      have ha0 := echain_nonneg hA
      have hb0 := echain_nonneg hB
      have h2 : (1 : ℝ) / 2 ^ i = 2 * (1 / 2 ^ (i + 1)) := by
        rw [pow_succ]; ring
      have hb : b < 1 / (2 : ℝ) ^ (i + 1) := by
        rcases hdis with h | h
        · linarith
        · rw [h]; positivity
      have hj : i + 1 ≤ j := by
        by_contra hcon
        have hle : (2 : ℝ) ^ j ≤ 2 ^ i := pow_le_pow_right₀ (by norm_num) (by omega)
        have hinv : (1 : ℝ) / 2 ^ i ≤ 1 / 2 ^ j := one_div_le_one_div_of_le (by positivity) hle
        linarith
      have hmid : (z, z') ∈ V (i + 1) :=
        echain_V_anti hdiag hstep (k := i + 1) (by omega) (j - (i + 1)) z z'
          (by rw [show i + 1 + (j - (i + 1)) = j by omega]; exact hmem)
      have hxz : (x, z) ∈ V (i + 1) := ih n₁ (by omega) (i + 1) (by omega) x z a hA ha
      have hzy : (z', y) ∈ V (i + 1) := ih n₂ (by omega) (i + 1) (by omega) z' y b hB hb
      exact hstep i hi (show (x, y) ∈ SetRel.comp (SetRel.comp (V (i + 1)) (V (i + 1)))
        (V (i + 1)) from ⟨z', ⟨z, hxz, hmid⟩, hzy⟩)

end Helpers

/-- Engelking 8.1.10. Let `𝒰` be a uniformity on `X`, and let `V₀, V₁, …` be members of `𝒰` with
`V₀ = X × X` and `3V_{i+1} ⊆ V_i` for `i ≥ 1`. Then there is a pseudometric `ρ` on `X` such that,
for every `i ≥ 1`, the set `{(x,y) : ρ(x,y) < 1/2^i}` lies in `V_i`, and `V_i` lies in
`{(x,y) : ρ(x,y) ≤ 1/2^i}`. -/
theorem exists_pseudometric_of_entourage_seq {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (V : ℕ → Set (X × X)) (hV : ∀ i, V i ∈ U)
    (hV0 : V 0 = univ) (hstep : ∀ i : ℕ, 1 ≤ i → relPow (V (i + 1)) 3 ⊆ V i) :
    ∃ ρ : X → X → ℝ, IsPseudometric ρ ∧
      ∀ i : ℕ, 1 ≤ i →
        {p : X × X | ρ p.1 p.2 < 1 / (2 : ℝ) ^ i} ⊆ V i ∧
        V i ⊆ {p : X × X | ρ p.1 p.2 ≤ 1 / (2 : ℝ) ^ i} := by
  have hdg : ∀ j, IsDiagEntourage (V j) := fun j => hU.diag (V j) (hV j)
  have hdiag : ∀ j x, (x, x) ∈ V j := fun j x =>
    (hdg j).1 (show (x, x) ∈ (SetRel.id : Set (X × X)) from rfl)
  have hsymm : ∀ j p q, (p, q) ∈ V j → (q, p) ∈ V j := by
    intro j p q h
    have hinv := (hdg j).2
    rw [← hinv]
    exact h
  refine ⟨echainDist V, ?_, ?_⟩
  · unfold IsPseudometric
    refine ⟨?_, echainDist_nonneg V, echainDist_symm V hsymm, echainDist_triangle hV0⟩
    intro x
    exact le_antisymm (echainDist_le (EChain.nil x)) (echainDist_nonneg V x x)
  · intro i hi
    constructor
    · intro p hp
      obtain ⟨m, w, hm, hw⟩ := echainDist_exists_lt (echainSet_nonempty hV0 p.1 p.2) hp
      exact echain_key hdiag hstep m i hi p.1 p.2 w hm hw
    · intro p hp
      have h := echainDist_le (EChain.snoc (EChain.nil p.1) hp)
      simpa using h

end Engelking
