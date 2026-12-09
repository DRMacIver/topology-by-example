/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# TBE-OP-4550: Perfect preimage with `G_δ`-diagonal need not preserve uniform base at non-isolated

We disprove `QagtPartQ1.LinLinPerfectPreimageGDeltaDiagonalUniformBase`
(F. Lin & S. Lin, QAGT 28(2), Question 3.14, p. 10): there exist regular `T₁` spaces `X` and `Y`
and a perfect map `f : X → Y` such that `X` has a `G_δ`-diagonal and `Y` has a uniform base at
non-isolated points, yet `X` does not have a uniform base at non-isolated points.

## Counterexample

Let `Y := CantorTreePsi` be the Cantor-tree `Ψ`-space with underlying set `2^{<ω} ⊔ 2^ω`, where
each finite binary string `s : List Bool` is isolated and each infinite branch `α : ℕ → Bool` has
clopen basic neighborhoods `N(α, k) = {branch α} ∪ {node (α|_m) | m ≥ k}`. Let
`X := Y × [0, 1]` and `f := Prod.fst : X → Y`.

1. `Y` has a clopen basis and is `T₂`, so `X = Y × [0, 1]` is regular and `T₁`.
2. `f = Prod.fst` is a perfect map because `[0, 1]` is nonempty and compact.
3. Both `Y` and `[0, 1]` have `G_δ`-diagonals, hence so does `X`.
4. `Y` has a uniform base at non-isolated points: at every non-isolated point `branch α`, the only
   members of the standard basis containing it are `N(α, k)` (`k : ℕ`), and all `k ≥ k₀` lie inside
   any given open neighborhood containing `N(α, k₀)`.
5. `X` fails to have a uniform base at non-isolated points: given any topological basis `B` of `X`,
   picking `B_α ∈ B` with `(branch α, 0) ∈ B_α ⊆ N(α, 0) × [0, 1]` yields pairwise distinct sets
   `B_α` (`α ∈ 2^ω`), each containing `(node (α|_{k_α}), 0)` for some `k_α : ℕ`. By pigeonhole on
   uncountable `2^ω` into countable `2^{<ω}`, infinitely many `B_α` contain the same non-isolated
   point `(node s₀, 0)` without lying inside its open neighborhood `{node s₀} × [0, 1]`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4550

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1
open Set Filter Topology

/-- Points of the Cantor-tree `Ψ`-space: either a finite binary string or an infinite branch. -/
inductive CantorTreePsi : Type
  /-- An isolated node corresponding to a finite binary string. -/
  | node (s : List Bool)
  /-- A non-isolated limit point corresponding to an infinite binary sequence. -/
  | branch (α : ℕ → Bool)

/-- The length-`m` prefix of `α : ℕ → Bool` as a `List Bool`. -/
def prefixList (α : ℕ → Bool) (m : ℕ) : List Bool :=
  List.ofFn fun i : Fin m ↦ α i.val

lemma length_prefixList (α : ℕ → Bool) (m : ℕ) : (prefixList α m).length = m :=
  List.length_ofFn

lemma prefixList_eq_imp {α β : ℕ → Bool} {m k : ℕ} (h : prefixList α m = prefixList β m)
    (hk : k < m) : α k = β k := by
  have hget := congrArg (fun l : List Bool ↦ l[k]?) h
  simp only [prefixList, List.getElem?_ofFn, hk, ↓reduceDIte, Option.some.injEq] at hget
  exact hget

/-- Basic neighborhood `N(α, k)` of `branch α` in `CantorTreePsi`. -/
def branchNbhd (α : ℕ → Bool) (k : ℕ) : Set CantorTreePsi :=
  {x | x = .branch α ∨ ∃ m ≥ k, x = .node (prefixList α m)}

lemma branch_mem_branchNbhd (α : ℕ → Bool) (k : ℕ) :
    CantorTreePsi.branch α ∈ branchNbhd α k :=
  Or.inl rfl

lemma branchNbhd_mono {α : ℕ → Bool} {k₁ k₂ : ℕ} (h : k₁ ≤ k₂) :
    branchNbhd α k₂ ⊆ branchNbhd α k₁ := by
  rintro x (rfl | ⟨m, hm, rfl⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨m, le_trans h hm, rfl⟩

lemma branchNbhd_disjoint_of_ne {α β : ℕ → Bool} (hne : α ≠ β) :
    ∃ m : ℕ, Disjoint (branchNbhd α m) (branchNbhd β m) := by
  have hex : ∃ n : ℕ, α n ≠ β n := by
    by_contra hall
    push Not at hall
    exact hne (funext hall)
  obtain ⟨n, hn⟩ := hex
  refine ⟨n + 1, Set.disjoint_left.mpr ?_⟩
  rintro x (rfl | ⟨m₁, hm₁, rfl⟩) (h₂ | ⟨m₂, hm₂, h₂⟩)
  · exact hne (CantorTreePsi.branch.inj h₂)
  · cases h₂
  · cases h₂
  · have hlist : prefixList α m₁ = prefixList β m₂ := CantorTreePsi.node.inj h₂
    have hlen : m₁ = m₂ := by
      have := congrArg List.length hlist
      simpa [length_prefixList] using this
    subst hlen
    exact hn (prefixList_eq_imp hlist (Nat.lt_of_succ_le hm₁))

instance : TopologicalSpace CantorTreePsi where
  IsOpen U := ∀ α : ℕ → Bool, CantorTreePsi.branch α ∈ U → ∃ k : ℕ, branchNbhd α k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV α hα := by
    obtain ⟨k₁, hk₁⟩ := hU α hα.1
    obtain ⟨k₂, hk₂⟩ := hV α hα.2
    exact ⟨max k₁ k₂, subset_inter ((branchNbhd_mono (le_max_left k₁ k₂)).trans hk₁)
      ((branchNbhd_mono (le_max_right k₁ k₂)).trans hk₂)⟩
  isOpen_sUnion S hS α hα := by
    obtain ⟨U, hUS, hαU⟩ := mem_sUnion.mp hα
    obtain ⟨k, hk⟩ := hS U hUS α hαU
    exact ⟨k, hk.trans (subset_sUnion_of_mem hUS)⟩

lemma isOpen_singleton_node (s : List Bool) : IsOpen ({CantorTreePsi.node s} : Set CantorTreePsi) :=
  fun _ h ↦ by cases h

lemma isClosed_singleton_node (s : List Bool) :
    IsClosed ({CantorTreePsi.node s} : Set CantorTreePsi) := by
  rw [← isOpen_compl_iff]
  intro α _
  refine ⟨s.length + 1, ?_⟩
  rintro x (rfl | ⟨m, hm, rfl⟩) hmem
  · cases hmem
  · have hlist : prefixList α m = s := CantorTreePsi.node.inj hmem
    have hlen : m = s.length := by
      have := congrArg List.length hlist
      simpa [length_prefixList] using this
    omega

lemma isOpen_branchNbhd (α : ℕ → Bool) (k : ℕ) : IsOpen (branchNbhd α k) := by
  intro β hβ
  rcases hβ with h | ⟨_, _, h⟩
  · cases h
    exact ⟨k, subset_rfl⟩
  · cases h

lemma isClosed_branchNbhd (α : ℕ → Bool) (k : ℕ) : IsClosed (branchNbhd α k) := by
  rw [← isOpen_compl_iff]
  intro β hβ
  have hne : α ≠ β := by
    intro heq
    subst heq
    exact hβ (branch_mem_branchNbhd α k)
  obtain ⟨m, hdisj⟩ := branchNbhd_disjoint_of_ne hne
  refine ⟨max k m, ?_⟩
  intro x hx hxα
  have hxm : x ∈ branchNbhd β m := branchNbhd_mono (le_max_right k m) hx
  rcases hxα with rfl | ⟨r, hr, rfl⟩
  · exact Set.disjoint_left.mp hdisj (branch_mem_branchNbhd α m) hxm
  · rcases hxm with h | ⟨r', hr', h⟩
    · cases h
    · have hlist : prefixList α r = prefixList β r' := CantorTreePsi.node.inj h
      have hlen : r = r' := by
        have := congrArg List.length hlist
        simpa [length_prefixList] using this
      subst hlen
      exact Set.disjoint_left.mp hdisj (Or.inr ⟨r, hr', rfl⟩) (Or.inr ⟨r, hr', hlist.symm ▸ rfl⟩)

lemma isClosed_singleton_branch (α : ℕ → Bool) :
    IsClosed ({CantorTreePsi.branch α} : Set CantorTreePsi) := by
  rw [← isOpen_compl_iff]
  intro β hβ
  refine ⟨0, ?_⟩
  rintro x (rfl | ⟨m, _, rfl⟩) hmem
  · exact hβ hmem
  · cases hmem

instance : T1Space CantorTreePsi where
  t1 x := by
    cases x with
    | node s => exact isClosed_singleton_node s
    | branch α => exact isClosed_singleton_branch α

instance : RegularSpace CantorTreePsi := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  cases x with
  | node s₀ =>
    exact ⟨{CantorTreePsi.node s₀}, (isOpen_singleton_node s₀).mem_nhds rfl,
      isClosed_singleton_node s₀, (singleton_subset_iff.mpr hxU).trans hUs⟩
  | branch α =>
    obtain ⟨k, hk⟩ := hUo α hxU
    exact ⟨branchNbhd α k, (isOpen_branchNbhd α k).mem_nhds (branch_mem_branchNbhd α k),
      isClosed_branchNbhd α k, hk.trans hUs⟩

/-- The canonical clopen basis of `CantorTreePsi`. -/
def psiBasis : Set (Set CantorTreePsi) :=
  {V | (∃ s : List Bool, V = {CantorTreePsi.node s}) ∨
    (∃ (α : ℕ → Bool) (k : ℕ), V = branchNbhd α k)}

lemma isTopologicalBasis_psiBasis : TopologicalSpace.IsTopologicalBasis psiBasis := by
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro V (⟨s, rfl⟩ | ⟨α, k, rfl⟩)
    · exact isOpen_singleton_node s
    · exact isOpen_branchNbhd α k
  · intro x U hxU hUo
    cases x with
    | node s =>
      exact ⟨{CantorTreePsi.node s}, Or.inl ⟨s, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩
    | branch α =>
      obtain ⟨k, hk⟩ := hUo α hxU
      exact ⟨branchNbhd α k, Or.inr ⟨α, k, rfl⟩, branch_mem_branchNbhd α k, hk⟩

/-- `CantorTreePsi` has a uniform base at non-isolated points. -/
lemma hasUniformBaseAtNonIsolated_psi : HasUniformBaseAtNonIsolated CantorTreePsi := by
  refine ⟨psiBasis, isTopologicalBasis_psiBasis, ?_⟩
  intro x hnotIso U hUo hxU
  cases x with
  | node s =>
    exact absurd (isOpen_singleton_node s) hnotIso
  | branch α =>
    obtain ⟨k₀, hk₀⟩ := hUo α hxU
    have hsub : {V ∈ psiBasis | CantorTreePsi.branch α ∈ V ∧ ¬ V ⊆ U} ⊆
        (fun k : Fin k₀ ↦ branchNbhd α k.val) '' univ := by
      rintro V ⟨hVB, hαV, hnotSub⟩
      rcases hVB with ⟨s, rfl⟩ | ⟨β, k, rfl⟩
      · cases hαV
      · rcases hαV with h | ⟨_, _, h⟩
        · have hβα : β = α := (CantorTreePsi.branch.inj h).symm
          subst hβα
          have hlt : k < k₀ := by
            by_contra hge
            exact hnotSub ((branchNbhd_mono (Nat.le_of_not_lt hge)).trans hk₀)
          exact ⟨⟨k, hlt⟩, trivial, rfl⟩
        · cases h
    exact ((finite_univ.image _).subset hsub)

/-- The `k`-th open neighborhood of the diagonal of `CantorTreePsi`. -/
def psiDiagOpen (k : ℕ) : Set (CantorTreePsi × CantorTreePsi) :=
  (⋃ s : List Bool, ({CantorTreePsi.node s} : Set CantorTreePsi) ×ˢ {CantorTreePsi.node s}) ∪
    (⋃ α : ℕ → Bool, branchNbhd α k ×ˢ branchNbhd α k)

lemma isOpen_psiDiagOpen (k : ℕ) : IsOpen (psiDiagOpen k) :=
  (isOpen_iUnion fun s ↦ (isOpen_singleton_node s).prod (isOpen_singleton_node s)).union
    (isOpen_iUnion fun α ↦ (isOpen_branchNbhd α k).prod (isOpen_branchNbhd α k))

lemma iInter_psiDiagOpen :
    (⋂ k : ℕ, psiDiagOpen k) = {p : CantorTreePsi × CantorTreePsi | p.1 = p.2} := by
  ext ⟨x, y⟩
  simp only [mem_iInter, mem_ofPred_eq]
  constructor
  · intro hall
    cases x with
    | node s =>
      rcases hall (s.length + 1) with hnode | hbr
      · obtain ⟨t, ht⟩ := mem_iUnion.mp hnode
        have hs : s = t := CantorTreePsi.node.inj ht.1
        have hy : y = .node t := ht.2
        rw [hy, hs]
      · obtain ⟨α, hα⟩ := mem_iUnion.mp hbr
        rcases hα.1 with h | ⟨m, hm, h⟩
        · cases h
        · have hlen : s.length = m := by
            have := congrArg List.length (CantorTreePsi.node.inj h)
            simpa [length_prefixList] using this
          omega
    | branch α =>
      rcases hall 0 with hnode | hbr
      · obtain ⟨t, ht⟩ := mem_iUnion.mp hnode
        cases ht.1
      · obtain ⟨γ, hγ⟩ := mem_iUnion.mp hbr
        have hαγ : α = γ := by
          rcases hγ.1 with h | ⟨_, _, h⟩
          · exact CantorTreePsi.branch.inj h
          · cases h
        subst hαγ
        cases y with
        | branch β =>
          rcases hγ.2 with h | ⟨_, _, h⟩
          · exact congrArg CantorTreePsi.branch (CantorTreePsi.branch.inj h).symm
          · cases h
        | node t =>
          rcases hall (t.length + 1) with hn2 | hb2
          · obtain ⟨u, hu⟩ := mem_iUnion.mp hn2
            cases hu.1
          · obtain ⟨δ, hδ⟩ := mem_iUnion.mp hb2
            rcases hδ.2 with h | ⟨m, hm, h⟩
            · cases h
            · have hlen : t.length = m := by
                have := congrArg List.length (CantorTreePsi.node.inj h)
                simpa [length_prefixList] using this
              omega
  · rintro rfl k
    cases x with
    | node s => exact Or.inl (mem_iUnion.mpr ⟨s, rfl, rfl⟩)
    | branch α => exact Or.inr (mem_iUnion.mpr ⟨α, branch_mem_branchNbhd α k,
        branch_mem_branchNbhd α k⟩)

/-- The counterexample domain `X = CantorTreePsi × [0, 1]`. -/
abbrev CounterX : Type := CantorTreePsi × unitInterval

lemma hasGDeltaDiagonal_counterX : HasGDeltaDiagonal CounterX := by
  let U : ℕ → Set (CounterX × CounterX) := fun k ↦
    {p | (p.1.1, p.2.1) ∈ psiDiagOpen k ∧ dist p.1.2 p.2.2 < ((k + 1 : ℕ) : ℝ)⁻¹}
  have hUopen : ∀ k, IsOpen (U k) := fun k ↦
    ((isOpen_psiDiagOpen k).preimage
      ((continuous_fst.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))).inter
      (isOpen_lt (continuous_dist.comp
        ((continuous_snd.comp continuous_fst).prodMk (continuous_snd.comp continuous_snd)))
        continuous_const)
  have heq : (⋂ k : ℕ, U k) = {p : CounterX × CounterX | p.1 = p.2} := by
    ext ⟨⟨x₁, t₁⟩, ⟨x₂, t₂⟩⟩
    simp only [U, mem_iInter, mem_ofPred_eq, Prod.mk.injEq]
    constructor
    · intro h
      have hx : x₁ = x₂ := by
        have hmem : (x₁, x₂) ∈ ⋂ k : ℕ, psiDiagOpen k := mem_iInter.mpr fun k ↦ (h k).1
        rw [iInter_psiDiagOpen] at hmem
        exact hmem
      have ht : t₁ = t₂ := by
        apply eq_of_dist_eq_zero
        by_contra hne
        have hpos : 0 < dist t₁ t₂ := lt_of_le_of_ne dist_nonneg (Ne.symm hne)
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
        have hlt := (h k).2
        rw [one_div] at hk
        push_cast at hlt
        linarith
      exact ⟨hx, ht⟩
    · rintro ⟨rfl, rfl⟩ k
      refine ⟨?_, ?_⟩
      · have hmem : (x₁, x₁) ∈ ⋂ j : ℕ, psiDiagOpen j := by
          rw [iInter_psiDiagOpen]
          rfl
        exact mem_iInter.mp hmem k
      · simp only [dist_self, inv_pos, Nat.cast_pos]
        exact Nat.succ_pos k
  rw [HasGDeltaDiagonal, ← heq]
  exact IsGδ.iInter_of_isOpen hUopen

lemma isPerfectMap_fst : IsPerfectMap (Prod.fst : CounterX → CantorTreePsi) := by
  refine ⟨continuous_fst, isClosedMap_fst_of_compactSpace, fun y ↦ ⟨(y, 0), rfl⟩, fun y ↦ ?_⟩
  have hpre : (Prod.fst : CounterX → CantorTreePsi) ⁻¹' {y} =
      ({y} : Set CantorTreePsi) ×ˢ univ := by
    ext ⟨a, t⟩
    simp
  rw [hpre]
  exact isCompact_singleton.prod isCompact_univ

lemma not_isOpen_singleton_node_zero (s : List Bool) :
    ¬ IsOpen ({(CantorTreePsi.node s, (0 : unitInterval))} : Set CounterX) := by
  intro ho
  have hpre : IsOpen ((fun t : unitInterval ↦ (CantorTreePsi.node s, t)) ⁻¹'
      {(CantorTreePsi.node s, (0 : unitInterval))}) :=
    ho.preimage (continuous_const.prodMk continuous_id)
  have h0 : (0 : unitInterval) ∈ (fun t : unitInterval ↦ (CantorTreePsi.node s, t)) ⁻¹'
      {(CantorTreePsi.node s, (0 : unitInterval))} := rfl
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hpre 0 h0
  let δ : ℝ := min (ε / 2) 1
  have hδpos : 0 < δ := lt_min (half_pos hεpos) zero_lt_one
  have hδle : δ ≤ 1 := min_le_right _ _
  let t₁ : unitInterval := ⟨δ, le_of_lt hδpos, hδle⟩
  have ht₁mem : t₁ ∈ Metric.ball (0 : unitInterval) ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |δ - (0 : ℝ)| < ε
    rw [sub_zero, abs_of_pos hδpos]
    exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hεpos)
  have heq := hεsub ht₁mem
  have hval : (t₁ : ℝ) = 0 := congrArg (fun p : CounterX ↦ (p.2 : ℝ)) heq
  exact ne_of_gt hδpos hval

lemma not_countable_cantor : ¬ Countable (ℕ → Bool) := by
  intro h
  have _ : Nonempty (ℕ → Bool) := ⟨fun _ ↦ false⟩
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  have hgn : g n n = !(g n n) := congrFun hn n
  cases hval : g n n <;> simp [hval] at hgn

/-- `CantorTreePsi × [0, 1]` does not have a uniform base at non-isolated points. -/
lemma not_hasUniformBaseAtNonIsolated_counterX : ¬ HasUniformBaseAtNonIsolated CounterX := by
  rintro ⟨B, hB, hunif⟩
  have hchoose : ∀ α : ℕ → Bool, ∃ V ∈ B,
      (CantorTreePsi.branch α, (0 : unitInterval)) ∈ V ∧
      V ⊆ branchNbhd α 0 ×ˢ (univ : Set unitInterval) := by
    intro α
    exact hB.exists_subset_of_mem_open ⟨branch_mem_branchNbhd α 0, trivial⟩
      ((isOpen_branchNbhd α 0).prod isOpen_univ)
  choose V hVB hVmem hVsub using hchoose
  have hVinj : Function.Injective V := by
    intro α β heq
    have hmem : (CantorTreePsi.branch α, (0 : unitInterval)) ∈
        branchNbhd β 0 ×ˢ (univ : Set unitInterval) := hVsub β (heq ▸ hVmem α)
    rcases hmem.1 with h | ⟨_, _, h⟩
    · exact CantorTreePsi.branch.inj h
    · cases h
  have hchooseK : ∀ α : ℕ → Bool, ∃ k : ℕ,
      (CantorTreePsi.node (prefixList α k), (0 : unitInterval)) ∈ V α := by
    intro α
    have hVo : IsOpen (V α) := hB.isOpen (hVB α)
    have hpre : IsOpen ((fun y : CantorTreePsi ↦ (y, (0 : unitInterval))) ⁻¹' V α) :=
      hVo.preimage (continuous_id.prodMk continuous_const)
    obtain ⟨k, hk⟩ := hpre α (hVmem α)
    exact ⟨k, hk (Or.inr ⟨k, le_rfl, rfl⟩)⟩
  choose k hk using hchooseK
  let s : (ℕ → Bool) → List Bool := fun α ↦ prefixList α (k α)
  have hexInf : ∃ s₀ : List Bool, {α : ℕ → Bool | s α = s₀}.Infinite := by
    by_contra hall
    push Not at hall
    have hcov : (univ : Set (ℕ → Bool)) = ⋃ s₀ : List Bool, {α : ℕ → Bool | s α = s₀} := by
      ext α
      simp [s]
    have hcount : (univ : Set (ℕ → Bool)).Countable := by
      rw [hcov]
      exact countable_iUnion fun s₀ ↦ (hall s₀).countable
    exact not_countable_cantor (countable_univ_iff.mp hcount)
  obtain ⟨s₀, hs₀Inf⟩ := hexInf
  let x₀ : CounterX := (CantorTreePsi.node s₀, (0 : unitInterval))
  let U₀ : Set CounterX := ({CantorTreePsi.node s₀} : Set CantorTreePsi) ×ˢ univ
  have hU₀open : IsOpen U₀ := (isOpen_singleton_node s₀).prod isOpen_univ
  have hx₀U₀ : x₀ ∈ U₀ := ⟨rfl, trivial⟩
  have hfin := hunif x₀ (not_isOpen_singleton_node_zero s₀) U₀ hU₀open hx₀U₀
  have himgSub : V '' {α : ℕ → Bool | s α = s₀} ⊆ {W ∈ B | x₀ ∈ W ∧ ¬ W ⊆ U₀} := by
    rintro W ⟨α, hα, rfl⟩
    refine ⟨hVB α, ?_, ?_⟩
    · have hα' : prefixList α (k α) = s₀ := hα
      change (CantorTreePsi.node s₀, (0 : unitInterval)) ∈ V α
      rw [← hα']
      exact hk α
    · intro hsub
      have hmem := hsub (hVmem α)
      cases hmem.1
  exact (hs₀Inf.image hVinj.injOn) (hfin.subset himgSub)

/-- **TBE-OP-4550** is false: the projection `CantorTreePsi × [0, 1] → CantorTreePsi` is a perfect
map from a regular `T₁` space with a `G_δ`-diagonal onto a space with a uniform base at
non-isolated points, yet the domain has no uniform base at non-isolated points. -/
theorem disproved : ¬ QagtPartQ1.LinLinPerfectPreimageGDeltaDiagonalUniformBase := by
  intro h
  exact not_hasUniformBaseAtNonIsolated_counterX
    (h CounterX CantorTreePsi Prod.fst inferInstance inferInstance
      hasGDeltaDiagonal_counterX isPerfectMap_fst hasUniformBaseAtNonIsolated_psi)

end TopologyByExample.OpenProblems.Solutions.TbeOp4550
