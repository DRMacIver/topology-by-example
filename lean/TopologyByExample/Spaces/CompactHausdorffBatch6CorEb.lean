/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import Mathlib.Tactic.TypeStar

/-!
# First-countable ZFC Corson non-Eberlein compactum and Eberlein covering structure

This file constructs in `Type` (`Type 0`) a ZFC example of a first-countable, hereditarily
paracompact, zero-dimensional Corson compact Hausdorff space that is not Eberlein compact,
following Todorčević's stationary-set tree construction `Y(A)`:

* **Section 1 (Ulam partition and dense binary coding):** Using an Ulam matrix on `ω₁`
  (`TopologyByExample.OmegaOne`), we obtain pairwise disjoint stationary subsets `B` and `A_k`
  (`k : ℕ`), set `A := ⋃ k, A_k` (so both `A` and `Aᶜ` are stationary), and build an injective
  map `code : OmegaOne → (ℕ → Bool)` whose restriction to `A` realizes every finite binary prefix
  cofinally in `ω₁`.
* **Section 2 (The tree `T`):** Nodes of `T` are pairs `(s, w)` where `s ⊆ A` is closed in `ω₁`
  (hence bounded and countable) and `w : List Bool`, ordered by end-extension of `s` gated by
  `code (min (s₂ \ s₁))` extending `w₁`. Every node has exactly two immediate extensions,
  predecessors of any node are well-ordered, and every chain in `T` is countable.
* **Section 3 (The space `Space`):** The closed subspace of `T → Bool` consisting of all
  nonempty downward-closed chains with no top element (`IsPath`). It is compact, Hausdorff,
  zero-dimensional, first countable, and Corson compact.
* **Section 4 (`¬EberleinCompactSpace`):** Any `c₀(Γ)`-embedding yields a `σ`-point-finite
  `T₀`-separating family of clopen sets; compactness of cones makes the settled sets `D_n` dense
  in the closed-subset poset `U(A)`, and stationarity of `A` produces a common node
  `s_ω ∈ ⋂ n, D_n` whose cone contains two distinct points that no member of the family separates.
* **Section 5 (`HereditarilyParacompactSpace` and `CompletelyNormalSpace`):** Every open subspace
  is paracompact via a two-block locally finite clopen refinement (disjointified slice components
  plus minimal cones), yielding hereditary paracompactness and complete normality.
* **Section 6 (Remaining study properties):** Proofs of all remaining Compact Hausdorff study
  properties of `Space`.
* **Section 7 (Yakovlev's covering theorem for Eberlein compacta):** Every Eberlein compactum is
  hereditarily `σ`-metacompact (and every open subspace admits a `σ`-point-finite cover by open
  sets with compact closures inside it), reducing `Eb ∧ T₅* ⇒ hPar` to the Arkhangel'skiĭ–Tall /
  Watson / Gruenhage–Koszmider problem for normal locally compact submetacompact spaces (which
  holds under `V = L`, under `MA(ℵ₁)`, and under `PFA(S)[S]`, so `Eb ∧ T₅* ⇒ hPar` cannot be
  refuted in ZFC).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order

namespace TopologyByExample.FirstCountableCorsonNonEberlein

/-! ### Section 1: Clubs, stationary sets, Ulam's partition, and dense binary coding -/

/-- A subset of `OmegaOne` is a club if it is closed (in the order topology) and unbounded. -/
def IsClub (C : Set OmegaOne) : Prop :=
  IsClosed C ∧ ¬BddAbove C

/-- A subset of `OmegaOne` is stationary if it meets every club. -/
def IsStationary (S : Set OmegaOne) : Prop :=
  ∀ C : Set OmegaOne, IsClub C → (C ∩ S).Nonempty

/-- Every tail `Ioi α` is a club in `OmegaOne`. -/
private theorem isClub_Ioi (α : OmegaOne) : IsClub (Ioi α) := by
  refine ⟨?_, fun ⟨M, hM⟩ ↦ ?_⟩
  · have heq : Ioi α = (Iic α)ᶜ := by ext x; simp only [mem_Ioi, compl_Iic]
    rw [heq]
    exact (OmegaOne.isOpen_Iic α).isClosed_compl
  · obtain ⟨β, hβ⟩ := exists_gt (max α M)
    have h1 : α < β := (le_max_left α M).trans_lt hβ
    have h2 : M < β := (le_max_right α M).trans_lt hβ
    exact not_lt_of_ge (hM h1) h2

/-- Every stationary subset of `OmegaOne` is unbounded. -/
private theorem not_bddAbove_of_stationary {S : Set OmegaOne} (hS : IsStationary S) :
    ¬BddAbove S := by
  rintro ⟨M, hM⟩
  obtain ⟨x, hx1, hx2⟩ := hS (Ioi M) (isClub_Ioi M)
  exact not_lt_of_ge (hM hx2) hx1

/-- A countable intersection of clubs in `OmegaOne` is a club. -/
private theorem isClub_iInter_nat {C : ℕ → Set OmegaOne} (hC : ∀ n, IsClub (C n)) :
    IsClub (⋂ n : ℕ, C n) := by
  refine ⟨isClosed_iInter fun n ↦ (hC n).1, ?_⟩
  rw [not_bddAbove_iff]
  intro α₀
  have hnext : ∀ (k : ℕ) (x : OmegaOne), ∃ y ∈ C (Nat.unpair k).1, x < y := fun k x ↦
    not_bddAbove_iff.1 (hC (Nat.unpair k).1).2 x
  let seq : ℕ → OmegaOne := Nat.rec α₀ fun k prev ↦ Classical.choose (hnext k prev)
  have hseq_gt : ∀ k, seq k < seq (k + 1) := fun k ↦ (Classical.choose_spec (hnext k (seq k))).2
  have hseq_mem : ∀ k, seq (k + 1) ∈ C (Nat.unpair k).1 := fun k ↦
    (Classical.choose_spec (hnext k (seq k))).1
  have hseq_mono : StrictMono seq := strictMono_nat_of_lt_succ hseq_gt
  have hbdd : BddAbove (range seq) := OmegaOne.bddAbove_of_countable (countable_range seq)
  let δ : OmegaOne := ⨆ k, seq k
  have hlim : Tendsto seq atTop (𝓝 δ) := tendsto_atTop_ciSup hseq_mono.monotone hbdd
  refine ⟨δ, mem_iInter.2 fun n ↦ ?_, ?_⟩
  · have hsub_atTop : Tendsto (fun j : ℕ ↦ Nat.pair n j + 1) atTop atTop :=
      tendsto_atTop_atTop.2 fun N ↦ ⟨N, fun j hj ↦ by
        have hle : j ≤ Nat.pair n j := Nat.right_le_pair n j
        omega⟩
    have hsub_tend : Tendsto (fun j ↦ seq (Nat.pair n j + 1)) atTop (𝓝 δ) :=
      hlim.comp hsub_atTop
    refine (hC n).1.mem_of_tendsto hsub_tend (Eventually.of_forall fun j ↦ ?_)
    have := hseq_mem (Nat.pair n j)
    simpa only [Nat.unpair_pair] using this
  · exact (hseq_gt 0).trans_le (le_ciSup hbdd 1)

/-- If a countable union of subsets of `OmegaOne` contains a club, one of the sets is stationary. -/
private theorem exists_stationary_of_club_subset_iUnion {S : ℕ → Set OmegaOne} {C₀ : Set OmegaOne}
    (hC₀ : IsClub C₀) (hsub : C₀ ⊆ ⋃ n : ℕ, S n) : ∃ n : ℕ, IsStationary (S n) := by
  by_contra hnone
  push Not at hnone
  have hex : ∀ n : ℕ, ∃ C : Set OmegaOne, IsClub C ∧ Disjoint C (S n) := fun n ↦ by
    have hn : ¬IsStationary (S n) := hnone n
    simp only [IsStationary, not_forall] at hn
    obtain ⟨C, hC, hempty⟩ := hn
    exact ⟨C, hC, Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hempty)⟩
  choose C hC hdisj using hex
  let D : Set OmegaOne := C₀ ∩ ⋂ n : ℕ, C n
  have hD : IsClub D := by
    let F : ℕ → Set OmegaOne := fun k ↦ match k with | 0 => C₀ | n + 1 => C n
    have hEq : D = ⋂ k : ℕ, F k := by
      ext x
      simp only [D, mem_inter_iff, mem_iInter]
      constructor
      · rintro ⟨h0, hn⟩ (_ | n)
        · exact h0
        · exact hn n
      · intro h
        exact ⟨h 0, fun n ↦ h (n + 1)⟩
    rw [hEq]
    exact isClub_iInter_nat fun k ↦ by cases k with | zero => exact hC₀ | succ n => exact hC n
  obtain ⟨x, ⟨hxC₀, hxC⟩, _⟩ := not_bddAbove_iff.1 hD.2 ⊥
  obtain ⟨n, hxn⟩ := mem_iUnion.1 (hsub hxC₀)
  exact disjoint_left.1 (hdisj n) (mem_iInter.1 hxC n) hxn

/-- Ulam's partition of `ω₁`: there exists a stationary set `B` and a sequence of pairwise disjoint
stationary sets `A_k`, all disjoint from `B`. -/
theorem exists_ulam_partition :
    ∃ (B : Set OmegaOne) (Ak : ℕ → Set OmegaOne),
      IsStationary B ∧ (∀ k, IsStationary (Ak k)) ∧
      (∀ k, Disjoint B (Ak k)) ∧ Pairwise (fun i j ↦ Disjoint (Ak i) (Ak j)) := by
  classical
  have hinj_ex : ∀ β : OmegaOne, ∃ f : Iio β → ℕ, Injective f := fun β ↦ by
    have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
    exact exists_injective_nat (Iio β)
  choose f hf using hinj_ex
  let U : OmegaOne → ℕ → Set OmegaOne := fun α n ↦
    { β : OmegaOne | ∃ h : α < β, f β ⟨α, h⟩ = n }
  have hU_disj : ∀ n : ℕ, Pairwise fun α₁ α₂ ↦ Disjoint (U α₁ n) (U α₂ n) := by
    intro n α₁ α₂ hne
    rw [disjoint_left]
    rintro β ⟨h1, heq1⟩ ⟨h2, heq2⟩
    have hsub := hf β (heq1.trans heq2.symm)
    exact hne (congrArg Subtype.val hsub)
  have hU_stat : ∀ α : OmegaOne, ∃ n : ℕ, IsStationary (U α n) := fun α ↦ by
    refine exists_stationary_of_club_subset_iUnion (isClub_Ioi α) fun β hβ ↦ ?_
    exact mem_iUnion.2 ⟨f β ⟨α, hβ⟩, hβ, rfl⟩
  choose nOf hnOf using hU_stat
  have hex_inf : ∃ n₀ : ℕ, { α : OmegaOne | nOf α = n₀ }.Infinite := by
    by_contra hall
    push Not at hall
    have hcnt : (Set.univ : Set OmegaOne).Countable := by
      have heq : (Set.univ : Set OmegaOne) = ⋃ n : ℕ, { α : OmegaOne | nOf α = n } := by
        ext α; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, exists_eq']
      rw [heq]
      exact countable_iUnion fun n ↦ (hall n).countable
    exact not_countable_univ hcnt
  obtain ⟨n₀, hn₀inf⟩ := hex_inf
  let emb := hn₀inf.natEmbedding
  have hemb_inj : Injective (fun k : ℕ ↦ (emb k).val) := Subtype.val_injective.comp emb.injective
  refine ⟨U (emb 0).val n₀, fun k ↦ U (emb (k + 1)).val n₀, ?_, ?_, ?_, ?_⟩
  · have hEq : nOf (emb 0).val = n₀ := (emb 0).property
    simpa only [mem_ofPred_eq, hEq] using hnOf (emb 0).val
  · intro k
    have hEq : nOf (emb (k + 1)).val = n₀ := (emb (k + 1)).property
    simpa only [mem_ofPred_eq, hEq] using hnOf (emb (k + 1)).val
  · intro k
    exact hU_disj n₀ (hemb_inj.ne (Nat.zero_ne_add_one k))
  · intro i j hij
    exact hU_disj n₀ (hemb_inj.ne (by omega))

/-- Fixed stationary set `B ⊆ ω₁` disjoint from `A`. -/
def statB : Set OmegaOne := Classical.choose exists_ulam_partition

/-- Fixed sequence of pairwise disjoint stationary sets `Ak k ⊆ ω₁` disjoint from `statB`. -/
def statAk : ℕ → Set OmegaOne :=
  Classical.choose (Classical.choose_spec exists_ulam_partition)

private theorem statB_stationary : IsStationary statB :=
  (Classical.choose_spec (Classical.choose_spec exists_ulam_partition)).1

private theorem statAk_stationary (k : ℕ) : IsStationary (statAk k) :=
  (Classical.choose_spec (Classical.choose_spec exists_ulam_partition)).2.1 k

private theorem statB_disjoint_statAk (k : ℕ) : Disjoint statB (statAk k) :=
  (Classical.choose_spec (Classical.choose_spec exists_ulam_partition)).2.2.1 k

private theorem statAk_pairwiseDisjoint : Pairwise fun i j ↦ Disjoint (statAk i) (statAk j) :=
  (Classical.choose_spec (Classical.choose_spec exists_ulam_partition)).2.2.2

/-- The stationary, co-stationary set `A = ⋃ k, statAk k ⊆ ω₁`. -/
def statA : Set OmegaOne := ⋃ k : ℕ, statAk k

private theorem statA_stationary : IsStationary statA := fun C hC ↦ by
  obtain ⟨x, hxC, hx0⟩ := statAk_stationary 0 C hC
  exact ⟨x, hxC, mem_iUnion.2 ⟨0, hx0⟩⟩

private theorem statA_compl_stationary : IsStationary statAᶜ := fun C hC ↦ by
  obtain ⟨x, hxC, hxB⟩ := statB_stationary C hC
  refine ⟨x, hxC, fun hxA ↦ ?_⟩
  obtain ⟨k, hxk⟩ := mem_iUnion.1 hxA
  exact disjoint_left.1 (statB_disjoint_statAk k) hxB hxk

/-- A fixed surjection `ℕ → List Bool`. -/
def enumList : ℕ → List Bool :=
  Classical.choose (exists_surjective_nat (List Bool))

private theorem enumList_surjective : Surjective enumList :=
  Classical.choose_spec (exists_surjective_nat (List Bool))

/-- Predicate saying `w : List Bool` is a prefix of an infinite binary sequence `c : ℕ → Bool`. -/
def ListIsPrefixOf (w : List Bool) (c : ℕ → Bool) : Prop :=
  ∀ i : Fin w.length, c i.val = w[i]

private theorem listIsPrefixOf_nil (c : ℕ → Bool) : ListIsPrefixOf [] c :=
  fun i ↦ i.elim0

private theorem listIsPrefixOf_of_isPrefix {w₁ w₂ : List Bool} {c : ℕ → Bool}
    (h12 : w₁ <+: w₂) (h2c : ListIsPrefixOf w₂ c) : ListIsPrefixOf w₁ c := by
  obtain ⟨t, rfl⟩ := h12
  intro i
  have hi : i.val < (w₁ ++ t).length := by simp only [List.length_append,
      i.isLt.trans_le (Nat.le_add_right _ _)]
  have := h2c ⟨i.val, hi⟩
  simpa only [Fin.getElem_fin, List.getElem_append_left i.isLt] using this

/-- Given a prefix `w : List Bool` and a countable set `S` of binary sequences, there exists a
sequence extending `w` outside `S`. -/
theorem exists_seq_extending_avoiding (w : List Bool) {S : Set (ℕ → Bool)}
    (hSc : S.Countable) : ∃ c : ℕ → Bool, ListIsPrefixOf w c ∧ c ∉ S := by
  let emb : (ℕ → Bool) → (ℕ → Bool) := fun g n ↦
    if h : n < w.length then w[n] else g (n - w.length)
  have hemb_inj : Injective emb := by
    intro g₁ g₂ h
    funext k
    have := congrFun h (k + w.length)
    have hnot : ¬(k + w.length < w.length) := by omega
    simpa [emb, hnot] using this
  have hpre_cnt : (emb ⁻¹' S).Countable := hSc.preimage hemb_inj
  have huniv_not_cnt : ¬(Set.univ : Set (ℕ → Bool)).Countable := by
    intro h
    have : Countable (ℕ → Bool) := Set.countable_univ_iff.1 h
    have hcard : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact Cardinal.aleph0_lt_continuum.not_ge (hcard ▸ Cardinal.mk_le_aleph0)
  obtain ⟨g, _, hg⟩ : ((Set.univ : Set (ℕ → Bool)) \ (emb ⁻¹' S)).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
    exact huniv_not_cnt (hpre_cnt.mono hempty)
  refine ⟨emb g, fun i ↦ ?_, hg⟩
  simp only [i.isLt, ↓reduceDIte, Fin.getElem_fin, emb]

/-- Target prefix assigned to `α : OmegaOne` via the Ulam pieces `statAk`. -/
def tagOf (α : OmegaOne) : List Bool :=
  open Classical in
  if h : ∃ k : ℕ, α ∈ statAk k then enumList (Classical.choose h) else []

private theorem tagOf_eq_of_mem {α : OmegaOne} {k : ℕ} (hα : α ∈ statAk k) :
    tagOf α = enumList k := by
  classical
  have hex : ∃ j : ℕ, α ∈ statAk j := ⟨k, hα⟩
  simp only [tagOf, hex, ↓reduceDIte]
  have hj := Classical.choose_spec hex
  have hEq : Classical.choose hex = k := by
    by_contra hne
    exact disjoint_left.1 (statAk_pairwiseDisjoint hne) hj hα
  rw [hEq]

/-- Injective binary coding `code : OmegaOne → (ℕ → Bool)` whose values on `statA` hit every
finite prefix cofinally in `ω₁`. -/
def code : OmegaOne → (ℕ → Bool) :=
  wellFounded_lt.fix fun α rec ↦
    let prev : Set (ℕ → Bool) := range fun β : Iio α ↦ rec β.val β.property
    have hcnt : prev.Countable := by
      have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
      exact countable_range _
    Classical.choose (exists_seq_extending_avoiding (tagOf α) hcnt)

private theorem code_spec (α : OmegaOne) :
    ListIsPrefixOf (tagOf α) (code α) ∧ ∀ β < α, code α ≠ code β := by
  have hfix : code α = Classical.choose (exists_seq_extending_avoiding (tagOf α)
      (by have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
          exact countable_range (fun β : Iio α ↦ code β.val))) := by
    conv_lhs => rw [code, WellFounded.fix_eq]
    rfl
  have hspec := Classical.choose_spec (exists_seq_extending_avoiding (tagOf α)
    (by have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
        exact countable_range (fun β : Iio α ↦ code β.val)))
  rw [← hfix] at hspec
  exact ⟨hspec.1, fun β hβ heq ↦ hspec.2 ⟨⟨β, hβ⟩, heq.symm⟩⟩

private theorem code_injective : Injective code := by
  intro α β h
  rcases lt_trichotomy α β with hlt | rfl | hgt
  · exact False.elim ((code_spec β).2 α hlt h.symm)
  · rfl
  · exact False.elim ((code_spec α).2 β hgt h)

private theorem code_dense (α : OmegaOne) (w : List Bool) :
    ∃ β ∈ statA, α < β ∧ ListIsPrefixOf w (code β) := by
  obtain ⟨k, hk⟩ := enumList_surjective w
  obtain ⟨β, hβgt, hβk⟩ := statAk_stationary k (Ioi α) (isClub_Ioi α)
  refine ⟨β, mem_iUnion.2 ⟨k, hβk⟩, hβgt, ?_⟩
  have hpref := (code_spec β).1
  rwa [tagOf_eq_of_mem hβk, hk] at hpref

/-! ### Section 2: The tree `T` of closed subsets of `statA` paired with binary prefixes -/

/-- The tree `T : Type` of pairs `(s, w)` where `s ⊆ statA` is closed in `ω₁` and
`w : List Bool`. -/
def T : Type :=
  { p : Set OmegaOne × List Bool // p.1 ⊆ statA ∧ IsClosed p.1 }

/-- Every closed subset of `statA` is bounded above in `ω₁` (since `statAᶜ` is stationary). -/
private theorem bddAbove_of_good {s : Set OmegaOne} (hsA : s ⊆ statA) (hsc : IsClosed s) :
    BddAbove s := by
  by_contra hnot
  obtain ⟨x, hxs, hxnotA⟩ := statA_compl_stationary s ⟨hsc, hnot⟩
  exact hxnotA (hsA hxs)

/-- Every closed subset of `statA` is countable. -/
private theorem countable_of_good {s : Set OmegaOne} (hsA : s ⊆ statA) (hsc : IsClosed s) :
    s.Countable := by
  obtain ⟨M, hM⟩ := bddAbove_of_good hsA hsc
  exact (OmegaOne.countable_Iic M).mono fun x hx ↦ hM hx

/-- Initial-segment relation on subsets of `OmegaOne`. -/
def IsInitSeg (s₁ s₂ : Set OmegaOne) : Prop :=
  s₁ ⊆ s₂ ∧ ∀ x ∈ s₁, ∀ y ∈ s₂ \ s₁, x < y

private theorem isInitSeg_refl (s : Set OmegaOne) : IsInitSeg s s :=
  ⟨Subset.rfl, fun _ _ _ hy ↦ False.elim (hy.2 hy.1)⟩

private theorem isInitSeg_trans {s₁ s₂ s₃ : Set OmegaOne}
    (h12 : IsInitSeg s₁ s₂) (h23 : IsInitSeg s₂ s₃) : IsInitSeg s₁ s₃ :=
  ⟨h12.1.trans h23.1, fun x hx y hy ↦ by
    by_cases hy2 : y ∈ s₂
    · exact h12.2 x hx y ⟨hy2, hy.2⟩
    · exact h23.2 x (h12.1 hx) y ⟨hy.1, hy2⟩⟩

private theorem isInitSeg_comparable {s₁ s₂ s₃ : Set OmegaOne}
    (h13 : IsInitSeg s₁ s₃) (h23 : IsInitSeg s₂ s₃) : IsInitSeg s₁ s₂ ∨ IsInitSeg s₂ s₁ := by
  by_cases hsub : s₁ ⊆ s₂
  · exact Or.inl ⟨hsub, fun x hx y hy ↦ h13.2 x hx y ⟨h23.1 hy.1, hy.2⟩⟩
  · right
    rw [not_subset] at hsub
    obtain ⟨q₀, hq₀1, hq₀2⟩ := hsub
    have h21 : s₂ ⊆ s₁ := fun x hx2 ↦ by
      by_contra hx1
      have h1 := h23.2 x hx2 q₀ ⟨h13.1 hq₀1, hq₀2⟩
      have h2 := h13.2 q₀ hq₀1 x ⟨h23.1 hx2, hx1⟩
      exact lt_asymm h1 h2
    exact ⟨h21, fun x hx y hy ↦ h23.2 x hx y ⟨h13.1 hy.1, hy.2⟩⟩

private theorem isLeast_sdiff_of_isInitSeg {s₁ s₂ s₃ : Set OmegaOne}
    (_h12 : IsInitSeg s₁ s₂) (h23 : IsInitSeg s₂ s₃) {β : OmegaOne}
    (hβ : IsLeast (s₂ \ s₁) β) : IsLeast (s₃ \ s₁) β := by
  refine ⟨⟨h23.1 hβ.1.1, hβ.1.2⟩, fun y hy ↦ ?_⟩
  by_cases hy2 : y ∈ s₂
  · exact hβ.2 ⟨hy2, hy.2⟩
  · exact (h23.2 β hβ.1.1 y ⟨hy.1, hy2⟩).le

private theorem exists_isLeast_sdiff {s₁ s₂ : Set OmegaOne} (hsub : s₁ ⊆ s₂) (hne : s₁ ≠ s₂) :
    ∃ β : OmegaOne, IsLeast (s₂ \ s₁) β := by
  have hne' : (s₂ \ s₁).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
    exact hne (Subset.antisymm hsub hempty)
  exact ⟨wellFounded_lt.min (s₂ \ s₁) hne', wellFounded_lt.min_mem _ hne',
    fun y hy ↦ le_of_not_gt fun hlt ↦ wellFounded_lt.not_lt_min _ hy hlt⟩

/-- Tree partial order on `T`. -/
instance instPartialOrderT : PartialOrder T where
  le t₁ t₂ :=
    (t₁.val.1 = t₂.val.1 ∧ t₁.val.2 <+: t₂.val.2) ∨
    (IsInitSeg t₁.val.1 t₂.val.1 ∧ t₁.val.1 ≠ t₂.val.1 ∧
      ∀ β : OmegaOne, IsLeast (t₂.val.1 \ t₁.val.1) β → ListIsPrefixOf t₁.val.2 (code β))
  le_refl t := Or.inl ⟨rfl, List.prefix_refl _⟩
  le_trans t₁ t₂ t₃ h12 h23 := by
    rcases h12 with ⟨hs12, hw12⟩ | ⟨hi12, hne12, hc12⟩
    · rcases h23 with ⟨hs23, hw23⟩ | ⟨hi23, hne23, hc23⟩
      · exact Or.inl ⟨hs12.trans hs23, hw12.trans hw23⟩
      · refine Or.inr ⟨hs12.symm ▸ hi23, hs12.symm ▸ hne23, fun β hβ ↦ ?_⟩
        rw [hs12] at hβ
        exact listIsPrefixOf_of_isPrefix hw12 (hc23 β hβ)
    · rcases h23 with ⟨hs23, _⟩ | ⟨hi23, _, _⟩
      · exact Or.inr ⟨hs23 ▸ hi12, hs23 ▸ hne12, fun β hβ ↦ hc12 β (hs23 ▸ hβ)⟩
      · refine Or.inr ⟨isInitSeg_trans hi12 hi23, fun hEq ↦ hne12
          (Subset.antisymm hi12.1 (hEq.symm ▸ hi23.1)), fun β hβ ↦ ?_⟩
        obtain ⟨β₀, hβ₀⟩ := exists_isLeast_sdiff hi12.1 hne12
        have hβ₀' := isLeast_sdiff_of_isInitSeg hi12 hi23 hβ₀
        have hEq : β = β₀ := hβ.unique hβ₀'
        exact hEq ▸ hc12 β₀ hβ₀
  le_antisymm t₁ t₂ h12 h21 := by
    apply Subtype.ext
    rcases h12 with ⟨hs12, hw12⟩ | ⟨hi12, hne12, _⟩
    · rcases h21 with ⟨_, hw21⟩ | ⟨_, hne21, _⟩
      · exact Prod.ext hs12 (List.IsPrefix.eq_of_length hw12
          (le_antisymm hw12.length_le hw21.length_le))
      · exact False.elim (hne21 hs12.symm)
    · rcases h21 with ⟨hs21, _⟩ | ⟨hi21, _, _⟩
      · exact False.elim (hne12 hs21.symm)
      · exact False.elim (hne12 (Subset.antisymm hi12.1 hi21.1))

private theorem list_prefix_comparable {w₁ w₂ : List Bool} {c : ℕ → Bool}
    (h1 : ListIsPrefixOf w₁ c) (h2 : ListIsPrefixOf w₂ c) : w₁ <+: w₂ ∨ w₂ <+: w₁ := by
  have aux : ∀ (a b : List Bool), ListIsPrefixOf a c → ListIsPrefixOf b c →
      a.length ≤ b.length → a <+: b := by
    intro a b ha hb hlen
    refine ⟨b.drop a.length, ?_⟩
    apply List.ext_getElem
    · simp only [List.length_append, List.length_drop, hlen, add_tsub_cancel_of_le]
    · intro i hi1 hi2
      by_cases hia : i < a.length
      · rw [List.getElem_append_left hia]
        have h1' := ha ⟨i, hia⟩
        have h2' := hb ⟨i, hia.trans_le hlen⟩
        exact h1'.symm.trans h2'
      · have hi' : a.length ≤ i := not_lt.1 hia
        rw [List.getElem_append_right hi']
        simp only [List.getElem_drop, Nat.add_sub_of_le hi']
  rcases le_total w₁.length w₂.length with h | h
  · exact Or.inl (aux w₁ w₂ h1 h2 h)
  · exact Or.inr (aux w₂ w₁ h2 h1 h)

private theorem list_prefix_comparable_of_prefix {w₁ w₂ w : List Bool}
    (h1 : w₁ <+: w) (h2 : w₂ <+: w) : w₁ <+: w₂ ∨ w₂ <+: w₁ := by
  let c : ℕ → Bool := fun n ↦ if h : n < w.length then w[n] else false
  have hc : ListIsPrefixOf w c := fun i ↦ by simp only [i.isLt, ↓reduceDIte, Fin.getElem_fin, c]
  exact list_prefix_comparable (listIsPrefixOf_of_isPrefix h1 hc)
    (listIsPrefixOf_of_isPrefix h2 hc)

/-- `T` is a tree: any two predecessors of a common node are comparable. -/
theorem tree_comparable {u v w : T} (hu : u ≤ w) (hv : v ≤ w) : u ≤ v ∨ v ≤ u := by
  have hu_init : IsInitSeg u.val.1 w.val.1 := by
    rcases hu with ⟨h, _⟩ | ⟨h, _, _⟩
    · exact h ▸ isInitSeg_refl _
    · exact h
  have hv_init : IsInitSeg v.val.1 w.val.1 := by
    rcases hv with ⟨h, _⟩ | ⟨h, _, _⟩
    · exact h ▸ isInitSeg_refl _
    · exact h
  rcases isInitSeg_comparable hu_init hv_init with huv | hvu
  · by_cases hEq : u.val.1 = v.val.1
    · rcases hu with ⟨huw, hwu⟩ | ⟨_, hne, hcu⟩
      · rcases hv with ⟨hvw, hwv⟩ | ⟨_, hne', _⟩
        · rcases list_prefix_comparable_of_prefix hwu hwv with h | h
          · exact Or.inl (Or.inl ⟨hEq, h⟩)
          · exact Or.inr (Or.inl ⟨hEq.symm, h⟩)
        · exact False.elim (hne' (hEq.symm.trans huw))
      · rcases hv with ⟨hvw, _⟩ | ⟨_, _, hcv⟩
        · exact False.elim (hne (hEq.trans hvw))
        · obtain ⟨β, hβ⟩ := exists_isLeast_sdiff hu_init.1 hne
          have hβ' : IsLeast (w.val.1 \ v.val.1) β := hEq ▸ hβ
          rcases list_prefix_comparable (hcu β hβ) (hcv β hβ') with h | h
          · exact Or.inl (Or.inl ⟨hEq, h⟩)
          · exact Or.inr (Or.inl ⟨hEq.symm, h⟩)
    · left
      refine Or.inr ⟨huv, hEq, fun β hβ ↦ ?_⟩
      have hβw := isLeast_sdiff_of_isInitSeg huv hv_init hβ
      rcases hu with ⟨huw, _⟩ | ⟨_, _, hcu⟩
      · exact False.elim (hEq (Subset.antisymm huv.1 (huw ▸ hv_init.1)))
      · exact hcu β hβw
  · by_cases hEq : v.val.1 = u.val.1
    · rcases hu with ⟨huw, hwu⟩ | ⟨_, hne, hcu⟩
      · rcases hv with ⟨hvw, hwv⟩ | ⟨_, hne', _⟩
        · rcases list_prefix_comparable_of_prefix hwu hwv with h | h
          · exact Or.inl (Or.inl ⟨hEq.symm, h⟩)
          · exact Or.inr (Or.inl ⟨hEq, h⟩)
        · exact False.elim (hne' (hEq.trans huw))
      · rcases hv with ⟨hvw, _⟩ | ⟨_, _, hcv⟩
        · exact False.elim (hne (hEq.symm.trans hvw))
        · obtain ⟨β, hβ⟩ := exists_isLeast_sdiff hu_init.1 hne
          have hβ' : IsLeast (w.val.1 \ v.val.1) β := hEq.symm ▸ hβ
          rcases list_prefix_comparable (hcu β hβ) (hcv β hβ') with h | h
          · exact Or.inl (Or.inl ⟨hEq.symm, h⟩)
          · exact Or.inr (Or.inl ⟨hEq, h⟩)
    · right
      refine Or.inr ⟨hvu, hEq, fun β hβ ↦ ?_⟩
      have hβw := isLeast_sdiff_of_isInitSeg hvu hu_init hβ
      rcases hv with ⟨hvw, _⟩ | ⟨_, _, hcv⟩
      · exact False.elim (hEq (Subset.antisymm hvu.1 (hvw ▸ hu_init.1)))
      · exact hcv β hβw

/-- The root `(∅, [])` of `T`. -/
def root : T := ⟨(∅, []), empty_subset _, isClosed_empty⟩

/-- Every node of `T` extends `root`. -/
theorem root_le (t : T) : root ≤ t := by
  by_cases h : t.val.1 = ∅
  · exact Or.inl ⟨h.symm, List.nil_prefix⟩
  · exact Or.inr ⟨⟨empty_subset _, fun _ hx ↦ False.elim hx⟩, Ne.symm h,
      fun _ _ ↦ listIsPrefixOf_nil _⟩

/-- Left immediate child `(s, w ++ [false])` of `t = (s, w)`. -/
def leftChild (t : T) : T := ⟨(t.val.1, t.val.2 ++ [false]), t.property⟩

/-- Right immediate child `(s, w ++ [true])` of `t = (s, w)`. -/
def rightChild (t : T) : T := ⟨(t.val.1, t.val.2 ++ [true]), t.property⟩

private theorem lt_leftChild (t : T) : t < leftChild t := by
  refine lt_of_le_of_ne (Or.inl ⟨rfl, List.prefix_append _ _⟩) fun h ↦ ?_
  have := congrArg (fun u : T ↦ u.val.2.length) h
  simp only [leftChild, List.length_append, List.length_cons, List.length_nil, zero_add,
      Nat.left_eq_add, one_ne_zero] at this

private theorem lt_rightChild (t : T) : t < rightChild t := by
  refine lt_of_le_of_ne (Or.inl ⟨rfl, List.prefix_append _ _⟩) fun h ↦ ?_
  have := congrArg (fun u : T ↦ u.val.2.length) h
  simp only [rightChild, List.length_append, List.length_cons, List.length_nil, zero_add,
      Nat.left_eq_add, one_ne_zero] at this

private theorem prefix_append_singleton_of_strict {w₁ w₂ : List Bool} (hpre : w₁ <+: w₂)
    (hne : w₁ ≠ w₂) : w₁ ++ [false] <+: w₂ ∨ w₁ ++ [true] <+: w₂ := by
  obtain ⟨r, rfl⟩ := hpre
  cases r with
  | nil => exact False.elim (hne (by simp only [List.append_nil]))
  | cons b t =>
    cases b
    · left; exact ⟨t, by simp only [List.append_assoc, List.cons_append, List.nil_append]⟩
    · right; exact ⟨t, by simp only [List.append_assoc, List.cons_append, List.nil_append]⟩

/-- Every strict extension of `t` extends either `leftChild t` or `rightChild t`. -/
private theorem lt_imp_left_or_right_le {t u : T} (h : t < u) :
    leftChild t ≤ u ∨ rightChild t ≤ u := by
  rcases h.le with ⟨hs, hw⟩ | ⟨hi, hne, hc⟩
  · have hwne : t.val.2 ≠ u.val.2 := fun heq ↦ h.ne (Subtype.ext (Prod.ext hs heq))
    rcases prefix_append_singleton_of_strict hw hwne with hpre | hpre
    · exact Or.inl (Or.inl ⟨hs, hpre⟩)
    · exact Or.inr (Or.inl ⟨hs, hpre⟩)
  · obtain ⟨β₀, hβ₀⟩ := exists_isLeast_sdiff hi.1 hne
    have hpref := hc β₀ hβ₀
    cases hb : code β₀ t.val.2.length
    · left
      refine Or.inr ⟨hi, hne, fun β hβ ↦ ?_⟩
      have hEq : β = β₀ := hβ.unique hβ₀
      subst hEq
      rintro ⟨k, hk⟩
      change code β k = (t.val.2 ++ [false])[k]'(by simpa [leftChild] using hk)
      by_cases hi' : k < t.val.2.length
      · rw [List.getElem_append_left hi']
        exact hpref ⟨k, hi'⟩
      · have heq : k = t.val.2.length := by
          simp [leftChild] at hk; omega
        subst heq
        simp only [hb, Std.le_refl, List.getElem_append_right, tsub_self, List.getElem_cons_zero]
    · right
      refine Or.inr ⟨hi, hne, fun β hβ ↦ ?_⟩
      have hEq : β = β₀ := hβ.unique hβ₀
      subst hEq
      rintro ⟨k, hk⟩
      change code β k = (t.val.2 ++ [true])[k]'(by simpa [rightChild] using hk)
      by_cases hi' : k < t.val.2.length
      · rw [List.getElem_append_left hi']
        exact hpref ⟨k, hi'⟩
      · have heq : k = t.val.2.length := by
          simp [rightChild] at hk; omega
        subst heq
        simp only [hb, Std.le_refl, List.getElem_append_right, tsub_self, List.getElem_cons_zero]

/-- The predecessors of any node `t : T` are well-ordered. -/
private theorem wellFounded_lt_Iic (t : T) :
    WellFounded (fun a b : { u : T // u ≤ t } ↦ a.val < b.val) := by
  classical
  have hsub_of : ∀ u : { u : T // u ≤ t }, u.val.val.1 ⊆ t.val.1 := fun u ↦ by
    rcases u.property with ⟨hs, _⟩ | ⟨hi, _, _⟩
    · exact hs.subset
    · exact hi.1
  let pos : { u : T // u ≤ t } → WithTop OmegaOne ×ₗ ℕ := fun u ↦
    if h : u.val.val.1 = t.val.1 then toLex (⊤, u.val.val.2.length)
    else toLex (↑(Classical.choose (exists_isLeast_sdiff (hsub_of u) h)), u.val.val.2.length)
  have hmono : ∀ a b : { u : T // u ≤ t }, a.val < b.val → pos a < pos b := by
    intro a b hab
    rcases hab.le with ⟨hs, hw⟩ | ⟨hi, hne, _⟩
    · have hwlt : a.val.val.2.length < b.val.val.2.length := lt_of_le_of_ne hw.length_le fun hlen ↦
        hab.ne (Subtype.ext (Prod.ext hs (List.IsPrefix.eq_of_length hw hlen)))
      by_cases hat : a.val.val.1 = t.val.1
      · have hbt : b.val.val.1 = t.val.1 := hs.symm.trans hat
        simp only [pos, hat, hbt, ↓reduceDIte]
        exact Prod.Lex.right _ hwlt
      · have hbt : b.val.val.1 ≠ t.val.1 := fun h ↦ hat (hs.trans h)
        simp only [pos, hat, hbt, ↓reduceDIte]
        have hba : a.val.val.1 = b.val.val.1 := hs
        have hchoose : Classical.choose (exists_isLeast_sdiff (hsub_of a) hat) =
            Classical.choose (exists_isLeast_sdiff (hsub_of b) hbt) := by
          have h1 := Classical.choose_spec (exists_isLeast_sdiff (hsub_of a) hat)
          have h2 := Classical.choose_spec (exists_isLeast_sdiff (hsub_of b) hbt)
          have h1' : IsLeast (t.val.1 \ b.val.val.1)
              (Classical.choose (exists_isLeast_sdiff (hsub_of a) hat)) := hba ▸ h1
          exact h1'.unique h2
        rw [hchoose]
        exact Prod.Lex.right _ hwlt
    · have hat : a.val.val.1 ≠ t.val.1 := fun hEq ↦ hne (Subset.antisymm hi.1 (by
        rcases b.property with ⟨hs, _⟩ | ⟨hib, _, _⟩
        · exact (hs.trans hEq.symm).subset
        · exact hEq ▸ hib.1))
      by_cases hbt : b.val.val.1 = t.val.1
      · simp only [pos, hat, hbt, ↓reduceDIte]
        exact Prod.Lex.left _ _ (WithTop.coe_lt_top _)
      · simp only [pos, hat, hbt, ↓reduceDIte]
        refine Prod.Lex.left _ _ (WithTop.coe_lt_coe.2 ?_)
        have ha_spec := Classical.choose_spec (exists_isLeast_sdiff (hsub_of a) hat)
        have hb_spec := Classical.choose_spec (exists_isLeast_sdiff (hsub_of b) hbt)
        have hib : IsInitSeg b.val.val.1 t.val.1 := by
          rcases b.property with ⟨h, _⟩ | ⟨hi', _, _⟩
          · exact h ▸ isInitSeg_refl _
          · exact hi'
        obtain ⟨β, hβ⟩ := exists_isLeast_sdiff hi.1 hne
        have hβt := isLeast_sdiff_of_isInitSeg hi hib hβ
        have hEq : Classical.choose (exists_isLeast_sdiff (hsub_of a) hat) = β :=
          ha_spec.unique hβt
        rw [hEq]
        exact hib.2 β hβ.1.1 _ hb_spec.1
  exact Subrelation.wf (fun {a b} h ↦ hmono a b h) (InvImage.wf pos wellFounded_lt)

/-- Helper: for any chain `C ⊆ T`, the union `⋃ t ∈ C, t.val.1` is bounded above in `ω₁`. -/
private theorem chain_bddAbove_sUnion {C : Set T} (hC : ∀ s ∈ C, ∀ t ∈ C, s ≤ t ∨ t ≤ s) :
    BddAbove (⋃ t ∈ C, t.val.1) := by
  let S : Set OmegaOne := ⋃ t ∈ C, t.val.1
  have hSA : S ⊆ statA := iUnion₂_subset fun t _ ↦ t.property.1
  by_contra hnot
  have hScl : IsClosed S := by
    rw [← closure_subset_iff_isClosed]
    intro lam hlam
    obtain ⟨y, hyS, hlamy⟩ := not_bddAbove_iff.1 hnot lam
    obtain ⟨t, htC, hyt⟩ := mem_iUnion₂.1 hyS
    have hEq : S ∩ Iio y = t.val.1 ∩ Iio y := by
      ext x
      simp only [mem_inter_iff, mem_Iio]
      constructor
      · rintro ⟨hxS, hxy⟩
        obtain ⟨u, huC, hxu⟩ := mem_iUnion₂.1 hxS
        rcases hC u huC t htC with hut | htu
        · rcases hut with ⟨h, _⟩ | ⟨hi, _, _⟩
          · exact ⟨h ▸ hxu, hxy⟩
          · exact ⟨hi.1 hxu, hxy⟩
        · rcases htu with ⟨h, _⟩ | ⟨hi, _, _⟩
          · exact ⟨h.symm ▸ hxu, hxy⟩
          · by_cases hxt : x ∈ t.val.1
            · exact ⟨hxt, hxy⟩
            · exact False.elim (lt_asymm hxy (hi.2 y hyt x ⟨hxu, hxt⟩))
      · rintro ⟨hxt, hxy⟩
        exact ⟨mem_iUnion₂.2 ⟨t, htC, hxt⟩, hxy⟩
    have hlamt : lam ∈ closure t.val.1 := by
      rw [mem_closure_iff]
      intro O hOo hlamO
      obtain ⟨z, ⟨hzO, hzy⟩, hzS⟩ :=
        mem_closure_iff.1 hlam (O ∩ Iio y) (hOo.inter isOpen_Iio) ⟨hlamO, hlamy⟩
      have hzt : z ∈ t.val.1 ∩ Iio y := hEq ▸ ⟨hzS, hzy⟩
      exact ⟨z, hzO, hzt.1⟩
    exact mem_iUnion₂.2 ⟨t, htC, t.property.2.closure_eq ▸ hlamt⟩
  exact hnot (bddAbove_of_good hSA hScl)

/-- Every chain in `T` is countable. -/
theorem chain_countable {C : Set T} (hC : ∀ s ∈ C, ∀ t ∈ C, s ≤ t ∨ t ≤ s) : C.Countable := by
  classical
  let S : Set OmegaOne := ⋃ t ∈ C, t.val.1
  obtain ⟨M, hM⟩ := chain_bddAbove_sUnion hC
  have hScnt : S.Countable := (OmegaOne.countable_Iic M).mono fun x hx ↦ hM hx
  have hinit : ∀ t ∈ C, IsInitSeg t.val.1 S := fun t htC ↦
    ⟨subset_biUnion_of_mem (u := fun t : T ↦ t.val.1) htC, fun x hxt y hy ↦ by
      obtain ⟨u, huC, hyu⟩ := mem_iUnion₂.1 hy.1
      rcases hC t htC u huC with htu | hut
      · rcases htu with ⟨h, _⟩ | ⟨hi, _, _⟩
        · exact False.elim (hy.2 (h.symm ▸ hyu))
        · exact hi.2 x hxt y ⟨hyu, hy.2⟩
      · rcases hut with ⟨h, _⟩ | ⟨hi, _, _⟩
        · exact False.elim (hy.2 (h ▸ hyu))
        · exact False.elim (hy.2 (hi.1 hyu))⟩
  let key : C → Option S × ℕ := fun t ↦
    if h : t.val.val.1 = S then (none, t.val.val.2.length)
    else
      let β := Classical.choose (exists_isLeast_sdiff (hinit t.val t.property).1 h)
      have hβ := Classical.choose_spec (exists_isLeast_sdiff (hinit t.val t.property).1 h)
      (some ⟨β, hβ.1.1⟩, t.val.val.2.length)
  have hkey_inj : Injective key := by
    intro a b hab
    apply Subtype.ext
    have hcomp := hC a.val a.property b.val b.property
    have step : ∀ u v : C, u.val < v.val → key u ≠ key v := by
      intro u v huv heq
      rcases huv.le with ⟨hs, hw⟩ | ⟨hi, hne, _⟩
      · have hlen : u.val.val.2.length ≠ v.val.val.2.length := fun h ↦
          huv.ne (Subtype.ext (Prod.ext hs (List.IsPrefix.eq_of_length hw h)))
        have h2 := congrArg Prod.snd heq
        by_cases hu : u.val.val.1 = S <;> by_cases hv : v.val.val.1 = S <;>
          simp only [key, hu, hv, ↓reduceDIte] at h2
        all_goals exact hlen h2
      · have huS : u.val.val.1 ≠ S := fun h ↦
          hne (Subset.antisymm hi.1 (h ▸ (hinit v.val v.property).1))
        by_cases hvS : v.val.val.1 = S
        · have h1 := congrArg Prod.fst heq
          simp only [key, huS, hvS, ↓reduceDIte] at h1
          exact Option.some_ne_none _ h1
        · have h1 := congrArg Prod.fst heq
          simp only [key, huS, hvS, ↓reduceDIte, Option.some.injEq] at h1
          have hval : Classical.choose (exists_isLeast_sdiff (hinit u.val u.property).1 huS) =
              Classical.choose (exists_isLeast_sdiff (hinit v.val v.property).1 hvS) :=
            congrArg Subtype.val h1
          have hu_spec :=
            Classical.choose_spec (exists_isLeast_sdiff (hinit u.val u.property).1 huS)
          have hv_spec :=
            Classical.choose_spec (exists_isLeast_sdiff (hinit v.val v.property).1 hvS)
          obtain ⟨β, hβ⟩ := exists_isLeast_sdiff hi.1 hne
          have hβS := isLeast_sdiff_of_isInitSeg hi (hinit v.val v.property) hβ
          have heqβ := hu_spec.unique hβS
          rw [heqβ] at hval
          have hlt := (hinit v.val v.property).2 β hβ.1.1 _ hv_spec.1
          exact lt_irrefl β (hval ▸ hlt)
    rcases hcomp with hle | hle
    · by_contra hne
      exact step a b (lt_of_le_of_ne hle hne) hab
    · by_contra hne
      exact step b a (lt_of_le_of_ne hle (Ne.symm hne)) hab.symm
  have : Countable S := hScnt.to_subtype
  exact Set.countable_coe_iff.1 hkey_inj.countable

/-- Node `(insert β s, [])` extending `(s, w)` strictly above `s`. -/
private def extendSet (s : Set OmegaOne) (hsA : s ⊆ statA) (hsc : IsClosed s)
    (β : OmegaOne) (hβA : β ∈ statA) : T :=
  ⟨(insert β s, []), insert_subset hβA hsA, hsc.union isClosed_singleton |> fun h ↦ by
    rwa [union_singleton] at h⟩

private theorem le_extendSet (t : T) (β : OmegaOne) (hβA : β ∈ statA)
    (hβ : ∀ x ∈ t.val.1, x < β) (hpref : ListIsPrefixOf t.val.2 (code β)) :
    t ≤ extendSet t.val.1 t.property.1 t.property.2 β hβA := by
  have hβnot : β ∉ t.val.1 := fun h ↦ lt_irrefl β (hβ β h)
  have hdiff : insert β t.val.1 \ t.val.1 = {β} := by
    ext x
    simp only [Set.mem_sdiff, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨rfl | hxt, hnot⟩
      · rfl
      · exact False.elim (hnot hxt)
    · rintro rfl
      exact ⟨Or.inl rfl, hβnot⟩
  refine Or.inr ⟨⟨subset_insert _ _, fun x hx y hy ↦ ?_⟩, fun hEq ↦ hβnot (hEq ▸ mem_insert _ _),
    fun γ hγ ↦ ?_⟩
  · change y ∈ insert β t.val.1 \ t.val.1 at hy
    rw [hdiff, mem_singleton_iff] at hy
    exact hy ▸ hβ x hx
  · change IsLeast (insert β t.val.1 \ t.val.1) γ at hγ
    rw [hdiff] at hγ
    have heq : γ = β := mem_singleton_iff.1 hγ.1
    exact heq ▸ hpref

/-! ### Section 3: The space `Space` of paths in `T` -/

/-- Predicate defining nonempty downward-closed chains in `T` with no top element. -/
def IsPath (f : T → Bool) : Prop :=
  (∀ s t, f s = true → f t = true → s ≤ t ∨ t ≤ s) ∧
  (∀ s t, f t = true → s ≤ t → f s = true) ∧
  f root = true ∧
  (∀ t, f t = true → f (leftChild t) = true ∨ f (rightChild t) = true)

private theorem isOpen_eval_eq (t : T) (b : Bool) : IsOpen { f : T → Bool | f t = b } :=
  show IsOpen ((fun f : T → Bool ↦ f t) ⁻¹' {b}) from
    (isOpen_discrete ({b} : Set Bool)).preimage (continuous_apply t)

private theorem isClosed_eval_eq (t : T) (b : Bool) : IsClosed { f : T → Bool | f t = b } :=
  show IsClosed ((fun f : T → Bool ↦ f t) ⁻¹' {b}) from
    (isClosed_discrete ({b} : Set Bool)).preimage (continuous_apply t)

/-- `{ f : T → Bool | IsPath f }` is closed in `T → Bool`. -/
theorem isClosed_isPath : IsClosed { f : T → Bool | IsPath f } := by
  have heq : { f : T → Bool | IsPath f } =
      ((⋂ s : T, ⋂ t : T, { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s }) ∩
       (⋂ s : T, ⋂ t : T, { f : T → Bool | f t = true → s ≤ t → f s = true })) ∩
      ({ f : T → Bool | f root = true } ∩
       (⋂ t : T, { f : T → Bool |
          f t = true → f (leftChild t) = true ∨ f (rightChild t) = true })) := by
    ext f
    simp only [IsPath, mem_ofPred_eq, mem_inter_iff, mem_iInter, and_assoc]
  rw [heq]
  refine ((isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_).inter
      (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_)).inter
    ((isClosed_eval_eq root true).inter (isClosed_iInter fun t ↦ ?_))
  · by_cases h : s ≤ t ∨ t ≤ s
    · have hset : { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s } = Set.univ := by
        ext f; simp only [h, implies_true, ofPred_true, mem_univ]
      rw [hset]; exact isClosed_univ
    · have hset : { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s } =
          ({ f : T → Bool | f s = true } ∩ { f : T → Bool | f t = true })ᶜ := by
        ext f; cases hfs : f s <;> cases hft : f t <;> simp [h, hfs, hft]
      rw [hset]
      exact ((isOpen_eval_eq s true).inter (isOpen_eval_eq t true)).isClosed_compl
  · by_cases h : s ≤ t
    · have hset : { f : T → Bool | f t = true → s ≤ t → f s = true } =
          ({ f : T → Bool | f t = true } ∩ { f : T → Bool | f s = false })ᶜ := by
        ext f; cases hfs : f s <;> cases hft : f t <;> simp [h, hfs, hft]
      rw [hset]
      exact ((isOpen_eval_eq t true).inter (isOpen_eval_eq s false)).isClosed_compl
    · have hset : { f : T → Bool | f t = true → s ≤ t → f s = true } = Set.univ := by
        ext f; simp only [h, IsEmpty.forall_iff, implies_true, ofPred_true, mem_univ]
      rw [hset]; exact isClosed_univ
  · have hset : { f : T → Bool | f t = true → f (leftChild t) = true ∨ f (rightChild t) = true } =
        ({ f : T → Bool | f t = true } ∩
         ({ f : T → Bool | f (leftChild t) = false } ∩
          { f : T → Bool | f (rightChild t) = false }))ᶜ := by
      ext f
      cases hft : f t <;> cases hfl : f (leftChild t) <;> cases hfr : f (rightChild t) <;>
        simp [hft, hfl, hfr]
    rw [hset]
    exact ((isOpen_eval_eq t true).inter
      ((isOpen_eval_eq (leftChild t) false).inter
        (isOpen_eval_eq (rightChild t) false))).isClosed_compl

/-- Todorčević's first-countable ZFC Corson non-Eberlein compactum `Space : Type`. -/
abbrev Space : Type :=
  { f : T → Bool // IsPath f }

instance instCompactSpaceSpace : CompactSpace Space :=
  isCompact_iff_compactSpace.1 isClosed_isPath.isCompact

/-- `Space` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `Space` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := inferInstance

/-- Clopen cone `{ x : Space | x.val t = true }`. -/
private def cone (t : T) : Set Space :=
  { x : Space | x.val t = true }

/-- Clopen slice `{ x : Space | x.val t = true ∧ x.val w = false }`. -/
private def slice (t w : T) : Set Space :=
  { x : Space | x.val t = true ∧ x.val w = false }

private theorem isClopen_cone (t : T) : IsClopen (cone t) := by
  have heval : Continuous (fun x : Space ↦ x.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact ⟨show IsClosed ((fun x : Space ↦ x.val t) ⁻¹' {true}) from
      (isClosed_discrete ({true} : Set Bool)).preimage heval,
    show IsOpen ((fun x : Space ↦ x.val t) ⁻¹' {true}) from
      (isOpen_discrete ({true} : Set Bool)).preimage heval⟩

private theorem isClopen_slice (t w : T) : IsClopen (slice t w) := by
  have heq : slice t w = cone t ∩ (cone w)ᶜ := by
    ext x
    simp only [slice, mem_ofPred_eq, cone, mem_inter_iff, mem_compl_iff, Bool.not_eq_true]
  rw [heq]
  exact (isClopen_cone t).inter (isClopen_cone w).compl

/-- Every cone `cone t` in `Space` is nonempty (extend `t` along `false^ω`). -/
private theorem cone_nonempty (t : T) : (cone t).Nonempty := by
  classical
  let extN : ℕ → T := fun n ↦ ⟨(t.val.1, t.val.2 ++ List.replicate n false), t.property⟩
  have hextN_mono : Monotone extN := by
    intro m n hmn
    refine Or.inl ⟨rfl, ?_⟩
    refine ⟨List.replicate (n - m) false, ?_⟩
    rw [List.append_assoc, ← List.replicate_add, Nat.add_sub_of_le hmn]
  let f : T → Bool := fun u ↦ decide (∃ n : ℕ, u ≤ extN n)
  have hf_path : IsPath f := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro u₁ u₂ h1 h2
      obtain ⟨n₁, hn1⟩ := of_decide_eq_true h1
      obtain ⟨n₂, hn2⟩ := of_decide_eq_true h2
      exact tree_comparable (hn1.trans (hextN_mono (le_max_left n₁ n₂)))
        (hn2.trans (hextN_mono (le_max_right n₁ n₂)))
    · intro u₁ u₂ h2 h12
      obtain ⟨n, hn⟩ := of_decide_eq_true h2
      exact decide_eq_true ⟨n, h12.trans hn⟩
    · exact decide_eq_true ⟨0, root_le _⟩
    · intro u hu
      obtain ⟨n, hn⟩ := of_decide_eq_true hu
      have hlt : u < extN (n + 1) := lt_of_le_of_lt hn (by
        refine lt_of_le_of_ne (hextN_mono (Nat.le_succ n)) fun heq ↦ ?_
        have := congrArg (fun x : T ↦ x.val.2.length) heq
        simp [extN] at this)
      rcases lt_imp_left_or_right_le hlt with hL | hR
      · exact Or.inl (decide_eq_true ⟨n + 1, hL⟩)
      · exact Or.inr (decide_eq_true ⟨n + 1, hR⟩)
  refine ⟨⟨f, hf_path⟩, decide_eq_true ⟨0, ?_⟩⟩
  have : extN 0 = t := Subtype.ext (Prod.ext rfl (by simp [extN]))
  rw [this]

/-- `Space` is nonempty. -/
theorem nonempty : Nonempty Space :=
  let ⟨x, _⟩ := cone_nonempty root
  ⟨x⟩

/-- The strict principal path `{ u : T | u < w }` for a limit node `w` (`w.val.2 = []`,
`w.val.1.Nonempty`). -/
private def strictPrincipal (w : T) (hw : w.val.2 = []) (hwne : w.val.1.Nonempty) : Space := by
  classical
  refine ⟨fun u ↦ decide (u < w), ?_, ?_, ?_, ?_⟩
  · intro u₁ u₂ h1 h2
    exact tree_comparable (of_decide_eq_true h1).le (of_decide_eq_true h2).le
  · intro u₁ u₂ h2 h12
    exact decide_eq_true (lt_of_le_of_lt h12 (of_decide_eq_true h2))
  · refine decide_eq_true (lt_of_le_of_ne (root_le w) fun hEq ↦ ?_)
    obtain ⟨x, hx⟩ := hwne
    have : x ∈ root.val.1 := hEq ▸ hx
    exact this
  · intro u hu
    rcases lt_imp_left_or_right_le (of_decide_eq_true hu) with hL | hR
    · left
      refine decide_eq_true (lt_of_le_of_ne hL fun hEq ↦ ?_)
      have hlen := congrArg (fun x : T ↦ x.val.2.length) hEq
      simp only [leftChild, List.length_append, List.length_cons, List.length_nil, zero_add, hw,
          Nat.add_eq_zero_iff, List.length_eq_zero_iff, one_ne_zero, and_false] at hlen
    · right
      refine decide_eq_true (lt_of_le_of_ne hR fun hEq ↦ ?_)
      have hlen := congrArg (fun x : T ↦ x.val.2.length) hEq
      simp only [rightChild, List.length_append, List.length_cons, List.length_nil, zero_add, hw,
          Nat.add_eq_zero_iff, List.length_eq_zero_iff, one_ne_zero, and_false] at hlen

private theorem strictPrincipal_apply (w : T) (hw : w.val.2 = []) (hwne : w.val.1.Nonempty)
    (u : T) : (strictPrincipal w hw hwne).val u = true ↔ u < w := by
  classical
  simp only [strictPrincipal, decide_eq_true_eq]

/-- Basic cylinder neighbourhood determined by a finite set of coordinates `S`. -/
private def cyl (x : Space) (S : Finset T) : Set Space :=
  { y : Space | ∀ t ∈ S, y.val t = x.val t }

private theorem isOpen_cyl (x : Space) (S : Finset T) : IsOpen (cyl x S) := by
  have heq : cyl x S = ⋂ t ∈ S, { y : Space | y.val t = x.val t } := by
    ext y; simp only [cyl, mem_ofPred_eq, mem_iInter]
  rw [heq]
  refine isOpen_biInter_finset fun t _ ↦ ?_
  have heval : Continuous (fun y : Space ↦ y.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact show IsOpen ((fun y : Space ↦ y.val t) ⁻¹' {x.val t}) from
    (isOpen_discrete ({x.val t} : Set Bool)).preimage heval

private theorem exists_cyl_subset {U : Set Space} (hUo : IsOpen U) {x : Space} (hxU : x ∈ U) :
    ∃ S : Finset T, cyl x S ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, rfl⟩ := hUo
  obtain ⟨S, u, hu, hSu⟩ := isOpen_pi_iff.1 hWo x.val hxU
  refine ⟨S, fun y hy ↦ hSu fun t ht ↦ ?_⟩
  change y.val t ∈ u t
  rw [hy t ht]
  exact (hu t ht).2

/-- Case 1 of `exists_lub_of_upperBound`: `⋃ t ∈ C, t.val.1` is attained by some `t₀ ∈ C`. -/
private theorem exists_lub_of_upperBound_max {x : Space} {u₀ : T}
    (hu₀ : ∀ t : T, x.val t = true → t ≤ u₀)
    (hSinit_of : ∀ s : T, (∀ t ∈ { t : T | x.val t = true }, t ≤ s) →
      IsInitSeg (⋃ t ∈ { t : T | x.val t = true }, t.val.1) s.val.1)
    {t₀ : T} (ht₀C : x.val t₀ = true)
    (ht₀S : t₀.val.1 = ⋃ t ∈ { t : T | x.val t = true }, t.val.1) :
    ∃ (w : T) (hw : w.val.2 = []) (hwne : w.val.1.Nonempty),
      x = strictPrincipal w hw hwne ∧
      ∀ s : T, (∀ t : T, x.val t = true → t ≤ s) → w ≤ s := by
  classical
  let C : Set T := { t : T | x.val t = true }
  have hCchain : ∀ s ∈ C, ∀ t ∈ C, s ≤ t ∨ t ≤ s := fun s hs t ht ↦ x.property.1 s t hs ht
  let S : Set OmegaOne := ⋃ t ∈ C, t.val.1
  have ht₀S : t₀.val.1 = S := ht₀S
  have hSA : S ⊆ statA := iUnion₂_subset fun t _ ↦ t.property.1
  have hScl : IsClosed S := ht₀S ▸ t₀.property.2
  -- Every `s` dominating `C` strictly enlarges `S` (since `x` has arbitrarily long words on `S`).
  have hstrict_dom : ∀ s : T, (∀ t ∈ C, t ≤ s) → S ≠ s.val.1 := by
    intro s hs hEq
    have hex_len : ∀ n : ℕ, ∃ t ∈ C, t.val.1 = S ∧ n ≤ t.val.2.length := by
      intro n
      induction n with
      | zero => exact ⟨t₀, ht₀C, ht₀S, Nat.zero_le _⟩
      | succ k ih =>
        obtain ⟨t, htC, htS, hklen⟩ := ih
        rcases x.property.2.2.2 t htC with hL | hR
        · exact ⟨leftChild t, hL, htS, by simp [leftChild]; omega⟩
        · exact ⟨rightChild t, hR, htS, by simp [rightChild]; omega⟩
    obtain ⟨t, htC, htS, hlen⟩ := hex_len (s.val.2.length + 1)
    rcases hs t htC with ⟨_, hw⟩ | ⟨_, hne, _⟩
    · have := hw.length_le; omega
    · exact hne (htS.trans hEq)
  have hinit0 := hSinit_of u₀ hu₀
  have hne0 := hstrict_dom u₀ hu₀
  obtain ⟨β, hβ⟩ := exists_isLeast_sdiff hinit0.1 hne0
  have hβA : β ∈ statA := u₀.property.1 hβ.1.1
  have hβgt : ∀ a ∈ S, a < β := fun a ha ↦ hinit0.2 a ha β hβ.1
  let w : T := extendSet S hSA hScl β hβA
  have hw_nil : w.val.2 = [] := rfl
  have hw_ne : w.val.1.Nonempty := ⟨β, mem_insert _ _⟩
  have hC_lt_w : ∀ t ∈ C, t < w := by
    intro t htC
    have hts : t.val.1 ⊆ S := subset_biUnion_of_mem (u := fun u : T ↦ u.val.1) htC
    by_cases htS : t.val.1 = S
    · have hpref : ListIsPrefixOf t.val.2 (code β) := by
        rcases hu₀ t htC with ⟨hEq, _⟩ | ⟨_, _, hcu⟩
        · exact False.elim (hne0 (htS.symm.trans hEq))
        · exact hcu β (htS.symm ▸ hβ)
      have hle := le_extendSet t β hβA (fun a ha ↦ hβgt a (hts ha)) hpref
      have hw_eq : extendSet t.val.1 t.property.1 t.property.2 β hβA = w :=
        Subtype.ext (Prod.ext (by simp only [extendSet, htS, w]) rfl)
      rw [hw_eq] at hle
      exact lt_of_le_of_ne hle fun hEq ↦ hβ.1.2 (by
        have : β ∈ t.val.1 := (congrArg (fun z : T ↦ z.val.1) hEq).symm ▸ mem_insert _ _
        exact hts this)
    · have hle_t0 : t ≤ t₀ := by
        rcases hCchain t htC t₀ ht₀C with h | h
        · exact h
        · rcases h with ⟨heq, _⟩ | ⟨hi, _, _⟩
          · exact False.elim (htS (heq.symm.trans ht₀S))
          · exact False.elim (htS (Subset.antisymm hts (ht₀S ▸ hi.1)))
      have ht0_lt_w : t₀ < w := by
        have hpref0 : ListIsPrefixOf t₀.val.2 (code β) := by
          rcases hu₀ t₀ ht₀C with ⟨hEq, _⟩ | ⟨_, _, hcu⟩
          · exact False.elim (hne0 (ht₀S.symm.trans hEq))
          · exact hcu β (ht₀S.symm ▸ hβ)
        have hle := le_extendSet t₀ β hβA (fun a ha ↦ hβgt a (ht₀S ▸ ha)) hpref0
        have hw_eq : extendSet t₀.val.1 t₀.property.1 t₀.property.2 β hβA = w :=
          Subtype.ext (Prod.ext (by simp only [extendSet, ht₀S, w]) rfl)
        rw [hw_eq] at hle
        exact lt_of_le_of_ne hle fun hEq ↦ hβ.1.2 (by
          have : β ∈ t₀.val.1 := (congrArg (fun z : T ↦ z.val.1) hEq).symm ▸ mem_insert _ _
          exact show β ∈ S from ht₀S ▸ this)
      exact lt_of_le_of_lt hle_t0 ht0_lt_w
  have hx_eq : x = strictPrincipal w hw_nil hw_ne := by
    apply Subtype.ext
    funext u
    cases hxu : x.val u <;> cases hsw : (strictPrincipal w hw_nil hw_ne).val u
    · rfl
    · exfalso
      have huw : u < w := (strictPrincipal_apply w hw_nil hw_ne u).1 hsw
      -- `u.val.1 ⊆ S`, since `β ∈ u.val.1` would force `u = w`.
      have hus : u.val.1 ⊆ S := by
        intro a hau
        have haw : a ∈ w.val.1 := by
          rcases huw.le with ⟨h, _⟩ | ⟨hi, _, _⟩
          · exact h ▸ hau
          · exact hi.1 hau
        rcases mem_insert_iff.1 haw with haβ | haS
        · exfalso
          rw [haβ] at hau
          rcases huw.le with ⟨hEq, hwpre⟩ | ⟨hi, hne, _⟩
          · have : u.val.2 = [] := List.eq_nil_of_length_eq_zero
              (Nat.eq_zero_of_le_zero (by simpa [w, extendSet] using hwpre.length_le))
            exact huw.ne (Subtype.ext (Prod.ext hEq this))
          · have hsubS : S ⊆ u.val.1 := fun z hzS ↦ by
              by_contra hzu
              exact lt_asymm (hβgt z hzS) (hi.2 β hau z ⟨mem_insert_of_mem β hzS, hzu⟩)
            exact hne (Subset.antisymm hi.1 (insert_subset hau hsubS))
        · exact haS
      -- Pick `t ∈ C` with `t.val.1 = S` and `t.val.2.length ≥ u.val.2.length`.
      have hex_t : ∃ t ∈ C, t.val.1 = S ∧ u.val.2.length ≤ t.val.2.length := by
        have aux : ∀ n : ℕ, ∃ t ∈ C, t.val.1 = S ∧ n ≤ t.val.2.length := by
          intro n
          induction n with
          | zero => exact ⟨t₀, ht₀C, ht₀S, Nat.zero_le _⟩
          | succ k ih =>
            obtain ⟨t, htC, htS, hklen⟩ := ih
            rcases x.property.2.2.2 t htC with hL | hR
            · exact ⟨leftChild t, hL, htS, by simp [leftChild]; omega⟩
            · exact ⟨rightChild t, hR, htS, by simp [rightChild]; omega⟩
        exact aux u.val.2.length
      obtain ⟨t, htC, htS, hlen⟩ := hex_t
      rcases tree_comparable huw.le (hC_lt_w t htC).le with hut | htu
      · exact Bool.false_ne_true (hxu.symm.trans (x.property.2.1 u t htC hut))
      · rcases htu with ⟨hEq, hwpre⟩ | ⟨hi, hne, _⟩
        · have hEqw := List.IsPrefix.eq_of_length hwpre (le_antisymm hwpre.length_le hlen)
          have : u = t := Subtype.ext (Prod.ext hEq.symm hEqw.symm)
          exact Bool.false_ne_true (hxu.symm.trans (this ▸ htC))
        · exact hne (Subset.antisymm hi.1 (htS ▸ hus))
    · exact False.elim (Bool.false_ne_true
        (hsw.symm.trans ((strictPrincipal_apply w hw_nil hw_ne u).2 (hC_lt_w u hxu))))
    · rfl
  refine ⟨w, hw_nil, hw_ne, hx_eq, fun s hs ↦ ?_⟩
  have hinit_s := hSinit_of s hs
  have hne_s := hstrict_dom s hs
  obtain ⟨β', hβ'⟩ := exists_isLeast_sdiff hinit_s.1 hne_s
  -- Show `code β' = code β`, hence `β' = β`.
  have hcode_eq : code β' = code β := by
    funext k
    have hex_k : ∃ t ∈ C, t.val.1 = S ∧ k < t.val.2.length := by
      have aux : ∀ n : ℕ, ∃ t ∈ C, t.val.1 = S ∧ n ≤ t.val.2.length := by
        intro n
        induction n with
        | zero => exact ⟨t₀, ht₀C, ht₀S, Nat.zero_le _⟩
        | succ m ih =>
          obtain ⟨t, htC, htS, hmlen⟩ := ih
          rcases x.property.2.2.2 t htC with hL | hR
          · exact ⟨leftChild t, hL, htS, by simp [leftChild]; omega⟩
          · exact ⟨rightChild t, hR, htS, by simp [rightChild]; omega⟩
      exact aux (k + 1)
    obtain ⟨t, htC, htS, hklt⟩ := hex_k
    have h1 : code β' k = t.val.2[k] := by
      rcases hs t htC with ⟨hEq, _⟩ | ⟨_, _, hcs⟩
      · exact False.elim (hne_s (htS.symm.trans hEq))
      · exact hcs β' (htS.symm ▸ hβ') ⟨k, hklt⟩
    have h2 : code β k = t.val.2[k] := by
      rcases hu₀ t htC with ⟨hEq, _⟩ | ⟨_, _, hcu⟩
      · exact False.elim (hne0 (htS.symm.trans hEq))
      · exact hcu β (htS.symm ▸ hβ) ⟨k, hklt⟩
    exact h1.trans h2.symm
  have hβ_eq : β' = β := code_injective hcode_eq
  rw [hβ_eq] at hβ'
  have hw_sub : insert β S ⊆ s.val.1 := insert_subset hβ'.1.1 hinit_s.1
  by_cases hEq : insert β S = s.val.1
  · exact Or.inl ⟨hEq, List.nil_prefix⟩
  · refine Or.inr ⟨⟨hw_sub, fun a ha b hb ↦ ?_⟩, hEq, fun _ _ ↦ listIsPrefixOf_nil _⟩
    rcases mem_insert_iff.1 ha with haβ | haS
    · subst haβ
      have hnotS : b ∉ S := fun h ↦ hb.2 (mem_insert_of_mem a h)
      have hne_b : b ≠ a := fun h ↦ hb.2 (h ▸ mem_insert _ _)
      exact lt_of_le_of_ne (hβ'.2 ⟨hb.1, hnotS⟩) hne_b.symm
    · exact hinit_s.2 a haS b ⟨hb.1, fun h ↦ hb.2 (mem_insert_of_mem β h)⟩

/-- Case 2 of `exists_lub_of_upperBound`: `⋃ t ∈ C, t.val.1` has no maximum among `t ∈ C`. -/
private theorem exists_lub_of_upperBound_limit {x : Space} {u₀ : T}
    (hu₀ : ∀ t : T, x.val t = true → t ≤ u₀)
    (hSinit_of : ∀ s : T, (∀ t ∈ { t : T | x.val t = true }, t ≤ s) →
      IsInitSeg (⋃ t ∈ { t : T | x.val t = true }, t.val.1) s.val.1)
    (hmaxS : ∀ t ∈ { t : T | x.val t = true },
      t.val.1 ≠ ⋃ u ∈ { t : T | x.val t = true }, u.val.1) :
    ∃ (w : T) (hw : w.val.2 = []) (hwne : w.val.1.Nonempty),
      x = strictPrincipal w hw hwne ∧
      ∀ s : T, (∀ t : T, x.val t = true → t ≤ s) → w ≤ s := by
  classical
  let C : Set T := { t : T | x.val t = true }
  have hCchain : ∀ s ∈ C, ∀ t ∈ C, s ≤ t ∨ t ≤ s := fun s hs t ht ↦ x.property.1 s t hs ht
  let S : Set OmegaOne := ⋃ t ∈ C, t.val.1
  have hSA : S ⊆ statA := iUnion₂_subset fun t _ ↦ t.property.1
  have hSne : S.Nonempty := by
    have hne0 : ∃ t ∈ C, t.val.1.Nonempty := by
      by_contra hall
      push Not at hall
      have hSemp : S = ∅ := by
        ext a; simp only [S, mem_iUnion, mem_empty_iff_false, iff_false, not_exists]
        intro t htC hat
        rw [hall t htC] at hat
        exact hat
      exact hmaxS root x.property.2.2.1 hSemp.symm
    obtain ⟨t, htC, a, hat⟩ := hne0
    exact ⟨a, mem_iUnion₂.2 ⟨t, htC, hat⟩⟩
  have hSbdd : BddAbove S := chain_bddAbove_sUnion hCchain
  let δ : OmegaOne := sSup S
  have hS_noMax : ∀ a ∈ S, ∃ b ∈ S, a < b := by
    intro a ha
    obtain ⟨t, htC, hat⟩ := mem_iUnion₂.1 ha
    have hts : t.val.1 ⊆ S := subset_biUnion_of_mem (u := fun u : T ↦ u.val.1) htC
    obtain ⟨b, hbS, hbt⟩ : (S \ t.val.1).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      exact hmaxS t htC (Subset.antisymm hts hempty)
    have hinit_t : IsInitSeg t.val.1 S := ⟨hts, fun p hp q hq ↦ by
      obtain ⟨u, huC, hqu⟩ := mem_iUnion₂.1 hq.1
      rcases hCchain t htC u huC with h | h
      · rcases h with ⟨heq, _⟩ | ⟨hi, _, _⟩
        · exact False.elim (hq.2 (heq.symm ▸ hqu))
        · exact hi.2 p hp q ⟨hqu, hq.2⟩
      · rcases h with ⟨heq, _⟩ | ⟨hi, _, _⟩
        · exact False.elim (hq.2 (heq ▸ hqu))
        · exact False.elim (hq.2 (hi.1 hqu))⟩
    exact ⟨b, hbS, hinit_t.2 a hat b ⟨hbS, hbt⟩⟩
  have hδ_gt : ∀ a ∈ S, a < δ := fun a ha ↦ by
    obtain ⟨b, hbS, hab⟩ := hS_noMax a ha
    exact lt_of_lt_of_le hab (le_csSup hSbdd hbS)
  have hδ_cl : δ ∈ closure S := (isLUB_csSup hSne hSbdd).mem_closure hSne
  have hδ_in_dom : ∀ s : T, (∀ t ∈ C, t ≤ s) → δ ∈ s.val.1 := fun s hs ↦
    s.property.2.closure_eq ▸ closure_mono (hSinit_of s hs).1 hδ_cl
  have hδA : δ ∈ statA := u₀.property.1 (hδ_in_dom u₀ hu₀)
  have hcl_ins : IsClosed (insert δ S) := by
    rw [← closure_subset_iff_isClosed]
    intro lam hlam
    rcases lt_trichotomy lam δ with hlt | rfl | hgt
    · obtain ⟨y, hyS, hlamy⟩ := exists_lt_of_lt_csSup hSne hlt
      obtain ⟨t, htC, hyt⟩ := mem_iUnion₂.1 hyS
      have hEq : insert δ S ∩ Iio y = t.val.1 ∩ Iio y := by
        ext z
        simp only [mem_inter_iff, mem_Iio, mem_insert_iff]
        constructor
        · rintro ⟨rfl | hzS, hzy⟩
          · exact False.elim (lt_asymm hzy (hδ_gt y hyS))
          · obtain ⟨u, huC, hzu⟩ := mem_iUnion₂.1 hzS
            rcases hCchain u huC t htC with h | h
            · rcases h with ⟨heq, _⟩ | ⟨hi, _, _⟩
              · exact ⟨heq ▸ hzu, hzy⟩
              · exact ⟨hi.1 hzu, hzy⟩
            · rcases h with ⟨heq, _⟩ | ⟨hi, _, _⟩
              · exact ⟨heq.symm ▸ hzu, hzy⟩
              · by_cases hzt : z ∈ t.val.1
                · exact ⟨hzt, hzy⟩
                · exact False.elim (lt_asymm hzy (hi.2 y hyt z ⟨hzu, hzt⟩))
        · rintro ⟨hzt, hzy⟩
          exact ⟨Or.inr (mem_iUnion₂.2 ⟨t, htC, hzt⟩), hzy⟩
      have hlamt : lam ∈ closure t.val.1 := by
        rw [mem_closure_iff]
        intro O hOo hlamO
        obtain ⟨z, ⟨hzO, hzy⟩, hzins⟩ :=
          mem_closure_iff.1 hlam (O ∩ Iio y) (hOo.inter isOpen_Iio) ⟨hlamO, hlamy⟩
        have hzt : z ∈ t.val.1 ∩ Iio y := hEq ▸ (⟨hzins, hzy⟩ : z ∈ insert δ S ∩ Iio y)
        exact ⟨z, hzO, hzt.1⟩
      exact Or.inr (mem_iUnion₂.2 ⟨t, htC, t.property.2.closure_eq ▸ hlamt⟩)
    · exact Or.inl rfl
    · exfalso
      obtain ⟨z, hzgt, hzins⟩ := mem_closure_iff.1 hlam (Ioi δ) isOpen_Ioi hgt
      rcases mem_insert_iff.1 hzins with rfl | hzS
      · exact lt_irrefl δ hzgt
      · exact not_lt_of_ge (le_csSup hSbdd hzS) hzgt
  let w : T := ⟨(insert δ S, []), insert_subset hδA hSA, hcl_ins⟩
  have hw_nil : w.val.2 = [] := rfl
  have hw_ne : w.val.1.Nonempty := ⟨δ, mem_insert _ _⟩
  have hC_lt_w : ∀ t ∈ C, t < w := by
    intro t htC
    have hts : t.val.1 ⊆ S := subset_biUnion_of_mem (u := fun u : T ↦ u.val.1) htC
    have hinit_t : IsInitSeg t.val.1 (insert δ S) := by
      refine ⟨hts.trans (subset_insert _ _), fun a hat b hb ↦ ?_⟩
      rcases mem_insert_iff.1 hb.1 with rfl | hbS
      · exact hδ_gt a (hts hat)
      · obtain ⟨u, huC, hbu⟩ := mem_iUnion₂.1 hbS
        rcases hCchain t htC u huC with h | h
        · rcases h with ⟨heq, _⟩ | ⟨hi, _, _⟩
          · exact False.elim (hb.2 (heq.symm ▸ hbu))
          · exact hi.2 a hat b ⟨hbu, hb.2⟩
        · rcases h with ⟨heq, _⟩ | ⟨hi, _, _⟩
          · exact False.elim (hb.2 (heq ▸ hbu))
          · exact False.elim (hb.2 (hi.1 hbu))
    have hne_tw : t.val.1 ≠ insert δ S := fun hEq ↦
      (hδ_gt δ (hts (hEq ▸ mem_insert _ _))).false
    refine lt_of_le_of_ne (Or.inr ⟨hinit_t, hne_tw, fun β hβ ↦ ?_⟩)
      (fun hEq ↦ hne_tw (congrArg (fun z : T ↦ z.val.1) hEq))
    have hinit_w : IsInitSeg (insert δ S) u₀.val.1 := by
      refine ⟨insert_subset (hδ_in_dom u₀ hu₀) (hSinit_of u₀ hu₀).1, fun a ha b hb ↦ ?_⟩
      rcases mem_insert_iff.1 ha with rfl | haS
      · by_contra hle
        have hlt : b < δ := lt_of_le_of_ne (not_lt.1 hle) fun h ↦ hb.2 (h ▸ mem_insert _ _)
        obtain ⟨y, hyS, hby⟩ := exists_lt_of_lt_csSup hSne hlt
        have hbnotS : b ∉ S := fun h ↦ hb.2 (mem_insert_of_mem δ h)
        exact lt_asymm hby ((hSinit_of u₀ hu₀).2 y hyS b ⟨hb.1, hbnotS⟩)
      · exact (hSinit_of u₀ hu₀).2 a haS b ⟨hb.1, fun h ↦ hb.2 (mem_insert_of_mem δ h)⟩
    have hβu := isLeast_sdiff_of_isInitSeg hinit_t hinit_w hβ
    rcases hu₀ t htC with ⟨hEq, _⟩ | ⟨_, _, hcu⟩
    · exact False.elim (hne_tw (Subset.antisymm hinit_t.1 (hEq ▸ hinit_w.1)))
    · exact hcu β hβu
  have hx_eq : x = strictPrincipal w hw_nil hw_ne := by
    apply Subtype.ext
    funext u
    cases hxu : x.val u <;> cases hsw : (strictPrincipal w hw_nil hw_ne).val u
    · rfl
    · exfalso
      have huw : u < w := (strictPrincipal_apply w hw_nil hw_ne u).1 hsw
      have hus : u.val.1 ⊆ S := by
        intro a hau
        have haw : a ∈ w.val.1 := by
          rcases huw.le with ⟨h, _⟩ | ⟨hi, _, _⟩
          · exact h ▸ hau
          · exact hi.1 hau
        rcases mem_insert_iff.1 haw with haδ | haS
        · exfalso
          rw [haδ] at hau
          rcases huw.le with ⟨hEq, hwpre⟩ | ⟨hi, hne, _⟩
          · have : u.val.2 = [] := List.eq_nil_of_length_eq_zero
              (Nat.eq_zero_of_le_zero (by simpa [w] using hwpre.length_le))
            exact huw.ne (Subtype.ext (Prod.ext hEq this))
          · have hsubS : S ⊆ u.val.1 := fun z hzS ↦ by
              by_contra hzu
              exact lt_asymm (hδ_gt z hzS) (hi.2 δ hau z ⟨mem_insert_of_mem δ hzS, hzu⟩)
            exact hne (Subset.antisymm hi.1 (insert_subset hau hsubS))
        · exact haS
      -- `u.val.1` is closed in `ω₁` and `⊆ S`, so it is bounded strictly below `δ`.
      have hubd : ∃ y ∈ S, ∀ a ∈ u.val.1, a < y := by
        by_cases hune : u.val.1.Nonempty
        · have hsup_in : sSup u.val.1 ∈ u.val.1 := by
            obtain ⟨M, hM⟩ := bddAbove_of_good u.property.1 u.property.2
            have hcomp : IsCompact u.val.1 :=
              (OmegaOne.isCompact_Iic M).of_isClosed_subset u.property.2 fun a ha ↦ hM ha
            obtain ⟨m, hm, hmax⟩ := hcomp.exists_isGreatest hune
            have hEq : sSup u.val.1 = m := csSup_eq_of_forall_le_of_forall_lt_exists_gt hune
              (fun a ha ↦ hmax ha) (fun c hc ↦ ⟨m, hm, hc⟩)
            exact hEq ▸ hm
          obtain ⟨y, hyS, hygt⟩ := hS_noMax (sSup u.val.1) (hus hsup_in)
          exact ⟨y, hyS, fun a ha ↦
            lt_of_le_of_lt (le_csSup (bddAbove_of_good u.property.1 u.property.2) ha) hygt⟩
        · obtain ⟨y, hyS⟩ := hSne
          exact ⟨y, hyS, fun a ha ↦ False.elim (hune ⟨a, ha⟩)⟩
      obtain ⟨y, hyS, hygt⟩ := hubd
      obtain ⟨t, htC, hyt⟩ := mem_iUnion₂.1 hyS
      rcases tree_comparable huw.le (hC_lt_w t htC).le with hut | htu
      · exact Bool.false_ne_true (hxu.symm.trans (x.property.2.1 u t htC hut))
      · have hyu : y ∈ u.val.1 := by
          rcases htu with ⟨h, _⟩ | ⟨hi, _, _⟩
          · exact h ▸ hyt
          · exact hi.1 hyt
        exact lt_irrefl y (hygt y hyu)
    · exact False.elim (Bool.false_ne_true
        (hsw.symm.trans ((strictPrincipal_apply w hw_nil hw_ne u).2 (hC_lt_w u hxu))))
    · rfl
  refine ⟨w, hw_nil, hw_ne, hx_eq, fun s hs ↦ ?_⟩
  have hinit_s := hSinit_of s hs
  have hδs : δ ∈ s.val.1 := hδ_in_dom s hs
  have hw_sub : insert δ S ⊆ s.val.1 := insert_subset hδs hinit_s.1
  by_cases hEq : insert δ S = s.val.1
  · exact Or.inl ⟨hEq, List.nil_prefix⟩
  · refine Or.inr ⟨⟨hw_sub, fun a ha b hb ↦ ?_⟩, hEq, fun _ _ ↦ listIsPrefixOf_nil _⟩
    rcases mem_insert_iff.1 ha with rfl | haS
    · by_contra hle
      have hlt : b < δ := lt_of_le_of_ne (not_lt.1 hle) fun h ↦ hb.2 (h ▸ mem_insert _ _)
      obtain ⟨y, hyS, hby⟩ := exists_lt_of_lt_csSup hSne hlt
      have hbnotS : b ∉ S := fun h ↦ hb.2 (mem_insert_of_mem δ h)
      exact lt_asymm hby (hinit_s.2 y hyS b ⟨hb.1, hbnotS⟩)
    · exact hinit_s.2 a haS b ⟨hb.1, fun h ↦ hb.2 (mem_insert_of_mem δ h)⟩

/-- Every path `x : Space` that has an upper bound in `T` equals `strictPrincipal w` for a unique
least upper bound `w` (which satisfies `w.val.2 = []` and `w.val.1.Nonempty`). -/
private theorem exists_lub_of_upperBound {x : Space} {u₀ : T}
    (hu₀ : ∀ t : T, x.val t = true → t ≤ u₀) :
    ∃ (w : T) (hw : w.val.2 = []) (hwne : w.val.1.Nonempty),
      x = strictPrincipal w hw hwne ∧
      ∀ s : T, (∀ t : T, x.val t = true → t ≤ s) → w ≤ s := by
  classical
  let C : Set T := { t : T | x.val t = true }
  let S : Set OmegaOne := ⋃ t ∈ C, t.val.1
  have hSinit_of : ∀ s : T, (∀ t ∈ C, t ≤ s) → IsInitSeg S s.val.1 := by
    intro s hs
    refine ⟨iUnion₂_subset fun t ht ↦ ?_, fun a ha b hb ↦ ?_⟩
    · rcases hs t ht with ⟨h, _⟩ | ⟨hi, _, _⟩
      · exact h.subset
      · exact hi.1
    · obtain ⟨t, htC, hat⟩ := mem_iUnion₂.1 ha
      have hbt : b ∉ t.val.1 := fun h ↦ hb.2 (mem_iUnion₂.2 ⟨t, htC, h⟩)
      rcases hs t htC with ⟨h, _⟩ | ⟨hi, _, _⟩
      · exact False.elim (hbt (h.symm ▸ hb.1))
      · exact hi.2 a hat b ⟨hb.1, hbt⟩
  by_cases hmaxS : ∃ t₀ ∈ C, t₀.val.1 = S
  · obtain ⟨t₀, ht₀C, ht₀S⟩ := hmaxS
    exact exists_lub_of_upperBound_max hu₀ hSinit_of ht₀C ht₀S
  · push Not at hmaxS
    exact exists_lub_of_upperBound_limit hu₀ hSinit_of hmaxS

/-- Canonical open neighbourhood dichotomy in `Space`: every open neighbourhood of `x : Space`
contains either a cone `cone t` (`x.val t = true`), or (when `x = strictPrincipal w`) a slice
`slice t w` (`t < w`). -/
private theorem path_canonical_nhd {U : Set Space} (hUo : IsOpen U) {x : Space} (hxU : x ∈ U) :
    (∃ t : T, x.val t = true ∧ cone t ⊆ U) ∨
    (∃ (w t : T) (hw : w.val.2 = []) (hwne : w.val.1.Nonempty),
      x = strictPrincipal w hw hwne ∧ t < w ∧ slice t w ⊆ U) := by
  classical
  obtain ⟨S, hSU⟩ := exists_cyl_subset hUo hxU
  let S_true : Finset T := S.filter fun s ↦ x.val s = true
  let S_false : Finset T := S.filter fun s ↦ x.val s = false
  let S_notDom : Finset T := S_false.filter fun s ↦ ∃ u : T, x.val u = true ∧ ¬(u ≤ s)
  let pickU : T → T := fun s ↦
    if h : ∃ u : T, x.val u = true ∧ ¬(u ≤ s) then Classical.choose h else root
  have hpickU_mem : ∀ s : T, x.val (pickU s) = true := fun s ↦ by
    dsimp only [pickU]
    split_ifs with h
    · exact (Classical.choose_spec h).1
    · exact x.property.2.2.1
  let F : Finset T := insert root (S_true ∪ S_notDom.image pickU)
  have hF_true : ∀ u ∈ F, x.val u = true := by
    intro u hu
    rcases Finset.mem_insert.1 hu with rfl | hu'
    · exact x.property.2.2.1
    · rcases Finset.mem_union.1 hu' with h1 | h2
      · exact (Finset.mem_filter.1 h1).2
      · obtain ⟨s, _, rfl⟩ := Finset.mem_image.1 h2
        exact hpickU_mem s
  -- `F` is a nonempty finite chain in `T`, so it has a maximum `t₀`.
  have hex_max : ∀ (G : Finset T), G.Nonempty → (∀ u ∈ G, x.val u = true) →
      ∃ t₀ ∈ G, ∀ u ∈ G, u ≤ t₀ := by
    intro G
    refine Finset.induction_on G (by simp) ?_
    intro a G ha ih _ hGtrue
    rcases G.eq_empty_or_nonempty with rfl | hGne
    · exact ⟨a, Finset.mem_singleton_self a, fun u hu ↦ (Finset.mem_singleton.1 hu) ▸ le_rfl⟩
    · obtain ⟨m, hmG, hmmax⟩ := ih hGne fun u hu ↦ hGtrue u (Finset.mem_insert_of_mem hu)
      rcases x.property.1 a m (hGtrue a (Finset.mem_insert_self a G))
          (hGtrue m (Finset.mem_insert_of_mem hmG)) with ham | hma
      · refine ⟨m, Finset.mem_insert_of_mem hmG, fun u hu ↦ ?_⟩
        rcases Finset.mem_insert.1 hu with rfl | huG
        · exact ham
        · exact hmmax u huG
      · refine ⟨a, Finset.mem_insert_self a G, fun u hu ↦ ?_⟩
        rcases Finset.mem_insert.1 hu with rfl | huG
        · exact le_rfl
        · exact (hmmax u huG).trans hma
  obtain ⟨t₀, ht₀F, ht₀max⟩ := hex_max F ⟨root, Finset.mem_insert_self _ _⟩ hF_true
  have ht₀x : x.val t₀ = true := hF_true t₀ ht₀F
  by_cases hdom : ∃ s ∈ S_false, ∀ u : T, x.val u = true → u ≤ s
  · obtain ⟨s₀, _, hs₀dom⟩ := hdom
    obtain ⟨w, hw_nil, hw_ne, hx_eq, hw_lub⟩ := exists_lub_of_upperBound hs₀dom
    have ht₀w : t₀ < w := by
      have : (strictPrincipal w hw_nil hw_ne).val t₀ = true := hx_eq ▸ ht₀x
      exact (strictPrincipal_apply w hw_nil hw_ne t₀).1 this
    refine Or.inr ⟨w, t₀, hw_nil, hw_ne, hx_eq, ht₀w, fun D hD ↦ hSU fun s hsS ↦ ?_⟩
    cases hxs : x.val s
    · by_cases hsd : ∀ u : T, x.val u = true → u ≤ s
      · exact Bool.eq_false_iff.2 fun hDs ↦
          Bool.false_ne_true (hD.2.symm.trans (D.property.2.1 w s hDs (hw_lub s hsd)))
      · push Not at hsd
        have hsnd : s ∈ S_notDom := Finset.mem_filter.2 ⟨Finset.mem_filter.2 ⟨hsS, hxs⟩, hsd⟩
        have hple : pickU s ≤ t₀ := ht₀max _ (Finset.mem_insert_of_mem (Finset.mem_union_right _
          (Finset.mem_image.2 ⟨s, hsnd, rfl⟩)))
        have hnotle : ¬(pickU s ≤ s) := by
          dsimp only [pickU]
          rw [dite_eq_left_of_eq_true (eq_true hsd)]
          exact (Classical.choose_spec hsd).2
        exact Bool.eq_false_iff.2 fun hDs ↦ by
          have hDp : D.val (pickU s) = true := D.property.2.1 (pickU s) t₀ hD.1 hple
          rcases D.property.1 (pickU s) s hDp hDs with hle | hle
          · exact hnotle hle
          · exact Bool.false_ne_true
              (hxs.symm.trans (x.property.2.1 s (pickU s) (hpickU_mem s) hle))
    · have hsle : s ≤ t₀ := ht₀max s (Finset.mem_insert_of_mem (Finset.mem_union_left _
        (Finset.mem_filter.2 ⟨hsS, hxs⟩)))
      exact D.property.2.1 s t₀ hD.1 hsle
  · push Not at hdom
    refine Or.inl ⟨t₀, ht₀x, fun D hD ↦ hSU fun s hsS ↦ ?_⟩
    cases hxs : x.val s
    · have hsd : ∃ u : T, x.val u = true ∧ ¬(u ≤ s) :=
        hdom s (Finset.mem_filter.2 ⟨hsS, hxs⟩)
      have hsnd : s ∈ S_notDom := Finset.mem_filter.2 ⟨Finset.mem_filter.2 ⟨hsS, hxs⟩, hsd⟩
      have hple : pickU s ≤ t₀ := ht₀max _ (Finset.mem_insert_of_mem (Finset.mem_union_right _
        (Finset.mem_image.2 ⟨s, hsnd, rfl⟩)))
      have hnotle : ¬(pickU s ≤ s) := by
        dsimp only [pickU]
        rw [dite_eq_left_of_eq_true (eq_true hsd)]
        exact (Classical.choose_spec hsd).2
      exact Bool.eq_false_iff.2 fun hDs ↦ by
        have hDp : D.val (pickU s) = true := D.property.2.1 (pickU s) t₀ hD hple
        rcases D.property.1 (pickU s) s hDp hDs with hle | hle
        · exact hnotle hle
        · exact Bool.false_ne_true (hxs.symm.trans (x.property.2.1 s (pickU s) (hpickU_mem s) hle))
    · have hsle : s ≤ t₀ := ht₀max s (Finset.mem_insert_of_mem (Finset.mem_union_left _
        (Finset.mem_filter.2 ⟨hsS, hxs⟩)))
      exact D.property.2.1 s t₀ hD hsle

/-- `Space` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology Space := by
  classical
  refine ⟨fun x ↦ ?_⟩
  let C : Set T := { t : T | x.val t = true }
  have hCc : C.Countable := chain_countable fun s hs t ht ↦ x.property.1 s t hs ht
  have hCne : C.Nonempty := ⟨root, x.property.2.2.1⟩
  have : Countable C := hCc.to_subtype
  have : Nonempty C := hCne.to_subtype
  by_cases hub : ∃ u₀ : T, ∀ t : T, x.val t = true → t ≤ u₀
  · obtain ⟨u₀, hu₀⟩ := hub
    obtain ⟨w, hw_nil, hw_ne, hx_eq, hw_lub⟩ := exists_lub_of_upperBound hu₀
    have hbasis : (𝓝 x).HasBasis (fun _ : C ↦ True) (fun t : C ↦ slice t.val w) := by
      refine ⟨fun U ↦ ?_⟩
      constructor
      · intro hU
        obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
        rcases path_canonical_nhd hVo hxV with ⟨t, hxt, htV⟩ |
            ⟨w', t, hw', hwne', hx_eq', htw', hswV⟩
        · exact ⟨⟨t, hxt⟩, trivial, fun D hD ↦ hVU (htV hD.1)⟩
        · have hw_eq : w' = w := by
            have hwle : w ≤ w' := hw_lub w' fun u hu ↦ by
              have : (strictPrincipal w' hw' hwne').val u = true := hx_eq' ▸ hu
              exact ((strictPrincipal_apply w' hw' hwne' u).1 this).le
            by_contra hne
            have hlt : w < w' := lt_of_le_of_ne hwle (Ne.symm hne)
            have hw_in : (strictPrincipal w' hw' hwne').val w = true :=
              (strictPrincipal_apply w' hw' hwne' w).2 hlt
            have hxw : (strictPrincipal w hw_nil hw_ne).val w = true := by
              rw [← hx_eq, hx_eq']; exact hw_in
            exact ((strictPrincipal_apply w hw_nil hw_ne w).1 hxw).ne rfl
          subst hw_eq
          have hxt : x.val t = true := hx_eq' ▸ (strictPrincipal_apply w' hw' hwne' t).2 htw'
          exact ⟨⟨t, hxt⟩, trivial, hswV.trans hVU⟩
      · rintro ⟨t, -, hsub⟩
        have hxw : x.val w = false := by
          rw [hx_eq]
          exact Bool.eq_false_iff.2 fun h ↦ ((strictPrincipal_apply w hw_nil hw_ne w).1 h).ne rfl
        exact mem_of_superset ((isClopen_slice t.val w).isOpen.mem_nhds ⟨t.property, hxw⟩) hsub
    exact hbasis.isCountablyGenerated
  · have hbasis : (𝓝 x).HasBasis (fun _ : C ↦ True) (fun t : C ↦ cone t.val) := by
      refine ⟨fun U ↦ ?_⟩
      constructor
      · intro hU
        obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
        rcases path_canonical_nhd hVo hxV with ⟨t, hxt, htV⟩ |
            ⟨w', _, hw', hwne', hx_eq', _, _⟩
        · exact ⟨⟨t, hxt⟩, trivial, htV.trans hVU⟩
        · exfalso
          apply hub
          refine ⟨w', fun u hu ↦ ?_⟩
          have : (strictPrincipal w' hw' hwne').val u = true := hx_eq' ▸ hu
          exact ((strictPrincipal_apply w' hw' hwne' u).1 this).le
      · rintro ⟨t, -, hsub⟩
        exact mem_of_superset ((isClopen_cone t.val).isOpen.mem_nhds t.property) hsub
    exact hbasis.isCountablyGenerated

/-- `Space` is Corson compact. -/
theorem corsonCompactSpace : CorsonCompactSpace Space := by
  refine ⟨⟨inferInstance, inferInstance, T, fun f t ↦ if f.val t then (1 : ℝ) else 0, ?_, ?_⟩⟩
  · have hcont : Continuous (fun f : Space ↦ fun t : T ↦ if f.val t then (1 : ℝ) else 0) := by
      refine continuous_pi fun t ↦ ?_
      have heval : Continuous (fun f : Space ↦ f.val t) :=
        (continuous_apply t).comp continuous_subtypeVal
      have hbool : Continuous (fun b : Bool ↦ if b then (1 : ℝ) else 0) :=
        continuous_of_discreteTopology
      exact hbool.comp heval
    have hinj : Injective (fun f : Space ↦ fun t : T ↦ if f.val t then (1 : ℝ) else 0) := by
      intro f g hfg
      apply Subtype.ext
      funext t
      have ht := congrFun hfg t
      cases hf : f.val t <;> cases hg : g.val t <;> simp [hf, hg] at ht ⊢
    exact (hcont.isClosedEmbedding hinj).isEmbedding
  · intro f
    have hsupp : { t : T | (if f.val t then (1 : ℝ) else 0) ≠ 0 } = { t : T | f.val t = true } := by
      ext t; cases h : f.val t <;> simp [h]
    rw [hsupp]
    exact chain_countable fun s hs t ht ↦ f.property.1 s t hs ht

/-! ### Section 4: `Space` is not Eberlein compact -/

section NotEberlein

/-- A valid rational window `(p₁, p₂, q₂, q₁, σ)` with `0 < p₁ < p₂ < q₂ < q₁`. -/
private abbrev RatWindow : Type :=
  { c : ℚ × ℚ × ℚ × ℚ × Bool //
    0 < c.1 ∧ c.1 < c.2.1 ∧ c.2.1 < c.2.2.1 ∧ c.2.2.1 < c.2.2.2.1 }

private theorem nonempty_ratWindow : Nonempty RatWindow :=
  ⟨⟨(1, 2, 3, 4, true), by norm_num⟩⟩

/-- From an embedding `e : Space → (Γ → ℝ)` into `c₀(Γ)`, extract a `σ`-point-finite
`T₀`-separating family of clopen sets `V γ n`. -/
private theorem exists_clopen_family_of_eberlein {Γ : Type} {e : Space → (Γ → ℝ)}
    (he : IsEmbedding e) (hc0 : ∀ (x : Space) (ε : ℝ), 0 < ε → { γ : Γ | ε ≤ |e x γ| }.Finite) :
    ∃ V : Γ → ℕ → Set Space,
      (∀ γ n, IsClopen (V γ n)) ∧
      (∀ x n, { γ : Γ | x ∈ V γ n }.Finite) ∧
      (∀ x y : Space, x ≠ y →
        ∃ (n : ℕ) (γ : Γ), (x ∈ V γ n ∧ y ∉ V γ n) ∨ (y ∈ V γ n ∧ x ∉ V γ n)) := by
  classical
  have : Nonempty RatWindow := nonempty_ratWindow
  obtain ⟨enum, henum⟩ := exists_surjective_nat RatWindow
  let sgnVal : Bool → Space → Γ → ℝ := fun σ x γ ↦ if σ then e x γ else -(e x γ)
  have hcont_sgn : ∀ σ γ, Continuous (fun x : Space ↦ sgnVal σ x γ) := fun σ γ ↦ by
    have hbase : Continuous (fun x : Space ↦ e x γ) := (continuous_apply γ).comp he.continuous
    cases σ
    · exact hbase.neg
    · exact hbase
  have hex : ∀ (γ : Γ) (n : ℕ), ∃ W : Set Space,
      IsClopen W ∧
      ({ x : Space | ((enum n).val.2.1 : ℝ) ≤ sgnVal (enum n).val.2.2.2.2 x γ ∧
          sgnVal (enum n).val.2.2.2.2 x γ ≤ ((enum n).val.2.2.1 : ℝ) } ⊆ W) ∧
      (W ⊆ { x : Space | ((enum n).val.1 : ℝ) < sgnVal (enum n).val.2.2.2.2 x γ ∧
          sgnVal (enum n).val.2.2.2.2 x γ < ((enum n).val.2.2.2.1 : ℝ) }) := by
    intro γ n
    let c := enum n
    let σ := c.val.2.2.2.2
    let K : Set Space := { x | (c.val.2.1 : ℝ) ≤ sgnVal σ x γ ∧ sgnVal σ x γ ≤ (c.val.2.2.1 : ℝ) }
    let U : Set Space := { x | (c.val.1 : ℝ) < sgnVal σ x γ ∧ sgnVal σ x γ < (c.val.2.2.2.1 : ℝ) }
    have hKc : IsClosed K :=
      (isClosed_le continuous_const (hcont_sgn σ γ)).inter
        (isClosed_le (hcont_sgn σ γ) continuous_const)
    have hUo : IsOpen U :=
      (isOpen_lt continuous_const (hcont_sgn σ γ)).inter
        (isOpen_lt (hcont_sgn σ γ) continuous_const)
    have hKU : K ⊆ U := fun x hx ↦
      ⟨lt_of_lt_of_le (Rat.cast_lt.2 c.property.2.1) hx.1,
       lt_of_le_of_lt hx.2 (Rat.cast_lt.2 c.property.2.2.2)⟩
    have hcyl : ∀ x : K, ∃ S : Finset T, cyl x.val S ⊆ U := fun x ↦
      exists_cyl_subset hUo (hKU x.property)
    choose S hS using hcyl
    have hcov : K ⊆ ⋃ x : K, cyl x.val (S x) := fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, fun _ _ ↦ rfl⟩
    obtain ⟨F, hFcov⟩ := hKc.isCompact.elim_finite_subcover (fun x : K ↦ cyl x.val (S x))
      (fun x ↦ isOpen_cyl x.val (S x)) hcov
    have hclopen_cyl : ∀ (x : Space) (S : Finset T), IsClopen (cyl x S) := fun x S ↦ by
      have heq : cyl x S = ⋂ t ∈ S, { y : Space | y.val t = x.val t } := by ext y; simp only [cyl,
          mem_ofPred_eq, mem_iInter]
      rw [heq]
      refine S.finite_toSet.isClopen_biInter fun t _ ↦ ?_
      have heval : Continuous (fun y : Space ↦ y.val t) :=
        (continuous_apply t).comp continuous_subtypeVal
      exact ⟨show IsClosed ((fun y : Space ↦ y.val t) ⁻¹' {x.val t}) from
          (isClosed_discrete ({x.val t} : Set Bool)).preimage heval,
        show IsOpen ((fun y : Space ↦ y.val t) ⁻¹' {x.val t}) from
          (isOpen_discrete ({x.val t} : Set Bool)).preimage heval⟩
    refine ⟨⋃ x ∈ F, cyl x.val (S x), F.finite_toSet.isClopen_biUnion fun x _ ↦ hclopen_cyl _ _,
      hFcov, fun x hx ↦ ?_⟩
    rcases mem_iUnion₂.1 hx with ⟨z, _, hxz⟩
    exact hS z hxz
  choose V hVcl hKsub hUsub using hex
  refine ⟨V, hVcl, ?_, ?_⟩
  · intro x n
    have hp1 : (0 : ℝ) < ((enum n).val.1 : ℝ) := Rat.cast_pos.2 (enum n).property.1
    refine (hc0 x ((enum n).val.1 : ℝ) hp1).subset fun γ hγ ↦ ?_
    have hlt : ((enum n).val.1 : ℝ) < sgnVal (enum n).val.2.2.2.2 x γ := (hUsub γ n hγ).1
    have hle : sgnVal (enum n).val.2.2.2.2 x γ ≤ |e x γ| := by
      cases (enum n).val.2.2.2.2
      · exact neg_le_abs (e x γ)
      · exact le_abs_self (e x γ)
    exact le_of_lt (lt_of_lt_of_le hlt hle)
  · intro x y hxy
    have hne : e x ≠ e y := fun h ↦ hxy (he.injective h)
    have hexγ : ∃ γ : Γ, e x γ ≠ e y γ := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    obtain ⟨γ, hγ⟩ := hexγ
    have sep_of_ge : ∀ (a b : Space), e a γ ≠ e b γ → |e b γ| ≤ |e a γ| →
        ∃ n : ℕ, a ∈ V γ n ∧ b ∉ V γ n := by
      intro a b hab hle
      have ha_ne : e a γ ≠ 0 := by
        intro ha0; rw [ha0, abs_zero] at hle
        exact hab (ha0.trans (abs_nonpos_iff.1 hle).symm)
      let σ : Bool := decide (0 < e a γ)
      have hv_pos : 0 < sgnVal σ a γ := by
        by_cases hpos : 0 < e a γ
        · simp only [hpos, decide_true, ↓reduceIte, sgnVal, σ]
        · have hneg : e a γ < 0 := lt_of_le_of_ne (not_lt.1 hpos) ha_ne
          simp only [hpos, decide_false, Bool.false_eq_true, ↓reduceIte, Left.neg_pos_iff, hneg,
              sgnVal, σ]
      have hvw_ne : sgnVal σ a γ ≠ sgnVal σ b γ := by
        cases hσ : σ
        · simp only [sgnVal, Bool.false_eq_true, ↓reduceIte]
          exact fun h ↦ hab (neg_inj.1 h)
        · simp only [sgnVal, ↓reduceIte]; exact hab
      let v : ℝ := sgnVal σ a γ
      let w : ℝ := sgnVal σ b γ
      let δ : ℝ := min (v / 2) (|v - w| / 2)
      have hδ_pos : 0 < δ := lt_min (half_pos hv_pos) (half_pos (abs_pos.2 (sub_ne_zero.2 hvw_ne)))
      have hδ_lt_v : 0 < v - δ := by have : δ ≤ v / 2 := min_le_left _ _; linarith
      obtain ⟨p₁, hp₁_lo, hp₁_hi⟩ := exists_rat_btwn (show v - δ < v by linarith)
      obtain ⟨p₂, hp₂_lo, hp₂_hi⟩ := exists_rat_btwn hp₁_hi
      obtain ⟨q₂, hq₂_lo, hq₂_hi⟩ := exists_rat_btwn (show v < v + δ by linarith)
      obtain ⟨q₁, hq₁_lo, hq₁_hi⟩ := exists_rat_btwn hq₂_hi
      have hp₁_pos : (0 : ℚ) < p₁ := (Rat.cast_pos (K := ℝ)).1 (hδ_lt_v.trans hp₁_lo)
      let c : RatWindow :=
        ⟨(p₁, p₂, q₂, q₁, σ), hp₁_pos, (Rat.cast_lt (K := ℝ)).1 hp₂_lo,
          (Rat.cast_lt (K := ℝ)).1 (hp₂_hi.trans hq₂_lo), (Rat.cast_lt (K := ℝ)).1 hq₁_lo⟩
      obtain ⟨n, hn⟩ := henum c
      refine ⟨n, ?_, ?_⟩
      · apply hKsub γ n; rw [hn]; exact ⟨le_of_lt hp₂_hi, le_of_lt hq₂_lo⟩
      · intro hb
        have hbu := hUsub γ n hb; rw [hn] at hbu
        have hw1 : v - δ < w := hp₁_lo.trans hbu.1
        have hw2 : w < v + δ := hbu.2.trans hq₁_hi
        have habs : |v - w| < δ := abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
        have hle2 : δ ≤ |v - w| / 2 := min_le_right _ _
        linarith
    rcases le_total |e y γ| |e x γ| with hle | hle
    · obtain ⟨n, hxV, hyV⟩ := sep_of_ge x y hγ hle
      exact ⟨n, γ, Or.inl ⟨hxV, hyV⟩⟩
    · obtain ⟨n, hyV, hxV⟩ := sep_of_ge y x hγ.symm hle
      exact ⟨n, γ, Or.inr ⟨hyV, hxV⟩⟩

/-- Closed subsets of `statA`, ordered by end-extension (`IsInitSeg`). -/
private abbrev UA : Type :=
  { s : Set OmegaOne // s ⊆ statA ∧ IsClosed s }

private def toNode (s : UA) : T := ⟨(s.val, []), s.property⟩

private def uaCone (s : UA) : Set Space := cone (toNode s)

private theorem toNode_le_iff {s₁ s₂ : UA} : toNode s₁ ≤ toNode s₂ ↔ IsInitSeg s₁.val s₂.val := by
  constructor
  · rintro (⟨h, _⟩ | ⟨hi, _, _⟩)
    · change IsInitSeg (toNode s₁).val.1 (toNode s₂).val.1
      exact h ▸ isInitSeg_refl _
    · exact hi
  · intro hi
    by_cases hEq : s₁.val = s₂.val
    · exact Or.inl ⟨hEq, List.nil_prefix⟩
    · exact Or.inr ⟨hi, hEq, fun _ _ ↦ listIsPrefixOf_nil _⟩

/-- `{ uaCone s | s : UA }` is a π-base for `Space`. -/
private theorem pi_base_UA {W : Set Space} (hWo : IsOpen W) (hWne : W.Nonempty) :
    ∃ s : UA, uaCone s ⊆ W := by
  obtain ⟨x, hxW⟩ := hWne
  rcases path_canonical_nhd hWo hxW with ⟨t, _, htW⟩ | ⟨w, t, hw_nil, _, _, htw, hswW⟩
  · obtain ⟨M, hM⟩ := bddAbove_of_good t.property.1 t.property.2
    obtain ⟨β, hβA, hβgt, hpref⟩ := code_dense M t.val.2
    have hβ : ∀ a ∈ t.val.1, a < β := fun a ha ↦ (hM ha).trans_lt hβgt
    let s : UA := ⟨insert β t.val.1, insert_subset hβA t.property.1,
      (t.property.2.union isClosed_singleton) |> fun h ↦ by rwa [union_singleton] at h⟩
    have hle : t ≤ toNode s := le_extendSet t β hβA hβ hpref
    exact ⟨s, fun D hD ↦ htW (D.property.2.1 t (toNode s) hD hle)⟩
  · -- Since `t < w` and `w.val.2 = []`, `t.val.1 ⊂ w.val.1`.
    rcases htw.le with ⟨hEq, hpre⟩ | ⟨hi, hne, hct⟩
    · exfalso
      have : t.val.2 = [] := List.eq_nil_of_length_eq_zero
        (Nat.eq_zero_of_le_zero (by simpa [hw_nil] using hpre.length_le))
      exact htw.ne (Subtype.ext (Prod.ext hEq (this.trans hw_nil.symm)))
    · obtain ⟨β₀, hβ₀⟩ := exists_isLeast_sdiff hi.1 hne
      have hpref0 := hct β₀ hβ₀
      let w' : List Bool := t.val.2 ++ [!(code β₀ t.val.2.length)]
      obtain ⟨M, hM⟩ := bddAbove_of_good t.property.1 t.property.2
      obtain ⟨β₁, hβ₁A, hβ₁gt, hpref1⟩ := code_dense M w'
      have hβ₁ : ∀ a ∈ t.val.1, a < β₁ := fun a ha ↦ (hM ha).trans_lt hβ₁gt
      have hβne : β₁ ≠ β₀ := by
        intro hEq
        subst hEq
        have h1 := hpref1 ⟨t.val.2.length, by simp [w']⟩
        simp only [Fin.getElem_fin, Std.le_refl, List.getElem_append_right, tsub_self,
            List.getElem_cons_zero, Bool.eq_not_self, w'] at h1
      let s : UA := ⟨insert β₁ t.val.1, insert_subset hβ₁A t.property.1,
        (t.property.2.union isClosed_singleton) |> fun h ↦ by rwa [union_singleton] at h⟩
      have hts : t ≤ toNode s :=
        le_extendSet t β₁ hβ₁A hβ₁ (listIsPrefixOf_of_isPrefix (List.prefix_append _ _) hpref1)
      have hinc : ¬(toNode s ≤ w) ∧ ¬(w ≤ toNode s) := by
        have hβ₁_not_t : β₁ ∉ t.val.1 := fun h ↦ lt_irrefl β₁ (hβ₁ β₁ h)
        constructor
        · intro hle
          have hinit_sw : IsInitSeg (insert β₁ t.val.1) w.val.1 := by
            rcases hle with ⟨h, _⟩ | ⟨hi', _, _⟩
            · exact h ▸ isInitSeg_refl _
            · exact hi'
          have hβ₁w : β₁ ∈ w.val.1 := hinit_sw.1 (mem_insert _ _)
          have hle1 : β₀ ≤ β₁ := hβ₀.2 ⟨hβ₁w, hβ₁_not_t⟩
          have hβ₀_not_s : β₀ ∉ insert β₁ t.val.1 := by
            rintro (rfl | h)
            · exact hβne rfl
            · exact hβ₀.1.2 h
          have hlt2 : β₁ < β₀ := hinit_sw.2 β₁ (mem_insert _ _) β₀ ⟨hβ₀.1.1, hβ₀_not_s⟩
          exact not_lt_of_ge hle1 hlt2
        · intro hle
          have hinit_ws : IsInitSeg w.val.1 (insert β₁ t.val.1) := by
            rcases hle with ⟨h, _⟩ | ⟨hi', _, _⟩
            · exact h ▸ isInitSeg_refl _
            · exact hi'
          have hβ₀s : β₀ ∈ insert β₁ t.val.1 := hinit_ws.1 hβ₀.1.1
          rcases mem_insert_iff.1 hβ₀s with hEq | hmem
          · exact hβne hEq.symm
          · exact hβ₀.1.2 hmem
      refine ⟨s, fun D hD ↦ hswW ⟨D.property.2.1 t (toNode s) hD hts,
        Bool.eq_false_iff.2 fun hDw ↦ ?_⟩⟩
      rcases D.property.1 (toNode s) w hD hDw with h | h
      · exact hinc.1 h
      · exact hinc.2 h

/-- For each `n : ℕ`, the set of nodes in `UA` settled by `{ V γ n : γ }` is dense in `UA`. -/
private theorem dense_settled {Γ : Type} {V : Γ → ℕ → Set Space}
    (hVcl : ∀ γ n, IsClopen (V γ n)) (hpf : ∀ x n, { γ : Γ | x ∈ V γ n }.Finite)
    (n : ℕ) (s₀ : UA) :
    ∃ s : UA, IsInitSeg s₀.val s.val ∧
      ∀ γ : Γ, uaCone s ⊆ V γ n ∨ Disjoint (uaCone s) (V γ n) := by
  classical
  by_contra hnot
  push Not at hnot
  have hstep : ∀ s : UA, IsInitSeg s₀.val s.val →
      ∃ (s' : UA) (γ : Γ), IsInitSeg s.val s'.val ∧
        ¬(uaCone s ⊆ V γ n) ∧ uaCone s' ⊆ V γ n := by
    intro s hs
    obtain ⟨γ, hns, hnd⟩ := hnot s hs
    rw [Set.not_disjoint_iff] at hnd
    obtain ⟨x, hxs, hxV⟩ := hnd
    obtain ⟨s', hs'sub⟩ := pi_base_UA ((isClopen_cone (toNode s)).isOpen.inter (hVcl γ n).isOpen)
      ⟨x, hxs, hxV⟩
    have hcomp : IsInitSeg s.val s'.val := by
      obtain ⟨D, hDs'⟩ := cone_nonempty (toNode s')
      have hDs : D ∈ uaCone s := (hs'sub hDs').1
      rcases D.property.1 (toNode s) (toNode s') hDs hDs' with h | h
      · exact toNode_le_iff.1 h
      · exfalso
        apply hns
        intro E hEs
        exact (hs'sub (E.property.2.1 (toNode s') (toNode s) hEs h)).2
    exact ⟨s', γ, hcomp, hns, hs'sub.trans inter_subset_right⟩
  let State := { s : UA // IsInitSeg s₀.val s.val }
  let next : State → State := fun st ↦
    let h := hstep st.val st.property
    ⟨Classical.choose h,
      isInitSeg_trans st.property (Classical.choose_spec (Classical.choose_spec h)).1⟩
  let seq : ℕ → State := Nat.rec ⟨s₀, isInitSeg_refl s₀.val⟩ fun _ st ↦ next st
  let γSeq : ℕ → Γ := fun k ↦
    Classical.choose (Classical.choose_spec (hstep (seq k).val (seq k).property))
  have hseq_step : ∀ k : ℕ, IsInitSeg (seq k).val.val (seq (k + 1)).val.val ∧
      ¬(uaCone (seq k).val ⊆ V (γSeq k) n) ∧ uaCone (seq (k + 1)).val ⊆ V (γSeq k) n := fun k ↦
    Classical.choose_spec (Classical.choose_spec (hstep (seq k).val (seq k).property))
  have hcone_anti : Antitone (fun k ↦ uaCone (seq k).val) :=
    antitone_nat_of_succ_le fun k D hD ↦
      D.property.2.1 (toNode (seq k).val) (toNode (seq (k + 1)).val) hD
        (toNode_le_iff.2 (hseq_step k).1)
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun k ↦ uaCone (seq k).val) (fun k ↦ hcone_anti (Nat.le_succ k))
    (fun k ↦ cone_nonempty (toNode (seq k).val))
    (isClopen_cone (toNode (seq 0).val)).isClosed.isCompact
    (fun k ↦ (isClopen_cone (toNode (seq k).val)).isClosed)
  have hxV : ∀ k : ℕ, x ∈ V (γSeq k) n := fun k ↦
    (hseq_step k).2.2 (mem_iInter.1 hx (k + 1))
  have hγ_inj : Injective γSeq := by
    intro a b hab
    rcases lt_trichotomy a b with hlt | rfl | hgt
    · exfalso
      have hsub : uaCone (seq b).val ⊆ V (γSeq a) n :=
        (hcone_anti hlt).trans (hseq_step a).2.2
      exact (hseq_step b).2.1 (hab ▸ hsub)
    · rfl
    · exfalso
      have hsub : uaCone (seq a).val ⊆ V (γSeq b) n :=
        (hcone_anti hgt).trans (hseq_step b).2.2
      exact (hseq_step a).2.1 (hab.symm ▸ hsub)
  have hinf : (range γSeq).Infinite := infinite_range_of_injective hγ_inj
  exact hinf ((hpf x n).subset (by rintro _ ⟨k, rfl⟩; exact hxV k))

/-- Baireness of `UA`: given a countable family of dense upward-closed subsets `D n ⊆ UA`,
their intersection `⋂ n, D n` is nonempty. -/
private theorem baire_UA {D : ℕ → Set UA}
    (hup : ∀ n (s₁ s₂ : UA), s₁ ∈ D n → IsInitSeg s₁.val s₂.val → s₂ ∈ D n)
    (hdense : ∀ n (s : UA), ∃ s' ∈ D n, IsInitSeg s.val s'.val) :
    ∃ s : UA, ∀ n : ℕ, s ∈ D n := by
  classical
  choose step hstep_mem hstep_le using hdense
  have hnextA_ex : ∀ α : OmegaOne, ∃ β ∈ statA, α < β := fun α ↦
    not_bddAbove_iff.1 (not_bddAbove_of_stationary statA_stationary) α
  choose nextA hnextA_mem hnextA_gt using hnextA_ex
  let ext : OmegaOne → UA → UA := fun β s ↦
    let M : OmegaOne := max β (sSup s.val)
    let γ : OmegaOne := nextA M
    ⟨insert γ s.val, insert_subset (hnextA_mem M) s.property.1,
      (s.property.2.union isClosed_singleton) |> fun h ↦ by rwa [union_singleton] at h⟩
  have hext_init : ∀ (β : OmegaOne) (s : UA), IsInitSeg s.val (ext β s).val := fun β s ↦ by
    have hsbdd := bddAbove_of_good s.property.1 s.property.2
    have hgt : ∀ a ∈ s.val, a < nextA (max β (sSup s.val)) := fun a ha ↦
      ((le_csSup hsbdd ha).trans (le_max_right β _)).trans_lt (hnextA_gt _)
    refine ⟨subset_insert _ _, fun a ha y hy ↦ ?_⟩
    rcases mem_insert_iff.1 hy.1 with rfl | hys
    · exact hgt a ha
    · exact False.elim (hy.2 hys)
  have hext_mem_gt : ∀ (β : OmegaOne) (s : UA), ∃ x ∈ (ext β s).val, β < x := fun β s ↦
    ⟨nextA (max β (sSup s.val)), mem_insert _ _, (le_max_left β _).trans_lt (hnextA_gt _)⟩
  let emptyUA : UA := ⟨∅, empty_subset _, isClosed_empty⟩
  let M : OmegaOne → Set UA :=
    wellFounded_lt.fix fun α rec ↦
      {emptyUA} ∪ ⋃ (β : OmegaOne) (h : β < α),
        rec β h ∪ (⋃ n : ℕ, step n '' rec β h) ∪ (ext β '' rec β h)
  have hM_eq : ∀ α : OmegaOne, M α =
      {emptyUA} ∪ ⋃ (β : OmegaOne) (_ : β < α),
        M β ∪ (⋃ n : ℕ, step n '' M β) ∪ (ext β '' M β) := fun α ↦ by
    dsimp only [M]
    rw [WellFounded.fix_eq]
  have hM_cnt : ∀ α : OmegaOne, (M α).Countable := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hM_eq α]
      refine (countable_singleton emptyUA).union ?_
      have hbi : (⋃ β ∈ Iio α, M β ∪ (⋃ n : ℕ, step n '' M β) ∪ (ext β '' M β)).Countable :=
        (OmegaOne.countable_Iio α).biUnion fun β hβ ↦
          (((ih β hβ).union (countable_iUnion fun n ↦ (ih β hβ).image _)).union
            ((ih β hβ).image _))
      simpa only [mem_Iio] using hbi
  have hM_mono : Monotone M := fun α₁ α₂ hle s hs ↦ by
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact hs
    · rw [hM_eq α₂]
      exact Or.inr (mem_iUnion₂.2 ⟨α₁, hlt, Or.inl (Or.inl hs)⟩)
  have hM_step : ∀ {α : OmegaOne} {s : UA}, s ∈ M α → ∀ n : ℕ, step n s ∈ M (Order.succ α) := by
    intro α s hs n
    rw [hM_eq (Order.succ α)]
    exact Or.inr (mem_iUnion₂.2
      ⟨α, Order.lt_succ α, Or.inl (Or.inr (mem_iUnion.2 ⟨n, s, hs, rfl⟩))⟩)
  have hM_ext : ∀ {α : OmegaOne} {s : UA}, s ∈ M α → ext α s ∈ M (Order.succ α) := by
    intro α s hs
    rw [hM_eq (Order.succ α)]
    exact Or.inr (mem_iUnion₂.2 ⟨α, Order.lt_succ α, Or.inr ⟨s, hs, rfl⟩⟩)
  let f : OmegaOne → OmegaOne := fun α ↦ sSup (⋃ s ∈ M α, s.val)
  have hf_ub : ∀ α : OmegaOne, ∀ s ∈ M α, ∀ x ∈ s.val, x ≤ f α := by
    intro α s hs x hx
    have hcnt : (⋃ u ∈ M α, u.val).Countable :=
      (hM_cnt α).biUnion fun u _ ↦ countable_of_good u.property.1 u.property.2
    exact le_csSup (OmegaOne.bddAbove_of_countable hcnt) (mem_iUnion₂.2 ⟨s, hs, hx⟩)
  have hf_mono : Monotone f := by
    intro α₁ α₂ hle
    by_cases hne : (⋃ s ∈ M α₁, s.val).Nonempty
    · have hcnt2 : (⋃ u ∈ M α₂, u.val).Countable :=
        (hM_cnt α₂).biUnion fun u _ ↦ countable_of_good u.property.1 u.property.2
      refine csSup_le hne fun x hx ↦ ?_
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
      exact hf_ub α₂ s (hM_mono hle hs) x hxs
    · rw [not_nonempty_iff_eq_empty] at hne
      change sSup (⋃ s ∈ M α₁, s.val) ≤ f α₂
      rw [hne, csSup_empty]
      exact bot_le
  let C : Set OmegaOne := { δ : OmegaOne | ⊥ < δ ∧ ∀ α < δ, Order.succ α < δ ∧ f α < δ }
  have hC_club : IsClub C := by
    refine ⟨?_, ?_⟩
    · rw [← closure_subset_iff_isClosed]
      intro δ hδ
      have hpos : ⊥ < δ := by
        by_contra hle
        have hbot : δ = ⊥ := le_bot_iff.1 (not_lt.1 hle)
        subst hbot
        obtain ⟨γ, hγ, hγC⟩ :=
          mem_closure_iff.1 hδ (Iic ⊥) (OmegaOne.isOpen_Iic ⊥) (mem_Iic.2 le_rfl)
        exact not_lt_of_ge hγ hγC.1
      refine ⟨hpos, fun α hα ↦ ?_⟩
      obtain ⟨γ, hαγ, hγC⟩ := mem_closure_iff.1 hδ (Ioi α) isOpen_Ioi hα
      by_cases hγδ : γ ≤ δ
      · exact ⟨(hγC.2 α hαγ).1.trans_le hγδ, (hγC.2 α hαγ).2.trans_le hγδ⟩
      · -- `Ioo α (Order.succ δ)` is open around `δ`, so take `γ ∈ C` with `α < γ ≤ δ`!
        obtain ⟨γ', ⟨hαγ', hγ'le⟩, hγ'C⟩ := mem_closure_iff.1 hδ (Ioi α ∩ Iic δ)
          (isOpen_Ioi.inter (OmegaOne.isOpen_Iic δ)) ⟨hα, mem_Iic.2 le_rfl⟩
        exact ⟨(hγ'C.2 α hαγ').1.trans_le hγ'le, (hγ'C.2 α hαγ').2.trans_le hγ'le⟩
    · rw [not_bddAbove_iff]
      intro α₀
      let a : ℕ → OmegaOne := Nat.rec (Order.succ α₀) fun _ prev ↦
        Order.succ (max prev (f prev))
      have ha_gt : ∀ k, a k < a (k + 1) := fun k ↦
        (le_max_left _ _).trans_lt (Order.lt_succ _)
      have ha_mono : StrictMono a := strictMono_nat_of_lt_succ ha_gt
      have habdd : BddAbove (range a) := OmegaOne.bddAbove_of_countable (countable_range a)
      let δ : OmegaOne := ⨆ k, a k
      refine ⟨δ, ⟨(bot_le.trans_lt (Order.lt_succ α₀)).trans_le (le_ciSup habdd 0), fun α hα ↦ ?_⟩,
        (Order.lt_succ α₀).trans_le (le_ciSup habdd 0)⟩
      obtain ⟨k, hk⟩ := exists_lt_of_lt_ciSup hα
      have h1 : Order.succ α ≤ a k := Order.succ_le_of_lt hk
      have h2 : f α ≤ f (a k) := hf_mono hk.le
      refine ⟨h1.trans_lt ((ha_gt k).trans_le (le_ciSup habdd (k + 1))), ?_⟩
      exact (h2.trans (le_max_right _ _)).trans_lt
        ((Order.lt_succ _).trans_le (le_ciSup habdd (k + 1)))
  obtain ⟨δ, hδC, hδA⟩ := statA_stationary C hC_club
  -- Choose a cofinal sequence `β : ℕ → OmegaOne` in `Iio δ`.
  have hIio_ne : (Iio δ).Nonempty := ⟨⊥, hδC.1⟩
  let β : ℕ → OmegaOne := fun k ↦ OmegaOne.enumIio δ k
  have hβ_lt : ∀ k, β k < δ := fun k ↦ OmegaOne.enumIio_lt hIio_ne k
  -- Recursively construct `(idx k, s k)` with `idx k < δ`, `s k ∈ M (idx k)`, `s k` increasing,
  -- `step k (s k) ≤ s (k + 1)`, and `β k < max (s (k + 1))`.
  let StepState := { p : OmegaOne × UA // p.1 < δ ∧ p.2 ∈ M p.1 }
  let initState : StepState := ⟨(⊥, emptyUA), hδC.1, by rw [hM_eq ⊥]; exact Or.inl rfl⟩
  let nextState : ℕ → StepState → StepState := fun k st ↦
    let u : UA := step k st.val.2
    have huM : u ∈ M (Order.succ st.val.1) := hM_step st.property.2 k
    let γ : OmegaOne := max (Order.succ st.val.1) (β k)
    have hγlt : γ < δ := max_lt (hδC.2 st.val.1 st.property.1).1 (hβ_lt k)
    have huMγ : u ∈ M γ := hM_mono (le_max_left _ _) huM
    ⟨(Order.succ γ, ext γ u), (hδC.2 γ hγlt).1, hM_ext huMγ⟩
  let seq : ℕ → StepState := Nat.rec initState nextState
  let sSeq : ℕ → UA := fun k ↦ (seq k).val.2
  have hs_le_step : ∀ k : ℕ, IsInitSeg (sSeq k).val (step k (sSeq k)).val := fun k ↦
    hstep_le k (sSeq k)
  have hstep_le_succ : ∀ k : ℕ, IsInitSeg (step k (sSeq k)).val (sSeq (k + 1)).val := fun k ↦
    hext_init _ _
  have hs_mono : ∀ {m n : ℕ}, m ≤ n → IsInitSeg (sSeq m).val (sSeq n).val := by
    intro m n hmn
    induction hmn with
    | refl => exact isInitSeg_refl _
    | step _ ih => exact isInitSeg_trans ih (isInitSeg_trans (hs_le_step _) (hstep_le_succ _))
  have hs_lt_δ : ∀ (k : ℕ) (x : OmegaOne), x ∈ (sSeq k).val → x < δ := fun k x hx ↦
    (hf_ub (seq k).val.1 (sSeq k) (seq k).property.2 x hx).trans_lt
      (hδC.2 (seq k).val.1 (seq k).property.1).2
  have hs_cofinal : ∀ α < δ, ∃ k : ℕ, ∃ x ∈ (sSeq k).val, α < x := by
    intro α hα
    obtain ⟨k, hk⟩ := OmegaOne.exists_enumIio_eq hα
    obtain ⟨x, hx, hgt⟩ := hext_mem_gt (max (Order.succ (seq k).val.1) (β k)) (step k (sSeq k))
    have hle : α ≤ max (Order.succ (seq k).val.1) (β k) := by
      rw [← hk]
      exact le_max_right _ _
    exact ⟨k + 1, x, hx, hle.trans_lt hgt⟩
  let Sω : Set OmegaOne := insert δ (⋃ k : ℕ, (sSeq k).val)
  have hSωA : Sω ⊆ statA :=
    insert_subset hδA (iUnion_subset fun k ↦ (sSeq k).property.1)
  have hSω_cl : IsClosed Sω := by
    rw [← closure_subset_iff_isClosed]
    intro lam hlam
    rcases lt_trichotomy lam δ with hlt | rfl | hgt
    · obtain ⟨k, y, hyk, hlamy⟩ := hs_cofinal lam hlt
      have hEq : Sω ∩ Iio y = (sSeq k).val ∩ Iio y := by
        ext z
        simp only [Sω, mem_inter_iff, mem_Iio, mem_insert_iff, mem_iUnion]
        constructor
        · rintro ⟨rfl | ⟨m, hzm⟩, hzy⟩
          · exact False.elim (lt_asymm hzy (hs_lt_δ k y hyk))
          · rcases le_total m k with hmk | hkm
            · exact ⟨(hs_mono hmk).1 hzm, hzy⟩
            · by_cases hzk : z ∈ (sSeq k).val
              · exact ⟨hzk, hzy⟩
              · exact False.elim (lt_asymm hzy ((hs_mono hkm).2 y hyk z ⟨hzm, hzk⟩))
        · rintro ⟨hzk, hzy⟩
          exact ⟨Or.inr ⟨k, hzk⟩, hzy⟩
      have hlamk : lam ∈ closure (sSeq k).val := by
        rw [mem_closure_iff]
        intro O hOo hlamO
        obtain ⟨z, ⟨hzO, hzy⟩, hzS⟩ :=
          mem_closure_iff.1 hlam (O ∩ Iio y) (hOo.inter isOpen_Iio) ⟨hlamO, hlamy⟩
        have hzk : z ∈ (sSeq k).val ∩ Iio y := hEq ▸ (⟨hzS, hzy⟩ : z ∈ Sω ∩ Iio y)
        exact ⟨z, hzO, hzk.1⟩
      exact Or.inr (mem_iUnion.2 ⟨k, (sSeq k).property.2.closure_eq ▸ hlamk⟩)
    · exact Or.inl rfl
    · exfalso
      obtain ⟨z, hzgt, hzS⟩ := mem_closure_iff.1 hlam (Ioi δ) isOpen_Ioi hgt
      rcases mem_insert_iff.1 hzS with hzδ | hzu
      · rw [hzδ] at hzgt
        exact lt_irrefl δ hzgt
      · obtain ⟨k, hzk⟩ := mem_iUnion.1 hzu
        exact lt_asymm hzgt (hs_lt_δ k z hzk)
  let sω : UA := ⟨Sω, hSωA, hSω_cl⟩
  have hinit_ω : ∀ k : ℕ, IsInitSeg (sSeq k).val sω.val := fun k ↦ by
    refine ⟨(subset_iUnion (fun m ↦ (sSeq m).val) k).trans (subset_insert _ _), fun a ha b hb ↦ ?_⟩
    rcases mem_insert_iff.1 hb.1 with rfl | hbu
    · exact hs_lt_δ k a ha
    · obtain ⟨m, hbm⟩ := mem_iUnion.1 hbu
      rcases le_total m k with hmk | hkm
      · exact False.elim (hb.2 ((hs_mono hmk).1 hbm))
      · exact (hs_mono hkm).2 a ha b ⟨hbm, hb.2⟩
  refine ⟨sω, fun n ↦ hup n (step n (sSeq n)) sω (hstep_mem n (sSeq n)) ?_⟩
  exact isInitSeg_trans (hstep_le_succ n) (hinit_ω (n + 1))

/-- `Space` is not Eberlein compact. -/
theorem not_eberleinCompactSpace : ¬EberleinCompactSpace Space := by
  rintro ⟨⟨_, _, Γ, e, he, hc0⟩⟩
  obtain ⟨V, hVcl, hpf, hsep⟩ := exists_clopen_family_of_eberlein he hc0
  let D : ℕ → Set UA := fun n ↦
    { s : UA | ∀ γ : Γ, uaCone s ⊆ V γ n ∨ Disjoint (uaCone s) (V γ n) }
  have hup : ∀ n (s₁ s₂ : UA), s₁ ∈ D n → IsInitSeg s₁.val s₂.val → s₂ ∈ D n := by
    intro n s₁ s₂ hs₁ h12 γ
    have hsub : uaCone s₂ ⊆ uaCone s₁ := fun x hx ↦
      x.property.2.1 (toNode s₁) (toNode s₂) hx (toNode_le_iff.2 h12)
    rcases hs₁ γ with h | h
    · exact Or.inl (hsub.trans h)
    · exact Or.inr (h.mono_left hsub)
  obtain ⟨sω, hsω⟩ := baire_UA hup fun n s ↦ by
    obtain ⟨s', h1, h2⟩ := dense_settled hVcl hpf n s
    exact ⟨s', h2, h1⟩
  obtain ⟨M, hM⟩ := bddAbove_of_good sω.property.1 sω.property.2
  obtain ⟨β₁, hβ₁A, hβ₁gt⟩ := not_bddAbove_iff.1 (not_bddAbove_of_stationary statA_stationary) M
  obtain ⟨β₂, hβ₂A, hβ₂gt⟩ := not_bddAbove_iff.1 (not_bddAbove_of_stationary statA_stationary) β₁
  let t₁ : T := extendSet sω.val sω.property.1 sω.property.2 β₁ hβ₁A
  let t₂ : T := extendSet sω.val sω.property.1 sω.property.2 β₂ hβ₂A
  have hle₁ : toNode sω ≤ t₁ :=
    le_extendSet (toNode sω) β₁ hβ₁A (fun a ha ↦ (hM ha).trans_lt hβ₁gt) (listIsPrefixOf_nil _)
  have hle₂ : toNode sω ≤ t₂ :=
    le_extendSet (toNode sω) β₂ hβ₂A (fun a ha ↦ ((hM ha).trans_lt hβ₁gt).trans hβ₂gt)
      (listIsPrefixOf_nil _)
  obtain ⟨x₁, hx₁⟩ := cone_nonempty t₁
  obtain ⟨x₂, hx₂⟩ := cone_nonempty t₂
  have hx₁ω : x₁ ∈ uaCone sω := x₁.property.2.1 (toNode sω) t₁ hx₁ hle₁
  have hx₂ω : x₂ ∈ uaCone sω := x₂.property.2.1 (toNode sω) t₂ hx₂ hle₂
  have hne : x₁ ≠ x₂ := by
    intro hEq
    have hx₁t₂ : x₁.val t₂ = true := hEq ▸ hx₂
    have hβ₁_not : β₁ ∉ sω.val := fun h ↦ not_lt_of_ge (hM h) hβ₁gt
    have hβ₂_not : β₂ ∉ sω.val := fun h ↦ not_lt_of_ge (hM h) (hβ₁gt.trans hβ₂gt)
    rcases x₁.property.1 t₁ t₂ hx₁ hx₁t₂ with h | h
    · rcases h with ⟨hset, _⟩ | ⟨hi, _, _⟩
      · have hmem : β₁ ∈ t₂.val.1 := hset ▸ show β₁ ∈ t₁.val.1 from mem_insert _ _
        rcases mem_insert_iff.1 hmem with heq | hmem'
        · exact hβ₂gt.ne heq
        · exact hβ₁_not hmem'
      · have hmem : β₁ ∈ insert β₂ sω.val := hi.1 (mem_insert _ _)
        rcases mem_insert_iff.1 hmem with heq | hmem'
        · exact hβ₂gt.ne heq
        · exact hβ₁_not hmem'
    · rcases h with ⟨hset, _⟩ | ⟨hi, _, _⟩
      · have hmem : β₂ ∈ t₁.val.1 := hset ▸ show β₂ ∈ t₂.val.1 from mem_insert _ _
        rcases mem_insert_iff.1 hmem with heq | hmem'
        · exact hβ₂gt.ne' heq
        · exact hβ₂_not hmem'
      · have hmem : β₂ ∈ insert β₁ sω.val := hi.1 (mem_insert _ _)
        rcases mem_insert_iff.1 hmem with heq | hmem'
        · exact hβ₂gt.ne' heq
        · exact hβ₂_not hmem'
  obtain ⟨n, γ, hcase⟩ := hsep x₁ x₂ hne
  rcases hsω n γ with hsub | hdisj
  · rcases hcase with ⟨_, h2⟩ | ⟨_, h2⟩
    · exact h2 (hsub hx₂ω)
    · exact h2 (hsub hx₁ω)
  · rcases hcase with ⟨h1, _⟩ | ⟨h1, _⟩
    · exact disjoint_left.1 hdisj hx₁ω h1
    · exact disjoint_left.1 hdisj hx₂ω h1

end NotEberlein

/-! ### Section 5: `Space` is hereditarily paracompact and completely normal -/

section HereditarilyParacompact

/-- Every space whose open subspaces are paracompact is hereditarily paracompact (Dieudonné). -/
private theorem hereditarilyParacompact_of_open_paracompact {X : Type*} [TopologicalSpace X]
    (hopen : ∀ W : Set X, IsOpen W → ParacompactSpace W) :
    HereditarilyParacompactSpace X := ⟨fun S ↦ by
  classical
  refine paracompactSpace_iff_sets.2 fun U hUo hU ↦ ?_
  have hexV : ∀ u : U, ∃ V : Set X, IsOpen V ∧ Subtype.val ⁻¹' V = u.val := fun u ↦
    isOpen_induced_iff.1 (hUo u.val u.property)
  choose V hVo hVpre using hexV
  let W : Set X := ⋃ u : U, V u
  have hWo : IsOpen W := isOpen_iUnion hVo
  have hSW : S ⊆ W := fun x hxS ↦ by
    have hxU : (⟨x, hxS⟩ : S) ∈ ⋃₀ U := hU.symm ▸ mem_univ _
    obtain ⟨u, huU, hxu⟩ := mem_sUnion.1 hxU
    refine mem_iUnion.2 ⟨⟨u, huU⟩, ?_⟩
    have hmem : (⟨x, hxS⟩ : S) ∈ Subtype.val ⁻¹' V ⟨u, huU⟩ := by rwa [hVpre ⟨u, huU⟩]
    exact hmem
  have : ParacompactSpace W := hopen W hWo
  let UW : Set (Set W) := range fun u : U ↦ Subtype.val ⁻¹' V u
  have hUWo : ∀ w ∈ UW, IsOpen w := by
    rintro _ ⟨u, rfl⟩
    exact (hVo u).preimage continuous_subtypeVal
  have hUWcov : ⋃₀ UW = Set.univ := by
    refine eq_univ_of_forall fun w ↦ ?_
    obtain ⟨u, hu⟩ := mem_iUnion.1 w.property
    exact mem_sUnion.2 ⟨Subtype.val ⁻¹' V u, ⟨u, rfl⟩, hu⟩
  obtain ⟨R, hRo, hRcov, hRlf, hRref⟩ := paracompactSpace_iff_sets.1 inferInstance UW hUWo hUWcov
  let incl : S → W := fun s ↦ ⟨s.val, hSW s.property⟩
  have hincl : Continuous incl := continuous_subtypeVal.subtype_mk _
  refine ⟨(fun r : Set W ↦ incl ⁻¹' r) '' R, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨r, hrR, rfl⟩
    exact (hRo r hrR).preimage hincl
  · refine eq_univ_of_forall fun s ↦ ?_
    have hsW : incl s ∈ ⋃₀ R := hRcov.symm ▸ mem_univ _
    obtain ⟨r, hrR, hsr⟩ := mem_sUnion.1 hsW
    exact mem_sUnion.2 ⟨incl ⁻¹' r, ⟨r, hrR, rfl⟩, hsr⟩
  · rw [locallyFinite_subtype_iff]
    intro s
    obtain ⟨N, hNnhds, hNfin⟩ := (locallyFinite_subtype_iff.1 hRlf) (incl s)
    refine ⟨incl ⁻¹' N, hincl.continuousAt hNnhds, ?_⟩
    refine (hNfin.image (fun r : Set W ↦ incl ⁻¹' r)).subset ?_
    rintro _ ⟨⟨r, hrR, rfl⟩, ⟨t, htr, htN⟩⟩
    exact ⟨r, ⟨hrR, ⟨incl t, htr, htN⟩⟩, rfl⟩
  · rintro _ ⟨r, hrR, rfl⟩
    obtain ⟨_, ⟨u, rfl⟩, hru⟩ := hRref r hrR
    refine ⟨u.val, u.property, fun s hs ↦ ?_⟩
    have hmem : (incl s).val ∈ V u := hru hs
    have : s ∈ Subtype.val ⁻¹' V u := hmem
    rwa [hVpre u] at this⟩

/-- No-branching inside `R = { t | ¬(cone t ⊆ W) }` along a slice `slice t w ⊆ W`. -/
private theorem slice_no_branching {W : Set Space} {t w u : T} (hsub : slice t w ⊆ W)
    (huR : ¬(cone u ⊆ W)) (htu : t ≤ u) : u ≤ w ∨ w ≤ u := by
  by_contra hinc
  push Not at hinc
  rw [not_subset] at huR
  obtain ⟨E, hEu, hEW⟩ := huR
  have hEt : E.val t = true := E.property.2.1 t u hEu htu
  have hEw : E.val w = false := Bool.eq_false_iff.2 fun hEwt ↦ by
    rcases E.property.1 u w hEu hEwt with h | h
    · exact hinc.1 h
    · exact hinc.2 h
  exact hEW (hsub ⟨hEt, hEw⟩)

/-- If two slices `slice t₁ w₁` and `slice t₂ w₂` inside `W` intersect (with `w₁, w₂ ∈ R`),
then `w₁` and `w₂` are comparable, and if `w₁ < w₂` then `t₂ < w₁`. -/
private theorem slice_inter_props {W : Set Space} {t₁ w₁ t₂ w₂ : T}
    (h1 : slice t₁ w₁ ⊆ W) (h2 : slice t₂ w₂ ⊆ W)
    (ht1 : t₁ < w₁) (ht2 : t₂ < w₂) (hw1 : ¬(cone w₁ ⊆ W)) (hw2 : ¬(cone w₂ ⊆ W))
    (hinter : (slice t₁ w₁ ∩ slice t₂ w₂).Nonempty) :
    (w₁ ≤ w₂ ∨ w₂ ≤ w₁) ∧ (w₁ < w₂ → t₂ < w₁) ∧ (w₂ < w₁ → t₁ < w₂) := by
  obtain ⟨D, hD1, hD2⟩ := hinter
  have hcomp : w₁ ≤ w₂ ∨ w₂ ≤ w₁ := by
    rcases D.property.1 t₁ t₂ hD1.1 hD2.1 with hle | hle
    · exact (slice_no_branching h1 hw2 (hle.trans ht2.le)).symm
    · exact slice_no_branching h2 hw1 (hle.trans ht1.le)
  refine ⟨hcomp, fun hlt ↦ ?_, fun hlt ↦ ?_⟩
  · rcases tree_comparable ht2.le hlt.le with h | h
    · exact lt_of_le_of_ne h fun heq ↦
        Bool.false_ne_true (hD1.2.symm.trans (heq ▸ hD2.1))
    · exact False.elim (Bool.false_ne_true (hD1.2.symm.trans (D.property.2.1 w₁ t₂ hD2.1 h)))
  · rcases tree_comparable ht1.le hlt.le with h | h
    · exact lt_of_le_of_ne h fun heq ↦
        Bool.false_ne_true (hD2.2.symm.trans (heq ▸ hD1.1))
    · exact False.elim (Bool.false_ne_true (hD2.2.symm.trans (D.property.2.1 w₂ t₁ hD1.1 h)))

/-- Any two nodes in the same connected component of the slice-intersection graph on `L₁` are
comparable in `T`. -/
private theorem slice_path_comparable {W : Set Space} {L₁ : Set T} {tOf : L₁ → T}
    (hsub : ∀ w : L₁, slice (tOf w) w.val ⊆ W)
    (hlt : ∀ w : L₁, tOf w < w.val)
    (hR : ∀ w : L₁, ¬(cone w.val ⊆ W)) :
    ∀ (n : ℕ) (f : Fin (n + 1) → L₁),
      (∀ i : Fin n, (slice (tOf (f i.castSucc)) (f i.castSucc).val ∩
        slice (tOf (f i.succ)) (f i.succ).val).Nonempty) →
      (f 0).val ≤ (f (Fin.last n)).val ∨ (f (Fin.last n)).val ≤ (f 0).val := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro f hf
    match n with
    | 0 => exact Or.inl le_rfl
    | 1 =>
      exact (slice_inter_props (hsub (f 0)) (hsub (f 1)) (hlt (f 0)) (hlt (f 1))
        (hR (f 0)) (hR (f 1)) (hf 0)).1
    | m + 2 =>
      by_contra hinc
      push Not at hinc
      have hsubpath : ∀ (a b : ℕ) (hab : a ≤ b) (hb : b ≤ m + 2) (hlen : b - a < m + 2),
          (f ⟨a, by omega⟩).val ≤ (f ⟨b, by omega⟩).val ∨
            (f ⟨b, by omega⟩).val ≤ (f ⟨a, by omega⟩).val := by
        intro a b hab hb hlen
        let g : Fin ((b - a) + 1) → L₁ := fun j ↦ f ⟨a + j.val, by omega⟩
        have hg := ih (b - a) hlen g fun j ↦ by
          have hj1 : g j.castSucc = f (⟨a + j.val, by omega⟩ : Fin (m + 2)).castSucc :=
            congrArg f (Fin.ext (by dsimp only [Fin.val_castSucc, Fin.castSucc_mk]))
          have hj2 : g j.succ = f (⟨a + j.val, by omega⟩ : Fin (m + 2)).succ :=
            congrArg f (Fin.ext (by dsimp only [Fin.val_succ, Fin.succ_mk]; omega))
          rw [hj1, hj2]
          exact hf ⟨a + j.val, by omega⟩
        have h0 : g 0 = f ⟨a, by omega⟩ := congrArg f (Fin.ext (Nat.add_zero a))
        have hlast : g (Fin.last (b - a)) = f ⟨b, by omega⟩ :=
          congrArg f (Fin.ext (by dsimp only [Fin.val_last]; omega))
        rwa [h0, hlast] at hg
      have hmid_lt : ∀ (i : ℕ) (hi1 : 0 < i) (hi2 : i < m + 2),
          (f ⟨i, by omega⟩).val < (f 0).val ∧
            (f ⟨i, by omega⟩).val < (f (Fin.last (m + 2))).val := by
        intro i hi1 hi2
        have hc0 := hsubpath 0 i (by omega) (by omega) (by omega)
        have hcn := hsubpath i (m + 2) (by omega) le_rfl (by omega)
        have hlt0 : (f ⟨i, by omega⟩).val < (f 0).val := by
          rcases hc0 with h0i | hi0
          · exfalso
            rcases hcn with hin | hni
            · exact hinc.1 (h0i.trans hin)
            · rcases tree_comparable h0i hni with h | h
              · exact hinc.1 h
              · exact hinc.2 h
          · exact lt_of_le_of_ne hi0 fun heq ↦ by
              rcases hcn with hin | hni
              · exact hinc.1 (heq ▸ hin)
              · exact hinc.2 (heq ▸ hni)
        have hltn : (f ⟨i, by omega⟩).val < (f (Fin.last (m + 2))).val := by
          rcases hcn with hin | hni
          · exact lt_of_le_of_ne hin fun heq ↦ hinc.2 (heq ▸ hlt0.le)
          · exact False.elim (hinc.2 (hni.trans hlt0.le))
        exact ⟨hlt0, hltn⟩
      have h1 := hmid_lt 1 (by omega) (by omega)
      have hm1 := hmid_lt (m + 1) (by omega) (by omega)
      have ht0_lt_1 : tOf (f 0) < (f ⟨1, by omega⟩).val :=
        (slice_inter_props (hsub (f 0)) (hsub (f ⟨1, by omega⟩))
          (hlt (f 0)) (hlt (f ⟨1, by omega⟩)) (hR (f 0)) (hR (f ⟨1, by omega⟩)) (hf 0)).2.2 h1.1
      have htn_lt_m1 : tOf (f (Fin.last (m + 2))) < (f ⟨m + 1, by omega⟩).val := by
        have hlast := hf ⟨m + 1, by omega⟩
        exact (slice_inter_props (hsub (f ⟨m + 1, by omega⟩)) (hsub (f (Fin.last (m + 2))))
          (hlt (f ⟨m + 1, by omega⟩)) (hlt (f (Fin.last (m + 2))))
          (hR (f ⟨m + 1, by omega⟩)) (hR (f (Fin.last (m + 2)))) hlast).2.1 hm1.2
      rcases tree_comparable h1.1.le hm1.1.le with h1m | hm1'
      · have hle : tOf (f 0) ≤ (f (Fin.last (m + 2))).val :=
          ht0_lt_1.le.trans (h1m.trans hm1.2.le)
        rcases slice_no_branching (hsub (f 0)) (hR (f (Fin.last (m + 2)))) hle with h | h
        · exact hinc.2 h
        · exact hinc.1 h
      · have hle : tOf (f (Fin.last (m + 2))) ≤ (f 0).val :=
          htn_lt_m1.le.trans (hm1'.trans h1.1.le)
        rcases slice_no_branching (hsub (f (Fin.last (m + 2)))) (hR (f 0)) hle with h | h
        · exact hinc.1 h
        · exact hinc.2 h

/-- Disjointification of a family of slices `slice (tL w) w.val ⊆ W` (`w ∈ R`). -/
private theorem disjointify_slices {W : Set Space} {L₁ : Set T} {tL : L₁ → T}
    (hL_W : ∀ w : L₁, slice (tL w) w.val ⊆ W)
    (htL_lt : ∀ w : L₁, tL w < w.val)
    (hR : ∀ w : L₁, ¬(cone w.val ⊆ W)) :
    ∃ (ι : Type) (piece : ι → Set Space) (owner : ι → L₁),
      (∀ i, IsClopen (piece i)) ∧
      (∀ i, piece i ⊆ slice (tL (owner i)) (owner i).val) ∧
      (Pairwise fun i j ↦ Disjoint (piece i) (piece j)) ∧
      (⋃ w : L₁, slice (tL w) w.val) ⊆ ⋃ i : ι, piece i := by
  classical
  let Edge : L₁ → L₁ → Prop := fun w₁ w₂ ↦
    (slice (tL w₁) w₁.val ∩ slice (tL w₂) w₂.val).Nonempty
  let Conn : L₁ → L₁ → Prop := fun w₁ w₂ ↦
    ∃ (n : ℕ) (f : Fin (n + 1) → L₁),
      f 0 = w₁ ∧ f (Fin.last n) = w₂ ∧ ∀ i : Fin n, Edge (f i.castSucc) (f i.succ)
  have hConn_refl : ∀ w : L₁, Conn w w := fun w ↦ ⟨0, fun _ ↦ w, rfl, rfl, fun i ↦ i.elim0⟩
  have hConn_symm : ∀ {w₁ w₂ : L₁}, Conn w₁ w₂ → Conn w₂ w₁ := by
    rintro w₁ w₂ ⟨n, f, h0, hn, hf⟩
    refine ⟨n, fun i ↦ f i.rev, ?_, ?_, fun i ↦ ?_⟩
    · simpa only [Fin.rev_zero] using hn
    · simpa only [Fin.rev_last] using h0
    · have hi := hf ⟨n - 1 - i.val, by omega⟩
      have h1 : (⟨n - 1 - i.val, by omega⟩ : Fin n).castSucc = i.succ.rev := by
        apply Fin.ext; dsimp only [Fin.castSucc_mk, Fin.rev, Fin.val_succ]; omega
      have h2 : (⟨n - 1 - i.val, by omega⟩ : Fin n).succ = i.castSucc.rev := by
        apply Fin.ext; dsimp only [Fin.succ_mk, Fin.rev, Fin.val_castSucc]; omega
      rw [h1, h2] at hi
      obtain ⟨D, hD1, hD2⟩ := hi
      exact ⟨D, hD2, hD1⟩
  have hConn_trans : ∀ {w₁ w₂ w₃ : L₁}, Conn w₁ w₂ → Conn w₂ w₃ → Conn w₁ w₃ := by
    rintro w₁ w₂ w₃ ⟨n, f, hf0, hfn, hfe⟩ ⟨m, g, hg0, hgm, hge⟩
    let h : Fin ((n + m) + 1) → L₁ := fun i ↦
      if hi : i.val ≤ n then f ⟨i.val, by omega⟩ else g ⟨i.val - n, by omega⟩
    refine ⟨n + m, h, ?_, ?_, fun i ↦ ?_⟩
    · simp only [Fin.coe_ofNat_eq_mod, Nat.zero_mod, zero_le, ↓reduceDIte, Fin.zero_eta, hf0, h]
    · dsimp only [Fin.val_last, add_le_iff_nonpos_right, nonpos_iff_eq_zero, h]
      split_ifs with hi
      · have hm0 : m = 0 := by omega
        subst hm0
        have hlast : (⟨n + 0, by omega⟩ : Fin (n + 1)) = Fin.last n := Fin.ext (Nat.add_zero n)
        rw [hlast, hfn, ← hg0]
        exact hgm
      · convert hgm using 2; apply Fin.ext; dsimp only [Fin.val_last]; omega
    · dsimp only [h]
      by_cases h1 : i.val < n
      · have hle1 : i.val ≤ n := h1.le
        have hle2 : i.val + 1 ≤ n := h1
        simp only [Fin.val_castSucc, Fin.val_succ, hle1, hle2, ↓reduceDIte]
        exact hfe ⟨i.val, h1⟩
      · by_cases h2 : i.val = n
        · have hle1 : i.val ≤ n := h2.le
          have hle2 : ¬(i.val + 1 ≤ n) := by omega
          simp only [Fin.val_castSucc, Fin.val_succ, hle1, hle2, ↓reduceDIte]
          have hfn' : f ⟨i.val, by omega⟩ = g 0 := by
            have : (⟨i.val, by omega⟩ : Fin (n + 1)) = Fin.last n := Fin.ext h2
            rw [this, hfn, hg0]
          have hmpos : 0 < m := by omega
          have hg1 : (⟨i.val + 1 - n, by omega⟩ : Fin (m + 1)) = (⟨0, hmpos⟩ : Fin m).succ := by
            apply Fin.ext; dsimp only [Fin.succ_mk, Nat.reduceAdd]; omega
          rw [hfn', hg1]
          exact hge ⟨0, hmpos⟩
        · have hle1 : ¬(i.val ≤ n) := by omega
          have hle2 : ¬(i.val + 1 ≤ n) := by omega
          simp only [Fin.val_castSucc, Fin.val_succ, hle1, hle2, ↓reduceDIte]
          have h1' : (⟨i.val - n, by omega⟩ : Fin (m + 1)) =
              (⟨i.val - n, by omega⟩ : Fin m).castSucc := rfl
          have h2' : (⟨i.val + 1 - n, by omega⟩ : Fin (m + 1)) =
              (⟨i.val - n, by omega⟩ : Fin m).succ := Fin.ext (by dsimp only [Fin.succ_mk]; omega)
          rw [h1', h2']
          exact hge ⟨i.val - n, by omega⟩
  let compSet : L₁ → Set L₁ := fun w₀ ↦ { w : L₁ | Conn w₀ w }
  have hcomp_cnt : ∀ w₀ : L₁, (compSet w₀).Countable := fun w₀ ↦ by
    have hchain : ∀ s ∈ (Subtype.val '' compSet w₀ : Set T),
        ∀ t ∈ (Subtype.val '' compSet w₀ : Set T), s ≤ t ∨ t ≤ s := by
      rintro _ ⟨w₁, hw₁, rfl⟩ _ ⟨w₂, hw₂, rfl⟩
      obtain ⟨n, f, hf0, hfn, hfe⟩ := hConn_trans (hConn_symm hw₁) hw₂
      have := slice_path_comparable hL_W htL_lt hR n f hfe
      rwa [hf0, hfn] at this
    exact (chain_countable hchain).preimage Subtype.val_injective |>.mono
      (subset_preimage_image Subtype.val _)
  have hcomp_disj : ∀ w₁ w₂ : L₁, compSet w₁ ≠ compSet w₂ →
      Disjoint (⋃ w ∈ compSet w₁, slice (tL w) w.val) (⋃ w ∈ compSet w₂, slice (tL w) w.val) := by
    intro w₁ w₂ hne
    rw [disjoint_left]
    intro D hD1 hD2
    obtain ⟨a, ha, hDa⟩ := mem_iUnion₂.1 hD1
    obtain ⟨b, hb, hDb⟩ := mem_iUnion₂.1 hD2
    have hab : Conn a b := ⟨1, ![a, b], rfl, rfl, fun i ↦ by fin_cases i; exact ⟨D, hDa, hDb⟩⟩
    have h12 : Conn w₁ w₂ := hConn_trans ha (hConn_trans hab (hConn_symm hb))
    apply hne
    ext z
    exact ⟨fun hz ↦ hConn_trans (hConn_symm h12) hz, fun hz ↦ hConn_trans h12 hz⟩
  let CompRange := range compSet
  have hcomp_enum : ∀ Ω : CompRange, ∃ e : ℕ → L₁,
      (∀ n, e n ∈ Ω.val) ∧ ∀ w ∈ Ω.val, ∃ n, e n = w := by
    intro Ω
    obtain ⟨w₀, hw₀⟩ := Ω.property
    have hne : Ω.val.Nonempty := ⟨w₀, hw₀ ▸ hConn_refl w₀⟩
    have hc : Ω.val.Countable := hw₀ ▸ hcomp_cnt w₀
    have : Countable Ω.val := hc.to_subtype
    have : Nonempty Ω.val := hne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat Ω.val
    exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property, fun w hw ↦
      let ⟨n, hn⟩ := he ⟨w, hw⟩; ⟨n, congrArg Subtype.val hn⟩⟩
  choose eComp heComp_mem heComp_surj using hcomp_enum
  let piece : CompRange × ℕ → Set Space := fun p ↦
    slice (tL (eComp p.1 p.2)) (eComp p.1 p.2).val \
      ⋃ j < p.2, slice (tL (eComp p.1 j)) (eComp p.1 j).val
  refine ⟨CompRange × ℕ, piece, fun p ↦ eComp p.1 p.2, ?_, fun _ ↦ sdiff_subset, ?_, ?_⟩
  · intro p
    exact (isClopen_slice _ _).diff
      ((finite_lt_nat p.2).isClopen_biUnion fun j _ ↦ isClopen_slice _ _)
  · intro p₁ p₂ hne
    by_cases hΩ : p₁.1 = p₂.1
    · rcases p₁ with ⟨Ω₁, n₁⟩; rcases p₂ with ⟨Ω₂, n₂⟩
      dsimp only at hΩ; subst hΩ
      have hn : n₁ ≠ n₂ := fun h ↦ hne (Prod.ext rfl h)
      rw [disjoint_left]
      intro D h1 h2
      rcases lt_or_gt_of_ne hn with hlt | hgt
      · exact h2.2 (mem_iUnion₂.2 ⟨n₁, hlt, h1.1⟩)
      · exact h1.2 (mem_iUnion₂.2 ⟨n₂, hgt, h2.1⟩)
    · obtain ⟨w₁, hw₁⟩ := p₁.1.property
      obtain ⟨w₂, hw₂⟩ := p₂.1.property
      have hne' : compSet w₁ ≠ compSet w₂ := fun h ↦
        hΩ (Subtype.ext (hw₁.symm.trans (h.trans hw₂)))
      refine (hcomp_disj w₁ w₂ hne').mono ?_ ?_
      · exact sdiff_subset.trans
          (subset_biUnion_of_mem (u := fun w ↦ slice (tL w) w.val)
            (hw₁.symm ▸ heComp_mem p₁.1 p₁.2))
      · exact sdiff_subset.trans
          (subset_biUnion_of_mem (u := fun w ↦ slice (tL w) w.val)
            (hw₂.symm ▸ heComp_mem p₂.1 p₂.2))
  · intro D hD
    obtain ⟨w, hw⟩ := mem_iUnion.1 hD
    let Ω : CompRange := ⟨compSet w, ⟨w, rfl⟩⟩
    have hex : ∃ n : ℕ, D ∈ slice (tL (eComp Ω n)) (eComp Ω n).val := by
      obtain ⟨n, hn⟩ := heComp_surj Ω w (hConn_refl w)
      exact ⟨n, hn ▸ hw⟩
    let n₀ := Nat.find hex
    exact mem_iUnion.2 ⟨(Ω, n₀), Nat.find_spec hex, fun hmem ↦ by
      obtain ⟨j, hj, hDj⟩ := mem_iUnion₂.1 hmem
      exact Nat.find_min hex hj hDj⟩

/-- Every `cone m` with `cone m ⊆ W` is either contained in `⋃ w : L₁, slice (tL w) w.val` or
disjoint from it. -/
private theorem cone_vs_WL_dichotomy {W : Set Space} {L₁ : Set T} {tL : L₁ → T}
    (hLR : ∀ w : L₁, ¬(cone w.val ⊆ W)) (htL_lt : ∀ w : L₁, tL w < w.val)
    {m : T} (hmM : cone m ⊆ W) :
    cone m ⊆ (⋃ w : L₁, slice (tL w) w.val) ∨
      Disjoint (cone m) (⋃ w : L₁, slice (tL w) w.val) := by
  have hR_down : ∀ {a b : T}, a ≤ b → ¬(cone b ⊆ W) → ¬(cone a ⊆ W) := fun hab hb ha ↦
    hb (fun D hDb ↦ ha (D.property.2.1 _ _ hDb hab))
  by_cases hinter : (cone m ∩ ⋃ w : L₁, slice (tL w) w.val).Nonempty
  · left
    obtain ⟨D, hDm, hDL⟩ := hinter
    obtain ⟨w, hDw⟩ := mem_iUnion.1 hDL
    have htm : tL w < m := by
      rcases D.property.1 (tL w) m hDw.1 hDm with hle | hle
      · exact lt_of_le_of_ne hle fun heq ↦ hR_down (htL_lt w).le (hLR w) (heq ▸ hmM)
      · exact False.elim (hR_down (htL_lt w).le (hLR w)
          (fun E hEt ↦ hmM (E.property.2.1 m (tL w) hEt hle)))
    have hmw_inc : ¬(m ≤ w.val) ∧ ¬(w.val ≤ m) :=
      ⟨fun hmw ↦ hR_down hmw (hLR w) hmM,
       fun hwm ↦ Bool.false_ne_true (hDw.2.symm.trans (D.property.2.1 w.val m hDm hwm))⟩
    refine fun E hEm ↦ mem_iUnion.2 ⟨w, E.property.2.1 (tL w) m hEm htm.le, ?_⟩
    exact Bool.eq_false_iff.2 fun hEw ↦ by
      rcases E.property.1 m w.val hEm hEw with h | h
      · exact hmw_inc.1 h
      · exact hmw_inc.2 h
  · right
    exact Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hinter)

/-- Every open subspace `W ⊆ Space` is paracompact. -/
private theorem open_subspace_paracompact (W : Set Space) (hWo : IsOpen W) :
    ParacompactSpace W := by
  classical
  refine paracompactSpace_iff_sets.2 fun 𝒰W h𝒰Wo h𝒰Wcov ↦ ?_
  have hlift : ∀ u : 𝒰W, ∃ V : Set Space, IsOpen V ∧ V ⊆ W ∧ Subtype.val ⁻¹' V = u.val := by
    intro u
    obtain ⟨V₀, hV₀o, hpre⟩ := isOpen_induced_iff.1 (h𝒰Wo u.val u.property)
    refine ⟨V₀ ∩ W, hV₀o.inter hWo, inter_subset_right, ?_⟩
    ext w
    simp only [preimage_inter, Subtype.coe_preimage_self, subset_univ, inf_of_le_left,
        mem_preimage, ← hpre]
  choose U hUo hUW hUpre using hlift
  have hUcov : ∀ x ∈ W, ∃ u : 𝒰W, x ∈ U u := fun x hxW ↦ by
    have : (⟨x, hxW⟩ : W) ∈ ⋃₀ 𝒰W := h𝒰Wcov.symm ▸ mem_univ _
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 this
    have hmem : (⟨x, hxW⟩ : W) ∈ Subtype.val ⁻¹' U ⟨u, hu⟩ := by rwa [hUpre ⟨u, hu⟩]
    exact ⟨⟨u, hu⟩, hmem⟩
  let R : Set T := { t : T | ¬(cone t ⊆ W) }
  let M : Set T := { t : T | cone t ⊆ W }
  let M_min : Set T := { m : T | m ∈ M ∧ ∀ t : T, t < m → t ∉ M }
  have hM_min_ex : ∀ t ∈ M, ∃ m ∈ M_min, m ≤ t := fun t htM ↦ by
    let S : Set { u : T // u ≤ t } := { u | u.val ∈ M }
    have hSne : S.Nonempty := ⟨⟨t, le_rfl⟩, htM⟩
    let m := (wellFounded_lt_Iic t).min S hSne
    have hmS : m ∈ S := (wellFounded_lt_Iic t).min_mem S hSne
    refine ⟨m.val, ⟨hmS, fun u hum huM ↦ ?_⟩, m.property⟩
    exact (wellFounded_lt_Iic t).not_lt_min S
      (show (⟨u, hum.le.trans m.property⟩ : { v : T // v ≤ t }) ∈ S from huM) hum
  have hM_min_disj : Pairwise fun a b : M_min ↦ Disjoint (cone a.val) (cone b.val) := by
    intro a b hab
    rw [disjoint_left]
    intro D hDa hDb
    rcases D.property.1 a.val b.val hDa hDb with h | h
    · exact b.property.2 a.val (lt_of_le_of_ne h fun heq ↦ hab (Subtype.ext heq)) a.property.1
    · exact a.property.2 b.val (lt_of_le_of_ne h fun heq ↦ hab (Subtype.ext heq.symm)) b.property.1
  let L₁ : Set T := { w : T | w ∈ R ∧ ∃ (t : T) (u : 𝒰W), t < w ∧ slice t w ⊆ U u }
  have hL₁_spec : ∀ w : L₁, ∃ (t : T) (u : 𝒰W), t < w.val ∧ slice t w.val ⊆ U u :=
    fun w ↦ w.property.2
  choose tL uL htL_lt hL_sub using hL₁_spec
  have hL_W : ∀ w : L₁, slice (tL w) w.val ⊆ W := fun w ↦ (hL_sub w).trans (hUW (uL w))
  obtain ⟨ιL, pieceL, ownerL, hpieceL_clopen, hpieceL_slice, hpieceL_disj, hpieceL_cov⟩ :=
    disjointify_slices hL_W htL_lt fun w ↦ w.property.1
  let W_L : Set Space := ⋃ w : L₁, slice (tL w) w.val
  let M_min' : Set M_min := { m : M_min | Disjoint (cone m.val) W_L }
  have hM_fin : ∀ m : M_min', ∃ F : Finset 𝒰W, cone m.val.val ⊆ ⋃ u ∈ F, U u := fun m ↦
    (isClopen_cone m.val.val).isClosed.isCompact.elim_finite_subcover U hUo fun x hx ↦ by
      obtain ⟨u, hxu⟩ := hUcov x (m.val.property.1 hx)
      exact mem_iUnion.2 ⟨u, hxu⟩
  choose FM hFM_cov using hM_fin
  let 𝒱 : Set (Set Space) :=
    range pieceL ∪ ⋃ m : M_min', (fun u : 𝒰W ↦ cone m.val.val ∩ U u) '' (FM m : Set 𝒰W)
  have h𝒱cov : ∀ x ∈ W, x ∈ ⋃₀ 𝒱 := by
    intro x hxW
    by_cases hxM : ∃ t : T, x.val t = true ∧ t ∈ M
    · obtain ⟨t, hxt, htM⟩ := hxM
      obtain ⟨m, hmMin, hmt⟩ := hM_min_ex t htM
      have hxm : x ∈ cone m := x.property.2.1 m t hxt hmt
      rcases cone_vs_WL_dichotomy (fun w : L₁ ↦ w.property.1) htL_lt hmMin.1 with hsub | hdisj
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hpieceL_cov (hsub hxm))
        exact mem_sUnion.2 ⟨pieceL i, Or.inl ⟨i, rfl⟩, hi⟩
      · let m' : M_min' := ⟨⟨m, hmMin⟩, hdisj⟩
        obtain ⟨u, huF, hxu⟩ := mem_iUnion₂.1 (hFM_cov m' hxm)
        exact mem_sUnion.2 ⟨cone m ∩ U u, Or.inr (mem_iUnion.2 ⟨m', u, huF, rfl⟩), hxm, hxu⟩
    · push Not at hxM
      obtain ⟨u, hxu⟩ := hUcov x hxW
      rcases path_canonical_nhd (hUo u) hxu with ⟨t, hxt, htU⟩ |
          ⟨w, t, hw_nil, hw_ne, hx_eq, htw, hswU⟩
      · exact False.elim (hxM t hxt (htU.trans (hUW u)))
      · have hwR : w ∈ R := fun hcw ↦
          hxM t (hx_eq ▸ (strictPrincipal_apply w hw_nil hw_ne t).2 htw) fun D hDt ↦ by
            cases hDw : D.val w
            · exact (hswU.trans (hUW u)) ⟨hDt, hDw⟩
            · exact hcw hDw
        let w₁ : L₁ := ⟨w, hwR, t, u, htw, hswU⟩
        have hxin : x ∈ W_L := mem_iUnion.2 ⟨w₁,
          hx_eq ▸ (strictPrincipal_apply w hw_nil hw_ne (tL w₁)).2 (htL_lt w₁),
          hx_eq ▸ Bool.eq_false_iff.2 fun h ↦ ((strictPrincipal_apply w hw_nil hw_ne w).1 h).ne rfl⟩
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hpieceL_cov hxin)
        exact mem_sUnion.2 ⟨pieceL i, Or.inl ⟨i, rfl⟩, hi⟩
  have hML_disj : ∀ (m : M_min') (i : ιL), Disjoint (cone m.val.val) (pieceL i) := fun m i ↦
    m.property.mono_right ((hpieceL_slice i).trans
      (subset_iUnion (fun w : L₁ ↦ slice (tL w) w.val) (ownerL i)))
  have h𝒱lf : ∀ x ∈ W, ∃ N : Set Space, IsOpen N ∧ x ∈ N ∧ { v ∈ 𝒱 | (v ∩ N).Nonempty }.Finite := by
    intro x hxW
    obtain ⟨v₀, hv₀, hxv₀⟩ := mem_sUnion.1 (h𝒱cov x hxW)
    rcases hv₀ with ⟨i, rfl⟩ | hvM
    · refine ⟨pieceL i, (hpieceL_clopen i).isOpen, hxv₀, (finite_singleton (pieceL i)).subset ?_⟩
      rintro v ⟨hv, ⟨D, hDv, hDi⟩⟩
      rcases hv with ⟨j, rfl⟩ | hvM'
      · by_cases hEq : j = i
        · rw [hEq]; rfl
        · exact False.elim (disjoint_left.1 (hpieceL_disj hEq) hDv hDi)
      · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM'
        obtain ⟨u, _, rfl⟩ := hm
        exact False.elim (disjoint_left.1 (hML_disj m i) hDv.1 hDi)
    · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM
      obtain ⟨u₀, _, rfl⟩ := hm
      refine ⟨cone m.val.val, (isClopen_cone m.val.val).isOpen, hxv₀.1,
        ((FM m).finite_toSet.image fun u ↦ cone m.val.val ∩ U u).subset ?_⟩
      rintro v ⟨hv, ⟨D, hDv, hDm⟩⟩
      rcases hv with ⟨i, rfl⟩ | hvM'
      · exact False.elim (disjoint_left.1 (hML_disj m i) hDm hDv)
      · obtain ⟨m', hm'⟩ := mem_iUnion.1 hvM'
        obtain ⟨u, huF, rfl⟩ := hm'
        have hEq : m' = m := by
          by_contra hne
          have hne' : m'.val ≠ m.val := fun h ↦ hne (Subtype.ext h)
          exact disjoint_left.1 (hM_min_disj hne') hDv.1 hDm
        subst hEq
        exact ⟨u, huF, rfl⟩
  refine ⟨(fun v : Set Space ↦ (Subtype.val : W → Space) ⁻¹' v) '' 𝒱, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    rcases hv with ⟨i, rfl⟩ | hvM
    · exact (hpieceL_clopen i).isOpen.preimage continuous_subtypeVal
    · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM
      obtain ⟨u, _, rfl⟩ := hm
      exact ((isClopen_cone _).isOpen.inter (hUo u)).preimage continuous_subtypeVal
  · refine eq_univ_of_forall fun w ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (h𝒱cov w.val w.property)
    exact mem_sUnion.2 ⟨Subtype.val ⁻¹' v, ⟨v, hv, rfl⟩, hxv⟩
  · rw [locallyFinite_subtype_iff]
    intro w
    obtain ⟨N, hNo, hwN, hNfin⟩ := h𝒱lf w.val w.property
    refine ⟨Subtype.val ⁻¹' N, (hNo.preimage continuous_subtypeVal).mem_nhds hwN, ?_⟩
    refine (hNfin.image (fun v : Set Space ↦ (Subtype.val : W → Space) ⁻¹' v)).subset ?_
    rintro _ ⟨⟨v, hv, rfl⟩, ⟨z, hzv, hzN⟩⟩
    exact ⟨v, ⟨hv, ⟨z.val, hzv, hzN⟩⟩, rfl⟩
  · rintro _ ⟨v, hv, rfl⟩
    have hex : ∃ u : 𝒰W, v ⊆ U u := by
      rcases hv with ⟨i, rfl⟩ | hvM
      · exact ⟨uL (ownerL i), (hpieceL_slice i).trans (hL_sub (ownerL i))⟩
      · obtain ⟨m, hm⟩ := mem_iUnion.1 hvM
        obtain ⟨u, _, rfl⟩ := hm
        exact ⟨u, inter_subset_right⟩
    obtain ⟨u, hvu⟩ := hex
    refine ⟨u.val, u.property, fun w hw ↦ ?_⟩
    have : w ∈ Subtype.val ⁻¹' U u := hvu hw
    rwa [hUpre u] at this

end HereditarilyParacompact

/-- `Space` is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace Space :=
  hereditarilyParacompact_of_open_paracompact open_subspace_paracompact

/-- `Space` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace Space :=
  have : HereditarilyParacompactSpace Space := hereditarilyParacompactSpace
  CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

/-! ### Section 6: Remaining Compact Hausdorff study properties of `Space` -/

/-- Helper: `#({ S : Set α // S.Countable }) ≤ 𝔠` whenever `#α ≤ 𝔠`. -/
private theorem mk_countable_subsets_le_continuum {α : Type} (hα : #α ≤ 𝔠) :
    #{ S : Set α // S.Countable } ≤ 𝔠 := by
  classical
  let φ : { S : Set α // S.Countable } → Option (ℕ → α) := fun S ↦
    if h : S.val.Nonempty then
      some (fun n ↦ (Classical.choose ((Set.countable_iff_exists_surjective h).1 S.property) n).val)
    else none
  have hφ : Injective φ := by
    intro S₁ S₂ h
    apply Subtype.ext
    by_cases h1 : S₁.val.Nonempty <;> by_cases h2 : S₂.val.Nonempty
    · simp only [φ, h1, h2, ↓reduceDIte, Option.some.injEq] at h
      have hs1 := Classical.choose_spec ((Set.countable_iff_exists_surjective h1).1 S₁.property)
      have hs2 := Classical.choose_spec ((Set.countable_iff_exists_surjective h2).1 S₂.property)
      ext a
      constructor
      · intro ha
        obtain ⟨n, hn⟩ := hs1 ⟨a, ha⟩
        have hEq : (Classical.choose
            ((Set.countable_iff_exists_surjective h2).1 S₂.property) n).val = a := by
          rw [← congrFun h n]
          exact congrArg Subtype.val hn
        rw [← hEq]
        exact (Classical.choose ((Set.countable_iff_exists_surjective h2).1 S₂.property) n).property
      · intro ha
        obtain ⟨n, hn⟩ := hs2 ⟨a, ha⟩
        have hEq : (Classical.choose
            ((Set.countable_iff_exists_surjective h1).1 S₁.property) n).val = a := by
          rw [congrFun h n]
          exact congrArg Subtype.val hn
        rw [← hEq]
        exact (Classical.choose ((Set.countable_iff_exists_surjective h1).1 S₁.property) n).property
    · simp only [φ, h1, h2, ↓reduceDIte] at h
      exact False.elim (Option.some_ne_none _ h)
    · simp only [φ, h1, h2, ↓reduceDIte] at h
      exact False.elim (Option.some_ne_none _ h.symm)
    · rw [not_nonempty_iff_eq_empty.1 h1, not_nonempty_iff_eq_empty.1 h2]
  refine (Cardinal.mk_le_of_injective hφ).trans ?_
  rw [Cardinal.mk_option, Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
  have hpow : #α ^ ℵ₀ ≤ 𝔠 := calc
    #α ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hα
    _ = (2 ^ ℵ₀) ^ ℵ₀ := by rw [Cardinal.two_power_aleph0]
    _ = 2 ^ (ℵ₀ * ℵ₀) := Cardinal.power_mul.symm
    _ = 2 ^ ℵ₀ := by rw [Cardinal.mul_eq_self le_rfl]
    _ = 𝔠 := Cardinal.two_power_aleph0
  calc
    #α ^ ℵ₀ + 1 ≤ 𝔠 + 𝔠 := add_le_add hpow
      (le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum))
    _ = 𝔠 := Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)

/-- `#Space ≤ 𝔠`. -/
theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 := by
  have hOm : #OmegaOne ≤ 𝔠 := by
    have hcard : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcard ▸ Cardinal.mk_le_of_injective code_injective
  have hT : #T ≤ 𝔠 := by
    let ψ : T → { S : Set OmegaOne // S.Countable } × List Bool := fun t ↦
      (⟨t.val.1, countable_of_good t.property.1 t.property.2⟩, t.val.2)
    have hψ : Injective ψ := fun t₁ t₂ h ↦ Subtype.ext (Prod.ext
      (congrArg (fun p : { S : Set OmegaOne // S.Countable } × List Bool ↦ p.1.val) h)
      (congrArg (fun p : { S : Set OmegaOne // S.Countable } × List Bool ↦ p.2) h))
    refine (Cardinal.mk_le_of_injective hψ).trans ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    have hlist : #(List Bool) ≤ 𝔠 :=
      (Cardinal.mk_le_aleph0 : #(List Bool) ≤ ℵ₀).trans Cardinal.aleph0_lt_continuum.le
    calc
      #{ S : Set OmegaOne // S.Countable } * #(List Bool) ≤ 𝔠 * 𝔠 :=
        mul_le_mul' (mk_countable_subsets_le_continuum hOm) hlist
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
  let θ : Space → { S : Set T // S.Countable } := fun f ↦
    ⟨{ t : T | f.val t = true }, chain_countable fun s hs t ht ↦ f.property.1 s t hs ht⟩
  have hθ : Injective θ := by
    intro f g hfg
    apply Subtype.ext
    funext t
    have hset : { s : T | f.val s = true } = { s : T | g.val s = true } := congrArg Subtype.val hfg
    cases hf : f.val t <;> cases hg : g.val t
    · rfl
    · have : t ∈ { s : T | g.val s = true } := hg
      rw [← hset] at this
      exact False.elim (Bool.false_ne_true (hf.symm.trans this))
    · have : t ∈ { s : T | f.val s = true } := hf
      rw [hset] at this
      exact False.elim (Bool.false_ne_true (hg.symm.trans this))
    · rfl
  exact (Cardinal.mk_le_of_injective hθ).trans (mk_countable_subsets_le_continuum hT)

/-- `Space` has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

/-- `Space` fails the countable chain condition: the cones `cone ({β}, [])` (`β ∈ statA`) form an
uncountable family of pairwise disjoint nonempty open sets. -/
theorem not_ccc :
    ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let nodeA : statA → T := fun β ↦ extendSet ∅ (empty_subset _) isClosed_empty β.val β.property
  let U : statA → Set Space := fun β ↦ cone (nodeA β)
  have hUdisj : Pairwise fun β₁ β₂ : statA ↦ Disjoint (U β₁) (U β₂) := by
    intro β₁ β₂ hne
    rw [disjoint_left]
    intro f hf₁ hf₂
    rcases f.property.1 (nodeA β₁) (nodeA β₂) hf₁ hf₂ with h | h
    · have hsub : (nodeA β₁).val.1 ⊆ (nodeA β₂).val.1 := by
        rcases h with ⟨heq, _⟩ | ⟨hi, _, _⟩
        · exact heq.subset
        · exact hi.1
      have hmem : β₁.val ∈ insert β₂.val (∅ : Set OmegaOne) := hsub (mem_insert _ _)
      rcases mem_insert_iff.1 hmem with hEq | hEmp
      · exact hne (Subtype.ext hEq)
      · exact False.elim hEmp
    · have hsub : (nodeA β₂).val.1 ⊆ (nodeA β₁).val.1 := by
        rcases h with ⟨heq, _⟩ | ⟨hi, _, _⟩
        · exact heq.subset
        · exact hi.1
      have hmem : β₂.val ∈ insert β₁.val (∅ : Set OmegaOne) := hsub (mem_insert _ _)
      rcases mem_insert_iff.1 hmem with hEq | hEmp
      · exact hne (Subtype.ext hEq.symm)
      · exact False.elim hEmp
  have hUinj : Injective U := by
    intro β₁ β₂ h
    by_contra hne
    obtain ⟨x, hx⟩ := cone_nonempty (nodeA β₁)
    exact disjoint_left.1 (hUdisj hne) hx (h ▸ hx)
  have hcnt : (range U).Countable := by
    refine hccc (range U) ?_ ?_
    · rintro _ ⟨β, rfl⟩
      exact ⟨(isClopen_cone (nodeA β)).isOpen, cone_nonempty (nodeA β)⟩
    · rintro _ ⟨β₁, rfl⟩ _ ⟨β₂, rfl⟩ hne
      exact hUdisj fun h ↦ hne (congrArg U h)
  have hAcnt : statA.Countable :=
    Set.countable_coe_iff.1 (Set.countable_univ_iff.1
      (MapsTo.countable_of_injOn (mapsTo_range U _) hUinj.injOn hcnt))
  exact not_bddAbove_of_stationary statA_stationary (OmegaOne.bddAbove_of_countable hAcnt)

/-- `Space` is not countable. -/
theorem not_countable : ¬Countable Space := fun _ ↦
  not_ccc fun S hS hdisj ↦ by
    choose f hf using fun s : S ↦ (hS s.val s.property).2
    have hfinj : Injective f := fun s₁ s₂ h ↦ by
      by_contra hne
      exact disjoint_left.1 (hdisj s₁.property s₂.property fun heq ↦ hne (Subtype.ext heq))
        (hf s₁) (h ▸ hf s₂)
    exact Set.countable_coe_iff.1 hfinj.countable

/-- `Space` is not finite. -/
theorem not_finite : ¬Finite Space := fun _ ↦ not_countable inferInstance

/-- `Space` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace Space := fun _ ↦
  not_eberleinCompactSpace CompactHausdorff.compact_metrizable_eberleinCompact

/-- `Space` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace Space := fun _ ↦
  have : CorsonCompactSpace Space := corsonCompactSpace
  not_metrizableSpace CompactHausdorff.corsonCompact_separable_metrizable

/-- `Space` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace Space :=
  have : CorsonCompactSpace Space := corsonCompactSpace
  CompactHausdorff.corsonCompact_frechetUrysohn

/-- `Space` is sequential. -/
theorem sequentialSpace : SequentialSpace Space :=
  have : FrechetUrysohnSpace Space := frechetUrysohnSpace
  inferInstance

/-- `Space` has countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace Space :=
  have : SequentialSpace Space := sequentialSpace
  CompactHausdorff.sequential_countablyTight

/-- `Space` is radial. -/
theorem radialSpace : RadialSpace Space :=
  have : FrechetUrysohnSpace Space := frechetUrysohnSpace
  CompactHausdorff.frechetUrysohn_radial

/-- `Space` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Space :=
  have : RadialSpace Space := radialSpace
  CompactHausdorff.radial_compact_t2_seqCompact

/-- `Space` contains a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space :=
  have : SeqCompactSpace Space := seqCompactSpace
  CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence not_finite

/-- `Space` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat : ¬ContainsBetaNat Space := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

/-- `Space` is not perfectly normal (compact + perfectly normal implies ccc). -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Space := by
  intro hpn
  apply not_ccc
  intro S hS hdisj
  let U : Set Space := ⋃₀ S
  have hUo : IsOpen U := isOpen_sUnion fun s hs ↦ (hS s hs).1
  obtain ⟨G, hGo, hGeq⟩ := hUo.isClosed_compl.isGδ.eq_iInter_nat
  let F : ℕ → Set Space := fun n ↦ (G n)ᶜ
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ (hGo n).isClosed_compl
  have hFcov : U = ⋃ n : ℕ, F n := by
    rw [← compl_compl U, hGeq, compl_iInter]
  have hfin : ∀ n : ℕ, { s ∈ S | (s ∩ F n).Nonempty }.Finite := fun n ↦ by
    have hcov : F n ⊆ ⋃ s : S, s.val := fun x hx ↦ by
      have : x ∈ U := hFcov.symm ▸ mem_iUnion.2 ⟨n, hx⟩
      obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 this
      exact mem_iUnion.2 ⟨⟨s, hsS⟩, hxs⟩
    obtain ⟨t, htcov⟩ := (hFc n).isCompact.elim_finite_subcover (fun s : S ↦ s.val)
      (fun s ↦ (hS s.val s.property).1) hcov
    refine (t.finite_toSet.image Subtype.val).subset ?_
    rintro s ⟨hsS, ⟨x, hxs, hxFn⟩⟩
    obtain ⟨s', hs't, hxs'⟩ := mem_iUnion₂.1 (htcov hxFn)
    have heq : s = s'.val := by
      by_contra hne
      exact disjoint_left.1 (hdisj hsS s'.property hne) hxs hxs'
    exact ⟨s', hs't, heq.symm⟩
  have hsub : S ⊆ ⋃ n : ℕ, { s ∈ S | (s ∩ F n).Nonempty } := fun s hsS ↦ by
    obtain ⟨x, hxs⟩ := (hS s hsS).2
    have hxU : x ∈ U := mem_sUnion.2 ⟨s, hsS, hxs⟩
    obtain ⟨n, hxFn⟩ := mem_iUnion.1 (hFcov ▸ hxU)
    exact mem_iUnion.2 ⟨n, hsS, x, hxs, hxFn⟩
  exact (countable_iUnion fun n ↦ (hfin n).countable).mono hsub

/-- `Space` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace Space := fun _ ↦
  not_separableSpace CompactHausdorff.hereditarilySeparable_separable

/-- `Space` is not scattered (every scattered Corson compactum is Eberlein compact). -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := fun _ ↦
  have : CorsonCompactSpace Space := corsonCompactSpace
  not_eberleinCompactSpace CompactHausdorff.corsonCompact_scattered_eberleinCompact

/-- `Space` is not an F-space. -/
theorem not_fSpace : ¬FSpace Space := fun _ ↦
  CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence (X := Space)
    hasNontrivialConvergentSequence

/-- `Space` is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := fun _ ↦
  not_fSpace CompactHausdorff.extremallyDisconnected_fSpace

/-- `Space` is not linearly orderable (every linearly orderable Corson compactum is metrizable). -/
theorem not_linearlyOrderable :
    ¬(∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder) := fun h ↦
  have : CorsonCompactSpace Space := corsonCompactSpace
  not_metrizableSpace (CompactHausdorff.corsonCompact_linearlyOrderable_metrizable h)

/-- `Space` is not dyadic. -/
theorem not_dyadicSpace : ¬DyadicSpace Space := fun _ ↦
  not_ccc CompactHausdorff.dyadic_ccc

/-- `Space` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  intro hconn
  rcases isClopen_iff.1 (isClopen_cone (leftChild root)) with hempty | huniv
  · obtain ⟨x, hx⟩ := cone_nonempty (leftChild root)
    rw [hempty] at hx
    exact hx
  · obtain ⟨y, hy⟩ := cone_nonempty (rightChild root)
    have hL : y.val (leftChild root) = true := by
      have : y ∈ cone (leftChild root) := huniv.symm ▸ mem_univ y
      exact this
    rcases y.property.1 (leftChild root) (rightChild root) hL hy with h | h
    · rcases h with ⟨_, hpre⟩ | ⟨_, hne, _⟩
      · obtain ⟨t, ht⟩ := hpre
        simp only [leftChild, List.append_assoc, List.cons_append, List.nil_append, rightChild,
            List.append_cancel_left_eq, List.cons.injEq, Bool.false_eq_true, false_and] at ht
      · exact hne rfl
    · rcases h with ⟨_, hpre⟩ | ⟨_, hne, _⟩
      · obtain ⟨t, ht⟩ := hpre
        simp only [rightChild, List.append_assoc, List.cons_append, List.nil_append, leftChild,
            List.append_cancel_left_eq, List.cons.injEq, Bool.true_eq_false, false_and] at ht
      · exact hne rfl

/-- `Space` is nontrivial. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨x, hx⟩ := cone_nonempty (leftChild root)
  obtain ⟨y, hy⟩ := cone_nonempty (rightChild root)
  refine ⟨⟨x, y, fun hEq ↦ ?_⟩⟩
  have hR : x.val (rightChild root) = true := hEq ▸ hy
  rcases x.property.1 (leftChild root) (rightChild root) hx hR with h | h
  · rcases h with ⟨_, hpre⟩ | ⟨_, hne, _⟩
    · obtain ⟨t, ht⟩ := hpre
      simp only [leftChild, List.append_assoc, List.cons_append, List.nil_append, rightChild,
          List.append_cancel_left_eq, List.cons.injEq, Bool.false_eq_true, false_and] at ht
    · exact hne rfl
  · rcases h with ⟨_, hpre⟩ | ⟨_, hne, _⟩
    · obtain ⟨t, ht⟩ := hpre
      simp only [rightChild, List.append_assoc, List.cons_append, List.nil_append, leftChild,
          List.append_cancel_left_eq, List.cons.injEq, Bool.true_eq_false, false_and] at ht
    · exact hne rfl

end TopologyByExample.FirstCountableCorsonNonEberlein

/-! ### Section 7: Yakovlev's covering structure theorem for Eberlein compacta -/

namespace TopologyByExample.CompactHausdorff

universe u v

/-- Open rational box in Yakovlev's covering construction for an embedding `e : X → c₀(Γ)`. -/
private def eberleinBox {X Γ : Type u} (e : X → Γ → ℝ) (m : ℕ)
    (q : Finset (Γ × ULift.{u} ℤ)) : Set X :=
  { z : X | ∀ p ∈ q,
    (1 : ℝ) / (3 * ((m : ℝ) + 1)) < |e z p.1| ∧
    |e z p.1 - (p.2.down : ℝ) / (4 * ((m : ℝ) + 1))| < (2 : ℝ) / ((m : ℝ) + 1) }

/-- Closed rational cell in Yakovlev's covering construction for an embedding `e : X → c₀(Γ)`. -/
private def eberleinCell {X Γ : Type u} (e : X → Γ → ℝ) (m : ℕ)
    (q : Finset (Γ × ULift.{u} ℤ)) : Set X :=
  { y : X | (∀ p ∈ q, |e y p.1 - (p.2.down : ℝ) / (4 * ((m : ℝ) + 1))| ≤
        (1 : ℝ) / (4 * ((m : ℝ) + 1))) ∧
      (∀ γ : Γ, (∀ k : ULift.{u} ℤ, (γ, k) ∉ q) → |e y γ| ≤ (1 : ℝ) / ((m : ℝ) + 1)) }

private theorem eberleinBox_isOpen {X Γ : Type u} [TopologicalSpace X] {e : X → Γ → ℝ}
    (he : Continuous e) (m : ℕ) (q : Finset (Γ × ULift.{u} ℤ)) :
    IsOpen (eberleinBox e m q) := by
  have heq : eberleinBox e m q = ⋂ p ∈ q,
      ({ z : X | (1 : ℝ) / (3 * ((m : ℝ) + 1)) < |e z p.1| } ∩
       { z : X | |e z p.1 - (p.2.down : ℝ) / (4 * ((m : ℝ) + 1))| <
          (2 : ℝ) / ((m : ℝ) + 1) }) := by
    ext z; simp only [eberleinBox, one_div, mul_inv_rev, Prod.forall, ULift.forall, mem_ofPred_eq,
        mem_iInter, mem_inter_iff]
  rw [heq]
  refine isOpen_biInter_finset fun p _ ↦ ?_
  have hcont : Continuous (fun z : X ↦ e z p.1) := (continuous_apply p.1).comp he
  exact (isOpen_lt continuous_const hcont.abs).inter
    (isOpen_lt (hcont.sub continuous_const).abs continuous_const)

private theorem eberleinCell_isClosed {X Γ : Type u} [TopologicalSpace X] {e : X → Γ → ℝ}
    (he : Continuous e) (m : ℕ) (q : Finset (Γ × ULift.{u} ℤ)) :
    IsClosed (eberleinCell e m q) := by
  have heq : eberleinCell e m q =
      (⋂ p ∈ q, { y : X | |e y p.1 - (p.2.down : ℝ) / (4 * ((m : ℝ) + 1))| ≤
        (1 : ℝ) / (4 * ((m : ℝ) + 1)) }) ∩
      (⋂ (γ : Γ) (_ : ∀ k : ULift.{u} ℤ, (γ, k) ∉ q),
        { y : X | |e y γ| ≤ (1 : ℝ) / ((m : ℝ) + 1) }) := by
    ext y; simp only [eberleinCell, one_div, mul_inv_rev, Prod.forall, ULift.forall, mem_ofPred_eq,
        mem_inter_iff, mem_iInter]
  rw [heq]
  refine (isClosed_biInter fun p _ ↦ ?_).inter
    (isClosed_iInter fun γ ↦ isClosed_iInter fun _ ↦ ?_)
  · have hcont : Continuous (fun y : X ↦ e y p.1) := (continuous_apply p.1).comp he
    exact isClosed_le (hcont.sub continuous_const).abs continuous_const
  · have hcont : Continuous (fun y : X ↦ e y γ) := (continuous_apply γ).comp he
    exact isClosed_le hcont.abs continuous_const

private theorem eberleinBox_pointFinite {X Γ : Type u} {e : X → Γ → ℝ}
    (hc0 : ∀ (x : X) (ε : ℝ), 0 < ε → { γ : Γ | ε ≤ |e x γ| }.Finite)
    (m : ℕ) (z : X) : { q : Finset (Γ × ULift.{u} ℤ) | z ∈ eberleinBox e m q }.Finite := by
  classical
  have hmpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  let Sγ : Set Γ := { γ : Γ | (1 : ℝ) / (3 * ((m : ℝ) + 1)) ≤ |e z γ| }
  have hSγ_fin : Sγ.Finite := hc0 z ((1 : ℝ) / (3 * ((m : ℝ) + 1))) (by positivity)
  let box : Γ → Set (ULift.{u} ℤ) := fun γ ↦
    ULift.up '' (Icc (⌊4 * ((m : ℝ) + 1) * e z γ - 8⌋ : ℤ) ⌈4 * ((m : ℝ) + 1) * e z γ + 8⌉)
  have hbox_fin : ∀ γ, (box γ).Finite := fun γ ↦ (Set.finite_Icc _ _).image _
  let P : Set (Γ × ULift.{u} ℤ) := ⋃ γ ∈ Sγ, (fun k ↦ (γ, k)) '' box γ
  have hP_fin : P.Finite := hSγ_fin.biUnion fun γ _ ↦ (hbox_fin γ).image _
  have hsub : { q : Finset (Γ × ULift.{u} ℤ) | z ∈ eberleinBox e m q } ⊆
      { q : Finset (Γ × ULift.{u} ℤ) | (q : Set (Γ × ULift.{u} ℤ)) ⊆ P } := by
    intro q hq p hpq
    have h1 := (hq p hpq).1
    have h2 := (hq p hpq).2
    refine mem_iUnion₂.2 ⟨p.1, h1.le, p.2, ?_, rfl⟩
    refine ⟨p.2.down, ⟨?_, ?_⟩, rfl⟩
    · have habs := abs_lt.1 h2
      have hmul : 4 * ((m : ℝ) + 1) * e z p.1 - 8 < (p.2.down : ℝ) := by
        have hpos4 : (0 : ℝ) < 4 * ((m : ℝ) + 1) := by positivity
        have hstep := mul_lt_mul_of_pos_left habs.2 hpos4
        field_simp at hstep
        linarith
      exact Int.floor_le_iff.2 (by linarith)
    · have habs := abs_lt.1 h2
      have hmul : (p.2.down : ℝ) < 4 * ((m : ℝ) + 1) * e z p.1 + 8 := by
        have hpos4 : (0 : ℝ) < 4 * ((m : ℝ) + 1) := by positivity
        have hstep := mul_lt_mul_of_pos_left habs.1 hpos4
        field_simp at hstep
        linarith
      exact Int.le_ceil_iff.2 (by linarith)
  let Pfin : Finset (Γ × ULift.{u} ℤ) := hP_fin.toFinset
  refine (Pfin.powerset.finite_toSet).subset fun q hq ↦ ?_
  rw [Finset.mem_coe, Finset.mem_powerset]
  intro p hpq
  exact hP_fin.mem_toFinset.2 (hsub hq hpq)

/-- **Yakovlev's open-subspace covering theorem for Eberlein compacta (1980):**
every open subspace `U` of an Eberlein compact space `X` admits a `σ`-point-finite open cover
`⋃ n : ℕ, 𝒰 n` by open sets whose closures in `X` are compact subsets of `U`.

Consequently, every open subspace of an Eberlein compactum is locally compact and
`σ`-metacompact (hence submetacompact and meta-Lindelöf); under `V = L` (Watson 1982 / Balogh
1989) or `MA(ℵ₁)` (Gruenhage–Koszmider 1996), every completely normal (`T₅*`) Eberlein
compactum is therefore hereditarily paracompact. -/
theorem eberleinCompact_open_sigmaPointFinite_compactClosure
    {X : Type u} [TopologicalSpace X] [hEb : EberleinCompactSpace X]
    {U : Set X} (hUo : IsOpen U) :
    ∃ (ι : ℕ → Type u) (W : (n : ℕ) → ι n → Set X),
      (∀ n i, IsOpen (W n i)) ∧
      (∀ n i, closure (W n i) ⊆ U ∧ IsCompact (closure (W n i))) ∧
      (∀ (n : ℕ) (x : X), { i : ι n | x ∈ W n i }.Finite) ∧
      (⋃ n : ℕ, ⋃ i : ι n, W n i) = U := by
  classical
  rcases hEb.out with ⟨hComp, hT2, Γ, e, he, hc0⟩
  have : CompactSpace X := hComp
  have : T2Space X := hT2
  let B := eberleinBox e
  let C := eberleinCell e
  let ι : ℕ → Type u := fun m ↦ { q : Finset (Γ × ULift.{u} ℤ) // C m q ⊆ U ∧ C m q ⊆ B m q }
  have hexW : ∀ (m : ℕ) (i : ι m), ∃ W : Set X,
      IsOpen W ∧ C m i.val ⊆ W ∧ closure W ⊆ U ∧ W ⊆ B m i.val := by
    intro m i
    have hsub : C m i.val ⊆ U ∩ B m i.val := subset_inter i.property.1 i.property.2
    obtain ⟨W, V, hWo, hVo, hCW, hcomplV, hdisj⟩ :=
      normal_separation (eberleinCell_isClosed he.continuous m i.val)
        (hUo.inter (eberleinBox_isOpen he.continuous m i.val)).isClosed_compl
        (disjoint_compl_right_iff_subset.2 hsub)
    have hclW : closure W ⊆ U ∩ B m i.val := by
      have hsubVc : closure W ⊆ Vᶜ := closure_minimal hdisj.subset_compl_right hVo.isClosed_compl
      exact hsubVc.trans (compl_subset_comm.1 hcomplV)
    exact ⟨W, hWo, hCW, hclW.trans inter_subset_left,
      subset_closure.trans (hclW.trans inter_subset_right)⟩
  choose W hWo hCW hclW hWB using hexW
  refine ⟨ι, W, hWo, fun m i ↦ ⟨hclW m i, isClosed_closure.isCompact⟩, fun m x ↦ ?_, ?_⟩
  · refine ((eberleinBox_pointFinite hc0 m x).preimage Subtype.val_injective.injOn).subset
      fun i hi ↦ hWB m i hi
  · refine Subset.antisymm
      (iUnion_subset fun m ↦ iUnion_subset fun i ↦ subset_closure.trans (hclW m i)) ?_
    intro x hxU
    obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.1 (he.isInducing.eq_induced ▸ hUo)
    have hexV : e x ∈ V := by rwa [← hVU] at hxU
    obtain ⟨G, u, hu, hGu⟩ := isOpen_pi_iff.1 hVo (e x) hexV
    have hδex : ∀ γ : G, ∃ δ : ℝ, 0 < δ ∧ Metric.ball (e x γ.val) δ ⊆ u γ.val := fun γ ↦
      Metric.isOpen_iff.1 (hu γ.val γ.property).1 (e x γ.val) (hu γ.val γ.property).2
    choose δOf hδpos hδsub using hδex
    let δ : ℝ := if hne : G.Nonempty then
      (G.attach.image fun γ ↦ δOf γ).min'
        (Finset.image_nonempty.2 (Finset.attach_nonempty_iff.2 hne))
      else 1
    have hδ_pos : 0 < δ := by
      dsimp only [δ]
      split_ifs with hne
      · have hmem := Finset.min'_mem (G.attach.image fun γ ↦ δOf γ)
          (Finset.image_nonempty.2 (Finset.attach_nonempty_iff.2 hne))
        obtain ⟨γ, _, hEq⟩ := Finset.mem_image.1 hmem
        exact hEq ▸ hδpos γ
      · exact zero_lt_one
    have hδ_le : ∀ γ (hγ : γ ∈ G), δ ≤ δOf ⟨γ, hγ⟩ := fun γ hγ ↦ by
      have hne : G.Nonempty := ⟨γ, hγ⟩
      simp only [δ, hne, ↓reduceDIte]
      exact Finset.min'_le (G.attach.image fun γ ↦ δOf γ) (δOf ⟨γ, hγ⟩)
        (Finset.mem_image.2 ⟨⟨γ, hγ⟩, Finset.mem_attach _ _, rfl⟩)
    obtain ⟨m, hm⟩ := exists_nat_gt ((4 : ℝ) / δ)
    have hmpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    have h4m : (4 : ℝ) / ((m : ℝ) + 1) < δ := by
      rw [div_lt_iff₀ hmpos]
      have h1 : (4 : ℝ) < δ * (m : ℝ) := (div_lt_iff₀ hδ_pos).1 hm |> fun h ↦ by linarith
      nlinarith
    let Fset : Set Γ := { γ : Γ | (1 : ℝ) / ((m : ℝ) + 1) ≤ |e x γ| }
    have hFfin : Fset.Finite := hc0 x ((1 : ℝ) / ((m : ℝ) + 1)) (by positivity)
    let q : Finset (Γ × ULift.{u} ℤ) :=
      hFfin.toFinset.image fun γ ↦ (γ, ULift.up ⌊4 * ((m : ℝ) + 1) * e x γ⌋)
    have hpos4 : (0 : ℝ) < 4 * ((m : ℝ) + 1) := by positivity
    have hfloor_err : ∀ γ : Γ,
        |e x γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))| ≤
          (1 : ℝ) / (4 * ((m : ℝ) + 1)) := fun γ ↦ by
      have hle1 : (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) ≤ 4 * ((m : ℝ) + 1) * e x γ := Int.floor_le _
      have hlt2 : 4 * ((m : ℝ) + 1) * e x γ - 1 < (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) :=
        Int.sub_one_lt_floor _
      have hnonneg : 0 ≤ e x γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1)) := by
        rw [sub_nonneg, div_le_iff₀ hpos4]
        linarith
      rw [abs_of_nonneg hnonneg, sub_le_iff_le_add, ← add_div, le_div_iff₀ hpos4]
      linarith
    have hxC : x ∈ C m q := by
      refine ⟨?_, ?_⟩
      · intro p hp
        obtain ⟨γ, _, rfl⟩ := Finset.mem_image.1 hp
        exact hfloor_err γ
      · intro γ hnot
        by_contra hgt
        push Not at hgt
        have hγF : γ ∈ hFfin.toFinset := hFfin.mem_toFinset.2 hgt.le
        exact hnot (ULift.up ⌊4 * ((m : ℝ) + 1) * e x γ⌋)
          (Finset.mem_image.2 ⟨γ, hγF, rfl⟩)
    have hCU : C m q ⊆ U := fun y hy ↦ by
      rw [← hVU]
      apply hGu
      intro γ hγG
      apply hδsub ⟨γ, hγG⟩
      rw [Metric.mem_ball, Real.dist_eq]
      by_cases hγF : γ ∈ hFfin.toFinset
      · have hp : (γ, ULift.up ⌊4 * ((m : ℝ) + 1) * e x γ⌋) ∈ q :=
          Finset.mem_image.2 ⟨γ, hγF, rfl⟩
        have hy1 := hy.1 _ hp
        have hx1 := hfloor_err γ
        have htri : |e y γ - e x γ| ≤
            |e y γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))| +
            |e x γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))| := by
          have heq : e y γ - e x γ =
              (e y γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))) -
              (e x γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))) := by ring
          rw [heq]; exact abs_sub _ _
        have hbound : (1 : ℝ) / (4 * ((m : ℝ) + 1)) + (1 : ℝ) / (4 * ((m : ℝ) + 1)) <
            (4 : ℝ) / ((m : ℝ) + 1) := by
          have : (0 : ℝ) < (m : ℝ) + 1 := hmpos
          field_simp
          linarith
        exact (htri.trans (add_le_add hy1 hx1)).trans_lt
          (hbound.trans (h4m.trans_le (hδ_le γ hγG)))
      · have hxle : |e x γ| ≤ (1 : ℝ) / ((m : ℝ) + 1) := by
          have : ¬((1 : ℝ) / ((m : ℝ) + 1) ≤ |e x γ|) := fun h ↦ hγF (hFfin.mem_toFinset.2 h)
          exact (not_le.1 this).le
        have hyle : |e y γ| ≤ (1 : ℝ) / ((m : ℝ) + 1) := by
          refine hy.2 γ fun k hk ↦ ?_
          obtain ⟨γ', hγ'F, hEq⟩ := Finset.mem_image.1 hk
          have hγEq : γ' = γ := congrArg Prod.fst hEq
          exact hγF (hγEq ▸ hγ'F)
        have htri : |e y γ - e x γ| ≤ |e y γ| + |e x γ| := abs_sub _ _
        have hbound : (1 : ℝ) / ((m : ℝ) + 1) + (1 : ℝ) / ((m : ℝ) + 1) <
            (4 : ℝ) / ((m : ℝ) + 1) := by
          have : (0 : ℝ) < (m : ℝ) + 1 := hmpos
          field_simp
          linarith
        exact (htri.trans (add_le_add hyle hxle)).trans_lt
          (hbound.trans (h4m.trans_le (hδ_le γ hγG)))
    have hCB : C m q ⊆ B m q := fun y hy p hp ↦ by
      obtain ⟨γ, hγF, rfl⟩ := Finset.mem_image.1 hp
      have hγge : (1 : ℝ) / ((m : ℝ) + 1) ≤ |e x γ| := hFfin.mem_toFinset.1 hγF
      have hy1 : |e y γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))| ≤
          (1 : ℝ) / (4 * ((m : ℝ) + 1)) := hy.1 _ hp
      have hx1 := hfloor_err γ
      have hdiff : |e x γ - e y γ| ≤ (1 : ℝ) / (2 * ((m : ℝ) + 1)) := by
        have heq : e x γ - e y γ =
            (e x γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))) -
            (e y γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))) := by ring
        calc
          |e x γ - e y γ| ≤
              |e x γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))| +
              |e y γ - (⌊4 * ((m : ℝ) + 1) * e x γ⌋ : ℝ) / (4 * ((m : ℝ) + 1))| := by
            rw [heq]; exact abs_sub _ _
          _ ≤ (1 : ℝ) / (4 * ((m : ℝ) + 1)) + (1 : ℝ) / (4 * ((m : ℝ) + 1)) :=
            add_le_add hx1 hy1
          _ = (1 : ℝ) / (2 * ((m : ℝ) + 1)) := by field_simp; ring
      have h1 : (1 : ℝ) / (3 * ((m : ℝ) + 1)) < |e y γ| := by
        have htri : |e x γ| - |e y γ| ≤ |e x γ - e y γ| := abs_sub_abs_le_abs_sub _ _
        have hge2 : (1 : ℝ) / (2 * ((m : ℝ) + 1)) ≤ |e y γ| := by
          have : (1 : ℝ) / ((m : ℝ) + 1) - (1 : ℝ) / (2 * ((m : ℝ) + 1)) =
              (1 : ℝ) / (2 * ((m : ℝ) + 1)) := by field_simp; ring
          linarith
        have hlt32 : (1 : ℝ) / (3 * ((m : ℝ) + 1)) < (1 : ℝ) / (2 * ((m : ℝ) + 1)) := by
          have : (0 : ℝ) < (m : ℝ) + 1 := hmpos
          field_simp
          linarith
        exact hlt32.trans_le hge2
      exact ⟨h1, hy1.trans_lt (by have : (0 : ℝ) < (m : ℝ) + 1 := hmpos; field_simp; linarith)⟩
    exact mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨⟨q, hCU, hCB⟩, hCW m ⟨q, hCU, hCB⟩ hxC⟩⟩

/-- **Yakovlev's theorem (1980):** every Eberlein compact space is hereditarily `σ`-metacompact —
every open family `(U i)_{i : I}` admits a `σ`-point-finite open refinement with the same union
(hence every open cover of any subspace `S ⊆ X` has a `σ`-point-finite open refinement). -/
theorem eberleinCompact_hereditarilySigmaMetacompact
    {X : Type u} [TopologicalSpace X] [EberleinCompactSpace X]
    {I : Type v} {U : I → Set X} (hUo : ∀ i, IsOpen (U i)) :
    ∃ (κ : ℕ → Type (max u v)) (V : (n : ℕ) → κ n → Set X),
      (∀ n k, IsOpen (V n k)) ∧
      (∀ n k, ∃ i : I, V n k ⊆ U i) ∧
      (∀ (n : ℕ) (x : X), { k : κ n | x ∈ V n k }.Finite) ∧
      (⋃ n : ℕ, ⋃ k : κ n, V n k) = ⋃ i : I, U i := by
  classical
  obtain ⟨ι, W, hWo, hWcl, hWpf, hWcov⟩ :=
    eberleinCompact_open_sigmaPointFinite_compactClosure (isOpen_iUnion hUo)
  have hfin : ∀ (n : ℕ) (j : ι n), ∃ F : Finset I, closure (W n j) ⊆ ⋃ i ∈ F, U i := fun n j ↦
    (hWcl n j).2.elim_finite_subcover U hUo (hWcl n j).1
  choose F hF using hfin
  let κ : ℕ → Type (max u v) := fun n ↦ (j : ι n) × { i : I // i ∈ F n j }
  let V : (n : ℕ) → κ n → Set X := fun n k ↦ W n k.1 ∩ U k.2.val
  refine ⟨κ, V, fun n k ↦ (hWo n k.1).inter (hUo k.2.val),
    fun n k ↦ ⟨k.2.val, inter_subset_right⟩, fun n x ↦ ?_, ?_⟩
  · have hJ : { j : ι n | x ∈ W n j }.Finite := hWpf n x
    have hsub : { k : κ n | x ∈ V n k } ⊆
        ⋃ j ∈ { j : ι n | x ∈ W n j }, (fun i : { i : I // i ∈ F n j } ↦ (⟨j, i⟩ : κ n)) ''
          (Set.univ : Set { i : I // i ∈ F n j }) := by
      rintro ⟨j, i⟩ ⟨hxW, _⟩
      exact mem_iUnion₂.2 ⟨j, hxW, i, mem_univ _, rfl⟩
    refine (hJ.biUnion fun j _ ↦ ?_).subset hsub
    have : Finite { i : I // i ∈ F n j } := (F n j).finite_toSet.to_subtype
    exact Set.finite_univ.image _
  · refine Subset.antisymm
      (iUnion_subset fun n ↦ iUnion_subset fun k ↦
        inter_subset_right.trans (subset_iUnion U k.2.val))
      fun x hx ↦ ?_
    rw [← hWcov] at hx
    obtain ⟨n, hxn⟩ := mem_iUnion.1 hx
    obtain ⟨j, hxj⟩ := mem_iUnion.1 hxn
    obtain ⟨i, hiF, hxi⟩ := mem_iUnion₂.1 (hF n j (subset_closure hxj))
    exact mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨⟨j, ⟨i, hiF⟩⟩, hxj, hxi⟩⟩

end TopologyByExample.CompactHausdorff
