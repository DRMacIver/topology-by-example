/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch8
import Engelking.Ch4.Part1

/-!
# `Engelking.Ch8.Part1` (part 1 of 3)

This module consolidates 46 items of the library, each in its own section, in dependency order:

* `Engelking.Ch8.S8_1.I8_1_1`
* `Engelking.Ch8.S8_1.I8_1_10`
* `Engelking.Ch8.S8_1.I8_1_11`
* `Engelking.Ch8.S8_1.I8_1_3`
* `Engelking.Ch8.S8_1.I8_1_9`
* `Engelking.Ch8.S8_1.I8_1_12`
* `Engelking.Ch8.S8_1.I8_1_13`
* `Engelking.Ch8.S8_1.I8_1_14`
* `Engelking.Ch8.S8_1.I8_1_6`
* `Engelking.Ch8.S8_1.I8_1_7`
* `Engelking.Ch8.S8_1.I8_1_8`
* `Engelking.Ch8.S8_1.I8_1_15`
* `Engelking.Ch8.S8_1.I8_1_D_UC1_UC4`
* `Engelking.Ch8.S8_1.I8_1_16`
* `Engelking.Ch8.S8_1.I8_1_17`
* `Engelking.Ch8.S8_1.I8_1_D_UP1_UP2`
* `Engelking.Ch8.S8_1.I8_1_18`
* `Engelking.Ch8.S8_1.I8_1_19`
* `Engelking.Ch8.S8_1.I8_1_D_distance_properties`
* `Engelking.Ch8.S8_1.I8_1_2`
* `Engelking.Ch8.S8_1.I8_1_20`
* `Engelking.Ch8.S8_1.I8_1_21`
* `Engelking.Ch8.S8_1.I8_1_22`
* `Engelking.Ch8.S8_1.I8_1_4`
* `Engelking.Ch8.S8_1.I8_1_5`
* `Engelking.Ch8.S8_1.I8_1_D_C_V_cover`
* `Engelking.Ch8.S8_1.I8_1_D_Cl_abelian`
* `Engelking.Ch8.S8_1.I8_1_D_open_products`
* `Engelking.Ch8.S8_1.I8_1_D_eq8`
* `Engelking.Ch8.S8_1.I8_1_D_Cl_uniformity`
* `Engelking.Ch8.S8_1.I8_1_D_assoc`
* `Engelking.Ch8.S8_1.I8_1_D_base_generates_U0`
* `Engelking.Ch8.S8_1.I8_1_D_composition_uc`
* `Engelking.Ch8.S8_1.I8_1_D_continuity_uc`
* `Engelking.Ch8.S8_1.I8_1_D_diameter_ball`
* `Engelking.Ch8.S8_1.I8_1_D_generated_coincides`
* `Engelking.Ch8.S8_1.I8_1_D_mA_nA`
* `Engelking.Ch8.S8_1.I8_1_D_metric_topologies`
* `Engelking.Ch8.S8_1.I8_1_D_regular`
* `Engelking.Ch8.S8_1.I8_1_D_remark_metrizable`
* `Engelking.Ch8.S8_1.I8_1_D_topological_group_tychonoff`
* `Engelking.Ch8.S8_1.I8_1_D_uniform_iso_homeomorphism`
* `Engelking.Ch8.S8_1.I8_1_D_weight_character`
* `Engelking.Ch8.S8_2.I8_2_D_evenly_continuous_recalled`
* `Engelking.Ch8.S8_2.I8_2_9`
* `Engelking.Ch8.S8_2.I8_2_8`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I8_1_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.1 (auxiliary). The family of sets `G` such that every point of `G` has a
`𝒰`-ball `B(x, V)` inside `G`, for some `V ∈ 𝒰`; this is the family `𝒪` of Theorem 8.1.1. -/
-- LOCAL DEF
def uniformOpens {X : Type u} (U : Set (Set (X × X))) : Set (Set X) :=
  {G : Set X | ∀ x ∈ G, ∃ V ∈ U, ballOf x V ⊆ G}

/-- Engelking 8.1.1, first part. For every uniformity `𝒰` on a set `X`, the family `𝒪` of sets `G`
such that each point of `G` has a `𝒰`-ball inside `G` satisfies the axioms (O1)-(O3), i.e. it is
the family of open sets of a topology on `X`. -/
theorem isTopologyFamily_uniformOpens {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsTopologyFamily (uniformOpens U) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- the empty set has no points, so the condition is vacuous
    intro x hx
    exact False.elim hx
  · -- every point of `X` has the ball `B(x, V)` inside `X` for any `V ∈ 𝒰`
    intro x _
    obtain ⟨V, hV⟩ := hU.nonempty
    exact ⟨V, hV, subset_univ _⟩
  · -- (O2): intersect the two balls, using (U2) for `V₁ ∩ V₂`
    intro G₁ h₁ G₂ h₂ x hx
    obtain ⟨V₁, hV₁, hG₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hG₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hU.inter V₁ hV₁ V₂ hV₂, fun y hy =>
      ⟨hG₁ (mem_ballOf.2 (mem_ballOf.1 hy).1), hG₂ (mem_ballOf.2 (mem_ballOf.1 hy).2)⟩⟩
  · -- (O3): a point of a union lies in some member, and that member has the ball
    intro A hA x hx
    obtain ⟨G, hG, hxG⟩ := hx
    obtain ⟨V, hV, hGV⟩ := hA hG x hxG
    exact ⟨V, hV, hGV.trans (subset_sUnion_of_mem hG)⟩

/-- Engelking 8.1.1, second part. For every uniformity `𝒰` on a set `X`, the topological space
`(X, 𝒪)` determined by the family `𝒪` above is a `T₁`-space. -/
theorem uniformOpens_t1Space {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    @T1Space X (TopologicalSpace.generateFrom (uniformOpens U)) := by
  let _ : TopologicalSpace X := TopologicalSpace.generateFrom (uniformOpens U)
  refine ⟨fun x => ?_⟩
  -- it suffices that `X \ {x}` is open
  rw [← isOpen_compl_iff]
  refine (isTopologyFamily_uniformOpens U hU).isOpen_generateFrom_iff.2 ?_
  intro y hy
  have hyx : y ≠ x := fun h => hy (mem_singleton_iff.2 h)
  -- by (U4), some `V ∈ 𝒰` misses the pair `(y, x)`
  have hnot : (y, x) ∉ ⋂₀ U := by
    rw [hU.sInter_eq]
    exact fun h => hyx h
  rw [mem_sInter] at hnot
  push Not at hnot
  obtain ⟨V, hV, hn⟩ := hnot
  refine ⟨V, hV, fun z hz hzx => hn ?_⟩
  rw [mem_singleton_iff.1 hzx] at hz
  exact hz

end Engelking

end I8_1_1

section I8_1_10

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

end I8_1_10

section I8_1_11

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- The whole space is a member of a uniformity. -/
private lemma univ_mem_of_isUniformity {U : Set (Set (X × X))} (hU : IsUniformity U) :
    (univ : Set (X × X)) ∈ U := by
  obtain ⟨V, hV⟩ := hU.nonempty
  refine hU.up V hV univ ⟨subset_univ _, ?_⟩ (subset_univ _)
  ext p
  simp [SetRel.inv]

/-- Given `S ∈ 𝒰`, there is `W ∈ 𝒰` with `3W ⊆ S`, using (U3) twice. -/
private lemma exists_relPow_three_subset {U : Set (Set (X × X))} (hU : IsUniformity U)
    (S : Set (X × X)) (hS : S ∈ U) : ∃ W ∈ U, relPow W 3 ⊆ S := by
  obtain ⟨Z, hZ, hZS⟩ := hU.comp S hS
  obtain ⟨Y, hY, hYZ⟩ := hU.comp Z hZ
  refine ⟨Y ∩ Z, hU.inter Y hY Z hZ, ?_⟩
  have h3 : relPow (Y ∩ Z) 3 = SetRel.comp (SetRel.comp (Y ∩ Z) (Y ∩ Z)) (Y ∩ Z) := rfl
  rw [h3]
  calc SetRel.comp (SetRel.comp (Y ∩ Z) (Y ∩ Z)) (Y ∩ Z)
      ⊆ SetRel.comp Z (Y ∩ Z) :=
        SetRel.comp_subset_comp ((SetRel.comp_subset_comp inter_subset_left inter_subset_left).trans
          hYZ) subset_rfl
    _ ⊆ SetRel.comp Z Z := SetRel.comp_subset_comp subset_rfl inter_subset_right
    _ ⊆ S := hZS

/-- A sequence of entourages: `V₀ = X × X`, `V₁ = V`, and `V_{n+2} = g (V_{n+1})`. -/
private def ladderSeq (g : Set (X × X) → Set (X × X)) (V : Set (X × X)) : ℕ → Set (X × X)
  | 0 => univ
  | 1 => V
  | n + 2 => g (ladderSeq g V (n + 1))

private lemma ladderSeq_mem {U : Set (Set (X × X))} (hU : IsUniformity U)
    (g : Set (X × X) → Set (X × X)) (hgU : ∀ S ∈ U, g S ∈ U) (V : Set (X × X)) (hV : V ∈ U)
    (i : ℕ) : ladderSeq g V i ∈ U := by
  induction i with
  | zero => exact univ_mem_of_isUniformity hU
  | succ n ih =>
    cases n with
    | zero => exact hV
    | succ m => exact hgU _ ih

end Helpers

/-- Engelking 8.1.11. Given a uniformity `𝒰` on a set `X` and a member `V ∈ 𝒰`, there is a pseudometric
`ρ` on `X` that is uniform with respect to `𝒰` and whose set of pairs at distance less than `1` lies in `V`. -/
theorem exists_isUniformPseudometric_setOf_lt_one_subset_of_mem {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) (V : Set (X × X)) (hV : V ∈ U) :
    ∃ ρ : X → X → ℝ, IsUniformPseudometric U ρ ∧ {p : X × X | ρ p.1 p.2 < 1} ⊆ V := by
  have key : ∀ S ∈ U, ∃ W, W ∈ U ∧ relPow W 3 ⊆ S := fun S hS => by
    obtain ⟨W, hW, h⟩ := exists_relPow_three_subset hU S hS
    exact ⟨W, hW, h⟩
  choose! g hgU hgS using key
  have hstep : ∀ i : ℕ, 1 ≤ i → relPow (ladderSeq g V (i + 1)) 3 ⊆ ladderSeq g V i := by
    intro i hi
    obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
    cases n with
    | zero => exact hgS V hV
    | succ m => exact hgS _ (ladderSeq_mem hU g hgU V hV (m + 2))
  obtain ⟨ρ₀, hρ₀, hbd⟩ :=
    exists_pseudometric_of_entourage_seq U hU (ladderSeq g V) (ladderSeq_mem hU g hgU V hV) rfl hstep
  obtain ⟨h0, hnn, hsym, htri⟩ := hρ₀
  refine ⟨fun x y => 2 * ρ₀ x y, ?_, ?_⟩
  · refine ⟨⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩, fun ε hε => ?_⟩
    · show 2 * ρ₀ x x = 0
      rw [h0 x]
      ring
    · show 0 ≤ 2 * ρ₀ x y
      exact mul_nonneg (by norm_num) (hnn x y)
    · show 2 * ρ₀ x y = 2 * ρ₀ y x
      rw [hsym x y]
    · show 2 * ρ₀ x z ≤ 2 * ρ₀ x y + 2 * ρ₀ y z
      linarith [htri x y z]
    · obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / ε) (by norm_num : (1 : ℝ) < 2)
      refine ⟨ladderSeq g V (n + 1), ladderSeq_mem hU g hgU V hV (n + 1), fun x y hxy => ?_⟩
      have hB : ρ₀ x y ≤ 1 / (2 : ℝ) ^ (n + 1) := (hbd (n + 1) (by omega)).2 hxy
      have hlt : 1 / (2 : ℝ) ^ n < ε := (one_div_lt hε (by positivity)).mp hn
      have e : 2 * (1 / (2 : ℝ) ^ (n + 1)) = 1 / (2 : ℝ) ^ n := by
        rw [pow_succ]
        field_simp
      show 2 * ρ₀ x y < ε
      linarith [mul_le_mul_of_nonneg_left hB (show (0 : ℝ) ≤ 2 by norm_num)]
  · intro p hp
    have hp2 : 2 * ρ₀ p.1 p.2 < 1 := hp
    have hp' : ρ₀ p.1 p.2 < 1 / (2 : ℝ) ^ 1 := by
      norm_num
      linarith
    exact (hbd 1 le_rfl).1 hp'

end Engelking

end I8_1_11

section I8_1_3

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.3. If the topology of a space `X` is induced by a uniformity `𝒰`, then for every
point `x` and every `V ∈ 𝒰`, the interior of the ball `B(x,V)` is a neighbourhood of `x`. -/
theorem isNbhd_interior_ballOf_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) (x : X) (V : Set (X × X))
    (hV : V ∈ U) : IsNbhd x (interior (ballOf x V)) := by
  obtain ⟨hU1, hU2⟩ := hU
  -- The topology of `X` is the one induced by `U`, which is the topology of Mathlib's uniform space.
  have hT : topOfUniformity U hU1 = ‹TopologicalSpace X› :=
    TopologicalSpace.ext_iff.2 fun G => ((inducedBy_topOfUniformity hU1) G).trans ((hU2) G).symm
  have hmem : V ∈ @uniformity X hU1.uniformSpace := by
    rw [IsUniformity.uniformity_eq]
    exact (hU1.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  -- `V` is symmetric, so the ball `B(x,V)` is the Mathlib ball of `V` at `x`.
  have hsymm : SetRel.inv V = V := (hU1.diag V hV).2
  have hb : ballOf x V = SetRel.ball (SetRel.inv V) x := rfl
  rw [hsymm] at hb
  have hball' : ballOf x V ∈ @nhds X ‹TopologicalSpace X› x := by
    rw [← hT, hb]
    exact @SetRel.ball_mem_nhds X hU1.uniformSpace x V hmem
  exact ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hball'⟩

end Engelking

end I8_1_3

section I8_1_9

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.9. If a pseudometric `ρ` on `X` is uniform with respect to a uniformity `𝒰` on `X`,
then `ρ`, viewed as a function on `X × X` carrying the topology induced by `𝒰` on the product, is
continuous. -/
theorem isUniformPseudometric_continuous_uniformProductTopology {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) (ρ : X → X → ℝ)
    (hρ : IsUniformPseudometric U ρ) :
    @Continuous (X × X) ℝ (uniformProductTopology U hU) _ (fun p : X × X => ρ p.1 p.2) := by
  -- Equip `X` with the topology induced by `𝒰`; the product topology is then the one in the goal.
  let T : TopologicalSpace X := topOfUniformity U hU
  have hon : IsUniformityOnSpace X U := ⟨hU, inducedBy_topOfUniformity hU⟩
  unfold IsUniformPseudometric at hρ
  obtain ⟨hpm, hVρ⟩ := hρ
  unfold IsPseudometric at hpm
  obtain ⟨-, -, hsymm, htri⟩ := hpm
  rw [continuous_iff_continuousAt]
  rintro ⟨x0, y0⟩
  refine (Metric.tendsto_nhds).2 fun ε hε => ?_
  obtain ⟨V, hV, hVε⟩ := hVρ (ε / 2) (by linarith)
  -- Balls about a point with radius `V` contain an open neighbourhood of that point (Cor. 8.1.3).
  have hN1 := isNbhd_interior_ballOf_of_isUniformityOnSpace U hon x0 V hV
  have hN2 := isNbhd_interior_ballOf_of_isUniformityOnSpace U hon y0 V hV
  unfold IsNbhd at hN1 hN2
  have hP : interior (ballOf x0 V) ×ˢ interior (ballOf y0 V) ∈ nhds (x0, y0) :=
    prod_mem_nhds (hN1.1.mem_nhds hN1.2) (hN2.1.mem_nhds hN2.2)
  filter_upwards [hP] with ⟨x, y⟩ hq
  obtain ⟨hx, hy⟩ := hq
  have hx1 : ρ x0 x < ε / 2 := hVε x0 x (mem_ballOf.1 (interior_subset hx))
  have hy1 : ρ y0 y < ε / 2 := hVε y0 y (mem_ballOf.1 (interior_subset hy))
  have a1 := htri x x0 y
  have a2 := htri x0 y0 y
  have a3 := hsymm x x0
  have b1 := htri x0 x y0
  have b2 := htri x y y0
  have b3 := hsymm y y0
  rw [Real.dist_eq, abs_sub_lt_iff]
  constructor <;> linarith

end Engelking

end I8_1_9

section I8_1_12

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- The set of pairs whose pseudometric value satisfies a predicate `P` containing `0` is an entourage
of the diagonal, since `ρ` is reflexive and symmetric. -/
private lemma isDiagEntourage_setOf_pseudometric {ρ : X → X → ℝ} (hρ : IsPseudometric ρ)
    (P : ℝ → Prop) (hP0 : P 0) :
    IsDiagEntourage {p : X × X | P (ρ p.1 p.2)} := by
  obtain ⟨hdiag, -, hsymm, -⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hpq : p.1 = p.2 := hp
    show P (ρ p.1 p.2)
    rw [hpq, hdiag]
    exact hP0
  · ext p
    show P (ρ p.2 p.1) ↔ P (ρ p.1 p.2)
    rw [hsymm]

/-- A set of the form `{p | P (ρ p.1 p.2)}` belongs to `𝒰` as soon as `P` holds on all values
below some positive `t` and `𝒰` has an entourage inside the `t`-strip. -/
private lemma setOf_mem_of_isUniformPseudometric {U : Set (Set (X × X))} (hU : IsUniformity U)
    {ρ : X → X → ℝ} (hρ : IsUniformPseudometric U ρ) (P : ℝ → Prop) (hP0 : P 0)
    (t : ℝ) (ht : 0 < t) (hPt : ∀ s : ℝ, s < t → P s) :
    {p : X × X | P (ρ p.1 p.2)} ∈ U := by
  obtain ⟨V', hV', hsub⟩ := hρ.2 t ht
  exact hU.up V' hV' _ (isDiagEntourage_setOf_pseudometric hρ.1 P hP0)
    (fun p hp => hPt _ (hsub p.1 p.2 hp))

end Helpers

/-- Engelking 8.1.12. For a uniformity `𝒰` on a set `X`, the members of `𝒰` that are open in the
topology `𝒰` induces on `X × X` form a base for `𝒰`. -/
theorem isBaseForUniformity_open_members {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsBaseForUniformity U {V | V ∈ U ∧ IsOpen[uniformProductTopology U hU] V} := by
  let _ : TopologicalSpace (X × X) := uniformProductTopology U hU
  refine ⟨fun W hW => hW.1, fun V hV => ?_⟩
  obtain ⟨ρ, hρ, hsub⟩ := exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U hU V hV
  have hcont := isUniformPseudometric_continuous_uniformProductTopology U hU ρ hρ
  have hopen : IsOpen[uniformProductTopology U hU] {p : X × X | ρ p.1 p.2 < 1} :=
    isOpen_lt hcont continuous_const
  have hmem : {p : X × X | ρ p.1 p.2 < 1} ∈ U :=
    setOf_mem_of_isUniformPseudometric hU hρ (fun s => s < 1) (by norm_num) 1 one_pos
      (fun s hs => hs)
  exact ⟨{p : X × X | ρ p.1 p.2 < 1}, ⟨hmem, hopen⟩, hsub⟩

/-- Engelking 8.1.12. For a uniformity `𝒰` on a set `X`, the members of `𝒰` that are closed in the
topology `𝒰` induces on `X × X` form a base for `𝒰`. -/
theorem isBaseForUniformity_closed_members {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsBaseForUniformity U {V | V ∈ U ∧ IsClosed[uniformProductTopology U hU] V} := by
  let _ : TopologicalSpace (X × X) := uniformProductTopology U hU
  refine ⟨fun W hW => hW.1, fun V hV => ?_⟩
  obtain ⟨ρ, hρ, hsub⟩ := exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U hU V hV
  have hcont := isUniformPseudometric_continuous_uniformProductTopology U hU ρ hρ
  have hclosed : IsClosed[uniformProductTopology U hU] {p : X × X | ρ p.1 p.2 ≤ 1 / 2} :=
    isClosed_le hcont continuous_const
  have hmem : {p : X × X | ρ p.1 p.2 ≤ 1 / 2} ∈ U :=
    setOf_mem_of_isUniformPseudometric hU hρ (fun s => s ≤ 1 / 2) (by norm_num) (1 / 2) (by norm_num)
      (fun s hs => le_of_lt hs)
  refine ⟨{p : X × X | ρ p.1 p.2 ≤ 1 / 2}, ⟨hmem, hclosed⟩, fun p hp => hsub ?_⟩
  have hp' : ρ p.1 p.2 ≤ 1 / 2 := hp
  show ρ p.1 p.2 < 1
  linarith

end Engelking

end I8_1_12

section I8_1_13

open Set Topology
namespace Engelking

universe u

/-- Uniform continuity of a pseudometric from a fixed point: if `ρ` is a pseudometric which is
uniform with respect to `𝒰`, then `y ↦ min 1 (ρ x y)` is continuous for the topology induced by `𝒰`.
Given `y`, the ball of radius `δ` around `min 1 (ρ x y)` pulls back to a neighbourhood of `y`
because `|ρ x z - ρ x y| ≤ ρ y z` by the triangle inequality. -/
private lemma continuous_min_one_dist_of_uniform {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (hunif : ∀ ε : ℝ, 0 < ε → ∃ V ∈ U, ∀ a b : X, (a, b) ∈ V → ρ a b < ε) (x : X) :
    @Continuous X ℝ (topOfUniformity U hU) _ (fun y => min 1 (ρ x y)) := by
  refine continuous_def.2 fun S hS => ?_
  refine (isOpen_topOfUniformity_iff hU).2 ?_
  intro y hy
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hS (min 1 (ρ x y)) hy
  obtain ⟨V, hV, hVρ⟩ := hunif δ hδ
  refine ⟨V, hV, fun z hz => ?_⟩
  have hyz : ρ y z < δ := hVρ y z (mem_ballOf.1 hz)
  have htri1 : ρ x z ≤ ρ x y + ρ y z := hρ.2.2.2 x y z
  have htri2 : ρ x y ≤ ρ x z + ρ z y := hρ.2.2.2 x z y
  have hsym : ρ z y = ρ y z := hρ.2.2.1 z y
  have hab : |ρ x z - ρ x y| < δ := abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
  have hmin := abs_min_sub_min_le_max (1 : ℝ) (ρ x z) 1 (ρ x y)
  rw [sub_self, abs_zero, max_eq_right (abs_nonneg _)] at hmin
  have hd : dist (min 1 (ρ x z)) (min 1 (ρ x y)) < δ := by
    rw [Real.dist_eq]
    exact lt_of_le_of_lt hmin hab
  exact hball (Metric.mem_ball.2 hd)

/-- Engelking 8.1.13. For every uniformity `𝒰` on a set `X`, the set `X` with the topology induced
by `𝒰` is a Tychonoff space. -/
theorem isTychonoff_topOfUniformity {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    @IsTychonoff X (topOfUniformity U hU) := by
  unfold IsTychonoff
  refine ⟨topOfUniformity_t1 U hU, fun x F hF hx => ?_⟩
  -- The complement of `F` is a neighbourhood of `x`, so some ball of `x` misses `F`.
  obtain ⟨V, hV, hball⟩ := (isOpen_topOfUniformity_iff hU).1 hF.isOpen_compl x hx
  -- Engelking's pseudometric `ρ` (8.1.11) is uniform and has `{ρ < 1} ⊆ V`.
  obtain ⟨ρ, hρ, hlt⟩ := exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U hU V hV
  have hcont := continuous_min_one_dist_of_uniform hU ρ hρ.1 (fun ε hε => by
    obtain ⟨W, hW, hWρ⟩ := hρ.2 ε hε
    exact ⟨W, hW, hWρ⟩) x
  refine ⟨fun y => ⟨min 1 (ρ x y), le_min zero_le_one (hρ.1.2.1 x y), min_le_left _ _⟩, ?_, ?_, ?_⟩
  · exact continuous_induced_rng.2 hcont
  · apply Subtype.ext
    simp [hρ.1.1 x]
  · intro y hy
    have h1 : 1 ≤ ρ x y := by
      by_contra h
      push Not at h
      have hmem : (x, y) ∈ {p : X × X | ρ p.1 p.2 < 1} := h
      exact hball (mem_ballOf.2 (hlt hmem)) hy
    apply Subtype.ext
    exact min_eq_left h1

end Engelking

end I8_1_13

section I8_1_14

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.14. If `ℬ` is a family of entourages of the diagonal satisfying (BU1)–(BU3), then
`ℬ` is a base for the family of all entourages of the diagonal that contain a member of `ℬ`. -/
theorem isBaseForUniformity_uniformityOfBase {X : Type u} {B : Set (Set (X × X))} (hB : IsBUBase B) :
    IsBaseForUniformity (uniformityOfBase B) B := by
  refine ⟨fun W hW => ⟨hB.2.1 hW, W, hW, subset_rfl⟩, fun V hV => ?_⟩
  obtain ⟨-, W, hW, hWV⟩ := hV
  exact ⟨W, hW, hWV⟩

/-- Engelking 8.1.14. If `ℬ` is a family of entourages of the diagonal satisfying (BU1)–(BU3), the family
of all entourages of the diagonal that contain a member of `ℬ` is a uniformity on the set `X`. -/
theorem isUniformity_uniformityOfBase_of_BU {X : Type u} {B : Set (Set (X × X))} (hB : IsBUBase B) :
    IsUniformity (uniformityOfBase B) := by
  exact isUniformity_uniformityOfBase hB

/-- Engelking 8.1.14. Let `X` be a topological space and `ℬ` a family of open subsets of `X × X` with
(BU1)–(BU3). If for every `x ∈ X` and every neighbourhood `G` of `x` some `V ∈ ℬ` has `B(x,V) ⊆ G`, then
the uniformity generated by `ℬ` is a uniformity on the space `X`. -/
theorem isUniformityOnSpace_uniformityOfBase {X : Type u} [TopologicalSpace X]
    {B : Set (Set (X × X))} (hB : IsBUBase B) (hopen : ∀ V ∈ B, IsOpen V)
    (hball : ∀ x : X, ∀ G : Set X, IsNbhd x G → ∃ V ∈ B, ballOf x V ⊆ G) :
    IsUniformityOnSpace X (uniformityOfBase B) := by
  refine ⟨isUniformity_uniformityOfBase hB, fun G => ⟨fun hG x hx => ?_, fun hG => ?_⟩⟩
  · obtain ⟨V, hV, hbV⟩ := hball x G ⟨hG, hx⟩
    exact ⟨V, ⟨hB.2.1 hV, V, hV, subset_rfl⟩, hbV⟩
  · rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨V, ⟨-, W, hW, hWV⟩, hbV⟩ := hG x hx
    have hxW : (x, x) ∈ W := (hB.2.1 hW).1 rfl
    refine ⟨ballOf x W, fun y hy => hbV (hWV hy), ?_, hxW⟩
    exact (hopen W hW).preimage (Continuous.prodMk continuous_const continuous_id)

end Engelking

end I8_1_14

section I8_1_6

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.6. The family `𝒟_X` of all entourages of the diagonal of `X` is a uniformity on `X`
(the discrete uniformity). -/
theorem discreteUniformity_isUniformity (X : Type u) :
    IsUniformity (discreteUniformity X) :=
  isUniformity_discreteUniformity X

/-- Engelking 8.1.6 (auxiliary). The ball of radius `Δ` about a point `x` is the singleton `{x}`. -/
theorem ballOf_diag_eq_singleton {X : Type u} (x : X) :
    ballOf x (SetRel.id : Set (X × X)) = {x} := by
  ext y
  rw [mem_ballOf, mem_singleton_iff]
  constructor
  · intro h
    exact (h : x = y).symm
  · intro h
    exact (h.symm : x = y)

/-- Engelking 8.1.6. The one-element family `{Δ}` is a base for the discrete uniformity `𝒟_X`. -/
theorem discreteUniformity_isBaseForUniformity_diag (X : Type u) :
    IsBaseForUniformity (discreteUniformity X) {(SetRel.id : Set (X × X))} := by
  refine ⟨singleton_subset_iff.2 (isDiagEntourage_id X), fun V hV => ?_⟩
  exact ⟨SetRel.id, mem_singleton _, hV.1⟩

/-- Engelking 8.1.6. The weight `w(𝒟_X)` of the discrete uniformity is `1`. -/
theorem discreteUniformity_uniformityWeight_eq_one (X : Type u) :
    uniformityWeight (discreteUniformity X) = 1 := by
  have hbase : IsBaseForUniformity (discreteUniformity X) {(SetRel.id : Set (X × X))} :=
    discreteUniformity_isBaseForUniformity_diag X
  apply le_antisymm
  · exact csInf_le' ⟨{(SetRel.id : Set (X × X))}, hbase, by simp⟩
  · apply le_csInf
    · exact ⟨_, {(SetRel.id : Set (X × X))}, hbase, rfl⟩
    · rintro κ ⟨B, hB, rfl⟩
      obtain ⟨W, hW⟩ := (discreteUniformity_isUniformity X).nonempty
      obtain ⟨W', hW', -⟩ := hB.2 W hW
      have hne : Cardinal.mk B ≠ 0 := by
        rw [Cardinal.mk_ne_zero_iff]
        exact ⟨⟨W', hW'⟩⟩
      exact Cardinal.one_le_iff_ne_zero.2 hne

/-- Engelking 8.1.6. Every cover of the set `X` is uniform with respect to the discrete uniformity. -/
theorem discreteUniformity_isUniformCover_of_isCoverSet (X : Type u) :
    ∀ 𝒜 : Set (Set X), IsCoverSet 𝒜 → IsUniformCover (discreteUniformity X) 𝒜 := by
  intro 𝒜 hcov
  refine ⟨hcov, SetRel.id, isDiagEntourage_id X, fun x => ?_⟩
  have hx : x ∈ ⋃₀ 𝒜 := by
    rw [hcov]
    exact mem_univ x
  obtain ⟨A, hA, hxA⟩ := hx
  refine ⟨A, hA, ?_⟩
  unfold ballCover
  rw [ballOf_diag_eq_singleton]
  exact singleton_subset_iff.2 hxA

/-- Engelking 8.1.6. Every subset of `X` is open in the topology induced by the discrete uniformity. -/
theorem discreteUniformity_isOpen_of_subset {X : Type u} (A : Set X) :
    IsOpen[topOfUniformity (discreteUniformity X) (discreteUniformity_isUniformity X)] A := by
  rw [isOpen_topOfUniformity_iff]
  intro x hx
  refine ⟨SetRel.id, isDiagEntourage_id X, ?_⟩
  rw [ballOf_diag_eq_singleton]
  exact singleton_subset_iff.2 hx

/-- Engelking 8.1.6. The discrete uniformity induces the discrete topology on `X`. -/
theorem discreteUniformity_topOfUniformity_discrete (X : Type u) :
    @DiscreteTopology X
      (topOfUniformity (discreteUniformity X) (discreteUniformity_isUniformity X)) := by
  let T : TopologicalSpace X :=
    topOfUniformity (discreteUniformity X) (discreteUniformity_isUniformity X)
  exact discreteTopology_iff_isOpen_singleton.2 fun a => discreteUniformity_isOpen_of_subset ({a} : Set X)

end Engelking

end I8_1_6

section I8_1_7

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: `(x, y)` lies in `V(x₁,…,x_k)` iff every `x_i` that equals `x` or `y` forces `x = y`. -/
private lemma mem_seqEntourage_iff {X : Type u} {k : ℕ} (xs : Fin k → X) (x y : X) :
    (x, y) ∈ seqEntourage xs ↔ ∀ i, (y = xs i ∨ x = xs i) → x = y := by
  unfold seqEntourage
  rw [mem_sdiff]
  constructor
  · rintro ⟨-, hnot⟩ i hi
    by_contra hne
    apply hnot
    rw [mem_iUnion]
    refine ⟨i, ?_, hne⟩
    rcases hi with h1 | h1
    · exact Or.inl ⟨mem_univ _, h1⟩
    · exact Or.inr ⟨h1, mem_univ _⟩
  · intro h
    refine ⟨mem_univ _, fun hmem => ?_⟩
    obtain ⟨i, hstar, hnd⟩ := mem_iUnion.1 hmem
    rcases hstar with ⟨-, h1⟩ | ⟨h1, -⟩
    · exact hnd (h i (Or.inl h1))
    · exact hnd (h i (Or.inr h1))

/-- Auxiliary: if every `x_i` occurs among the `z_j`, then `V(z₁,…,z_m) ⊆ V(x₁,…,x_k)`. -/
private lemma seqEntourage_subset_of_forall {X : Type u} {k m : ℕ} {xs : Fin k → X} {zs : Fin m → X}
    (h : ∀ i, ∃ j, zs j = xs i) : seqEntourage zs ⊆ seqEntourage xs := by
  intro p hp
  obtain ⟨x, y⟩ := p
  rw [mem_seqEntourage_iff] at hp ⊢
  intro i hi
  obtain ⟨j, hj⟩ := h i
  rw [← hj] at hi
  exact hp j hi

/-- Engelking 8.1.7. Each set `V(x₁,…,x_k)` built from finitely many points is an entourage of the diagonal. -/
theorem isDiagEntourage_seqEntourage {X : Type u} {k : ℕ} (xs : Fin k → X) :
    IsDiagEntourage (seqEntourage xs) := by
  refine ⟨fun p hp => ?_, ?_⟩
  · obtain ⟨x, y⟩ := p
    have hxy : x = y := hp
    subst hxy
    rw [mem_seqEntourage_iff]
    intro i _
    rfl
  · ext ⟨x, y⟩
    show (y, x) ∈ seqEntourage xs ↔ (x, y) ∈ seqEntourage xs
    rw [mem_seqEntourage_iff, mem_seqEntourage_iff]
    constructor <;> intro h i hi <;> exact (h i hi.symm).symm

/-- Engelking 8.1.7. Composing `V(x₁,…,x_k)` with itself gives back `V(x₁,…,x_k)`, i.e. `2V = V`. -/
theorem seqEntourage_comp_self {X : Type u} {k : ℕ} (xs : Fin k → X) :
    SetRel.comp (seqEntourage xs) (seqEntourage xs) = seqEntourage xs := by
  apply Subset.antisymm
  · rintro ⟨x, z⟩ ⟨y, hxy, hyz⟩
    rw [mem_seqEntourage_iff] at hxy hyz ⊢
    intro i hi
    rcases hi with h | h
    · have e : y = z := hyz i (Or.inl h)
      exact (hxy i (Or.inl (e.trans h))).trans e
    · have e : x = y := hxy i (Or.inr h)
      exact e.trans (hyz i (Or.inr (e.symm.trans h)))
  · intro p hp
    obtain ⟨x, z⟩ := p
    exact ⟨x, (isDiagEntourage_seqEntourage xs).1 (show (x, x) ∈ (SetRel.id : Set (X × X)) from rfl), hp⟩

/-- Engelking 8.1.7. For a single point `x`, the pair `(x, y)` with `y ≠ x` is not in `V(x)`. -/
theorem not_mem_seqEntourage_singleton {X : Type u} {x y : X} (hxy : x ≠ y) :
    (x, y) ∉ seqEntourage (fun _ : Fin 1 => x) := by
  intro hmem
  rw [mem_seqEntourage_iff] at hmem
  exact hxy (hmem 0 (Or.inr rfl))

/-- Engelking 8.1.7. For a single point `x`, the ball `B(x, V(x))` about `x` is the singleton `{x}`. -/
theorem ballOf_seqEntourage_singleton {X : Type u} (x : X) :
    ballOf x (seqEntourage (fun _ : Fin 1 => x)) = {x} := by
  ext y
  rw [mem_ballOf, mem_seqEntourage_iff, mem_singleton_iff]
  constructor
  · intro h
    exact (h 0 (Or.inr rfl)).symm
  · intro h
    exact fun _ _ => h.symm

/-- Engelking 8.1.7. The family `𝒰` of entourages of the diagonal that contain some `V(x₁,…,x_k)` is a
subfamily of the family `𝒟_X` of all entourages of the diagonal. -/
theorem seqUniformity_subset_diagEntourages (X : Type u) :
    seqUniformity X ⊆ diagEntourages X := by
  intro V hV
  obtain ⟨hd, -⟩ := hV
  exact hd

/-- Auxiliary: each `V(x₁,…,x_k)` belongs to `𝒰`. -/
private lemma seqEntourage_mem_seqUniformity {X : Type u} {k : ℕ} (xs : Fin k → X) :
    seqEntourage xs ∈ seqUniformity X :=
  ⟨isDiagEntourage_seqEntourage xs, seqEntourage xs, ⟨k, xs, rfl⟩, subset_rfl⟩

/-- Auxiliary: the family of all `V(x₁,…,x_k)` is a base satisfying (BU1)–(BU3). -/
private lemma isBUBase_seqBase (X : Type u) : IsBUBase (seqBase X) := by
  refine ⟨⟨seqEntourage (fun i : Fin 0 => i.elim0), 0, fun i : Fin 0 => i.elim0, rfl⟩, ?_, ?_, ?_, ?_⟩
  · rintro V ⟨k, xs, rfl⟩
    exact isDiagEntourage_seqEntourage xs
  · rintro V₁ ⟨k, xs, rfl⟩ V₂ ⟨m, ys, rfl⟩
    refine ⟨seqEntourage (Fin.append xs ys), ⟨k + m, Fin.append xs ys, rfl⟩, ?_⟩
    exact subset_inter
      (seqEntourage_subset_of_forall fun i => ⟨Fin.castAdd m i, Fin.append_left xs ys i⟩)
      (seqEntourage_subset_of_forall fun i => ⟨Fin.natAdd k i, Fin.append_right xs ys i⟩)
  · rintro V ⟨k, xs, rfl⟩
    exact ⟨seqEntourage xs, ⟨k, xs, rfl⟩, (seqEntourage_comp_self xs).subset⟩
  · apply Subset.antisymm
    · intro p hp
      obtain ⟨a, b⟩ := p
      show a = b
      by_contra hab
      exact not_mem_seqEntourage_singleton hab
        (hp (seqEntourage (fun _ : Fin 1 => a)) ⟨1, fun _ => a, rfl⟩)
    · intro p hp V hV
      obtain ⟨k, xs, rfl⟩ := hV
      exact (isDiagEntourage_seqEntourage xs).1 hp

/-- Engelking 8.1.7. The family `𝒰` of entourages of the diagonal containing some `V(x₁,…,x_k)` is a
uniformity on the set `X`. -/
theorem isUniformity_seqUniformity (X : Type u) : IsUniformity (seqUniformity X) :=
  isUniformity_uniformityOfBase (isBUBase_seqBase X)

/-- Engelking 8.1.7. An entourage `W` of the diagonal belongs to `𝒰` exactly when the complement of `W` is
covered by finitely many sets of the form `(X × {x_i}) ∪ ({x_i} × X)`. -/
theorem mem_seqUniformity_iff_complement_covered (X : Type u) (W : Set (X × X)) (hW : IsDiagEntourage W) :
    W ∈ seqUniformity X ↔
      ∃ (k : ℕ) (xs : Fin k → X),
        (Set.univ \ W) ⊆ ⋃ i : Fin k, ((Set.univ ×ˢ {xs i}) ∪ ({xs i} ×ˢ Set.univ) : Set (X × X)) := by
  constructor
  · intro hWU
    obtain ⟨-, V, ⟨k, xs, rfl⟩, hsub⟩ := hWU
    refine ⟨k, xs, ?_⟩
    rintro p ⟨-, hpW⟩
    by_contra hcon
    apply hpW
    apply hsub
    unfold seqEntourage
    refine ⟨mem_univ _, fun hmem => hcon ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
    exact mem_iUnion.2 ⟨i, hi.1⟩
  · rintro ⟨k, xs, hcov⟩
    refine ⟨hW, seqEntourage xs, ⟨k, xs, rfl⟩, ?_⟩
    intro p hp
    by_contra hpW
    have hpc : p ∈ Set.univ \ W := ⟨mem_univ _, hpW⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hpc)
    have hpΔ : p ∉ (SetRel.id : Set (X × X)) := fun h => hpW (hW.1 h)
    unfold seqEntourage at hp
    exact hp.2 (mem_iUnion.2 ⟨i, hi, hpΔ⟩)

/-- Engelking 8.1.7. The uniformity `𝒰` induces the discrete topology on `X`: every subset of `X` is open
in the topology induced by `𝒰`. -/
theorem isOpen_topOfUniformity_seqUniformity (X : Type u) (hU : IsUniformity (seqUniformity X)) :
    ∀ G : Set X, IsOpen[topOfUniformity (seqUniformity X) hU] G := by
  intro G
  rw [isOpen_topOfUniformity_iff]
  intro x hx
  refine ⟨seqEntourage (fun _ : Fin 1 => x), seqEntourage_mem_seqUniformity _, ?_⟩
  rw [ballOf_seqEntourage_singleton]
  exact singleton_subset_iff.2 hx

/-- Engelking 8.1.7. For an infinite set `X`, the uniformity `𝒰` is different from the discrete
uniformity `𝒟_X`. -/
theorem seqUniformity_ne_discreteUniformity (X : Type u) [Infinite X] :
    seqUniformity X ≠ discreteUniformity X := by
  intro h
  have hid : (SetRel.id : Set (X × X)) ∈ seqUniformity X := by
    rw [h]
    exact isDiagEntourage_id X
  obtain ⟨-, V, ⟨k, xs, rfl⟩, hsub⟩ := hid
  have hinf : (Set.range xs)ᶜ.Infinite := (Set.finite_range xs).infinite_compl
  obtain ⟨a, ha, b, hb, hab⟩ := hinf.nontrivial
  have hmem : (a, b) ∈ seqEntourage xs := by
    rw [mem_seqEntourage_iff]
    intro i hi
    exfalso
    rcases hi with h1 | h1
    · exact hb ⟨i, h1.symm⟩
    · exact ha ⟨i, h1.symm⟩
  exact hab (hsub hmem)

/-- Engelking 8.1.7. The uniformities `𝒰` and `𝒟_X` induce the same topology on `X`, namely the discrete
one; so distinct uniformities can induce the same topology. -/
theorem topOfUniformity_seqUniformity_eq_discreteUniformity (X : Type u)
    (hU : IsUniformity (seqUniformity X)) (hD : IsUniformity (discreteUniformity X)) :
    topOfUniformity (seqUniformity X) hU = topOfUniformity (discreteUniformity X) hD := by
  refine TopologicalSpace.ext_iff.2 fun G => ⟨fun _ => ?_, fun _ => ?_⟩
  · exact discreteUniformity_isOpen_of_subset G
  · exact isOpen_topOfUniformity_seqUniformity X hU G

/-- Auxiliary: `#𝒰_base ≤ #X` for the base `{V(x₁,…,x_k)}`, via the sigma type of finite tuples. -/
private lemma mk_seqBase_le (X : Type u) [Infinite X] :
    Cardinal.mk (seqBase X) ≤ Cardinal.mk X := by
  have hrange : seqBase X = Set.range (fun p : (Σ n : ℕ, Fin n → X) => seqEntourage p.2) := by
    ext V
    constructor
    · rintro ⟨k, xs, rfl⟩
      exact ⟨⟨k, xs⟩, rfl⟩
    · rintro ⟨⟨k, xs⟩, rfl⟩
      exact ⟨k, xs, rfl⟩
  calc Cardinal.mk (seqBase X)
      = Cardinal.mk (Set.range (fun p : (Σ n : ℕ, Fin n → X) => seqEntourage p.2)) := by rw [hrange]
    _ ≤ Cardinal.mk (Σ n : ℕ, Fin n → X) := Cardinal.mk_range_le
    _ = Cardinal.mk (List X) := Cardinal.mk_congr (List.equivSigmaTuple (α := X)).symm
    _ = Cardinal.mk X := Cardinal.mk_list_eq_mk X

/-- Auxiliary: every base of `𝒰` has cardinality at least `#X`, since each base member lies below only
finitely many of the points' singletons-entourages. -/
private lemma card_le_of_isBase (X : Type u) [Infinite X] (B : Set (Set (X × X)))
    (hB : IsBaseForUniformity (seqUniformity X) B) :
    Cardinal.mk X ≤ Cardinal.mk B := by
  have hex : ∀ x : X, ∃ W ∈ B, W ⊆ seqEntourage (fun _ : Fin 1 => x) := fun x =>
    hB.2 _ (seqEntourage_mem_seqUniformity (fun _ : Fin 1 => x))
  choose g hgB hgsub using hex
  have hfin : ∀ W ∈ B, {x : X | g x = W}.Finite := by
    intro W hWB
    have hWU : W ∈ seqUniformity X := hB.1 hWB
    obtain ⟨k, zs, hcov⟩ := (mem_seqUniformity_iff_complement_covered X W hWU.1).1 hWU
    refine (Set.finite_range zs).subset ?_
    intro x hx
    have hx' : g x = W := hx
    by_contra hxr
    obtain ⟨y, hy⟩ := (((Set.finite_range zs).union (Set.finite_singleton x)).infinite_compl).nonempty
    have hy' : y ∉ Set.range zs ∪ {x} := hy
    have hyr : y ∉ Set.range zs := fun h => hy' (Or.inl h)
    have hyx : y ≠ x := fun h => hy' (Or.inr h)
    have hnot : (x, y) ∉ W := by
      intro h
      rw [← hx'] at h
      exact not_mem_seqEntourage_singleton hyx.symm (hgsub x h)
    have hmem : (x, y) ∈ Set.univ \ W := ⟨mem_univ _, hnot⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hmem)
    rcases hi with ⟨-, h1⟩ | ⟨h1, -⟩
    · have h1' : y = zs i := h1
      exact hyr ⟨i, h1'.symm⟩
    · have h1' : x = zs i := h1
      exact hxr ⟨i, h1'.symm⟩
  obtain ⟨f, hf⟩ : ∃ f : X → B, ∀ x, (f x).1 = g x :=
    ⟨fun x => ⟨g x, hgB x⟩, fun x => rfl⟩
  have hfib : ∀ b : B, Cardinal.mk (f ⁻¹' {b}) ≤ Cardinal.aleph0 := by
    intro b
    have hs : f ⁻¹' {b} = {x : X | g x = b.1} := by
      ext x
      constructor
      · intro h
        have h' : f x = b := h
        exact (hf x).symm.trans (congrArg Subtype.val h')
      · intro h
        exact Subtype.ext ((hf x).trans h)
    rw [hs]
    exact Cardinal.mk_le_aleph0_iff.2 (hfin b.1 b.2).countable
  by_cases hBinf : B.Infinite
  · have hℵ : Cardinal.aleph0 ≤ Cardinal.mk B :=
      Cardinal.infinite_iff.1 (Set.infinite_coe_iff.2 hBinf)
    calc Cardinal.mk X ≤ Cardinal.mk B * Cardinal.aleph0 :=
          Cardinal.mk_le_mk_mul_of_mk_preimage_le f hfib
      _ ≤ Cardinal.mk B * Cardinal.mk B := by gcongr
      _ = Cardinal.mk B := Cardinal.mul_eq_self hℵ
  · exfalso
    have hBfin : B.Finite := Set.not_infinite.1 hBinf
    have hU : (⋃ W ∈ B, {x : X | g x = W}).Finite := hBfin.biUnion hfin
    exact Set.infinite_univ (hU.subset (fun x _ => Set.mem_iUnion₂.2 ⟨g x, hgB x, rfl⟩))

/-- Engelking 8.1.7. If `|X| ≥ ℵ₀`, the weight of the uniformity `𝒰` equals the cardinality of `X`. -/
theorem uniformityWeight_seqUniformity (X : Type u) (hX : Cardinal.aleph0 ≤ Cardinal.mk X) :
    uniformityWeight (seqUniformity X) = Cardinal.mk X := by
  have : Infinite X := Cardinal.infinite_iff.2 hX
  have hbase : IsBaseForUniformity (seqUniformity X) (seqBase X) := by
    refine ⟨?_, ?_⟩
    · rintro V ⟨k, xs, rfl⟩
      exact seqEntourage_mem_seqUniformity xs
    · intro V hV
      obtain ⟨-, W, hW, hWV⟩ := hV
      exact ⟨W, hW, hWV⟩
  unfold uniformityWeight
  apply le_antisymm
  · have hmem : Cardinal.mk (seqBase X) ∈
        {κ : Cardinal | ∃ B : Set (Set (X × X)), IsBaseForUniformity (seqUniformity X) B ∧
          κ = Cardinal.mk B} := ⟨seqBase X, hbase, rfl⟩
    exact (csInf_le' hmem).trans (mk_seqBase_le X)
  · apply le_csInf
    · refine ⟨Cardinal.mk (seqBase X), ?_⟩
      exact ⟨seqBase X, hbase, rfl⟩
    · rintro κ ⟨B, hB, rfl⟩
      exact card_le_of_isBase X B hB

end Engelking

end I8_1_7

section I8_1_8

open Set Topology
namespace Engelking

universe u

/-! Helpers. The entourages `{(x,y) : |x - y| < ε}` of the unit interval are open, contain the
diagonal, and (by compactness of the diagonal) every open set containing the diagonal contains one
of them. -/

/-- The entourage `{(x,y) : |x - y| < ε}` of the unit interval. -/
private def distBall (ε : ℝ) : Set (unitInterval × unitInterval) :=
  {p | dist p.1 p.2 < ε}

private lemma isOpen_distBall (ε : ℝ) : IsOpen (distBall ε) :=
  isOpen_lt (continuous_fst.dist continuous_snd) continuous_const

private lemma isDiag_distBall {ε : ℝ} (hε : 0 < ε) : IsDiagEntourage (distBall ε) := by
  refine ⟨?_, ?_⟩
  · intro p hp
    have h : p.1 = p.2 := hp
    show dist p.1 p.2 < ε
    rw [h, dist_self]
    exact hε
  · ext p
    show dist p.2 p.1 < ε ↔ dist p.1 p.2 < ε
    rw [dist_comm]

private lemma distBall_mem {ε : ℝ} (hε : 0 < ε) : distBall ε ∈ unitIntervalUniformity :=
  ⟨isDiag_distBall hε, distBall ε, isOpen_distBall ε, (isDiag_distBall hε).1, subset_rfl⟩

/-- Every open set containing the diagonal contains some `distBall ε`. -/
private lemma exists_distBall_subset {O : Set (unitInterval × unitInterval)} (hO : IsOpen O)
    (hΔ : (SetRel.id : Set (unitInterval × unitInterval)) ⊆ O) :
    ∃ ε : ℝ, 0 < ε ∧ distBall ε ⊆ O := by
  have hcl : IsClosed (SetRel.id : Set (unitInterval × unitInterval)) := isClosed_diagonal
  obtain ⟨δ, hδ, hsub⟩ := hcl.isCompact.exists_thickening_subset_open hO hΔ
  refine ⟨δ, hδ, fun p hp => hsub ?_⟩
  have hp' : dist p.1 p.2 < δ := hp
  rw [Metric.mem_thickening_iff]
  refine ⟨(p.1, p.1), rfl, ?_⟩
  rw [Prod.dist_eq, dist_self, max_lt_iff]
  exact ⟨hδ, by rw [dist_comm]; exact hp'⟩

/-- Each member `V` of the uniformity has some `W` in it with `W + W ⊆ V`. -/
private lemma comp_mem_unitInterval (V : Set (unitInterval × unitInterval))
    (hV : V ∈ unitIntervalUniformity) :
    ∃ W ∈ unitIntervalUniformity, SetRel.comp W W ⊆ V := by
  obtain ⟨-, O, hO, hΔO, hOV⟩ := hV
  obtain ⟨ε, hε, hsub⟩ := exists_distBall_subset hO hΔO
  refine ⟨distBall (ε / 2), distBall_mem (half_pos hε), ?_⟩
  rintro ⟨a, c⟩ ⟨b, hab, hbc⟩
  apply hOV
  apply hsub
  have h1 : dist a b < ε / 2 := hab
  have h2 : dist b c < ε / 2 := hbc
  show dist a c < ε
  linarith [dist_triangle a b c]

/-- The diagonal of the unit interval is not open in `I × I`. -/
private lemma diagonal_not_open :
    ¬ IsOpen (SetRel.id : Set (unitInterval × unitInterval)) := by
  intro hO
  have hf : Continuous (fun t : unitInterval => (t, (0 : unitInterval))) :=
    continuous_id.prodMk continuous_const
  have hpre := hf.isOpen_preimage _ hO
  have heq : (fun t : unitInterval => (t, (0 : unitInterval))) ⁻¹'
      (SetRel.id : Set (unitInterval × unitInterval)) = {0} := by
    ext t
    exact Iff.rfl
  rw [heq] at hpre
  rcases isClopen_iff.mp ⟨isClosed_singleton, hpre⟩ with h | h
  · have h0 : (0 : unitInterval) ∈ ({0} : Set unitInterval) := rfl
    rw [h] at h0
    exact h0
  · have h1 : (1 : unitInterval) ∈ ({0} : Set unitInterval) := by
      rw [h]
      trivial
    exact one_ne_zero (show (1 : unitInterval) = 0 from h1)

/-- Every member of the uniformity contains a point off the diagonal, at positive distance. -/
private lemma exists_pos_dist_of_mem {W : Set (unitInterval × unitInterval)}
    (hW : W ∈ unitIntervalUniformity) : ∃ p ∈ W, 0 < dist p.1 p.2 := by
  by_contra h
  have h' : ∀ p ∈ W, dist p.1 p.2 ≤ 0 := fun p hp => not_lt.mp (fun hc => h ⟨p, hp, hc⟩)
  apply diagonal_not_open
  obtain ⟨-, O, hO, hΔO, hOW⟩ := hW
  have hWΔ : W ⊆ SetRel.id := fun p hp => (dist_le_zero.mp (h' p hp) : p.1 = p.2)
  have hEq : O = SetRel.id := Subset.antisymm (hOW.trans hWΔ) hΔO
  rw [← hEq]
  exact hO

/-- Engelking 8.1.8. The entourages of the diagonal of `I × I` (for `I = [0,1]`) that contain an open
subset of `I × I` containing the diagonal form a uniformity on `I`. -/
theorem isUniformity_unitIntervalUniformity : IsUniformity unitIntervalUniformity := by
  refine ⟨⟨distBall 1, distBall_mem one_pos⟩, fun V hV => ?_, ?_, ?_, fun V hV => ?_, ?_⟩
  · obtain ⟨h, -⟩ := hV
    exact h
  · rintro V ⟨-, O, hO, hΔO, hOV⟩ W hW hVW
    exact ⟨hW, O, hO, hΔO, hOV.trans hVW⟩
  · rintro V₁ ⟨h₁, O₁, hO₁, hΔ₁, hOV₁⟩ V₂ ⟨h₂, O₂, hO₂, hΔ₂, hOV₂⟩
    exact ⟨h₁.inter h₂, O₁ ∩ O₂, hO₁.inter hO₂, subset_inter hΔ₁ hΔ₂,
      inter_subset_inter hOV₁ hOV₂⟩
  · exact comp_mem_unitInterval V hV
  · apply Subset.antisymm
    · intro p hp
      by_contra hne
      have hpos : 0 < dist p.1 p.2 := dist_pos.2 hne
      have hmem := hp (distBall (dist p.1 p.2)) (distBall_mem hpos)
      have h2 : dist p.1 p.2 < dist p.1 p.2 := hmem
      exact lt_irrefl _ h2
    · intro p hp V hV
      exact hV.1.1 hp

/-- Any finitely many members of the uniformity are avoided by some member of the uniformity. -/
private lemma exists_not_subset_finite (F : Set (Set (unitInterval × unitInterval)))
    (hF : F.Finite) :
    F ⊆ unitIntervalUniformity → ∃ V ∈ unitIntervalUniformity, ∀ W ∈ F, ¬ W ⊆ V := by
  induction F, hF using Set.Finite.induction_on with
  | empty =>
    intro _
    exact ⟨distBall 1, distBall_mem one_pos, fun W hW => by simp at hW⟩
  | @insert a s ha hs ih =>
    intro hsub
    obtain ⟨V₀, hV₀, hV₀s⟩ := ih (fun W hW => hsub (mem_insert_of_mem a hW))
    obtain ⟨p, hpa, hp⟩ := exists_pos_dist_of_mem (hsub (mem_insert a s))
    have hV₁ : distBall (dist p.1 p.2) ∈ unitIntervalUniformity := distBall_mem hp
    refine ⟨V₀ ∩ distBall (dist p.1 p.2),
      isUniformity_unitIntervalUniformity.inter V₀ hV₀ _ hV₁, ?_⟩
    intro W' hW' hsub'
    rcases hW' with h | h
    · have hpW : p ∈ W' := by rw [h]; exact hpa
      have h2 : p ∈ V₀ ∩ distBall (dist p.1 p.2) := hsub' hpW
      have h3 : dist p.1 p.2 < dist p.1 p.2 := h2.2
      exact lt_irrefl _ h3
    · exact hV₀s W' h (fun q hq => (hsub' hq).1)

/-- Every base of the uniformity is infinite. -/
private lemma infinite_of_isBase {B : Set (Set (unitInterval × unitInterval))}
    (hB : IsBaseForUniformity unitIntervalUniformity B) : B.Infinite := by
  intro hfin
  obtain ⟨V, hV, hnot⟩ := exists_not_subset_finite B hfin hB.1
  obtain ⟨W, hW, hWV⟩ := hB.2 V hV
  exact hnot W hW hWV

/-- The entourages `{(x,y) : |x - y| < 1/(n+1)}`. -/
private noncomputable def diagSeq (n : ℕ) : Set (unitInterval × unitInterval) :=
  distBall (1 / ((n : ℝ) + 1))

/-- The entourages `diagSeq n` form a base of the uniformity. -/
private lemma diagSeq_base :
    IsBaseForUniformity unitIntervalUniformity (Set.range diagSeq) := by
  refine ⟨?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact distBall_mem (by positivity)
  · intro V hV
    obtain ⟨-, O, hO, hΔO, hOV⟩ := hV
    obtain ⟨ε, hε, hsub⟩ := exists_distBall_subset hO hΔO
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨diagSeq n, ⟨n, rfl⟩, ?_⟩
    intro p hp
    have h1 : dist p.1 p.2 < 1 / ((n : ℝ) + 1) := hp
    exact hOV (hsub (lt_trans h1 hn))

/-- Engelking 8.1.8. The uniformity on `I = [0,1]` described in the example induces the natural
topology of the unit interval. -/
theorem inducedBy_unitIntervalUniformity :
    InducedBy unitIntervalUniformity (inferInstance : TopologicalSpace unitInterval) := by
  intro G
  constructor
  · intro hG x hx
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hG x hx
    refine ⟨distBall ε, distBall_mem hε, ?_⟩
    intro y hy
    apply hball
    have h : dist x y < ε := hy
    rw [Metric.mem_ball, dist_comm]
    exact h
  · intro h
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨V, hV, hball⟩ := h x hx
    obtain ⟨-, O, hO, hΔO, hOV⟩ := hV
    have hxx : (x, x) ∈ (SetRel.id : Set (unitInterval × unitInterval)) := rfl
    obtain ⟨u, v, -, hv, hxu, hxv, huv⟩ := isOpen_prod_iff.mp hO x x (hΔO hxx)
    refine ⟨v, fun y hy => hball ?_, hv, hxv⟩
    exact hOV (huv (show (x, y) ∈ u ×ˢ v from ⟨hxu, hy⟩))

/-- Engelking 8.1.8. The weight of the uniformity on `I = [0,1]` described in the example is `ℵ₀`. -/
theorem uniformityWeight_unitIntervalUniformity :
    uniformityWeight unitIntervalUniformity = Cardinal.aleph0 := by
  unfold uniformityWeight
  apply le_antisymm
  · apply csInf_le'
    refine ⟨Set.range diagSeq, diagSeq_base, ?_⟩
    have hcount : Cardinal.mk (Set.range diagSeq) ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0_iff.mpr (Set.countable_range diagSeq).to_subtype
    have hinf : Cardinal.aleph0 ≤ Cardinal.mk (Set.range diagSeq) :=
      Cardinal.infinite_iff.mp (Set.infinite_coe_iff.mpr (infinite_of_isBase diagSeq_base))
    exact le_antisymm hinf hcount
  · apply le_csInf
    · exact ⟨_, Set.range diagSeq, diagSeq_base, rfl⟩
    · rintro κ ⟨B, hB, rfl⟩
      exact Cardinal.infinite_iff.mp (Set.infinite_coe_iff.mpr (infinite_of_isBase hB))

end Engelking

end I8_1_8

section I8_1_15

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: `(x, y)` lies in `V(x₁,…,x_k)` iff every `x_i` that equals `x` or `y` forces `x = y`. -/
private lemma mem_seqEntourage_iff' {X : Type u} {k : ℕ} (xs : Fin k → X) (x y : X) :
    (x, y) ∈ seqEntourage xs ↔ ∀ i, (y = xs i ∨ x = xs i) → x = y := by
  unfold seqEntourage
  rw [mem_sdiff]
  constructor
  · rintro ⟨-, hnot⟩ i hi
    by_contra hne
    apply hnot
    rw [mem_iUnion]
    refine ⟨i, ?_, hne⟩
    rcases hi with h1 | h1
    · exact Or.inl ⟨mem_univ _, h1⟩
    · exact Or.inr ⟨h1, mem_univ _⟩
  · intro h
    refine ⟨mem_univ _, fun hmem => ?_⟩
    obtain ⟨i, hstar, hnd⟩ := mem_iUnion.1 hmem
    rcases hstar with ⟨-, h1⟩ | ⟨h1, -⟩
    · exact hnd (h i (Or.inl h1))
    · exact hnd (h i (Or.inr h1))

/-- Auxiliary: if every `x_i` occurs among the `z_j`, then `V(z₁,…,z_m) ⊆ V(x₁,…,x_k)`. -/
private lemma seqEntourage_subset_of_forall' {X : Type u} {k m : ℕ} {xs : Fin k → X}
    {zs : Fin m → X} (h : ∀ i, ∃ j, zs j = xs i) : seqEntourage zs ⊆ seqEntourage xs := by
  intro p hp
  obtain ⟨x, y⟩ := p
  rw [mem_seqEntourage_iff'] at hp ⊢
  intro i hi
  obtain ⟨j, hj⟩ := h i
  rw [← hj] at hi
  exact hp j hi

/-- Auxiliary: each `V(x₁,…,x_k)` belongs to `𝒰`. -/
private lemma seqEntourage_mem_seqUniformity' {X : Type u} {k : ℕ} (xs : Fin k → X) :
    seqEntourage xs ∈ seqUniformity X :=
  ⟨isDiagEntourage_seqEntourage xs, seqEntourage xs, ⟨k, xs, rfl⟩, subset_rfl⟩

/-- Auxiliary: the family of all `V(x₁,…,x_k)` is a base satisfying (BU1)–(BU3). -/
private lemma isBUBase_seqBase' (X : Type u) : IsBUBase (seqBase X) := by
  refine ⟨⟨seqEntourage (fun i : Fin 0 => i.elim0), 0, fun i : Fin 0 => i.elim0, rfl⟩, ?_, ?_, ?_, ?_⟩
  · rintro V ⟨k, xs, rfl⟩
    exact isDiagEntourage_seqEntourage xs
  · rintro V₁ ⟨k, xs, rfl⟩ V₂ ⟨m, ys, rfl⟩
    refine ⟨seqEntourage (Fin.append xs ys), ⟨k + m, Fin.append xs ys, rfl⟩, ?_⟩
    exact subset_inter
      (seqEntourage_subset_of_forall' fun i => ⟨Fin.castAdd m i, Fin.append_left xs ys i⟩)
      (seqEntourage_subset_of_forall' fun i => ⟨Fin.natAdd k i, Fin.append_right xs ys i⟩)
  · rintro V ⟨k, xs, rfl⟩
    exact ⟨seqEntourage xs, ⟨k, xs, rfl⟩, (seqEntourage_comp_self xs).subset⟩
  · apply Subset.antisymm
    · intro p hp
      obtain ⟨a, b⟩ := p
      show a = b
      by_contra hab
      exact not_mem_seqEntourage_singleton hab
        (hp (seqEntourage (fun _ : Fin 1 => a)) ⟨1, fun _ => a, rfl⟩)
    · intro p hp V hV
      obtain ⟨k, xs, rfl⟩ := hV
      exact (isDiagEntourage_seqEntourage xs).1 hp

/-- Engelking 8.1.15. For every set `X`, the family `seqBase X` of the sets `V(x₁,…,x_k)` of
Example 8.1.7 has the properties (BU1)–(BU3), and it is a base for the uniformity `seqUniformity X`
that it generates. -/
theorem seqBase_isBUBase_and_isBaseForUniformity_seqUniformity (X : Type u) :
    IsBUBase (seqBase X) ∧ IsBaseForUniformity (seqUniformity X) (seqBase X) := by
  refine ⟨isBUBase_seqBase' X, ⟨?_, ?_⟩⟩
  · rintro V ⟨k, xs, rfl⟩
    exact seqEntourage_mem_seqUniformity' xs
  · intro V hV
    obtain ⟨-, W, hW, hWV⟩ := hV
    exact ⟨W, hW, hWV⟩

/-- Auxiliary: the set `{(x,y) : dist x y < ε}` of the unit interval is an entourage of the diagonal. -/
private lemma isDiag_distSet {ε : ℝ} (hε : 0 < ε) :
    IsDiagEntourage {p : unitInterval × unitInterval | dist p.1 p.2 < ε} := by
  refine ⟨?_, ?_⟩
  · intro p hp
    have h : p.1 = p.2 := hp
    show dist p.1 p.2 < ε
    rw [h, dist_self]
    exact hε
  · ext p
    show dist p.2 p.1 < ε ↔ dist p.1 p.2 < ε
    rw [dist_comm]

/-- Auxiliary: the set `{(x,y) : dist x y < ε}` is open in `I × I`. -/
private lemma isOpen_distSet (ε : ℝ) :
    IsOpen {p : unitInterval × unitInterval | dist p.1 p.2 < ε} :=
  isOpen_lt (continuous_fst.dist continuous_snd) continuous_const

/-- Auxiliary: every open set containing the diagonal of `I × I` contains some `{dist < ε}`. -/
private lemma exists_distSet_subset {O : Set (unitInterval × unitInterval)} (hO : IsOpen O)
    (hΔ : (SetRel.id : Set (unitInterval × unitInterval)) ⊆ O) :
    ∃ ε : ℝ, 0 < ε ∧ {p : unitInterval × unitInterval | dist p.1 p.2 < ε} ⊆ O := by
  have hcl : IsClosed (SetRel.id : Set (unitInterval × unitInterval)) := isClosed_diagonal
  obtain ⟨δ, hδ, hsub⟩ := hcl.isCompact.exists_thickening_subset_open hO hΔ
  refine ⟨δ, hδ, fun p hp => hsub ?_⟩
  have hp' : dist p.1 p.2 < δ := hp
  rw [Metric.mem_thickening_iff]
  refine ⟨(p.1, p.1), rfl, ?_⟩
  rw [Prod.dist_eq, dist_self, max_lt_iff]
  exact ⟨hδ, by rw [dist_comm]; exact hp'⟩

/-- Engelking 8.1.15. The uniformity `unitIntervalUniformity` on `I = [0,1]` of Example 8.1.8 is
generated by a base: there is a family `B` with (BU1)–(BU3) that is a base for it. (The book does
not name the base; the claim is that the method applies.) -/
theorem exists_isBUBase_isBaseForUniformity_unitIntervalUniformity :
    ∃ B : Set (Set (unitInterval × unitInterval)),
      IsBUBase B ∧ IsBaseForUniformity unitIntervalUniformity B := by
  refine ⟨Set.range (fun n : ℕ => {p : unitInterval × unitInterval | dist p.1 p.2 < 1 / ((n : ℝ) + 1)}),
    ⟨⟨_, 0, rfl⟩, ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · -- (diagonal) every member is an entourage of the diagonal
    rintro _ ⟨n, rfl⟩
    exact isDiag_distSet (by positivity)
  · -- (BU1) the member for `max` of the two indices lies in both
    rintro _ ⟨n1, rfl⟩ _ ⟨n2, rfl⟩
    refine ⟨_, ⟨n1 + n2, rfl⟩, ?_⟩
    rintro p hp
    have h : dist p.1 p.2 < 1 / (((n1 + n2 : ℕ) : ℝ) + 1) := hp
    have hn1 : (0 : ℝ) ≤ (n2 : ℝ) := Nat.cast_nonneg n2
    have hn2 : (0 : ℝ) ≤ (n1 : ℝ) := Nat.cast_nonneg n1
    have ha1 : (0 : ℝ) < (n1 : ℝ) + 1 := by linarith
    have ha2 : (0 : ℝ) < (n2 : ℝ) + 1 := by linarith
    have hb1 : (n1 : ℝ) + 1 ≤ (((n1 + n2 : ℕ)) : ℝ) + 1 := by push_cast; linarith
    have hb2 : (n2 : ℝ) + 1 ≤ (((n1 + n2 : ℕ)) : ℝ) + 1 := by push_cast; linarith
    refine ⟨lt_of_lt_of_le h (one_div_le_one_div_of_le ha1 hb1),
      lt_of_lt_of_le h (one_div_le_one_div_of_le ha2 hb2)⟩
  · -- (BU2) a member `W` with index `2n+1` satisfies `W ∘ W ⊆ V`
    rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨2 * n + 1, rfl⟩, ?_⟩
    rintro ⟨a, c⟩ ⟨b, hab, hbc⟩
    have h1 : dist a b < 1 / ((((2 * n + 1 : ℕ)) : ℝ) + 1) := hab
    have h2 : dist b c < 1 / ((((2 * n + 1 : ℕ)) : ℝ) + 1) := hbc
    have key : 1 / ((((2 * n + 1 : ℕ)) : ℝ) + 1) + 1 / ((((2 * n + 1 : ℕ)) : ℝ) + 1)
        = 1 / ((n : ℝ) + 1) := by
      push_cast
      field_simp
      ring
    show dist a c < 1 / ((n : ℝ) + 1)
    linarith [dist_triangle a b c]
  · -- (BU3) the intersection of the family is the diagonal
    apply Subset.antisymm
    · intro p hp
      by_contra hne
      have hne' : p.1 ≠ p.2 := hne
      have hpos : 0 < dist p.1 p.2 := dist_pos.2 hne'
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      have hmem : p ∈ {q : unitInterval × unitInterval | dist q.1 q.2 < 1 / ((n : ℝ) + 1)} :=
        hp _ ⟨n, rfl⟩
      have h2 : dist p.1 p.2 < 1 / ((n : ℝ) + 1) := hmem
      linarith
    · intro p hp V hV
      obtain ⟨n, rfl⟩ := hV
      have h : p.1 = p.2 := hp
      show dist p.1 p.2 < 1 / ((n : ℝ) + 1)
      rw [h, dist_self]
      positivity
  · -- the family lies in the uniformity
    rintro _ ⟨n, rfl⟩
    refine ⟨isDiag_distSet (by positivity), {p : unitInterval × unitInterval | dist p.1 p.2 < 1 / ((n : ℝ) + 1)},
      isOpen_distSet _, ?_, subset_rfl⟩
    intro p hp
    have h : p.1 = p.2 := hp
    show dist p.1 p.2 < 1 / ((n : ℝ) + 1)
    rw [h, dist_self]
    positivity
  · -- every member of the uniformity contains some member of the family
    intro V hV
    obtain ⟨-, O, hO, hΔO, hOV⟩ := hV
    obtain ⟨ε, hε, hsub⟩ := exists_distSet_subset hO hΔO
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨_, ⟨n, rfl⟩, ?_⟩
    intro p hp
    have h1 : dist p.1 p.2 < 1 / ((n : ℝ) + 1) := hp
    exact hOV (hsub (lt_trans h1 hn))

end Engelking

end I8_1_15

section I8_1_D_UC1_UC4

open Set Topology
namespace Engelking

universe u

/-- Membership in `uniformCovers` unfolded: a cover that has a uniform refinement of the form `C(V)`. -/
private lemma mem_uniformCovers_iff' {X : Type u} {U : Set (Set (X × X))} {𝒜 : Set (Set X)} :
    𝒜 ∈ uniformCovers U ↔
      IsCoverSet 𝒜 ∧ ∃ V ∈ U, ∀ x : X, ∃ A ∈ 𝒜, ballOf x V ⊆ A :=
  Iff.rfl

/-- A point lies in its own ball for an entourage of the diagonal. -/
private lemma self_mem_ballOf' {X : Type u} {V : Set (X × X)} (hV : IsDiagEntourage V) (x : X) :
    x ∈ ballOf x V :=
  hV.1 (show (x, x) ∈ (SetRel.id : Set (X × X)) from rfl)

/-- Entourages of the diagonal are symmetric. -/
private lemma symm_mem' {X : Type u} {V : Set (X × X)} (hV : IsDiagEntourage V) {a b : X}
    (h : (a, b) ∈ V) : (b, a) ∈ V := by
  have h2 : (b, a) ∈ SetRel.inv V := h
  rw [hV.2] at h2
  exact h2

/-- For a uniformity, the family of balls `{B(x, W)}_{x ∈ X}` with `W ∈ 𝒰` is a uniform cover. -/
private lemma ballRange_mem_uniformCovers' {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {W : Set (X × X)} (hW : W ∈ U) :
    Set.range (fun z : X => ballOf z W) ∈ uniformCovers U := by
  refine mem_uniformCovers_iff'.2 ⟨?_, W, hW, fun x => ⟨ballOf x W, ⟨x, rfl⟩, subset_rfl⟩⟩
  refine eq_univ_of_forall fun x => ?_
  exact mem_sUnion.2 ⟨ballOf x W, ⟨x, rfl⟩, self_mem_ballOf' (hU.diag W hW) x⟩

/-- Engelking 8.1.D.UC1-UC4. The uniform covers of a uniformity have property (UC1): a cover
that is a refinement of a cover `ℬ` of `X` makes `ℬ` uniform as well (closure under coarsening). -/
theorem uniformCovers_closed_under_coarsening {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) :
    ∀ 𝒜 ∈ uniformCovers U, ∀ ℬ : Set (Set X), IsCoverSet ℬ → IsRefinementSet 𝒜 ℬ →
      ℬ ∈ uniformCovers U := by
  -- (UC1) does not need the uniformity axioms, only the shape of `uniformCovers`.
  have _hUnused := hU
  intro 𝒜 h𝒜 ℬ hℬ href
  obtain ⟨-, V, hV, hrefV⟩ := mem_uniformCovers_iff'.1 h𝒜
  refine mem_uniformCovers_iff'.2 ⟨hℬ, V, hV, fun x => ?_⟩
  obtain ⟨A, hA, hxA⟩ := hrefV x
  obtain ⟨B, hB, hAB⟩ := href A hA
  exact ⟨B, hB, hxA.trans hAB⟩

/-- Engelking 8.1.D.UC1-UC4. Property (UC2) for the uniform covers of a uniformity: any two uniform
covers have a common uniform refinement. -/
theorem uniformCovers_common_uniform_refinement {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) :
    ∀ 𝒜₁ ∈ uniformCovers U, ∀ 𝒜₂ ∈ uniformCovers U, ∃ 𝒜 ∈ uniformCovers U,
      IsRefinementSet 𝒜 𝒜₁ ∧ IsRefinementSet 𝒜 𝒜₂ := by
  intro 𝒜₁ h₁ 𝒜₂ h₂
  obtain ⟨-, V₁, hV₁, r₁⟩ := mem_uniformCovers_iff'.1 h₁
  obtain ⟨-, V₂, hV₂, r₂⟩ := mem_uniformCovers_iff'.1 h₂
  have hV : V₁ ∩ V₂ ∈ U := hU.inter V₁ hV₁ V₂ hV₂
  refine ⟨Set.range (fun z : X => ballOf z (V₁ ∩ V₂)), ballRange_mem_uniformCovers' hU hV, ?_, ?_⟩
  · rintro A ⟨z, rfl⟩
    obtain ⟨B, hB, hzB⟩ := r₁ z
    exact ⟨B, hB, fun y hy => hzB (mem_ballOf.2 (mem_ballOf.1 hy).1)⟩
  · rintro A ⟨z, rfl⟩
    obtain ⟨B, hB, hzB⟩ := r₂ z
    exact ⟨B, hB, fun y hy => hzB (mem_ballOf.2 (mem_ballOf.1 hy).2)⟩

/-- Engelking 8.1.D.UC1-UC4. Property (UC3) for the uniform covers of a uniformity: every uniform
cover has a uniform star refinement. -/
theorem uniformCovers_exists_uniform_star_refinement {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) :
    ∀ 𝒜 ∈ uniformCovers U, ∃ ℬ ∈ uniformCovers U, IsStarRefinementSet ℬ 𝒜 := by
  intro 𝒜 h𝒜
  obtain ⟨-, V, hV, hrefV⟩ := mem_uniformCovers_iff'.1 h𝒜
  obtain ⟨W₂, hW₂, hW₂V⟩ := hU.comp V hV
  obtain ⟨W, hW, hWW⟩ := hU.comp W₂ hW₂
  refine ⟨Set.range (fun z : X => ballOf z W), ballRange_mem_uniformCovers' hU hW, ?_⟩
  rintro ⟨B, x, rfl⟩
  obtain ⟨A, hA, hxA⟩ := hrefV x
  refine ⟨⟨A, hA⟩, ?_⟩
  intro z hz
  simp only [starOfSet, mem_iUnion, exists_prop] at hz
  obtain ⟨⟨C, y, rfl⟩, ⟨p, hpx, hpC⟩, hzC⟩ := hz
  have hxp : (x, p) ∈ W := hpx
  have hyp : (y, p) ∈ W := hpC
  have hzy : (y, z) ∈ W := hzC
  have h1 : (x, y) ∈ SetRel.comp W W :=
    SetRel.mem_comp.2 ⟨p, hxp, symm_mem' (hU.diag W hW) hyp⟩
  have h2 : (y, z) ∈ SetRel.comp W W :=
    SetRel.mem_comp.2 ⟨z, hzy, self_mem_ballOf' (hU.diag W hW) z⟩
  have h3 : (x, z) ∈ SetRel.comp W₂ W₂ :=
    SetRel.mem_comp.2 ⟨y, hWW h1, hWW h2⟩
  exact hxA (show z ∈ ballOf x V from hW₂V h3)

/-- Engelking 8.1.D.UC1-UC4. Property (UC4) for the uniform covers of a uniformity: for distinct
points `x`, `y` of `X` some uniform cover has no member containing both of them. -/
theorem uniformCovers_separate_points {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) :
    ∀ x y : X, x ≠ y → ∃ 𝒜 ∈ uniformCovers U, ∀ A ∈ 𝒜, ¬ (x ∈ A ∧ y ∈ A) := by
  intro x y hxy
  have hnot : (x, y) ∉ ⋂₀ U := by
    rw [hU.sInter_eq]
    intro h
    exact hxy (show x = y from h)
  rw [mem_sInter] at hnot
  push Not at hnot
  obtain ⟨V₀, hV₀, hnV₀⟩ := hnot
  obtain ⟨W, hW, hWV⟩ := hU.comp V₀ hV₀
  refine ⟨Set.range (fun z : X => ballOf z W), ballRange_mem_uniformCovers' hU hW, ?_⟩
  rintro A ⟨z, rfl⟩ ⟨hx, hy⟩
  have hxz : (x, z) ∈ W := symm_mem' (hU.diag W hW) hx
  exact hnV₀ (hWV (SetRel.mem_comp.2 ⟨z, hxz, hy⟩))

end Engelking

end I8_1_D_UC1_UC4

section I8_1_16

open Set Topology
namespace Engelking

universe u

/-- Some member of a cover contains the point `x`. -/
private lemma bu16_exists_mem {X : Type u} {𝒜 : Set (Set X)} (h : IsCoverSet 𝒜) (x : X) :
    ∃ H ∈ 𝒜, x ∈ H := by
  have hx : x ∈ ⋃₀ 𝒜 := by
    rw [h]
    exact mem_univ x
  exact hx

/-- Membership in `⋃{H × H : H ∈ 𝒜}` as a statement about a common member. -/
private lemma bu16_mem_coverEntourage {X : Type u} {𝒜 : Set (Set X)} {x y : X} :
    (x, y) ∈ coverEntourage 𝒜 ↔ ∃ H ∈ 𝒜, x ∈ H ∧ y ∈ H := by
  constructor
  · intro h
    obtain ⟨H, hH, hxy⟩ := mem_iUnion₂.1 h
    exact ⟨H, hH, hxy.1, hxy.2⟩
  · rintro ⟨H, hH, hx, hy⟩
    exact mem_iUnion₂.2 ⟨H, hH, hx, hy⟩

/-- For a cover, the entourage `⋃{H × H : H ∈ 𝒜}` contains the diagonal. -/
private lemma bu16_mem_self {X : Type u} {𝒜 : Set (Set X)} (h : IsCoverSet 𝒜) (x : X) :
    (x, x) ∈ coverEntourage 𝒜 := by
  obtain ⟨H, hH, hxH⟩ := bu16_exists_mem h x
  exact bu16_mem_coverEntourage.2 ⟨H, hH, hxH, hxH⟩

/-- For a cover, `⋃{H × H : H ∈ 𝒜}` is an entourage of the diagonal. -/
private lemma bu16_diag {X : Type u} {𝒜 : Set (Set X)} (h : IsCoverSet 𝒜) :
    IsDiagEntourage (coverEntourage 𝒜) := by
  refine ⟨?_, ?_⟩
  · rintro ⟨x, y⟩ hxy
    have hxy' : x = y := hxy
    subst hxy'
    exact bu16_mem_self h x
  · ext ⟨x, y⟩
    show (y, x) ∈ coverEntourage 𝒜 ↔ (x, y) ∈ coverEntourage 𝒜
    rw [bu16_mem_coverEntourage, bu16_mem_coverEntourage]
    constructor
    · rintro ⟨H, hH, h1, h2⟩
      exact ⟨H, hH, h2, h1⟩
    · rintro ⟨H, hH, h1, h2⟩
      exact ⟨H, hH, h2, h1⟩

/-- A refinement gives a smaller entourage `⋃{H × H}`. -/
private lemma bu16_coverEntourage_mono {X : Type u} {𝒜 ℬ : Set (Set X)}
    (hr : IsRefinementSet 𝒜 ℬ) : coverEntourage 𝒜 ⊆ coverEntourage ℬ := by
  rintro ⟨x, y⟩ hxy
  obtain ⟨H, hH, hx, hy⟩ := bu16_mem_coverEntourage.1 hxy
  obtain ⟨B, hB, hHB⟩ := hr H hH
  exact bu16_mem_coverEntourage.2 ⟨B, hB, hHB hx, hHB hy⟩

/-- The star of a member `H` of a star refinement lies in a member of the coarser cover. -/
private lemma bu16_star_set_subset {X : Type u} {ℬ 𝒜 : Set (Set X)}
    (hst : IsStarRefinementSet ℬ 𝒜) {H : Set X} (hH : H ∈ ℬ) :
    ∃ A ∈ 𝒜, starOfSetSet ℬ H ⊆ A := by
  obtain ⟨s, hs⟩ := hst ⟨H, hH⟩
  exact ⟨s.1, s.2, hs⟩

/-- The star of a point with respect to a star refinement lies in a member of the coarser cover. -/
private lemma bu16_star_point_subset {X : Type u} {ℬ 𝒜 : Set (Set X)}
    (hst : IsStarRefinementSet ℬ 𝒜) (hcovℬ : IsCoverSet ℬ) (x : X) :
    ∃ A ∈ 𝒜, starOfPointSet ℬ x ⊆ A := by
  obtain ⟨H, hH, hxH⟩ := bu16_exists_mem hcovℬ x
  obtain ⟨A, hA, hsub⟩ := bu16_star_set_subset hst hH
  refine ⟨A, hA, ?_⟩
  intro y hy
  apply hsub
  obtain ⟨B, hB, hxB, hyB⟩ := mem_starOfPointSet_iff.1 hy
  exact mem_starOfSet_iff.2 ⟨⟨B, hB⟩, ⟨x, hxH, hxB⟩, hyB⟩

/-- The square of the entourage of a star refinement lies in the entourage of the coarser cover. -/
private lemma bu16_comp_subset {X : Type u} {ℬ 𝒜 : Set (Set X)}
    (hst : IsStarRefinementSet ℬ 𝒜) :
    SetRel.comp (coverEntourage ℬ) (coverEntourage ℬ) ⊆ coverEntourage 𝒜 := by
  rintro ⟨x, y⟩ hxy
  obtain ⟨z, hxz, hzy⟩ := SetRel.mem_comp.1 hxy
  obtain ⟨H, hH, hxH, hzH⟩ := bu16_mem_coverEntourage.1 hxz
  obtain ⟨H', hH', hzH', hyH'⟩ := bu16_mem_coverEntourage.1 hzy
  obtain ⟨A, hA, hsub⟩ := bu16_star_set_subset hst hH
  refine bu16_mem_coverEntourage.2 ⟨A, hA, hsub ?_, hsub ?_⟩
  · exact mem_starOfSet_iff.2 ⟨⟨H, hH⟩, ⟨x, hxH, hxH⟩, hxH⟩
  · exact mem_starOfSet_iff.2 ⟨⟨H', hH'⟩, ⟨z, hzH, hzH'⟩, hyH'⟩

/-- The ball of a point with respect to `⋃{H × H : H ∈ 𝒜}` is the star of the point. -/
private lemma bu16_ballOf_coverEntourage {X : Type u} (𝒜 : Set (Set X)) (x : X) :
    ballOf x (coverEntourage 𝒜) = starOfPointSet 𝒜 x := by
  ext y
  rw [mem_ballOf, bu16_mem_coverEntourage, mem_starOfPointSet_iff]

/-- A point lies in its own star for a cover. -/
private lemma bu16_mem_starOfPointSet_self {X : Type u} {𝒜 : Set (Set X)} (h : IsCoverSet 𝒜)
    (x : X) : x ∈ starOfPointSet 𝒜 x := by
  obtain ⟨H, hH, hxH⟩ := bu16_exists_mem h x
  exact mem_starOfPointSet_iff.2 ⟨H, hH, hxH, hxH⟩

/-- The uniformity generated by `𝒞` is the one generated by the base `⋃{H × H}`. -/
private lemma bu16_eq_base {X : Type u} {𝒞 : Set (Set (Set X))}
    (hcov : ∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) :
    uniformityOfCovers 𝒞 =
      uniformityOfBase {V | IsDiagEntourage V ∧ ∃ 𝒜 ∈ 𝒞, V = coverEntourage 𝒜} := by
  ext V
  constructor
  · rintro ⟨hV, 𝒜, h𝒜, -, hsub⟩
    exact ⟨hV, coverEntourage 𝒜, ⟨bu16_diag (hcov 𝒜 h𝒜), 𝒜, h𝒜, rfl⟩, hsub⟩
  · rintro ⟨hV, W, ⟨-, 𝒜, h𝒜, rfl⟩, hWV⟩
    exact ⟨hV, 𝒜, h𝒜, bu16_diag (hcov 𝒜 h𝒜), hWV⟩

/-- Engelking 8.1.16. The entourages of the diagonal of the form `⋃{H × H : H ∈ 𝒜}` with `𝒜 ∈ 𝒞`
form a base (conditions (BU1)–(BU3)) for a uniformity on `X`. Hypotheses: `𝒞` satisfies (UC1)–(UC4),
its members are covers of `X`, and `𝒞` is nonempty (decision D7). -/
theorem isBUBase_coverEntourages {X : Type u} {𝒞 : Set (Set (Set X))}
    (hC : IsUniformCoverCollection 𝒞) (hcov : ∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) (hne : 𝒞.Nonempty) :
    IsBUBase {V | IsDiagEntourage V ∧ ∃ 𝒜 ∈ 𝒞, V = coverEntourage 𝒜} := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨𝒜, h𝒜⟩ := hne
    exact ⟨coverEntourage 𝒜, bu16_diag (hcov 𝒜 h𝒜), 𝒜, h𝒜, rfl⟩
  · rintro V ⟨hV, -⟩
    exact hV
  · rintro V₁ ⟨-, 𝒜₁, h₁, rfl⟩ V₂ ⟨-, 𝒜₂, h₂, rfl⟩
    obtain ⟨𝒜, h𝒜, r₁, r₂⟩ := hC.uc2 𝒜₁ h₁ 𝒜₂ h₂
    exact ⟨coverEntourage 𝒜, ⟨bu16_diag (hcov 𝒜 h𝒜), 𝒜, h𝒜, rfl⟩,
      subset_inter (bu16_coverEntourage_mono r₁) (bu16_coverEntourage_mono r₂)⟩
  · rintro V ⟨-, 𝒜, h𝒜, rfl⟩
    obtain ⟨ℬ, hℬ, hst⟩ := hC.uc3 𝒜 h𝒜
    exact ⟨coverEntourage ℬ, ⟨bu16_diag (hcov ℬ hℬ), ℬ, hℬ, rfl⟩, bu16_comp_subset hst⟩
  · apply Subset.antisymm
    · rintro ⟨x, y⟩ hp
      show x = y
      by_contra hxy
      obtain ⟨𝒜, h𝒜, hsep⟩ := hC.uc4 x y hxy
      obtain ⟨H, hH, hx, hy⟩ := bu16_mem_coverEntourage.1
        (hp (coverEntourage 𝒜) ⟨bu16_diag (hcov 𝒜 h𝒜), 𝒜, h𝒜, rfl⟩)
      exact hsep H hH ⟨hx, hy⟩
    · rintro ⟨x, y⟩ hp
      have hxy : x = y := hp
      subst hxy
      refine mem_sInter.2 ?_
      rintro V ⟨-, 𝒜, h𝒜, rfl⟩
      exact bu16_mem_self (hcov 𝒜 h𝒜) x

/-- Engelking 8.1.16. The uniformity generated by a collection `𝒞` of covers satisfying (UC1)–(UC4)
is a uniformity on `X`. Hypotheses as in `isBUBase_coverEntourages`. -/
theorem isUniformity_uniformityOfCovers {X : Type u} {𝒞 : Set (Set (Set X))}
    (hC : IsUniformCoverCollection 𝒞) (hcov : ∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) (hne : 𝒞.Nonempty) :
    IsUniformity (uniformityOfCovers 𝒞) := by
  rw [bu16_eq_base hcov]
  exact isUniformity_uniformityOfBase (isBUBase_coverEntourages hC hcov hne)

/-- Engelking 8.1.16. The family of entourages `⋃{H × H : H ∈ 𝒜}`, `𝒜 ∈ 𝒞`, is a base for the
uniformity generated by `𝒞`. Hypotheses as in `isBUBase_coverEntourages`. -/
theorem isBaseForUniformity_coverEntourages {X : Type u} {𝒞 : Set (Set (Set X))}
    (hC : IsUniformCoverCollection 𝒞) (hcov : ∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) (hne : 𝒞.Nonempty) :
    IsBaseForUniformity (uniformityOfCovers 𝒞)
      {V | IsDiagEntourage V ∧ ∃ 𝒜 ∈ 𝒞, V = coverEntourage 𝒜} := by
  -- the base property needs neither `hC` nor `hne` beyond the covers in `𝒞`
  have _hCUnused := hC
  have _hneUnused := hne
  refine ⟨?_, ?_⟩
  · rintro V ⟨hV, 𝒜, h𝒜, rfl⟩
    exact ⟨hV, 𝒜, h𝒜, hV, subset_rfl⟩
  · rintro V ⟨hV, 𝒜, h𝒜, -, hsub⟩
    exact ⟨coverEntourage 𝒜, ⟨bu16_diag (hcov 𝒜 h𝒜), 𝒜, h𝒜, rfl⟩, hsub⟩

/-- Engelking 8.1.16. The covers of `X` that are uniform with respect to the uniformity generated by
`𝒞` are exactly the members of `𝒞`. Hypotheses as in `isBUBase_coverEntourages`, and `X` nonempty
(over the empty set the empty family is a uniform cover that `𝒞` need not contain; D7). -/
theorem uniformCovers_uniformityOfCovers_iff {X : Type u} [Nonempty X] {𝒞 : Set (Set (Set X))}
    (hC : IsUniformCoverCollection 𝒞) (hcov : ∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) (hne : 𝒞.Nonempty) :
    ∀ 𝒜 : Set (Set X), IsCoverSet 𝒜 →
      (𝒜 ∈ uniformCovers (uniformityOfCovers 𝒞) ↔ 𝒜 ∈ 𝒞) := by
  intro 𝒜 h𝒜
  have _hneUnused := hne
  obtain ⟨x₀⟩ := ‹Nonempty X›
  constructor
  · intro h
    obtain ⟨-, V, hV, href⟩ := h
    obtain ⟨-, 𝒟, h𝒟, -, hsub⟩ := hV
    -- the star of each point with respect to `𝒟` lies in the ball of `V`
    have hstar : ∀ x : X, starOfPointSet 𝒟 x ⊆ ballOf x V := by
      intro x y hy
      rw [← bu16_ballOf_coverEntourage] at hy
      exact hsub hy
    -- hence every member of `𝒟` is contained in a member of `𝒜`
    have hrefine : IsRefinementSet 𝒟 𝒜 := by
      intro D hD
      by_cases hDne : ∃ x, x ∈ D
      · obtain ⟨x, hxD⟩ := hDne
        obtain ⟨A, hA, hxA⟩ := href x
        refine ⟨A, hA, fun y hy => ?_⟩
        exact hxA (hstar x (mem_starOfPointSet_iff.2 ⟨D, hD, hxD, hy⟩))
      · obtain ⟨A, hA, -⟩ := bu16_exists_mem h𝒜 x₀
        exact ⟨A, hA, fun y hy => (hDne ⟨y, hy⟩).elim⟩
    exact hC.uc1 𝒟 h𝒟 𝒜 h𝒜 hrefine
  · intro h𝒜𝒞
    obtain ⟨ℬ, hℬ, hst⟩ := hC.uc3 𝒜 h𝒜𝒞
    refine ⟨h𝒜, coverEntourage ℬ,
      ⟨bu16_diag (hcov ℬ hℬ), ℬ, hℬ, bu16_diag (hcov ℬ hℬ), subset_rfl⟩, ?_⟩
    intro x
    obtain ⟨A, hA, hsubA⟩ := bu16_star_point_subset hst (hcov ℬ hℬ) x
    refine ⟨A, hA, ?_⟩
    show ballOf x (coverEntourage ℬ) ⊆ A
    rw [bu16_ballOf_coverEntourage]
    exact hsubA

/-- Engelking 8.1.16 (second part). Suppose `X` is a topological space, the members of `𝒞` are open
covers, and for every point `x` and every neighbourhood `G` of `x` some `𝒜 ∈ 𝒞` has its star at `x`
inside `G`. Then the uniformity generated by `𝒞` is a uniformity on the space `X`. Here
`starOfPointSet 𝒜 x` is `St(x, 𝒜)`. -/
theorem isUniformityOnSpace_uniformityOfCovers {X : Type u} [TopologicalSpace X]
    {𝒞 : Set (Set (Set X))}
    (hC : IsUniformCoverCollection 𝒞) (hcov : ∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) (hne : 𝒞.Nonempty)
    (hopen : ∀ 𝒜 ∈ 𝒞, ∀ A ∈ 𝒜, IsOpen A)
    (hstar : ∀ x : X, ∀ G : Set X, IsNbhd x G → ∃ 𝒜 ∈ 𝒞, starOfPointSet 𝒜 x ⊆ G) :
    IsUniformityOnSpace X (uniformityOfCovers 𝒞) := by
  refine ⟨isUniformity_uniformityOfCovers hC hcov hne, ?_⟩
  unfold InducedBy
  intro G
  constructor
  · intro hG x hx
    obtain ⟨𝒜, h𝒜, hsubG⟩ := hstar x G ⟨hG, hx⟩
    obtain ⟨ℬ, hℬ, hst⟩ := hC.uc3 𝒜 h𝒜
    refine ⟨coverEntourage ℬ, ⟨bu16_diag (hcov ℬ hℬ), ℬ, hℬ, bu16_diag (hcov ℬ hℬ), subset_rfl⟩, ?_⟩
    rw [bu16_ballOf_coverEntourage]
    obtain ⟨A, hA, hsubA⟩ := bu16_star_point_subset hst (hcov ℬ hℬ) x
    have hxA : x ∈ A := hsubA (bu16_mem_starOfPointSet_self (hcov ℬ hℬ) x)
    intro y hy
    exact hsubG (mem_starOfPointSet_iff.2 ⟨A, hA, hxA, hsubA hy⟩)
  · intro hG
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨V, ⟨-, 𝒟, h𝒟, -, hsubV⟩, hball⟩ := hG x hx
    obtain ⟨H, hH, hxH⟩ := bu16_exists_mem (hcov 𝒟 h𝒟) x
    refine ⟨H, ?_, hopen 𝒟 h𝒟 H hH, hxH⟩
    intro y hy
    have hxy : (x, y) ∈ V := hsubV (bu16_mem_coverEntourage.2 ⟨H, hH, hxH, hy⟩)
    exact hball (mem_ballOf.2 hxy)

end Engelking

end I8_1_16

section I8_1_17

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.17. In a group, the identity is unique: any element that acts as a two-sided
identity for every element equals the identity `1`. -/
theorem identity_eq_one_of_forall_mul_eq {G : Type u} [Group G] (e : G)
    (he : ∀ x : G, x * e = x ∧ e * x = x) :
    e = 1 := by
  -- Apply the hypothesis to `x = 1`: the left-hand identity `1 * e = 1` reads `e = 1`.
  have h := (he 1).1
  simpa using h

/-- Engelking 8.1.17. In a group, every element has exactly one inverse element: for each `x`
there is a unique `y` with `x * y = 1`. -/
theorem existsUnique_mul_eq_one {G : Type u} [Group G] (x : G) :
    ∃! y : G, x * y = 1 := by
  -- The candidate is `x⁻¹`; any `y` with `x * y = 1` must equal `x⁻¹`.
  refine ⟨x⁻¹, mul_inv_cancel x, fun y hy => ?_⟩
  exact (inv_eq_of_mul_eq_one_right hy).symm

end Engelking

end I8_1_17

section I8_1_D_UP1_UP2

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.UP1-UP2, property (UP1). For a uniformity `𝒰` on a set `X`, the maximum of two
pseudometrics that are uniform with respect to `𝒰` is again uniform with respect to `𝒰`. -/
theorem isUniformPseudometric_max_of_isUniformPseudometric {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U)
    {ρ₁ ρ₂ : X → X → ℝ} (h₁ : IsUniformPseudometric U ρ₁) (h₂ : IsUniformPseudometric U ρ₂) :
    IsUniformPseudometric U (fun x y => max (ρ₁ x y) (ρ₂ x y)) := by
  obtain ⟨⟨r1, n1, s1, t1⟩, u1⟩ := h₁
  obtain ⟨⟨r2, n2, s2, t2⟩, u2⟩ := h₂
  refine ⟨⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩, fun ε hε => ?_⟩
  · show max (ρ₁ x x) (ρ₂ x x) = 0
    rw [r1 x, r2 x, max_self]
  · show 0 ≤ max (ρ₁ x y) (ρ₂ x y)
    exact le_max_of_le_left (n1 x y)
  · show max (ρ₁ x y) (ρ₂ x y) = max (ρ₁ y x) (ρ₂ y x)
    rw [s1 x y, s2 x y]
  · show max (ρ₁ x z) (ρ₂ x z) ≤ max (ρ₁ x y) (ρ₂ x y) + max (ρ₁ y z) (ρ₂ y z)
    refine max_le ?_ ?_
    · linarith [t1 x y z, le_max_left (ρ₁ x y) (ρ₂ x y), le_max_left (ρ₁ y z) (ρ₂ y z)]
    · linarith [t2 x y z, le_max_right (ρ₁ x y) (ρ₂ x y), le_max_right (ρ₁ y z) (ρ₂ y z)]
  · obtain ⟨V₁, hV₁, hV₁ε⟩ := u1 ε hε
    obtain ⟨V₂, hV₂, hV₂ε⟩ := u2 ε hε
    refine ⟨V₁ ∩ V₂, hU.inter V₁ hV₁ V₂ hV₂, fun x y hxy => ?_⟩
    show max (ρ₁ x y) (ρ₂ x y) < ε
    exact max_lt (hV₁ε x y hxy.1) (hV₂ε x y hxy.2)

/-- Engelking 8.1.D.UP1-UP2, property (UP2). For a uniformity `𝒰` on a set `X`, any two distinct
points `x` and `y` are separated by some pseudometric that is uniform with respect to `𝒰`, i.e.
that pseudometric takes a positive value at `(x, y)`. -/
theorem exists_isUniformPseudometric_pos_of_ne {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) (x y : X) (hxy : x ≠ y) :
    ∃ ρ : X → X → ℝ, IsUniformPseudometric U ρ ∧ 0 < ρ x y := by
  -- By (U4), `(x, y)` misses some entourage `V ∈ 𝒰`, since `x ≠ y`.
  obtain ⟨V, hV, hxV⟩ : ∃ V ∈ U, (x, y) ∉ V := by
    by_contra hcon
    have hmem : (x, y) ∈ ⋂₀ U := Set.mem_sInter.2 (fun V hV => by
      by_contra h
      exact hcon ⟨V, hV, h⟩)
    rw [hU.sInter_eq] at hmem
    exact hxy hmem
  -- Corollary 8.1.11 gives a uniform pseudometric whose small pairs lie in `V`.
  obtain ⟨ρ, hρ, hball⟩ := exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U hU V hV
  refine ⟨ρ, hρ, ?_⟩
  by_contra hle
  have hle' : ρ x y ≤ 0 := not_lt.1 hle
  have hmem : (x, y) ∈ {p : X × X | ρ p.1 p.2 < 1} := by
    show ρ x y < 1
    linarith
  exact hxV (hball hmem)

end Engelking

end I8_1_D_UP1_UP2

section I8_1_18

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

end I8_1_18

section I8_1_19

open Set Topology
namespace Engelking

universe u

/-! Helpers for formula (9). A term `|f_i(x) - f_i(y)|` is at most `ρ_{f₁,…,f_k}(x,y)`, and the
maximum is a finite supremum, so all the bounds below reduce to these two facts. -/

private lemma abs_le_fnPseudometric {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (i : Fin k) (x y : X) :
    |fs i x - fs i y| ≤ fnPseudometric fs x y :=
  le_ciSup (f := fun j => |fs j x - fs j y|) (Set.finite_range _).bddAbove i

private lemma fnPseudometric_nonneg {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (x y : X) :
    0 ≤ fnPseudometric fs x y := by
  show 0 ≤ ⨆ i, |fs i x - fs i y|
  exact Real.iSup_nonneg fun i => abs_nonneg _

private lemma fnPseudometric_le {X : Type u} {k : ℕ} {fs : Fin k → X → ℝ} {x y : X} {a : ℝ}
    (ha : 0 ≤ a) (h : ∀ i, |fs i x - fs i y| ≤ a) : fnPseudometric fs x y ≤ a := by
  show ⨆ i, |fs i x - fs i y| ≤ a
  exact Real.iSup_le h ha

/-- For a single function, formula (9) is just the absolute difference. -/
private lemma fnPseudometric_singleton {X : Type u} (g : X → ℝ) (x y : X) :
    fnPseudometric ![g] x y = |g x - g y| := by
  apply le_antisymm
  · refine fnPseudometric_le (abs_nonneg _) fun i => ?_
    rw [Subsingleton.elim i 0]
    simp
  · simpa using abs_le_fnPseudometric ![g] 0 x y

/-- Formula (9) defines a pseudometric (no hypothesis on the `fs i` is needed). -/
private lemma isPseudometric_fnPseudometric {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) :
    IsPseudometric (fnPseudometric fs) := by
  refine ⟨fun x => ?_, fun x y => fnPseudometric_nonneg fs x y, fun x y => ?_, fun x y z => ?_⟩
  · exact le_antisymm (fnPseudometric_le le_rfl fun i => by simp) (fnPseudometric_nonneg fs x x)
  · apply le_antisymm
    · exact fnPseudometric_le (fnPseudometric_nonneg fs y x) fun i => by
        rw [abs_sub_comm]; exact abs_le_fnPseudometric fs i y x
    · exact fnPseudometric_le (fnPseudometric_nonneg fs x y) fun i => by
        rw [abs_sub_comm]; exact abs_le_fnPseudometric fs i x y
  · refine fnPseudometric_le (add_nonneg (fnPseudometric_nonneg fs x y)
      (fnPseudometric_nonneg fs y z)) fun i => ?_
    exact (abs_sub_le (fs i x) (fs i y) (fs i z)).trans
      (add_le_add (abs_le_fnPseudometric fs i x y) (abs_le_fnPseudometric fs i y z))

private lemma isPseudometric_of_mem_fnPseudometricFamily {X : Type u} {F : Set (X → ℝ)} :
    ∀ ρ ∈ fnPseudometricFamily F, IsPseudometric ρ := by
  rintro _ ⟨k, fs, -, rfl⟩
  exact isPseudometric_fnPseudometric fs

/-- (UP1) for the families of formula (9): the maximum of two members is again a member, by
concatenating the two finite lists of functions. -/
private lemma up1_fnPseudometricFamily {X : Type u} (F : Set (X → ℝ)) :
    ∀ ρ₁ ∈ fnPseudometricFamily F, ∀ ρ₂ ∈ fnPseudometricFamily F,
      (fun x y => max (ρ₁ x y) (ρ₂ x y)) ∈ fnPseudometricFamily F := by
  rintro _ ⟨k, fs, hfs, rfl⟩ _ ⟨l, gs, hgs, rfl⟩
  refine ⟨k + l, Fin.append fs gs, fun i => ?_, ?_⟩
  · induction i using Fin.addCases with
    | left j => rw [Fin.append_left]; exact hfs j
    | right j => rw [Fin.append_right]; exact hgs j
  · funext x y
    show max (fnPseudometric fs x y) (fnPseudometric gs x y) =
      fnPseudometric (Fin.append fs gs) x y
    apply le_antisymm
    · refine max_le ?_ ?_
      · refine fnPseudometric_le (fnPseudometric_nonneg _ _ _) fun j => ?_
        have h := abs_le_fnPseudometric (Fin.append fs gs) (Fin.castAdd l j) x y
        rwa [Fin.append_left] at h
      · refine fnPseudometric_le (fnPseudometric_nonneg _ _ _) fun j => ?_
        have h := abs_le_fnPseudometric (Fin.append fs gs) (Fin.natAdd k j) x y
        rwa [Fin.append_right] at h
    · refine fnPseudometric_le ((fnPseudometric_nonneg _ _ _).trans (le_max_left _ _)) fun i => ?_
      induction i using Fin.addCases with
      | left j =>
        rw [Fin.append_left]
        exact (abs_le_fnPseudometric fs j x y).trans (le_max_left _ _)
      | right j =>
        rw [Fin.append_right]
        exact (abs_le_fnPseudometric gs j x y).trans (le_max_right _ _)

/-- (UP2) for the families of formula (9), given that `F` separates points. -/
private lemma up2_fnPseudometricFamily {X : Type u} {F : Set (X → ℝ)}
    (hF : ∀ x y : X, x ≠ y → ∃ f ∈ F, f x ≠ f y) :
    ∀ x y : X, x ≠ y → ∃ ρ ∈ fnPseudometricFamily F, 0 < ρ x y := by
  intro x y hxy
  obtain ⟨f, hf, hne⟩ := hF x y hxy
  refine ⟨fnPseudometric ![f], ⟨1, ![f], fun i => ?_, rfl⟩, ?_⟩
  · rw [Subsingleton.elim i 0]
    exact hf
  · rw [fnPseudometric_singleton]
    exact abs_pos.2 (sub_ne_zero.2 hne)

/-- Constant zero functions lie in both `C(X)` and `C*(X)`, so the families are nonempty. -/
private lemma fnPseudometricFamily_nonempty {X : Type u} {F : Set (X → ℝ)}
    (h0 : (fun _ : X => (0 : ℝ)) ∈ F) : (fnPseudometricFamily F).Nonempty :=
  ⟨fnPseudometric ![fun _ : X => (0 : ℝ)], ⟨1, ![fun _ : X => (0 : ℝ)],
    fun i => by rw [Subsingleton.elim i 0]; exact h0, rfl⟩⟩

private lemma zero_mem_contRealFuns {X : Type u} [TopologicalSpace X] :
    (fun _ : X => (0 : ℝ)) ∈ contRealFuns X :=
  continuous_const

private lemma zero_mem_contBoundedRealFuns {X : Type u} [TopologicalSpace X] :
    (fun _ : X => (0 : ℝ)) ∈ contBoundedRealFuns X :=
  ⟨continuous_const, 0, 0, by rintro _ ⟨z, rfl⟩; exact ⟨le_rfl, le_rfl⟩⟩

/-- Tychonoff: a point is separated from a closed set `A ∌ x` by a bounded continuous function with
value `0` at `x` and value `1` on `A`. -/
private lemma exists_cbrf_of_sep {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (x : X)
    {A : Set X} (hAc : IsClosed A) (hxA : x ∉ A) :
    ∃ f ∈ contBoundedRealFuns X, f x = 0 ∧ ∀ a ∈ A, f a = 1 := by
  obtain ⟨f, hfc, hfx, hfA⟩ := hX.2 x A hAc hxA
  refine ⟨fun z => (f z : ℝ), ⟨continuous_subtypeVal.comp hfc, 0, 1, ?_⟩, ?_, fun a ha => ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact (f z).2
  · simp [hfx]
  · simp [hfA a ha]

/-- Tychonoff: distinct points are separated by a bounded continuous function. -/
private lemma tychonoff_sep {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    ∀ x y : X, x ≠ y → ∃ f ∈ contBoundedRealFuns X, f x ≠ f y := by
  intro x y hxy
  have hcl : IsClosed ({y} : Set X) := by
    have : T1Space X := hX.1
    exact isClosed_singleton
  obtain ⟨f, hf, hfx, hfA⟩ :=
    exists_cbrf_of_sep hX x hcl (fun h => hxy (mem_singleton_iff.1 h))
  exact ⟨f, hf, by rw [hfx, hfA y rfl]; norm_num⟩

private lemma tychonoff_sep_real {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    ∀ x y : X, x ≠ y → ∃ f ∈ contRealFuns X, f x ≠ f y := by
  intro x y hxy
  obtain ⟨f, hf, h⟩ := tychonoff_sep hX x y hxy
  exact ⟨f, hf.1, h⟩

/-- Each member of the family of formula (9) built from continuous functions is continuous on
`X × X`: a finite supremum of continuous functions. -/
private lemma continuous_fnPseudometric_prod {X : Type u} [TopologicalSpace X] {k : ℕ}
    {fs : Fin k → X → ℝ} (hfs : ∀ i, Continuous (fs i)) :
    Continuous (fun p : X × X => fnPseudometric fs p.1 p.2) := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have h : (fun p : X × X => fnPseudometric fs p.1 p.2) = fun _ => 0 := by
      funext p
      show (⨆ i : Fin 0, |fs i p.1 - fs i p.2|) = 0
      exact Real.iSup_of_isEmpty _
    rw [h]
    exact continuous_const
  · have : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
    have hc : ∀ i : Fin k, Continuous (fun p : X × X => |fs i p.1 - fs i p.2|) := fun i =>
      continuous_abs.comp (((hfs i).comp continuous_fst).sub ((hfs i).comp continuous_snd))
    have h : (fun p : X × X => fnPseudometric fs p.1 p.2) =
        fun p => Finset.univ.sup' Finset.univ_nonempty (fun i => |fs i p.1 - fs i p.2|) := by
      funext p
      exact (Finset.sup'_univ_eq_ciSup (fun i => |fs i p.1 - fs i p.2|)).symm
    rw [h]
    apply Continuous.finset_sup'_apply Finset.univ_nonempty
    intro i _
    exact hc i

/-- Engelking 8.1.19. For a Tychonoff space `X` and any finite sequence `f₁, …, f_k` of continuous
real-valued functions, the function `ρ_{f₁,…,f_k}` of formula (9) is a pseudometric on `X`. -/
theorem isPseudometric_fnPseudometric_of_contRealFuns {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {k : ℕ} (fs : Fin k → X → ℝ) (hfs : ∀ i, fs i ∈ contRealFuns X) :
    IsPseudometric (fnPseudometric fs) := by
  have _hX := hX
  have _hfs := hfs
  exact isPseudometric_fnPseudometric fs

/-- Engelking 8.1.19. The family `𝒫` of pseudometrics `ρ_{f₁,…,f_k}` with `f_i ∈ C(X)` on a Tychonoff
space has properties (UP1) and (UP2). -/
theorem isUniformPseudometricFamily_contRealFuns {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsUniformPseudometricFamily (fnPseudometricFamily (contRealFuns X)) :=
  ⟨up1_fnPseudometricFamily _, up2_fnPseudometricFamily (tychonoff_sep_real hX)⟩

/-- Engelking 8.1.19. The family `𝒫*` of pseudometrics `ρ_{f₁,…,f_k}` with `f_i ∈ C*(X)` on a Tychonoff
space has properties (UP1) and (UP2). -/
theorem isUniformPseudometricFamily_contBoundedRealFuns {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsUniformPseudometricFamily (fnPseudometricFamily (contBoundedRealFuns X)) :=
  ⟨up1_fnPseudometricFamily _, up2_fnPseudometricFamily (tychonoff_sep hX)⟩

/-- Engelking 8.1.19. The family `𝒫*` is a subfamily of `𝒫`. -/
theorem fnPseudometricFamily_contBoundedRealFuns_subset {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    fnPseudometricFamily (contBoundedRealFuns X) ⊆ fnPseudometricFamily (contRealFuns X) := by
  have _hX := hX
  rintro ρ ⟨k, fs, hfs, rfl⟩
  exact ⟨k, fs, fun i => (hfs i).1, rfl⟩

/-- Engelking 8.1.19. Every pseudometric in `𝒫` is a continuous function from `X × X` to the reals. -/
theorem continuous_of_mem_fnPseudometricFamily_contRealFuns {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ρ : X → X → ℝ} (hρ : ρ ∈ fnPseudometricFamily (contRealFuns X)) :
    Continuous (fun p : X × X => ρ p.1 p.2) := by
  have _hX := hX
  obtain ⟨k, fs, hfs, rfl⟩ := hρ
  exact continuous_fnPseudometric_prod (fun i => hfs i)

/-- Engelking 8.1.19. For a Tychonoff space `X`, a point `x` and a nonempty closed set `A` with `x ∉ A`,
there is a bounded continuous real function `f` with `f(x) = 0` and `f(A) ⊆ {1}`. -/
theorem exists_contBoundedRealFun_of_not_mem_closed {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (x : X) {A : Set X} (hA : A.Nonempty) (hAc : IsClosed A) (hxA : x ∉ A) :
    ∃ f ∈ contBoundedRealFuns X, f x = 0 ∧ ∀ a ∈ A, f a = 1 := by
  have _hA := hA
  exact exists_cbrf_of_sep hX x hAc hxA

/-- Engelking 8.1.19. For a bounded continuous `f` with `f(x) = 0` and `f(A) ⊆ {1}` on a nonempty set `A`,
the infimum of the values of `ρ_f(x, a)` over `a ∈ A` equals `1`. -/
theorem sInf_fnPseudometric_image_eq_one {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (x : X) {A : Set X} (hA : A.Nonempty) {f : X → ℝ}
    (hf : f ∈ contBoundedRealFuns X) (hfx : f x = 0) (hfA : ∀ a ∈ A, f a = 1) :
    sInf ((fun a => fnPseudometric ![f] x a) '' A) = 1 := by
  have _hX := hX
  have _hf := hf
  obtain ⟨a₀, ha₀⟩ := hA
  have hval : ∀ a ∈ A, fnPseudometric ![f] x a = 1 := by
    intro a ha
    rw [fnPseudometric_singleton, hfx, hfA a ha]
    norm_num
  have himg : (fun a => fnPseudometric ![f] x a) '' A = {1} :=
    Set.eq_singleton_iff_unique_mem.2
      ⟨⟨a₀, ha₀, hval a₀ ha₀⟩, by rintro _ ⟨a, ha, rfl⟩; exact hval a ha⟩
  rw [himg, csInf_singleton]

/-- Engelking 8.1.19. The uniformity `𝒞` generated by `𝒫` is a uniformity on the Tychonoff space `X`. -/
theorem isUniformity_uniformityC {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    IsUniformity (uniformityC X) :=
  isUniformity_uniformityOfPseudometrics (fnPseudometricFamily (contRealFuns X))
    (isUniformPseudometricFamily_contRealFuns hX) isPseudometric_of_mem_fnPseudometricFamily
    (fnPseudometricFamily_nonempty zero_mem_contRealFuns)

/-- Engelking 8.1.19. The uniformity `𝒞*` generated by `𝒫*` is a uniformity on the Tychonoff space `X`. -/
theorem isUniformity_uniformityCStar {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    IsUniformity (uniformityCStar X) :=
  isUniformity_uniformityOfPseudometrics (fnPseudometricFamily (contBoundedRealFuns X))
    (isUniformPseudometricFamily_contBoundedRealFuns hX) isPseudometric_of_mem_fnPseudometricFamily
    (fnPseudometricFamily_nonempty zero_mem_contBoundedRealFuns)

/-- Engelking 8.1.19. The topology induced by the uniformity `𝒞` is the original topology of the
Tychonoff space `X`. -/
theorem inducedBy_uniformityC {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    InducedBy (uniformityC X) inferInstance := by
  have hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ ρ ∈ fnPseudometricFamily (contRealFuns X), 0 < sInf ((fun a => ρ x a) '' A) := by
    intro x A hA hAc hxA
    obtain ⟨f, hf, hfx, hfA⟩ := exists_cbrf_of_sep hX x hAc hxA
    refine ⟨fnPseudometric ![f], ⟨1, ![f], fun i => ?_, rfl⟩, ?_⟩
    · rw [Subsingleton.elim i 0]
      exact hf.1
    · rw [sInf_fnPseudometric_image_eq_one hX x hA hf hfx hfA]
      norm_num
  exact (isUniformityOnSpace_uniformityOfPseudometrics (fnPseudometricFamily (contRealFuns X))
    (isUniformPseudometricFamily_contRealFuns hX) isPseudometric_of_mem_fnPseudometricFamily
    (fnPseudometricFamily_nonempty zero_mem_contRealFuns)
    (fun ρ hρ => continuous_of_mem_fnPseudometricFamily_contRealFuns hX hρ) hsep).2

/-- Engelking 8.1.19. The topology induced by the uniformity `𝒞*` is the original topology of the
Tychonoff space `X`. -/
theorem inducedBy_uniformityCStar {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    InducedBy (uniformityCStar X) inferInstance := by
  have hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ ρ ∈ fnPseudometricFamily (contBoundedRealFuns X),
        0 < sInf ((fun a => ρ x a) '' A) := by
    intro x A hA hAc hxA
    obtain ⟨f, hf, hfx, hfA⟩ := exists_cbrf_of_sep hX x hAc hxA
    refine ⟨fnPseudometric ![f], ⟨1, ![f], fun i => ?_, rfl⟩, ?_⟩
    · rw [Subsingleton.elim i 0]
      exact hf
    · rw [sInf_fnPseudometric_image_eq_one hX x hA hf hfx hfA]
      norm_num
  exact (isUniformityOnSpace_uniformityOfPseudometrics (fnPseudometricFamily (contBoundedRealFuns X))
    (isUniformPseudometricFamily_contBoundedRealFuns hX) isPseudometric_of_mem_fnPseudometricFamily
    (fnPseudometricFamily_nonempty zero_mem_contBoundedRealFuns)
    (fun ρ hρ => continuous_of_mem_fnPseudometricFamily_contRealFuns hX
      (fnPseudometricFamily_contBoundedRealFuns_subset hX hρ)) hsep).2

end Engelking

end I8_1_19

section I8_1_D_distance_properties

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.distance-properties (1). For an entourage `V` of the diagonal, the distance
`|x - x|` from a point to itself is less than `V`. -/
theorem distLT_self_of_mem_diagEntourages {X : Type u} (V : Set (X × X))
    (hV : V ∈ diagEntourages X) (x : X) : DistLT V x x := by
  have hdiag : (x, x) ∈ (SetRel.id : Set (X × X)) := rfl
  exact hV.1 hdiag

/-- Engelking 8.1.D.distance-properties (2). For an entourage `V` of the diagonal, `|x - y| < V`
holds exactly when `|y - x| < V` does. -/
theorem distLT_comm_iff_of_mem_diagEntourages {X : Type u} (V : Set (X × X))
    (hV : V ∈ diagEntourages X) (x y : X) : DistLT V x y ↔ DistLT V y x := by
  have h : (x, y) ∈ SetRel.inv V ↔ (x, y) ∈ V := by rw [hV.2]
  exact h.symm

/-- Engelking 8.1.D.distance-properties (3). If `|x - y| < V₁` and `|y - z| < V₂` for entourages
`V₁`, `V₂` of the diagonal, then `|x - z| < V₁ + V₂`, where `V₁ + V₂` is the composition
`SetRel.comp V₁ V₂`. -/
theorem distLT_comp_of_distLT {X : Type u} (V₁ V₂ : Set (X × X))
    (hV₁ : V₁ ∈ diagEntourages X) (hV₂ : V₂ ∈ diagEntourages X) (x y z : X)
    (h₁ : DistLT V₁ x y) (h₂ : DistLT V₂ y z) : DistLT (SetRel.comp V₁ V₂) x z := by
  -- The entourage hypotheses are not needed: composition of the two relations already works.
  have _unused₁ := hV₁
  have _unused₂ := hV₂
  exact ⟨y, h₁, h₂⟩

end Engelking

end I8_1_D_distance_properties

section I8_1_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.2. If the topology of `X` is induced by a uniformity `𝒰`, then the interior of a set `A`
is the set of points `x` having some `𝒰`-ball `B(x, V)` contained in `A`. -/
theorem interior_eq_setOf_ballOf_subset_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) (A : Set X) :
    interior A = {x : X | ∃ V ∈ U, ballOf x V ⊆ A} := by
  -- every entourage in `U` contains the diagonal, since `⋂ U = Δ`
  have hdiag : ∀ W ∈ U, (SetRel.id : Set (X × X)) ⊆ W := by
    intro W hW
    have h : (SetRel.id : Set (X × X)) ⊆ ⋂₀ U := by
      rw [hU.1.sInter_eq]
    exact h.trans (sInter_subset_of_mem hW)
  -- the set `B` of the statement
  set B : Set X := {x : X | ∃ V ∈ U, ballOf x V ⊆ A} with hB
  -- a point lies in its own ball
  have self_mem : ∀ (V : Set (X × X)), V ∈ U → ∀ x : X, x ∈ ballOf x V := by
    intro V hV x
    exact mem_ballOf.2 (hdiag V hV rfl)
  -- `B` is `𝒰`-open, by the book's argument with `2W ⊆ V`
  have hBopen : IsOpen B := by
    rw [hU.2 B]
    rintro x ⟨V, hV, hxV⟩
    obtain ⟨W, hW, hWV⟩ := hU.1.comp V hV
    refine ⟨W, hW, fun y hy => ?_⟩
    -- for `y ∈ B(x, W)` we have `B(y, W) ⊆ B(x, V) ⊆ A`
    refine ⟨W, hW, fun z hz => hxV ?_⟩
    apply hWV
    exact ⟨y, mem_ballOf.1 hy, mem_ballOf.1 hz⟩
  ext x
  constructor
  · intro hx
    -- `interior A` is open, so `x` has a ball inside `interior A ⊆ A`
    have hopen : IsOpen (interior A) := isOpen_interior
    obtain ⟨V, hV, hVsub⟩ := (hU.2 (interior A)).1 hopen x hx
    exact ⟨V, hV, hVsub.trans interior_subset⟩
  · intro hx
    -- `B` is an open subset of `A`, hence contained in the interior
    have hBA : B ⊆ A := by
      intro y ⟨V, hV, hyV⟩
      exact hyV (self_mem V hV y)
    exact interior_maximal hBA hBopen hx

end Engelking

end I8_1_2

section I8_1_20

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.20. A topological space is uniformizable, meaning its topology is induced by some
uniformity on the underlying set, if and only if it is a Tychonoff space. -/
theorem isUniformizable_iff_isTychonoff (X : Type u) [TopologicalSpace X] :
    IsUniformizable X ↔ IsTychonoff X := by
  constructor
  · -- A space whose topology is induced by a uniformity `U` is the topology of `U`, which is
    -- Tychonoff by Corollary 8.1.13.
    rintro ⟨U, hU, hInd⟩
    have heq : (inferInstance : TopologicalSpace X) = topOfUniformity U hU := by
      refine TopologicalSpace.ext (funext fun G => propext ?_)
      exact (hInd G).trans (inducedBy_topOfUniformity hU G).symm
    have h := isTychonoff_topOfUniformity U hU
    rw [← heq] at h
    exact h
  · -- For a Tychonoff space, the uniformity `𝒞` of Example 8.1.19 induces the topology.
    intro hX
    exact ⟨uniformityC X, isUniformity_uniformityC hX, inducedBy_uniformityC hX⟩

end Engelking

end I8_1_20

section I8_1_21

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u}

/-- The entourages `{(x,y) : ρ(x,y) < δ}` of a pseudometric are entourages of the diagonal. -/
private lemma isDiag_pseudoEntourage_I8_1_21 {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (i : ℕ) :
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

/-- Given `E` and `W` in a uniformity, there is a member `E'` of the uniformity with `E' ⊆ W` and
`E'`-triple composites inside `E`. -/
private lemma exists_small_step {U : Set (Set (X × X))} (hU : IsUniformity U)
    (E W : Set (X × X)) :
    ∃ E' : Set (X × X), E ∈ U → W ∈ U → E' ∈ U ∧ E' ⊆ W ∧ relPow E' 3 ⊆ E := by
  by_cases h : E ∈ U ∧ W ∈ U
  · obtain ⟨hE, hW⟩ := h
    obtain ⟨H, hH, hHH⟩ := hU.comp E hE
    obtain ⟨K, hK, hKK⟩ := hU.comp H hH
    refine ⟨K ∩ H ∩ W, fun _ _ => ⟨hU.inter _ (hU.inter _ hK _ hH) _ hW, inter_subset_right, ?_⟩⟩
    rintro ⟨p, q⟩ hpq
    change (p, q) ∈ SetRel.comp (SetRel.comp (K ∩ H ∩ W) (K ∩ H ∩ W)) (K ∩ H ∩ W) at hpq
    obtain ⟨b, ⟨c, h1, h2⟩, h3⟩ := hpq
    have hpb : (p, b) ∈ H := hKK ⟨c, h1.1.1, h2.1.1⟩
    exact hHH ⟨b, hpb, h3.1.2⟩
  · exact ⟨W, fun hE hW => absurd ⟨hE, hW⟩ h⟩

end Helpers

/-- Engelking 8.1.21. A uniformity `𝒰` on a set `X` is induced by a metric on `X` exactly when its
weight `w(𝒰)` is at most `ℵ₀`, i.e. when it has a countable base. -/
theorem isMetrizableUniformity_iff_uniformityWeight_le_aleph0 {X : Type u}
    {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsMetrizableUniformity U ↔ uniformityWeight U ≤ Cardinal.aleph0.{u} := by
  constructor
  · rintro ⟨ρ, ⟨hρ, -⟩, hmU⟩
    have hbase : IsBaseForUniformity U (Set.range fun n : ℕ => pseudoEntourage ρ (n + 1)) := by
      refine ⟨?_, ?_⟩
      · rintro _ ⟨n, rfl⟩
        rw [← hmU]
        exact ⟨isDiag_pseudoEntourage_I8_1_21 hρ _, ρ, Set.mem_singleton _, n + 1, by omega,
          isDiag_pseudoEntourage_I8_1_21 hρ _, subset_rfl⟩
      · intro V hV
        rw [← hmU] at hV
        obtain ⟨_, σ, hσ, i, hi, _, hsub⟩ := hV
        rw [Set.mem_singleton_iff] at hσ
        rw [hσ] at hsub
        obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
        exact ⟨pseudoEntourage ρ (n + 1), ⟨n, rfl⟩, hsub⟩
    have hcount : uniformityWeight U ≤ Cardinal.aleph0.{u} := by
      have hmem : Cardinal.mk (Set.range fun n : ℕ => pseudoEntourage ρ (n + 1)) ∈
          {κ : Cardinal.{u} | ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧
            κ = Cardinal.mk B} :=
        ⟨_, hbase, rfl⟩
      unfold uniformityWeight
      exact le_trans (csInf_le' hmem)
        (Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 (Set.countable_range _)))
    exact hcount
  · intro hcount
    obtain ⟨B, hB, hwB⟩ : ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧
        uniformityWeight U = Cardinal.mk B := by
      have hne : {κ : Cardinal.{u} | ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧
          κ = Cardinal.mk B}.Nonempty :=
        ⟨_, U, ⟨subset_rfl, fun V hV => ⟨V, hV, subset_rfl⟩⟩, rfl⟩
      unfold uniformityWeight
      obtain ⟨B, hB, hκ⟩ := csInf_mem hne
      exact ⟨B, hB, hκ⟩
    have hBle : Cardinal.mk B ≤ Cardinal.aleph0.{u} := by
      rw [← hwB]
      exact hcount
    have hBcount : Countable B := Cardinal.mk_le_aleph0_iff.1 hBle
    have hBne : Nonempty B := by
      obtain ⟨V, hV⟩ := hU.nonempty
      obtain ⟨W, hW, -⟩ := hB.2 V hV
      exact ⟨⟨W, hW⟩⟩
    obtain ⟨F, hFB, hFsurj⟩ : ∃ F : ℕ → Set (X × X), (∀ n, F n ∈ B) ∧
        ∀ W ∈ B, ∃ n, F n = W := by
      obtain ⟨f, hf⟩ := exists_surjective_nat B
      refine ⟨fun n => (f n : Set (X × X)), fun n => (f n).2, fun W hW => ?_⟩
      obtain ⟨n, hn⟩ := hf ⟨W, hW⟩
      exact ⟨n, congrArg Subtype.val hn⟩
    have hunivU : (univ : Set (X × X)) ∈ U := by
      obtain ⟨V₀, hV₀⟩ := hU.nonempty
      exact hU.up V₀ hV₀ univ ⟨subset_univ _, preimage_univ⟩ (subset_univ _)
    choose g hg using exists_small_step hU
    obtain ⟨V, hV0, hVs⟩ : ∃ V : ℕ → Set (X × X), V 0 = univ ∧
        ∀ n, V (n + 1) = g (V n) (F n) :=
      ⟨fun n => Nat.rec (motive := fun _ => Set (X × X)) univ (fun k E => g E (F k)) n,
        rfl, fun n => rfl⟩
    have hVU : ∀ n, V n ∈ U := by
      intro n
      induction n with
      | zero => rw [hV0]; exact hunivU
      | succ n ih =>
        rw [hVs n]
        exact (hg (V n) (F n) ih (hB.1 (hFB n))).1
    have hstep : ∀ i : ℕ, 1 ≤ i → relPow (V (i + 1)) 3 ⊆ V i := by
      intro i _
      rw [hVs i]
      exact (hg (V i) (F i) (hVU i) (hB.1 (hFB i))).2.2
    have hFsub : ∀ n, V (n + 1) ⊆ F n := by
      intro n
      rw [hVs n]
      exact (hg (V n) (F n) (hVU n) (hB.1 (hFB n))).2.1
    obtain ⟨ρ, hρ, hbd⟩ := exists_pseudometric_of_entourage_seq U hU V hVU hV0 hstep
    have hmet : ∀ x y, ρ x y = 0 → x = y := by
      intro x y hxy
      by_contra hne
      have hnot : (x, y) ∉ ⋂₀ U := by
        rw [hU.sInter_eq]
        intro h
        exact hne h
      rw [mem_sInter] at hnot
      push Not at hnot
      obtain ⟨E, hE, hxyE⟩ := hnot
      obtain ⟨W, hW, hWE⟩ := hB.2 E hE
      obtain ⟨n, rfl⟩ := hFsurj W hW
      have h1 : (x, y) ∈ V (n + 1) :=
        (hbd (n + 1) (by omega)).1 (show ρ x y < 1 / (2 : ℝ) ^ (n + 1) by rw [hxy]; positivity)
      exact hxyE (hWE (hFsub n h1))
    have hmetU : metricUniformity ρ = U := by
      ext V'
      constructor
      · rintro ⟨hdV, σ, hσ, i, hi, -, hsub⟩
        rw [Set.mem_singleton_iff] at hσ
        rw [hσ] at hsub
        have hVi : V (i + 1) ⊆ V' := by
          intro p hp
          apply hsub
          have h1 : ρ p.1 p.2 ≤ 1 / (2 : ℝ) ^ (i + 1) := (hbd (i + 1) (by omega)).2 hp
          have h2 : (1 : ℝ) / 2 ^ (i + 1) < 1 / 2 ^ i :=
            one_div_lt_one_div_of_lt (by positivity)
              (pow_lt_pow_right₀ (by norm_num) (by omega))
          show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
          linarith
        exact hU.up _ (hVU (i + 1)) V' hdV hVi
      · intro hV'
        obtain ⟨W, hW, hWV'⟩ := hB.2 V' hV'
        obtain ⟨n, rfl⟩ := hFsurj W hW
        refine ⟨hU.diag V' hV', ρ, Set.mem_singleton _, n + 1, by omega,
          isDiag_pseudoEntourage_I8_1_21 hρ _, ?_⟩
        intro p hp
        exact hWV' (hFsub n ((hbd (n + 1) (by omega)).1 hp))
    exact ⟨ρ, ⟨hρ, hmet⟩, hmetU⟩

end Engelking

end I8_1_21

section I8_1_22

open Set Topology Filter
open scoped Uniformity
namespace Engelking

universe u

/-- If `V` is an entourage of the diagonal and `(p.1,p.2) ∈ V`, then the swapped pair lies in `V`. -/
private lemma swap_mem_of_isDiag_I8_1_22 {X : Type u} {V : Set (X × X)} (hV : IsDiagEntourage V)
    {p : X × X} (hp : p ∈ V) : Prod.swap p ∈ V := by
  have h : Prod.swap p ∈ SetRel.inv V := hp
  rw [hV.2] at h
  exact h

/-- Helper for 8.1.22: a uniform pseudometric `ρ` with `{ρ < 1} ⊆ W` exists for every `W ∈ 𝒰`.
This is the content of Engelking 8.1.11, proved here directly from the metrization of
countably generated uniformities in Mathlib, applied to a decreasing sequence of entourages. -/
private lemma exists_uniformPseudometric_lt_one_subset {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (W : Set (X × X)) (hW : W ∈ U) :
    ∃ ρ : X → X → ℝ, IsUniformPseudometric U ρ ∧ ∀ x y : X, ρ x y < 1 → (x, y) ∈ W := by
  -- A shrinking operation on members of `𝒰`.
  have hstep : ∀ V : Set (X × X), ∃ V' : Set (X × X),
      V ∈ U → (V' ∈ U ∧ V' ⊆ V ∧ SetRel.comp V' V' ⊆ V) := by
    intro V
    by_cases hV : V ∈ U
    · obtain ⟨W0, hW0U, hW0⟩ := hU.comp V hV
      refine ⟨W0 ∩ V, fun _ => ⟨hU.inter _ hW0U _ hV, inter_subset_right, ?_⟩⟩
      intro p hp
      exact hW0 (by
        obtain ⟨b, h1, h2⟩ := hp
        exact ⟨b, h1.1, h2.1⟩)
    · exact ⟨V, fun h => absurd h hV⟩
  choose step hstep using hstep
  -- The decreasing sequence `V₀ = W ⊇ V₁ ⊇ ⋯` with `V_{n+1} ∘ V_{n+1} ⊆ V_n`.
  obtain ⟨seq, hseq0, hseq_succ⟩ : ∃ seq : ℕ → Set (X × X), seq 0 = W ∧
      ∀ n, seq (n + 1) = step (seq n) :=
    ⟨fun n => step^[n] W, rfl, fun n => Function.iterate_succ_apply' _ _ _⟩
  have hseqU : ∀ n, seq n ∈ U := by
    intro n
    induction n with
    | zero => rw [hseq0]; exact hW
    | succ n ih => rw [hseq_succ]; exact (hstep _ ih).1
  have hseq_anti : Antitone seq :=
    antitone_nat_of_succ_le fun n => by
      rw [hseq_succ]; exact (hstep _ (hseqU n)).2.1
  have hseq_comp : ∀ n, SetRel.comp (seq (n + 1)) (seq (n + 1)) ⊆ seq n := fun n => by
    rw [hseq_succ]; exact (hstep _ (hseqU n)).2.2
  -- The filter generated by the sequence.
  let F : Filter (X × X) := ⨅ n, 𝓟 (seq n)
  have hmemF : ∀ t : Set (X × X), t ∈ F ↔ ∃ n, seq n ⊆ t := by
    intro t
    have hdir : Directed (· ≥ ·) (fun n => 𝓟 (seq n)) := fun i j =>
      ⟨i + j, principal_mono.2 (hseq_anti (Nat.le_add_right i j)),
        principal_mono.2 (hseq_anti (Nat.le_add_left j i))⟩
    rw [mem_iInf_of_directed hdir]
    simp only [mem_principal]
  have hrefl : ∀ r ∈ F, ∀ x : X, (x, x) ∈ r := by
    intro r hr x
    obtain ⟨n, hn⟩ := (hmemF r).1 hr
    exact hn ((hU.diag _ (hseqU n)).1 (show (x, x) ∈ SetRel.id from rfl))
  have hsymm : ∀ r ∈ F, Prod.swap ⁻¹' r ∈ F := by
    intro r hr
    obtain ⟨n, hn⟩ := (hmemF r).1 hr
    exact (hmemF _).2 ⟨n, fun p hp => hn (swap_mem_of_isDiag_I8_1_22 (hU.diag _ (hseqU n)) hp)⟩
  have hcomp : ∀ r ∈ F, ∃ t ∈ F, SetRel.comp t t ⊆ r := by
    intro r hr
    obtain ⟨n, hn⟩ := (hmemF r).1 hr
    exact ⟨seq (n + 1), (hmemF _).2 ⟨n + 1, subset_rfl⟩, fun p hp => hn (hseq_comp n hp)⟩
  -- The uniform space structure with uniformity `F`, which is countably generated.
  let : UniformSpace X := UniformSpace.ofCore (UniformSpace.Core.mk' F hrefl hsymm hcomp)
  have : IsCountablyGenerated (𝓤 X) := Filter.isCountablyGenerated_seq seq
  let : PseudoMetricSpace X := UniformSpace.pseudoMetricSpace X
  have hWmem : W ∈ 𝓤 X := (hmemF W).2 ⟨0, by rw [hseq0]⟩
  obtain ⟨ε, hε, hεW⟩ := Metric.mem_uniformity_dist.1 hWmem
  refine ⟨fun x y => dist x y / ε, ⟨⟨fun x => by simp, fun x y => div_nonneg dist_nonneg hε.le,
    fun x y => by dsimp only; rw [dist_comm], fun x y z => ?_⟩, fun δ hδ => ?_⟩,
    fun x y hxy => hεW ((div_lt_one hε).1 hxy)⟩
  · dsimp only
    rw [← add_div]
    exact div_le_div_of_nonneg_right (dist_triangle _ _ _) hε.le
  · have hball : {p : X × X | dist p.1 p.2 < δ * ε} ∈ 𝓤 X :=
      Metric.dist_mem_uniformity (mul_pos hδ hε)
    obtain ⟨n, hn⟩ := (hmemF _).1 hball
    refine ⟨seq n, hseqU n, fun x y hxy => ?_⟩
    exact (div_lt_iff₀ hε).2 (hn hxy)

/-- Engelking 8.1.22. Let `(X,𝒰)` and `(Y,𝒱)` be uniform spaces and `f : X → Y`. The following are
equivalent: (i) `f` is uniformly continuous; (ii) there are bases `ℬ` of `𝒰` and `𝒞` of `𝒱` such that each
`W ∈ 𝒞` has some `W' ∈ ℬ` with `W' ⊆ (f × f)⁻¹(W)`; (iii) the preimage under `f` of every cover uniform
with respect to `𝒱` is a cover uniform with respect to `𝒰`; (iv) the pullback under `f` of every
pseudometric uniform with respect to `𝒱` is a pseudometric uniform with respect to `𝒰`. -/
theorem uniformlyContinuous_tfae {X Y : Type u} {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    (hU : IsUniformity U) (hV : IsUniformity V) (f : X → Y) :
    List.TFAE [
      IsUniformlyContinuous U V f,
      ∃ (B : Set (Set (X × X))) (C : Set (Set (Y × Y))), IsBaseForUniformity U B ∧
        IsBaseForUniformity V C ∧ ∀ W ∈ C, ∃ W' ∈ B, W' ⊆ Prod.map f f ⁻¹' W,
      ∀ 𝒜 ∈ uniformCovers V, (fun A : Set Y => f ⁻¹' A) '' 𝒜 ∈ uniformCovers U,
      ∀ ρ : Y → Y → ℝ, IsUniformPseudometric V ρ →
        IsUniformPseudometric U (fun x x' => ρ (f x) (f x'))
    ] := by
  -- (i) ↔ (ii)
  have h12 : IsUniformlyContinuous U V f ↔ ∃ (B : Set (Set (X × X))) (C : Set (Set (Y × Y))),
      IsBaseForUniformity U B ∧ IsBaseForUniformity V C ∧
        ∀ W ∈ C, ∃ W' ∈ B, W' ⊆ Prod.map f f ⁻¹' W := by
    constructor
    · intro h
      refine ⟨U, V, ⟨subset_rfl, fun W hW => ⟨W, hW, subset_rfl⟩⟩,
        ⟨subset_rfl, fun W hW => ⟨W, hW, subset_rfl⟩⟩, fun W hW => ?_⟩
      obtain ⟨W', hW'U, hW'⟩ := h W hW
      exact ⟨W', hW'U, fun p hp => hW' p.1 p.2 hp⟩
    · rintro ⟨B, C, hB, hC, hBC⟩ W hW
      obtain ⟨W0, hW0C, hW0W⟩ := hC.2 W hW
      obtain ⟨W', hW'B, hW'⟩ := hBC W0 hW0C
      exact ⟨W', hB.1 hW'B, fun x x' hx => hW0W (hW' hx)⟩
  -- (i) ↔ (iii)
  have h13 : IsUniformlyContinuous U V f ↔ ∀ 𝒜 ∈ uniformCovers V,
      (fun A : Set Y => f ⁻¹' A) '' 𝒜 ∈ uniformCovers U := by
    constructor
    · intro h 𝒜 h𝒜
      obtain ⟨hcov, W0, hW0, href⟩ := h𝒜
      obtain ⟨U', hU'U, hU'⟩ := h W0 hW0
      refine ⟨?_, U', hU'U, fun x => ?_⟩
      · refine eq_univ_of_forall fun x => ?_
        have hfx : f x ∈ ⋃₀ 𝒜 := by rw [hcov]; exact mem_univ _
        obtain ⟨A, hA, hfxA⟩ := mem_sUnion.1 hfx
        exact mem_sUnion.2 ⟨f ⁻¹' A, mem_image_of_mem _ hA, hfxA⟩
      · obtain ⟨A, hA, hsub⟩ := href (f x)
        refine ⟨f ⁻¹' A, mem_image_of_mem _ hA, fun x' hx' => ?_⟩
        have hxx' : (f x, f x') ∈ W0 := hU' x x' (mem_ballOf.1 hx')
        exact hsub (mem_ballOf.2 hxx')
    · intro h W hW
      obtain ⟨W1, hW1V, hW1⟩ := hV.comp W hW
      have hcov : Set.range (fun y : Y => ballOf y W1) ∈ uniformCovers V := by
        refine ⟨?_, W1, hW1V, fun y => ⟨ballOf y W1, ⟨y, rfl⟩, subset_rfl⟩⟩
        refine eq_univ_of_forall fun y => mem_sUnion.2 ⟨ballOf y W1, ⟨y, rfl⟩, ?_⟩
        exact mem_ballOf.2 ((hV.diag W1 hW1V).1 (show (y, y) ∈ SetRel.id from rfl))
      obtain ⟨_, U0, hU0, hU0ref⟩ := h _ hcov
      refine ⟨U0, hU0, fun x x' hxx' => ?_⟩
      obtain ⟨_, ⟨_, ⟨y, rfl⟩, rfl⟩, hsub⟩ := hU0ref x
      have h0 : f x ∈ ballOf y W1 := hsub (mem_ballOf.2 ((hU.diag U0 hU0).1 (show (x, x) ∈ SetRel.id from rfl)))
      have h1 : f x' ∈ ballOf y W1 := hsub (mem_ballOf.2 hxx')
      have h0' : (y, f x) ∈ W1 := mem_ballOf.1 h0
      have h1' : (y, f x') ∈ W1 := mem_ballOf.1 h1
      have h0s : (f x, y) ∈ W1 := swap_mem_of_isDiag_I8_1_22 (hV.diag W1 hW1V) h0'
      exact hW1 ⟨y, h0s, h1'⟩
  -- (i) ↔ (iv)
  have h14 : IsUniformlyContinuous U V f ↔ ∀ ρ : Y → Y → ℝ, IsUniformPseudometric V ρ →
      IsUniformPseudometric U (fun x x' => ρ (f x) (f x')) := by
    constructor
    · intro h ρ hρ
      obtain ⟨hρ0, hρ1, hρ2, hρ3⟩ := hρ.1
      refine ⟨⟨fun x => hρ0 (f x), fun x x' => hρ1 _ _, fun x x' => hρ2 _ _,
        fun x x' x'' => hρ3 _ _ _⟩, fun ε hε => ?_⟩
      obtain ⟨V', hV'V, hV'⟩ := hρ.2 ε hε
      obtain ⟨U', hU'U, hU'⟩ := h V' hV'V
      exact ⟨U', hU'U, fun x x' hx => hV' _ _ (hU' x x' hx)⟩
    · intro h W hW
      obtain ⟨ρ, hρ, hρW⟩ := exists_uniformPseudometric_lt_one_subset V hV W hW
      obtain ⟨U', hU'U, hU'⟩ := (h ρ hρ).2 1 one_pos
      exact ⟨U', hU'U, fun x x' hx => hρW _ _ (hU' x x' hx)⟩
  tfae_have 1 ↔ 2 := h12
  tfae_have 1 ↔ 3 := h13
  tfae_have 1 ↔ 4 := h14
  tfae_finish

end Engelking

end I8_1_22

section I8_1_4

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.4. If the topology of `X` is induced by a uniformity `𝒰`, then a point `x` lies in the
closure of `A` exactly when every `𝒰`-ball `B(x, V)` about `x` meets `A`. -/
theorem mem_closure_iff_inter_ball_nonempty_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) (x : X) (A : Set X) :
    x ∈ closure A ↔ ∀ V ∈ U, (A ∩ ballOf x V).Nonempty := by
  obtain ⟨hUnif, hInd⟩ := hU
  constructor
  · intro hx V hV
    -- The set `O` of points `y` whose `U`-ball lies inside `B(x, V)` is open and contains `x`.
    let O : Set X := {y | ∃ W ∈ U, ballOf y W ⊆ ballOf x V}
    have hxO : x ∈ O := ⟨V, hV, subset_rfl⟩
    have hOopen : IsOpen[inferInstance] O := by
      refine (hInd O).2 ?_
      intro y hy
      obtain ⟨W₀, hW₀, hsub⟩ := hy
      obtain ⟨W', hW', hcomp⟩ := hUnif.comp W₀ hW₀
      refine ⟨W', hW', fun z hz => ⟨W', hW', fun w hw => ?_⟩⟩
      apply hsub
      exact hcomp ⟨z, hz, hw⟩
    have hOsub : ∀ y ∈ O, y ∈ ballOf x V := by
      intro y hy
      obtain ⟨W₀, hW₀, hsub⟩ := hy
      apply hsub
      exact (hUnif.diag W₀ hW₀).1 rfl
    obtain ⟨y, hyO, hyA⟩ := mem_closure_iff.1 hx O hOopen hxO
    exact ⟨y, hyA, hOsub y hyO⟩
  · intro h
    rw [mem_closure_iff]
    intro G hG hxG
    obtain ⟨V, hV, hsub⟩ := (hInd G).1 hG x hxG
    obtain ⟨y, hyA, hyB⟩ := h V hV
    exact ⟨y, hsub hyB, hyA⟩

end Engelking

end I8_1_4

section I8_1_5

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.5. If the topology of `X` is induced by a uniformity `𝒰`, then for every `A ⊆ X`
and every `V ∈ 𝒰`, a set of diameter less than `V` has closure of diameter less than `3V`,
where `3V = relPow V 3` is the composition `V + V + V`. -/
theorem diamLT_closure_of_diamLT_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) (A : Set X) (V : Set (X × X))
    (hV : V ∈ U) (hA : DiamLT A V) :
    DiamLT (closure A) (relPow V 3) := by
  -- Symmetry of `V`, read off from `V = -V`.
  have hVd : IsDiagEntourage V := hU.1.diag V hV
  have hsymm : ∀ a b : X, (a, b) ∈ V → (b, a) ∈ V := by
    intro a b h
    have h' : (b, a) ∈ SetRel.inv V := h
    rw [hVd.2] at h'
    exact h'
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  -- By 8.1.4, the balls about `x` and `y` of radius `V` meet `A`.
  obtain ⟨x', hx'A, hx'B⟩ :=
    (mem_closure_iff_inter_ball_nonempty_of_isUniformityOnSpace U hU x A).1 hx V hV
  obtain ⟨y', hy'A, hy'B⟩ :=
    (mem_closure_iff_inter_ball_nonempty_of_isUniformityOnSpace U hU y A).1 hy V hV
  have hxx' : (x, x') ∈ V := mem_ballOf.1 hx'B
  have hyy' : (y, y') ∈ V := mem_ballOf.1 hy'B
  -- Since `δ(A) < V`, the points `x'` and `y'` are `V`-close.
  have hx'y' : (x', y') ∈ V := hA (show (x', y') ∈ A ×ˢ A from ⟨hx'A, hy'A⟩)
  -- `|x - y'| < V + V` via `x'`, and then `|x - y| < 3V` via `y'`.
  have hxy' : (x, y') ∈ SetRel.comp V V := ⟨x', hxx', hx'y'⟩
  show (x, y) ∈ SetRel.comp (SetRel.comp V V) V
  exact ⟨y', hxy', hsymm y y' hyy'⟩

end Engelking

end I8_1_5

section I8_1_D_C_V_cover

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.C-V-cover. For an entourage `V` of the diagonal, the family of balls
`{B(x, V)}_{x ∈ X}` (indexed by the points of `X`) covers `X`. -/
theorem ballCover_isCover_of_mem_diagEntourages {X : Type u} {V : Set (X × X)}
    (hV : V ∈ diagEntourages X) : IsCover (ballCover V) := by
  -- Every point `x` lies in its own ball `B(x, V)`, because `(x, x)` is on the diagonal
  -- and the diagonal is contained in `V`.
  have hdiag : SetRel.id ⊆ V := hV.1
  rw [isCover_iff_forall_exists]
  intro x
  refine ⟨x, ?_⟩
  exact mem_ballOf.2 (hdiag (by simp [SetRel.id]))

end Engelking

end I8_1_D_C_V_cover

section I8_1_D_Cl_abelian

open Set Topology
namespace Engelking

universe u

/-- In a commutative group the left and right translates `xH` and `Hx` coincide. -/
private theorem leftCoverOf_eq_rightCoverOf_of_commGroup {G : Type u} [CommGroup G] (H : Set G) :
    leftCoverOf H = rightCoverOf H := by
  unfold leftCoverOf rightCoverOf
  funext x
  have h : (fun h : G => x * h) = (fun h : G => h * x) := funext fun h => mul_comm x h
  rw [h]

/-- In a commutative group `xHy = H(xy)`, i.e. the double cover at `(a, b)` is the right cover at `ab`. -/
private theorem doubleCoverOf_eq_rightCoverOf_of_commGroup {G : Type u} [CommGroup G] (H : Set G)
    (p : G × G) : doubleCoverOf H p = rightCoverOf H (p.1 * p.2) := by
  unfold doubleCoverOf rightCoverOf
  have h : (fun h : G => p.1 * h * p.2) = (fun h : G => h * (p.1 * p.2)) := by
    funext h
    ac_rfl
  rw [h]

/-- Engelking 8.1.D.Cl-abelian. In a topological Abelian group `G` with a base `B` at the identity,
the collections `𝒞_l`, `𝒞_r` and `𝒞` of covers coincide: `𝒞_l = 𝒞_r`. -/
theorem collectionCl_eq_collectionCr {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (B : Set (Set G))
    (hB : Engelking.IsBaseAt (1 : G) B) :
    collectionCl B = collectionCr B := by
  -- The hypotheses are not needed: commutativity alone identifies the covers.
  have _ := hG
  have _ := hB
  ext 𝒜
  simp only [collectionCl, collectionCr, leftCoverOf_eq_rightCoverOf_of_commGroup, Set.mem_ofPred_eq]

/-- Engelking 8.1.D.Cl-abelian. In a topological Abelian group `G` with a base `B` at the identity,
the collections `𝒞_r` and `𝒞` of covers coincide: `𝒞_r = 𝒞`. -/
theorem collectionCr_eq_collectionC {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (B : Set (Set G))
    (hB : Engelking.IsBaseAt (1 : G) B) :
    collectionCr B = collectionC B := by
  -- The hypotheses are not needed: commutativity alone identifies the covers.
  have _ := hG
  have _ := hB
  ext 𝒜
  simp only [collectionCr, collectionC, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hc, H, hH, href⟩
    refine ⟨hc, H, hH, fun p => ?_⟩
    rw [doubleCoverOf_eq_rightCoverOf_of_commGroup]
    exact href _
  · rintro ⟨hc, H, hH, href⟩
    refine ⟨hc, H, hH, fun x => ?_⟩
    have hx := href (x, 1)
    rw [doubleCoverOf_eq_rightCoverOf_of_commGroup] at hx
    simpa using hx

/-- Engelking 8.1.D.Cl-abelian. In a topological Abelian group `G` with a base `B` at the identity,
the collections `𝒞_l` and `𝒞_r` generate the same uniformity (via `uniformityOfCovers`). -/
theorem uniformityOfCovers_collectionCl_eq_collectionCr {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (B : Set (Set G))
    (hB : Engelking.IsBaseAt (1 : G) B) :
    uniformityOfCovers (collectionCl B) = uniformityOfCovers (collectionCr B) := by
  rw [collectionCl_eq_collectionCr hG B hB]

/-- Engelking 8.1.D.Cl-abelian. In a topological Abelian group `G` with a base `B` at the identity,
the collections `𝒞_r` and `𝒞` generate the same uniformity (via `uniformityOfCovers`). -/
theorem uniformityOfCovers_collectionCr_eq_collectionC {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (B : Set (Set G))
    (hB : Engelking.IsBaseAt (1 : G) B) :
    uniformityOfCovers (collectionCr B) = uniformityOfCovers (collectionC B) := by
  rw [collectionCr_eq_collectionC hG B hB]

end Engelking

end I8_1_D_Cl_abelian

section I8_1_D_open_products

open Set Topology
namespace Engelking
open scoped Pointwise

universe u

/-- Engelking 8.1.D.open-products. In a topological group, the inverse of an open set is open. -/
theorem isOpen_inv_of_isOpen {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (A : Set G) (hA : IsOpen A) :
    IsOpen A⁻¹ := by
  -- Inversion is a homeomorphism of `G`, so it maps open sets to open sets.
  have : _root_.IsTopologicalGroup G := hG.2
  exact hA.inv

/-- Engelking 8.1.D.open-products. In a topological group, the product `A * B` is open
if at least one of `A` and `B` is open. -/
theorem isOpen_mul_of_isOpen_left_or_right {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (A B : Set G) (hAB : IsOpen A ∨ IsOpen B) :
    IsOpen (A * B) := by
  -- Multiplying an open set on either side by an arbitrary set gives an open set,
  -- since each translate `a • B` (resp. `A • b`) is open.
  have : _root_.IsTopologicalGroup G := hG.2
  rcases hAB with h | h
  · exact h.mul_right
  · exact h.mul_left

/-- Engelking 8.1.D.open-products. In a topological group, the left translate `x • H` of an open
set `H` by any element `x` is open. -/
theorem isOpen_smul_set_of_isOpen {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (H : Set G) (hH : IsOpen H) (x : G) :
    IsOpen (x • H) := by
  -- Left translation by `x` is a homeomorphism of `G`.
  have : _root_.IsTopologicalGroup G := hG.2
  exact hH.smul x

/-- Engelking 8.1.D.open-products. In a topological group, the right translate `H * {x}` of an open
set `H` by any element `x` is open. -/
theorem isOpen_mul_singleton_of_isOpen {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (H : Set G) (hH : IsOpen H) (x : G) :
    IsOpen (H * {x}) := by
  -- Right translation by `x` is a homeomorphism of `G`.
  have : _root_.IsTopologicalGroup G := hG.2
  exact hH.mul_right

end Engelking

end I8_1_D_open_products

section I8_1_D_eq8

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.eq8. Let `G` be a topological group and `B` a base at the identity `e`.
For every `H ∈ B` there is `H₁ ∈ B` such that the star of the set `x H₁` with respect to the
cover `C_l(H₁)` is contained in `x H`, for every `x ∈ G`. -/
theorem exists_star_leftCover_subset {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    ∀ H ∈ B, ∃ H₁ ∈ B, ∀ x : G,
      starOfSet (leftCoverOf H₁) (leftCoverOf H₁ x) ⊆ leftCoverOf H x := by
  have : _root_.IsTopologicalGroup G := hG.2
  -- The base at the identity, in Mathlib's language.
  have hbasis : (𝓝 (1 : G)).HasBasis (fun U => U ∈ B) id := (isBaseAt_iff.1 hB).2
  intro H hH
  -- The map `(a, b, c) ↦ a b⁻¹ c` is continuous and sends `(1, 1, 1)` to `1`.
  have hcont : Continuous (fun p : G × G × G => p.1 * p.2.1⁻¹ * p.2.2) := by fun_prop
  have hH1 : H ∈ 𝓝 (1 : G) := ((isBaseAt_iff.1 hB).1 H hH).1.mem_nhds ((isBaseAt_iff.1 hB).1 H hH).2
  have hH1' : H ∈ 𝓝 ((fun p : G × G × G => p.1 * p.2.1⁻¹ * p.2.2) ((1 : G), (1 : G), (1 : G))) := by
    simpa using hH1
  have hmem := hcont.continuousAt.preimage_mem_nhds hH1'
  rw [nhds_prod_eq, nhds_prod_eq, Filter.mem_prod_iff] at hmem
  obtain ⟨s1, hs1, t, ht, hst⟩ := hmem
  rw [Filter.mem_prod_iff] at ht
  obtain ⟨s2, hs2, s3, hs3, hst2⟩ := ht
  obtain ⟨K, hK, hKN⟩ := hbasis.mem_iff.1 (Filter.inter_mem (Filter.inter_mem hs1 hs2) hs3)
  refine ⟨K, hK, fun x => ?_⟩
  -- Key estimate: `K K⁻¹ K ⊆ H`.
  have key : ∀ a ∈ K, ∀ b ∈ K, ∀ c ∈ K, a * b⁻¹ * c ∈ H := by
    intro a ha b hb c hc
    have ha' := hKN ha
    have hb' := hKN hb
    have hc' := hKN hc
    exact hst (show (a, (b, c)) ∈ s1 ×ˢ t from ⟨ha'.1.1, hst2 ⟨hb'.1.2, hc'.2⟩⟩)
  intro y hy
  obtain ⟨s, ⟨z, hzM, hzA⟩, hy2⟩ := mem_starOfSet_iff.1 hy
  obtain ⟨h0, hh0, hx0⟩ : ∃ h0, h0 ∈ K ∧ x * h0 = z := hzM
  obtain ⟨h1, hh1, hs1z⟩ : ∃ h1, h1 ∈ K ∧ s * h1 = z := hzA
  obtain ⟨h, hh, hyh⟩ : ∃ h, h ∈ K ∧ s * h = y := hy2
  have hs : s = x * h0 * h1⁻¹ := eq_mul_inv_of_mul_eq (hs1z.trans hx0.symm)
  refine ⟨h0 * h1⁻¹ * h, key h0 hh0 h1 hh1 h hh, ?_⟩
  rw [← hyh, hs]
  simp [mul_assoc]

end Engelking

end I8_1_D_eq8

section I8_1_D_Cl_uniformity

open Set Topology
namespace Engelking

universe u

/-! ### Private helpers

The covers `C_l(H)` and `C_r(H)` are handled by one generic argument: a family `cov H x` of covers
(indexed by a point `x`, for `H` in the base `B`) gives a collection `ucl_coll B cov` of covers. The
properties (UC1)-(UC4), the generated uniformity and the induced topology are derived from a few
hypotheses on `cov`, which are verified separately for the left and right covers. -/

private theorem ucl_nhds_one {G : Type u} [Group G] [TopologicalSpace G] {B : Set (Set G)}
    (hB : IsBaseAt (1 : G) B) {H : Set G} (hH : H ∈ B) : H ∈ 𝓝 (1 : G) :=
  (isBaseAt_iff.1 hB).2.mem_of_mem hH

private theorem ucl_one_mem {G : Type u} [Group G] [TopologicalSpace G] {B : Set (Set G)}
    (hB : IsBaseAt (1 : G) B) {H : Set G} (hH : H ∈ B) : (1 : G) ∈ H :=
  ((isBaseAt_iff.1 hB).1 H hH).2

private theorem ucl_exists_inv_mul_sub {G : Type u} [Group G] [TopologicalSpace G]
    [_root_.IsTopologicalGroup G] {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) {H : Set G}
    (hH : H ∈ 𝓝 (1 : G)) : ∃ K ∈ B, ∀ a ∈ K, ∀ b ∈ K, a⁻¹ * b ∈ H := by
  have hcont : Continuous (fun p : G × G => p.1⁻¹ * p.2) := by fun_prop
  have hmem : (fun p : G × G => p.1⁻¹ * p.2) ⁻¹' H ∈ 𝓝 ((1 : G), (1 : G)) := by
    apply hcont.continuousAt.preimage_mem_nhds
    simpa using hH
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hmem
  obtain ⟨t, ht, s, hs, hts⟩ := hmem
  obtain ⟨K, hK, hKN⟩ := (isBaseAt_iff.1 hB).2.mem_iff.1 (Filter.inter_mem ht hs)
  exact ⟨K, hK, fun a ha b hb => hts (show (a, b) ∈ t ×ˢ s from ⟨(hKN ha).1, (hKN hb).2⟩)⟩

private theorem ucl_exists_mul_inv_sub {G : Type u} [Group G] [TopologicalSpace G]
    [_root_.IsTopologicalGroup G] {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) {H : Set G}
    (hH : H ∈ 𝓝 (1 : G)) : ∃ K ∈ B, ∀ a ∈ K, ∀ b ∈ K, a * b⁻¹ ∈ H := by
  have hcont : Continuous (fun p : G × G => p.1 * p.2⁻¹) := by fun_prop
  have hmem : (fun p : G × G => p.1 * p.2⁻¹) ⁻¹' H ∈ 𝓝 ((1 : G), (1 : G)) := by
    apply hcont.continuousAt.preimage_mem_nhds
    simpa using hH
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hmem
  obtain ⟨t, ht, s, hs, hts⟩ := hmem
  obtain ⟨K, hK, hKN⟩ := (isBaseAt_iff.1 hB).2.mem_iff.1 (Filter.inter_mem ht hs)
  exact ⟨K, hK, fun a ha b hb => hts (show (a, b) ∈ t ×ˢ s from ⟨(hKN ha).1, (hKN hb).2⟩)⟩

private theorem ucl_exists_triple_sub {G : Type u} [Group G] [TopologicalSpace G]
    [_root_.IsTopologicalGroup G] {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) {H : Set G}
    (hH : H ∈ 𝓝 (1 : G)) : ∃ K ∈ B, ∀ a ∈ K, ∀ b ∈ K, ∀ c ∈ K, a * b⁻¹ * c ∈ H := by
  have hcont : Continuous (fun p : G × G × G => p.1 * p.2.1⁻¹ * p.2.2) := by fun_prop
  have hmem : (fun p : G × G × G => p.1 * p.2.1⁻¹ * p.2.2) ⁻¹' H ∈
      𝓝 ((1 : G), (1 : G), (1 : G)) := by
    apply hcont.continuousAt.preimage_mem_nhds
    simpa using hH
  rw [nhds_prod_eq, nhds_prod_eq, Filter.mem_prod_iff] at hmem
  obtain ⟨s1, hs1, t, ht, hst⟩ := hmem
  rw [Filter.mem_prod_iff] at ht
  obtain ⟨s2, hs2, s3, hs3, hst2⟩ := ht
  obtain ⟨K, hK, hKN⟩ := (isBaseAt_iff.1 hB).2.mem_iff.1
    (Filter.inter_mem (Filter.inter_mem hs1 hs2) hs3)
  refine ⟨K, hK, fun a ha b hb c hc => ?_⟩
  have ha' := hKN ha
  have hb' := hKN hb
  have hc' := hKN hc
  exact hst (show (a, (b, c)) ∈ s1 ×ˢ t from ⟨ha'.1.1, hst2 ⟨hb'.1.2, hc'.2⟩⟩)

/-- The collection of covers having a refinement of the form `cov H`, `H ∈ B`. -/
private def ucl_coll {G : Type u} (B : Set (Set G)) (cov : Set G → G → Set G) :
    Set (Set (Set G)) :=
  {𝒜 | IsCoverSet 𝒜 ∧ ∃ H ∈ B, RefinesCover (cov H) 𝒜}

private theorem ucl_mem {G : Type u} {B : Set (Set G)} {cov : Set G → G → Set G}
    {𝒜 : Set (Set G)} :
    𝒜 ∈ ucl_coll B cov ↔ IsCoverSet 𝒜 ∧ ∃ H ∈ B, RefinesCover (cov H) 𝒜 :=
  Iff.rfl

private theorem ucl_range_mem {G : Type u} [Group G] [TopologicalSpace G] {B : Set (Set G)}
    {cov : Set G → G → Set G} (hB : IsBaseAt (1 : G) B) (hself : ∀ H : Set G, (1 : G) ∈ H → ∀ x, x ∈ cov H x)
    {H : Set G} (hH : H ∈ B) : range (cov H) ∈ ucl_coll B cov := by
  refine ucl_mem.2 ⟨?_, H, hH, ?_⟩
  · show ⋃₀ range (cov H) = univ
    exact Set.eq_univ_of_forall fun x =>
      Set.mem_sUnion.2 ⟨cov H x, ⟨x, rfl⟩, hself H (ucl_one_mem hB hH) x⟩
  · show ∀ i, ∃ A ∈ range (cov H), cov H i ⊆ A
    intro i
    exact ⟨cov H i, ⟨i, rfl⟩, Set.Subset.refl _⟩

private theorem ucl_nonempty {G : Type u} [Group G] [TopologicalSpace G] {B : Set (Set G)}
    {cov : Set G → G → Set G} (hB : IsBaseAt (1 : G) B) (hself : ∀ H : Set G, (1 : G) ∈ H → ∀ x, x ∈ cov H x) :
    (ucl_coll B cov).Nonempty := by
  obtain ⟨H₀, hH₀, -⟩ := (isBaseAt_iff.1 hB).2.mem_iff.1 Filter.univ_mem
  exact ⟨range (cov H₀), ucl_range_mem hB hself hH₀⟩

/-- Membership in the uniformity generated by a collection of covers, unfolded. -/
private theorem ucl_mem_unif {X : Type u} {𝒞 : Set (Set (Set X))} {V : Set (X × X)} :
    V ∈ uniformityOfCovers 𝒞 ↔ IsDiagEntourage V ∧
      ∃ 𝒜 ∈ 𝒞, IsDiagEntourage (coverEntourage 𝒜) ∧ coverEntourage 𝒜 ⊆ V :=
  Iff.rfl

private theorem ucl_mem_cov {X : Type u} {𝒜 : Set (Set X)} {x y : X} :
    (x, y) ∈ coverEntourage 𝒜 ↔ ∃ A ∈ 𝒜, x ∈ A ∧ y ∈ A := by
  simp [coverEntourage]
  exact ⟨fun ⟨i, h1, h2, h3⟩ => ⟨i, h2, h1, h3⟩, fun ⟨i, h2, h1, h3⟩ => ⟨i, h1, h2, h3⟩⟩

private theorem ucl_diag_cover {X : Type u} {𝒜 : Set (Set X)} (h𝒜 : IsCoverSet 𝒜) :
    IsDiagEntourage (coverEntourage 𝒜) := by
  have h𝒜' : ⋃₀ 𝒜 = univ := h𝒜
  refine ⟨?_, ?_⟩
  · rintro ⟨x, y⟩ hp
    have hxy : x = y := hp
    subst hxy
    have hx : x ∈ ⋃₀ 𝒜 := by
      rw [h𝒜']
      exact Set.mem_univ x
    obtain ⟨A, hA, hxA⟩ := Set.mem_sUnion.1 hx
    exact ucl_mem_cov.2 ⟨A, hA, hxA, hxA⟩
  · ext ⟨x, y⟩
    show (y, x) ∈ coverEntourage 𝒜 ↔ (x, y) ∈ coverEntourage 𝒜
    rw [ucl_mem_cov, ucl_mem_cov]
    constructor
    · rintro ⟨A, hA, h1, h2⟩
      exact ⟨A, hA, h2, h1⟩
    · rintro ⟨A, hA, h1, h2⟩
      exact ⟨A, hA, h2, h1⟩

private theorem ucl_cov_mono {X : Type u} {𝒜 ℬ : Set (Set X)} (h : IsRefinementSet 𝒜 ℬ) :
    coverEntourage 𝒜 ⊆ coverEntourage ℬ := by
  have h' : ∀ A ∈ 𝒜, ∃ C ∈ ℬ, A ⊆ C := h
  intro p hp
  obtain ⟨x, y⟩ := p
  obtain ⟨A, hA, h1, h2⟩ := ucl_mem_cov.1 hp
  obtain ⟨C, hC, hAC⟩ := h' A hA
  exact ucl_mem_cov.2 ⟨C, hC, hAC h1, hAC h2⟩

/-- Engelking 8.1.16 (for collections of covers): (UC1)-(UC4) give a uniformity. -/
private theorem ucl_isUniformity {X : Type u} {𝒞 : Set (Set (Set X))}
    (hC : IsUniformCoverCollection 𝒞) (hcov : ∀ 𝒜 ∈ 𝒞, IsCoverSet 𝒜) (hne : 𝒞.Nonempty) :
    IsUniformity (uniformityOfCovers 𝒞) := by
  obtain ⟨𝒜₀, h₀⟩ := hne
  refine ⟨⟨coverEntourage 𝒜₀, ucl_mem_unif.2 ⟨ucl_diag_cover (hcov _ h₀), 𝒜₀, h₀,
    ucl_diag_cover (hcov _ h₀), Set.Subset.refl _⟩⟩, ?_, ?_, ?_, ?_, ?_⟩
  · intro V hV
    exact (ucl_mem_unif.1 hV).1
  · intro V hV W hW hVW
    obtain ⟨-, 𝒜, h𝒜, hd, hsub⟩ := ucl_mem_unif.1 hV
    exact ucl_mem_unif.2 ⟨hW, 𝒜, h𝒜, hd, Set.Subset.trans hsub hVW⟩
  · intro V₁ h₁ V₂ h₂
    obtain ⟨hd₁, 𝒜₁, h𝒜₁, -, s₁⟩ := ucl_mem_unif.1 h₁
    obtain ⟨hd₂, 𝒜₂, h𝒜₂, -, s₂⟩ := ucl_mem_unif.1 h₂
    obtain ⟨𝒜, h𝒜, r₁, r₂⟩ := hC.uc2 𝒜₁ h𝒜₁ 𝒜₂ h𝒜₂
    refine ucl_mem_unif.2 ⟨hd₁.inter hd₂, 𝒜, h𝒜, ucl_diag_cover (hcov _ h𝒜),
      Set.subset_inter ?_ ?_⟩
    · exact Set.Subset.trans (ucl_cov_mono r₁) s₁
    · exact Set.Subset.trans (ucl_cov_mono r₂) s₂
  · intro V hV
    obtain ⟨-, 𝒜, h𝒜, -, hsub⟩ := ucl_mem_unif.1 hV
    obtain ⟨ℬ, hℬ, hst⟩ := hC.uc3 𝒜 h𝒜
    have hst' : ∀ t : ℬ, ∃ s : 𝒜,
        starOfSet (fun B : ℬ => (B : Set X)) (t : Set X) ⊆ (s : Set X) := hst
    refine ⟨coverEntourage ℬ, ucl_mem_unif.2 ⟨ucl_diag_cover (hcov _ hℬ), ℬ, hℬ,
      ucl_diag_cover (hcov _ hℬ), Set.Subset.refl _⟩, ?_⟩
    rintro ⟨x, z⟩ ⟨y, hxy, hyz⟩
    obtain ⟨B₁, hB₁, hx1, hy1⟩ := ucl_mem_cov.1 hxy
    obtain ⟨B₂, hB₂, hy2, hz2⟩ := ucl_mem_cov.1 hyz
    obtain ⟨⟨A, hA⟩, hAs⟩ := hst' ⟨B₁, hB₁⟩
    have hxS : x ∈ starOfSet (fun B : ℬ => (B : Set X)) ((⟨B₁, hB₁⟩ : ℬ) : Set X) :=
      mem_starOfSet_iff.2 ⟨⟨B₁, hB₁⟩, ⟨x, Set.mem_inter hx1 hx1⟩, hx1⟩
    have hzS : z ∈ starOfSet (fun B : ℬ => (B : Set X)) ((⟨B₁, hB₁⟩ : ℬ) : Set X) :=
      mem_starOfSet_iff.2 ⟨⟨B₂, hB₂⟩, ⟨y, Set.mem_inter hy1 hy2⟩, hz2⟩
    exact hsub (ucl_mem_cov.2 ⟨A, hA, hAs hxS, hAs hzS⟩)
  · apply Set.Subset.antisymm
    · rintro ⟨x, y⟩ hp
      show x = y
      by_contra hne
      obtain ⟨𝒜, h𝒜, hsep⟩ := hC.uc4 x y hne
      have hV : coverEntourage 𝒜 ∈ uniformityOfCovers 𝒞 :=
        ucl_mem_unif.2 ⟨ucl_diag_cover (hcov _ h𝒜), 𝒜, h𝒜, ucl_diag_cover (hcov _ h𝒜),
          Set.Subset.refl _⟩
      obtain ⟨A, hA, h1, h2⟩ := ucl_mem_cov.1 (Set.mem_sInter.1 hp _ hV)
      exact hsep A hA ⟨h1, h2⟩
    · intro p hp
      refine Set.mem_sInter.2 fun V hV => ?_
      exact (ucl_mem_unif.1 hV).1.1 hp

/-- The entourages `coverEntourage 𝒜`, `𝒜 ∈ ucl_coll B cov`, lie in the generated uniformity. -/
private theorem ucl_cov_mem {G : Type u} {B : Set (Set G)} {cov : Set G → G → Set G}
    {𝒜 : Set (Set G)} (h𝒜 : 𝒜 ∈ ucl_coll B cov) :
    coverEntourage 𝒜 ∈ uniformityOfCovers (ucl_coll B cov) :=
  ucl_mem_unif.2 ⟨ucl_diag_cover (ucl_mem.1 h𝒜).1, 𝒜, h𝒜, ucl_diag_cover (ucl_mem.1 h𝒜).1,
    Set.Subset.refl _⟩

/-- The generic (UC1)-(UC4) statement for a family `cov H`, `H ∈ B` of covers. -/
private theorem ucl_isUC {G : Type u} [Group G] [TopologicalSpace G] {B : Set (Set G)}
    {cov : Set G → G → Set G} (hB : IsBaseAt (1 : G) B)
    (hself : ∀ H : Set G, (1 : G) ∈ H → ∀ x, x ∈ cov H x)
    (hmono : ∀ H H' : Set G, H ⊆ H' → ∀ x, cov H x ⊆ cov H' x)
    (hstar : ∀ H ∈ B, ∃ H₁ ∈ B, ∀ x, starOfSet (cov H₁) (cov H₁ x) ⊆ cov H x)
    (hsep : ∀ x y : G, x ≠ y → ∃ H₁ ∈ B, ∀ x0 : G, ¬ (x ∈ cov H₁ x0 ∧ y ∈ cov H₁ x0)) :
    IsUniformCoverCollection (ucl_coll B cov) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (UC1)
    intro 𝒜 h𝒜 ℬ hℬ href
    obtain ⟨-, H, hH, hr⟩ := ucl_mem.1 h𝒜
    have hr' : ∀ i, ∃ A ∈ 𝒜, cov H i ⊆ A := hr
    have href' : ∀ A ∈ 𝒜, ∃ C ∈ ℬ, A ⊆ C := href
    refine ucl_mem.2 ⟨hℬ, H, hH, ?_⟩
    intro i
    obtain ⟨A, hA, hiA⟩ := hr' i
    obtain ⟨C, hC, hAC⟩ := href' A hA
    exact ⟨C, hC, Set.Subset.trans hiA hAC⟩
  · -- (UC2)
    intro 𝒜₁ h₁ 𝒜₂ h₂
    obtain ⟨-, H₁, hH₁, r₁⟩ := ucl_mem.1 h₁
    obtain ⟨-, H₂, hH₂, r₂⟩ := ucl_mem.1 h₂
    have r₁' : ∀ i, ∃ A ∈ 𝒜₁, cov H₁ i ⊆ A := r₁
    have r₂' : ∀ i, ∃ A ∈ 𝒜₂, cov H₂ i ⊆ A := r₂
    obtain ⟨H, hH, hHI⟩ := (isBaseAt_iff.1 hB).2.mem_iff.1
      (Filter.inter_mem (ucl_nhds_one hB hH₁) (ucl_nhds_one hB hH₂))
    have hHH₁ : H ⊆ H₁ := fun z hz => (hHI hz).1
    have hHH₂ : H ⊆ H₂ := fun z hz => (hHI hz).2
    refine ⟨range (cov H), ucl_range_mem hB hself hH, ?_, ?_⟩
    · show ∀ A ∈ range (cov H), ∃ C ∈ 𝒜₁, A ⊆ C
      rintro _ ⟨x, rfl⟩
      obtain ⟨A₁, hA₁, hsub⟩ := r₁' x
      exact ⟨A₁, hA₁, Set.Subset.trans (hmono H H₁ hHH₁ x) hsub⟩
    · show ∀ A ∈ range (cov H), ∃ C ∈ 𝒜₂, A ⊆ C
      rintro _ ⟨x, rfl⟩
      obtain ⟨A₂, hA₂, hsub⟩ := r₂' x
      exact ⟨A₂, hA₂, Set.Subset.trans (hmono H H₂ hHH₂ x) hsub⟩
  · -- (UC3)
    intro 𝒜 h𝒜
    obtain ⟨-, H, hH, hr⟩ := ucl_mem.1 h𝒜
    have hr' : ∀ i, ∃ A ∈ 𝒜, cov H i ⊆ A := hr
    obtain ⟨H₁, hH₁, hst⟩ := hstar H hH
    refine ⟨range (cov H₁), ucl_range_mem hB hself hH₁, ?_⟩
    show ∀ t : range (cov H₁), ∃ s : 𝒜,
      starOfSet (fun B : range (cov H₁) => (B : Set G)) (t : Set G) ⊆ (s : Set G)
    rintro ⟨T, x, rfl⟩
    obtain ⟨A, hA, hsubA⟩ := hr' x
    refine ⟨⟨A, hA⟩, ?_⟩
    intro z hz
    obtain ⟨⟨B', hB'⟩, ⟨w, hwt, hwB⟩, hzB⟩ := mem_starOfSet_iff.1 hz
    obtain ⟨y, rfl⟩ := hB'
    have hzS : z ∈ starOfSet (cov H₁) (cov H₁ x) :=
      mem_starOfSet_iff.2 ⟨y, ⟨w, hwt, hwB⟩, hzB⟩
    exact hsubA (hst x hzS)
  · -- (UC4)
    intro x y hxy
    obtain ⟨H₁, hH₁, hsp⟩ := hsep x y hxy
    refine ⟨range (cov H₁), ucl_range_mem hB hself hH₁, ?_⟩
    rintro _ ⟨x0, rfl⟩ ⟨hx, hy⟩
    exact hsp x0 ⟨hx, hy⟩

/-- The topology induced by the uniformity of covers `ucl_coll B cov`, from the nbhd and star
properties of the covers. -/
private theorem ucl_inducedBy {G : Type u} [Group G] [TopologicalSpace G] {B : Set (Set G)}
    {cov : Set G → G → Set G} (hB : IsBaseAt (1 : G) B)
    (hself : ∀ H : Set G, (1 : G) ∈ H → ∀ x, x ∈ cov H x)
    (hnhds : ∀ H ∈ B, ∀ x, cov H x ∈ 𝓝 x)
    (hsub : ∀ (x : G) (U : Set G), U ∈ 𝓝 x → ∃ H ∈ B, cov H x ⊆ U)
    (hstar : ∀ H ∈ B, ∃ H₁ ∈ B, ∀ x, starOfSet (cov H₁) (cov H₁ x) ⊆ cov H x) :
    InducedBy (uniformityOfCovers (ucl_coll B cov)) inferInstance := by
  unfold InducedBy
  intro U
  constructor
  · intro hU x hx
    obtain ⟨H, hH, hHU⟩ := hsub x U (hU.mem_nhds hx)
    obtain ⟨H₁, hH₁, hst⟩ := hstar H hH
    refine ⟨coverEntourage (range (cov H₁)), ucl_cov_mem (ucl_range_mem hB hself hH₁), ?_⟩
    intro y hy
    have hy' : (x, y) ∈ coverEntourage (range (cov H₁)) := hy
    obtain ⟨A, hAr, hxA, hyA⟩ := ucl_mem_cov.1 hy'
    obtain ⟨x0, rfl⟩ := hAr
    have hyS : y ∈ starOfSet (cov H₁) (cov H₁ x) :=
      mem_starOfSet_iff.2 ⟨x0, ⟨x, Set.mem_inter (hself H₁ (ucl_one_mem hB hH₁) x) hxA⟩, hyA⟩
    exact hHU (hst x hyS)
  · intro hU
    refine isOpen_iff_mem_nhds.2 fun x hx => ?_
    obtain ⟨V, hV, hball⟩ := hU x hx
    obtain ⟨-, 𝒜, h𝒜, -, hsubV⟩ := ucl_mem_unif.1 hV
    obtain ⟨-, H, hH, hr⟩ := ucl_mem.1 h𝒜
    have hr' : ∀ i, ∃ A ∈ 𝒜, cov H i ⊆ A := hr
    obtain ⟨A, hA, hcA⟩ := hr' x
    have hsubU : cov H x ⊆ U := by
      intro y hy
      have hxA : x ∈ A := hcA (hself H (ucl_one_mem hB hH) x)
      have hyA : y ∈ A := hcA hy
      have hxy : (x, y) ∈ V := hsubV (ucl_mem_cov.2 ⟨A, hA, hxA, hyA⟩)
      have hyb : y ∈ ballOf x V := hxy
      exact hball hyb
    exact Filter.mem_of_superset (hnhds H hH x) hsubU

/-! ### Left covers `C_l(H) = {xH}` -/

private theorem ucl_left_self {G : Type u} [Group G] :
    ∀ H : Set G, (1 : G) ∈ H → ∀ x : G, x ∈ leftCoverOf H x :=
  fun _ h1 x => ⟨1, h1, mul_one x⟩

private theorem ucl_left_mono {G : Type u} [Group G] :
    ∀ H H' : Set G, H ⊆ H' → ∀ x : G, leftCoverOf H x ⊆ leftCoverOf H' x :=
  fun _ _ hHH' _ => Set.image_mono hHH'

private theorem ucl_left_nhds {G : Type u} [Group G] [TopologicalSpace G]
    [_root_.IsTopologicalGroup G] {H : Set G} (hH : H ∈ 𝓝 (1 : G)) (x : G) :
    leftCoverOf H x ∈ 𝓝 x := by
  have hc : Continuous (fun y : G => x⁻¹ * y) := by fun_prop
  have h2 : H ∈ 𝓝 (x⁻¹ * x) := by simpa using hH
  refine Filter.mem_of_superset (hc.continuousAt.preimage_mem_nhds h2) ?_
  intro y hy
  exact ⟨x⁻¹ * y, hy, mul_inv_cancel_left x y⟩

private theorem ucl_left_sub {G : Type u} [Group G] [TopologicalSpace G]
    [_root_.IsTopologicalGroup G] {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) (x : G) (U : Set G) (hU : U ∈ 𝓝 x) :
    ∃ H ∈ B, leftCoverOf H x ⊆ U := by
  have hc : Continuous (fun h : G => x * h) := by fun_prop
  have hW : (fun h : G => x * h) ⁻¹' U ∈ 𝓝 (1 : G) := by
    apply hc.continuousAt.preimage_mem_nhds
    simpa using hU
  obtain ⟨H, hH, hHW⟩ := (isBaseAt_iff.1 hB).2.mem_iff.1 hW
  refine ⟨H, hH, ?_⟩
  rintro y ⟨h, hh, rfl⟩
  exact hHW hh

private theorem ucl_left_sep {G : Type u} [Group G] [TopologicalSpace G] [T1Space G]
    [_root_.IsTopologicalGroup G] {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    ∀ x y : G, x ≠ y → ∃ H₁ ∈ B, ∀ x0 : G,
      ¬ (x ∈ leftCoverOf H₁ x0 ∧ y ∈ leftCoverOf H₁ x0) := by
  intro x y hxy
  have hg : (1 : G) ≠ x⁻¹ * y := by
    intro h
    exact hxy (inv_mul_eq_one.1 h.symm)
  have hnhd : ({x⁻¹ * y}ᶜ : Set G) ∈ 𝓝 (1 : G) :=
    isOpen_compl_singleton.mem_nhds (Set.mem_compl_singleton_iff.2 hg)
  obtain ⟨H', hH', hH'sub⟩ := (isBaseAt_iff.1 hB).2.mem_iff.1 hnhd
  obtain ⟨H₁, hH₁, hK⟩ := ucl_exists_inv_mul_sub hB (ucl_nhds_one hB hH')
  refine ⟨H₁, hH₁, ?_⟩
  rintro x0 ⟨⟨a, ha, hxa⟩, ⟨b, hb, hyb⟩⟩
  have hab : a⁻¹ * b ∈ H' := hK a ha b hb
  have heq : a⁻¹ * b = x⁻¹ * y := by
    subst hxa
    subst hyb
    group
  exact (Set.mem_compl_singleton_iff.1 (hH'sub hab)) heq

/-! ### Right covers `C_r(H) = {Hx}` -/

private theorem ucl_right_self {G : Type u} [Group G] :
    ∀ H : Set G, (1 : G) ∈ H → ∀ x : G, x ∈ rightCoverOf H x :=
  fun _ h1 x => ⟨1, h1, one_mul x⟩

private theorem ucl_right_mono {G : Type u} [Group G] :
    ∀ H H' : Set G, H ⊆ H' → ∀ x : G, rightCoverOf H x ⊆ rightCoverOf H' x :=
  fun _ _ hHH' _ => Set.image_mono hHH'

private theorem ucl_right_nhds {G : Type u} [Group G] [TopologicalSpace G]
    [_root_.IsTopologicalGroup G] {H : Set G} (hH : H ∈ 𝓝 (1 : G)) (x : G) :
    rightCoverOf H x ∈ 𝓝 x := by
  have hc : Continuous (fun y : G => y * x⁻¹) := by fun_prop
  have h2 : H ∈ 𝓝 (x * x⁻¹) := by simpa using hH
  refine Filter.mem_of_superset (hc.continuousAt.preimage_mem_nhds h2) ?_
  intro y hy
  exact ⟨y * x⁻¹, hy, inv_mul_cancel_right y x⟩

private theorem ucl_right_sub {G : Type u} [Group G] [TopologicalSpace G]
    [_root_.IsTopologicalGroup G] {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) (x : G) (U : Set G) (hU : U ∈ 𝓝 x) :
    ∃ H ∈ B, rightCoverOf H x ⊆ U := by
  have hc : Continuous (fun h : G => h * x) := by fun_prop
  have hW : (fun h : G => h * x) ⁻¹' U ∈ 𝓝 (1 : G) := by
    apply hc.continuousAt.preimage_mem_nhds
    simpa using hU
  obtain ⟨H, hH, hHW⟩ := (isBaseAt_iff.1 hB).2.mem_iff.1 hW
  refine ⟨H, hH, ?_⟩
  rintro y ⟨h, hh, rfl⟩
  exact hHW hh

private theorem ucl_right_sep {G : Type u} [Group G] [TopologicalSpace G] [T1Space G]
    [_root_.IsTopologicalGroup G] {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    ∀ x y : G, x ≠ y → ∃ H₁ ∈ B, ∀ x0 : G,
      ¬ (x ∈ rightCoverOf H₁ x0 ∧ y ∈ rightCoverOf H₁ x0) := by
  intro x y hxy
  have hg : (1 : G) ≠ y * x⁻¹ := by
    intro h
    exact hxy (mul_inv_eq_one.1 h.symm).symm
  have hnhd : ({y * x⁻¹}ᶜ : Set G) ∈ 𝓝 (1 : G) :=
    isOpen_compl_singleton.mem_nhds (Set.mem_compl_singleton_iff.2 hg)
  obtain ⟨H', hH', hH'sub⟩ := (isBaseAt_iff.1 hB).2.mem_iff.1 hnhd
  obtain ⟨H₁, hH₁, hK⟩ := ucl_exists_mul_inv_sub hB (ucl_nhds_one hB hH')
  refine ⟨H₁, hH₁, ?_⟩
  rintro x0 ⟨⟨a, ha, hxa⟩, ⟨b, hb, hyb⟩⟩
  have hba : b * a⁻¹ ∈ H' := hK b hb a ha
  have heq : b * a⁻¹ = y * x⁻¹ := by
    subst hxa
    subst hyb
    group
  exact (Set.mem_compl_singleton_iff.1 (hH'sub hba)) heq

/-- Engelking 8.1 (the star property (8) for right covers): for `H ∈ B` there is `H₁ ∈ B` with
`St(H₁x, C_r(H₁)) ⊆ Hx` for every `x`. -/
private theorem ucl_right_star {G : Type u} [Group G] [TopologicalSpace G]
    [_root_.IsTopologicalGroup G] {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    ∀ H ∈ B, ∃ H₁ ∈ B, ∀ x : G,
      starOfSet (rightCoverOf H₁) (rightCoverOf H₁ x) ⊆ rightCoverOf H x := by
  intro H hH
  obtain ⟨K, hK, hKey⟩ := ucl_exists_triple_sub hB (ucl_nhds_one hB hH)
  refine ⟨K, hK, ?_⟩
  intro x z hz
  obtain ⟨s, ⟨w, hwM, hwA⟩, hzA⟩ := mem_starOfSet_iff.1 hz
  obtain ⟨h0, hh0, hh0e⟩ := hwM
  obtain ⟨h1, hh1, hh1e⟩ := hwA
  obtain ⟨h, hh, hhe⟩ := hzA
  have hs : s = h1⁻¹ * (h0 * x) := eq_inv_mul_of_mul_eq (hh1e.trans hh0e.symm)
  refine ⟨h * h1⁻¹ * h0, hKey h hh h1 hh1 h0 hh0, ?_⟩
  rw [← hhe, hs]
  simp only [mul_assoc]

/-! ### Abelian groups: the three kinds of covers agree -/

private theorem ucl_left_eq_right {G : Type u} [CommGroup G] (H : Set G) :
    leftCoverOf H = rightCoverOf H := by
  funext x
  show (fun h => x * h) '' H = (fun h => h * x) '' H
  congr 1
  funext h
  exact mul_comm x h

private theorem ucl_double_iff {G : Type u} [CommGroup G] (H : Set G) (𝒜 : Set (Set G)) :
    RefinesCover (doubleCoverOf H) 𝒜 ↔ RefinesCover (leftCoverOf H) 𝒜 := by
  have hfun : ∀ p : G × G, doubleCoverOf H p = leftCoverOf H (p.1 * p.2) := by
    intro p
    show (fun h => p.1 * h * p.2) '' H = (fun h => p.1 * p.2 * h) '' H
    congr 1
    funext h
    exact mul_right_comm p.1 h p.2
  have key : ∀ x : G, doubleCoverOf H (x, 1) = leftCoverOf H x := fun x =>
    (hfun (x, 1)).trans (congrArg (leftCoverOf H) (mul_one x))
  constructor
  · intro hr
    have hr' : ∀ p : G × G, ∃ A ∈ 𝒜, doubleCoverOf H p ⊆ A := hr
    show ∀ x, ∃ A ∈ 𝒜, leftCoverOf H x ⊆ A
    intro x
    obtain ⟨A, hA, hsub⟩ := hr' (x, 1)
    refine ⟨A, hA, ?_⟩
    rw [← key x]
    exact hsub
  · intro hr
    have hr' : ∀ x : G, ∃ A ∈ 𝒜, leftCoverOf H x ⊆ A := hr
    show ∀ p : G × G, ∃ A ∈ 𝒜, doubleCoverOf H p ⊆ A
    intro p
    obtain ⟨A, hA, hsub⟩ := hr' (p.1 * p.2)
    refine ⟨A, hA, ?_⟩
    rw [hfun]
    exact hsub

/-- In an Abelian group, `C(H)` and `C_l(H)` refine the same covers. -/
private theorem ucl_double_iff_comm {G : Type u} [Group G] (hcomm : ∀ a b : G, a * b = b * a)
    (H : Set G) (𝒜 : Set (Set G)) :
    RefinesCover (doubleCoverOf H) 𝒜 ↔ RefinesCover (leftCoverOf H) 𝒜 := by
  have hfun : ∀ p : G × G, doubleCoverOf H p = leftCoverOf H (p.1 * p.2) := by
    intro p
    show (fun h => p.1 * h * p.2) '' H = (fun h => p.1 * p.2 * h) '' H
    congr 1
    funext h
    exact (mul_assoc p.1 h p.2).trans ((congrArg (p.1 * ·) (hcomm h p.2)).trans (mul_assoc p.1 p.2 h).symm)
  have key : ∀ x : G, doubleCoverOf H (x, 1) = leftCoverOf H x := fun x =>
    (hfun (x, 1)).trans (congrArg (leftCoverOf H) (mul_one x))
  constructor
  · intro hr
    have hr' : ∀ p : G × G, ∃ A ∈ 𝒜, doubleCoverOf H p ⊆ A := hr
    show ∀ x, ∃ A ∈ 𝒜, leftCoverOf H x ⊆ A
    intro x
    obtain ⟨A, hA, hsub⟩ := hr' (x, 1)
    refine ⟨A, hA, ?_⟩
    rw [← key x]
    exact hsub
  · intro hr
    have hr' : ∀ x : G, ∃ A ∈ 𝒜, leftCoverOf H x ⊆ A := hr
    show ∀ p : G × G, ∃ A ∈ 𝒜, doubleCoverOf H p ⊆ A
    intro p
    obtain ⟨A, hA, hsub⟩ := hr' (p.1 * p.2)
    refine ⟨A, hA, ?_⟩
    rw [hfun]
    exact hsub

/-- For an Abelian group, the collection `𝒞` is the collection `𝒞_l`. -/
private theorem ucl_collectionC_eq {G : Type u} [Group G] (hcomm : ∀ a b : G, a * b = b * a)
    (B : Set (Set G)) : collectionC B = collectionCl B := by
  ext 𝒜
  show (IsCoverSet 𝒜 ∧ ∃ H ∈ B, RefinesCover (doubleCoverOf H) 𝒜) ↔
    (IsCoverSet 𝒜 ∧ ∃ H ∈ B, RefinesCover (leftCoverOf H) 𝒜)
  exact and_congr_right fun _ => exists_congr fun H => and_congr_right fun _ =>
    ucl_double_iff_comm hcomm H 𝒜

/-! ### The collections, for the main theorems -/

/-- Engelking 8.1.D.Cl-uniformity. For a topological group `G` with a base `B` at the identity, the
collection `𝒞_l` has properties (UC1)-(UC4). -/
theorem collectionCl_isUniformCoverCollection {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    IsUniformCoverCollection (collectionCl B) := by
  have : _root_.IsTopologicalGroup G := hG.2
  have : T1Space G := hG.1
  exact ucl_isUC (cov := leftCoverOf) hB ucl_left_self ucl_left_mono
    (exists_star_leftCover_subset hG hB) (ucl_left_sep hB)

/-- Engelking 8.1.D.Cl-uniformity. For a topological group `G` with a base `B` at the identity, the
collection `𝒞_r` has properties (UC1)-(UC4). -/
theorem collectionCr_isUniformCoverCollection {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    IsUniformCoverCollection (collectionCr B) := by
  have : _root_.IsTopologicalGroup G := hG.2
  have : T1Space G := hG.1
  exact ucl_isUC (cov := rightCoverOf) hB ucl_right_self ucl_right_mono
    (ucl_right_star hB) (ucl_right_sep hB)

/-- Engelking 8.1.D.Cl-uniformity. For a topological group `G` with a base `B` at the identity, the
collection `𝒞` has properties (UC1)-(UC4).

The book states this for every topological group, which is false (D3): in the group of
permutations of `ℕ` with the pointwise topology, each cover `C(H)` has a member, a conjugate of `H`,
containing both `1` and the transposition `(0 1)`, so (UC4) fails. It is stated here for Abelian groups, where
the book notes that `𝒞 = 𝒞_l`. -/
theorem collectionC_isUniformCoverCollection {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (hcomm : ∀ a b : G, a * b = b * a)
    {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    IsUniformCoverCollection (collectionC B) := by
  rw [ucl_collectionC_eq hcomm B]
  exact collectionCl_isUniformCoverCollection hG hB

/-- Engelking 8.1.D.Cl-uniformity. The collection `𝒞_l` of a topological group generates a
uniformity on the underlying set `G`. -/
theorem isUniformity_uniformityOfCovers_collectionCl {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    IsUniformity (uniformityOfCovers (collectionCl B)) := by
  have : _root_.IsTopologicalGroup G := hG.2
  have : T1Space G := hG.1
  exact ucl_isUniformity
    (ucl_isUC (cov := leftCoverOf) hB ucl_left_self ucl_left_mono
      (exists_star_leftCover_subset hG hB) (ucl_left_sep hB))
    (fun 𝒜 h𝒜 => (ucl_mem.1 h𝒜).1) (ucl_nonempty (cov := leftCoverOf) hB ucl_left_self)

/-- Engelking 8.1.D.Cl-uniformity. The collection `𝒞_r` of a topological group generates a
uniformity on the underlying set `G`. -/
theorem isUniformity_uniformityOfCovers_collectionCr {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    IsUniformity (uniformityOfCovers (collectionCr B)) := by
  have : _root_.IsTopologicalGroup G := hG.2
  have : T1Space G := hG.1
  exact ucl_isUniformity
    (ucl_isUC (cov := rightCoverOf) hB ucl_right_self ucl_right_mono
      (ucl_right_star hB) (ucl_right_sep hB))
    (fun 𝒜 h𝒜 => (ucl_mem.1 h𝒜).1) (ucl_nonempty (cov := rightCoverOf) hB ucl_right_self)

/-- Engelking 8.1.D.Cl-uniformity. The collection `𝒞` of a topological group generates a
uniformity on the underlying set `G`.

The book states this for every topological group, which is false (D3): in the group of
permutations of `ℕ` with the pointwise topology, each cover `C(H)` has a member, a conjugate of `H`,
containing both `1` and the transposition `(0 1)`, so (UC4) fails. It is stated here for Abelian groups, where
the book notes that `𝒞 = 𝒞_l`. -/
theorem isUniformity_uniformityOfCovers_collectionC {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (hcomm : ∀ a b : G, a * b = b * a)
    {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    IsUniformity (uniformityOfCovers (collectionC B)) := by
  rw [ucl_collectionC_eq hcomm B]
  exact isUniformity_uniformityOfCovers_collectionCl hG hB

/-- Engelking 8.1.D.Cl-uniformity. The uniformity generated by `𝒞_l` induces the original
topology of the topological group `G`. -/
theorem inducedBy_uniformityOfCovers_collectionCl {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    Engelking.InducedBy (uniformityOfCovers (collectionCl B)) inferInstance := by
  have : _root_.IsTopologicalGroup G := hG.2
  exact ucl_inducedBy (cov := leftCoverOf) hB ucl_left_self
    (fun H hH x => ucl_left_nhds (ucl_nhds_one hB hH) x)
    (fun x U hU => ucl_left_sub hB x U hU)
    (exists_star_leftCover_subset hG hB)

/-- Engelking 8.1.D.Cl-uniformity. The uniformity generated by `𝒞_r` induces the original
topology of the topological group `G`. -/
theorem inducedBy_uniformityOfCovers_collectionCr {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    Engelking.InducedBy (uniformityOfCovers (collectionCr B)) inferInstance := by
  have : _root_.IsTopologicalGroup G := hG.2
  exact ucl_inducedBy (cov := rightCoverOf) hB ucl_right_self
    (fun H hH x => ucl_right_nhds (ucl_nhds_one hB hH) x)
    (fun x U hU => ucl_right_sub hB x U hU)
    (ucl_right_star hB)

/-- Engelking 8.1.D.Cl-uniformity. The uniformity generated by `𝒞` induces the original
topology of the topological group `G`.

The book states this for every topological group, which is false (D3): in the group of
permutations of `ℕ` with the pointwise topology, each cover `C(H)` has a member, a conjugate of `H`,
containing both `1` and the transposition `(0 1)`, so (UC4) fails. It is stated here for Abelian groups, where
the book notes that `𝒞 = 𝒞_l`. -/
theorem inducedBy_uniformityOfCovers_collectionC {G : Type u} [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) (hcomm : ∀ a b : G, a * b = b * a)
    {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    Engelking.InducedBy (uniformityOfCovers (collectionC B)) inferInstance := by
  rw [ucl_collectionC_eq hcomm B]
  exact inducedBy_uniformityOfCovers_collectionCl hG hB

/-- Engelking 8.1.D.Cl-uniformity (remark on Abelian groups). If `G` is Abelian, the collections
`𝒞_l` and `𝒞_r` coincide. -/
theorem collectionCl_eq_collectionCr_of_commGroup {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    collectionCl B = collectionCr B := by
  have _ := hG
  have _ := hB
  ext 𝒜
  simp only [collectionCl, collectionCr, Set.mem_ofPred_eq, ucl_left_eq_right]

/-- Engelking 8.1.D.Cl-uniformity (remark on Abelian groups). If `G` is Abelian, the collections
`𝒞_r` and `𝒞` coincide. -/
theorem collectionCr_eq_collectionC_of_commGroup {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    collectionCr B = collectionC B := by
  have _ := hG
  have _ := hB
  ext 𝒜
  simp only [collectionCr, collectionC, Set.mem_ofPred_eq, ← ucl_left_eq_right, ucl_double_iff]

/-- Engelking 8.1.D.Cl-uniformity (remark on Abelian groups). If `G` is Abelian, the collections
`𝒞_l` and `𝒞` coincide, so they generate the same uniformity on `G`. -/
theorem collectionCl_eq_collectionC_of_commGroup {G : Type u} [CommGroup G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)} (hB : IsBaseAt (1 : G) B) :
    collectionCl B = collectionC B := by
  have _ := hG
  have _ := hB
  ext 𝒜
  simp only [collectionCl, collectionC, Set.mem_ofPred_eq, ucl_double_iff]

/-- Engelking 8.1.D.Cl-uniformity (remark on Abelian groups). If `G` is Abelian, the uniformities
generated by `𝒞_l` and by `𝒞` coincide. -/
theorem uniformityOfCovers_collectionCl_eq_collectionC_of_commGroup {G : Type u} [CommGroup G]
    [TopologicalSpace G] (hG : Engelking.IsTopologicalGroup G) {B : Set (Set G)}
    (hB : IsBaseAt (1 : G) B) :
    uniformityOfCovers (collectionCl B) = uniformityOfCovers (collectionC B) := by
  rw [collectionCl_eq_collectionC_of_commGroup hG hB]

end Engelking

end I8_1_D_Cl_uniformity

section I8_1_D_assoc

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.assoc. Composition of relations on a set is associative: for relations `A`, `B`, `C`
on `X`, the composites `(A + B) + C` and `A + (B + C)` coincide. -/
theorem relations_comp_assoc {X : Type u} (A B C : Set (X × X)) :
    SetRel.comp (SetRel.comp A B) C = SetRel.comp A (SetRel.comp B C) := by
  -- Both sides consist of the pairs `(x, w)` for which there is a chain `x ~ y ~ z ~ w`.
  exact SetRel.comp_assoc A B C

/-- Engelking 8.1.D.assoc. Composition of relations is not commutative: there exist a set `X` and
relations `A`, `B` on `X` with `A + B ≠ B + A`. -/
theorem exists_relations_comp_ne_comm :
    ∃ (X : Type u) (A B : Set (X × X)), SetRel.comp A B ≠ SetRel.comp B A := by
  -- Two points `a ≠ b`; take `A = {(a, b)}` and `B = {(b, b)}`. Then `(a, b)` lies in `A + B`
  -- but not in `B + A`, since `B` can only leave `a` through `(b, b)`, which would need `a = b`.
  refine ⟨ULift.{u} Bool, {p | p = (ULift.up false, ULift.up true)},
    {p | p = (ULift.up true, ULift.up true)}, fun h => ?_⟩
  have hmem : ((ULift.up false : ULift.{u} Bool), (ULift.up true : ULift.{u} Bool)) ∈
      SetRel.comp {p | p = (ULift.up false, ULift.up true)}
        {p | p = (ULift.up true, ULift.up true)} := ⟨ULift.up true, rfl, rfl⟩
  rw [h] at hmem
  simp [SetRel.mem_comp] at hmem

end Engelking

end I8_1_D_assoc

section I8_1_D_base_generates_U0

open Set Topology
namespace Engelking

universe u

/-- Symmetry of an entourage of the diagonal, in the form used below. -/
private lemma bdg_symm {X : Type u} {V : Set (X × X)} (hV : IsDiagEntourage V) {x y : X}
    (h : (x, y) ∈ V) : (y, x) ∈ V := by
  rw [← hV.2]
  exact h

/-- Membership in `⋃{H × H : H ∈ 𝒜}` as a statement about a common member. -/
private lemma bdg_mem_coverEntourage {X : Type u} {𝒜 : Set (Set X)} {p : X × X} :
    p ∈ coverEntourage 𝒜 ↔ ∃ H ∈ 𝒜, p.1 ∈ H ∧ p.2 ∈ H := by
  constructor
  · intro h
    obtain ⟨H, hH, hp⟩ := mem_iUnion₂.1 h
    exact ⟨H, hH, hp.1, hp.2⟩
  · rintro ⟨H, hH, h1, h2⟩
    exact mem_iUnion₂.2 ⟨H, hH, h1, h2⟩

/-- For a cover `𝒜`, the entourage `⋃{H × H : H ∈ 𝒜}` is an entourage of the diagonal. -/
private lemma bdg_diag_coverEntourage {X : Type u} {𝒜 : Set (Set X)} (h : IsCoverSet 𝒜) :
    IsDiagEntourage (coverEntourage 𝒜) := by
  have h' : ⋃₀ 𝒜 = univ := h
  refine ⟨?_, ?_⟩
  · rintro ⟨x, y⟩ hxy
    have hxy' : x = y := hxy
    subst hxy'
    have hx : x ∈ ⋃₀ 𝒜 := by
      rw [h']
      exact mem_univ x
    obtain ⟨H, hH, hxH⟩ := hx
    exact bdg_mem_coverEntourage.2 ⟨H, hH, hxH, hxH⟩
  · ext ⟨x, y⟩
    show (y, x) ∈ coverEntourage 𝒜 ↔ (x, y) ∈ coverEntourage 𝒜
    constructor
    · intro hyx
      obtain ⟨H, hH, h1, h2⟩ := bdg_mem_coverEntourage.1 hyx
      exact bdg_mem_coverEntourage.2 ⟨H, hH, h2, h1⟩
    · intro hxy
      obtain ⟨H, hH, h1, h2⟩ := bdg_mem_coverEntourage.1 hxy
      exact bdg_mem_coverEntourage.2 ⟨H, hH, h2, h1⟩

/-- The entourage attached to the family `{B(z, W) : z ∈ X}` lies inside `W + W`. -/
private lemma bdg_range_sub_comp {X : Type u} {W : Set (X × X)} (hW : IsDiagEntourage W)
    (x y : X) (hp : (x, y) ∈ coverEntourage (Set.range (fun z : X => ballOf z W))) :
    (x, y) ∈ SetRel.comp W W := by
  obtain ⟨H, hH, ha, hb⟩ := bdg_mem_coverEntourage.1 hp
  obtain ⟨z, rfl⟩ := hH
  have hza : (z, x) ∈ W := ha
  have hzb : (z, y) ∈ W := hb
  exact SetRel.mem_comp.2 ⟨z, bdg_symm hW hza, hzb⟩

/-- Engelking 8.1.D.base-generates-U0. If `𝒰₀` is a uniformity on `X` and `ℬ` is a base for `𝒰₀`,
then the uniformity generated by `ℬ` (Proposition 8.1.14) is `𝒰₀` itself. -/
theorem isBase_uniformityOfBase_eq {X : Type u} (U₀ B : Set (Set (X × X)))
    (hU₀ : IsUniformity U₀) (hB : IsBaseForUniformity U₀ B) :
    uniformityOfBase B = U₀ := by
  obtain ⟨hBsub, hBbase⟩ := hB
  ext V
  constructor
  · rintro ⟨hVd, W, hW, hWV⟩
    exact hU₀.up W (hBsub hW) V hVd hWV
  · intro hV
    obtain ⟨W, hW, hWV⟩ := hBbase V hV
    exact ⟨hU₀.diag V hV, W, hW, hWV⟩

/-- Engelking 8.1.D.base-generates-U0. If `𝒰₀` is a uniformity on `X`, the uniformity generated by
the collection of all covers of `X` uniform with respect to `𝒰₀` (Proposition 8.1.16) is `𝒰₀` itself. -/
theorem uniformCovers_generates_eq {X : Type u} (U₀ : Set (Set (X × X)))
    (hU₀ : IsUniformity U₀) :
    uniformityOfCovers (uniformCovers U₀) = U₀ := by
  apply Subset.antisymm
  · rintro V ⟨hVd, 𝒜, h𝒜, -, hsub⟩
    have h𝒜' : IsUniformCover U₀ 𝒜 := h𝒜
    obtain ⟨-, W, hW, href⟩ := h𝒜'
    have hWd : IsDiagEntourage W := hU₀.diag W hW
    refine hU₀.up W hW V hVd ?_
    rintro ⟨x, y⟩ hxy
    have hxx : (x, x) ∈ W := hWd.1 (show (x, x) ∈ (SetRel.id : Set (X × X)) from rfl)
    obtain ⟨A, hA, hball⟩ := href x
    have hx' : x ∈ A := hball (show x ∈ ballOf x W from hxx)
    have hy' : y ∈ A := hball (show y ∈ ballOf x W from hxy)
    apply hsub
    exact bdg_mem_coverEntourage.2 ⟨A, hA, hx', hy'⟩
  · intro V hV
    obtain ⟨W, hW, hWV⟩ := hU₀.comp V hV
    have hWd : IsDiagEntourage W := hU₀.diag W hW
    have hcov : IsCoverSet (Set.range (fun z : X => ballOf z W)) := by
      apply Set.eq_univ_of_forall
      intro x
      exact Set.mem_sUnion.2 ⟨ballOf x W, Set.mem_range_self x,
        hWd.1 (show (x, x) ∈ (SetRel.id : Set (X × X)) from rfl)⟩
    have h𝒜 : IsUniformCover U₀ (Set.range (fun z : X => ballOf z W)) :=
      ⟨hcov, W, hW, fun i => ⟨ballOf i W, Set.mem_range_self i, subset_rfl⟩⟩
    refine ⟨hU₀.diag V hV, Set.range (fun z : X => ballOf z W), h𝒜,
      bdg_diag_coverEntourage hcov, ?_⟩
    rintro ⟨x, y⟩ hp
    exact hWV (bdg_range_sub_comp hWd x y hp)

/-- Engelking 8.1.D.base-generates-U0. If `𝒰₀` is a uniformity on `X`, the uniformity generated by
the family of all pseudometrics on `X` uniform with respect to `𝒰₀` (Proposition 8.1.18) is `𝒰₀`
itself. -/
theorem uniformPseudometrics_generates_eq {X : Type u} (U₀ : Set (Set (X × X)))
    (hU₀ : IsUniformity U₀) :
    uniformityOfPseudometrics {ρ : X → X → ℝ | IsUniformPseudometric U₀ ρ} = U₀ := by
  apply Subset.antisymm
  · rintro V ⟨hVd, ρ, hρ, i, -, -, hsub⟩
    have hρ' : IsUniformPseudometric U₀ ρ := hρ
    obtain ⟨V', hV'U, hV'⟩ := hρ'.2 (1 / (2 : ℝ) ^ i) (by positivity)
    refine hU₀.up V' hV'U V hVd ?_
    rintro ⟨x, y⟩ hp
    apply hsub
    exact hV' x y hp
  · intro V hV
    obtain ⟨ρ, hρ, hball⟩ :=
      exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U₀ hU₀ V hV
    have hpd : IsDiagEntourage (pseudoEntourage ρ 1) := by
      refine ⟨?_, ?_⟩
      · rintro ⟨x, y⟩ hxy
        have hxy' : x = y := hxy
        subst hxy'
        show ρ x x < 1 / (2 : ℝ) ^ 1
        rw [hρ.1.1 x]
        norm_num
      · ext ⟨x, y⟩
        show ρ y x < 1 / (2 : ℝ) ^ 1 ↔ ρ x y < 1 / (2 : ℝ) ^ 1
        rw [hρ.1.2.2.1 x y]
    have hsub : pseudoEntourage ρ 1 ⊆ V := by
      rintro ⟨x, y⟩ hp
      have hp' : ρ x y < 1 / (2 : ℝ) ^ 1 := hp
      have hlt : ρ x y < 1 := by
        have : (1 : ℝ) / 2 ^ 1 ≤ 1 := by norm_num
        linarith
      exact hball (show (x, y) ∈ {p : X × X | ρ p.1 p.2 < 1} from hlt)
    exact ⟨hU₀.diag V hV, ρ, hρ, 1, le_rfl, hpd, hsub⟩

end Engelking

end I8_1_D_base_generates_U0

section I8_1_D_composition_uc

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.composition-uc. If `f : (X,𝒰) → (Y,𝒱)` and `g : (Y,𝒱) → (Z,𝒲)` are uniformly
continuous maps between uniform spaces, then the composition `g ∘ f` is uniformly continuous from
`(X,𝒰)` to `(Z,𝒲)`. -/
theorem isUniformlyContinuous_comp_of_isUniformlyContinuous {X Y Z : Type u}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} {W : Set (Set (Z × Z))}
    (hU : IsUniformity U) (hV : IsUniformity V) (hW : IsUniformity W)
    {f : X → Y} {g : Y → Z}
    (hf : IsUniformlyContinuous U V f) (hg : IsUniformlyContinuous V W g) :
    IsUniformlyContinuous U W (g ∘ f) := by
  -- The uniformities are not needed for the argument; these bindings mark them as used.
  have _hU := hU
  have _hV := hV
  have _hW := hW
  -- Given `W ∈ 𝒲`, pull it back through `g` to `𝒱`, then through `f` to `𝒰`.
  exact IsUniformlyContinuous.comp hf hg

end Engelking

end I8_1_D_composition_uc

section I8_1_D_continuity_uc

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.continuity-uc. A uniformly continuous map between uniform spaces `(X, 𝒰)` and
`(Y, 𝒱)` is continuous when `X` and `Y` carry the topologies induced by `𝒰` and `𝒱`. -/
theorem isUniformlyContinuous_continuous_topOfUniformity {X Y : Type u}
    (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (hU : IsUniformity U) (hV : IsUniformity V)
    {f : X → Y} (hf : IsUniformlyContinuous U V f) :
    @Continuous X Y (topOfUniformity U hU) (topOfUniformity V hV) f :=
  hf.continuous (inducedBy_topOfUniformity hU) (inducedBy_topOfUniformity hV)

end Engelking

end I8_1_D_continuity_uc

section I8_1_D_diameter_ball

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.diameter-ball. The diameter of a ball `B(x, V)` of an entourage `V` of the
diagonal is less than `2V = V + V`: any two points of the ball are `V + V`-close. -/
theorem diamLT_ballOf_two_mul {X : Type u} (x : X) (V : Set (X × X)) (hV : IsDiagEntourage V) :
    DiamLT (ballOf x V) (SetRel.comp V V) := by
  -- Take `a, b` in the ball. Then `|a - x| < V` by symmetry, and `|x - b| < V`, so the
  -- composition step (3) with midpoint `x` gives `|a - b| < V + V`.
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  have hV' : V ∈ diagEntourages X := hV
  have h1 : DistLT V a x := (distLT_comm_iff_of_mem_diagEntourages V hV' x a).1 ha
  exact distLT_comp_of_distLT V V hV' hV' a x b h1 hb

end Engelking

end I8_1_D_diameter_ball

section I8_1_D_generated_coincides

open Set Topology
namespace Engelking

universe u

/-- A diagonal pair lies in any entourage of the diagonal (auxiliary). -/
private lemma gc_diag_mem {X : Type u} {W : Set (X × X)} (hW : IsDiagEntourage W) (x : X) :
    (x, x) ∈ W :=
  hW.1 (show (x, x) ∈ (SetRel.id : Set (X × X)) from rfl)

/-- Symmetry of an entourage of the diagonal, in membership form (auxiliary). -/
private lemma gc_symm {X : Type u} {W : Set (X × X)} (hW : IsDiagEntourage W) {p q : X}
    (h : (p, q) ∈ W) : (q, p) ∈ W := by
  have hinv := hW.2
  rw [← hinv]
  exact h

/-- Membership in `⋃{H × H : H ∈ 𝒜}` is symmetric (auxiliary). -/
private lemma gc_ce_symm {X : Type u} (𝒜 : Set (Set X)) {x y : X}
    (h : (x, y) ∈ coverEntourage 𝒜) : (y, x) ∈ coverEntourage 𝒜 := by
  obtain ⟨H, hH, hxy⟩ := mem_iUnion₂.1 h
  exact mem_iUnion₂.2 ⟨H, hH, hxy.2, hxy.1⟩

/-- The entourage `⋃{H × H : H ∈ {B(a,W) : a ∈ X}}` is an entourage of the diagonal when `W` is one. -/
private lemma gc_ce_range_diag {X : Type u} {W : Set (X × X)} (hW : IsDiagEntourage W) :
    IsDiagEntourage (coverEntourage (Set.range (ballCover W))) := by
  refine ⟨?_, ?_⟩
  · rintro ⟨x, y⟩ hxy
    have hxy' : x = y := hxy
    subst hxy'
    exact mem_iUnion₂.2 ⟨ballCover W x, ⟨x, rfl⟩, mem_ballOf.2 (gc_diag_mem hW x),
      mem_ballOf.2 (gc_diag_mem hW x)⟩
  · ext ⟨x, y⟩
    show (y, x) ∈ coverEntourage (Set.range (ballCover W)) ↔
      (x, y) ∈ coverEntourage (Set.range (ballCover W))
    exact ⟨gc_ce_symm _, gc_ce_symm _⟩

/-- Engelking 8.1.D.generated-coincides. If `𝒰₀` is a uniformity on `X` and `ℬ` is a base for `𝒰₀`,
then the uniformity generated by `ℬ` (Proposition 8.1.14) is `𝒰₀` itself. -/
theorem uniformityOfBase_eq_of_base {X : Type u} (U₀ B : Set (Set (X × X)))
    (hU₀ : IsUniformity U₀) (hB : IsBaseForUniformity U₀ B) :
    uniformityOfBase B = U₀ := by
  ext V
  constructor
  · rintro ⟨hV, W, hW, hWV⟩
    exact hU₀.up W (hB.1 hW) V hV hWV
  · intro hV
    obtain ⟨W, hW, hWV⟩ := hB.2 V hV
    exact ⟨hU₀.diag V hV, W, hW, hWV⟩

/-- Engelking 8.1.D.generated-coincides. If `𝒰₀` is a uniformity on `X`, the uniformity generated by
the collection of all covers of `X` uniform with respect to `𝒰₀` (Proposition 8.1.16) is `𝒰₀` itself. -/
theorem uniformityOfCovers_eq_uniformCovers {X : Type u} (U₀ : Set (Set (X × X)))
    (hU₀ : IsUniformity U₀) :
    uniformityOfCovers (uniformCovers U₀) = U₀ := by
  ext V
  constructor
  · rintro ⟨hV, 𝒜, h𝒜, -, hsub⟩
    obtain ⟨-, W, hW, href⟩ := h𝒜
    have hWV : W ⊆ V := by
      rintro ⟨x, y⟩ hp
      obtain ⟨A, hA, hsubA⟩ := href x
      have hx : x ∈ A := hsubA (mem_ballOf.2 (gc_diag_mem (hU₀.diag W hW) x))
      have hy : y ∈ A := hsubA (mem_ballOf.2 hp)
      exact hsub (mem_iUnion₂.2 ⟨A, hA, hx, hy⟩)
    exact hU₀.up W hW V hV hWV
  · intro hV
    obtain ⟨W, hW, hWW⟩ := hU₀.comp V hV
    have hcov : IsCoverSet (Set.range (ballCover W)) := by
      unfold IsCoverSet
      refine Set.eq_univ_of_forall fun x => ?_
      exact ⟨ballCover W x, ⟨x, rfl⟩, mem_ballOf.2 (gc_diag_mem (hU₀.diag W hW) x)⟩
    have href : RefinesCover (ballCover W) (Set.range (ballCover W)) :=
      fun i => ⟨ballCover W i, ⟨i, rfl⟩, subset_rfl⟩
    have hmem : Set.range (ballCover W) ∈ uniformCovers U₀ :=
      show IsUniformCover U₀ _ from ⟨hcov, W, hW, href⟩
    refine ⟨hU₀.diag V hV, Set.range (ballCover W), hmem, gc_ce_range_diag (hU₀.diag W hW), ?_⟩
    rintro ⟨x, y⟩ hp
    obtain ⟨H, hH, hxy⟩ := mem_iUnion₂.1 hp
    obtain ⟨a, rfl⟩ := hH
    have hax : (a, x) ∈ W := mem_ballOf.1 hxy.1
    have hay : (a, y) ∈ W := mem_ballOf.1 hxy.2
    exact hWW (SetRel.mem_comp.2 ⟨a, gc_symm (hU₀.diag W hW) hax, hay⟩)

/-- Engelking 8.1.D.generated-coincides. If `𝒰₀` is a uniformity on `X`, the uniformity generated by
the family of all pseudometrics on `X` uniform with respect to `𝒰₀` (Proposition 8.1.18) is `𝒰₀`
itself. -/
theorem uniformityOfPseudometrics_eq_uniformPseudometrics {X : Type u} (U₀ : Set (Set (X × X)))
    (hU₀ : IsUniformity U₀) :
    uniformityOfPseudometrics {ρ : X → X → ℝ | IsUniformPseudometric U₀ ρ} = U₀ := by
  ext V
  constructor
  · rintro ⟨hV, ρ, hρ, i, -, -, hsub⟩
    obtain ⟨-, hlt⟩ := hρ
    obtain ⟨W, hW, hWlt⟩ := hlt (1 / (2 : ℝ) ^ i) (by positivity)
    have hWV : W ⊆ V := by
      rintro ⟨x, y⟩ hp
      exact hsub (show ρ x y < 1 / (2 : ℝ) ^ i from hWlt x y hp)
    exact hU₀.up W hW V hV hWV
  · intro hV
    obtain ⟨ρ, hρU, hρ1⟩ :=
      exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U₀ hU₀ V hV
    have hpm : IsPseudometric ρ := hρU.1
    have hdiagE : IsDiagEntourage (pseudoEntourage ρ 1) := by
      refine ⟨?_, ?_⟩
      · rintro ⟨x, y⟩ hxy
        have hxy' : x = y := hxy
        subst hxy'
        show ρ x x < 1 / (2 : ℝ) ^ 1
        rw [hpm.1 x]
        norm_num
      · ext ⟨x, y⟩
        show ρ y x < 1 / (2 : ℝ) ^ 1 ↔ ρ x y < 1 / (2 : ℝ) ^ 1
        rw [hpm.2.2.1 x y]
    refine ⟨hU₀.diag V hV, ρ, hρU, 1, le_rfl, hdiagE, ?_⟩
    rintro ⟨x, y⟩ hp
    have hp' : ρ x y < 1 / (2 : ℝ) ^ 1 := hp
    have hlt1 : (1 : ℝ) / (2 : ℝ) ^ 1 < 1 := by norm_num
    exact hρ1 (show ρ x y < 1 from lt_trans hp' hlt1)

end Engelking

end I8_1_D_generated_coincides

section I8_1_D_mA_nA

open Set Topology
namespace Engelking

universe u

-- A power `nA` with `n ≥ 1` is `(n-1)A` composed with `A` (this is the definition of `relPow`).
private theorem relPow_succ_of_pos {X : Type u} (A : Set (X × X)) {n : ℕ} (hn : 0 < n) :
    relPow A (n + 1) = SetRel.comp (relPow A n) A := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  rfl

-- `mA + nA = (m + n)A` for positive `m`, by induction on `n`, using associativity.
private theorem comp_relPow_eq_relPow_add {X : Type u} (A : Set (X × X)) {m : ℕ} (hm : 0 < m)
    {n : ℕ} (hn : 0 < n) :
    SetRel.comp (relPow A m) (relPow A n) = relPow A (m + n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    rw [relPow_succ_of_pos A hm]
    rfl
  | succ n hn ih =>
    calc SetRel.comp (relPow A m) (relPow A (n + 1))
        = SetRel.comp (relPow A m) (SetRel.comp (relPow A n) A) := by
          rw [relPow_succ_of_pos A hn]
      _ = SetRel.comp (SetRel.comp (relPow A m) (relPow A n)) A :=
          (SetRel.comp_assoc _ _ _).symm
      _ = SetRel.comp (relPow A (m + n)) A := by rw [ih]
      _ = relPow A (m + n + 1) := (relPow_succ_of_pos A (by omega)).symm
      _ = relPow A (m + (n + 1)) := by rw [add_assoc]

/-- Engelking 8.1.D.mA-nA: for positive integers `m` and `n`, the composites `mA + nA` and `nA + mA`
of powers of a relation are equal. (Positivity is needed because `relPow` is only meaningful for
positive exponents; the glossary's value at `0` is a junk value.) -/
theorem relComp_relPow_comm {X : Type u} (A : Set (X × X)) (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    SetRel.comp (relPow A m) (relPow A n) = SetRel.comp (relPow A n) (relPow A m) := by
  rw [comp_relPow_eq_relPow_add A hm hn, comp_relPow_eq_relPow_add A hn hm, add_comm]

/-- Engelking 8.1.D.mA-nA: for positive integers `m` and `n`, the composite `mA + nA` of powers of a
relation equals the power `(m + n)A`. -/
theorem relComp_relPow_eq_relPow_add {X : Type u} (A : Set (X × X)) (m n : ℕ) (hm : 0 < m)
    (hn : 0 < n) :
    SetRel.comp (relPow A m) (relPow A n) = relPow A (m + n) := by
  exact comp_relPow_eq_relPow_add A hm hn

end Engelking

end I8_1_D_mA_nA

section I8_1_D_metric_topologies

open Set Topology
namespace Engelking

universe u

/-- Helper: the entourages `{(x,y) : ρ(x,y) < 1/2^i}` of a metric are entourages of the diagonal. -/
private theorem isDiagEntourage_pseudoEntourage_of_isMetric {X : Type u} {ρ : X → X → ℝ}
    (hρ : IsMetric ρ) (i : ℕ) : IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hsymm p.2 p.1]

/-- Engelking 8.1.D.metric-topologies. For a metric `ρ` on `X`, the topology induced by the
uniformity `metricUniformity ρ` is the topology of `ρ`: every `ρ`-open set is open by balls of the
uniformity, and conversely. -/
theorem inducedBy_metricUniformity_metricTopology {X : Type u} (ρ : X → X → ℝ) (hρ : IsMetric ρ) :
    InducedBy (metricUniformity ρ) (metricTopology ρ) := by
  intro G
  rw [isOpen_metricTopology_iff]
  constructor
  · intro hG x hx
    obtain ⟨r, hr, hball⟩ := hG x hx
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hr (by norm_num : (1 / 2 : ℝ) < 1)
    rw [one_div_pow] at hn
    have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
      one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
    refine ⟨pseudoEntourage ρ (n + 1),
      ⟨isDiagEntourage_pseudoEntourage_of_isMetric hρ (n + 1), ρ, Set.mem_singleton ρ, n + 1,
        by omega, isDiagEntourage_pseudoEntourage_of_isMetric hρ (n + 1), subset_rfl⟩, ?_⟩
    intro y hy
    apply hball y
    have hy' : ρ x y < 1 / (2 : ℝ) ^ (n + 1) := hy
    linarith
  · intro h x hx
    obtain ⟨V, hVU, hball⟩ := h x hx
    obtain ⟨_, ρ', hρ', i, _, _, hsub⟩ := hVU
    rw [Set.mem_singleton_iff.1 hρ'] at hsub
    refine ⟨1 / (2 : ℝ) ^ i, by positivity, fun y hy => hball (mem_ballOf.2 (hsub hy))⟩

/-- Engelking 8.1.D.metric-topologies. For a metric `ρ` on `X`, any topology on `X` that is induced
by the uniformity `metricUniformity ρ` coincides with the topology of `ρ`. -/
theorem eq_metricTopology_of_inducedBy_metricUniformity {X : Type u} (ρ : X → X → ℝ)
    (hρ : IsMetric ρ) (T : TopologicalSpace X) (hT : InducedBy (metricUniformity ρ) T) :
    T = metricTopology ρ :=
  TopologicalSpace.ext (funext fun G =>
    propext ((hT G).trans (inducedBy_metricUniformity_metricTopology ρ hρ G).symm))

end Engelking

end I8_1_D_metric_topologies

section I8_1_D_regular

open Set Topology
namespace Engelking

universe u

/-- Helper: a member of an entourage of the diagonal is symmetric. -/
private theorem snd_fst_mem_of_isDiagEntourage {X : Type u} {V : Set (X × X)}
    (hV : IsDiagEntourage V) {a b : X} (hab : (a, b) ∈ V) : (b, a) ∈ V :=
  (Set.ext_iff.1 hV.2 (b, a)).1 hab

/-- Engelking 8.1.D.regular. If the topology of a set `X` is induced by a uniformity `𝒰` on `X`,
then `X` is a regular space. -/
theorem isRegularSpace_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) :
    IsRegularSpace X := by
  obtain ⟨hUnif, hInd⟩ := hU
  -- `X` is `T₁`: every singleton is closed, since `X \ {x}` is open by (U4)
  have hT1 : T1Space X := by
    refine ⟨fun x => ?_⟩
    rw [← isOpen_compl_iff]
    refine (hInd _).2 ?_
    intro y hy
    have hyx : y ≠ x := fun h => hy (mem_singleton_iff.2 h)
    have hnot : (y, x) ∉ ⋂₀ U := by
      rw [hUnif.sInter_eq]
      exact fun h => hyx h
    rw [mem_sInter] at hnot
    push Not at hnot
    obtain ⟨V, hV, hn⟩ := hnot
    refine ⟨V, hV, fun z hz hzx => hn ?_⟩
    rw [mem_singleton_iff.1 hzx] at hz
    exact hz
  refine ⟨hT1, ?_⟩
  intro x F hF hx
  -- a ball `B(x, V)` missing `F`, from openness of `X \ F`
  obtain ⟨V, hV, hballV⟩ := (hInd Fᶜ).1 hF.isOpen_compl x hx
  -- `W ∈ 𝒰` with `2W ⊆ V`
  obtain ⟨W, hW, hWV⟩ := hUnif.comp V hV
  -- the set `O` of points whose `𝒰`-ball lies in `B(x, W)`: it is open and contains `x`
  let O : Set X := {y | ∃ W' ∈ U, ballOf y W' ⊆ ballOf x W}
  have hOopen : IsOpen O := by
    refine (hInd O).2 ?_
    intro y hy
    obtain ⟨W₀, hW₀, hsub⟩ := hy
    obtain ⟨W', hW', hcomp⟩ := hUnif.comp W₀ hW₀
    refine ⟨W', hW', fun z hz => ⟨W', hW', fun w hw => ?_⟩⟩
    apply hsub
    exact hcomp ⟨z, hz, hw⟩
  have hxO : x ∈ O := ⟨W, hW, subset_rfl⟩
  have hOsub : ∀ y ∈ O, y ∈ ballOf x W := by
    intro y hy
    obtain ⟨W₀, hW₀, hsub⟩ := hy
    apply hsub
    exact (hUnif.diag W₀ hW₀).1 rfl
  -- the closure of `B(x, W)` lies in `B(x, V)`, hence misses `F`
  have hcl : closure (ballOf x W) ⊆ ballOf x V := by
    intro y hy
    obtain ⟨z, hzW, hzy⟩ :=
      (mem_closure_iff_inter_ball_nonempty_of_isUniformityOnSpace U ⟨hUnif, hInd⟩ y
        (ballOf x W)).1 hy W hW
    exact hWV ⟨z, hzW, snd_fst_mem_of_isDiagEntourage (hUnif.diag W hW) hzy⟩
  refine ⟨O, (closure (ballOf x W))ᶜ, hOopen, isClosed_closure.isOpen_compl, hxO,
    fun y hy hyc => hballV (hcl hyc) hy, ?_⟩
  exact Set.eq_empty_iff_forall_notMem.2 fun y hy => hy.2 (subset_closure (hOsub y hy.1))

end Engelking

end I8_1_D_regular

section I8_1_D_remark_metrizable

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a topology in which every singleton is open is metrizable, by the discrete metric. -/
private lemma isMetrizable_of_singletons_open {X : Type u} (T : TopologicalSpace X)
    (hT : ∀ x : X, IsOpen[T] ({x} : Set X)) : @IsMetrizable X T :=
  ⟨discreteMetric X, isMetric_discreteMetric X,
    (metricTopology_discreteMetric X).trans (eq_bot_of_singletons_open hT).symm⟩

/-- Auxiliary: the uncountable type `ULift ℝ` lives in universe `u`. -/
private lemma aleph0_lt_mk_uLift_real :
    Cardinal.aleph0.{u} < Cardinal.mk (ULift.{u} ℝ) := by
  rw [Cardinal.mk_uLift, Cardinal.mk_real]
  have h := Cardinal.lift_lt.{0, u}.2 Cardinal.aleph0_lt_continuum
  rwa [Cardinal.lift_aleph0] at h

/-- Engelking 8.1.D.remark-metrizable. A metrizable topology can be induced by a uniformity that is
not induced by any metric: there exist a set `X`, a uniformity `U` on `X` and a metrizable topology `T`
on `X` such that `U` induces `T` but `U` is not the uniformity of any metric on `X`. -/
theorem exists_metrizable_topology_induced_not_isMetrizableUniformity :
    ∃ (X : Type u) (U : Set (Set (X × X))), IsUniformity U ∧
      ∃ T : TopologicalSpace X, InducedBy U T ∧ @IsMetrizable X T ∧ ¬ IsMetrizableUniformity U := by
  have hU := isUniformity_seqUniformity (ULift.{u} ℝ)
  refine ⟨ULift.{u} ℝ, seqUniformity (ULift.{u} ℝ), hU, topOfUniformity (seqUniformity (ULift.{u} ℝ)) hU,
    inducedBy_topOfUniformity hU, ?_, ?_⟩
  · exact isMetrizable_of_singletons_open _ fun x =>
      isOpen_topOfUniformity_seqUniformity (ULift.{u} ℝ) hU {x}
  · intro hM
    have h21 := (isMetrizableUniformity_iff_uniformityWeight_le_aleph0 hU).1 hM
    rw [uniformityWeight_seqUniformity _ aleph0_lt_mk_uLift_real.le] at h21
    exact (not_le.2 aleph0_lt_mk_uLift_real) h21

/-- Engelking 8.1.D.remark-metrizable (Example 8.1.7). The topology induced by the uniformity `𝒰` of
Example 8.1.7 is metrizable; in fact it is discrete. -/
theorem isMetrizable_topOfUniformity_seqUniformity (X : Type u)
    (hU : IsUniformity (seqUniformity X)) :
    @IsMetrizable X (topOfUniformity (seqUniformity X) hU) :=
  isMetrizable_of_singletons_open _ fun x => isOpen_topOfUniformity_seqUniformity X hU {x}

/-- Engelking 8.1.D.remark-metrizable (Example 8.1.7 with Theorem 8.1.21). If `X` is uncountable, the
uniformity `𝒰` of Example 8.1.7 is not induced by any metric on `X`, since its weight exceeds `ℵ₀`. -/
theorem not_isMetrizableUniformity_seqUniformity (X : Type u)
    (hX : Cardinal.aleph0 < Cardinal.mk X) :
    ¬ IsMetrizableUniformity (seqUniformity X) := by
  intro hM
  have h21 := (isMetrizableUniformity_iff_uniformityWeight_le_aleph0 (isUniformity_seqUniformity X)).1 hM
  rw [uniformityWeight_seqUniformity X hX.le] at h21
  exact (not_le.2 hX) h21

end Engelking

end I8_1_D_remark_metrizable

section I8_1_D_topological_group_tychonoff

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.topological-group-tychonoff. Every topological group (in the book's sense, which
includes the `T₁` axiom) is a Tychonoff space. -/
theorem isTychonoff_of_isTopologicalGroup (G : Type u) [Group G] [TopologicalSpace G]
    (hG : Engelking.IsTopologicalGroup G) : Engelking.IsTychonoff G := by
  have : _root_.IsTopologicalGroup G := hG.2
  rw [isTychonoff_iff]
  refine ⟨hG.1, ?_⟩
  -- The left uniformity of the group induces the original topology, and every uniform space
  -- is completely regular.
  have hnhds : ∀ x : G, @nhds G (IsTopologicalGroup.leftUniformSpace G).toTopologicalSpace x =
      nhds x := by
    intro x
    rw [(IsTopologicalGroup.leftUniformSpace G).nhds_eq_comap_uniformity]
  have htop : (IsTopologicalGroup.leftUniformSpace G).toTopologicalSpace =
      (inferInstance : TopologicalSpace G) :=
    TopologicalSpace.ext_nhds hnhds
  have hcr : @CompletelyRegularSpace G (IsTopologicalGroup.leftUniformSpace G).toTopologicalSpace :=
    @UniformSpace.toCompletelyRegularSpace G (IsTopologicalGroup.leftUniformSpace G)
  rw [htop] at hcr
  exact hcr

end Engelking

end I8_1_D_topological_group_tychonoff

section I8_1_D_uniform_iso_homeomorphism

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.uniform-iso-homeomorphism. If `f` is a uniform isomorphism between the uniformities
`U` and `V`, and `T` and `S` are the topologies induced by `U` and `V`, then `f` is a homeomorphism
from `(X, T)` onto `(Y, S)`. -/
theorem isHomeomorphism_of_isUniformIsomorphism {X Y : Type u}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    {T : TopologicalSpace X} {S : TopologicalSpace Y}
    (hT : Engelking.InducedBy U T) (hS : Engelking.InducedBy V S)
    {f : X → Y} (hf : Engelking.IsUniformIsomorphism U V f) :
    @IsHomeomorphism X Y T S f := by
  -- A uniform isomorphism has uniformly continuous `f` and inverse `g`; uniform continuity
  -- gives continuity for the induced topologies, and `g` witnesses the homeomorphism.
  obtain ⟨g, hgl, hgr, hfu, hgu⟩ := hf
  exact ⟨hfu.continuous hT hS, ⟨hgl.injective, hgr.surjective⟩, g, hgl, hgu.continuous hS hT⟩

end Engelking

end I8_1_D_uniform_iso_homeomorphism

section I8_1_D_weight_character

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: in a discrete space with at least two points, every base contains all singletons,
so the weight is at least `2`. -/
private theorem one_lt_weight_of_discrete {Y : Type u} [TopologicalSpace Y] [DiscreteTopology Y]
    [Nontrivial Y] : 1 < weight Y := by
  have hsing : ∀ B : Set (Set Y), IsBase B → ∀ y : Y, ({y} : Set Y) ∈ B := by
    intro B hB y
    obtain ⟨A, hAB, hA⟩ := hB.2 {y} (isOpen_discrete _) (singleton_nonempty y)
    have hyA : y ∈ ⋃₀ A := by
      rw [← hA]
      exact mem_singleton y
    obtain ⟨S, hSA, hyS⟩ := hyA
    have hSy : S ⊆ {y} := by
      rw [hA]
      exact subset_sUnion_of_mem hSA
    have hS : S = {y} := subset_antisymm hSy (singleton_subset_iff.2 hyS)
    have hmem := hAB hSA
    rwa [hS] at hmem
  have h2 : (2 : Cardinal.{u}) ≤ weight Y := by
    refine le_csInf ⟨_, _, isBase_isOpen, rfl⟩ ?_
    rintro κ ⟨B, hB, rfl⟩
    obtain ⟨a, b, hab⟩ := exists_pair_ne Y
    have hne : ({a} : Set Y) ≠ {b} := by
      rw [Ne, Set.singleton_eq_singleton_iff]
      exact hab
    have hsub : ({{a}, {b}} : Set (Set Y)) ⊆ B :=
      Set.insert_subset_iff.2 ⟨hsing B hB a, Set.singleton_subset_iff.2 (hsing B hB b)⟩
    have hcard : Cardinal.mk ({{a}, {b}} : Set (Set Y)) = 2 := by
      rw [Cardinal.mk_insert (by rw [Set.mem_singleton_iff]; exact hne), Cardinal.mk_singleton,
        one_add_one_eq_two]
    rw [← hcard]
    exact Cardinal.mk_le_mk_of_subset hsub
  exact lt_of_lt_of_le Cardinal.one_lt_two h2

set_option linter.unusedVariables false in
/-- Engelking 8.1.D.weight-character. Weight of an induced space can exceed the weight of the
uniformity: there is a uniform space whose induced topology has weight strictly larger than `w(𝒰)`
(this follows from the discrete uniformity of Example 8.1.6 on an infinite set). -/
theorem exists_uniformityWeight_lt_weight :
    ∃ (X : Type u) (T : TopologicalSpace X) (U : Set (Set (X × X))) (hU : IsUniformity U),
      InducedBy U T ∧ uniformityWeight U < @weight X T := by
  refine ⟨ULift ℕ, topOfUniformity (discreteUniformity (ULift ℕ))
      (discreteUniformity_isUniformity _), discreteUniformity (ULift ℕ),
      discreteUniformity_isUniformity _, inducedBy_topOfUniformity _, ?_⟩
  rw [discreteUniformity_uniformityWeight_eq_one]
  exact @one_lt_weight_of_discrete (ULift ℕ)
    (topOfUniformity (discreteUniformity (ULift ℕ)) (discreteUniformity_isUniformity _))
    (discreteUniformity_topOfUniformity_discrete (ULift ℕ)) _

/-- Engelking 8.1.D.weight-character. The character of a space whose topology is induced by a
uniformity `𝒰` is at most the weight of `𝒰`. -/
theorem character_le_uniformityWeight {X : Type u} [TopologicalSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hind : InducedBy U inferInstance) :
    character X ≤ uniformityWeight U := by
  -- Choose a base `B0` for `𝒰` realising `w(𝒰)`.
  have hex : ∃ B0 : Set (Set (X × X)), IsBaseForUniformity U B0 ∧
      Cardinal.mk B0 = uniformityWeight U := by
    have h : uniformityWeight U ∈
        {κ | ∃ B : Set (Set (X × X)), IsBaseForUniformity U B ∧ κ = Cardinal.mk B} :=
      csInf_mem ⟨_, U, ⟨subset_rfl, fun V hV => ⟨V, hV, subset_rfl⟩⟩, rfl⟩
    obtain ⟨B, hB, e⟩ := h
    exact ⟨B, hB, e.symm⟩
  obtain ⟨B0, hB0, hcard⟩ := hex
  rw [character_le_iff]
  intro x
  rw [charAt_le_iff]
  -- The interiors of the balls `B(x, W)`, `W ∈ ℬ`, form a base at `x`.
  refine ⟨(fun W => interior (ballOf x W)) '' B0, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨W, hW, rfl⟩
    exact isNbhd_interior_ballOf_of_isUniformityOnSpace (X := X) U ⟨hU, hind⟩ x W (hB0.1 hW)
  · intro V hV
    obtain ⟨W, hW, hWV⟩ := (hind V).1 hV.1 x hV.2
    obtain ⟨W', hW', hW'W⟩ := hB0.2 W hW
    refine ⟨interior (ballOf x W'), ⟨W', hW', rfl⟩, ?_, ?_⟩
    · exact (isNbhd_interior_ballOf_of_isUniformityOnSpace (X := X) U ⟨hU, hind⟩ x W'
        (hB0.1 hW')).2
    · intro y hy
      exact hWV (mem_ballOf.2 (hW'W (mem_ballOf.1 (interior_subset hy))))
  · exact (Cardinal.mk_image_le).trans hcard.le

end Engelking

end I8_1_D_weight_character

section I8_2_D_evenly_continuous_recalled

open Set Topology
namespace Engelking

universe u

-- Engelking 8.2.D.evenly-continuous-recalled is a recalled definition (of evenly continuous families of
-- mappings, from §3.4). The item states no result. Its content is exactly the glossary predicate
-- `Engelking.IsEvenlyContinuousFamily` (S8_2), so no statement is added here.

end Engelking

end I8_2_D_evenly_continuous_recalled

section I8_2_9

open Set Topology
namespace Engelking

/-- Auxiliary: every point `y` of a uniform space whose topology is induced by `U` has, for each
entourage `V ∈ U`, an open neighbourhood `H` with `H × H ⊆ V`. -/
private theorem exists_nbhd_square_subset {Y : Type*} [TopologicalSpace Y] {U : Set (Set (Y × Y))}
    (hU : IsUniformity U) (hind : InducedBy U (inferInstance : TopologicalSpace Y))
    (V : Set (Y × Y)) (hV : V ∈ U) (y : Y) :
    ∃ H : Set Y, IsNbhd y H ∧ ∀ a ∈ H, ∀ b ∈ H, (a, b) ∈ V := by
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  have hWu : W ∈ @uniformity Y hU.uniformSpace := by
    rw [hU.uniformity_eq]
    exact (hU.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩
  have hball := @SetRel.ball_mem_nhds Y hU.uniformSpace y W hWu
  obtain ⟨H, hHsub, hHo, hyH⟩ := @mem_nhds_iff Y hU.uniformSpace.toTopologicalSpace _ _ |>.1 hball
  refine ⟨H, ⟨(hind H).2 hHo, hyH⟩, fun a ha b hb => hWV ?_⟩
  have ha' : (a, y) ∈ W := hHsub ha
  have hb' : (b, y) ∈ W := hHsub hb
  exact ⟨y, ha', (isDiag_mem_swap_iff (hU.diag W hW) y b).1 hb'⟩

/-- Engelking 8.2.9. Let `X` be a topological space, `Y` a Tychonoff space and `𝒰` a uniformity on `Y`
inducing its topology. If a family `F` of continuous maps `X → Y` is evenly continuous, and for each
`x ∈ X` the set `{f x : f ∈ F}` has compact closure, then `F` is equicontinuous with respect to `𝒰`. -/
theorem isEquicontinuousWrt_of_isEvenlyContinuousFamily_of_isCompact_closure
    {X : Type*} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
    (hY : IsTychonoff Y) (U : Set (Set (Y × Y))) (hU : IsUniformity U)
    (hind : InducedBy U (inferInstance : TopologicalSpace Y))
    (F : Set (X → Y)) (hF : ∀ f ∈ F, Continuous f)
    (hev : IsEvenlyContinuousFamily F)
    (hcompact : ∀ x : X, IsCompact (closure ((fun f : X → Y => f x) '' F))) :
    IsEquicontinuousWrt U F := by
  -- Tychonoff-ness and continuity of the members of `F` are not needed for this argument.
  have _ : IsTychonoff Y := hY
  have _ : ∀ f ∈ F, Continuous f := hF
  intro x V hV
  -- For each point `y`, a small open neighbourhood `H y` (all of whose pairs lie in `V`), and the
  -- neighbourhoods `G y` of `x`, `H' y` of `y` supplied by even continuity at `(x, y)`.
  have hsmall : ∀ y : Y, ∃ H : Set Y, IsNbhd y H ∧ ∀ a ∈ H, ∀ b ∈ H, (a, b) ∈ V :=
    fun y => exists_nbhd_square_subset hU hind V hV y
  choose H hHnb hHV using hsmall
  have hev' : ∀ y : Y, ∃ (G : Set X) (H' : Set Y), IsNbhd x G ∧ IsNbhd y H' ∧
      ∀ f ∈ F, f x ∈ H' → ∀ x' ∈ G, f x' ∈ H y :=
    fun y => hev x y (H y) (hHnb y)
  choose G H' hG hH' hGH using hev'
  -- The closure of `{f x : f ∈ F}` is compact, so finitely many `H' y` cover it.
  have hcov : ∀ y ∈ closure ((fun f : X → Y => f x) '' F), H' y ∈ 𝓝 y := fun y _ =>
    (hH' y).1.mem_nhds (hH' y).2
  obtain ⟨t, -, hsub⟩ := (hcompact x).elim_nhds_subcover H' (fun y hy => hcov y hy)
  refine ⟨⋂ y ∈ t, G y, ⟨isOpen_biInter_finset fun y _ => (hG y).1,
    mem_iInter₂.2 fun y _ => (hG y).2⟩, ?_⟩
  intro f hf x' hx'
  have hfx : f x ∈ closure ((fun f : X → Y => f x) '' F) :=
    subset_closure (mem_image_of_mem _ hf)
  obtain ⟨y, hyt, hfy⟩ := mem_iUnion₂.1 (hsub hfx)
  have h1 : f x' ∈ H y := hGH y f hf hfy x' (mem_iInter₂.1 hx' y hyt)
  have h2 : f x ∈ H y := hGH y f hf hfy x (hG y).2
  exact hHV y _ h2 _ h1

end Engelking

end I8_2_9

section I8_2_8

open Set Topology
namespace Engelking

universe u v

/-- Engelking 8.2.8. Let `X` be a topological space, `Y` a Tychonoff space and `𝒰` a uniformity on `Y`
(inducing the topology of `Y`). Every family `F` of continuous maps `X → Y` that is equicontinuous with
respect to `𝒰` is evenly continuous. -/
theorem isEvenlyContinuousFamily_of_isEquicontinuousWrt {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y)
    (U : Set (Set (Y × Y))) (hU : IsUniformityOnSpace Y U)
    (F : Set C(X, Y)) (hF : IsEquicontinuousWrt U ((fun f : C(X, Y) => (f : X → Y)) '' F)) :
    IsEvenlyContinuousFamily ((fun f : C(X, Y) => (f : X → Y)) '' F) := by
  -- the Tychonoff hypothesis is not needed for this argument
  have _hTych : IsTychonoff Y := hY
  obtain ⟨hUn, hind⟩ := hU
  intro x y H hH
  -- an entourage `V₀` with `B(y, V₀) ⊆ H`, then `W` with `W + W ⊆ V₀`
  obtain ⟨V₀, hV₀, hball⟩ := (hind H).1 hH.1 y hH.2
  obtain ⟨W, hW, hWW⟩ := hUn.comp V₀ hV₀
  obtain ⟨G, hG, hGW⟩ := hF x W hW
  -- the neighbourhood `H'` of `y`: points `z` whose ball for some entourage lies in `B(y, W)`
  let H' : Set Y := {z | ∃ W' ∈ U, ballOf z W' ⊆ ballOf y W}
  have hH'open : IsOpen H' := by
    refine (hind H').2 ?_
    rintro z ⟨W', hW', hsub⟩
    obtain ⟨W'', hW'', hWW''⟩ := hUn.comp W' hW'
    refine ⟨W'', hW'', fun z' hz' => ⟨W'', hW'', fun t ht => ?_⟩⟩
    apply hsub
    exact hWW'' ⟨z', hz', ht⟩
  refine ⟨G, H', hG, ⟨hH'open, ⟨W, hW, subset_rfl⟩⟩, ?_⟩
  intro f hf hfH x' hx'
  obtain ⟨W', hW', hsub⟩ := hfH
  -- `f x` lies in `B(y, W)`, and `f x'` is within `W` of `f x`
  have h1 : (y, f x) ∈ W := by
    have hdiag : (f x, f x) ∈ W' :=
      (hUn.diag W' hW').1 (show (f x, f x) ∈ (SetRel.id : Set (Y × Y)) from rfl)
    exact hsub hdiag
  have h2 : (f x, f x') ∈ W := hGW f hf x' hx'
  exact hball (hWW ⟨f x, h1, h2⟩)

end Engelking

end I8_2_8
