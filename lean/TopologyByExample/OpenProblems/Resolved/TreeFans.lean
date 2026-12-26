/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Data.List.Basic
import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Order.Interval.Set.Infinite

/-!
# Fans of finite sequences

A fan consists of a finite sequence, its root, and infinitely many finite sequences that extend the
root and differ in the first term after the root. We construct, by a recursion of length `𝔠`, a
linearly ordered family of fans of finite sequences in a set of size `𝔠`. The nodes of a later fan
are not initial segments of nodes of earlier fans, two fans are almost incompatible, and every
sequence of pairwise incompatible finite sequences accumulates at an infinite sequence or is met by
infinitely many nodes of a fan. The construction is a variant of one by Good, Knight and Mohamad
(*On the metrizability of spaces with a sharp base*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.TreeFans

/-- A root and infinitely many finite sequences extending it, with different first terms after the
root. -/
public structure Fan (K : Type) where
  /-- The common initial segment. -/
  root : List K
  /-- The first terms after the root. -/
  val : ℕ → K
  /-- The remaining terms. -/
  tail : ℕ → List K
  val_injective : Injective val

variable {K : Type}

/-- The nodes of a fan. -/
@[expose] public def Fan.node (T : Fan K) (k : ℕ) : List K := T.root ++ T.val k :: T.tail k

/-- A node that is not an initial segment of the root is compatible with at most one node. -/
public theorem Fan.eq_of_prefix (T : Fan K) {u : List K} (hu : ¬ u <+: T.root) {j k : ℕ}
    (hj : T.node j <+: u ∨ u <+: T.node j) (hk : T.node k <+: u ∨ u <+: T.node k) : j = k := by
  have hroot (i : ℕ) (hi : T.node i <+: u ∨ u <+: T.node i) :
      T.root ++ [T.val i] <+: u := by
    have h1 : T.root ++ [T.val i] <+: T.node i := by
      refine ⟨T.tail i, ?_⟩
      simp [Fan.node]
    rcases hi with hi | hi
    · exact h1.trans hi
    · rcases List.prefix_or_prefix_of_prefix h1 hi with h | h
      · exact h
      · rcases List.prefix_concat_iff.mp h with h | h
        · exact h ▸ List.prefix_rfl
        · exact absurd h hu
  have h := (List.prefix_of_prefix_length_le (hroot j hj) (hroot k hk) (by simp)).eq_of_length
    (by simp)
  exact T.val_injective (by simpa using h)

public theorem Fan.root_prefix (T : Fan K) (k : ℕ) : T.root <+: T.node k := ⟨_, rfl⟩

public theorem Fan.node_injective (T : Fan K) {j k : ℕ} (h : T.node j <+: T.node k) : j = k :=
  T.eq_of_prefix (u := T.node k) (fun h1 ↦ by
    have := h1.length_le
    simp [Fan.node] at this) (.inl h) (.inl List.prefix_rfl)

/-- The relation between an earlier fan `A` and a later fan `T`. -/
@[expose] public def Rel (A T : Fan K) : Prop :=
  (∀ k j, ¬ T.node k <+: A.node j) ∧ ((∀ j, ¬ A.node j <+: T.root) →
    ∀ k j k' j', A.node j <+: T.node k → A.node j' <+: T.node k' → k = k' ∧ j = j')

/-! ### One step of the recursion -/

private theorem exists_root [Nonempty K] (S : ℕ → List K)
    (h0 : ¬ ∃ z : ℕ → K, ∀ n, {i | (List.range n).map z <+: S i}.Infinite) :
    ∃ t, {i | t <+: S i}.Infinite ∧ ∀ c, {i | t ++ [c] <+: S i}.Finite := by
  by_contra! hcon
  choose! c hc using hcon
  let t : ℕ → List K := fun n ↦ Nat.rec [] (fun _ u ↦ u ++ [c u]) n
  have ht (n : ℕ) : t (n + 1) = t n ++ [c (t n)] := rfl
  have hinf (n : ℕ) : {i | t n <+: S i}.Infinite := by
    induction n with
    | zero => exact infinite_univ.mono fun i _ ↦ List.nil_prefix
    | succ n ih => exact hc _ ih
  refine h0 ⟨fun n ↦ c (t n), fun n ↦ ?_⟩
  have h1 : (List.range n).map (fun n ↦ c (t n)) = t n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [List.range_succ, List.map_append, ih, ht]; rfl
  rw [h1]
  exact hinf n

private theorem exists_eq_append {t u : List K} (h : t <+: u) (hne : ¬ u <+: t) :
    ∃ c l, u = t ++ c :: l := by
  obtain ⟨l, rfl⟩ := h
  cases l with
  | nil => simp at hne
  | cons c l => exact ⟨c, l, rfl⟩

private theorem finite_prefixes (u : List K) : {v | v <+: u}.Finite :=
  (List.finite_toSet u.inits).subset fun v hv ↦ (List.mem_inits v u).mpr hv

private theorem exists_fresh {𝓐 : Set (Fan K)} (hK : #K = 𝔠) (h𝓐 : #𝓐 < 𝔠) :
    ∃ δ, ∀ A ∈ 𝓐, ∀ j, δ ∉ A.node j := by
  by_contra! hcon
  have h1 : (univ : Set K) ⊆ ⋃ A : 𝓐, ⋃ j, {d | d ∈ A.val.node j} := fun d _ ↦ by
    obtain ⟨A, hA, j, hj⟩ := hcon d
    exact mem_iUnion.mpr ⟨⟨A, hA⟩, mem_iUnion.mpr ⟨j, hj⟩⟩
  have h2 : #K ≤ #(⋃ A : 𝓐, ⋃ j, {d | d ∈ A.val.node j}) := by
    rw [← mk_univ]
    exact mk_le_mk_of_subset h1
  refine (h2.trans (mk_iUnion_le _)).not_gt ?_
  rw [hK]
  refine (mul_le_mul_right (ciSup_le' (a := ℵ₀) fun A ↦ ?_) _).trans_lt
    (mul_lt_of_lt aleph0_le_continuum h𝓐 aleph0_lt_continuum)
  exact (countable_iUnion fun j ↦ (List.finite_toSet (A.val.node j)).countable).le_aleph0

private theorem exists_indices {S : ℕ → List K} {𝓐 : Set (Fan K)}
    (hb : ∀ A ∈ 𝓐, ∀ A' ∈ 𝓐, ∀ j k, A.node j = A'.node k → A = A')
    (h1 : ∀ A ∈ 𝓐, {j | ∃ i, A.node j <+: S i}.Finite) {t : List K}
    (ht : {i | t <+: S i}.Infinite) (htc : ∀ c, {i | t ++ [c] <+: S i}.Finite)
    {c : ℕ → K} {l : ℕ → List K} (hcl : ∀ i, t <+: S i → S i = t ++ c i :: l i) :
    ∃ e : ℕ → ℕ, (∀ k, t <+: S (e k)) ∧ ∀ m n, m < n → e m ≠ e n ∧ c (e m) ≠ c (e n) ∧
      ∀ A ∈ 𝓐, (∀ j, ¬ A.node j <+: t) → (∃ j, A.node j <+: S (e m)) →
        ¬ ∃ j, A.node j <+: S (e n) := by
  classical
  refine exists_seq_of_forall_finset_exists (fun i ↦ t <+: S i) (fun i i' ↦ i ≠ i' ∧ c i ≠ c i' ∧
      ∀ A ∈ 𝓐, (∀ j, ¬ A.node j <+: t) → (∃ j, A.node j <+: S i) → ¬ ∃ j, A.node j <+: S i')
    fun s _ ↦ ?_
  let Φ (i : ℕ) : Set (Fan K) := {A ∈ 𝓐 | (∀ j, ¬ A.node j <+: t) ∧ ∃ j, A.node j <+: S i}
  have hΦ (i : ℕ) : (Φ i).Finite := by
    have h2 (A : Fan K) : ∃ j, A ∈ Φ i → A.node j <+: S i := by
      by_cases hA : A ∈ Φ i
      · obtain ⟨j, hj⟩ := hA.2.2
        exact ⟨j, fun _ ↦ hj⟩
      · exact ⟨0, fun h ↦ absurd h hA⟩
    choose j hj using h2
    exact Set.Finite.of_injOn (f := fun A : Fan K ↦ A.node (j A)) (fun A hA ↦ hj A hA)
      (fun A hA A' hA' h ↦ hb A hA.1 A' hA'.1 _ _ h) (finite_prefixes (S i))
  have hfin (A : Fan K) (hA : A ∈ 𝓐) (hAt : ∀ j, ¬ A.node j <+: t) :
      {i | t <+: S i ∧ ∃ j, A.node j <+: S i}.Finite := by
    have h3 (j : ℕ) : {i | t <+: S i ∧ A.node j <+: S i}.Finite := by
      by_cases hne : t <+: A.node j
      · obtain ⟨d, m, hd⟩ := exists_eq_append hne (hAt j)
        refine (htc d).subset fun i hi ↦ List.IsPrefix.trans ⟨m, ?_⟩ hi.2
        rw [hd]
        simp
      · refine Set.finite_empty.subset fun i hi ↦ ?_
        exact (List.prefix_or_prefix_of_prefix hi.1 hi.2).elim hne (hAt j)
    refine ((h1 A hA).biUnion fun j _ ↦ h3 j).subset ?_
    rintro i ⟨hi, j, hj⟩
    exact mem_iUnion₂.mpr ⟨j, ⟨i, hj⟩, hi, hj⟩
  have hbad : (⋃ i ∈ s, ({i} ∪ {i' | t ++ [c i] <+: S i'} ∪
      ⋃ A ∈ Φ i, {i' | t <+: S i' ∧ ∃ j, A.node j <+: S i'})).Finite :=
    s.finite_toSet.biUnion fun i _ ↦ ((finite_singleton i).union (htc _)).union
      ((hΦ i).biUnion fun A hA ↦ hfin A hA.1 hA.2.1)
  obtain ⟨i', hi', hn⟩ := (ht.sdiff hbad).nonempty
  refine ⟨i', hi', fun i hi ↦ ?_⟩
  have hn' := fun h ↦ hn (mem_iUnion₂.mpr ⟨i, hi, h⟩)
  refine ⟨fun h ↦ hn' (.inl (.inl h.symm)), fun h ↦ hn' (.inl (.inr ?_)), fun A hA hAt hAi hj ↦
    hn' (.inr (mem_iUnion₂.mpr ⟨A, ⟨hA, hAt, hAi⟩, hi', hj⟩))⟩
  refine ⟨l i', ?_⟩
  rw [hcl i' hi', h]
  simp

private theorem exists_fan (hK : #K = 𝔠) {S : ℕ → List K} (hS : ∀ i j, S i <+: S j → i = j)
    (h0 : ¬ ∃ z : ℕ → K, ∀ n, {i | (List.range n).map z <+: S i}.Infinite)
    {𝓐 : Set (Fan K)} (h𝓐 : #𝓐 < 𝔠)
    (hb : ∀ A ∈ 𝓐, ∀ A' ∈ 𝓐, ∀ j k, A.node j = A'.node k → A = A')
    (h1 : ∀ A ∈ 𝓐, {j | ∃ i, A.node j <+: S i}.Finite) :
    ∃ T : Fan K, (∀ A ∈ 𝓐, Rel A T) ∧ ∃ e : ℕ → ℕ, Injective e ∧ ∀ k, S (e k) <+: T.node k := by
  have : Nonempty K := mk_ne_zero_iff.mp (hK ▸ continuum_ne_zero)
  obtain ⟨t, ht, htc⟩ := exists_root S h0
  have hcl (i : ℕ) : ∃ c l, t <+: S i → S i = t ++ c :: l := by
    by_cases hi : t <+: S i
    · obtain ⟨i', hi', hne⟩ := ht.exists_notMem_finset {i}
      obtain ⟨c, l, h⟩ := exists_eq_append hi fun h ↦
        hne (Finset.mem_singleton.mpr (hS _ _ (h.trans hi')).symm)
      exact ⟨c, l, fun _ ↦ h⟩
    · exact ⟨Classical.arbitrary K, [], fun h ↦ absurd h hi⟩
  choose c l hcl using hcl
  obtain ⟨e, het, he⟩ := exists_indices hb h1 ht htc hcl
  obtain ⟨δ, hδ⟩ := exists_fresh hK h𝓐
  have hinj {β : Type} (f : ℕ → β) (hf : ∀ m n, m < n → f m ≠ f n) : Injective f := by
    intro m n hmn
    rcases lt_trichotomy m n with h | h | h
    · exact absurd hmn (hf m n h)
    · exact h
    · exact absurd hmn.symm (hf n m h)
  let T : Fan K := ⟨t, fun k ↦ c (e k), fun k ↦ l (e k) ++ [δ],
    hinj _ fun m n h ↦ (he m n h).2.1⟩
  have hT (k : ℕ) : T.node k = S (e k) ++ [δ] := by
    rw [hcl _ (het k)]
    simp [T, Fan.node]
  refine ⟨T, fun A hA ↦ ⟨fun k j h ↦ hδ A hA j (h.subset ?_), fun hAt k j k' j' hj hj' ↦ ?_⟩, e,
    hinj _ fun m n h ↦ (he m n h).1, fun k ↦ ⟨[δ], (hT k).symm⟩⟩
  · rw [hT]
    simp
  · have h2 (k j : ℕ) (h : A.node j <+: T.node k) : A.node j <+: S (e k) := by
      rw [hT, List.prefix_concat_iff] at h
      refine h.resolve_left fun h ↦ hδ A hA j ?_
      rw [h]
      simp
    have hk : k = k' := by
      rcases lt_trichotomy k k' with h | h | h
      · exact absurd ⟨j', h2 _ _ hj'⟩ ((he _ _ h).2.2 A hA hAt ⟨j, h2 _ _ hj⟩)
      · exact h
      · exact absurd ⟨j, h2 _ _ hj⟩ ((he _ _ h).2.2 A hA hAt ⟨j', h2 _ _ hj'⟩)
    subst hk
    refine ⟨rfl, ?_⟩
    rcases List.prefix_or_prefix_of_prefix hj hj' with h | h
    · exact A.node_injective h
    · exact (A.node_injective h).symm

/-! ### The recursion -/

/-- What the family has to achieve for a sequence of pairwise incompatible nodes. -/
private def Done (S : ℕ → List K) (A : Fan K) : Prop :=
  {j | ∃ i, A.node j <+: S i}.Infinite ∨ ∃ e : ℕ → ℕ, Injective e ∧ ∀ k, S (e k) <+: A.node k

private theorem Done.infinite {S : ℕ → List K} {A : Fan K} (h : Done S A) (n : ℕ) :
    {i | ∃ j ≥ n, A.node j <+: S i ∨ S i <+: A.node j}.Infinite := by
  rcases h with h | ⟨e, he, heS⟩
  · have h1 : ({j | ∃ i, A.node j <+: S i} \ Iio n).Infinite := h.sdiff (finite_Iio n)
    have h2 (j : ℕ) : ∃ i, j ∈ {j | ∃ i, A.node j <+: S i} \ Iio n → A.node j <+: S i := by
      by_cases hj : ∃ i, A.node j <+: S i
      · obtain ⟨i, hi⟩ := hj
        exact ⟨i, fun _ ↦ hi⟩
      · exact ⟨0, fun h ↦ absurd h.1 hj⟩
    choose i hi using h2
    refine (h1.image (f := i) fun j hj k hk hjk ↦ ?_).mono ?_
    · have h3 := hi k hk
      rw [← hjk] at h3
      rcases List.prefix_or_prefix_of_prefix (hi j hj) h3 with h | h
      · exact A.node_injective h
      · exact (A.node_injective h).symm
    · rintro _ ⟨j, hj, rfl⟩
      exact ⟨j, not_lt.mp hj.2, .inl (hi j hj)⟩
  · refine ((Ici_infinite n).image he.injOn).mono ?_
    rintro _ ⟨j, hj, rfl⟩
    exact ⟨j, hj, .inr (heS j)⟩

/-- The family of fans. -/
public theorem exists_fans (hK : #K = 𝔠) :
    ∃ (ι : Type) (_ : LinearOrder ι) (T : ι → Fan K), (∀ α γ, α < γ → Rel (T α) (T γ)) ∧
      ∀ S : ℕ → List K, (∀ i j, S i <+: S j → i = j) →
        (∃ z : ℕ → K, ∀ n, {i | (List.range n).map z <+: S i}.Infinite) ∨
        ∃ α, ∀ n, {i | ∃ j ≥ n, (T α).node j <+: S i ∨ S i <+: (T α).node j}.Infinite := by
  classical
  obtain ⟨C, hC⟩ : ∃ C : Type, #C = 𝔠 := ⟨ℕ → Bool, by simp⟩
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt C
  have hlt (i : C) : #(Iio i) < 𝔠 := (mk_Iio_lt i hord).trans_eq hC
  have : Nonempty K := mk_ne_zero_iff.mp (hK ▸ continuum_ne_zero)
  have : Infinite K := infinite_iff.mpr (hK ▸ aleph0_le_continuum)
  have hSC : #(ℕ → List K) = #C := by
    rw [hC, ← power_def, mk_list_eq_mk, hK, mk_nat, continuum_power_aleph0]
  obtain ⟨τ⟩ := Cardinal.eq.mp hSC.symm
  -- the fan chosen at a stage
  let prev (γ : C) (G : C → Option (Fan K)) : Set (Fan K) := {A | ∃ α < γ, G α = some A}
  let Q (γ : C) (𝓐 : Set (Fan K)) (o : Option (Fan K)) : Prop :=
    (∀ T, o = some T → ∀ A ∈ 𝓐, Rel A T) ∧ ((∀ i j, τ γ i <+: τ γ j → i = j) →
      (∃ z : ℕ → K, ∀ n, {i | (List.range n).map z <+: τ γ i}.Infinite) ∨
      (∃ A ∈ 𝓐, Done (τ γ) A) ∨ ∃ T, o = some T ∧ Done (τ γ) T)
  have step (γ : C) (𝓐 : Set (Fan K)) : ∃ o, #𝓐 < 𝔠 →
      (∀ A ∈ 𝓐, ∀ A' ∈ 𝓐, ∀ j k, A.node j = A'.node k → A = A') → Q γ 𝓐 o := by
    by_cases h : ∃ o, Q γ 𝓐 o
    · obtain ⟨o, ho⟩ := h
      exact ⟨o, fun _ _ ↦ ho⟩
    · refine ⟨none, fun h𝓐 hb ↦ absurd ?_ h⟩
      by_cases h2 : (∀ i j, τ γ i <+: τ γ j → i = j) ∧
          (¬ ∃ z : ℕ → K, ∀ n, {i | (List.range n).map z <+: τ γ i}.Infinite) ∧
          ¬ ∃ A ∈ 𝓐, Done (τ γ) A
      · obtain ⟨T, hT, he⟩ := exists_fan hK h2.1 h2.2.1 h𝓐 hb fun A hA ↦
          not_infinite.mp fun h ↦ h2.2.2 ⟨A, hA, .inl h⟩
        refine ⟨some T, fun T' hT' ↦ ?_, fun _ ↦ .inr (.inr ⟨T, rfl, .inr he⟩)⟩
        cases hT'
        exact hT
      · refine ⟨none, fun T hT ↦ (Option.some_ne_none T hT.symm).elim, fun h3 ↦ ?_⟩
        by_contra! h4
        exact h2 ⟨h3, fun ⟨z, hz⟩ ↦ (h4.1 z).elim fun n hn ↦ hz n hn,
          fun ⟨A, hA, h⟩ ↦ h4.2.1 A hA h⟩
  choose N hN using step
  let G : C → Option (Fan K) := WellFoundedLT.fix fun γ g ↦
    N γ {A | ∃ (α : C) (h : α < γ), g α h = some A}
  have hG (γ : C) : G γ = N γ (prev γ G) := by
    refine (WellFoundedLT.fix_eq _ γ).trans (congrArg (N γ) ?_)
    ext A
    exact ⟨fun ⟨α, h, hA⟩ ↦ ⟨α, h, hA⟩, fun ⟨α, h, hA⟩ ↦ ⟨α, h, hA⟩⟩
  have key (γ : C) : Q γ (prev γ G) (G γ) := by
    induction γ using WellFoundedLT.induction with
    | ind γ ih =>
      rw [hG]
      refine hN γ _ ?_ ?_
      · refine lt_of_le_of_lt ?_ (hlt γ)
        choose f hf hfA using fun A : prev γ G ↦ A.property
        refine mk_le_of_injective (f := fun A ↦ (⟨f A, hf A⟩ : Iio γ)) fun A A' h ↦ ?_
        have h2 : f A = f A' := congrArg Subtype.val h
        exact Subtype.ext (Option.some_injective _ ((hfA A).symm.trans (h2 ▸ hfA A')))
      · rintro A ⟨α, hα, hA⟩ A' ⟨α', hα', hA'⟩ j k hjk
        rcases lt_trichotomy α α' with h | rfl | h
        · exact absurd (hjk ▸ List.prefix_rfl) (((ih α' hα').1 A' hA' A ⟨α, h, hA⟩).1 k j)
        · exact Option.some_injective _ (hA.symm.trans hA')
        · exact absurd (hjk ▸ List.prefix_rfl) (((ih α hα).1 A hA A' ⟨α', h, hA'⟩).1 j k)
  let ι : Type := {γ : C // (G γ).isSome}
  let T (γ : ι) : Fan K := (G γ.val).get γ.property
  have hT (γ : ι) : G γ.val = some (T γ) := (Option.some_get _).symm
  refine ⟨ι, inferInstance, T, fun α γ h ↦ (key γ.val).1 _ (hT γ) _ ⟨α.val, h, hT α⟩,
    fun S hS ↦ ?_⟩
  obtain ⟨γ, rfl⟩ := τ.surjective S
  rcases (key γ).2 hS with h | ⟨A, ⟨α, -, hA⟩, h⟩ | ⟨A, hA, h⟩
  · exact .inl h
  · refine .inr ⟨⟨α, by rw [hA]; rfl⟩, fun n ↦ ?_⟩
    have h2 : T ⟨α, by rw [hA]; rfl⟩ = A := Option.some_injective _ ((hT _).symm.trans hA)
    rw [h2]
    exact h.infinite n
  · refine .inr ⟨⟨γ, by rw [hA]; rfl⟩, fun n ↦ ?_⟩
    have h2 : T ⟨γ, by rw [hA]; rfl⟩ = A := Option.some_injective _ ((hT _).symm.trans hA)
    rw [h2]
    exact h.infinite n

end TopologyByExample.OpenProblems.Resolved.TreeFans
