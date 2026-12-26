/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Axioms.LeafBundle001
public import TopologyByExample.OpenProblems.Resolved.CharacterMatrix
public import TopologyByExample.OpenProblems.Resolved.Core

/-!
# An initially `ℵ₁`-compact paratopological group that is not a topological group

Under Martin's axiom for `ℵ₁` dense sets and `𝔠 = ℵ₂` the free abelian group on a set of size `𝔠`
carries a Hausdorff paratopological group topology in which every open cover of size at most `ℵ₁`
has a finite subcover, although inversion is not continuous. This refutes consistently the
statement asked in M. Tkachenko, *Paratopological and semitopological groups versus topological
groups*, Recent Progress in General Topology III, Problem 3.7, for Hausdorff groups and for `T₁`
groups. Together with the module `InitiallyCompactParatop` this gives independence.

The basis is well ordered, and `CharacterMatrix` provides characters for which each function
from a fixed directed set of size `ℵ₁` into the group has a cluster point. If the function leaves
every point, this cluster point is a basis element that comes after all basis elements used by the
function. So the function approaches it from the cone of elements with negative leading
coefficient, and one may refine the topology by this cone.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.InitiallyCompactCone

open GenericCharacters CharacterMatrix

/-! ### Lists of length `𝔠` -/

/-- A well-ordered type of a given infinite size whose initial segments are smaller. -/
theorem exists_index (κ : Cardinal.{0}) : ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
    #I = κ ∧ ∀ i : I, #(Iio i) < κ := by
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt κ.out
  exact ⟨_, _, inferInstance, mk_out _, fun i ↦ (mk_Iio_lt i hord).trans_eq (mk_out _)⟩

variable {I : Type} [LinearOrder I]

/-- A list in which each entry occurs cofinally often. -/
theorem exists_list {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hI : #I = κ) (hc : ∀ i : I, #(Iio i) < κ)
    {T : Type} [Nonempty T] (hT : #T ≤ κ) : ∃ w : I → T, ∀ t i, ∃ j, i ≤ j ∧ w j = t := by
  have hprod : #(T × I) = #I := by
    rw [mk_prod, lift_id, lift_id, hI]
    exact Cardinal.mul_eq_right hκ hT (mk_ne_zero T)
  obtain ⟨φ⟩ := Cardinal.eq.1 hprod
  refine ⟨fun i ↦ (φ.symm i).1, fun t i ↦ ?_⟩
  by_contra! hcon
  have h1 (k : I) : φ (t, k) ∈ Iio i := by
    by_contra h
    exact hcon _ (not_lt.1 h) (by simp)
  have h2 : #I ≤ #(Iio i) := mk_le_of_injective (f := fun k ↦ (⟨φ (t, k), h1 k⟩ : Iio i))
    fun a b hab ↦ (Prod.ext_iff.1 (φ.injective (congrArg Subtype.val hab))).2
  exact (h2.trans_lt (hc i)).ne hI

/-- Sets of size at most `ℵ₁` are bounded in an index set of size `ℵ₂`. -/
theorem exists_bound (hI : (ℵ₁ : Cardinal.{0}) < #I) (hc : ∀ i : I, #(Iio i) ≤ ℵ₁) {S : Set I}
    (hS : #S ≤ ℵ₁) : ∃ i, ∀ s ∈ S, s < i := by
  by_contra! hcon
  have h0 : (ℵ₀ : Cardinal.{0}) ≤ ℵ₁ := aleph0_lt_aleph_one.le
  have h1 : (Set.univ : Set I) ⊆ ⋃ s : S, insert s.val (Iio s.val) := fun i _ ↦ by
    obtain ⟨s, hs, hle⟩ := hcon i
    refine mem_iUnion.2 ⟨⟨s, hs⟩, ?_⟩
    rcases hle.eq_or_lt with rfl | h
    exacts [mem_insert _ _, mem_insert_of_mem _ h]
  have h2 : #I ≤ ℵ₁ := by
    rw [← mk_univ]
    refine (mk_le_mk_of_subset h1).trans ((mk_iUnion_le _).trans (mul_le_of_le h0 hS ?_))
    exact ciSup_le' fun s ↦ mk_insert_le.trans (add_le_of_le h0 (hc _) (one_le_aleph0.trans h0))
  exact h2.not_gt hI

/-! ### The cone -/

/-- The leading coefficient is negative. -/
def Neg (a : I →₀ ℤ) : Prop := ∃ β, a β < 0 ∧ ∀ γ, β < γ → a γ = 0

theorem Neg.add {a b : I →₀ ℤ} (ha : Neg a) (hb : Neg b) : Neg (a + b) := by
  obtain ⟨β, hβ, h⟩ := ha
  obtain ⟨β', hβ', h'⟩ := hb
  rcases lt_trichotomy β β' with hlt | rfl | hlt
  · exact ⟨β', by rw [Finsupp.add_apply, h _ hlt, zero_add]; exact hβ', fun γ hγ ↦ by
      rw [Finsupp.add_apply, h _ (hlt.trans hγ), h' _ hγ, add_zero]⟩
  · exact ⟨β, by rw [Finsupp.add_apply]; omega, fun γ hγ ↦ by
      rw [Finsupp.add_apply, h _ hγ, h' _ hγ, add_zero]⟩
  · exact ⟨β, by rw [Finsupp.add_apply, h' _ hlt, add_zero]; exact hβ, fun γ hγ ↦ by
      rw [Finsupp.add_apply, h _ hγ, h' _ (hlt.trans hγ), add_zero]⟩

theorem Neg.not_neg {a : I →₀ ℤ} (ha : Neg a) : ¬ Neg (-a) := fun hb ↦ by
  obtain ⟨β, hβ, -⟩ := ha.add hb
  simp at hβ

/-- The cone of elements that vanish or have a negative leading coefficient. -/
def cone (I : Type) [LinearOrder I] : Set (I →₀ ℤ) := {a | a = 0 ∨ Neg a}

theorem cone_add {a b : I →₀ ℤ} (ha : a ∈ cone I) (hb : b ∈ cone I) : a + b ∈ cone I := by
  rcases ha with rfl | ha
  · rwa [zero_add]
  · rcases hb with rfl | hb
    · rw [add_zero]; exact Or.inr ha
    · exact Or.inr (ha.add hb)

theorem eq_zero_of_cone {a : I →₀ ℤ} (ha : a ∈ cone I) (hb : -a ∈ cone I) : a = 0 := by
  rcases ha with h | ha
  · exact h
  · rcases hb with h | hb
    · exact neg_eq_zero.1 h
    · exact absurd hb ha.not_neg

/-! ### The topology -/

variable (M : I → (I → UnitAddCircle) × (I → UnitAddCircle))

theorem chi_add (η : I) (a b : I →₀ ℤ) : chi M η (a + b) = chi M η a + chi M η b := ev_add _ a b

/-- The basic neighbourhoods of `0`: elements of the cone with small values of finitely many
characters. -/
def U (p : Finset I × ℕ) : Set (I →₀ ℤ) :=
  {a | a ∈ cone I ∧ ∀ η ∈ p.1, ‖chi M η a‖ < 1 / ((p.2 : ℝ) + 1)}

theorem U_mono {F F' : Finset I} {m n : ℕ} (hF : F ⊆ F') (hmn : m ≤ n) :
    U M (F', n) ⊆ U M (F, m) := fun _ ha ↦
  ⟨ha.1, fun η hη ↦ (ha.2 η (hF hη)).trans_le (one_div_le_one_div_of_le (by positivity)
    (by simpa using hmn))⟩

/-- The system of neighbourhoods of `0`. -/
def system : ZeroNhds.System (I →₀ ℤ) (Finset I × ℕ) where
  U := U M
  ne := ⟨(∅, 0)⟩
  zero_mem _ := ⟨Or.inl rfl, fun η _ ↦ by
    change ‖ev _ 0‖ < _
    rw [ev_zero, norm_zero]; positivity⟩
  dir p q := by
    classical
    exact ⟨(p.1 ∪ q.1, max p.2 q.2), fun a ha ↦
      ⟨U_mono M Finset.subset_union_left (le_max_left _ _) ha,
        U_mono M Finset.subset_union_right (le_max_right _ _) ha⟩⟩
  opn := by
    rintro ⟨F, n⟩ a ⟨ha, hF⟩
    obtain ⟨m, hm⟩ : ∃ m : ℕ, ∀ η ∈ F, ‖chi M η a‖ + 1 / ((m : ℝ) + 1) < 1 / ((n : ℝ) + 1) := by
      rcases F.eq_empty_or_nonempty with rfl | hne
      · exact ⟨0, by simp⟩
      · have hlt : F.sup' hne (fun η ↦ ‖chi M η a‖) < 1 / ((n : ℝ) + 1) :=
          (Finset.sup'_lt_iff hne).2 hF
        obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
        refine ⟨m, fun η hη ↦ ?_⟩
        have := Finset.le_sup' (fun η ↦ ‖chi M η a‖) hη
        linarith
    refine ⟨(F, m), fun b hb ↦ ⟨cone_add ha hb.1, fun η hη ↦ ?_⟩⟩
    rw [chi_add]
    exact (norm_add_le _ _).trans_lt ((by gcongr; exact hb.2 η hη : _ < _).trans (hm η hη))

theorem system_add (p : Finset I × ℕ) :
    ∃ q, ∀ a ∈ (system M).U q, ∀ b ∈ (system M).U q, a + b ∈ (system M).U p := by
  obtain ⟨F, n⟩ := p
  refine ⟨(F, 2 * n + 1), fun a ha b hb ↦ ⟨cone_add ha.1 hb.1, fun η hη ↦ ?_⟩⟩
  rw [chi_add]
  have h1 := ha.2 η hη
  have h2 := hb.2 η hη
  have e : 1 / (((2 * n + 1 : ℕ) : ℝ) + 1) = 1 / ((n : ℝ) + 1) / 2 := by
    push_cast; field_simp; ring
  simp only [e] at h1 h2
  exact (norm_add_le _ _).trans_lt (by linarith)

theorem t2 (hM : ∀ a : I →₀ ℤ, a ≠ 0 → ∃ η, chi M η a ≠ 0) :
    @T2Space (I →₀ ℤ) (system M).top := by
  refine (system M).t2 fun a ha ↦ ?_
  obtain ⟨η, hη⟩ := hM a ha
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos (norm_pos_iff.2 hη))
  refine ⟨({η}, n), fun b hb c hc h ↦ ?_⟩
  have h1 := hb.2 η (Finset.mem_singleton_self η)
  have h2 := hc.2 η (Finset.mem_singleton_self η)
  rw [← h, chi_add] at h2
  have h3 := norm_sub_le (chi M η a + chi M η b) (chi M η b)
  rw [add_sub_cancel_right] at h3
  linarith

section Cluster

variable {J : Type} [Preorder J] {M}

/-- Every function on `J` has a cluster point. -/
def HasClusters (M : I → (I → UnitAddCircle) × (I → UnitAddCircle)) (J : Type) [Preorder J] :
    Prop := ∀ y : J → I →₀ ℤ, ∃ x, ∀ p, ∃ᶠ j in atTop, y j - x ∈ U M p

theorem hasClusters {u : I → J → I →₀ ℤ}
    (hu : ∀ y : J → I →₀ ℤ, ∃ α, u α = y ∧ ∀ j β, α ≤ β → y j β = 0)
    (hM : ∀ α, Valid u α → ∀ (F : Finset I) (n : ℕ), ∃ᶠ j in atTop, Near M F n (u α j) α) :
    HasClusters M J := by
  intro y
  by_cases h : ∃ a, ∃ᶠ j in atTop, y j = a
  · obtain ⟨a, ha⟩ := h
    refine ⟨a, fun p ↦ ha.mono fun j hj ↦ ?_⟩
    rw [hj, sub_self]
    exact (system M).zero_mem p
  · push Not at h
    obtain ⟨α, hα, hb⟩ := hu y
    have hv : Valid u α := ⟨by rw [hα]; exact hb, by rw [hα]; exact h⟩
    refine ⟨Finsupp.single α 1, fun ⟨F, n⟩ ↦ (hM α hv F n).mono fun j hj ↦ ⟨Or.inr ?_, ?_⟩⟩
    · refine ⟨α, ?_, fun γ hγ ↦ ?_⟩
      · rw [Finsupp.sub_apply, hb j α le_rfl, Finsupp.single_eq_same]; norm_num
      · rw [Finsupp.sub_apply, hb j γ hγ.le, Finsupp.single_eq_of_ne hγ.ne', sub_zero]
    · intro η hη
      have := hj η hη
      rw [hα] at this
      change ‖ev _ (y j - Finsupp.single α 1)‖ < _
      rw [ev_sub, ev_single]
      exact this

end Cluster

/-- Cluster points along the finite subsets of a set of size `ℵ₁` give initial compactness. -/
theorem isInitiallyCompact {M : I → (I → UnitAddCircle) × (I → UnitAddCircle)} {Ω : Type}
    (hΩ : #Ω = (ℵ₁ : Cardinal.{0})) (h : HasClusters M (Finset Ω)) :
    @IsInitiallyKappaCompact (I →₀ ℤ) (system M).top ℵ₁ := by
  classical
  intro 𝒰 h𝒰 hcov hcard
  obtain ⟨V₀, hV₀, -⟩ : ∃ V ∈ 𝒰, (0 : I →₀ ℤ) ∈ V := mem_sUnion.1 (hcov ▸ mem_univ _)
  have : Nonempty 𝒰 := ⟨⟨V₀, hV₀⟩⟩
  obtain ⟨φ⟩ : Nonempty (𝒰 ↪ Ω) := Cardinal.le_def _ _ |>.1 (hcard.trans_eq hΩ.symm)
  let e : Ω → 𝒰 := Function.invFun φ
  have he (V : 𝒰) : e (φ V) = V := Function.leftInverse_invFun φ.injective V
  by_contra! hcon
  have h1 (S : Finset Ω) : ∃ a, ∀ ω ∈ S, a ∉ (e ω).val := by
    by_contra! hS
    refine hcon (S.image fun ω ↦ (e ω).val) (fun V hV ↦ ?_) (eq_univ_of_forall fun a ↦ ?_)
    · obtain ⟨ω, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hV)
      exact (e ω).property
    · obtain ⟨ω, hω, ha⟩ := hS a
      exact mem_iUnion₂.2 ⟨_, Finset.mem_image_of_mem _ hω, ha⟩
  choose y hy using h1
  obtain ⟨x, hx⟩ := h y
  obtain ⟨V, hV, hxV⟩ : ∃ V ∈ 𝒰, x ∈ V := mem_sUnion.1 (hcov ▸ mem_univ _)
  obtain ⟨p, hp⟩ := h𝒰 V hV x hxV
  obtain ⟨S, hS, hle⟩ := ((hx p).and_eventually (eventually_ge_atTop {φ ⟨V, hV⟩})).exists
  have h2 := hp _ hS
  rw [add_sub_cancel] at h2
  exact hy S (φ ⟨V, hV⟩) (hle (Finset.mem_singleton_self _)) (by rw [he]; exact h2)

/-- Inversion is not continuous. -/
theorem not_isTopologicalGroup {M : I → (I → UnitAddCircle) × (I → UnitAddCircle)} [Nonempty I]
    {Ω : Type} [Infinite Ω] (h : HasClusters M (Finset Ω)) :
    letI := (system M).top
    ¬ IsTopologicalGroup (Multiplicative (I →₀ ℤ)) := by
  let _ := (system M).top
  intro hG
  let ι : I := Classical.arbitrary I
  have hneg : Continuous fun a : I →₀ ℤ ↦ -a := hG.continuous_inv
  have h0 : U M (∅, 0) ∈ 𝓝 (-(0 : I →₀ ℤ)) := by
    rw [neg_zero]
    exact ((system M).isOpen_U (∅, 0)).mem_nhds ((system M).zero_mem (∅, 0))
  obtain ⟨p, hp⟩ := (system M).mem_nhds_iff.1 (hneg.continuousAt.preimage_mem_nhds h0)
  have hzero : ∀ a ∈ U M p, a = 0 := fun a ha ↦ by
    have h1 : -(0 + a) ∈ U M (∅, 0) := hp a ha
    rw [zero_add] at h1
    exact eq_zero_of_cone ha.1 h1.1
  obtain ⟨x, hx⟩ := h fun S ↦ Finsupp.single ι (S.card : ℤ)
  obtain ⟨S₀, hS₀⟩ := Infinite.exists_subset_card_eq Ω ((x ι).toNat + 1)
  obtain ⟨S, hS, hle⟩ := ((hx p).and_eventually (eventually_ge_atTop S₀)).exists
  have h2 := sub_eq_zero.1 (hzero _ hS)
  have h3 : (S.card : ℤ) = x ι := by rw [← h2, Finsupp.single_eq_same]
  have h4 := Finset.card_le_card hle
  omega

/-- **The group.** -/
theorem exists_group (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ∃ (G : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G),
      IsParatopologicalGroup (Multiplicative G) ∧ T2Space G ∧ IsInitiallyKappaCompact G ℵ₁ ∧
      ¬ IsTopologicalGroup (Multiplicative G) := by
  obtain ⟨hfull, hnCH⟩ := Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h
  obtain ⟨hMA, hc⟩ := h
  have h2 : (Cardinal.aleph 2 : Cardinal.{0}) = Order.succ ℵ₁ := by
    rw [Cardinal.succ_aleph]; norm_num
  have h01 : (ℵ₀ : Cardinal.{0}) ≤ ℵ₁ := aleph0_lt_aleph_one.le
  have h0c : (ℵ₀ : Cardinal.{0}) ≤ 𝔠 := aleph0_le_continuum
  have hpow : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) = 𝔠 :=
    SetTheory.two_pow_aleph_one_eq_continuum_of_maSigmaCentred_not_ch
      (SetTheory.martinsAxiomSigmaCentred_of_martinsAxiom hfull) hnCH
  obtain ⟨I, _, _, hI, hIc⟩ := exists_index 𝔠
  have hIc' (i : I) : #(Iio i) ≤ ℵ₁ := Order.lt_succ_iff.1 ((hIc i).trans_eq (hc.trans h2))
  have hIlt : (ℵ₁ : Cardinal.{0}) < #I := by rw [hI, hc, h2]; exact Order.lt_succ _
  have : Infinite I := infinite_iff.2 (hI ▸ h0c)
  let Ω : Type := (ℵ₁ : Cardinal.{0}).out
  have hΩ : #Ω = ℵ₁ := mk_out _
  have : Infinite Ω := infinite_iff.2 (hΩ ▸ h01)
  have hJ : #(Finset Ω) = ℵ₁ := by rw [mk_finset_of_infinite, hΩ]
  have hA : #(I →₀ ℤ) = 𝔠 := by
    rw [mk_finsupp_lift_of_infinite]
    simp [hI, h0c]
  have hT : #((Finset Ω → I →₀ ℤ) × (I →₀ ℤ)) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, ← power_def, hA, hJ, ← hpow, ← power_mul,
      mul_eq_self h01, hpow, mul_eq_self h0c]
  obtain ⟨w, hw⟩ := exists_list h0c hI hIc hT
  have hbound (S : Set I) (hS : #S ≤ ℵ₁) := exists_bound hIlt hIc' hS
  have hlist (y : Finset Ω → I →₀ ℤ) (a : I →₀ ℤ) : ∃ α, w α = (y, a) ∧
      (∀ j β, α ≤ β → y j β = 0) ∧ ∀ β, α ≤ β → a β = 0 := by
    have h1 : #(⋃ j, ((y j).support : Set I) : Set I) ≤ ℵ₁ :=
      (mk_iUnion_le _).trans (mul_le_of_le h01 hJ.le (ciSup_le' fun j ↦
        (mk_le_aleph0_iff.2 (y j).support.countable_toSet.to_subtype).trans h01))
    obtain ⟨i₁, hi₁⟩ := hbound _ h1
    obtain ⟨i₂, hi₂⟩ := hbound (a.support : Set I)
      ((mk_le_aleph0_iff.2 a.support.countable_toSet.to_subtype).trans h01)
    obtain ⟨α, hα, hwα⟩ := hw (y, a) (max i₁ i₂)
    refine ⟨α, hwα, fun j β hβ ↦ ?_, fun β hβ ↦ ?_⟩
    · by_contra hne
      exact (hi₁ β (mem_iUnion.2 ⟨j, Finset.mem_coe.2 (Finsupp.mem_support_iff.2 hne)⟩)).not_ge
        ((le_max_left _ _).trans (hα.trans hβ))
    · by_contra hne
      exact (hi₂ β (Finset.mem_coe.2 (Finsupp.mem_support_iff.2 hne))).not_ge
        ((le_max_right _ _).trans (hα.trans hβ))
  obtain ⟨M, hM, hsep⟩ := exists_matrix hMA hIc' hJ.le (fun α ↦ (w α).1) fun α ↦ (w α).2
  have hcl : HasClusters M (Finset Ω) := hasClusters (fun y ↦ by
    obtain ⟨α, hα, h1, -⟩ := hlist y 0
    exact ⟨α, by rw [hα], h1⟩) hM
  refine ⟨I →₀ ℤ, inferInstance, (system M).top,
    (system M).isParatopologicalGroup (system_add M), t2 M fun a ha ↦ ?_,
    isInitiallyCompact hΩ hcl, not_isTopologicalGroup hcl⟩
  obtain ⟨α, hα, -, h1⟩ := hlist 0 a
  have h3 : (w α).2 = a := by rw [hα]
  exact ⟨α, by have := hsep α (by rw [h3]; exact h1) (by rw [h3]; exact ha); rwa [h3] at this⟩

/-- TBE-OP-2871 fails under Martin's axiom for `ℵ₁` dense sets and `𝔠 = ℵ₂`. -/
theorem op2871_of_ma (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ TkachenkoHausdorffInitiallyAlephOneCompactParatopIsTopGroup := fun H ↦ by
  obtain ⟨G, _, _, h1, h2, h3, h4⟩ := exists_group h
  exact h4 (H (Multiplicative G) h1 h2 h3)

/-- TBE-OP-3305 fails under Martin's axiom for `ℵ₁` dense sets and `𝔠 = ℵ₂`. -/
theorem op3305_of_ma (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ TkachenkoT1InitiallyAlephOneCompactParatopIsTopGroup := fun H ↦ by
  obtain ⟨G, _, _, h1, h2, h3, h4⟩ := exists_group h
  exact h4 (H (Multiplicative G) h1 (inferInstanceAs (T1Space G)) h3)

end TopologyByExample.OpenProblems.Resolved.InitiallyCompactCone
