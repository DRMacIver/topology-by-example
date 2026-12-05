import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_1.I1_1_16
import Engelking.Ch1.S1_5.I1_5_19
import Engelking.Ch3.S3_8.I3_8_12
open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

private theorem rho_refl {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) : ρ x x = 0 :=
  hρ.1.1.1 x

private theorem rho_nonneg {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y : X) : 0 ≤ ρ x y :=
  hρ.1.1.2.1 x y

private theorem rho_symm {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y : X) : ρ x y = ρ y x :=
  hρ.1.1.2.2.1 x y

private theorem rho_tri {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y z : X) :
    ρ x z ≤ ρ x y + ρ y z :=
  hρ.1.1.2.2.2 x y z

private theorem rho_eq_zero {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {x y : X} (h : ρ x y = 0) :
    x = y :=
  hρ.1.2 x y h

/-- Openness of a set, read off from the metric `ρ` that induces the topology. -/
private theorem isOpen_iff_of_isMetricOn {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {U : Set X} :
    IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
  rw [← hρ.2]
  exact Iff.rfl

private theorem isOpen_openBall_of {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) (r : ℝ) :
    IsOpen (openBall ρ x r) := by
  rw [isOpen_iff_of_isMetricOn hρ]
  intro y hy
  have hy' : ρ x y < r := hy
  refine ⟨r - ρ x y, sub_pos.2 hy', fun z hz => ?_⟩
  have htri := rho_tri hρ x y z
  show ρ x z < r
  linarith

/-- A point of a discrete subspace `A` has an open neighbourhood meeting `A` only in that point. -/
private theorem exists_open_of_discrete {A : Set X} (hA : DiscreteTopology A) {a : X} (ha : a ∈ A) :
    ∃ V : Set X, IsOpen V ∧ a ∈ V ∧ ∀ y ∈ A, y ∈ V → y = a := by
  obtain ⟨V, hV, hpre⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨a, ha⟩} : Set A))
  refine ⟨V, hV, ?_, fun y hy hyV => ?_⟩
  · have h1 : (⟨a, ha⟩ : A) ∈ Subtype.val ⁻¹' V := by
      rw [hpre]
      exact mem_singleton _
    exact h1
  · have h2 : (⟨y, hy⟩ : A) ∈ Subtype.val ⁻¹' V := hyV
    rw [hpre] at h2
    exact congrArg Subtype.val (mem_singleton_iff.1 h2)

private theorem exists_radius_of_discrete {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {A : Set X}
    (hA : DiscreteTopology A) {a : X} (ha : a ∈ A) :
    ∃ r > 0, ∀ y ∈ A, ρ a y < r → y = a := by
  obtain ⟨V, hV, haV, hVA⟩ := exists_open_of_discrete hA ha
  obtain ⟨r, hr, hball⟩ := (isOpen_iff_of_isMetricOn hρ).1 hV a haV
  exact ⟨r, hr, fun y hy hlt => hVA y hy (hball y hlt)⟩

/-- A countable union of sets of cardinality at most an infinite `m` has cardinality at most `m`. -/
private theorem card_iUnion_nat_le {Y : Type u} {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (F : ℕ → Set Y) (h : ∀ n, Cardinal.mk (F n) ≤ m) : Cardinal.mk (⋃ n, F n) ≤ m := by
  have hU : (⋃ n, F n) = ⋃ i : ULift.{u} ℕ, F i.down := by
    ext x
    simp
  rw [hU]
  calc Cardinal.mk (⋃ i : ULift.{u} ℕ, F i.down)
      ≤ Cardinal.mk (ULift.{u} ℕ) * ⨆ i : ULift.{u} ℕ, Cardinal.mk (F i.down) :=
        Cardinal.mk_iUnion_le _
    _ ≤ Cardinal.aleph0 * m :=
        mul_le_mul' Cardinal.mk_le_aleph0 (ciSup_le' fun i => h i.down)
    _ = m := Cardinal.aleph0_mul_eq hm

/-- A set in which distinct points are at distance at least `ε` is closed. -/
private theorem isClosed_of_separated {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {S : Set X} {ε : ℝ}
    (hε : 0 < ε) (hS : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ε ≤ ρ a b) : IsClosed S := by
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨a, hxa, haS⟩ := mem_closure_iff.1 hx (openBall ρ x (ε / 2))
    (isOpen_openBall_of hρ x _) (by show ρ x x < ε / 2; rw [rho_refl hρ]; positivity)
  have hxa' : ρ x a < ε / 2 := hxa
  have hxeq : x = a := by
    by_contra hne
    have hpos : 0 < ρ x a :=
      lt_of_le_of_ne (rho_nonneg hρ x a) (fun h0 => hne (rho_eq_zero hρ h0.symm))
    have hδ : 0 < min (ε / 2) (ρ x a) := lt_min (by positivity) hpos
    obtain ⟨y, hy, hyS⟩ := mem_closure_iff.1 hx (openBall ρ x (min (ε / 2) (ρ x a)))
      (isOpen_openBall_of hρ x _) (by show ρ x x < _; rw [rho_refl hρ]; exact hδ)
    have hy' : ρ x y < min (ε / 2) (ρ x a) := hy
    have hyε : ρ x y < ε / 2 := lt_of_lt_of_le hy' (min_le_left _ _)
    have hay : ρ a y < ε := by
      have htri := rho_tri hρ a x y
      have hsym := rho_symm hρ a x
      linarith
    have hya : y = a := by
      by_contra hne'
      exact absurd (hS a haS y hyS (Ne.symm hne')) (not_le.2 hay)
    rw [hya] at hy'
    exact lt_irrefl _ (lt_of_lt_of_le hy' (min_le_right _ _))
  rw [hxeq]
  exact haS

omit [TopologicalSpace X] in
/-- Metric form of the Zorn argument: there is a maximal `ε`-separated set. -/
private theorem exists_maximal_separated {ρ : X → X → ℝ} (hsym : ∀ x y, ρ x y = ρ y x)
    (ε : ℝ) :
    ∃ M : Set X, (∀ a ∈ M, ∀ b ∈ M, a ≠ b → ε ≤ ρ a b) ∧
      ∀ x, x ∉ M → ∃ a ∈ M, ρ x a < ε := by
  classical
  let 𝒮 : Set (Set X) := {S | ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ε ≤ ρ a b}
  have h : ∀ c ⊆ 𝒮, IsChain (· ⊆ ·) c → ∃ ub ∈ 𝒮, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain
    refine ⟨⋃₀ c, ?_, fun s hs => subset_sUnion_of_mem hs⟩
    intro a ha b hb hne
    obtain ⟨s, hs, has⟩ := mem_sUnion.1 ha
    obtain ⟨t, ht, hbt⟩ := mem_sUnion.1 hb
    rcases hchain.total hs ht with hst | hts
    · exact hc ht a (hst has) b hbt hne
    · exact hc hs a has b (hts hbt) hne
  obtain ⟨M, hM⟩ := zorn_subset 𝒮 h
  refine ⟨M, hM.1, fun x hx => ?_⟩
  by_contra hno
  simp only [not_exists, not_and, not_lt] at hno
  have hins : insert x M ∈ 𝒮 := by
    intro a ha b hb hne
    rcases ha with rfl | ha <;> rcases hb with rfl | hb
    · exact absurd rfl hne
    · exact hno b hb
    · rw [hsym]
      exact hno a ha
    · exact hM.1 a ha b hb hne
  have hle := hM.2 hins (subset_insert x M)
  exact hx (hle (mem_insert x M))

/-- A network of cardinality at most `m` yields subcovers of cardinality at most `m` (1.1.16). -/
private theorem subcover_of_network {m : Cardinal.{u}} {𝒩 : Set (Set X)} (hN : IsNetwork 𝒩)
    (hc : Cardinal.mk 𝒩 ≤ m) {S : Type u} (A : S → Set X) (hA : IsOpenCover A) :
    ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ m := by
  obtain ⟨T, hT, hU⟩ :=
    exists_subset_card_le_iUnion_eq_iUnion_of_card_le_of_forall_isNbhd_exists_mem hc hN A hA.2
  refine ⟨T, isSubcover_iff.2 ?_, hT⟩
  rw [hU]
  exact hA.1

/-- The card bound of a subcover of an open cover, in the indexed form of `(iii)`. -/
private theorem card_le_of_subcover {m : Cardinal.{u}}
    (hC : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ m)
    (A : Set X) (hAc : IsClosed A) (hAd : DiscreteTopology A) : Cardinal.mk A ≤ m := by
  choose V hVo hVa hVA using fun a : A => exists_open_of_discrete hAd a.2
  let F : Option A → Set X := fun o => o.elim Aᶜ V
  have hF : IsOpenCover F := by
    refine ⟨?_, ?_⟩
    · show (⋃ s, F s) = univ
      apply eq_univ_of_forall
      intro x
      by_cases hx : x ∈ A
      · exact mem_iUnion.2 ⟨some ⟨x, hx⟩, hVa ⟨x, hx⟩⟩
      · exact mem_iUnion.2 ⟨none, hx⟩
    · intro o
      cases o with
      | none => exact hAc.isOpen_compl
      | some a => exact hVo a
  obtain ⟨T, hT, hTm⟩ := hC (Option A) F hF
  have hTcov : ⋃ s ∈ T, F s = univ := isSubcover_iff.1 hT
  have hmem : ∀ x : A, some x ∈ T := by
    intro x
    have hx : x.1 ∈ ⋃ s ∈ T, F s := by
      rw [hTcov]
      exact mem_univ _
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
    cases s with
    | none => exact absurd x.2 (show x.1 ∉ A from hxs)
    | some a =>
      have hax : a = x := Subtype.ext (hVA a x.1 x.2 hxs).symm
      rw [← hax]
      exact hs
  have hinj : Function.Injective (fun x : A => (⟨some x, hmem x⟩ : T)) := by
    intro x y h
    have h1 : (some x : Option A) = some y := congrArg Subtype.val h
    exact Option.some_injective _ h1
  calc Cardinal.mk A ≤ Cardinal.mk T := Cardinal.mk_le_of_injective hinj
    _ ≤ m := hTm

/-- From `(4)` to `(5)` for infinite `m`: a discrete subspace is a countable union of closed
discrete pieces, each of which is bounded by `(4)`. -/
private theorem card_discrete_le_of_closed {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m)
    (h4 : ∀ A : Set X, IsClosed A → DiscreteTopology A → Cardinal.mk A ≤ m)
    (A : Set X) (hA : DiscreteTopology A) : Cardinal.mk A ≤ m := by
  classical
  let F : ℕ → Set X := fun n =>
    {a | a ∈ A ∧ ∃ r : ℝ, 1 / ((n : ℝ) + 1) ≤ r ∧ ∀ y ∈ A, ρ a y < r → y = a}
  have hFA : ∀ n, F n ⊆ A := fun n a ha => ha.1
  have hsep : ∀ n, ∀ a ∈ F n, ∀ b ∈ F n, a ≠ b → 1 / ((n : ℝ) + 1) ≤ ρ a b := by
    intro n a ha b hb hne
    obtain ⟨_, r, hr, hiso⟩ := ha
    by_contra hlt
    exact hne (hiso b hb.1 (lt_of_lt_of_le (not_le.1 hlt) hr)).symm
  have hFcl : ∀ n, IsClosed (F n) := fun n =>
    isClosed_of_separated hρ (by positivity) (hsep n)
  have hFdisc : ∀ n, DiscreteTopology (F n) := by
    intro n
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hx⟩
    obtain ⟨V, hV, hxV, hVA⟩ := exists_open_of_discrete hA (hFA n hx)
    have hset : ({⟨x, hx⟩} : Set (F n)) = Subtype.val ⁻¹' V := by
      ext ⟨y, hy⟩
      constructor
      · intro h
        have h1 : y = x := congrArg Subtype.val (mem_singleton_iff.1 h)
        show y ∈ V
        rw [h1]
        exact hxV
      · intro h
        exact mem_singleton_iff.2 (Subtype.ext (hVA y (hFA n hy) h))
    rw [hset]
    exact hV.preimage continuous_subtype_val
  have hFcard : ∀ n, Cardinal.mk (F n) ≤ m := fun n => h4 (F n) (hFcl n) (hFdisc n)
  have hAeq : A = ⋃ n, F n := by
    ext x
    constructor
    · intro hx
      obtain ⟨r, hr, hiso⟩ := exists_radius_of_discrete hρ hA hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact mem_iUnion.2 ⟨n, hx, r, hn.le, hiso⟩
    · intro hx
      obtain ⟨n, hxn⟩ := mem_iUnion.1 hx
      exact hFA n hxn
  calc Cardinal.mk A = Cardinal.mk (⋃ n, F n) := by rw [hAeq]
    _ ≤ m := card_iUnion_nat_le hm F hFcard

/-- Points of a pairwise disjoint family of open sets: `(5)` gives `(6)`. -/
private theorem card_le_of_pairwise_of_discrete {m : Cardinal.{u}}
    (h5 : ∀ A : Set X, DiscreteTopology A → Cardinal.mk A ≤ m)
    {S : Type u} (A : S → Set X) (hA : ∀ s, IsOpen (A s) ∧ (A s).Nonempty)
    (hdisj : Pairwise (fun s t => Disjoint (A s) (A t))) : Cardinal.mk S ≤ m := by
  choose p hp using fun s => (hA s).2
  have hinj : Function.Injective p := by
    intro s t hst
    by_contra hne
    have hpt : p s ∈ A t := by
      rw [hst]
      exact hp t
    exact Set.disjoint_left.1 (hdisj hne) (hp s) hpt
  have hdisc : DiscreteTopology (Set.range p) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    obtain ⟨s, hs⟩ := x.2
    have hset : ({x} : Set (Set.range p)) = Subtype.val ⁻¹' A s := by
      ext ⟨y, hy⟩
      constructor
      · intro hyx
        have hy1 : y = x.1 := congrArg Subtype.val (mem_singleton_iff.1 hyx)
        show y ∈ A s
        rw [hy1, ← hs]
        exact hp s
      · intro hys
        obtain ⟨t, ht⟩ := hy
        by_cases hts : t = s
        · refine mem_singleton_iff.2 (Subtype.ext ?_)
          show y = x.1
          rw [← hs, ← ht, hts]
        · exfalso
          exact Set.disjoint_left.1 (hdisj hts) (show y ∈ A t by rw [← ht]; exact hp t) hys
    rw [hset]
    exact (hA s).1.preimage continuous_subtype_val
  calc Cardinal.mk S = Cardinal.mk (Set.range p) := by
        simpa using (Cardinal.mk_range_eq_of_injective hinj).symm
    _ ≤ m := h5 _ hdisc

/-- From `(6)` to `(7)` for infinite `m`: maximal separated sets at every scale give a dense set. -/
private theorem dense_of_separated {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m)
    (h6 : ∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s) ∧ (A s).Nonempty) →
      Pairwise (fun s t => Disjoint (A s) (A t)) → Cardinal.mk S ≤ m) :
    ∃ D : Set X, Dense D ∧ Cardinal.mk D ≤ m := by
  have hM : ∀ n : ℕ, ∃ M : Set X, (∀ a ∈ M, ∀ b ∈ M, a ≠ b → 1 / ((n : ℝ) + 1) ≤ ρ a b) ∧
      ∀ x, x ∉ M → ∃ a ∈ M, ρ x a < 1 / ((n : ℝ) + 1) :=
    fun n => exists_maximal_separated (fun x y => rho_symm hρ x y) _
  choose M hMsep hMcov using hM
  have hcard : ∀ n, Cardinal.mk (M n) ≤ m := by
    intro n
    refine h6 (M n) (fun a => openBall ρ a.1 (1 / ((n : ℝ) + 1) / 2)) ?_ ?_
    · intro a
      refine ⟨isOpen_openBall_of hρ _ _, a.1, ?_⟩
      show ρ a.1 a.1 < 1 / ((n : ℝ) + 1) / 2
      rw [rho_refl hρ]
      positivity
    · intro a b hab
      refine Set.disjoint_left.2 (fun z hza hzb => ?_)
      have hza' : ρ a.1 z < 1 / ((n : ℝ) + 1) / 2 := hza
      have hzb' : ρ b.1 z < 1 / ((n : ℝ) + 1) / 2 := hzb
      have hsep := hMsep n a.1 a.2 b.1 b.2 (fun h => hab (Subtype.ext h))
      have htri := rho_tri hρ a.1 z b.1
      have hsym := rho_symm hρ z b.1
      linarith
  refine ⟨⋃ n, M n, ?_, card_iUnion_nat_le hm M hcard⟩
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hxU⟩ := hne
  obtain ⟨δ, hδ, hball⟩ := (isOpen_iff_of_isMetricOn hρ).1 hU x hxU
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  by_cases hxM : x ∈ M n
  · exact ⟨x, hxU, mem_iUnion.2 ⟨n, hxM⟩⟩
  · obtain ⟨a, haM, hxa⟩ := hMcov n x hxM
    exact ⟨a, hball a (lt_trans hxa hn), mem_iUnion.2 ⟨n, haM⟩⟩

/-- From `(7)` to `(1)` for infinite `m`: balls around a dense set with rational radii form a base. -/
private theorem base_of_dense {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) {D : Set X} (hD : Dense D) (hDm : Cardinal.mk D ≤ m) :
    ∃ B : Set (Set X), IsBase B ∧ Cardinal.mk B ≤ m := by
  let f : D × ULift.{u} ℚ → Set X := fun p => openBall ρ p.1.1 ((p.2.down : ℚ) : ℝ)
  refine ⟨Set.range f, (isBase_iff_forall_isNbhd).2 ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_openBall_of hρ _ _
  · intro x V hV
    obtain ⟨r, hr, hball⟩ := (isOpen_iff_of_isMetricOn hρ).1 hV.1 x hV.2
    obtain ⟨d, hdD, hd⟩ := hD.exists_mem_open (isOpen_openBall_of hρ x (r / 3))
      ⟨x, by show ρ x x < r / 3; rw [rho_refl hρ]; positivity⟩
    have hd' : ρ x d < r / 3 := hd
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show r / 3 < r / 2 by linarith)
    refine ⟨openBall ρ d (q : ℝ), ⟨(⟨d, hdD⟩, ULift.up q), rfl⟩, ?_, ?_⟩
    · show ρ d x < (q : ℝ)
      rw [rho_symm hρ d x]
      linarith
    · intro y hy
      have hy' : ρ d y < (q : ℝ) := hy
      exact hball y (by linarith [rho_tri hρ x d y])
  · have hQ : Cardinal.mk (ULift.{u} ℚ) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
    calc Cardinal.mk (Set.range f) ≤ Cardinal.mk (D × ULift.{u} ℚ) := Cardinal.mk_range_le
      _ = Cardinal.mk D * Cardinal.mk (ULift.{u} ℚ) := by
          rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ m * Cardinal.aleph0 := mul_le_mul' hDm hQ
      _ = Cardinal.aleph0 * m := mul_comm _ _
      _ = m := Cardinal.aleph0_mul_eq hm

omit [TopologicalSpace X] in
/-- For finite `m`, a subset of `X` with more than `m` points contains one with exactly `m + 1`
points, and that one is finite. -/
private theorem exists_finite_subset_of_lt {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    (hlt : m < Cardinal.mk X) : ∃ p : Set X, p.Finite ∧ m < Cardinal.mk p := by
  obtain ⟨k, rfl⟩ := Cardinal.lt_aleph0.1 hm
  have h1 : ((k + 1 : ℕ) : Cardinal.{u}) ≤ Cardinal.mk X := by
    rw [Nat.cast_succ]
    exact Cardinal.natCast_add_one_le_iff.2 hlt
  have h2 : ((k + 1 : ℕ) : Cardinal.{u}) ≤ Cardinal.mk (Set.univ : Set X) := by
    rwa [Cardinal.mk_univ]
  obtain ⟨p, _, hp⟩ := Cardinal.le_mk_iff_exists_subset.1 h2
  refine ⟨p, ?_, ?_⟩
  · apply Cardinal.lt_aleph0_iff_set_finite.1
    rw [hp]
    exact Cardinal.natCast_lt_aleph0
  · rw [hp]
    exact_mod_cast Nat.lt_succ_self k

/-- For finite `m`: `(4)` forces `|X| ≤ m`. -/
private theorem card_le_of_four_finite [T1Space X] {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    (h4 : ∀ A : Set X, IsClosed A → DiscreteTopology A → Cardinal.mk A ≤ m) :
    Cardinal.mk X ≤ m := by
  by_contra hlt
  obtain ⟨p, hpfin, hpm⟩ := exists_finite_subset_of_lt hm (not_le.1 hlt)
  have : Finite p := hpfin.to_subtype
  have : DiscreteTopology p := Finite.instDiscreteTopology
  exact absurd (h4 p hpfin.isClosed inferInstance) (not_le.2 hpm)

/-- For finite `m`: `(6)` forces `|X| ≤ m`, using Hausdorff separation of finite sets. -/
private theorem card_le_of_six_finite [T2Space X] {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    (h6 : ∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s) ∧ (A s).Nonempty) →
      Pairwise (fun s t => Disjoint (A s) (A t)) → Cardinal.mk S ≤ m) :
    Cardinal.mk X ≤ m := by
  by_contra hlt
  obtain ⟨p, hpfin, hpm⟩ := exists_finite_subset_of_lt hm (not_le.1 hlt)
  obtain ⟨U, hU, hdisj⟩ := hpfin.t2_separation
  have hc := h6 p (fun s => U s.1) (fun s => ⟨(hU s.1).2, s.1, (hU s.1).1⟩)
    (fun s t hst => hdisj s.2 t.2 (fun h => hst (Subtype.ext h)))
  exact absurd hc (not_le.2 hpm)

/-- For finite `m`: `(7)` forces `|X| ≤ m`, since a finite dense set in a `T₁`-space is everything. -/
private theorem card_le_of_dense_finite [T1Space X] {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    {D : Set X} (hD : Dense D) (hDm : Cardinal.mk D ≤ m) : Cardinal.mk X ≤ m := by
  have hfin : D.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (lt_of_le_of_lt hDm hm)
  have hDuniv : D = univ := by
    have h := hD.closure_eq
    rwa [hfin.isClosed.closure_eq] at h
  calc Cardinal.mk X = Cardinal.mk (univ : Set X) := Cardinal.mk_univ.symm
    _ = Cardinal.mk D := by rw [hDuniv]
    _ ≤ m := hDm

/-- For finite `m`: `|X| ≤ m` gives a base of singletons. -/
private theorem exists_base_of_card_le [T1Space X] {m : Cardinal.{u}} (hm : m < Cardinal.aleph0)
    (hK : Cardinal.mk X ≤ m) : ∃ B : Set (Set X), IsBase B ∧ Cardinal.mk B ≤ m := by
  have : Finite X := Cardinal.lt_aleph0_iff_finite.1 (lt_of_le_of_lt hK hm)
  have : DiscreteTopology X := Finite.instDiscreteTopology
  refine ⟨Set.range (fun x : X => ({x} : Set X)), (isBase_iff_forall_isNbhd).2 ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact isOpen_discrete _
  · intro x V hV
    exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x, singleton_subset_iff.2 hV.2⟩
  · exact Cardinal.mk_range_le.trans hK

end Helpers

/-- Engelking 4.1.15. For a metrizable space `X` and a cardinal `m`, the following are equivalent:
(i) `X` has a base of cardinality at most `m`; (ii) `X` has a network of cardinality at most `m`;
(iii) every open cover of `X` has a subcover of cardinality at most `m`; (iv) every closed discrete
subspace of `X` has cardinality at most `m`; (v) every discrete subspace of `X` has cardinality at
most `m`; (vi) every family of pairwise disjoint non-empty open subsets of `X` has cardinality at
most `m`; (vii) `X` has a dense subset of cardinality at most `m`.
Open covers and families are indexed, and cardinalities of subcovers and families are counted by index
(decision D1). -/
theorem isMetrizable_tfae_card_le {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (m : Cardinal.{u}) :
    [ (∃ B : Set (Set X), IsBase B ∧ Cardinal.mk B ≤ m),
      (∃ 𝒩 : Set (Set X), IsNetwork 𝒩 ∧ Cardinal.mk 𝒩 ≤ m),
      (∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ m),
      (∀ A : Set X, IsClosed A → DiscreteTopology ↥A → Cardinal.mk A ≤ m),
      (∀ A : Set X, DiscreteTopology ↥A → Cardinal.mk A ≤ m),
      (∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s) ∧ (A s).Nonempty) →
        Pairwise (fun s t => Disjoint (A s) (A t)) → Cardinal.mk S ≤ m),
      (∃ D : Set X, Dense D ∧ Cardinal.mk D ≤ m) ].TFAE := by
  obtain ⟨ρ, hρ⟩ := hX
  have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 ⟨ρ, hρ⟩
  rcases lt_or_ge m Cardinal.aleph0 with hm | hm
  · tfae_have 1 → 2 := by
      rintro ⟨B, hB, hc⟩
      exact ⟨B, hB.isNetwork, hc⟩
    tfae_have 2 → 3 := by
      rintro ⟨N, hN, hc⟩ S A hA
      exact subcover_of_network hN hc A hA
    tfae_have 3 → 4 := by
      intro h A hC hd
      exact card_le_of_subcover h A hC hd
    tfae_have 4 → 5 := by
      intro h A hd
      exact (Cardinal.mk_set_le A).trans (card_le_of_four_finite hm h)
    tfae_have 5 → 6 := by
      intro h S A hA hdisj
      exact card_le_of_pairwise_of_discrete h A hA hdisj
    tfae_have 6 → 7 := by
      intro h
      exact ⟨univ, dense_univ, by rw [Cardinal.mk_univ]; exact card_le_of_six_finite hm h⟩
    tfae_have 7 → 1 := by
      rintro ⟨D, hD, hDm⟩
      exact exists_base_of_card_le hm (card_le_of_dense_finite hm hD hDm)
    tfae_finish
  · tfae_have 1 → 2 := by
      rintro ⟨B, hB, hc⟩
      exact ⟨B, hB.isNetwork, hc⟩
    tfae_have 2 → 3 := by
      rintro ⟨N, hN, hc⟩ S A hA
      exact subcover_of_network hN hc A hA
    tfae_have 3 → 4 := by
      intro h A hC hd
      exact card_le_of_subcover h A hC hd
    tfae_have 4 → 5 := by
      intro h A hd
      exact card_discrete_le_of_closed hρ hm h A hd
    tfae_have 5 → 6 := by
      intro h S A hA hdisj
      exact card_le_of_pairwise_of_discrete h A hA hdisj
    tfae_have 6 → 7 := by
      intro h
      exact dense_of_separated hρ hm h
    tfae_have 7 → 1 := by
      rintro ⟨D, hD, hDm⟩
      exact base_of_dense hρ hm hD hDm
    tfae_finish

end Engelking
