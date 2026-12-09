/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# TBE-OP-4669: A meager `T₁` paratopological group need not be shift-meager

We disprove `RecentProgress3Part2.BanakhMeagerT1ParatopGroupIsShiftMeager`
(Banakh–Guran–Ravsky–Tkachenko, Problem 5.2, in *Recent Progress in General Topology III*,
Tkachenko, Sec. 4.3, p. 847): there exists a meager `T₁` abelian paratopological group `G` that is
not left meager (hence not shift-meager).

## Counterexample

Let `H := ℕ → ℤ` under pointwise addition, with the positive cone
`P := {h : ℕ → ℤ | ∃ N, ∀ k ≥ N, 0 < h k}`. Let `G` be the direct sum `ℕ →₀ H` (written
multiplicatively). For each finite `F ⊆ ℕ` and `a : ℕ → H` with `a n ∈ P` for all `n ∈ F`, define
the submonoid
`U(F, a) := {g ∈ G | ∀ n ∈ F, g n = 0 ∨ g n - a n ∈ P}`.
These sets form a filter base of submonoids generating a `T₁` abelian paratopological group
topology on `G`.

1. **Hyperconnectedness:** Every two nonempty open sets intersect, so a closed set with nonempty
   complement has empty interior (hence is nowhere dense).
2. **Meagerness:** For `e ≡ 1 ∈ P` and `x_n := single n e`, the complements `K_n` of the nonempty
   open sets `x_n · U({n}, const e)` are closed nowhere dense sets covering `G` (by finite support).
3. **Not shift-meager:** Any nowhere dense `A` misses some `x₀ · U(F, a)`. For any countable
   `C ⊆ G`, diagonalizing on each coordinate `n ∈ F` produces `z ∈ G` supported on `F` such that
   `z · c⁻¹ ∈ x₀ · U(F, a)` for every `c ∈ C`, so `z ∉ A · C`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4669

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress3Part2
open Set Topology

/-- The underlying abelian group `ℕ →₀ (ℕ → ℤ)`, wrapped multiplicatively so it carries a custom
paratopological group topology without typeclass conflicts. -/
@[ext]
structure CounterGroup where
  /-- The finitely supported coordinate family in `ℕ →₀ (ℕ → ℤ)`. -/
  toFinsupp : ℕ →₀ (ℕ → ℤ)

instance : CommGroup CounterGroup where
  one := ⟨0⟩
  mul x y := ⟨x.toFinsupp + y.toFinsupp⟩
  inv x := ⟨-x.toFinsupp⟩
  mul_assoc x y z := CounterGroup.ext (add_assoc _ _ _)
  one_mul x := CounterGroup.ext (zero_add _)
  mul_one x := CounterGroup.ext (add_zero _)
  inv_mul_cancel x := CounterGroup.ext (neg_add_cancel _)
  mul_comm x y := CounterGroup.ext (add_comm _ _)

@[simp]
private lemma toFinsupp_one : (1 : CounterGroup).toFinsupp = 0 := rfl

@[simp]
private lemma toFinsupp_mul (x y : CounterGroup) :
    (x * y).toFinsupp = x.toFinsupp + y.toFinsupp := rfl

@[simp]
private lemma toFinsupp_inv (x : CounterGroup) :
    x⁻¹.toFinsupp = -x.toFinsupp := rfl

/-- The eventually-positive cone in `ℕ → ℤ`. -/
def PosCone (h : ℕ → ℤ) : Prop :=
  ∃ N : ℕ, ∀ k ≥ N, 0 < h k

private lemma posCone_add {h₁ h₂ : ℕ → ℤ} (h1 : PosCone h₁) (h2 : PosCone h₂) :
    PosCone (h₁ + h₂) := by
  rcases h1 with ⟨N₁, hN₁⟩
  rcases h2 with ⟨N₂, hN₂⟩
  exact ⟨max N₁ N₂, fun k hk => add_pos (hN₁ k (le_of_max_le_left hk))
    (hN₂ k (le_of_max_le_right hk))⟩

private lemma posCone_const_one : PosCone (fun _ : ℕ => (1 : ℤ)) :=
  ⟨0, fun _ _ => Int.zero_lt_one⟩

private lemma exists_posCone_dominating_countable (S : Set (ℕ → ℤ)) (hS : S.Countable) :
    ∃ b : ℕ → ℤ, PosCone b ∧ ∀ s ∈ S, PosCone (b - s) := by
  by_cases hne : S.Nonempty
  · obtain ⟨f, hf⟩ := hS.exists_eq_range hne
    let b : ℕ → ℤ := fun k =>
      1 + max 0 ((Finset.range (k + 1)).sup' ⟨0, by simp⟩ (fun m => f m k))
    refine ⟨b, ⟨0, fun k _ => ?_⟩, fun s hs => ?_⟩
    · dsimp only [b]
      have h0 : (0 : ℤ) ≤ max 0 ((Finset.range (k + 1)).sup' ⟨0, by simp⟩ (fun m => f m k)) :=
        le_max_left _ _
      omega
    · rw [hf] at hs
      rcases hs with ⟨m, rfl⟩
      refine ⟨m, fun k hk => ?_⟩
      change 0 < b k - f m k
      have hm : m ∈ Finset.range (k + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hk)
      have hle : f m k ≤ (Finset.range (k + 1)).sup' ⟨0, by simp⟩ (fun i => f i k) :=
        Finset.le_sup' (fun i => f i k) hm
      have hmax : f m k ≤ max 0 ((Finset.range (k + 1)).sup' ⟨0, by simp⟩ (fun i => f i k)) :=
        le_trans hle (le_max_right _ _)
      dsimp only [b]
      omega
  · rw [not_nonempty_iff_eq_empty] at hne
    subst hne
    exact ⟨fun _ => 1, posCone_const_one, fun _ hs => hs.elim⟩

private lemma exists_posCone_not_dominated (h : ℕ → ℤ) :
    ∃ a : ℕ → ℤ, PosCone a ∧ ¬ PosCone (h - a) := by
  refine ⟨fun k => max (h k) 0 + 1, ⟨0, fun k _ => ?_⟩, ?_⟩
  · dsimp only
    have : (0 : ℤ) ≤ max (h k) 0 := le_max_right _ _
    omega
  · rintro ⟨N, hN⟩
    have hlt := hN N le_rfl
    change 0 < h N - (max (h N) 0 + 1) at hlt
    have : h N ≤ max (h N) 0 := le_max_left _ _
    omega

/-- Basic submonoid neighborhood of `1` indexed by a finite set `F ⊆ ℕ` and thresholds `a`. -/
def basicNhd (F : Finset ℕ) (a : ℕ → ℕ → ℤ) : Set CounterGroup :=
  {g | ∀ n ∈ F, g.toFinsupp n = 0 ∨ PosCone (g.toFinsupp n - a n)}

private lemma one_mem_basicNhd (F : Finset ℕ) (a : ℕ → ℕ → ℤ) :
    (1 : CounterGroup) ∈ basicNhd F a := by
  intro n _
  left
  simp

private lemma mul_mem_basicNhd {F : Finset ℕ} {a : ℕ → ℕ → ℤ}
    (ha : ∀ n ∈ F, PosCone (a n)) {g₁ g₂ : CounterGroup}
    (hg₁ : g₁ ∈ basicNhd F a) (hg₂ : g₂ ∈ basicNhd F a) :
    g₁ * g₂ ∈ basicNhd F a := by
  intro n hn
  rcases hg₁ n hn with h1 | h1 <;> rcases hg₂ n hn with h2 | h2
  · left; simp [h1, h2]
  · right; simpa [h1] using h2
  · right; simpa [h2] using h1
  · right
    have hsum := posCone_add (posCone_add h1 h2) (ha n hn)
    convert hsum using 1
    ext k
    simp only [toFinsupp_mul, Finsupp.coe_add, Pi.add_apply, Pi.sub_apply]
    ring

private lemma exists_basicNhd_inter (F₁ F₂ : Finset ℕ) (a₁ a₂ : ℕ → ℕ → ℤ) :
    ∃ a : ℕ → ℕ → ℤ, (∀ n ∈ F₁ ∪ F₂, PosCone (a n)) ∧
      basicNhd (F₁ ∪ F₂) a ⊆ basicNhd F₁ a₁ ∩ basicNhd F₂ a₂ := by
  classical
  let a : ℕ → ℕ → ℤ := fun n k => 1 + max 0 (max (a₁ n k) (a₂ n k))
  have ha : ∀ n, PosCone (a n) := fun n =>
    ⟨0, fun k _ => by
      dsimp only [a]
      have : (0 : ℤ) ≤ max 0 (max (a₁ n k) (a₂ n k)) := le_max_left _ _
      omega⟩
  have hd₁ : ∀ n, PosCone (a n - a₁ n) := fun n =>
    ⟨0, fun k _ => by
      change 0 < a n k - a₁ n k
      dsimp only [a]
      have h1 : a₁ n k ≤ max (a₁ n k) (a₂ n k) := le_max_left _ _
      have h2 : max (a₁ n k) (a₂ n k) ≤ max 0 (max (a₁ n k) (a₂ n k)) := le_max_right _ _
      omega⟩
  have hd₂ : ∀ n, PosCone (a n - a₂ n) := fun n =>
    ⟨0, fun k _ => by
      change 0 < a n k - a₂ n k
      dsimp only [a]
      have h1 : a₂ n k ≤ max (a₁ n k) (a₂ n k) := le_max_right _ _
      have h2 : max (a₁ n k) (a₂ n k) ≤ max 0 (max (a₁ n k) (a₂ n k)) := le_max_right _ _
      omega⟩
  refine ⟨a, fun n _ => ha n, fun g hg => ⟨fun n hn => ?_, fun n hn => ?_⟩⟩
  · rcases hg n (Finset.mem_union_left F₂ hn) with h0 | hpos
    · exact Or.inl h0
    · right
      have hsum := posCone_add hpos (hd₁ n)
      convert hsum using 1; ext k; simp only [Pi.add_apply, Pi.sub_apply]; ring
  · rcases hg n (Finset.mem_union_right F₁ hn) with h0 | hpos
    · exact Or.inl h0
    · right
      have hsum := posCone_add hpos (hd₂ n)
      convert hsum using 1; ext k; simp only [Pi.add_apply, Pi.sub_apply]; ring

/-- The `T₁` hyperconnected paratopological group topology on `CounterGroup`. -/
instance : TopologicalSpace CounterGroup where
  IsOpen W := ∀ x ∈ W, ∃ (F : Finset ℕ) (a : ℕ → ℕ → ℤ),
    (∀ n ∈ F, PosCone (a n)) ∧ ∀ u ∈ basicNhd F a, x * u ∈ W
  isOpen_univ _ _ :=
    ⟨∅, fun _ _ => 1, fun _ h => (Finset.notMem_empty _ h).elim, fun _ _ => trivial⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    classical
    obtain ⟨F₁, a₁, _, hsub₁⟩ := h₁ x hx.1
    obtain ⟨F₂, a₂, _, hsub₂⟩ := h₂ x hx.2
    obtain ⟨a, ha, hsub⟩ := exists_basicNhd_inter F₁ F₂ a₁ a₂
    exact ⟨F₁ ∪ F₂, a, ha, fun u hu => ⟨hsub₁ u (hsub hu).1, hsub₂ u (hsub hu).2⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    rcases hx with ⟨W, hW, hxW⟩
    obtain ⟨F, a, ha, hsub⟩ := h𝒮 W hW x hxW
    exact ⟨F, a, ha, fun u hu => ⟨W, hW, hsub u hu⟩⟩

private lemma isOpen_translate_basicNhd (x : CounterGroup) (F : Finset ℕ) (a : ℕ → ℕ → ℤ)
    (ha : ∀ n ∈ F, PosCone (a n)) :
    IsOpen {y : CounterGroup | x⁻¹ * y ∈ basicNhd F a} := by
  intro y hy
  refine ⟨F, a, ha, fun u hu => ?_⟩
  change x⁻¹ * (y * u) ∈ basicNhd F a
  rw [← mul_assoc]
  exact mul_mem_basicNhd ha hy hu

private lemma isParatopologicalGroup_counterGroup : IsParatopologicalGroup CounterGroup := by
  rw [IsParatopologicalGroup, continuous_def]
  intro W hW
  rw [isOpen_prod_iff]
  rintro x y hxy
  obtain ⟨F, a, ha, hsub⟩ := hW (x * y) hxy
  refine ⟨{g | x⁻¹ * g ∈ basicNhd F a}, {g | y⁻¹ * g ∈ basicNhd F a},
    isOpen_translate_basicNhd x F a ha, isOpen_translate_basicNhd y F a ha,
    by simpa using one_mem_basicNhd F a, by simpa using one_mem_basicNhd F a, ?_⟩
  rintro ⟨g₁, g₂⟩ ⟨hg₁, hg₂⟩
  change g₁ * g₂ ∈ W
  have heq : g₁ * g₂ = (x * y) * ((x⁻¹ * g₁) * (y⁻¹ * g₂)) := by
    rw [mul_mul_mul_comm, mul_inv_cancel_left, mul_inv_cancel_left]
  rw [heq]
  exact hsub _ (mul_mem_basicNhd ha hg₁ hg₂)

private lemma t1Space_counterGroup : T1Space CounterGroup := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  have hne : x⁻¹ * y ≠ 1 := by
    intro h
    apply hxy
    have := congrArg (x * ·) h
    simpa using this.symm
  have hneF : (x⁻¹ * y).toFinsupp ≠ 0 := fun h => hne (CounterGroup.ext h)
  have hex : ∃ n₀ : ℕ, (x⁻¹ * y).toFinsupp n₀ ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hneF (Finsupp.ext hall)
  obtain ⟨n₀, hn₀⟩ := hex
  obtain ⟨a₀, ha₀, hnot⟩ := exists_posCone_not_dominated ((x⁻¹ * y).toFinsupp n₀)
  refine ⟨{g | x⁻¹ * g ∈ basicNhd {n₀} (fun _ => a₀)},
    isOpen_translate_basicNhd x {n₀} (fun _ => a₀) (fun _ _ => ha₀),
    by simpa using one_mem_basicNhd {n₀} (fun _ => a₀), ?_⟩
  intro hy
  rcases hy n₀ (Finset.mem_singleton_self n₀) with h0 | hpos
  · exact hn₀ h0
  · exact hnot hpos

/-- Every two nonempty open sets in `CounterGroup` intersect (hyperconnectedness). -/
private lemma open_inter_nonempty {W₁ W₂ : Set CounterGroup}
    (h₁ : IsOpen W₁) (h₂ : IsOpen W₂) (hne₁ : W₁.Nonempty) (hne₂ : W₂.Nonempty) :
    (W₁ ∩ W₂).Nonempty := by
  classical
  rcases hne₁ with ⟨x₁, hx₁⟩
  rcases hne₂ with ⟨x₂, hx₂⟩
  obtain ⟨F₁, a₁, _, hsub₁⟩ := h₁ x₁ hx₁
  obtain ⟨F₂, a₂, _, hsub₂⟩ := h₂ x₂ hx₂
  let F := F₁ ∪ F₂
  let f : ℕ → ℕ → ℤ := fun n =>
    if n ∈ F then fun k =>
      1 + max (x₁.toFinsupp n k + a₁ n k) (x₂.toFinsupp n k + a₂ n k)
    else 0
  let z : CounterGroup := ⟨Finsupp.onFinset F f (fun n hn => by
    by_contra hnF; exact hn (by simp [f, hnF]))⟩
  have hz_eval : ∀ n ∈ F, z.toFinsupp n = fun k =>
      1 + max (x₁.toFinsupp n k + a₁ n k) (x₂.toFinsupp n k + a₂ n k) := fun n hn => by
    change f n = _
    simp [f, hn]
  have hz₁ : x₁⁻¹ * z ∈ basicNhd F₁ a₁ := fun n hn => by
    right
    refine ⟨0, fun k _ => ?_⟩
    change 0 < (-x₁.toFinsupp n k + z.toFinsupp n k) - a₁ n k
    rw [hz_eval n (Finset.mem_union_left F₂ hn)]
    dsimp only
    have : x₁.toFinsupp n k + a₁ n k ≤
        max (x₁.toFinsupp n k + a₁ n k) (x₂.toFinsupp n k + a₂ n k) := le_max_left _ _
    omega
  have hz₂ : x₂⁻¹ * z ∈ basicNhd F₂ a₂ := fun n hn => by
    right
    refine ⟨0, fun k _ => ?_⟩
    change 0 < (-x₂.toFinsupp n k + z.toFinsupp n k) - a₂ n k
    rw [hz_eval n (Finset.mem_union_right F₁ hn)]
    dsimp only
    have : x₂.toFinsupp n k + a₂ n k ≤
        max (x₁.toFinsupp n k + a₁ n k) (x₂.toFinsupp n k + a₂ n k) := le_max_right _ _
    omega
  refine ⟨z, ?_, ?_⟩
  · simpa [mul_inv_cancel_left] using hsub₁ (x₁⁻¹ * z) hz₁
  · simpa [mul_inv_cancel_left] using hsub₂ (x₂⁻¹ * z) hz₂

private lemma isMeagre_univ_counterGroup : IsMeagre (univ : Set CounterGroup) := by
  let e : ℕ → ℤ := fun _ => 1
  let xn : ℕ → CounterGroup := fun n => ⟨Finsupp.single n e⟩
  let V : ℕ → Set CounterGroup := fun n => {g | (xn n)⁻¹ * g ∈ basicNhd {n} (fun _ => e)}
  have hVopen : ∀ n, IsOpen (V n) := fun n =>
    isOpen_translate_basicNhd (xn n) {n} (fun _ => e) (fun _ _ => posCone_const_one)
  have hVne : ∀ n, (V n).Nonempty := fun n =>
    ⟨xn n, by change (xn n)⁻¹ * xn n ∈ basicNhd {n} (fun _ => e); simp [one_mem_basicNhd]⟩
  have hKnd : ∀ n, IsNowhereDense (V n)ᶜ := fun n => by
    rw [IsNowhereDense, (hVopen n).isClosed_compl.closure_eq]
    by_contra hne
    have hne' : (interior (V n)ᶜ).Nonempty := Set.ne_empty_iff_nonempty.mp hne
    obtain ⟨y, hy1, hy2⟩ := open_inter_nonempty isOpen_interior (hVopen n) hne' (hVne n)
    exact interior_subset hy1 hy2
  have hcov : (univ : Set CounterGroup) = ⋃ n : ℕ, (V n)ᶜ := by
    ext z
    simp only [mem_univ, mem_iUnion, mem_compl_iff, true_iff]
    obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset z.toFinsupp.support
    refine ⟨n, fun hz => ?_⟩
    have hzn : z.toFinsupp n = 0 := Finsupp.notMem_support_iff.mp hn
    rcases hz n (Finset.mem_singleton_self n) with h0 | ⟨N, hN⟩
    · have h0' := congrFun h0 0
      simp only [toFinsupp_mul, toFinsupp_inv, Finsupp.coe_add, Finsupp.coe_neg,
        Pi.add_apply, Pi.neg_apply, hzn, xn, Finsupp.single_eq_same, e, Pi.zero_apply] at h0'
      omega
    · have hN' := hN N le_rfl
      change 0 < (-((xn n).toFinsupp n N) + z.toFinsupp n N) - e N at hN'
      simp only [hzn, xn, Finsupp.single_eq_same, e, Pi.zero_apply] at hN'
      omega
  rw [hcov]
  change (⋃ n : ℕ, (V n)ᶜ)ᶜ ∈ residual CounterGroup
  rw [compl_iUnion]
  exact countable_iInter_mem.mpr (fun n => by
    have hm : IsMeagre (V n)ᶜ := (hKnd n).isMeagre
    exact hm)

private lemma not_leftMeager_counterGroup :
    ¬ ∃ (A C : Set CounterGroup), IsNowhereDense A ∧ C.Countable ∧
      ∀ g : CounterGroup, ∃ a ∈ A, ∃ c ∈ C, g = a * c := by
  classical
  rintro ⟨A, C, hAnd, hC, hcov⟩
  have hcompl_ne : (closure A)ᶜ.Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hempty
    rw [IsNowhereDense, hempty, interior_univ] at hAnd
    exact (Set.univ_nonempty (α := CounterGroup)).ne_empty hAnd
  obtain ⟨x₀, hx₀⟩ := hcompl_ne
  have hopen : IsOpen (closure A)ᶜ := isClosed_closure.isOpen_compl
  obtain ⟨F, a, _, hsub⟩ := hopen x₀ hx₀
  have hchoose : ∀ n : ℕ, ∃ b : ℕ → ℤ, PosCone b ∧
      ∀ c ∈ C, PosCone (b - (x₀.toFinsupp n + c.toFinsupp n + a n)) := by
    intro n
    let S : Set (ℕ → ℤ) := (fun c : CounterGroup => x₀.toFinsupp n + c.toFinsupp n + a n) '' C
    obtain ⟨b, hb, hdom⟩ := exists_posCone_dominating_countable S (hC.image _)
    exact ⟨b, hb, fun c hc => hdom _ ⟨c, hc, rfl⟩⟩
  choose b _ hdom using hchoose
  let f : ℕ → ℕ → ℤ := fun n => if n ∈ F then b n else 0
  let z : CounterGroup := ⟨Finsupp.onFinset F f (fun n hn => by
    by_contra hnF; exact hn (by simp [f, hnF]))⟩
  obtain ⟨gA, hgA, c, hc, hzeq⟩ := hcov z
  have hu : x₀⁻¹ * gA ∈ basicNhd F a := by
    intro n hn
    right
    have hzn : z.toFinsupp n = b n := by change f n = b n; simp [f, hn]
    have hgA_eq : gA = z * c⁻¹ := by rw [hzeq]; group
    have hdom' := hdom n c hc
    convert hdom' using 1
    ext k
    rw [hgA_eq]
    simp only [toFinsupp_mul, toFinsupp_inv, Finsupp.coe_add, Finsupp.coe_neg,
      Pi.add_apply, Pi.neg_apply, Pi.sub_apply, hzn]
    ring
  have hnotcl : x₀ * (x₀⁻¹ * gA) ∈ (closure A)ᶜ := hsub (x₀⁻¹ * gA) hu
  rw [mul_inv_cancel_left] at hnotcl
  exact hnotcl (subset_closure hgA)

/-- Disproof of `RecentProgress3Part2.BanakhMeagerT1ParatopGroupIsShiftMeager` (TBE-OP-4669). -/
theorem disproved : ¬ BanakhMeagerT1ParatopGroupIsShiftMeager := by
  intro h
  obtain ⟨A, C, hAnd, hC, hleft, _⟩ :=
    h CounterGroup isParatopologicalGroup_counterGroup t1Space_counterGroup
      isMeagre_univ_counterGroup
  exact not_leftMeager_counterGroup ⟨A, C, hAnd, hC, hleft⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4669
