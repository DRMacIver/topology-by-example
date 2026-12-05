import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_4.I5_4_3
import Engelking.Ch5.S5_4.I5_4_4
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the recursion (2) of Engelking 5.4.5. Lean index `n` corresponds to the book's `𝓑_{n+1}`, so
-- `Bs 0` is the book's `𝓑_1` and `Bs (n + 1)` is the book's `𝓑_{n+2}`. The union `⋃ k ≤ n, Bs k` is the
-- book's `⋃_{j=1}^{i-1} 𝓑_j` with `i = n + 2`.
/-- Engelking 5.4.5 (the recursion (2)): `Bs` is the sequence obtained from the base `𝓑` by taking maximal
members, first of `𝓑` itself, and then repeatedly of `𝓑` with the earlier terms removed and the open
one-point sets added. -/
def IsSeqOf545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) (Bs : ℕ → Set (Set X)) : Prop :=
  Bs 0 = maximalMembers 𝓑 ∧
    ∀ n : ℕ, Bs (n + 1) = maximalMembers ((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X)

/-- The family whose maximal members form the `n`-th term: `𝓑` itself for `n = 0`, and otherwise
`(𝓑 \ U) ∪ 𝓘(X)` where `U` is the union of the earlier terms. -/
private def stageBase545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) : ℕ → Set (Set X) → Set (Set X)
  | 0, _ => 𝓑
  | _ + 1, U => (𝓑 \ U) ∪ openSingletons X

/-- The running union of the terms: `accum545 𝓑 n` is the union of the terms with index `< n`. -/
private def accum545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) : ℕ → Set (Set X)
  | 0 => ∅
  | n + 1 => accum545 𝓑 n ∪ maximalMembers (stageBase545 𝓑 n (accum545 𝓑 n))

/-- The `n`-th term of the constructed sequence. -/
private def seq545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) (n : ℕ) : Set (Set X) :=
  maximalMembers (stageBase545 𝓑 n (accum545 𝓑 n))

/-- Splitting off the last term of a union over `k ≤ n + 1`. -/
private theorem iUnion_le_succ545 {X : Type u} (Bs : ℕ → Set (Set X)) (n : ℕ) :
    (⋃ k ≤ n + 1, Bs k) = (⋃ k ≤ n, Bs k) ∪ Bs (n + 1) := by
  ext A
  simp only [mem_iUnion, mem_union, exists_prop]
  constructor
  · rintro ⟨k, hk, hA⟩
    rcases Nat.lt_or_ge k (n + 1) with h | h
    · exact Or.inl ⟨k, Nat.lt_succ_iff.1 h, hA⟩
    · have : k = n + 1 := le_antisymm hk h
      subst this
      exact Or.inr hA
  · rintro (⟨k, hk, hA⟩ | hA)
    · exact ⟨k, Nat.le_succ_of_le hk, hA⟩
    · exact ⟨n + 1, le_rfl, hA⟩

private theorem accum545_succ_eq {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) (n : ℕ) :
    accum545 𝓑 (n + 1) = ⋃ k ≤ n, seq545 𝓑 k := by
  induction n with
  | zero => ext A; simp [accum545, seq545]
  | succ n ih =>
    rw [iUnion_le_succ545, ← ih]
    rfl

/-- Engelking 5.4.5 (well-definedness): the recursion of 5.4.5 can be carried out, so there is a sequence
satisfying it. -/
theorem exists_isSeqOf545 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) :
    ∃ Bs : ℕ → Set (Set X), IsSeqOf545 𝓑 Bs := by
  refine ⟨seq545 𝓑, rfl, fun n => ?_⟩
  show maximalMembers (stageBase545 𝓑 (n + 1) (accum545 𝓑 (n + 1))) = _
  rw [accum545_succ_eq]
  rfl

/-- Every maximal-member family of a point-regular base is an open cover, once it covers. -/
private theorem isOpenCoverSet_maximalMembers_of_isPointRegularBase {X : Type u} [TopologicalSpace X]
    {𝒞 : Set (Set X)} (h : IsPointRegularBase 𝒞) : IsOpenCoverSet (maximalMembers 𝒞) := by
  exact ⟨IsPointRegularBase.sUnion_maximalMembers_eq_univ h,
    fun A hA => h.1.1 A (maximalMembers_subset _ hA)⟩

/-- Stage lemma: with `𝓑` point-regular and `Bs` the recursion, each base `(𝓑 \ ⋃_{k ≤ n} Bs k) ∪ 𝓘(X)` is
point-regular. Induction via Lemma 5.4.4 and the covering/point-finiteness from Lemma 5.4.3. -/
private theorem isPointRegularBase_stage545 {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    IsPointRegularBase ((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) := by
  induction n with
  | zero =>
    have hB0 : Bs 0 = maximalMembers 𝓑 := hBs.1
    have hsub : Bs 0 ⊆ 𝓑 := by
      rw [hB0]; exact maximalMembers_subset _
    have hcov : IsCoverSet (Bs 0) := by
      rw [hB0]; exact IsPointRegularBase.sUnion_maximalMembers_eq_univ h𝓑
    have hpf : PointFiniteSet (Bs 0) := by
      rw [hB0]; exact IsPointRegularBase.maximalMembers_pointFinite h𝓑
    have h0 : (⋃ k ≤ 0, Bs k) = Bs 0 := by simp
    rw [h0]
    exact isPointRegularBase_diff_union_openSingletons X h𝓑 hsub hcov hpf
  | succ n ih =>
    have hsub : Bs (n + 1) ⊆ (𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X := by
      rw [hBs.2 n]; exact maximalMembers_subset _
    have hcov : IsCoverSet (Bs (n + 1)) := by
      rw [hBs.2 n]; exact IsPointRegularBase.sUnion_maximalMembers_eq_univ ih
    have hpf : PointFiniteSet (Bs (n + 1)) := by
      rw [hBs.2 n]; exact IsPointRegularBase.maximalMembers_pointFinite ih
    have key := isPointRegularBase_diff_union_openSingletons X ih hsub hcov hpf
    have heq : (((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) \ Bs (n + 1)) ∪ openSingletons X
        = (𝓑 \ ⋃ k ≤ n + 1, Bs k) ∪ openSingletons X := by
      rw [iUnion_le_succ545]
      ext A
      simp only [mem_union, mem_sdiff]
      tauto
    rw [heq] at key
    exact key

/-- Regular analogue of `isPointRegularBase_stage545`. -/
private theorem isRegularBase_stage545 {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    IsRegularBase ((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) := by
  induction n with
  | zero =>
    have hB0 : Bs 0 = maximalMembers 𝓑 := hBs.1
    have hsub : Bs 0 ⊆ 𝓑 := by
      rw [hB0]; exact maximalMembers_subset _
    have hcov : IsCoverSet (Bs 0) := by
      rw [hB0]; exact IsRegularBase.sUnion_maximalMembers_eq_univ h𝓑
    have hpf : PointFiniteSet (Bs 0) := by
      rw [hB0]; exact IsPointRegularBase.maximalMembers_pointFinite (IsRegularBase.isPointRegularBase h𝓑)
    have h0 : (⋃ k ≤ 0, Bs k) = Bs 0 := by simp
    rw [h0]
    exact isRegularBase_diff_union_openSingletons X h𝓑 hsub hcov hpf
  | succ n ih =>
    have hsub : Bs (n + 1) ⊆ (𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X := by
      rw [hBs.2 n]; exact maximalMembers_subset _
    have hcov : IsCoverSet (Bs (n + 1)) := by
      rw [hBs.2 n]; exact IsRegularBase.sUnion_maximalMembers_eq_univ ih
    have hpf : PointFiniteSet (Bs (n + 1)) := by
      rw [hBs.2 n]; exact IsPointRegularBase.maximalMembers_pointFinite (IsRegularBase.isPointRegularBase ih)
    have key := isRegularBase_diff_union_openSingletons X ih hsub hcov hpf
    have heq : (((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) \ Bs (n + 1)) ∪ openSingletons X
        = (𝓑 \ ⋃ k ≤ n + 1, Bs k) ∪ openSingletons X := by
      rw [iUnion_le_succ545]
      ext A
      simp only [mem_union, mem_sdiff]
      tauto
    rw [heq] at key
    exact key

/-- Engelking 5.4.5: for a point-regular base `𝓑` of a `T₁`-space, every term of the sequence defined by the
recursion is an open cover of `X`. -/
theorem isOpenCoverSet_of_isSeqOf545_of_isPointRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    IsOpenCoverSet (Bs n) := by
  cases n with
  | zero =>
    rw [hBs.1]
    exact isOpenCoverSet_maximalMembers_of_isPointRegularBase h𝓑
  | succ n =>
    rw [hBs.2 n]
    exact isOpenCoverSet_maximalMembers_of_isPointRegularBase (isPointRegularBase_stage545 h𝓑 hBs n)

/-- Engelking 5.4.5: for a regular base `𝓑` of a `T₁`-space, every term of the sequence defined by the
recursion is an open cover of `X`. -/
theorem isOpenCoverSet_of_isSeqOf545_of_isRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    IsOpenCoverSet (Bs n) :=
  isOpenCoverSet_of_isSeqOf545_of_isPointRegularBase (IsRegularBase.isPointRegularBase h𝓑) hBs n

/-- Engelking 5.4.5: for a point-regular base `𝓑` of a `T₁`-space, every term of the sequence defined by the
recursion is a point-finite family. -/
theorem pointFiniteSet_of_isSeqOf545_of_isPointRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    PointFiniteSet (Bs n) := by
  cases n with
  | zero =>
    rw [hBs.1]
    exact IsPointRegularBase.maximalMembers_pointFinite h𝓑
  | succ n =>
    rw [hBs.2 n]
    exact IsPointRegularBase.maximalMembers_pointFinite (isPointRegularBase_stage545 h𝓑 hBs n)

/-- Engelking 5.4.5: for a regular base `𝓑` of a `T₁`-space, every term of the sequence defined by the
recursion is a locally finite family. -/
theorem locallyFiniteSet_of_isSeqOf545_of_isRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs)
    (n : ℕ) :
    LocallyFiniteSet (Bs n) := by
  cases n with
  | zero =>
    rw [hBs.1]
    exact IsRegularBase.maximalMembers_locallyFinite h𝓑
  | succ n =>
    rw [hBs.2 n]
    exact IsRegularBase.maximalMembers_locallyFinite (isRegularBase_stage545 h𝓑 hBs n)

/-- Every open one-point set is a member of any base: a base member inside `{x}` containing `x` must be `{x}`. -/
private theorem openSingletons_subset545 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)} (hB : IsBase 𝓑) :
    openSingletons X ⊆ 𝓑 := by
  intro S hS
  obtain ⟨hSo, x, rfl⟩ := mem_openSingletons_iff.1 hS
  obtain ⟨A, hAB, hEq⟩ := hB.2 {x} hSo (Set.singleton_nonempty x)
  have hxA : x ∈ ⋃₀ A := by
    rw [← hEq]
    exact Set.mem_singleton x
  obtain ⟨T, hTA, hxT⟩ := hxA
  have hTsub : T ⊆ {x} := fun y hy => by
    rw [hEq]
    exact ⟨T, hTA, hy⟩
  have hT : T = {x} := Set.Subset.antisymm hTsub (Set.singleton_subset_iff.2 hxT)
  have hTB : T ∈ 𝓑 := hAB hTA
  rwa [hT] at hTB

/-- Stage argument for 5.4.5: for a point-regular base `𝓑` of a space whose empty set is not a member,
the union of the recursively defined sequence is `𝓑`. A member `U` is placed at the stage after all its
strict supersets in `𝓑` (finitely many, by point-regularity) have been placed. -/
private theorem sUnion_range_aux545 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (h𝓑 : IsPointRegularBase 𝓑) (hnemp : ∅ ∉ 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs) :
    ⋃ n : ℕ, Bs n = 𝓑 := by
  obtain ⟨hB, hfin⟩ := h𝓑
  apply Set.Subset.antisymm
  · intro A hA
    obtain ⟨n, hAn⟩ := mem_iUnion.1 hA
    cases n with
    | zero =>
      rw [hBs.1] at hAn
      exact maximalMembers_subset _ hAn
    | succ n =>
      rw [hBs.2 n] at hAn
      rcases maximalMembers_subset _ hAn with h1 | h2
      · exact h1.1
      · exact openSingletons_subset545 hB h2
  · intro U hU
    have key : ∀ m : ℕ, ∀ U ∈ 𝓑, {A ∈ 𝓑 | U ⊂ A}.ncard = m → ∃ n, U ∈ Bs n := by
      intro m
      induction m using Nat.strong_induction_on with
      | _ m ih =>
        intro U hU hm
        have hUne : U.Nonempty := by
          by_contra hc
          rw [Set.not_nonempty_iff_eq_empty] at hc
          exact hnemp (hc ▸ hU)
        obtain ⟨x, hx⟩ := hUne
        have hTfin : {A ∈ 𝓑 | U ⊂ A}.Finite := by
          refine (hfin x U ⟨hB.1 U hU, hx⟩).subset ?_
          intro A hA
          obtain ⟨hAB, hUA⟩ := hA
          obtain ⟨y, hyA, hyU⟩ := Set.exists_of_ssubset hUA
          exact ⟨hAB, hUA.1 hx, y, hyA, hyU⟩
        -- strict supersets of a strict superset of `U` are strictly fewer than those of `U`
        have hsub_lt : ∀ V ∈ {A ∈ 𝓑 | U ⊂ A}, {A ∈ 𝓑 | V ⊂ A}.ncard < m := by
          intro V hV
          rw [← hm]
          have hsub : {A ∈ 𝓑 | V ⊂ A} ⊆ {A ∈ 𝓑 | U ⊂ A} := fun A hA =>
            ⟨hA.1, hV.2.subset.trans_ssubset hA.2⟩
          exact Set.ncard_lt_ncard ((Set.ssubset_iff_of_subset hsub).2 ⟨V, hV, fun hVL => ssubset_irrefl V hVL.2⟩)
            hTfin
        have hex : ∀ V ∈ {A ∈ 𝓑 | U ⊂ A}, ∃ n, V ∈ Bs n := fun V hV => ih _ (hsub_lt V hV) V hV.1 rfl
        choose! g hg using hex
        set N := hTfin.toFinset.sup g with hN
        have hbound : ∀ V ∈ {A ∈ 𝓑 | U ⊂ A}, g V ≤ N := fun V hV =>
          Finset.le_sup (f := g) (hTfin.mem_toFinset.2 hV)
        by_cases hUacc : U ∈ ⋃ k ≤ N, Bs k
        · obtain ⟨k, -, hk⟩ := mem_iUnion₂.1 hUacc
          exact ⟨k, hk⟩
        · refine ⟨N + 1, ?_⟩
          rw [hBs.2 N]
          refine ⟨Or.inl ⟨hU, hUacc⟩, fun A' hA' hUA' => ?_⟩
          rcases hA' with ⟨hA'B, hA'N⟩ | hA'o
          · by_cases heq : A' = U
            · exact heq
            · exfalso
              have hmem : A' ∈ {A ∈ 𝓑 | U ⊂ A} :=
                ⟨hA'B, ssubset_iff_subset_ne.2 ⟨hUA', fun h => heq h.symm⟩⟩
              exact hA'N (mem_iUnion₂.2 ⟨g A', hbound A' hmem, hg A' hmem⟩)
          · obtain ⟨-, y, rfl⟩ := mem_openSingletons_iff.1 hA'o
            have hxy : x = y := hUA' hx
            exact Set.Subset.antisymm (Set.singleton_subset_iff.2 (hxy ▸ hx)) hUA'
    obtain ⟨n, hn⟩ := key _ U hU rfl
    exact mem_iUnion.2 ⟨n, hn⟩

/-- Engelking 5.4.5: for a point-regular base `𝓑` of a `T₁`-space, the union of the sequence defined by the
recursion is the whole base `𝓑`. -/
theorem sUnion_range_isSeqOf545_of_isPointRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) (hnemp : ∅ ∉ 𝓑) {Bs : ℕ → Set (Set X)}
    (hBs : IsSeqOf545 𝓑 Bs) :
    ⋃ n : ℕ, Bs n = 𝓑 :=
  sUnion_range_aux545 h𝓑 hnemp hBs

/-- Engelking 5.4.5: for a regular base `𝓑` of a `T₁`-space, the union of the sequence defined by the
recursion is the whole base `𝓑`. -/
theorem sUnion_range_isSeqOf545_of_isRegularBase {X : Type u} [TopologicalSpace X] [T1Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) (hnemp : ∅ ∉ 𝓑) {Bs : ℕ → Set (Set X)}
    (hBs : IsSeqOf545 𝓑 Bs) :
    ⋃ n : ℕ, Bs n = 𝓑 :=
  sUnion_range_aux545 (IsRegularBase.isPointRegularBase h𝓑) hnemp hBs

end Engelking
