import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_3
import Engelking.Ch7.S7_2.I7_2_8
import Engelking.Ch7.S7_3.I7_3_1
open Set Topology
namespace Engelking

universe u

/-! ### Metric helpers -/

/-- Open sets of a metric topology, in terms of balls around each point. -/
private theorem p732_open_iff {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ)
    {S : Set X} : IsOpen S ↔ ∀ x ∈ S, ∃ δ > 0, ∀ y, ρ x y < δ → y ∈ S := by
  rw [← hρ.2]
  exact isOpen_metricTopology_iff

/-- The ball `{x | ρ p x < r}` is open. -/
private theorem p732_isOpen_ball {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (p : X) (r : ℝ) : IsOpen {x | ρ p x < r} := by
  rw [p732_open_iff hρ]
  intro z hz
  have hz' : ρ p z < r := hz
  refine ⟨r - ρ p z, by linarith, fun y hy => ?_⟩
  show ρ p y < r
  have h := hρ.1.1.2.2.2 p z y
  linarith

/-- A set of diameter at most `c` has closure of diameter at most `c`. -/
private theorem p732_closure_le {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {U : Set X} {c : ℝ} (hU : ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c)
    {p q : X} (hp : p ∈ closure U) (hq : q ∈ closure U) : ρ p q ≤ c := by
  have key : ∀ p ∈ closure U, ∀ ε > 0, ∃ u ∈ U, ρ p u < ε := by
    intro p hp ε hε
    have hpo : p ∈ {x | ρ p x < ε} := by
      show ρ p p < ε
      rw [hρ.1.1.1 p]
      exact hε
    obtain ⟨u, hu1, hu2⟩ := mem_closure_iff.1 hp _ (p732_isOpen_ball hρ p ε) hpo
    exact ⟨u, hu2, hu1⟩
  refine le_of_not_gt fun hcon => ?_
  obtain ⟨u, hu, hpu⟩ := key p hp ((ρ p q - c) / 2) (by linarith)
  obtain ⟨v, hv, hqv⟩ := key q hq ((ρ p q - c) / 2) (by linarith)
  have h1 := hρ.1.1.2.2.2 p u q
  have h2 := hρ.1.1.2.2.2 u v q
  have h3 := hU u hu v hv
  have h4 := hρ.1.1.2.2.1 q v
  have hpu' : ρ p u < (ρ p q - c) / 2 := hpu
  have hqv' : ρ q v < (ρ p q - c) / 2 := hqv
  linarith

/-- Adding `|f x - f y|` for a continuous real function `f` to a metric gives a metric inducing
the same topology. -/
private theorem p732_isMetricOn_add {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {f : X → ℝ} (hf : Continuous f) :
    IsMetricOn (fun x y => ρ x y + |f x - f y|) := by
  have hP : IsPseudometric (fun x y => ρ x y + |f x - f y|) := by
    refine ⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩
    · show ρ x x + |f x - f x| = 0
      rw [hρ.1.1.1 x]
      simp
    · show 0 ≤ ρ x y + |f x - f y|
      exact add_nonneg (hρ.1.1.2.1 x y) (abs_nonneg _)
    · show ρ x y + |f x - f y| = ρ y x + |f y - f x|
      rw [hρ.1.1.2.2.1 x y, abs_sub_comm]
    · show ρ x z + |f x - f z| ≤ (ρ x y + |f x - f y|) + (ρ y z + |f y - f z|)
      have := hρ.1.1.2.2.2 x y z
      have := abs_sub_le (f x) (f y) (f z)
      linarith
  have hsep : ∀ x y, (fun x y => ρ x y + |f x - f y|) x y = 0 → x = y := by
    intro x y h
    have h' : ρ x y + |f x - f y| = 0 := h
    have h0 := hρ.1.1.2.1 x y
    have h1 := abs_nonneg (f x - f y)
    exact hρ.1.2 x y (by linarith)
  have htop : metricTopology (fun x y => ρ x y + |f x - f y|) = ‹TopologicalSpace X› := by
    refine TopologicalSpace.ext ?_
    funext S
    rw [isOpen_metricTopology_iff, p732_open_iff hρ]
    apply propext
    constructor
    · intro h x hx
      obtain ⟨r, hr, hS⟩ := h x hx
      have hT : IsOpen {y | |f y - f x| < r / 2} :=
        isOpen_lt (continuous_abs.comp (hf.sub continuous_const)) continuous_const
      obtain ⟨δ, hδ, hδT⟩ := (p732_open_iff hρ).1 hT x (by
        show |f x - f x| < r / 2
        simp
        linarith)
      refine ⟨min δ (r / 2), lt_min hδ (by linarith), fun y hy => hS y ?_⟩
      show ρ x y + |f x - f y| < r
      have h1 : ρ x y < r / 2 := lt_of_lt_of_le hy (min_le_right _ _)
      have h2 : |f y - f x| < r / 2 := hδT y (lt_of_lt_of_le hy (min_le_left _ _))
      rw [abs_sub_comm (f x) (f y)]
      linarith
    · intro h x hx
      obtain ⟨δ, hδ, hδS⟩ := h x hx
      refine ⟨δ, hδ, fun y hy => hδS y ?_⟩
      have hy' : ρ x y + |f x - f y| < δ := hy
      linarith [abs_nonneg (f x - f y), hρ.1.1.2.1 x y]
  exact ⟨⟨hP, hsep⟩, htop⟩


/-! ### Counting and order -/

/-- If `ordSet 𝒞 ≤ n`, then a point lies in at most `n + 1` members of `𝒞`. -/
private theorem p732_count_of_ordSet {Y : Type u} {𝒞 : Set (Set Y)} {n : ℕ}
    (h : ordSet 𝒞 ≤ ((n : ℤ) : WithTop ℤ)) (y : Y) (G : Finset (Set Y))
    (hG : ∀ U ∈ G, U ∈ 𝒞 ∧ y ∈ U) : G.card ≤ n + 1 := by
  classical
  by_contra hcon
  have hlt : n + 1 < G.card := Nat.lt_of_not_ge hcon
  have hord : OrderLE (fun U : 𝒞 => (U : Set Y)) (n : ℤ) :=
    (ord_le_iff (fun U : 𝒞 => (U : Set Y)) n).1 h
  have hcard : (G.subtype (fun U => U ∈ 𝒞)).card = G.card := by
    rw [Finset.card_subtype, Finset.filter_true_of_mem (fun U hU => (hG U hU).1)]
  have hempty := hord (G.subtype (fun U => U ∈ 𝒞)) (by rw [hcard]; omega)
  have hmem : y ∈ ⋂ s ∈ G.subtype (fun U => U ∈ 𝒞), (fun U : 𝒞 => (U : Set Y)) s :=
    Set.mem_iInter₂.2 fun s hs => (hG s.1 (Finset.mem_subtype.1 hs)).2
  rw [hempty] at hmem
  simp at hmem

/-- Conversely, a bound on the number of members containing a point gives an order bound. -/
private theorem p732_ordSet_of_count {Y : Type u} {𝒞 : Set (Set Y)} {n : ℕ}
    (h : ∀ y : Y, ∀ G : Finset (Set Y), (∀ U ∈ G, U ∈ 𝒞 ∧ y ∈ U) → G.card ≤ n + 1) :
    ordSet 𝒞 ≤ ((n : ℤ) : WithTop ℤ) := by
  classical
  unfold ordSet
  rw [ord_le_iff]
  intro F hF
  refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
  have hy' : ∀ s ∈ F, y ∈ (s : Set Y) := fun s hs => Set.mem_iInter₂.1 hy s hs
  have hG := h y (F.map (Function.Embedding.subtype _)) (by
    intro U hU
    obtain ⟨s, hs, rfl⟩ := Finset.mem_map.1 hU
    exact ⟨s.2, hy' s hs⟩)
  rw [Finset.card_map] at hG
  omega

/-! ### The sequence `K_m`, `M_m` of the construction -/

/-- The members of `C` that meet the set `M`. -/
private def p732_H {X : Type u} [TopologicalSpace X] (C : Set (Set X)) (M : Set X) : Set (Set X) :=
  {U | U ∈ C ∧ (closure U ∩ M).Nonempty}

/-- The members of `C` whose closure misses `M`. -/
private def p732_G {X : Type u} [TopologicalSpace X] (C : Set (Set X)) (M : Set X) : Set (Set X) :=
  {U | U ∈ C ∧ ¬ (closure U ∩ M).Nonempty}

/-- The pairs `(K_m, M_m)` of the construction, with `K_0 = A`, `M_0 = B`, and
`K_{m+1} = X \ ⋃H_m`, `M_{m+1} = X \ ⋃G_m` for the families `H_m`, `G_m` of members of the `m`-th cover
that meet, respectively miss, `M_m`. -/
private noncomputable def p732_seq {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X))
    (A B : Set X) : ℕ → Set X × Set X
  | 0 => (A, B)
  | m + 1 => ((⋃₀ p732_H (Cov m) (p732_seq Cov A B m).2)ᶜ, (⋃₀ p732_G (Cov m) (p732_seq Cov A B m).2)ᶜ)

private noncomputable def p732K {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X))
    (A B : Set X) (m : ℕ) : Set X :=
  (p732_seq Cov A B m).1

private noncomputable def p732M {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X))
    (A B : Set X) (m : ℕ) : Set X :=
  (p732_seq Cov A B m).2

private theorem p732K_succ {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (m : ℕ) : p732K Cov A B (m + 1) = (⋃₀ p732_H (Cov m) (p732M Cov A B m))ᶜ := rfl

private theorem p732M_succ {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (m : ℕ) : p732M Cov A B (m + 1) = (⋃₀ p732_G (Cov m) (p732M Cov A B m))ᶜ := rfl

private theorem p732K_zero {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X) :
    p732K Cov A B 0 = A := rfl

private theorem p732M_zero {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X) :
    p732M Cov A B 0 = B := rfl

/-- Claim (6) of the book: a member of the `m`-th cover whose closure meets `M_m` has closure
disjoint from `K_m`. -/
private theorem p732_claim6 {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ)
    (Cov : ℕ → Set (Set X)) (A B : Set X) (hAB : ∀ p ∈ A, ∀ q ∈ B, 1 ≤ ρ p q)
    (hdiam0 : ∀ U ∈ Cov 0, ∃ c : ℝ, c < 1 ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c)
    (hC4 : ∀ m, ∀ U ∈ Cov (m + 1), ∃ V ∈ Cov m, closure U ⊆ V) :
    ∀ m, ∀ U ∈ Cov m, (closure U ∩ p732M Cov A B m).Nonempty →
      closure U ∩ p732K Cov A B m = ∅ := by
  intro m
  induction m with
  | zero =>
    intro U hU hne
    obtain ⟨c, hc1, hc2⟩ := hdiam0 U hU
    refine Set.eq_empty_iff_forall_notMem.2 fun p hp => ?_
    obtain ⟨q, hqU, hqB⟩ := hne
    have hpA : p ∈ A := hp.2
    have h1 := p732_closure_le hρ hc2 hp.1 hqU
    have h2 := hAB p hpA q hqB
    linarith
  | succ m =>
    intro U hU hne
    obtain ⟨V, hV, hUV⟩ := hC4 m U hU
    obtain ⟨q, hqU, hqM⟩ := hne
    have hqM' : q ∉ ⋃₀ p732_G (Cov m) (p732M Cov A B m) := hqM
    have hVH : V ∈ p732_H (Cov m) (p732M Cov A B m) := by
      refine ⟨hV, ?_⟩
      by_contra hcon
      exact hqM' (Set.subset_sUnion_of_mem (⟨hV, hcon⟩ : V ∈ p732_G (Cov m) (p732M Cov A B m))
        (hUV hqU))
    refine Set.eq_empty_iff_forall_notMem.2 fun p hp => ?_
    have hpK : p ∉ ⋃₀ p732_H (Cov m) (p732M Cov A B m) := hp.2
    exact hpK (Set.subset_sUnion_of_mem hVH (hUV hp.1))

/-- A locally finite family: the closure of a union of a subfamily misses a set missed by each member. -/
private theorem p732_closure_sUnion_disjoint {X : Type u} [TopologicalSpace X] {C 𝒮 : Set (Set X)}
    (hLF : LocallyFiniteSet C) (hS : 𝒮 ⊆ C) {P : Set X} (hP : ∀ U ∈ 𝒮, Disjoint (closure U) P) :
    Disjoint (closure (⋃₀ 𝒮)) P := by
  have hF : LocallyFinite (fun U : 𝒮 => (U : Set X)) :=
    (locallyFiniteFamily_iff.1 hLF).comp_injective (g := fun U : 𝒮 => (⟨U.1, hS U.2⟩ : C))
      (fun a b hab => Subtype.ext (congrArg Subtype.val hab : ((⟨a.1, _⟩ : C) : Set X) = _))
  have hU : ⋃₀ 𝒮 = ⋃ U : 𝒮, (U : Set X) := by
    ext x
    simp
  rw [hU, hF.closure_iUnion, Set.disjoint_iUnion_left]
  intro U
  exact hP U.1 U.2

/-- `K_m` lies in the interior of `K_{m+1}`. -/
private theorem p732K_sub_interior {X : Type u} [TopologicalSpace X] {Cov : ℕ → Set (Set X)}
    (A B : Set X) (hLF : ∀ m, LocallyFiniteSet (Cov m))
    (hclaim : ∀ m, ∀ U ∈ Cov m, (closure U ∩ p732M Cov A B m).Nonempty →
      closure U ∩ p732K Cov A B m = ∅) (m : ℕ) :
    p732K Cov A B m ⊆ interior (p732K Cov A B (m + 1)) := by
  rw [p732K_succ, interior_compl]
  have hdisj : Disjoint (closure (⋃₀ p732_H (Cov m) (p732M Cov A B m))) (p732K Cov A B m) :=
    p732_closure_sUnion_disjoint (𝒮 := p732_H (Cov m) (p732M Cov A B m)) (hLF m)
      (fun U hU => hU.1)
      (fun U hU => Set.disjoint_iff_inter_eq_empty.2 (hclaim m U hU.1 hU.2))
  intro p hp hcl
  exact Set.disjoint_left.1 hdisj hcl hp

/-- `M_m` lies in the interior of `M_{m+1}`. -/
private theorem p732M_sub_interior {X : Type u} [TopologicalSpace X] {Cov : ℕ → Set (Set X)}
    (A B : Set X) (hLF : ∀ m, LocallyFiniteSet (Cov m)) (m : ℕ) :
    p732M Cov A B m ⊆ interior (p732M Cov A B (m + 1)) := by
  rw [p732M_succ, interior_compl]
  have hdisj : Disjoint (closure (⋃₀ p732_G (Cov m) (p732M Cov A B m))) (p732M Cov A B m) :=
    p732_closure_sUnion_disjoint (𝒮 := p732_G (Cov m) (p732M Cov A B m)) (hLF m)
      (fun U hU => hU.1)
      (fun U hU => Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hU.2))
  intro p hp hcl
  exact Set.disjoint_left.1 hdisj hcl hp

/-- `K_m` and `M_n` are disjoint for all `m`, `n`. -/
private theorem p732_disj {X : Type u} [TopologicalSpace X] {Cov : ℕ → Set (Set X)}
    (A B : Set X) (hLF : ∀ m, LocallyFiniteSet (Cov m)) (hCov : ∀ m, ⋃₀ Cov m = univ)
    (hAB : Disjoint A B)
    (hclaim : ∀ m, ∀ U ∈ Cov m, (closure U ∩ p732M Cov A B m).Nonempty →
      closure U ∩ p732K Cov A B m = ∅) :
    ∀ m n, Disjoint (p732K Cov A B m) (p732M Cov A B n) := by
  have hKsub : ∀ m, p732K Cov A B m ⊆ p732K Cov A B (m + 1) := fun m =>
    (p732K_sub_interior A B hLF hclaim m).trans interior_subset
  have hMsub : ∀ m, p732M Cov A B m ⊆ p732M Cov A B (m + 1) := fun m =>
    (p732M_sub_interior A B hLF m).trans interior_subset
  have hKM : ∀ m, Disjoint (p732K Cov A B m) (p732M Cov A B m) := by
    intro m
    cases m with
    | zero => rw [p732K_zero, p732M_zero]; exact hAB
    | succ m =>
      rw [p732K_succ, p732M_succ]
      refine Set.disjoint_left.2 fun x hx1 hx2 => ?_
      have hx' : x ∈ ⋃₀ Cov m := by
        rw [hCov m]
        exact Set.mem_univ x
      obtain ⟨U, hU, hxU⟩ := Set.mem_sUnion.1 hx'
      by_cases hne : (closure U ∩ p732M Cov A B m).Nonempty
      · exact hx1 (Set.mem_sUnion.2 ⟨U, ⟨hU, hne⟩, hxU⟩)
      · exact hx2 (Set.mem_sUnion.2 ⟨U, ⟨hU, hne⟩, hxU⟩)
  have hmono : ∀ {m n}, m ≤ n → p732K Cov A B m ⊆ p732K Cov A B n := fun {m n} h =>
    monotone_nat_of_le_succ hKsub h
  have hmonoM : ∀ {m n}, m ≤ n → p732M Cov A B m ⊆ p732M Cov A B n := fun {m n} h =>
    monotone_nat_of_le_succ hMsub h
  intro m n
  rcases le_total m n with h | h
  · exact Disjoint.mono_left (hmono h) (hKM n)
  · exact Disjoint.mono_right (hmonoM h) (hKM m)

/-- A union of an increasing-up-to-interior sequence of sets is open. -/
private theorem p732_iUnion_open {Y : Type u} [TopologicalSpace Y] (S : ℕ → Set Y)
    (h : ∀ m, S m ⊆ interior (S (m + 1))) : IsOpen (⋃ m, S m) := by
  have hEq : (⋃ m, S m) = ⋃ m, interior (S m) := by
    apply Set.Subset.antisymm
    · intro x hx
      obtain ⟨m, hm⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨m + 1, h m hm⟩
    · exact Set.iUnion_mono fun m => interior_subset
  rw [hEq]
  exact isOpen_iUnion fun m => isOpen_interior

/-- The frontier of an open set `K` missing an open set `M` that it is disjoint from lies outside
`K ∪ M`. -/
private theorem p732_frontier_sub {Y : Type u} [TopologicalSpace Y] {K M : Set Y} (hK : IsOpen K)
    (hM : IsOpen M) (hKM : Disjoint K M) : frontier K ⊆ (K ∪ M)ᶜ := by
  intro x hx
  have hxcl : x ∈ closure K := hx.1
  have hxK : x ∉ K := by
    have h2 : x ∉ interior K := hx.2
    rwa [hK.interior_eq] at h2
  have hcl : closure K ⊆ Mᶜ :=
    closure_minimal (fun y hy hyM => Set.disjoint_left.1 hKM hy hyM) hM.isClosed_compl
  have hxM : x ∉ M := hcl hxcl
  exact fun h => h.elim hxK hxM

/-- The family `W` of traces on `L` of the members of the `j`-th cover that meet `closure` of the `M_j`. -/
private def p732W {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (L : Set X) (j : ℕ) : Set (Set ↥L) :=
  {W | ∃ U ∈ Cov j, (closure U ∩ p732M Cov A B j).Nonempty ∧ W = Subtype.val ⁻¹' U}

private theorem p732W_cover {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (L : Set X) (hopen : ∀ m, ∀ U ∈ Cov m, IsOpen U)
    (hyK : ∀ j, ∀ y : ↥L, y.1 ∉ p732K Cov A B (j + 1)) (j : ℕ) :
    IsOpenCoverSet (p732W Cov A B L j) := by
  refine ⟨?_, ?_⟩
  · refine Set.eq_univ_of_forall fun y => ?_
    have h1 : y.1 ∈ ⋃₀ p732_H (Cov j) (p732M Cov A B j) := by
      by_contra h
      exact hyK j y (by rw [p732K_succ]; exact h)
    obtain ⟨U, hUH, hyU⟩ := Set.mem_sUnion.1 h1
    exact Set.mem_sUnion.2 ⟨Subtype.val ⁻¹' U, ⟨U, hUH.1, hUH.2, rfl⟩, hyU⟩
  · rintro W ⟨U, hU, _, rfl⟩
    exact (hopen j U hU).preimage continuous_subtype_val

private theorem p732W_count {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (L : Set X) (N : ℕ) (hyM : ∀ j, ∀ y : ↥L, y.1 ∉ p732M Cov A B (j + 1))
    (hcount : ∀ m, ∀ x : X, ∀ G : Finset (Set X), (∀ U ∈ G, U ∈ Cov m ∧ x ∈ U) → G.card ≤ N + 1)
    (j : ℕ) (y : ↥L) (G : Finset (Set ↥L)) (hG : ∀ W ∈ G, W ∈ p732W Cov A B L j ∧ y ∈ W) :
    G.card ≤ N := by
  classical
  have hch : ∀ W ∈ p732W Cov A B L j,
      ∃ U : Set X, U ∈ Cov j ∧ (closure U ∩ p732M Cov A B j).Nonempty ∧ W = Subtype.val ⁻¹' U :=
    fun W hW => hW
  choose! g hg using hch
  have hgmem : ∀ W ∈ G, g W ∈ Cov j ∧ (closure (g W) ∩ p732M Cov A B j).Nonempty := fun W hW =>
    ⟨(hg W (hG W hW).1).1, (hg W (hG W hW).1).2.1⟩
  have hyg : ∀ W ∈ G, y.1 ∈ g W := by
    intro W hW
    have hyW := (hG W hW).2
    rw [(hg W (hG W hW).1).2.2] at hyW
    exact hyW
  have hinj : Set.InjOn g ↑G := by
    intro W1 hW1 W2 hW2 heq
    have e1 : W1 = Subtype.val ⁻¹' g W1 := (hg W1 (hG W1 (Finset.mem_coe.1 hW1)).1).2.2
    have e2 : W2 = Subtype.val ⁻¹' g W2 := (hg W2 (hG W2 (Finset.mem_coe.1 hW2)).1).2.2
    rw [e1, e2, heq]
  have hcardG : (G.image g).card = G.card := Finset.card_image_of_injOn hinj
  have hyM' : y.1 ∈ ⋃₀ p732_G (Cov j) (p732M Cov A B j) := by
    by_contra h
    exact hyM j y (by rw [p732M_succ]; exact h)
  obtain ⟨U0, hU0G, hyU0⟩ := Set.mem_sUnion.1 hyM'
  have hU0notin : U0 ∉ G.image g := by
    intro h
    obtain ⟨W, hW, hWeq⟩ := Finset.mem_image.1 h
    have h2 := (hgmem W hW).2
    rw [hWeq] at h2
    exact hU0G.2 h2
  have hT : ∀ U ∈ insert U0 (G.image g), U ∈ Cov j ∧ y.1 ∈ U := by
    intro U hU
    rcases Finset.mem_insert.1 hU with h | h
    · rw [h]
      exact ⟨hU0G.1, hyU0⟩
    · obtain ⟨W, hW, rfl⟩ := Finset.mem_image.1 h
      exact ⟨(hgmem W hW).1, hyg W hW⟩
  have hb := hcount j y.1 (insert U0 (G.image g)) hT
  rw [Finset.card_insert_of_notMem hU0notin, hcardG] at hb
  omega

private theorem p732W_diam {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (Cov : ℕ → Set (Set X)) (A B : Set X) (L : Set X)
    (hdiam : ∀ m, ∀ U ∈ Cov m, ∃ c : ℝ, c < 1 / ((m : ℝ) + 1) ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c)
    (j : ℕ) : ∀ W ∈ p732W Cov A B L j, ∃ c : ℝ, c < 1 / ((j : ℝ) + 1) ∧
      ∀ x ∈ W, ∀ y ∈ W, ρ x.1 y.1 ≤ c := by
  rintro W ⟨U, hU, _, rfl⟩
  obtain ⟨c, hc, hc'⟩ := hdiam j U hU
  exact ⟨c, hc, fun x hx y hy => hc' x.1 hx y.1 hy⟩

private theorem p732W_refine {X : Type u} [TopologicalSpace X] (Cov : ℕ → Set (Set X)) (A B : Set X)
    (L : Set X)
    (hC4 : ∀ m, ∀ U ∈ Cov (m + 1), ∃ V ∈ Cov m, closure U ⊆ V) (j : ℕ) :
    ∀ W' ∈ p732W Cov A B L (j + 1), ∃ V ∈ p732W Cov A B L j, W' ⊆ V := by
  rintro W' ⟨U, hU, hne, rfl⟩
  obtain ⟨V, hV, hUV⟩ := hC4 j U hU
  have hVne : (closure V ∩ p732M Cov A B j).Nonempty := by
    by_contra hcon
    obtain ⟨q, hqU, hqM⟩ := hne
    have hqM' : q ∉ ⋃₀ p732_G (Cov j) (p732M Cov A B j) := by
      rw [p732M_succ] at hqM
      exact hqM
    exact hqM' (Set.subset_sUnion_of_mem (⟨hV, hcon⟩ : V ∈ p732_G (Cov j) (p732M Cov A B j))
      (hUV hqU))
  refine ⟨Subtype.val ⁻¹' V, ⟨V, hV, hVne, rfl⟩, fun x hx => hUV (subset_closure hx)⟩

/-- The combinatorial core of the book's proof: the sets `K`, `M` of the construction and the
families of traces on `L = X \ (K ∪ M)` of the covers. -/
private theorem p732_core {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ)
    (Cov : ℕ → Set (Set X)) (N : ℕ) (A B : Set X) (hAB : Disjoint A B)
    (hdist : ∀ p ∈ A, ∀ q ∈ B, 1 ≤ ρ p q)
    (hcov : ∀ m, ⋃₀ Cov m = univ) (hopen : ∀ m, ∀ U ∈ Cov m, IsOpen U)
    (hLF : ∀ m, LocallyFiniteSet (Cov m))
    (hcount : ∀ m, ∀ x : X, ∀ G : Finset (Set X), (∀ U ∈ G, U ∈ Cov m ∧ x ∈ U) → G.card ≤ N + 1)
    (hdiam : ∀ m, ∀ U ∈ Cov m, ∃ c : ℝ, c < 1 / ((m : ℝ) + 1) ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c)
    (hC4 : ∀ m, ∀ U ∈ Cov (m + 1), ∃ V ∈ Cov m, closure U ⊆ V) :
    ∃ K M : Set X, IsOpen K ∧ IsOpen M ∧ A ⊆ K ∧ B ⊆ M ∧ Disjoint K M ∧
      frontier K ⊆ (K ∪ M)ᶜ ∧
      ∃ 𝒲 : ℕ → Set (Set ↥((K ∪ M)ᶜ)),
        (∀ j, IsOpenCoverSet (𝒲 j)) ∧
        (∀ j, ∀ y : ↥((K ∪ M)ᶜ), ∀ G : Finset (Set ↥((K ∪ M)ᶜ)),
          (∀ W ∈ G, W ∈ 𝒲 j ∧ y ∈ W) → G.card ≤ N) ∧
        (∀ j, ∀ W ∈ 𝒲 j, ∃ c : ℝ, c < 1 / ((j : ℝ) + 1) ∧
          ∀ x ∈ W, ∀ y ∈ W, ρ x.1 y.1 ≤ c) ∧
        (∀ j, ∀ W ∈ 𝒲 (j + 1), ∃ V ∈ 𝒲 j, W ⊆ V) := by
  have hclaim := p732_claim6 hρ Cov A B hdist (fun U hU => by
    obtain ⟨c, hc, hc'⟩ := hdiam 0 U hU
    exact ⟨c, by simpa using hc, hc'⟩) hC4
  have hdisj := p732_disj A B hLF hcov hAB hclaim
  have hKo : IsOpen (⋃ m, p732K Cov A B m) :=
    p732_iUnion_open (p732K Cov A B) (p732K_sub_interior A B hLF hclaim)
  have hMo : IsOpen (⋃ m, p732M Cov A B m) :=
    p732_iUnion_open (p732M Cov A B) (p732M_sub_interior A B hLF)
  have hAK : A ⊆ ⋃ m, p732K Cov A B m := fun x hx => Set.mem_iUnion.2 ⟨0, hx⟩
  have hBM : B ⊆ ⋃ m, p732M Cov A B m := fun x hx => Set.mem_iUnion.2 ⟨0, hx⟩
  have hKM : Disjoint (⋃ m, p732K Cov A B m) (⋃ m, p732M Cov A B m) :=
    Set.disjoint_iUnion_left.2 fun m => Set.disjoint_iUnion_right.2 fun n => hdisj m n
  have hfr := p732_frontier_sub hKo hMo hKM
  have hyK : ∀ j, ∀ y : ↥((⋃ m, p732K Cov A B m) ∪ ⋃ m, p732M Cov A B m)ᶜ,
      y.1 ∉ p732K Cov A B (j + 1) := fun j y h =>
    y.2 (Or.inl (Set.mem_iUnion.2 ⟨j + 1, h⟩))
  have hyM : ∀ j, ∀ y : ↥((⋃ m, p732K Cov A B m) ∪ ⋃ m, p732M Cov A B m)ᶜ,
      y.1 ∉ p732M Cov A B (j + 1) := fun j y h =>
    y.2 (Or.inr (Set.mem_iUnion.2 ⟨j + 1, h⟩))
  refine ⟨⋃ m, p732K Cov A B m, ⋃ m, p732M Cov A B m, hKo, hMo, hAK, hBM, hKM, hfr,
    p732W Cov A B _, fun j => p732W_cover Cov A B _ hopen hyK j,
    fun j y G hG => p732W_count Cov A B _ N hyM hcount j y G hG,
    fun j => p732W_diam Cov A B _ hdiam j, fun j => p732W_refine Cov A B _ hC4 j⟩

/-- The restriction of a metric inducing the topology of `X` to a subset `M` induces the subspace
topology on `M`. -/
private theorem p732_restrict_isMetricOn {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (M : Set X) : IsMetricOn (restrictMetric ρ M) := by
  refine ⟨isMetric_restrictMetric hρ.1 M, ?_⟩
  refine TopologicalSpace.ext ?_
  funext S
  apply propext
  constructor
  · intro h
    have h' : ∀ x : M, x ∈ S → ∃ r : ℝ, 0 < r ∧ ∀ y : M, ρ x.1 y.1 < r → y ∈ S :=
      fun x hx => h x hx
    choose! r hr hrS using h'
    refine (Topology.IsInducing.subtypeVal.isOpen_iff).2 ⟨⋃ x ∈ S, {p : X | ρ x.1 p < r x}, ?_, ?_⟩
    · exact isOpen_biUnion fun x _ => p732_isOpen_ball hρ x.1 (r x)
    · ext y
      simp only [Set.mem_preimage, Set.mem_iUnion]
      constructor
      · rintro ⟨x, hx, hxy⟩
        exact hrS x hx y hxy
      · intro hy
        exact ⟨y, hy, by show ρ y.1 y.1 < r y; rw [hρ.1.1.1 y.1]; exact hr y hy⟩
  · intro hS
    obtain ⟨O, hO, hOS⟩ := (Topology.IsInducing.subtypeVal.isOpen_iff).1 hS
    subst hOS
    intro x hx
    obtain ⟨δ, hδ, hδO⟩ := (p732_open_iff hρ).1 hO x.1 hx
    exact ⟨δ, hδ, fun y hy => hδO y.1 hy⟩

/-- A metric on a space with `n + 1` bounded members at every point gives `dim ≤ n`. -/
private theorem p732_dimLE_of_seq {Y : Type u} [TopologicalSpace Y] (hY : IsMetrizable Y) (n : ℕ)
    {ρY : Y → Y → ℝ} (hρY : IsMetricOn ρY) (W : ℕ → Set (Set Y))
    (hcov : ∀ j, IsOpenCoverSet (W j))
    (hord : ∀ j, ∀ y : Y, ∀ G : Finset (Set Y), (∀ V ∈ G, V ∈ W j ∧ y ∈ V) → G.card ≤ n + 1)
    (hdiam : ∀ j, ∀ V ∈ W j, ∃ c : ℝ, c < 1 / ((j : ℝ) + 1) ∧ ∀ x ∈ V, ∀ y ∈ V, ρY x y ≤ c)
    (href : ∀ j, ∀ V' ∈ W (j + 1), ∃ V ∈ W j, V' ⊆ V) : DimLE (n : ℤ) Y := by
  have h3 : ∃ ρ : Y → Y → ℝ, IsMetricOn ρ ∧ ∃ 𝒲 : ℕ+ → Set (Set Y), ∀ i : ℕ+,
      IsOpenCoverSet (𝒲 i) ∧ ordSet (𝒲 i) ≤ ((n : ℤ) : WithTop ℤ) ∧
      (∀ V ∈ 𝒲 i, ∃ c : ℝ, c < 1 / ((i : ℕ) : ℝ) ∧ ∀ x ∈ V, ∀ y ∈ V, ρ x y ≤ c) ∧
      IsRefinement (fun V : 𝒲 (i + 1) => (V : Set Y)) (fun V : 𝒲 i => (V : Set Y)) := by
    refine ⟨ρY, hρY, fun i => W ((i : ℕ) - 1), fun i => ⟨hcov _, ?_, ?_, ?_⟩⟩
    · exact p732_ordSet_of_count (𝒞 := W ((i : ℕ) - 1)) fun y G hG => hord _ y G hG
    · intro V hV
      have hi : ((i : ℕ) - 1) + 1 = (i : ℕ) := Nat.sub_add_cancel i.pos
      have hcast : (((i : ℕ) - 1 : ℕ) : ℝ) + 1 = ((i : ℕ) : ℝ) := by exact_mod_cast hi
      obtain ⟨c, hc, hc'⟩ := hdiam _ V hV
      rw [hcast] at hc
      exact ⟨c, hc, hc'⟩
    · intro t
      have e : ((i + 1 : ℕ+) : ℕ) - 1 = ((i : ℕ) - 1) + 1 := by
        have := i.pos
        simp only [PNat.add_coe, PNat.one_coe]
        omega
      have ht2 : (t : Set Y) ∈ W ((i : ℕ) - 1 + 1) := by
        rw [← e]
        exact t.2
      obtain ⟨V, hV, hsub⟩ := href ((i : ℕ) - 1) (t : Set Y) ht2
      exact ⟨⟨V, hV⟩, hsub⟩
  exact (dim_le_iff Y n).1 (((metrizable_dim_le_tfae hY n).out 3 1).1 h3)

/-- The empty space has covering dimension `-1`. -/
private theorem p732_dimLE_neg_one (Y : Type u) [TopologicalSpace Y] [IsEmpty Y] :
    DimLE (-1) Y := by
  intro k U _
  refine ⟨0, fun i => i.elim0, ⟨Set.eq_univ_of_forall fun y => isEmptyElim y, fun s => s.elim0⟩,
    fun t => t.elim0, fun F hF => ?_⟩
  have hc := Finset.card_le_univ F
  simp only [Fintype.card_fin] at hc
  omega

/-! ### Closed subspaces and levels of `Ind` (as in 7.1.3) -/

/-- The codomain restriction of a closed embedding into a set containing its range is a closed
embedding. -/
private theorem p732_codRestrict {Y X : Type u} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hf : IsClosedEmbedding f) (T : Set X) (hT : ∀ y, f y ∈ T) :
    IsClosedEmbedding (Set.codRestrict f T hT) := by
  refine ⟨?_, ?_⟩
  · exact (IsEmbedding.subtypeVal).of_comp_iff.1 hf.isEmbedding
  · have hrange : Set.range (Set.codRestrict f T hT) = Subtype.val ⁻¹' Set.range f := by
      ext y
      constructor
      · rintro ⟨z, rfl⟩
        exact ⟨z, rfl⟩
      · rintro ⟨z, hz⟩
        exact ⟨z, Subtype.ext hz⟩
    rw [hrange]
    exact hf.isClosed_range.preimage continuous_subtype_val

/-- Level form of 7.1.3, proved by induction on the level `k`. Unlike 7.1.1 the argument needs no
normality: a closed set `A` of `Y` is sent to a closed set of `X`, the open set `U` given by the
hypothesis on `X` pulls back to an open set of `Y`, and its frontier maps into the frontier of `U`
as a closed embedding. -/
private theorem p732_indLargeLEShift_closed (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : Y → X),
      IsClosedEmbedding f → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h A V hA hV hAV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV
    have hfA : f '' A ⊆ O := by
      rintro _ ⟨a, ha, rfl⟩
      have : a ∈ f ⁻¹' O := by
        rw [hOV]
        exact hAV ha
      exact this
    have hfAc : IsClosed (f '' A) := hf.isClosedMap A hA
    obtain ⟨U, hU, hAU, hUO, hk⟩ := h (f '' A) O hfAc hO hfA
    have hU' : IsOpen (f ⁻¹' U) := hU.preimage hf.continuous
    refine ⟨f ⁻¹' U, hU', ?_, ?_, ?_⟩
    · intro a ha
      exact hAU ⟨a, ha, rfl⟩
    · intro y hy
      have : y ∈ f ⁻¹' O := hUO hy
      rw [hOV] at this
      exact this
    · have hmaps : ∀ y ∈ frontier (f ⁻¹' U), f y ∈ frontier U := by
        intro y hy
        rw [hU'.frontier_eq] at hy
        rw [hU.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hy.1 (fun z hz => hz), hy.2⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier (f ⁻¹' U))))
      have hg := p732_codRestrict hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-- The inductive step of the Katětov-Morita argument: for a closed `A` and an open `V ⊇ A` there is an
open `K` with `A ⊆ K ⊆ V` whose frontier has level `N` of `Ind`, given `dim X ≤ N`. -/
private theorem p732_step (N : ℕ) {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (hdim : DimLE (N : ℤ) X)
    (ih : ∀ (Y : Type u) [TopologicalSpace Y], IsMetrizable Y → DimLE ((N : ℤ) - 1) Y →
      IndLargeLEShift N Y)
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ K : Set X, IsOpen K ∧ A ⊆ K ∧ K ⊆ V ∧ IndLargeLEShift N ↥(frontier K) := by
  obtain ⟨ρ0, hρ0⟩ := id hX
  have hB : IsClosed Vᶜ := hV.isClosed_compl
  have hAB : Disjoint A Vᶜ := Set.disjoint_left.2 fun x hxA hxB => hxB (hAV hxA)
  have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have : NormalSpace X := inferInstance
  obtain ⟨g, hg0, hg1, _⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  have hρ' : IsMetricOn (fun x y => ρ0 x y + |g x - g y|) :=
    p732_isMetricOn_add hρ0 g.continuous
  have hdist : ∀ p ∈ A, ∀ q ∈ Vᶜ, 1 ≤ ρ0 p q + |g p - g q| := by
    intro p hp q hq
    have h1 : g p = 0 := by simpa using hg0 hp
    have h2 : g q = 1 := by simpa using hg1 hq
    have h3 := hρ0.1.1.2.1 p q
    rw [h1, h2]
    norm_num
    linarith
  have h12 := ((metrizable_dim_le_tfae hX N).out 1 2).1 ((dim_le_iff X N).2 hdim)
  obtain ⟨𝒰, h𝒰⟩ := h12 _ hρ'
  have hidx : ∀ m : ℕ, Nat.succPNat m + 1 = Nat.succPNat (m + 1) := fun m => PNat.eq (by simp)
  have hcast : ∀ m : ℕ, (((Nat.succPNat m : ℕ+) : ℕ) : ℝ) = (m : ℝ) + 1 := fun m => by simp
  obtain ⟨K, M, hKo, hMo, hAK, hBM, hKM, hfr, 𝒲, hcov', hcnt, hdm, hrf⟩ :=
    p732_core hρ' (fun m => 𝒰 (Nat.succPNat m)) N A Vᶜ hAB hdist
      (fun m => (h𝒰 (Nat.succPNat m)).1.1)
      (fun m U hU => (h𝒰 (Nat.succPNat m)).1.2 U hU)
      (fun m => (h𝒰 (Nat.succPNat m)).2.1)
      (fun m x G hG => p732_count_of_ordSet (h𝒰 (Nat.succPNat m)).2.2.1 x G hG)
      (fun m U hU => by
        obtain ⟨c, hc, hc'⟩ := (h𝒰 (Nat.succPNat m)).2.2.2.1 U hU
        refine ⟨c, ?_, hc'⟩
        rw [hcast m] at hc
        exact hc)
      (fun m U hU => (h𝒰 (Nat.succPNat m)).2.2.2.2 U (by rw [hidx m]; exact hU))
  have hKV : K ⊆ V := fun x hxK => by_contra fun hxV => Set.disjoint_left.1 hKM hxK (hBM hxV)
  have hLmet : IsMetrizable ↥((K ∪ M)ᶜ) := isMetrizable_subset hX _
  have hdimL : DimLE ((N : ℤ) - 1) ↥((K ∪ M)ᶜ) := by
    by_cases hN0 : N = 0
    · subst hN0
      have hemp : IsEmpty ↥((K ∪ M)ᶜ) := by
        refine ⟨fun y => ?_⟩
        have hcv : ⋃₀ 𝒲 0 = univ := (hcov' 0).1
        have hy : y ∈ ⋃₀ 𝒲 0 := by
          rw [hcv]
          exact Set.mem_univ _
        obtain ⟨W, hW, hyW⟩ := Set.mem_sUnion.1 hy
        have hb := hcnt 0 y {W} (fun V' hV' => by
          rw [Finset.mem_singleton] at hV'
          rw [hV']
          exact ⟨hW, hyW⟩)
        simp at hb
      have hneg := p732_dimLE_neg_one ↥((K ∪ M)ᶜ)
      have hc : ((0 : ℕ) : ℤ) - 1 = -1 := by norm_num
      rw [hc]
      exact hneg
    · obtain ⟨j, rfl⟩ : ∃ j, N = j + 1 := ⟨N - 1, by omega⟩
      have hc : ((j + 1 : ℕ) : ℤ) - 1 = (j : ℤ) := by push_cast; ring
      rw [hc]
      exact p732_dimLE_of_seq hLmet j (p732_restrict_isMetricOn hρ' _) 𝒲 hcov' hcnt
        (fun j => hdm j) hrf
  have hIL := ih ↥((K ∪ M)ᶜ) hLmet hdimL
  have hcl : IsClosedEmbedding (Set.codRestrict (Subtype.val : ↥(frontier K) → X) ((K ∪ M)ᶜ)
      (fun y => hfr y.2)) :=
    p732_codRestrict (IsClosed.isClosedEmbedding_subtypeVal isClosed_frontier) _ _
  exact ⟨K, hKo, hAK, hKV, p732_indLargeLEShift_closed N _ _ _ hcl hIL⟩

/-- Level form of the Katětov-Morita inequality `Ind X ≤ dim X`, by induction on the level. -/
private theorem p732_ind_le_dim_level (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X], IsMetrizable X → DimLE ((k : ℤ) - 1) X →
      IndLargeLEShift k X := by
  induction k with
  | zero =>
    intro X _ _ hdim
    have hU : IsFunctionallyOpenCover (fun _ : Fin 1 => (univ : Set X)) :=
      ⟨Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨0, Set.mem_univ x⟩,
        fun _ => ⟨fun _ => 1, continuous_const, by ext x; simp⟩⟩
    obtain ⟨m, V, hV, _, hord⟩ := hdim 1 (fun _ => univ) hU
    show IsEmpty X
    refine ⟨fun x => ?_⟩
    have hx : x ∈ ⋃ s, V s := by
      rw [hV.1]
      exact Set.mem_univ x
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
    have h2 : (⋂ t ∈ ({s} : Finset (Fin m)), V t) = ∅ := hord {s} (by simp)
    have hVs : V s = ∅ := by simpa using h2
    rw [hVs] at hs
    exact hs
  | succ N ih =>
    intro X _ hX hdim
    have hdim' : DimLE (N : ℤ) X := by
      have hc : ((N + 1 : ℕ) : ℤ) - 1 = (N : ℤ) := by push_cast; ring
      rw [hc] at hdim
      exact hdim
    intro A V hA hV hAV
    exact p732_step N hX hdim' (fun Y _ hY hd => ih Y hY hd) A V hA hV hAV

/-- `Ind X ≤ dim X` for a metrizable space. -/
private theorem p732_Ind_le_dim {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) :
    Ind X ≤ dim X := by
  classical
  by_cases h2 : ∃ k : ℕ, DimLE ((k : ℤ) - 1) X
  · have h1 : ∃ k : ℕ, IndLargeLEShift k X :=
      ⟨Nat.find h2, p732_ind_le_dim_level (Nat.find h2) X hX (Nat.find_spec h2)⟩
    unfold Ind dim levelValue
    rw [dite_eq_left h1, dite_eq_left h2]
    apply WithTop.coe_le_coe.2
    have hle : Nat.find h1 ≤ Nat.find h2 :=
      Nat.find_min' h1 (p732_ind_le_dim_level _ X hX (Nat.find_spec h2))
    omega
  · unfold dim levelValue
    rw [dite_eq_right h2]
    exact le_top

/-- Engelking 7.3.2 (Katětov-Morita theorem): for a metrizable space, the Brouwer-Čech dimension
`Ind` and the Čech-Lebesgue covering dimension `dim` coincide. -/
theorem Ind_eq_dim_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    Ind X = dim X := by
  have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hN : IsNormalSpace X := isNormalSpace_iff_t4Space.2 inferInstance
  exact le_antisymm (p732_Ind_le_dim hX) (dim_le_Ind_of_isNormalSpace hN)

end Engelking
